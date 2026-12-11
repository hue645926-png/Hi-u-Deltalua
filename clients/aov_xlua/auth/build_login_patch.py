#!/usr/bin/env python3
"""Patch original native VM7; preserve the original GUI constructor."""
import argparse,copy,hashlib,json,sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent/'baseline';SOURCE=ROOT/'source/IFix'
sys.path.insert(0,str(ROOT/'tools'))
from ifix_source import assemble_module,dump_module,jsonable
from vm_decode import records
NAMES={int(k):v for k,v in json.loads((ROOT/'tools/opcode_names.json').read_text()).items()}
OPS={v:k for k,v in NAMES.items()}
BRANCHES={'Br','Brtrue','Brfalse','Beq','Bne_Un','Bge','Bgt','Ble','Blt','Bge_Un','Bgt_Un','Ble_Un','Blt_Un'}
def digest(data):return hashlib.sha256(data).hexdigest()
def lua_module(path):return '(function()\n'+path.read_text()+'\nend)()'
class Asm:
 def __init__(self,locals=0,stack=10):self.code=[('StackSpace',(locals<<16)|stack)];self.labels={}
 def emit(self,name,arg=0):self.code.append((name,arg));return self
 def label(self,name):assert name not in self.labels;self.labels[name]=len(self.code);return self
 def block(self,handlers=()):
  code=[]
  for pc,(name,arg)in enumerate(self.code):
   if isinstance(arg,str):arg=self.labels[arg]if name=='Leave'else self.labels[arg]-pc
   code.extend([OPS[name],arg])
  return {'instrs':code,'handlers':list(handlers)}
def core_manifest(settings):
 files=['vendor/auth_client.lua','vendor/crypto.lua','vendor/json.lua','runtime.lua','unity.lua','direct_client.lua','native_transport.lua','native_http.py','native-http-proof.json','native_menu.py','lobby_ui.py','native-menu-proof.json','menu_lifecycle.lua','build_login_patch.py']
 public={k:settings[k]for k in ('endpoint','issuer','audience','public_key')}
 public.update(game='aov',client_abi='aov-xlua-5013-v1')
 public['runtime_menu_required']=True
 if settings.get('test_only'):public['test_only']=True
 core={'format':'aov5013-dedicated-server-v7','game_build':'1.64.1.1810130',
  'original_package_sha256':'38acf5517d64f077b90f221c348bbb4c28d6ed0412f032ae10db865d2833d67e',
  'baseline_hs4_ir_sha256':digest(assemble_module(SOURCE/'HeroSkin_4')[1]),
  'files':{name:digest((HERE/name).read_bytes())for name in files},'public':public,
  'runtime':{'tick_ms':50,'max_crypto_resumes':16,'work_budget_ms':1.5,'lazy_timer':True}}
 core['runtime_payload_files']={p.relative_to(HERE.parent).as_posix():digest(p.read_bytes())for p in sorted((HERE.parent/'runtime_payload').rglob('*'))if p.is_file()and('__pycache__'not in p.parts)and(p.name=='manifest.json'or 'source'in p.parts or p.name=='bundle.py')}
 core['runtime_codec_files']={name:digest((HERE.parent/name).read_bytes())for name in ['recovery/original_runtime.py','recovery/measured-build.json']}
 return core,digest(json.dumps(core,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode())
def bootstrap(config):
 body='\n'.join('local '+name+'='+lua_module(HERE/file)for name,file in [('C','vendor/crypto.lua'),('J','vendor/json.lua'),('A','vendor/auth_client.lua'),('H','native_transport.lua'),('M','menu_lifecycle.lua'),('U','unity.lua'),('R','runtime.lua'),('B','direct_client.lua')])
 encoded=json.dumps(config,sort_keys=True,separators=(',',':'))
 return "do\nif rawget(_G,'NVH_AOV_DIRECT_TAG')~="+json.dumps(config['payload_sha256'])+" then\n"+"""
 local old=rawget(_G,'NVH_AOV_AUTH')
 if old and type(old.shutdown)=='function' then old.shutdown() end
 rawset(_G,'NVH_AOV_AUTH',nil);rawset(_G,'NVH_AOV_DIRECT',nil)
"""+body+"\nlocal config=J.decode("+json.dumps(encoded)+")\n"+"""
 local client=R.new(config,U.new(config,J,C,H,M),A,C,J)
 rawset(_G,'NVH_AOV_AUTH',client);rawset(_G,'NVH_AOV_DIRECT',B.new(client))
"""+"rawset(_G,'NVH_AOV_DIRECT_TAG',"+json.dumps(config['payload_sha256'])+")\nend\nend\n"
def relocate(block,insertions,replacements=None):
 replacements=replacements or {}
 def move(pc):return pc+sum(len(code)//2 for point,code in insertions.items()if point<=pc)
 out=[]
 for rec in records(block,NAMES):
  pc=rec['pc'];out.extend(insertions.get(pc,[]))
  op,arg=replacements.get(pc,(rec['opcode'],rec['operand']))
  if rec['name']in BRANCHES and pc not in replacements:arg=move(pc+arg)-move(pc)
  elif rec['name']=='Leave'and pc not in replacements:arg=move(arg)
  out.extend([op,arg])
 return {'instrs':out,'handlers':[[h[0],h[1]]+[move(v)for v in h[2:]]for h in block['handlers']]}
def gui_tail(original):
 result=original.replace('AOV-XXXX-XXXX-XXXX','NVH-XXXX-XXXX-XXXX')
 result=result.replace("rawset(_G,'__kr_key_gui_wait',nil);", "rawset(_G,'__kr_key_gui_wait',nil); rawset(_G,'__kr_key_gui_finish',nil);")
 begin=result.index("     local okCall=pcall(function() cc:CChatNetUT_Send_Lobby_Chat('/key '..v) end);")
 end=result.index("     rawset(_G,'__kr_key_gui_wait',nil);",begin)
 finish_begin=result.index("     local resOk=",end)
 finish_end=result.index("end   end);",finish_begin)
 finish_body='     refreshLicenseCard();\n'+result[finish_begin:finish_end+3]
 assert 'closeGui();'in finish_body and "resMsg~=''"in finish_body
 popup=finish_body.index('deferCall(200,')
 after_popup=finish_body.index('     else',popup)
 finish_body=finish_body[:popup]+"pcall(function() if umInst and umInst.OpenTips then umInst:OpenTips('NVHMOD Liên Quân',false,2.0) end end);"+finish_body[after_popup:]
 header="""     local completed=false;
     local function finishAuth(okCall)
      if completed then return end; completed=true;
      rawset(_G,'__kr_key_gui_wait',nil);
      rawset(_G,'__kr_key_gui_pending',nil);
      rawset(_G,'__kr_key_gui_finish',nil);
"""
 footer="""
     end;
     rawset(_G,'__kr_key_gui_finish',finishAuth);
     local okCall=pcall(function() cc:CChatNetUT_Send_Lobby_Chat('/key '..v) end);
     if not okCall or not rawget(_G,'__kr_key_gui_pending') then finishAuth(okCall) end;
"""
 return result[:begin]+header+finish_body+footer+result[finish_end+3:]
def build(settings,dest,ir_dest,config_dest):
 core,sha=core_manifest(settings)
 config={**core['public'],'runtime':core['runtime'],'release_id':'aov-5013-auth-v7-'+sha[:12],'payload_sha256':sha}
 source=jsonable(assemble_module(SOURCE/'HeroSkin_4')[0]);x=copy.deepcopy(source)
 signatures=json.loads((SOURCE/'HeroSkin_4/resolved-signatures.json').read_text())
 def string(value):
  try:return x['strings'].index(value)
  except ValueError:x['strings'].append(value);return len(x['strings'])-1
 def ext(a,index,count=0):a.emit('CallExtern',(count<<16)|index)
 def call(a,index,count=0):a.emit('Call',(count<<16)|index)
 def execute(a,index,local_env=None):
  if local_env is None:ext(a,99)
  else:a.emit('Ldloc',local_env)
  ext(a,12);a.emit('Ldstr',index);ext(a,24,2)
  a.emit('Ldstr',string('@nvh_original_client')).emit('Ldnull');ext(a,101,4);a.emit('Pop')
 # Startup only invokes the original GUI: no SDK, network or legacy auto-login.
 a=Asm(stack=3)
 find_object=next(i for i,v in enumerate(signatures['methods'])if v.get('owner')=='UnityEngine.GameObject'and v.get('name')=='Find')
 a.emit('Ldstr',string('리소스동기화완료표식'));ext(a,find_object,1);a.emit('Brtrue','done')
 a.emit('Ldstr',4).emit('Ldstr',4).emit('Ldc_I4',1200);call(a,36,3);a.label('done').emit('Ret',0)
 x['blocks'][2]=a.block()
 # Replace original VM7, without new native externs, types, hooks or helpers.
 boot=bootstrap(config);a=Asm(locals=3,stack=5)
 a.emit('Ldarg',4).emit('Ldstr',string('NVH: Không khởi tạo được xác thực.')).emit('Stind_Ref')
 ext(a,99);a.emit('Stloc',0).emit('Ldloc',0).emit('Brfalse','done')
 a.label('try');execute(a,string(boot),0)
 a.emit('Ldarg',0);call(a,34,1);a.emit('Stloc',1)
 a.emit('Ldstr',string("assert(rawget(_G,'NVH_AOV_DIRECT'),'NVH_DIRECT_UNAVAILABLE').start('"))
 a.emit('Ldloc',1).emit('Ldstr',string("')"));ext(a,45,3);a.emit('Stloc',1)
 a.emit('Ldloc',0);ext(a,12);a.emit('Ldloc',1);ext(a,24,2)
 a.emit('Ldstr',string('@nvh_original_submit')).emit('Ldnull');ext(a,101,4);a.emit('Pop')
 a.emit('Ldarg',4).emit('Ldstr',string('NVH_PENDING')).emit('Stind_Ref').emit('Br','done')
 a.label('catch').emit('Stloc',2).emit('Ldarg',4).emit('Ldstr',string('NVH-CLIENT: ')).emit('Ldloc',2)
 ext(a,51,1);a.emit('Ldstr',4);ext(a,45,3);a.emit('Stind_Ref')
 a.label('done').emit('Ldc_I4',0).emit('Ret',1)
 x['blocks'][7]=a.block([[0,14,a.labels['try'],a.labels['catch'],a.labels['catch'],a.labels['done']]])
 startswith=next(i for i,v in enumerate(signatures['methods'])if v.get('owner')=='System.String'and v.get('name')=='StartsWith'and v.get('parameters')==['System.String','System.StringComparison'])
 old32=x['blocks'][32];assert old32['instrs'][129*2:130*2]==[OPS['CallExtern'],(3<<16)|startswith]
 inserted=[OPS['Brtrue'],6,OPS['Ldloc'],5,OPS['Ldstr'],string('NVH-'),OPS['Ldc_I4'],4,OPS['CallExtern'],(3<<16)|startswith]
 x['blocks'][32]=relocate(old32,{130:inserted})
 # Retain the original native chat handler. Let pending VM7 complete later.
 old38=x['blocks'][38]
 eq=next(i for i,v in enumerate(signatures['methods'])if v.get('owner')=='System.String'and v.get('name')=='Equals'and v.get('parameters')==['System.String','System.String','System.StringComparison'])
 logout=Asm(stack=4);execute(logout,string("local c=rawget(_G,'NVH_AOV_DIRECT');if c then c.logout() end"))
 logoutcode=[]
 for op,arg in logout.code[1:]:logoutcode.extend([OPS[op],arg])
 pending=[OPS['Ldloc'],6,OPS['Ldstr'],string('NVH_PENDING'),OPS['Ldc_I4'],4,OPS['CallExtern'],(3<<16)|eq,OPS['Brtrue'],0]
 at=140;shift=len(logoutcode)//2+len(pending)//2
 pending[-1]=(156+shift)-(at+len(logoutcode)//2+len(pending)//2-1)
 x['blocks'][38]=relocate(old38,{74:logoutcode,at:pending},{154:(OPS['Nop'],0)})
 from native_http import generate,COMMAND
 original_methods=len(x['methods']);original_types=len(x['types'])
 native_methods,proof=generate(x,signatures['methods'],Asm,OPS,string,config['endpoint'])
 from native_menu import generate_menu,PREFIX
 runtime_bundle=generate_menu(x,signatures['methods'],Asm,OPS,string)
 from lobby_ui import link_ui
 link_ui(x,signatures,string)
 g=Asm(stack=3)
 g.emit('Ldarg',0);ext(g,9,1);g.emit('Brtrue','original')
 g.emit('Ldarg',0).emit('Ldstr',string(PREFIX)).emit('Ldc_I4',4);ext(g,startswith,3);g.emit('Brfalse','original')
 g.emit('Ldarg',0);call(g,48,1);g.emit('Ldc_I4',1).emit('Ret',1).label('original')
 x['blocks'][38]=relocate(x['blocks'][38],{1:g.block()['instrs'][2:]})
 # Private local command is consumed before ordinary chat parsing. No key or
 # HTTP payload is put into the command or sent to the game's chat service.
 h=Asm(stack=3)
 h.emit('Ldarg',0);ext(h,9,1);h.emit('Brtrue','original')
 h.emit('Ldarg',0).emit('Ldstr',string(COMMAND)).emit('Ldc_I4',4);ext(h,startswith,3);h.emit('Brfalse','original')
 h.emit('Ldarg',0);call(h,46,1);h.emit('Ldc_I4',1).emit('Ret',1).label('original')
 prelude=h.block()['instrs'][2:]
 x['blocks'][38]=relocate(x['blocks'][38],{1:prelude})
 x['strings'][123]=x['strings'][123].replace('AOV-XXXX-XXXX-XXXX','NVH-XXXX-XXXX-XXXX')
 x['strings'][130]=gui_tail(x['strings'][130]).replace('Tự động ghi nhớ thiết bị cho những lần đăng nhập tiếp theo.','Đăng nhập bằng key NVHMOD; phiên được kiểm tra trực tuyến.')
 assert x['blocks'][36]==source['blocks'][36]
 assert len(x['blocks'])==52 and x['nextAlloc']==52
 assert all(x[k]==source[k]for k in x if k not in ('strings','blocks','types','methods','nextAlloc','fsvm','fields'))
 changed=[i for i,(a,b)in enumerate(zip(source['blocks'],x['blocks']))if a!=b]
 assert changed==[2,7,32,38],changed
 assert x['fsvm']==[[68,-1],[14,-1],[14,-1]]
 from ifix_stack_cfg import validate
 checks=[validate(x,i,signatures['methods'],NAMES)for i in changed+[46,47,48,49,50,51]]
 assert not any(c['errors']for c in checks),checks
 dest.mkdir(parents=True,exist_ok=True);ir_dest.mkdir(parents=True,exist_ok=True)
 from ifix_source import ROLES_HS4
 ROLES_HS4.update({2:'OpenOriginalLogin',7:'SubmitNvhFromOriginalClient'})
 for name in ('HeroSkin_1','HeroSkin_2','HeroSkin_3','HeroSkin_4'):
  value=x if name=='HeroSkin_4'else jsonable(assemble_module(SOURCE/name)[0])
  out=ir_dest/name/'patch.json';out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(value,ensure_ascii=False,indent=2)+'\n')
  sigs=signatures if name=='HeroSkin_4'else json.loads((SOURCE/name/'resolved-signatures.json').read_text());dump_module(value,sigs,HERE.parent/'source/IFix'/name)
 (dest/'bootstrap.lua').write_text(boot)
 s=x['strings'];gui=''.join([s[122],s[123],s[125],s[126],s[127],s[129],s[130]])
 (dest/'login_gui.lua').write_text(gui+s[131]);(dest/'login_gui_delayed.lua').write_text(gui+s[132]+'1200'+s[133])
 config_dest.write_text(json.dumps(config,indent=2)+'\n')
 report={'core':core,'release_id':config['release_id'],'auth_manifest_sha256':sha,'changed_blocks':changed,
  'changed_strings':[i for i,(a,b)in enumerate(zip(source['strings'],s))if a!=b],
  'added_blocks':[46,47,48,49,50,51],'runtime_sha256':runtime_bundle['runtime_sha256'],'native_gui_constructor_byte_exact':True,'existing_native_signatures_unchanged':True,'added_native_signatures':len(x['methods'])-original_methods,'added_native_types':len(x['types'])-original_types,'network_constructed_in_ifix':True,'xlua_userdata_transport':False,'lua_state_reads':False,'aov_server_module_required':True,
  'startup_sdk_scripts':0,'sdk_loaded_only_from_original_vm7':True,
  'gui_utf8_bytes':len((gui+s[131]).encode()),'stack_checks':checks,'game_runtime_verified':False}
 (dest/'patch-report.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
 print(json.dumps({k:report[k]for k in ('release_id','changed_blocks','native_gui_constructor_byte_exact','startup_sdk_scripts')}))
if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--settings',type=Path,default=HERE/'panel-settings.json');p.add_argument('--out',type=Path,default=HERE/'build');p.add_argument('--ir-out',type=Path,default=HERE/'build/IFix');p.add_argument('--config-out',type=Path,default=HERE/'client-config.json');a=p.parse_args();build(json.loads(a.settings.read_text()),a.out,a.ir_out,a.config_out)
