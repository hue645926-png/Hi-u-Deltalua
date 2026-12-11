"""Evaluate the compiled startup VM path to capture the exact DoString inputs."""
import json
from pathlib import Path
import sys
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'baseline/tests'))
sys.path.insert(0,str(ROOT/'baseline/reading'))
sys.path.insert(0,str(ROOT/'baseline/tools'))
from pure_vm import PureVM,Ref
from ifix_source import restore

class StartupVM(PureVM):
 def __init__(self,patch,signatures):
  super().__init__(patch,signatures);self.program=[];self.env=object()
 def external(self,index,args):
  info=self.signatures[index];owner,name=info['owner'],info['name']
  if owner=='Assets.LuaAdapter.LuaRoot'and name=='get_LuaEnv':return self.env
  if owner=='System.Text.Encoding'and name=='GetBytes':return list(args[1].encode('utf-8'))
  if owner=='XLua.LuaEnv'and name=='DoString':
   assert args[0]is self.env
   self.program.append({'chunk':args[2],'source':bytes(args[1]).decode('utf-8')})
   return []
  if owner=='System.String'and name=='Concat':
   values=args[0]if len(args)==1 and isinstance(args[0],list)else args
   return ''.join(''if value is None else str(value)for value in values)
  if owner=='System.Int32'and name=='ToString':return str(args[0].get()if isinstance(args[0],Ref)else args[0])
  if owner=='UnityEngine.SystemInfo'and name=='get_deviceUniqueIdentifier':return 'synthetic-native-device-0001'
  if owner=='UnityEngine.SystemInfo'and name=='get_deviceModel':return 'mock iOS'
  if owner=='System.Security.Cryptography.RNGCryptoServiceProvider'and name=='.ctor':return object()
  if owner=='UnityEngine.GameObject'and name=='Find':return None
  if owner=='UnityEngine.Object'and name=='op_Equality':return args[0]==args[1]
  if owner=='UnityEngine.Object'and name=='op_Inequality':return args[0]!=args[1]
  if owner=='UnityEngine.PlayerPrefs'and name in ('DeleteKey','Save'):return None
  return super().external(index,args)

def capture():
 patch=restore(json.loads((ROOT/'auth/build/IFix/HeroSkin_4/patch.json').read_text()))
 signatures=json.loads((ROOT/'source/IFix/HeroSkin_4/resolved-signatures.json').read_text())['methods']
 vm=StartupVM(patch,signatures)
 vm.run(2,[])
 return vm.program

def capture_command(command='/key NVH-VM-CAPTURE-KEY'):
 patch=restore(json.loads((ROOT/'auth/build/IFix/HeroSkin_4/patch.json').read_text()))
 signatures=json.loads((ROOT/'source/IFix/HeroSkin_4/resolved-signatures.json').read_text())['methods']
 vm=StartupVM(patch,signatures)
 assert vm.run(38,[command])==1
 return vm.program

if __name__=='__main__':
 output=ROOT/'auth/build/startup-program.json'
 output.write_text(json.dumps({'startup':capture(),'submit':capture_command()},ensure_ascii=False,indent=2)+'\n')
 print(output)
