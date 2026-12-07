#!/usr/bin/env python3
"""Build the complete editable Lua assembly core; optionally recompile high-level UI sources."""
import argparse,copy,hashlib,json,os,re,subprocess,sys,tempfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent/'vendor'))
from lua53_codec import Reader,dump,walk,to_custom
root=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--source',type=Path,default=root/'menu/core.lua');p.add_argument('--menu-dir',type=Path,default=root/'menu');p.add_argument('--out',type=Path,required=True);p.add_argument('--bundle-out',type=Path);p.add_argument('--verify',action='store_true');p.add_argument('--apply-ui',action='store_true');p.add_argument('--lua',default=os.environ.get('LUA','lua5.3'));p.add_argument('--luac',default=os.environ.get('LUAC','luac5.3'));a=p.parse_args()
r=subprocess.run([a.lua,str(root/'scripts/menu-source-reader.lua'),str(a.source),str(a.menu_dir/'assets'),str(root/'lua')],capture_output=True)
if r.returncode:raise SystemExit(r.stderr.decode('utf8','replace'))
data=json.loads(r.stdout)
def proto(v):
 if isinstance(v,int):v=data['prototypes'][v-1]
 constants=[]
 for c in v['constants']:
  tag=c['tag'];constants.append((tag,None if tag==0 else c['value']if tag==1 else bytes.fromhex(c['hex'])))
 return dict(source=None,first=0,last=0,params=v['params'],vararg=v['vararg'],stack=v['stack'],tag=v['tag'],code=list(v['code']),constants=constants,ups=[tuple(x)for x in v['upvalues']],subs=[proto(x)for x in v['children']],lines=[],locals=[],upnames=[])
c=dict(fmt=data['format'],size_t=data['size_t'],nups=data['nups'],proto=proto(data['root']))
def get(path):
 obj=c['proto']
 for index in path:obj=obj['subs'][index]
 return obj
with tempfile.TemporaryDirectory(prefix='nvh-menu-source-')as directory:
 temporary=Path(directory)
 def compile(source,debug=False):
  src=temporary/'source.lua';binary=temporary/'source.luac';src.write_text(source)
  subprocess.run([a.luac,*([]if debug else['-s']),'-o',str(binary),str(src)],check=True)
  return Reader(to_custom(binary.read_bytes())).chunk()
 def align(new,old):
  new.update(source=None,first=0,last=0,lines=[],locals=[],upnames=[],tag=old['tag'])
  for n,o in zip(new['subs'],old['subs']):align(n,o)
 if a.apply_ui:
  target=get([0,0,1]);previous=copy.deepcopy(target['subs'][21])
  source=(a.menu_dir/'ui/cyber_ui.lua').read_text()
  def asset(m):return '"'+''.join('\\%03d'%b for b in(a.menu_dir/'assets'/m.group(1)).read_bytes())+'"'
  source=re.sub(r'readAsset\("([^"]+)"\)',asset,source)
  ui=compile(source)['proto']['subs'][0];assert ui['ups']==previous['ups'];ui['subs'][0]=copy.deepcopy(previous['subs'][0]);align(ui,previous);target['subs'][21]=ui
  launcher=compile((a.menu_dir/'ui/cyber_launcher.lua').read_text(),debug=True)['proto']['subs'][0]
  maps=[{'hud':(1,79),'state':(1,0),'env':(0,0),'facade':(1,27)},{'hud':(1,79),'env':(0,0),'skin':(1,78)}]
  for index,new,mapping in zip([87,88],launcher['subs'],maps):
   new['ups']=[mapping[name.decode()]for name in new['upnames']];old=target['subs'][25]['subs'][index];align(new,old);target['subs'][25]['subs'][index]=new
 payload=dump(c)
 if a.verify:
  expected=Reader((root/'client-base/core.custom.luac').read_bytes()).chunk()
  for v in walk(expected['proto']):v.update(source=None,first=0,last=0,lines=[],locals=[],upnames=[])
  assert payload==dump(expected),'Text differs from the current core. Use --verify only for unmodified source.'
 a.out.parent.mkdir(parents=True,exist_ok=True);a.out.write_bytes(payload)
 report={'core_bytes':len(payload),'core_sha256':hashlib.sha256(payload).hexdigest(),'prototypes':sum(1 for _ in walk(c['proto'])),'instructions':sum(len(v['code'])for v in walk(c['proto'])),'source_assembled':True,'high_level_ui_compiled':a.apply_ui,'identical_current_core':a.verify,'executed_game_code':False}
 if a.bundle_out:
  adapter=dump(compile((root/'lua/adapter.lua').read_text()))
  bundle=b'NVHB1'+('%08x%08x'%(len(adapter),len(payload))).encode()+adapter+payload
  a.bundle_out.parent.mkdir(parents=True,exist_ok=True);a.bundle_out.write_bytes(bundle);report.update(bundle_bytes=len(bundle),bundle_sha256=hashlib.sha256(bundle).hexdigest())
 print(json.dumps(report))
