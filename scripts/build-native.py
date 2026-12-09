#!/usr/bin/env python3
import argparse,sys,json,subprocess,tempfile,re,hashlib
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent/'vendor'))
from lua53_codec import Reader,dump,walk,to_custom,to_stock
from game_notice import replace_welcome
from static_pack import packed_source
root=Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--prepare',type=Path);p.add_argument('--prepare-bundle',type=Path);p.add_argument('--config',type=Path);p.add_argument('--out',type=Path);p.add_argument('--luac',default='luac5.3');p.add_argument('--no-static-pack',action='store_true');p.add_argument('--unpacked-out',type=Path,help='Private debug output outside runtime; never distribute');a=p.parse_args()
def sha(data):return hashlib.sha256(data).hexdigest()
def compile(text,name,directory):
 inp=directory/(name+'.lua');out=directory/(name+'.luac');inp.write_text(text)
 subprocess.run([a.luac,'-s','-o',str(out),str(inp)],check=True)
 stock=out.read_bytes();custom=to_custom(stock);assert to_stock(custom)==stock
 return custom
if a.prepare or a.prepare_bundle:
 assert not(a.prepare and a.prepare_bundle)
 original=(root/'client-base/core.custom.luac').read_bytes();c=Reader(original).chunk()
 codes=[p['code'][:]for p in walk(c['proto'])]
 for proto in walk(c['proto']):proto.update(source=None,lines=[],locals=[],upnames=[],first=0,last=0)
 stripped=dump(c);assert [p['code']for p in walk(Reader(stripped).chunk()['proto'])]==codes
 payload=stripped;report={'core_sha256':sha(stripped),'original_core_sha256':sha(original),'instructions_preserved':True,'payload_layout':'core_v1'}
 if a.prepare_bundle:
  with tempfile.TemporaryDirectory()as directory:
   adapter=compile((root/'lua/adapter.lua').read_text(),'adapter',Path(directory))
  payload=b'NVHB1'+('%08x%08x'%(len(adapter),len(stripped))).encode()+adapter+stripped
  assert len(payload)<=4194251
  report.update(payload_layout='bundle_v1',adapter_sha256=sha(adapter),adapter_bytes=len(adapter),core_bytes=len(stripped))
 target=a.prepare_bundle or a.prepare;target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(payload)
 report.update(payload_sha256=sha(payload),bytes=len(payload));print(json.dumps(report));sys.exit(0)
assert a.config and a.out
config=json.loads(a.config.read_text());a.out.mkdir(parents=True,exist_ok=True)
inline=bool(config.get('inline_bootstrap'));assert not inline or(config.get('payload_delivery')=='ram_v1'and config.get('payload_layout')=='bundle_v1'),'INLINE_REQUIRES_RAM_BUNDLE'
def block(path):return '(function()\n'+(root/'lua'/path).read_text()+'\nend)()'
source='local _brand=...\nlocal C='+block('crypto.lua')+'\nlocal J='+block('json.lua')+'\nlocal A='+block('auth_client.lua')+'\nlocal Input='+block('input_router.lua')+'\nlocal UI='+block('login_ui.lua')+'\nlocal HTTP='+block('native_http.lua')+'\nlocal Bundle='+block('payload_bundle.lua')+'\nlocal Device='+block('device_info.lua')+'\nlocal N='+block('native.lua')+'\nlocal config=J.decode([====['+json.dumps(config,separators=(',',':'))+']====])\nif type(_brand)=="string"and _brand~=""then config.brand=_brand end\nreturn N.start(config,C,J,A,UI,Input,HTTP,Bundle,Device)\n'
with tempfile.TemporaryDirectory()as d:
 d=Path(d)
 inner={}
 def finish(data,name):
  inner[name]=data
  if a.unpacked_out:
   assert a.unpacked_out.resolve()!=a.out.resolve()and a.out.resolve()not in a.unpacked_out.resolve().parents
   a.unpacked_out.mkdir(parents=True,exist_ok=True);(a.unpacked_out/(name+'.custom')).write_bytes(data)
   (a.unpacked_out/(name+'.stock')).write_bytes(to_stock(data))
  return data if a.no_static_pack else compile(packed_source(data),name+'-packed',d)
 zero=finish(compile(source,'bootstrap',d),'bootstrap')
 if inline and a.unpacked_out:
  (a.unpacked_out/'bootstrap-packed.custom').write_bytes(zero);(a.unpacked_out/'bootstrap-packed.stock').write_bytes(to_stock(zero))
 adapterSource='return {protected=true}' if config.get('payload_layout')=='bundle_v1'else(root/'lua/adapter.lua').read_text()
 adapter=finish(compile(adapterSource,'adapter',d),'adapter')
 originalGame=bytes.fromhex((root/'client-base/game.hex').read_text());assert sha(originalGame)=='97eed0ab568b69acd6accf46372886b34d6688069d9786cc27ff193a5bbd2c6c'
 game=replace_welcome(originalGame,json.loads((root/'client-base/welcome.json').read_text()))
 wrapper=(root/'client-base/EntranceFlow.template.lua').read_text();wrapper=re.sub(r'-- BEGIN REFERENCE READER.*?-- END REFERENCE READER\n','',wrapper,flags=re.S)
 def literal(data):return '"'+''.join('\\%03d'%v for v in data)+'"'
 wrapper=wrapper.replace('readEmbeddedBytes("game")',literal(game)).replace('readEmbeddedBytes("payload0")',literal(zero))
 if inline:wrapper=wrapper.replace('local INLINE_BOOTSTRAP = false -- BUILD_INLINE_BOOTSTRAP','local INLINE_BOOTSTRAP = true -- BUILD_INLINE_BOOTSTRAP')
 innerEntry=compile(wrapper,'entry',d);constants=[v for p in walk(Reader(innerEntry).chunk()['proto'])for tag,v in p['constants']if tag in(4,20)]
 assert constants.count(game)==1 and constants.count(zero)==1
 entry=finish(innerEntry,'entry')
 distributed=[('EntranceFlow.lua',entry)]if inline else[('0',zero),('30',adapter),('EntranceFlow.lua',entry)]
 for name,data in distributed:(a.out/name).write_bytes(data)
 (a.out.parent/'bootstrap.source.lua').write_text(source)
 print(json.dumps({'inline_bootstrap':inline,'static_pack':not a.no_static_pack,'static_pack_is_obfuscation':True,'local_pack_material_embedded':True,'inner_sha256':{k:sha(v)for k,v in inner.items()},'embedded_game_preserved':game==originalGame,'embedded_game_instructions_preserved':True,'embedded_game_text_changes':2,'embedded_game_sha256':sha(game),'embedded_game_original_sha256':sha(originalGame),'files':{n:{'bytes':len(data),'sha256':sha(data)}for n,data in distributed}}))
