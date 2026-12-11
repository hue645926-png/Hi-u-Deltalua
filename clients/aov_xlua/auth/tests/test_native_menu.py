import hashlib,json,sys,unittest
from pathlib import Path
from native_vm import NativeVM
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'runtime_payload'))
from bundle import build_bundle
from ifix_source import assemble_module,NAMES
from ifix_stack_cfg import validate
from vm_decode import records

class NativeMenuTest(unittest.TestCase):
 def result(self,vm,op):
  result=vm.parse(vm.menu_rpc({'operation':op}),'NVH_AOV_MENU_RESULT')
  if 'challenge'in result:result=vm.parse(vm.menu_rpc({'operation':'mount_ok:'+result['challenge']}),'NVH_AOV_MENU_RESULT')
  return result
 def assert_baseline(self,vm):
  for name in ['HeroSkin_1','HeroSkin_2']:
   module,raw=assemble_module(ROOT/'baseline/source/IFix'/name)
   assembly=module['bridge'].split(',')[1].strip()
   self.assertEqual(vm.loaded_modules[assembly],raw)
 def test_native_mount_idempotence_and_exact_rollback(self):
  vm=NativeVM();self.assertTrue(self.result(vm,'mount')['ok'])
  manifest=json.loads((ROOT/'runtime_payload/manifest.json').read_text())
  for rec in manifest['modules']:
   assembly=rec['bridge'].split(',')[1].strip()
   self.assertEqual(hashlib.sha256(vm.loaded_modules[assembly]).hexdigest(),rec['plain_sha256'])
  events=list(vm.menu_events);self.assertTrue(self.result(vm,'mount')['ok']);self.assertEqual(events,vm.menu_events)
  self.assertTrue(self.result(vm,'unmount')['ok']);self.assert_baseline(vm);self.assertIsNone(vm.static_fields[1])
  self.assertFalse(vm.game_messages)
 def test_partial_load_failure_restores_both_original_modules(self):
  vm=NativeVM();vm.menu_fail_once=True
  result=self.result(vm,'mount');self.assertFalse(result['ok']);self.assertIn('NVH-MENU-LOAD',result['error'])
  self.assert_baseline(vm);self.assertIsNone(vm.static_fields[1])
 def test_result_publisher_failure_restores_modules(self):
  vm=NativeVM();vm.fail=('XLua.LuaEnv','DoString')
  reply=vm.menu_rpc({'operation':'mount'})
  self.assertIn('NVH-MENU-WRITE',reply['error']);self.assert_baseline(vm);self.assertIsNone(vm.static_fields[1])
 def test_unknown_private_control_is_consumed(self):
  vm=NativeVM();result=self.result(vm,'unknown')
  self.assertFalse(result['ok']);self.assertEqual(result['error'],'NVH-MENU-OP');self.assertFalse(vm.game_messages)
 def test_unauthorized_mount_and_replayed_capability_do_not_load(self):
  vm=NativeVM();vm.menu_authorized=False
  result=self.result(vm,'mount');self.assertFalse(result['ok']);self.assertEqual(result['error'],'NVH-MENU-NOT-AUTHORIZED');self.assertFalse(vm.loaded_modules)
  vm.menu_authorized=True;challenge=vm.parse(vm.menu_rpc({'operation':'mount'}),'NVH_AOV_MENU_RESULT')['challenge']
  self.assertTrue(self.result(vm,'mount_ok:'+challenge)['ok'])
  self.assertFalse(self.result(vm,'mount_ok:'+challenge)['ok'])
 def test_runtime_sources_have_valid_stacks_and_no_billboard_hook(self):
  for name in ['HeroSkin_1','HeroSkin_2']:
   path=ROOT/'runtime_payload/source'/name;module,_=assemble_module(path)
   sig=json.loads((path/'resolved-signatures.json').read_text())
   self.assertTrue(all(s['resolved']for s in sig['methods']))
   self.assertFalse(any(h['name']=='IsAtMyTeam'for h in sig['hooks']))
   required=[max([r['operand']+1 for r in records(b,NAMES)if r['name']in ['Ldarg','Ldarga']]+[0])for b in module['blocks']]
   for i in range(len(module['blocks'])):
    report=validate(module,i,sig['methods'],NAMES)
    self.assertFalse(report['errors'],(name,i,report['errors'][:2]))
    for r in records(module['blocks'][i],NAMES):
     if r['name']=='Call':self.assertGreaterEqual((r['operand']&0xffffffff)>>16,required[r['operand']&65535],(name,i,r['pc']))

if __name__=='__main__':unittest.main()
