"""Run original IFix with modeled BCL/Unity APIs; no game code or network runs."""
import hashlib,hmac,json,sys,urllib.parse
from pathlib import Path
from cryptography.hazmat.primitives import padding
from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'baseline/tools'))
sys.path.insert(0,str(ROOT/'baseline/tests'))
from ifix_source import assemble_module
from pure_vm import PureVM,Ref,ManagedError

class Handle:
 def __init__(self,kind):self.kind=kind;self.values={};self.disposed=0

class OriginalVM(PureVM):
 def __init__(self):
  directory=ROOT/'baseline/source/IFix/HeroSkin_4'
  patch,_=assemble_module(directory)
  super().__init__(patch,json.loads((directory/'resolved-signatures.json').read_text())['methods'])
  self.now=1800000000;self.gpu='Synthetic GPU';self.os='Synthetic OS';self.width=1280;self.height=720
  self.events=[];self.objects={};self.handles=[];self.buffers=[];self.lua_chunks=[];self.fail_lua=False;self.fail_patch=False
 def run(self,bid,args,limit=1000000):
  if bid==21:
   # The metadata parser itself is outside this response-routing test.
   self.events.append(('metadata',args[0]));return None
  return super().run(bid,args,limit)
 def new_handle(self,kind):
  h=Handle(kind);self.handles.append(h);return h
 def external(self,index,args):
  info=self.signatures[index];owner,name=info['owner'],info['name']
  if owner=='System.String'and name=='Concat':return ''.join(''if v is None else str(v)for v in(args[0]if len(args)==1 else args))
  if owner in ('System.Int32','System.Int64')and name=='ToString':return str(args[0].get()if isinstance(args[0],Ref)else args[0])
  if owner=='System.Uri'and name=='EscapeDataString':return urllib.parse.quote(args[0],safe='-._~')
  if owner=='System.DateTime':
   if name=='get_UtcNow':return self.now
   if name=='.ctor':return 0
   if name=='op_Subtraction':return args[0]-args[1]
  if owner=='System.TimeSpan'and name=='get_TotalSeconds':return args[0].get()if isinstance(args[0],Ref)else args[0]
  if owner=='UnityEngine.SystemInfo':
   if name=='get_graphicsDeviceName':return self.gpu
   if name=='get_operatingSystem':return self.os
  if owner=='UnityEngine.Screen':return self.width if name=='get_width'else self.height
  if owner=='System.BitConverter'and name in ('ToInt32','ToUInt32'):
   return int.from_bytes(bytes(args[0][args[1]:args[1]+4]),'little',signed=name=='ToInt32')
  if owner=='System.Security.Cryptography.SHA256Managed'and name=='.ctor':return self.new_handle('sha256')
  if owner=='System.Security.Cryptography.HMACSHA256'and name=='.ctor':
   h=self.new_handle('hmac');h.values['key']=bytes(args[0]);return h
  if owner=='System.Security.Cryptography.HashAlgorithm'and name=='ComputeHash':
   h,raw=args;raw=bytes(raw)
   return list(hashlib.sha256(raw).digest()if h.kind=='sha256'else hmac.digest(h.values['key'],raw,'sha256'))
  if owner=='System.Security.Cryptography.RijndaelManaged'and name=='.ctor':return self.new_handle('aes')
  if owner=='System.Security.Cryptography.SymmetricAlgorithm':
   h=args[0]
   if name.startswith('set_'):h.values[name[4:]]=bytes(args[1])if name in ('set_Key','set_IV')else args[1];return None
   if name=='CreateDecryptor':
    assert h.values['KeySize']==256 and h.values['BlockSize']==128 and h.values['Mode']==1 and h.values['Padding']==2
    d=self.new_handle('decryptor');d.values=dict(h.values);return d
  if owner=='System.Security.Cryptography.ICryptoTransform'and name=='TransformFinalBlock':
   h,raw,start,count=args;d=Cipher(algorithms.AES(h.values['Key']),modes.CBC(h.values['IV'])).decryptor()
   data=d.update(bytes(raw[start:start+count]))+d.finalize()
   try:
    u=padding.PKCS7(128).unpadder();plain=u.update(data)+u.finalize()
   except ValueError:raise ManagedError('System.Security.Cryptography.CryptographicException')from None
   result=list(plain);self.buffers.append(result);return result
  if owner=='System.IDisposable'and name=='Dispose':args[0].disposed+=1;return None
  if owner=='System.Text.Encoding'and name=='GetString':return bytes(args[1]if len(args)==2 else args[1][args[2]:args[2]+args[3]]).decode('utf8',errors='replace')
  if owner=='UnityEngine.GameObject':
   if name=='Find':return self.objects.get(args[0])
   if name=='.ctor':
    g=self.new_handle('gameobject');g.values['name']=args[0];self.objects[args[0]]=g;self.events.append(('marker',args[0]));return g
  if owner=='UnityEngine.Object':
   if name=='op_Equality':return args[0]is args[1]
   if name=='op_Inequality':return args[0]is not args[1]
   if name=='DontDestroyOnLoad':return None
   if name=='Destroy':self.objects.pop(args[0].values['name'],None);self.events.append(('destroy_marker',None));return None
  if owner=='Assets.LuaAdapter.LuaRoot':
   if name=='set_GcloudEnableUnloadLua':self.events.append(('disable_lua_unload',args[0]));return None
   if name=='get_LuaEnv':return 'modeled LuaEnv'
  if owner=='XLua.LuaEnv'and name=='DoString':
   raw=bytes(args[1]);self.lua_chunks.append(raw)
   is_gate=raw.startswith(b"_G['")
   self.events.append(('gate_clear'if is_gate and raw.endswith(b'=nil')else 'gate_set'if is_gate else 'lua',raw))
   if not is_gate and self.fail_lua:raise ManagedError('XLua.LuaException')
   return []
  if owner=='System.IO.MemoryStream'and name=='.ctor':
   h=self.new_handle('stream');h.values['bytes']=bytes(args[0]);return h
  if owner=='IFix.Core.PatchManager'and name=='Load':
   raw=args[0].values['bytes'];self.events.append(('ifix',raw))
   if self.fail_patch:raise ManagedError('System.InvalidOperationException')
   return 'modeled IFix VM'
  return super().external(index,args)

class FixedRng:
 def __init__(self):self.position=0
 def fill(self,dest):
  dest[:]=[(self.position+i)%256 for i in range(len(dest))];self.position+=len(dest)
