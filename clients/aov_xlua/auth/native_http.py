"""AOV GET/APM transport: native state, string inputs/results, no XLua userdata."""
import copy,json
from pathlib import Path
COMMAND='/__nvh_aov_v1:'
ABI='aov-xlua-5013-v1'

def generate(x,signatures,Asm,OPS,string,endpoint):
 proof=json.loads((Path(__file__).parent/'native-http-proof.json').read_text())
 def typ(value):
  if value not in x['types']:x['types'].append(value)
  return x['types'].index(value)
 methods={}
 for p in proof['methods']:
  rec=copy.deepcopy(p['record']);rec['declType']=typ(p['owner'])
  rec['params']=[{'isName':False,'id':typ(v['name']),'name':''}for v in rec['params']]
  i=len(x['methods']);x['methods'].append(rec);owner=p['owner'].split(',')[0]
  methods[(owner,p['record']['name'],len(p['parameters']))]=i
  signatures.append({**{k:v for k,v in p.items()if k not in ('owner','record')},'owner':owner,'name':p['record']['name'],'resolved':True})
 def tid(name):return next(i for i,t in enumerate(x['types'])if t.split(',')[0]==name)
 def find(owner,name,params):return next(i for i,v in enumerate(signatures)if v.get('owner')==owner and v.get('name')==name and v.get('parameters')==params)
 substring=find('System.String','Substring',['System.Int32'])
 substring2=find('System.String','Substring',['System.Int32','System.Int32'])
 indexof=find('System.String','IndexOf',['System.Char','System.Int32'])
 equals=find('System.String','Equals',['System.String','System.String','System.StringComparison'])
 intstring=find('System.Int32','ToString',[])
 concatarray=find('System.String','Concat',['System.String[]'])
 def ext(a,index,count=0):a.emit('CallExtern',(count<<16)|index)
 def call(a,index,count=0):a.emit('Call',(count<<16)|index)
 def api(a,owner,name,count):ext(a,methods[(owner,name,count-1)],count)
 def trace(a,value):a.emit('Ldstr',string('NVHMOD.AOV.http.trace')).emit('Ldstr',string(value));ext(a,83,2)
 def stage(a,value):a.emit('Ldstr',string('NVH-AOV-'+value)).emit('Stloc',13);trace(a,value)
 def load(a,index,local,typeid=None):
  a.emit('Ldloc',3).emit('Ldc_I4',index).emit('Ldelem_Ref')
  if typeid is not None:a.emit('Castclass',typeid)
  a.emit('Stloc',local)
 def store(a,index,local=None,text=None):
  a.emit('Ldloc',3).emit('Ldc_I4',index)
  if local is not None:a.emit('Ldloc',local)
  else:a.emit('Ldstr',string(text))
  a.emit('Stelem_Ref')
 def match(a,local,value,label):
  a.emit('Ldloc',local).emit('Ldstr',string(value)).emit('Ldc_I4',4);ext(a,equals,3);a.emit('Brtrue',label)
 # One VM-owned Object[] slot; -1 is ~0, measured in native Ldsfld/Stsfld.
 assert x['fsvm']==[]
 x['fsvm']=[[68,-1]]
 a=Asm(locals=22,stack=8)
 for i in range(22):a.emit('Ldnull').emit('Stloc',i)
 for i in [10,11,20]:a.emit('Ldc_I4',0).emit('Stloc',i)
 for i in [12,14]:a.emit('Ldstr',4).emit('Stloc',i)
 stage(a,'INIT')
 a.label('try')
 # Input comes from an intercepted local command. Never read Lua state here.
 a.emit('Ldarg',0).emit('Ldc_I4',58).emit('Ldc_I4',len(COMMAND));ext(a,indexof,3);a.emit('Stloc',2)
 a.emit('Ldloc',2).emit('Ldc_I4',len(COMMAND)).emit('Blt','failure')
 a.emit('Ldarg',0).emit('Ldc_I4',len(COMMAND)).emit('Ldloc',2).emit('Ldc_I4',len(COMMAND)).emit('Sub');ext(a,substring2,3);a.emit('Stloc',0)
 a.emit('Ldarg',0).emit('Ldloc',2).emit('Ldc_I4',1).emit('Add');ext(a,substring,2);a.emit('Stloc',1)
 a.emit('Ldsfld',-1).emit('Castclass',68).emit('Stloc',3)
 for op in ['install','challenge','login','refresh']:match(a,0,op,'start')
 match(a,0,'poll','existing');match(a,0,'cancel','existing');stage(a,'ACTION');a.emit('Br','failure')
 a.label('start');stage(a,'BUSY');a.emit('Ldloc',3).emit('Brtrue','failure')
 a.emit('Ldloc',1);ext(a,9,1);a.emit('Brtrue','failure')
 length=find('System.String','get_Length',[])
 a.emit('Ldloc',1);ext(a,length,1);a.emit('Ldc_I4',10924).emit('Bgt','failure')
 a.emit('Ldc_I4',8).emit('Newarr',14).emit('Stloc',3)
 a.emit('Ldc_I4',1).emit('Stloc',20)
 a.emit('Ldloca',16).emit('Initobj',28);ext(a,28);a.emit('Stloc',16)
 a.emit('Ldloca',16).emit('Ldstr',9);ext(a,29,2);a.emit('Stloc',14)
 store(a,0,14);store(a,7,text='response');a.emit('Ldloc',3).emit('Stsfld',-1)
 stage(a,'CREATE');a.emit('Ldstr',string(endpoint+'/api/aov/v1/auth/')).emit('Ldloc',0).emit('Ldstr',4);ext(a,45,3);ext(a,52,1);a.emit('Castclass',45).emit('Stloc',4);store(a,1,4)
 a.emit('Ldloc',4).emit('Ldstr',34);ext(a,53,2)
 a.emit('Ldloc',4).emit('Ldnull');ext(a,54,2)
 stage(a,'HEADERS');a.emit('Ldloc',4);ext(a,55,1)
 a.emit('Ldstr',string('X-Resource-Manifest-Context')).emit('Ldloc',1);ext(a,56,3)
 stage(a,'SEND');a.emit('Ldloc',4).emit('Ldnull').emit('Ldnull');ext(a,57,3);a.emit('Stloc',5);store(a,2,5)
 a.emit('Br','pending')
 a.label('existing');stage(a,'STALE');a.emit('Ldloc',3).emit('Brfalse','failure');load(a,0,14,6)
 a.emit('Ldloc',1).emit('Ldloc',14).emit('Ldc_I4',4);ext(a,equals,3);a.emit('Brfalse','failure')
 a.emit('Ldc_I4',1).emit('Stloc',20);match(a,0,'cancel','failure')
 load(a,1,4,45);load(a,2,5,49)
 stage(a,'POLL');a.emit('Ldloc',5);api(a,'System.IAsyncResult','get_IsCompleted',1);a.emit('Brfalse','pending')
 load(a,7,21,6);match(a,21,'response','response');match(a,21,'read','read')
 stage(a,'PHASE');a.emit('Br','failure')
 a.label('response');stage(a,'RESPONSE')
 a.label('response_try').emit('Ldloc',4).emit('Ldloc',5);ext(a,61,2);a.emit('Stloc',6).emit('Br','begin_read')
 a.label('response_catch').emit('Stloc',15).emit('Ldloc',15);ext(a,67,1);a.emit('Stloc',6)
 a.emit('Ldloc',6).emit('Brfalse','failure')
 a.label('begin_read');store(a,3,6)
 a.emit('Ldloc',6);ext(a,62,1);a.emit('Stloc',7);store(a,4,7)
 a.emit('Ldloc',7).emit('Brfalse','failure')
 a.emit('Newobj',(0<<16)|63).emit('Stloc',8);store(a,5,8)
 a.emit('Ldc_I4',8192).emit('Newarr',15).emit('Stloc',9);store(a,6,9);store(a,7,text='read')
 a.emit('Br','next_read')
 a.label('read');stage(a,'READ');load(a,4,7,53);load(a,5,8,54);load(a,6,9,18)
 a.emit('Ldloc',7).emit('Ldloc',5);api(a,'System.IO.Stream','EndRead',2);a.emit('Stloc',10)
 a.emit('Ldloc',10).emit('Ldc_I4',0).emit('Blt','failure').emit('Ldloc',10).emit('Brfalse','complete')
 a.emit('Ldloc',8).emit('Ldloc',9).emit('Ldc_I4',0).emit('Ldloc',10);ext(a,65,4)
 stage(a,'SIZE');a.emit('Ldloc',8);api(a,'System.IO.MemoryStream','get_Length',1)
 a.emit('Ldc_I4',131072).emit('Conv_I8').emit('Bgt','failure')
 a.label('next_read');a.emit('Ldloc',7).emit('Ldloc',9).emit('Ldc_I4',0).emit('Ldc_I4',8192).emit('Ldnull').emit('Ldnull');api(a,'System.IO.Stream','BeginRead',6);a.emit('Stloc',5);store(a,2,5)
 a.emit('Br','pending')
 a.label('complete');stage(a,'COMPLETE');load(a,3,6,tid('System.Net.HttpWebResponse'))
 a.emit('Ldloc',6);api(a,'System.Net.HttpWebResponse','get_StatusCode',1);a.emit('Conv_I4').emit('Stloc',11)
 a.emit('Ldloc',8);ext(a,66,1);a.emit('Stloc',9)
 ext(a,12);a.emit('Ldloc',9).emit('Ldc_I4',0).emit('Ldloc',9).emit('Ldlen').emit('Conv_I4');ext(a,68,4);a.emit('Stloc',12)
 a.emit('Ldloc',3);call(a,47,1);a.emit('Ldnull').emit('Stsfld',-1)
 a.emit('Ldc_I4',0).emit('Stloc',20).emit('Ldstr',4).emit('Stloc',13).emit('Br','publish')
 a.label('pending');a.emit('Ldc_I4',-1).emit('Stloc',11).emit('Ldstr',4).emit('Stloc',13).emit('Br','publish')
 a.label('catch').emit('Stloc',15)
 a.emit('Ldloc',13).emit('Ldstr',string(': ')).emit('Ldloc',15);api(a,'System.Exception','GetBaseException',1);api(a,'System.Object','GetType',1);ext(a,51,1);ext(a,45,3);a.emit('Stloc',13)
 a.label('failure').emit('Ldloc',20).emit('Brfalse','failed')
 a.emit('Ldloc',3);call(a,47,1);a.emit('Ldnull').emit('Stsfld',-1)
 a.label('failed').emit('Ldc_I4',0).emit('Stloc',20).emit('Ldc_I4',0).emit('Stloc',11)
 a.label('publish');trace(a,'WRITE')
 # Original client writes Lua result chunks successfully; there is no return
 # value, LuaFunction.Call, object[] return or userdata conversion here.
 a.label('publish_try').emit('Ldc_I4',9).emit('Newarr',6).emit('Stloc',18)
 pieces=["rawset(_G,'NVH_AOV_RESULT',{id='",14,"',code=",11,",text='",12,"',error='",13,"'})"]
 for i,piece in enumerate(pieces):
  a.emit('Ldloc',18).emit('Ldc_I4',i)
  if isinstance(piece,str):a.emit('Ldstr',string(piece))
  elif piece==11:a.emit('Ldloca',11);ext(a,intstring,1)
  else:a.emit('Ldloc',piece);call(a,34,1)
  a.emit('Stelem_Ref')
 a.emit('Ldloc',18);ext(a,concatarray,1);a.emit('Stloc',17)
 ext(a,99);ext(a,12);a.emit('Ldloc',17);ext(a,24,2)
 a.emit('Ldstr',string('@ui_res')).emit('Ldnull');ext(a,101,4);a.emit('Pop').emit('Br','done')
 a.label('publish_catch').emit('Stloc',15)
 a.emit('Ldstr',string('NVHMOD.AOV.http.error')).emit('Ldstr',string('NVH-AOV-WRITE: ')).emit('Ldloc',15);api(a,'System.Exception','GetBaseException',1);api(a,'System.Object','GetType',1);ext(a,51,1);a.emit('Ldstr',4);ext(a,45,3);ext(a,83,2)
 a.emit('Ldloc',20).emit('Brfalse','done').emit('Ldloc',3);call(a,47,1);a.emit('Ldnull').emit('Stsfld',-1)
 a.label('done').emit('Ret',0)
 handlers=[[0,42,a.labels['response_try'],a.labels['response_catch'],a.labels['response_catch'],a.labels['begin_read']],
 [0,14,a.labels['try'],a.labels['catch'],a.labels['catch'],a.labels['publish']],
 [0,14,a.labels['publish_try'],a.labels['publish_catch'],a.labels['publish_catch'],a.labels['done']]]
 c=Asm(locals=1,stack=2);hs=[]
 c.emit('Ldarg',0).emit('Brfalse','done')
 for index in [1,4,3,5]:
  label='close'+str(index)
  c.emit('Ldarg',0).emit('Ldc_I4',index).emit('Ldelem_Ref').emit('Stloc',0).emit('Ldloc',0).emit('Brfalse',label+'end')
  c.label(label+'try').emit('Ldloc',0)
  ext(c,60 if index==1 else 26,1)
  c.emit('Br',label+'end').label(label+'catch').emit('Pop').label(label+'end')
  hs.append([0,14,c.labels[label+'try'],c.labels[label+'catch'],c.labels[label+'catch'],c.labels[label+'end']])
 c.label('done').emit('Ret',0)
 assert len(x['blocks'])==46
 x['blocks'].extend([a.block(handlers),c.block(hs)]);x['nextAlloc']=48
 return methods,proof
