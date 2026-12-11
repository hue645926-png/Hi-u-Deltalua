"""Interpret the real frame getter AND complete UI body, with modeled Unity APIs."""
import json
from pathlib import Path
from capture_startup import ROOT
from pure_vm import PureVM,Ref,ManagedError
from ifix_source import assemble_module

class UIObject:
 def __init__(self,name,kind='GameObject'):
  self.name,self.kind=name,kind;self.values={};self.components={};self.active=True

class MenuUIVM(PureVM):
 def __init__(self,patch=None):
  folder=ROOT/'runtime_payload/source/HeroSkin_2'
  if patch is None:patch,_=assemble_module(folder)
  super().__init__(patch,json.loads((folder/'resolved-signatures.json').read_text())['methods'])
  self.world={};self.prefs={};self.writes=[];self.touches=[];self.frame=1;self.fail=None
  self.framework=UIObject('framework');self.frame_sync=object()
  self.framework.values['_frameSynchr']=self.frame_sync
  self.calls=[]
 def run(self,bid,args,limit=1000000):
  self.calls.append((bid,list(args)))
  return super().run(bid,args,limit)
 def field_get(self,value,index):
  if isinstance(value,Ref):value=value.get()
  name=self.patch['fields'][index]['name']
  if isinstance(value,tuple):return value[{'x':0,'y':1,'z':2}[name]]
  if value is None:raise ManagedError('System.NullReferenceException')
  return value.values.get(name,0)
 def field_set(self,value,index,new_value):value.values[self.patch['fields'][index]['name']]=new_value
 def external(self,index,args):
  info=self.signatures[index];owner,name=info['owner'],info['name']
  if self.fail==(owner,name):raise ManagedError('System.InvalidOperationException')
  if owner=='System.Environment'and name=='GetEnvironmentVariable':return None
  if owner=='UnityEngine.Application'and name=='get_persistentDataPath':return '/synthetic/app'
  if owner=='System.IO.File':
   if name=='Exists':return False
   if name=='WriteAllText':self.writes.append(tuple(args));return None
  if owner=='System.String'and name=='Concat':return ''.join(map(str,args))
  if owner=='UnityEngine.PlayerPrefs':
   if name in ('GetInt','GetFloat'):return self.prefs.get(args[0],args[1])
   if name in ('SetInt','SetFloat'):self.prefs[args[0]]=args[1];return None
   if name=='Save':return None
  if owner=='UnityEngine.Resources'and name=='GetBuiltinResource':return UIObject('modeled font','Font')
  if owner=='UnityEngine.Input':
   if name=='get_touchCount':return len(self.touches)
   if name=='GetTouch':return self.touches[args[0]]
  if owner=='UnityEngine.Touch':
   touch=args[0].get()if isinstance(args[0],Ref)else args[0]
   return touch['phase'if name=='get_phase'else'position']
  if owner=='UnityEngine.Time'and name=='get_frameCount':return self.frame
  if owner=='UnityEngine.Screen':return 1280 if name=='get_width'else 840
  if owner in ('UnityEngine.Vector2','UnityEngine.Vector3','UnityEngine.Color'):
   if name=='.ctor':return tuple(args)
   if name=='get_zero':return(0.,0.)
  if owner=='UnityEngine.Object':
   if name=='op_Equality':return args[0]is args[1]
   if name=='op_Inequality':return args[0]is not args[1]
   if name=='DontDestroyOnLoad':return None
  if owner=='UnityEngine.GameObject':
   if name=='.ctor':
    go=UIObject(args[0]);self.world[go.name]=go
    for kind in args[1]:go.components[kind.split(',')[0]]=UIObject(go.name,kind.split(',')[0])
    return go
   if name=='Find':
    go=self.world.get(args[0]);return go if go and go.active else None
   go=args[0]
   if name=='SetActive':go.active=bool(args[1]);return None
   if name=='get_activeSelf':return go.active
   if name=='get_transform':
    return go.components.get('UnityEngine.RectTransform')or go.components.setdefault('UnityEngine.Transform',UIObject(go.name,'UnityEngine.Transform'))
   if name in ('GetComponent','AddComponent'):
    kind=info['return_type']
    if name=='AddComponent':go.components[kind]=UIObject(go.name,kind)
    return go.components.get(kind)
  if owner=='UnityEngine.Transform'and name=='SetParent':args[0].values['parent']=args[1];return None
  if owner.startswith('UnityEngine.')and name.startswith('set_'):
   args[0].values[name[4:]]=args[1];return None
  return super().external(index,args)
 def render_frame(self):
  result=self.run(22,[self.framework]);assert result is self.frame_sync,'Getter return must be preserved'
  self.frame+=1
  return self.world
