"""Native mount/rollback using the original VM18 and measured IFix APIs."""
import copy,json,sys
from pathlib import Path
PREFIX='/__nvh_aov_menu_v1:'

def generate_menu(x,signatures,Asm,OPS,string):
 root=Path(__file__).resolve().parents[1]
 sys.path.insert(0,str(root/'runtime_payload'))
 from bundle import build_bundle
 bundle=build_bundle();proof=json.loads((Path(__file__).parent/'native-menu-proof.json').read_text())
 def typ(name):
  if name not in x['types']:x['types'].append(name)
  return x['types'].index(name)
 added={}
 for item in proof['methods']:
  rec=copy.deepcopy(item['record']);rec['declType']=typ(item['owner'])
  rec['params']=[{'isName':False,'id':typ(v['name']),'name':''}for v in rec['params']]
  index=len(x['methods']);x['methods'].append(rec)
  owner=item['owner'].split(',')[0];added[(owner,rec['name'])]=index
  signatures.append({**{k:v for k,v in item.items()if k not in ('owner','record')},'owner':owner,'name':rec['name'],'resolved':True})
 def find(owner,name,params=None):return next(i for i,v in enumerate(signatures)if v.get('owner')==owner and v.get('name')==name and(params is None or v.get('parameters')==params))
 def ext(a,index,count=0):a.emit('CallExtern',(count<<16)|index)
 def call(a,index,count=0):a.emit('Call',(count<<16)|index)
 def match(a,local,value,target):
  a.emit('Ldloc',local).emit('Ldstr',string(value)).emit('Ldc_I4',4);ext(a,find('System.String','Equals',['System.String','System.String','System.StringComparison']),3);a.emit('Brtrue',target)
 assert len(x['blocks'])==48 and x['fsvm']==[[68,-1]]
 x['fsvm'].append([14,-1]) # Object flag; null=unmounted, string=mounted.
 x['fsvm'].append([14,-1]) # One-use mount capability, never a license token.
 # VM50 loads one original baseline patch and disposes/clears its buffers.
 c=Asm(locals=2,stack=5)
 for i in range(2):c.emit('Ldnull').emit('Stloc',i)
 c.label('try').emit('Ldarg',0);ext(c,added[('System.Convert','FromBase64String')],1);c.emit('Stloc',0)
 c.emit('Ldloc',0).emit('Ldc_I4',0).emit('Newobj',(2<<16)|find('System.IO.MemoryStream','.ctor',['System.Byte[]','System.Boolean'])).emit('Stloc',1)
 c.emit('Ldloc',1).emit('Ldc_I4',0);ext(c,find('IFix.Core.PatchManager','Load'),2);c.emit('Pop').emit('Leave','done')
 c.label('finally').emit('Ldloc',1).emit('Brfalse','clear').emit('Ldloc',1);ext(c,26,1)
 c.label('clear').emit('Ldloc',0).emit('Brfalse','finally_end').emit('Ldloc',0).emit('Ldc_I4',0).emit('Ldloc',0).emit('Ldlen').emit('Conv_I4');ext(c,14,3)
 c.label('finally_end').emit('Endfinally',-1).label('done').emit('Ret',0)
 load=c.block([[2,-1,c.labels['try'],c.labels['finally'],c.labels['finally'],c.labels['done']]])
 # VM49 removes extra hooks before restoring the two exact original modules.
 b=Asm(locals=1,stack=2);b.emit('Ldnull').emit('Stloc',0).emit('Ldnull').emit('Stsfld',-2).emit('Ldnull').emit('Stsfld',-3);handlers=[]
 for i in (1,0):
  tag='base'+str(i)
  b.label(tag+'try').emit('Ldtype',typ(bundle['bridges'][i]));ext(b,added[('System.Type','get_Assembly')],1);ext(b,added[('IFix.Core.PatchManager','Unload')],1)
  b.emit('Ldstr',string(bundle['baseline_base64'][i]));call(b,50,1);b.emit('Br',tag+'done')
  b.label(tag+'catch').emit('Stloc',0).label(tag+'done')
  handlers.append([0,14,b.labels[tag+'try'],b.labels[tag+'catch'],b.labels[tag+'catch'],b.labels[tag+'done']])
 b.emit('Ldloc',0).emit('Brfalse','done').emit('Ldloc',0).emit('Throw').label('done').emit('Ret',0)
 restore=b.block(handlers)
 # VM48 publishes a scalar Lua table; no C# objects cross the Lua boundary.
 a=Asm(locals=7,stack=10)
 for i in range(7):a.emit('Ldnull').emit('Stloc',i)
 a.emit('Ldstr',4).emit('Stloc',1).emit('Ldc_I4',0).emit('Stloc',2)
 a.emit('Ldarg',0).emit('Ldc_I4',len(PREFIX));ext(a,find('System.String','Substring',['System.Int32']),2);a.emit('Stloc',0)
 a.label('try');match(a,0,'mount','challenge');match(a,0,'unmount','unmount')
 match(a,0,'paint','paint');a.emit('Br','validate_cap')
 a.label('paint').emit('Ldsfld',-2).emit('Brfalse','invalid').emit('Ldstr',string('NVHMOD.AOV.menu.ui.calls')).emit('Ldc_I4',0);ext(a,find('UnityEngine.PlayerPrefs','GetInt',['System.String','System.Int32']),2);a.emit('Ldc_I4',1).emit('Add');call(a,51,1);a.emit('Pop').emit('Br','done')
 a.label('validate_cap').emit('Ldsfld',-3).emit('Brfalse','invalid')
 a.emit('Ldstr',string('mount_ok:')).emit('Ldsfld',-3).emit('Castclass',6).emit('Ldstr',4);ext(a,45,3);a.emit('Stloc',5)
 a.emit('Ldloc',0).emit('Ldloc',5).emit('Ldc_I4',4);ext(a,find('System.String','Equals',['System.String','System.String','System.StringComparison']),3)
 a.emit('Brtrue','mount')
 a.label('invalid')
 a.emit('Ldstr',string('NVH-MENU-OP')).emit('Stloc',1).emit('Br','publish')
 a.label('challenge').emit('Ldloca',6).emit('Initobj',28);ext(a,28);a.emit('Stloc',6).emit('Ldloca',6).emit('Ldstr',string('N'));ext(a,29,2);a.emit('Stsfld',-3)
 a.emit('Ldstr',string("do local c=rawget(_G,'NVH_AOV_AUTH');if c and c.isAuthorized() then rawset(_G,'NVH_AOV_MENU_RESULT',{challenge='"))
 a.emit('Ldsfld',-3).emit('Castclass',6).emit('Ldstr',string("'}) else rawset(_G,'NVH_AOV_MENU_RESULT',{ok=false,error='NVH-MENU-NOT-AUTHORIZED'}) end end"));ext(a,45,3);a.emit('Stloc',5)
 ext(a,99);ext(a,12);a.emit('Ldloc',5);ext(a,24,2);a.emit('Ldstr',string('@nvh_menu_authorize')).emit('Ldnull');ext(a,101,4);a.emit('Pop').emit('Br','done')
 a.label('mount').emit('Ldnull').emit('Stsfld',-3).emit('Ldsfld',-2).emit('Brtrue','success')
 a.emit('Ldstr',string(bundle['packet_base64']));ext(a,added[('System.Convert','FromBase64String')],1);a.emit('Stloc',3)
 a.emit('Ldloc',3)
 ctx=bundle['format_context']
 for value in [ctx.exchange_key_hex,ctx.nonce,ctx.device_id]:a.emit('Ldstr',string(value))
 call(a,18,4);a.emit('Brfalse','rejected').emit('Ldstr',string('mounted')).emit('Stsfld',-2).emit('Br','success')
 a.label('rejected').emit('Ldstr',string('NVH-MENU-PAYLOAD')).emit('Stloc',1);call(a,49);a.emit('Br','publish')
 a.label('unmount');call(a,49)
 a.label('success').emit('Ldc_I4',1).emit('Stloc',2).emit('Br','publish')
 a.label('catch').emit('Stloc',4)
 a.emit('Ldstr',string('NVH-MENU-LOAD: ')).emit('Ldloc',4);ext(a,find('System.Exception','GetBaseException'),1);ext(a,find('System.Object','GetType'),1);ext(a,51,1);a.emit('Ldstr',4);ext(a,45,3);a.emit('Stloc',1)
 a.label('rollback_try');call(a,49);a.emit('Br','publish')
 a.label('rollback_catch').emit('Pop').emit('Ldstr',string('NVH-MENU-ROLLBACK')).emit('Stloc',1)
 a.label('publish')
 a.emit('Ldstr',string("rawset(_G,'NVH_AOV_MENU_RESULT',{ok="));a.emit('Ldloc',2).emit('Brtrue','yes')
 a.emit('Ldstr',string('false')).emit('Br','joined')
 a.label('yes').emit('Ldstr',string('true'))
 a.label('joined').emit('Ldstr',string(",error='"));ext(a,45,3);a.emit('Stloc',5)
 a.emit('Ldloc',5).emit('Ldloc',1);call(a,34,1);a.emit('Ldstr',string("'})"));ext(a,45,3);a.emit('Stloc',5)
 a.label('write_try');ext(a,99);ext(a,12);a.emit('Ldloc',5);ext(a,24,2);a.emit('Ldstr',string('@nvh_menu_result')).emit('Ldnull');ext(a,101,4);a.emit('Pop').emit('Br','done')
 a.label('write_catch').emit('Pop').emit('Ldstr',string('NVHMOD.AOV.menu.error')).emit('Ldstr',string('NVH-MENU-WRITE'));ext(a,83,2)
 call(a,49)
 a.label('done').emit('Ret',0)
 hs=[[0,14,a.labels['try'],a.labels['catch'],a.labels['catch'],a.labels['publish']],
  [0,14,a.labels['rollback_try'],a.labels['rollback_catch'],a.labels['rollback_catch'],a.labels['publish']],
  [0,14,a.labels['write_try'],a.labels['write_catch'],a.labels['write_catch'],a.labels['done']]]
 x['blocks'].extend([a.block(hs),restore,load]);x['nextAlloc']=51
 return bundle
