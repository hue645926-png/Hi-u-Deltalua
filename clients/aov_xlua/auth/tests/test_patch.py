import copy
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import unittest

HERE=Path(__file__).resolve().parents[1]
ROOT=HERE.parent/'baseline'
sys.path.insert(0,str(HERE));import build_login_patch as builder
sys.path.insert(0,str(ROOT/'tools'));from vm_decode import records
from ifix_stack_cfg import validate
LUA=Path(os.environ.get('LUA',str(HERE.parent/'vendor/lua-5.3.6/src/lua')))
LUAC=Path(os.environ.get('LUAC',str(HERE.parent/'vendor/lua-5.3.6/src/luac')))

class PatchTest(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  settings=json.loads((HERE/'panel-settings.json').read_text())
  builder.build(settings,HERE/'build',HERE/'build/IFix',HERE/'client-config.json')
  cls.original=builder.jsonable(builder.assemble_module(builder.SOURCE/'HeroSkin_4')[0])
  cls.patch=json.loads((HERE/'build/IFix/HeroSkin_4/patch.json').read_text())
 def test_scope(self):
  self.assertEqual([i for i,(a,b)in enumerate(zip(self.original['blocks'],self.patch['blocks']))if a!=b],[2,7,32,38])
  self.assertEqual(len(self.patch['blocks']),52)
  self.assertEqual(self.patch['fsvm'],[[68,-1],[14,-1],[14,-1]])
  for name in ('HeroSkin_1','HeroSkin_2','HeroSkin_3'):
   self.assertEqual(builder.jsonable(builder.assemble_module(builder.SOURCE/name)[0]),json.loads((HERE/'build/IFix'/name/'patch.json').read_text()))
  for k in self.original:
   if k not in ('blocks','strings','nextAlloc','types','methods','fsvm','fields'):self.assertEqual(self.original[k],self.patch[k],k)
 def test_original_gui_and_native_auth_entry(self):
  self.assertEqual(self.original['blocks'][36],self.patch['blocks'][36])
  self.assertEqual(self.original['strings'][122],self.patch['strings'][122])
  targets=[r['operand']&65535 for r in records(self.patch['blocks'][38],builder.NAMES)if r['name']=='Call']
  self.assertIn(7,targets)
  targets7=[r['operand']&65535 for r in records(self.patch['blocks'][7],builder.NAMES)if r['name']=='Call']
  self.assertNotIn(16,targets7)
  self.assertNotIn(18,targets7)
 def test_vm_stacks_and_capacities(self):
  sig=json.loads((HERE.parent/'source/IFix/HeroSkin_4/resolved-signatures.json').read_text())['methods']
  for bid in (2,7,32,38,36,46,47,48,49,50,51):
   report=validate(self.patch,bid,sig,builder.NAMES);self.assertEqual(report['errors'],[])
   capacity=self.patch['blocks'][bid]['instrs'][1]&65535
   self.assertLessEqual(max(s['stack_height']for s in report['states']),capacity)
 def test_lua_syntax(self):
  for name in ('bootstrap.lua','login_gui.lua','login_gui_delayed.lua'):
   p=subprocess.run([str(LUAC),'-p',str(HERE/'build'/name)],capture_output=True,text=True);self.assertEqual(p.returncode,0,p.stderr)
 def test_startup_has_no_sdk_or_loader(self):
  from capture_startup import capture,capture_command
  startup=capture();self.assertEqual(len(startup),1)
  self.assertNotIn('NVH_AOV_',startup[0]['source'])
  self.assertNotIn('rsaVerify',startup[0]['source'])
  submit=capture_command();self.assertEqual(len(submit),2)
  self.assertEqual(submit[0]['source'],builder.bootstrap(json.loads((HERE/'client-config.json').read_text())))
 def test_scene_start_does_not_reopen_key_board_for_an_active_marker(self):
  from capture_startup import StartupVM
  from ifix_source import restore
  class LicensedVM(StartupVM):
   def external(self,index,args):
    info=self.signatures[index]
    if info['owner']=='UnityEngine.GameObject'and info['name']=='Find':return object()
    return super().external(index,args)
  sig=json.loads((HERE.parent/'source/IFix/HeroSkin_4/resolved-signatures.json').read_text())['methods']
  vm=LicensedVM(restore(self.patch),sig);vm.run(2,[]);self.assertEqual(vm.program,[])
 def test_original_logout_calls_new_client_cleanup(self):
  from capture_startup import capture_command
  program=capture_command('/key off')
  self.assertEqual(len(program),2)
  self.assertIn('c.logout()',program[0]['source'])
  self.assertIn('_kr_open_gui()',program[1]['source'])
 def test_unity_adapter(self):
  p=subprocess.run([str(LUA),str(HERE/'tests/unity_driver.lua'),str(HERE)],capture_output=True,text=True,timeout=10)
  self.assertEqual(p.returncode,0,p.stderr);self.assertIn('Native bridge adapter passed',p.stdout)
 def test_ifix_binary_roundtrip(self):
  spec=importlib.util.spec_from_file_location('format_tool',ROOT/'tools/verify_swift_logic.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
  def restore(x):
   if isinstance(x,dict):return bytes.fromhex(x['bytes_hex'])if set(x)=={'bytes_hex'}else{k:restore(v)for k,v in x.items()}
   return[restore(v)for v in x]if isinstance(x,list)else x
  from ifix_source import restore as typed_restore
  ir=typed_restore(self.patch);self.assertEqual(m.lqmb_parse(m.lqmb_serialize(ir)),ir)
 def test_nvh_key_chat_recognition(self):
  sys.path.insert(0,str(ROOT/'tests'));sys.path.insert(0,str(ROOT/'reading'))
  from pure_vm import PureVM
  sig=json.loads((HERE.parent/'source/IFix/HeroSkin_4/resolved-signatures.json').read_text())['methods']
  vm=PureVM(self.patch,sig)
  for key in ('NVH-LOCAL-TEST-12345','nvh-local-test-12345','AOV-LOCAL-TEST-12345','LMHT-LOCAL-TEST-12345'):
   self.assertTrue(vm.run(32,[key]),key)
  for text in ('NVH-a b c d e','hello','NVH-','NVH-'+('X'*60)):
   self.assertFalse(vm.run(32,[text]),text)

if __name__=='__main__':unittest.main()
