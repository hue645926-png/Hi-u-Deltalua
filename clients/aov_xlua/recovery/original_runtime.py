"""Readable reconstruction of original HS4 VM8/10/15/18/19/20, build-pinned.

This module prepares original requests and authenticates/exports captured
responses. It never runs downloaded Lua/IFix or grants an in-game license.
"""
from dataclasses import dataclass
import hashlib,hmac,json,secrets,struct,time,urllib.parse
from pathlib import Path
from cryptography.hazmat.primitives import padding
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes

CONFIG=json.loads(Path(__file__).with_name('measured-build.json').read_text())
MAX_ANALYSIS_RESPONSE_BYTES=32*1024*1024  # Tool resource limit, not a measured game limit.

class ProtocolError(ValueError):pass

@dataclass(frozen=True)
class ExchangeContext:
 exchange_key_hex:str
 nonce:str
 device_id:str
 def __post_init__(self):
  if len(self.exchange_key_hex)!=64:raise ProtocolError('EXCHANGE_KEY_LENGTH')
  try:raw=bytes.fromhex(self.exchange_key_hex)
  except ValueError:raise ProtocolError('EXCHANGE_KEY_HEX')from None
  if len(raw)!=32:raise ProtocolError('EXCHANGE_KEY_LENGTH')

@dataclass(frozen=True)
class RuntimeSections:
 version:int
 valid_until:int
 metadata:bytes
 lua:bytes
 ifix_first:bytes
 ifix_second:bytes
 def execution_order(self):
  result=[]
  if self.metadata:result.append('metadata')
  result.append('marker')
  if self.lua:result.extend(['gate_set','lua','gate_clear'])
  if self.ifix_second:result.append('ifix_second')
  if self.ifix_first:result.append('ifix_first')
  return result

def rsa_wrap_exchange_key(message,random_padding=None):
 """VM10: exact nonzero padding replacement followed by RSA exponent 65537."""
 if len(message)>245:raise ProtocolError('RSA_MESSAGE_TOO_LONG')
 count=253-len(message)
 source=secrets.token_bytes(count)if random_padding is None else bytes(random_padding)
 if len(source)!=count:raise ProtocolError('RSA_PADDING_LENGTH')
 nonzero=bytes(value or((i&126)|1)for i,value in enumerate(source))
 encoded=b'\0\2'+nonzero+b'\0'+message
 return pow(int.from_bytes(encoded,'big'),CONFIG['rsa_exponent'],int(CONFIG['rsa_modulus_hex'],16)).to_bytes(256,'big').hex()

def request_form(credential,device_id,device_architecture,graphics_adapter,operating_platform,width,height,nonce,epoch=None,exchange_key=None,random_padding=None):
 """VM8. Returns the form and private per-request context; performs no HTTP."""
 key=secrets.token_bytes(32)if exchange_key is None else bytes(exchange_key)
 if len(key)!=32:raise ProtocolError('EXCHANGE_KEY_LENGTH')
 context=ExchangeContext(key.hex(),nonce,device_id)
 stamp=str(int(time.time())if epoch is None else int(epoch))
 integrity=hmac.new(context.exchange_key_hex.encode(),f'{credential}|{device_id}|ios|1.64.1|{nonce}|{stamp}'.encode(),hashlib.sha256).hexdigest()
 values=[credential,device_id,device_architecture,graphics_adapter or'',operating_platform or'',f'{width}x{height}','ios','1.64.1',nonce,stamp,rsa_wrap_exchange_key(key,random_padding),integrity]
 fields=CONFIG['request_fields']
 if len(fields)!=len(values):raise ProtocolError('MEASURED_CONFIG_MISMATCH')
 form=CONFIG['request_prefix']+'1'
 for name,value in zip(fields,values):form+='&'+name+'='+urllib.parse.quote(value,safe='-._~')
 return form,context

def response_keys(context):
 def derive(label):return hashlib.sha256(f'{context.exchange_key_hex}|{label}|{context.nonce}|{context.device_id}'.encode()).digest()
 return derive('KR_E'),derive('KR_M')

def decrypt_response(wire,context):
 """VM19 envelope: KRX1/version/IV/int32 ciphertext length/CBC/HMAC-SHA256."""
 wire=bytes(wire)
 if len(wire)<57:raise ProtocolError('RESPONSE_SHORT')
 if len(wire)>MAX_ANALYSIS_RESPONSE_BYTES:raise ProtocolError('ANALYSIS_SIZE_LIMIT')
 if wire[:4]!=bytes.fromhex(CONFIG['response_magic_hex']):raise ProtocolError('RESPONSE_MAGIC')
 count=struct.unpack_from('<i',wire,21)[0]
 if count<=0 or count&15 or 25+count+32!=len(wire):raise ProtocolError('CIPHER_LENGTH')
 key,mac=response_keys(context)
 if not hmac.compare_digest(hmac.digest(mac,wire[:25+count],'sha256'),wire[25+count:]):raise ProtocolError('RESPONSE_HMAC')
 decryptor=Cipher(algorithms.AES(key),modes.CBC(wire[5:21])).decryptor()
 padded=decryptor.update(wire[25:25+count])+decryptor.finalize()
 try:
  unpad=padding.PKCS7(128).unpadder();plain=unpad.update(padded)+unpad.finalize()
 except ValueError:raise ProtocolError('RESPONSE_PADDING')from None
 return wire[4],plain

def split_runtime(version,plain,now=None):
 """VM18. Section order in memory differs from IFix execution order."""
 if version not in CONFIG['response_versions']:raise ProtocolError('PAYLOAD_VERSION')
 header=CONFIG['header_sizes'][str(version)]
 if len(plain)<header:raise ProtocolError('PAYLOAD_HEADER')
 values=struct.unpack_from('<'+'I'*(header//4),plain)
 expires=values[0]
 if expires and int(time.time()if now is None else now)>expires+60:raise ProtocolError('PAYLOAD_EXPIRED')
 if version==1:lengths=[0,0,values[1],values[2]]
 elif version==2:lengths=[values[1],0,values[2],values[3]]
 else:lengths=list(values[1:])
 if header+sum(lengths)!=len(plain):raise ProtocolError('PAYLOAD_LENGTHS')
 sections=[];position=header
 for size in lengths:sections.append(bytes(plain[position:position+size]));position+=size
 return RuntimeSections(version,expires,*sections)

def decode_runtime_response(wire,context,now=None):
 version,plain=decrypt_response(wire,context)
 return split_runtime(version,plain,now)

def lua_gate_token(context):
 """VM18 -> VM15: token present only during the received Lua execution."""
 return hmac.new(context.exchange_key_hex.encode(),f'{CONFIG["gate_hmac_prefix"]}{context.nonce}|{context.device_id}'.encode(),hashlib.sha256).hexdigest()[:32]
