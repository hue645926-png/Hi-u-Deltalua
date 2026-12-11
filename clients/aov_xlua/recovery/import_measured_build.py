#!/usr/bin/env python3
"""Import protocol constants from the original assembled IFix, never the C# view."""
import hashlib,json,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'baseline/tools'))
sys.path.insert(0,str(ROOT/'baseline/tests'))
from ifix_source import assemble_module,NAMES
from vm_decode import records
from pure_vm import PureVM

def measured_config():
 directory=ROOT/'baseline/source/IFix/HeroSkin_4'
 patch,plain=assemble_module(directory)
 signatures=json.loads((directory/'resolved-signatures.json').read_text())['methods']
 vm=PureVM(patch,signatures)
 def decoded_arguments(bid):
  rows=records(patch['blocks'][bid],NAMES);result=[]
  for i,row in enumerate(rows[:-1]):
   following=rows[i+1]
   if row['name']=='Ldstr'and following['name']=='Call'and following['operand']&65535==3:
    result.append(vm.run(3,[patch['strings'][row['operand']]]))
  return result
 endpoint,=decoded_arguments(7)
 form=decoded_arguments(8)
 assert form[0]=='protocol_version=3&runtime_script_flag='
 assert len(form)==13
 rsa_constants=decoded_arguments(10);assert len(rsa_constants)==2
 magic=bytes(r['operand']for r in records(patch['blocks'][18],NAMES)if 4<=r['pc']<=7)
 assert magic==b'KRX1'
 runtime_literals=decoded_arguments(18)
 marker,gate_hmac,gate_open,gate_close=runtime_literals
 assert gate_open.startswith("_G['")and gate_open.endswith("']={t='")
 gate_global=gate_open[len("_G['"):-len("']={t='")]
 assert gate_close=="_G['"+gate_global+"']=nil"and gate_hmac=='kr_g1|'
 return {
  'game_build':'1.64.1.1810130','package_sha256':json.loads((ROOT/'baseline/config/project.json').read_text())['original_package_sha256'],
  'hs4_ir_sha256':hashlib.sha256(plain).hexdigest(),
  'block_sha256':{str(i):hashlib.sha256(json.dumps(patch['blocks'][i],sort_keys=True,separators=(',',':')).encode()).hexdigest()for i in [7,8,10,15,18,19,20,21]},
  'endpoint':endpoint,'request_prefix':form[0],
  'request_fields':[v[1:-1]for v in form[1:]],
  'rsa_modulus_hex':rsa_constants[0],'rsa_r_squared_hex':rsa_constants[1],
  'rsa_exponent':65537,'rsa_padding_zero_replacement':'(index & 126) | 1',
  'response_magic_hex':magic.hex(),'response_versions':[1,2,3],
  'response_iv_offset':5,'response_cipher_length_offset':21,'response_cipher_offset':25,'response_mac_bytes':32,
  'header_sizes':{'1':12,'2':16,'3':20},
  'plain_section_order':['metadata','lua','ifix_first','ifix_second'],
  'load_order':['metadata','marker','lua_with_temporary_gate','ifix_second','ifix_first'],
  'expiry_grace_seconds':60,
  'gate_global':gate_global,'gate_hmac_prefix':gate_hmac,
  'marker':marker,
  'network_contacted':False,
 }

if __name__=='__main__':
 target=Path(__file__).with_name('measured-build.json')
 config=measured_config();target.write_text(json.dumps(config,ensure_ascii=False,indent=2)+'\n')
 print(json.dumps({'build':config['game_build'],'hs4_ir_sha256':config['hs4_ir_sha256'],'form_fields':len(config['request_fields']),'versions':config['response_versions']}))
