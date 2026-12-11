import json
from pathlib import Path
import random
import sys
import unittest
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'));sys.path.insert(0,str(ROOT/'reading'))
from ifix_source import assemble_module
from recovered_algorithms import bytes_to_limbs,limbs_to_bytes,montgomery_multiply,rsa_wrap_exchange_key,decode_literal
from pure_vm import PureVM

class CryptoAlgorithmsTest(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  directory=ROOT/'source/IFix/HeroSkin_4';cls.patch,_=assemble_module(directory)
  sig=json.loads((directory/'resolved-signatures.json').read_text());cls.vm=PureVM(cls.patch,sig['methods'])
  cls.modulus=bytes.fromhex(decode_literal(cls.patch['strings'][11]));cls.r2=bytes.fromhex(decode_literal(cls.patch['strings'][12]))
 def test_embedded_rsa_constants(self):
  modulus=int.from_bytes(self.modulus,'big')
  self.assertEqual((bytes_to_limbs(self.modulus)[0]*230750563)&0xffffffff,0xffffffff)
  self.assertEqual(int.from_bytes(self.r2,'big'),pow(2,4096,modulus))
 def test_limb_converters_against_vm(self):
  rng=random.Random(1114)
  for _ in range(20):
   raw=rng.randbytes(256);limbs=bytes_to_limbs(raw)
   self.assertEqual(self.vm.run(11,[list(raw)]),limbs)
   self.assertEqual(bytes(self.vm.run(14,[limbs])),raw)
   self.assertEqual(limbs_to_bytes(limbs),raw)
 def test_montgomery_against_integer_arithmetic(self):
  rng=random.Random(13)
  for _ in range(80):
   modulus=rng.getrandbits(2048)|1|(1<<2047);a=rng.randrange(modulus);b=rng.randrange(modulus)
   n=bytes_to_limbs(modulus.to_bytes(256,'big'));inverse=(-pow(n[0],-1,1<<32))&0xffffffff
   got=montgomery_multiply(bytes_to_limbs(a.to_bytes(256,'big')),bytes_to_limbs(b.to_bytes(256,'big')),n,inverse)
   self.assertEqual(int.from_bytes(limbs_to_bytes(got),'big'),a*b*pow(1<<2048,-1,modulus)%modulus)
 def test_montgomery_against_vm(self):
  rng=random.Random(1313);n=bytes_to_limbs(self.modulus);modulus=int.from_bytes(self.modulus,'big')
  for _ in range(3):
   a=bytes_to_limbs(rng.randrange(modulus).to_bytes(256,'big'));b=bytes_to_limbs(rng.randrange(modulus).to_bytes(256,'big'))
   self.assertEqual(self.vm.run(13,[a,b,n,230750563]),montgomery_multiply(a,b,n,230750563))
 def test_rsa_wrap_against_vm_and_pow(self):
  message=b'owned-offline-test';padding=bytes(i%256 for i in range(253-len(message)))
  class Rng:
   def fill(self,array):self.assert_size=len(array);array[:]=padding
  actual=self.vm.run(10,[list(message),Rng()])
  human=rsa_wrap_exchange_key(message,padding,self.modulus,self.r2)
  self.assertEqual(actual,human)
  em=b'\x00\x02'+bytes(v if v else((i&126)|1)for i,v in enumerate(padding))+b'\x00'+message
  expected=pow(int.from_bytes(em,'big'),65537,int.from_bytes(self.modulus,'big')).to_bytes(256,'big').hex()
  self.assertEqual(human,expected)

if __name__=='__main__':unittest.main()
