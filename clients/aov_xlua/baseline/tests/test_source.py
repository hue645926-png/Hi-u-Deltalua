import copy
import hashlib
import importlib.util
import json
from pathlib import Path
import random
import string
import sys
import tempfile
import unittest

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'));sys.path.insert(0,str(ROOT/'reading'))
from ifix_source import assemble_module,assemble_method,dump_module,restore,NAMES
from vm_decode import records
from ifix_stack_cfg import validate
from recovered_algorithms import hex_nibble,decode_literal,escape_lua_string,looks_like_license_key,parse_key_command
from pure_vm import PureVM,Ref

class SourceTest(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.modules={}
  for folder in sorted((ROOT/'source/IFix').iterdir()):
   patch,raw=assemble_module(folder);sig=json.loads((folder/'resolved-signatures.json').read_text());cls.modules[folder.name]=(patch,raw,sig)
  p,_,s=cls.modules['HeroSkin_4'];cls.vm=PureVM(p,s['methods']);cls.cfg=json.loads((ROOT/'config/project.json').read_text())
 def test_all_95_methods_roundtrip(self):
  count=0
  for name,(patch,raw,sig)in self.modules.items():
   with tempfile.TemporaryDirectory()as temp:
    folder=Path(temp)/name;dump_module(patch,sig,folder);again,binary=assemble_module(folder)
    self.assertEqual(patch,again);self.assertEqual(raw,binary);count+=len(patch['blocks'])
  self.assertEqual(count,95)
 def test_all_control_flow_targets_and_handlers(self):
  for name,(patch,raw,sig)in self.modules.items():
   for bid,b in enumerate(patch['blocks']):
    rows=records(b,NAMES);starts={r['pc']for r in rows};end=len(b['instrs'])//2
    for r in rows:
     if r['name']in ('Br','Brtrue','Brfalse','Beq','Bne_Un','Bge','Bgt','Ble','Blt','Bge_Un','Bgt_Un','Ble_Un','Blt_Un'):self.assertIn(r['pc']+r['operand'],starts)
     if r['name']=='Leave':self.assertIn(r['operand'],starts)
     if r['name']=='Switch':self.assertTrue(set(r['targets'])<=starts)
    for h in b['handlers']:
     for pc in h[2:]:self.assertIn(pc,starts|{end})
 def test_static_stack_diagnostics_do_not_drift(self):
  actual=[]
  for name,(patch,raw,sig)in self.modules.items():
   for bid in range(len(patch['blocks'])):
    result=validate(patch,bid,sig['methods'],NAMES)
    if result['errors']:actual.append({'module':name,'block':bid,'errors':result['errors']})
  self.assertEqual(actual,self.cfg['known_static_diagnostics'])
 def test_hex_nibble_all_bytes(self):
  for code in range(256):self.assertEqual(self.vm.run(4,[code]),hex_nibble(code))
 def test_xor_all_original_literals_and_random(self):
  patch,_,_=self.modules['HeroSkin_4'];samples=[None,'','A']
  samples.extend(s for s in patch['strings']if len(s)%2==0 and s and all(c in string.hexdigits for c in s))
  rng=random.Random(5013)
  samples.extend(rng.randbytes(rng.randrange(1,50)).hex()for _ in range(100))
  for sample in samples:self.assertEqual(self.vm.run(3,[sample]),decode_literal(sample))
 def test_lua_escape_random_and_unicode(self):
  rng=random.Random(34);samples=[None,'',"a'b\\c\r\nd",'Xin chào 😀']
  samples.extend(''.join(rng.choice(string.printable+'ấềệ')for _ in range(rng.randrange(0,80)))for _ in range(300))
  for sample in samples:self.assertEqual(self.vm.run(34,[sample]),escape_lua_string(sample))
 def test_key_recognition_boundaries_and_random(self):
  rng=random.Random(32);samples=[None,'','AOV-123456','AOV-12345','NVH-1234567890','aov-1234_5678','AOV-123456😀']
  for n in range(65):samples.append('AOV-'+('X'*n))
  samples.extend(''.join(rng.choice(string.printable)for _ in range(rng.randrange(0,65)))for _ in range(400))
  for sample in samples:self.assertEqual(bool(self.vm.run(32,[sample])),looks_like_license_key(sample))
 def test_commands_roundtrip(self):
  samples=[None,'','   ','/key','!KEY',' /status ','/checkkey','/key AOV-123456789','!key\tAOV-123456789','AOV-123456789','chào mọi người','/key off','/key \'x\\\n',' /KeY   TEST-1234 ']
  for sample in samples:
   flag=[None];value=self.vm.run(39,[sample,Ref(flag,0)]);self.assertEqual((value,bool(flag[0])),parse_key_command(sample))
 def test_missing_label_rejected(self):
  with tempfile.TemporaryDirectory()as temp:
   p=Path(temp)/'invalid.ifx';p.write_text('.function M00000\nStackSpace locals=0 stack=0\nBr Missing\nRet 0\n.end\n')
   with self.assertRaises(ValueError):assemble_method(p)
 def test_source_edit_reaches_assembled_code(self):
  with tempfile.TemporaryDirectory()as temp:
   p=Path(temp)/'constant.ifx';p.write_text('.function M00000\nStackSpace locals=0 stack=1\nLdc_I4 7\nRet 1\n.end\n');first=assemble_method(p)
   p.write_text(p.read_text().replace('Ldc_I4 7','Ldc_I4 9'));second=assemble_method(p)
   self.assertNotEqual(first,second);self.assertEqual(first['instrs'][3],7);self.assertEqual(second['instrs'][3],9)
 def test_inline_nan_bits_and_switch_padding(self):
  # Inline data are bytes, including NaN payloads and unused switch padding.
  with tempfile.TemporaryDirectory()as temp:
   p=Path(temp)/'bits.ifx';p.write_text('.function M00000\nStackSpace locals=0 stack=2\nLdc_R8 bits=0x7ff8000000000001\nPop 0\nLdc_I4 0\nSwitch [Done] pad=123\nDone:\nRet 0\n.end\n');b=assemble_method(p)
   rows=records(b,NAMES);self.assertEqual(next(r for r in rows if r['name']=='Ldc_R8')['inline_hex'],'010000000000f87f')
   switch=next(r for r in rows if r['name']=='Switch');self.assertEqual(b['instrs'][(switch['pc']+1)*2+1],123)

if __name__=='__main__':unittest.main()
