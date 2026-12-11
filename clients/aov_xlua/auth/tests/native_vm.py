"""Execute AOV IFix GET bridge; API models are not an IL2CPP/device test."""
import base64,io,json,subprocess,uuid
from capture_startup import StartupVM,ROOT
from pure_vm import ManagedError,Ref
from ifix_source import restore

class Handle:
 def __init__(self,kind):self.kind=kind;self.disposes=0;self.aborted=False

class NativeVM(StartupVM):
 def __init__(self,on_send=None):
  patch=restore(json.loads((ROOT/'auth/build/IFix/HeroSkin_4/patch.json').read_text()))
  sig=json.loads((ROOT/'source/IFix/HeroSkin_4/resolved-signatures.json').read_text())['methods']
  super().__init__(patch,sig)
  self.on_send=on_send;self.handles=[];self.prefs={};self.scripts=[];self.fail=None;self.game_messages=[]
 def initial_locals(self,count):return [object()for _ in range(count)]
 def exception_matches(self,h,e):return h[1]!=42 or e.native_type=='System.Net.WebException'
 def cast(self,value,index):
  if value is None:return value
  name=self.patch['types'][index].split(',')[0]
  expected={'System.Net.HttpWebRequest':'request','System.Net.HttpWebResponse':'response','System.Net.WebResponse':'response','System.IO.Stream':'stream','System.IO.MemoryStream':'memory','System.IAsyncResult':'async'}
  valid=isinstance(value,str)if name=='System.String'else isinstance(value,list)if name in ['System.Object[]','System.Byte[]']else isinstance(value,Handle)and value.kind==expected.get(name)
  if not valid:raise ManagedError('System.InvalidCastException')
  return value
 def external(self,index,args):
  info=self.signatures[index];owner,name=info['owner'],info['name']
  if self.fail==(owner,name):raise ManagedError('System.MissingMethodException')
  if owner=='UnityEngine.PlayerPrefs':
   if name=='SetString':self.prefs[args[0]]=args[1];return None
   if name=='GetString':return self.prefs.get(args[0],args[1])
   if name=='DeleteKey':self.prefs.pop(args[0],None);return None
  if owner=='System.Exception'and name=='GetBaseException':return args[0]
  if owner=='System.Object'and name=='GetType':return args[0].native_type
  if owner=='System.Object'and name=='ToString'and isinstance(args[0],str):return args[0]
  if owner=='System.Guid':
   if name=='NewGuid':return uuid.uuid4().hex
   if name=='ToString':return args[0].get()if isinstance(args[0],Ref)else args[0]
  if owner=='XLua.LuaEnv'and name=='DoString':
   code=bytes(args[1]).decode()
   assert code.startswith("rawset(_G,'NVH_AOV_RESULT',"),'No Lua reads, returned functions or userdata allowed'
   self.scripts.append({'source':code,'chunk':args[2]});return None
  assert not owner.startswith('XLua.LuaFunction')
  if owner=='Assets.Scripts.GameSystem.CChatNetUT'and name=='Send_Lobby_Chat':self.game_messages.append(args[0]);return None
  if owner=='System.Net.WebRequest':
   if name=='Create':
    h=Handle('request');h.url=args[0];h.headers={};h.ready=False;self.handles.append(h);return h
   h=args[0]
   if name=='set_Method':h.method=args[1]
   elif name=='set_Proxy':h.proxy=args[1]
   elif name=='get_Headers':return h.headers
   elif name=='BeginGetResponse':
    a=Handle('async');a.request=h;a.phase='response'
    if self.on_send:
     h.code,h.body=self.on_send(h.url,h.headers);h.ready=True
    return a
   elif name=='EndGetResponse':
    r=Handle('response');r.code=h.code;r.body=h.body;self.handles.append(r)
    if r.code>=400:
     e=ManagedError('System.Net.WebException');e.response=r;raise e
    return r
   elif name=='Abort':h.aborted=True
   else:raise NotImplementedError(name)
   return None
  if owner=='System.Collections.Specialized.NameValueCollection'and name=='Add':args[0][args[1]]=args[2];return None
  if owner=='System.IAsyncResult'and name=='get_IsCompleted':return args[0].request.ready if args[0].phase=='response'else True
  if owner=='System.Net.WebException'and name=='get_Response':return getattr(args[0],'response',None)
  if owner=='System.Net.WebResponse'and name=='GetResponseStream':
   s=Handle('stream');s.data=io.BytesIO(args[0].body);self.handles.append(s);return s
  if owner=='System.Net.HttpWebResponse'and name=='get_StatusCode':return args[0].code
  if owner=='System.IO.Stream':
   if name=='BeginRead':
    stream,buffer,start,count,callback,state=args;chunk=stream.data.read(count);buffer[start:start+len(chunk)]=chunk
    a=Handle('async');a.phase='read';a.count=len(chunk);return a
   if name=='EndRead':return args[1].count
   if name=='Write':args[0].data.extend(args[1][args[2]:args[2]+args[3]]);return None
  if owner=='System.IO.MemoryStream':
   if name=='.ctor':
    h=Handle('memory');h.data=bytearray();self.handles.append(h);return h
   if name=='get_Length':return len(args[0].data)
   if name=='ToArray':return list(args[0].data)
   if name=='Write':args[0].data.extend(args[1][args[2]:args[2]+args[3]]);return None
  if owner=='System.IDisposable'and name=='Dispose':args[0].disposes+=1;return None
  return super().external(index,args)
 def step(self,operation,payload):
  self.scripts=[];self.prefs.pop('NVHMOD.AOV.http.error',None)
  self.run(42,[object(),'/__nvh_aov_v1:'+operation+':'+payload])
  assert not self.game_messages,'Private payload must never be sent to game chat'
  return {'scripts':self.scripts,'trace':self.prefs.get('NVHMOD.AOV.http.trace',''),'error':self.prefs.get('NVHMOD.AOV.http.error','')}
 def rpc(self,data):return self.step(data['operation'],data['payload'])
 def parse(self,packet):
  # Execute the EXACT generated output chunk in real Lua. No mock publisher.
  code="local J=dofile("+json.dumps(str(ROOT/'auth/vendor/json.lua'))+");"
  code+=''.join(x['source']+'\n'for x in packet['scripts'])
  code+='print(J.encode(NVH_AOV_RESULT))'
  p=subprocess.run([str(ROOT/'vendor/lua-5.3.6/src/lua'),'-'],input=code,text=True,capture_output=True,timeout=5)
  assert p.returncode==0,p.stderr
  return json.loads(p.stdout)
