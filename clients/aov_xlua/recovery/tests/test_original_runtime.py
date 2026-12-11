import hashlib,hmac,json,struct,subprocess,sys,tempfile,unittest
from pathlib import Path
from cryptography.hazmat.primitives import padding
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from original_runtime import CONFIG,ExchangeContext,ProtocolError,request_form,response_keys,decrypt_response,split_runtime,decode_runtime_response,lua_gate_token
from import_measured_build import measured_config
from inspect_response import export_response
from vm_oracle import OriginalVM,FixedRng,Ref,ManagedError

CONTEXT=ExchangeContext(bytes(range(32)).hex(),'0123456789abcdef0123456789abcdef','synthetic-device-only')

def offline_plain(version,expires=0,metadata=b'',lua=b'',first=b'first-patch',second=b'second-patch'):
 if version==1:assert not metadata and not lua;values=[expires,len(first),len(second)]
 elif version==2:assert not lua;values=[expires,len(metadata),len(first),len(second)]
 else:values=[expires,len(metadata),len(lua),len(first),len(second)]
 return struct.pack('<'+'I'*len(values),*values)+metadata+lua+first+second

def offline_wire(version,plain):
 # Synthetic codec fixture only. Does not issue any license or run a game.
 key,mac=response_keys(CONTEXT);iv=bytes(range(16))
 p=padding.PKCS7(128).padder();data=p.update(plain)+p.finalize()
 e=Cipher(algorithms.AES(key),modes.CBC(iv)).encryptor();cipher=e.update(data)+e.finalize()
 head=b'KRX1'+bytes([version])+iv+struct.pack('<i',len(cipher))+cipher
 return head+hmac.digest(mac,head,'sha256')

def vm_decrypt(vm,wire,context=CONTEXT):
 version=[0];plain=vm.run(19,[list(wire),75,82,88,49,context.exchange_key_hex,context.nonce,context.device_id,Ref(version,0)])
 return version[0],None if plain is None else bytes(plain)

class OriginalRuntimeTest(unittest.TestCase):
 def test_constants_are_imported_from_original_ifix(self):self.assertEqual(CONFIG,measured_config())
 def test_request_form_matches_original_vm8(self):
  vm=OriginalVM();secret=[''];nonce=CONTEXT.nonce
  expected=vm.run(8,['AOV-SYNTHETIC-ONLY','synthetic-device-only','synthetic-architecture',nonce,FixedRng(),Ref(secret,0)])
  form,context=request_form('AOV-SYNTHETIC-ONLY','synthetic-device-only','synthetic-architecture',vm.gpu,vm.os,vm.width,vm.height,nonce,vm.now,bytes(range(32)),bytes(range(32,253)))
  self.assertEqual(form,expected);self.assertEqual(context.exchange_key_hex,secret[0])
 def test_all_envelope_versions_match_original_vm19(self):
  for version in [1,2,3]:
   with self.subTest(version=version):
    raw=offline_plain(version);wire=offline_wire(version,raw);vm=OriginalVM()
    self.assertEqual(decrypt_response(wire,CONTEXT),vm_decrypt(vm,wire));self.assertEqual(decrypt_response(wire,CONTEXT),(version,raw))
    self.assertTrue(all(h.disposed==1 for h in vm.handles))
 def test_envelope_tamper_and_binding_rejected_by_original_vm(self):
  wire=offline_wire(3,offline_plain(3))
  bad=[]
  for offset in [0,5,21,25,len(wire)-1]:
   changed=bytearray(wire);changed[offset]^=1;bad.append(bytes(changed))
  bad.extend([wire[:20],wire+b'x'])
  for changed in bad:
   self.assertIsNone(vm_decrypt(OriginalVM(),changed)[1])
   with self.assertRaises(ProtocolError):decrypt_response(changed,CONTEXT)
  wrong=ExchangeContext(CONTEXT.exchange_key_hex,CONTEXT.nonce,'another-synthetic-device')
  self.assertIsNone(vm_decrypt(OriginalVM(),wire,wrong)[1])
  with self.assertRaises(ProtocolError):decrypt_response(wire,wrong)
 def test_original_vm18_routes_lua_then_second_ifix_then_first(self):
  raw=offline_plain(3,metadata=b'{"fixture":true}',lua=b'-- offline fixture\nreturn true')
  wire=offline_wire(3,raw);vm=OriginalVM()
  result=vm.run(18,[list(wire),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id])
  self.assertEqual(result,1)
  sections=decode_runtime_response(wire,CONTEXT,vm.now)
  effective=[n for n,_ in vm.events if n!='disable_lua_unload']
  self.assertEqual(effective,['metadata','marker','gate_set','lua','gate_clear','ifix','ifix'])
  self.assertEqual([v for n,v in vm.events if n=='ifix'],[sections.ifix_second,sections.ifix_first])
  self.assertIn(lua_gate_token(CONTEXT).encode(),vm.lua_chunks[0]);self.assertTrue(vm.lua_chunks[-1].endswith(b'=nil'))
  self.assertTrue(all(not any(b)for b in vm.buffers),'Original plaintext must be cleared by finally')
 def test_expiry_boundary_and_lengths_against_original_vm18(self):
  vm=OriginalVM()
  for delta,accepted in [(60,True),(61,False)]:
   raw=offline_plain(3,expires=vm.now-delta);wire=offline_wire(3,raw)
   self.assertEqual(vm.run(18,[list(wire),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id]),int(accepted))
   if accepted:split_runtime(3,raw,vm.now)
   else:
    with self.assertRaisesRegex(ProtocolError,'EXPIRED'):split_runtime(3,raw,vm.now)
  raw=offline_plain(3)+b'extra';wire=offline_wire(3,raw)
  self.assertEqual(vm.run(18,[list(wire),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id]),0)
  with self.assertRaisesRegex(ProtocolError,'LENGTHS'):split_runtime(3,raw,vm.now)
  vm.now=1800000000.9;raw=offline_plain(3,expires=1799999940)
  self.assertEqual(vm.run(18,[list(offline_wire(3,raw)),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id]),1)
  split_runtime(3,raw,vm.now)
 def test_original_lua_exception_is_swallowed_but_gate_is_cleared(self):
  vm=OriginalVM();vm.fail_lua=True;wire=offline_wire(3,offline_plain(3,lua=b'-- fixture body'))
  self.assertEqual(vm.run(18,[list(wire),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id]),1)
  self.assertEqual([n for n,_ in vm.events if n.startswith('gate')],['gate_set','gate_clear'])
  self.assertEqual(len([1 for n,_ in vm.events if n=='ifix']),2)
 def test_original_patch_failure_cleans_created_marker_and_buffers(self):
  vm=OriginalVM();vm.fail_patch=True;wire=offline_wire(3,offline_plain(3))
  with self.assertRaises(ManagedError):vm.run(18,[list(wire),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id])
  self.assertFalse(vm.objects);self.assertIn(('destroy_marker',None),vm.events)
  self.assertTrue(all(not any(b)for b in vm.buffers))
 def test_versions_without_lua_and_empty_payload_do_not_imply_a_menu(self):
  for version in [1,2,3]:
   vm=OriginalVM();raw=offline_plain(version,first=b'',second=b'')
   self.assertEqual(vm.run(18,[list(offline_wire(version,raw)),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id]),1)
   self.assertFalse(vm.lua_chunks);self.assertEqual([n for n,_ in vm.events],['marker'])
 def test_existing_marker_is_not_destroyed_on_patch_failure(self):
  vm=OriginalVM();vm.fail_patch=True
  marker=vm.new_handle('gameobject');marker.values['name']=CONFIG['marker'];vm.objects[CONFIG['marker']]=marker
  wire=offline_wire(3,offline_plain(3))
  with self.assertRaises(ManagedError):vm.run(18,[list(wire),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id])
  self.assertIs(vm.objects[CONFIG['marker']],marker)
 def test_authenticated_bad_padding_runs_native_finally(self):
  plain=offline_plain(3);wire=bytearray(offline_wire(3,plain))
  # CBC: flip the preceding block's last byte so the final padding byte is 0.
  wire[-49]^=16-len(plain)%16
  _,mac=response_keys(CONTEXT);wire[-32:]=hmac.digest(mac,bytes(wire[:-32]),'sha256')
  vm=OriginalVM()
  with self.assertRaises(ManagedError):vm_decrypt(vm,wire)
  self.assertTrue(all(h.disposed==1 for h in vm.handles))
  with self.assertRaisesRegex(ProtocolError,'PADDING'):decrypt_response(wire,CONTEXT)
 def test_export_rebuilds_original_ifix_as_editable_source(self):
  from ifix_source import assemble_module
  baseline=HERE.parents[1]/'baseline/source/IFix'
  first=assemble_module(baseline/'HeroSkin_2')[1];second=assemble_module(baseline/'HeroSkin_3')[1]
  wire=offline_wire(3,offline_plain(3,metadata=b'{"fixture":true}',lua=b'-- offline fixture\nreturn true',first=first,second=second))
  with tempfile.TemporaryDirectory()as directory:
   out=Path(directory)/'response'
   manifest=export_response(wire,CONTEXT,out,1800000000)
   self.assertFalse(manifest['downloaded_code_executed'])
   for name,expected in [('ifix_first',first),('ifix_second',second)]:
    self.assertEqual(manifest['parts'][name]['kind'],'IFix')
    self.assertEqual(assemble_module(out/name)[1],expected)
   self.assertEqual((out/'runtime.lua').read_bytes(),b'-- offline fixture\nreturn true')
   with self.assertRaises(FileExistsError):export_response(wire,CONTEXT,out,1800000000)
 def test_original_gate_chunks_execute_in_real_lua(self):
  vm=OriginalVM();wire=offline_wire(3,offline_plain(3,lua=b'local g=...; return true'))
  self.assertEqual(vm.run(18,[list(wire),CONTEXT.exchange_key_hex,CONTEXT.nonce,CONTEXT.device_id]),1)
  def q(value):
   value=value.decode()if isinstance(value,bytes)else value
   assert ']==]'not in value
   return '[==['+value+']==]'
  script='local function run(s)assert(load(s))()end\nrun('+q(vm.lua_chunks[0])+')\n'
  script+='assert(rawget(_G,'+q(CONFIG['gate_global'])+').t=='+q(lua_gate_token(CONTEXT))+')\n'
  script+='run('+q(vm.lua_chunks[1])+')\nrun('+q(vm.lua_chunks[2])+')\n'
  script+='assert(rawget(_G,'+q(CONFIG['gate_global'])+')==nil)\n'
  interpreter=HERE.parents[1]/'vendor/lua-5.3.6/src/lua'
  result=subprocess.run([str(interpreter),'-'],input=script,text=True,capture_output=True,timeout=5)
  self.assertEqual(result.returncode,0,result.stderr)

if __name__=='__main__':unittest.main()
