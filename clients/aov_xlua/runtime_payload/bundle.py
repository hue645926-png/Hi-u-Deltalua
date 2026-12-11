"""Build the owner's runtime from editable IFix, in the original KRX1 format.

The local envelope is a data container. NVHMOD signed authorization controls
mounting; this constant format context is not a license or secret identity.
"""
import base64,hashlib,json,struct,sys
from pathlib import Path
from cryptography.hazmat.primitives import padding
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
import hmac
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'baseline/tools'))
sys.path.insert(0,str(ROOT/'recovery'))
from ifix_source import assemble_module
from original_runtime import ExchangeContext,response_keys,decode_runtime_response

def build_bundle():
 manifest=json.loads((Path(__file__).parent/'manifest.json').read_text())
 parts=[];baseline=[];bridges=[]
 for rec in manifest['modules']:
  name=Path(rec['name']).stem
  module,plain=assemble_module(Path(__file__).parent/'source'/name)
  assert hashlib.sha256(plain).hexdigest()==rec['plain_sha256'],'RUNTIME_SOURCE_DRIFT_REIMPORT'
  assert not any(h['method']['name']=='IsAtMyTeam'for h in module['interpret'])
  parts.append(plain);bridges.append(module['bridge'])
  base,original=assemble_module(ROOT/'baseline/source/IFix'/name)
  assert base['bridge']==module['bridge'],'RUNTIME_ASSEMBLY_CHANGED'
  baseline.append(base64.b64encode(original).decode())
 digest=hashlib.sha256(b''.join(parts)).hexdigest()
 context=ExchangeContext(hashlib.sha256(('NVH-AOV-format-v14:'+digest).encode()).hexdigest(),digest[:32],'NVHMOD-AOV-runtime-v14')
 plain=struct.pack('<5I',0,0,0,len(parts[0]),len(parts[1]))+b''.join(parts)
 key,mac=response_keys(context);iv=hashlib.sha256(('format-iv:'+digest).encode()).digest()[:16]
 pad=padding.PKCS7(128).padder();raw=pad.update(plain)+pad.finalize()
 encrypt=Cipher(algorithms.AES(key),modes.CBC(iv)).encryptor();cipher=encrypt.update(raw)+encrypt.finalize()
 packet=b'KRX1\3'+iv+struct.pack('<i',len(cipher))+cipher;packet+=hmac.digest(mac,packet,'sha256')
 decoded=decode_runtime_response(packet,context)
 assert decoded.ifix_first==parts[0]and decoded.ifix_second==parts[1]
 return {'packet_base64':base64.b64encode(packet).decode(),'format_context':context,'baseline_base64':baseline,'bridges':bridges,
  'runtime_sha256':digest,'packet_sha256':hashlib.sha256(packet).hexdigest(),'manifest':manifest}
