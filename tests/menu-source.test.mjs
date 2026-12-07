import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{readFile,writeFile,mkdtemp,rm,cp}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';import{createHash}from'node:crypto';import{runtimeMeta,runtimeWire}from'../src/runtime_payloads.mjs';
const lua=process.env.LUA||'lua5.3',luac=process.env.LUAC||'luac5.3';
function coreOf(bytes){const size=parseInt(bytes.subarray(5,13).toString(),16);return bytes.subarray(21+size);}
const legacyCore=coreOf(Buffer.from(runtimeWire('nvhmod-v1-ram-003').slice(6),'base64url'));

function run(args){const r=spawnSync('python3',args,{encoding:'utf8',env:{...process.env,LUA:lua,LUAC:luac},timeout:60000});assert.equal(r.status,0,r.stdout+r.stderr);return r.stdout;}
test('complete Lua assembly and high-level UI sources preserve the exact legacy core while including the maintained lease adapter',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-complete-source-'));try{
  const plain=join(d,'core'),ui=join(d,'core-ui'),bundle=join(d,'bundle');const r=JSON.parse(run(['scripts/build-menu-source.py','--out',plain,'--bundle-out',bundle,'--verify']));
  assert.equal(r.prototypes,1000);assert.equal(r.instructions,58691);assert(coreOf(await readFile(bundle)).equals(legacyCore));assert.equal(r.executed_game_code,false);
  const q=JSON.parse(run(['scripts/build-menu-source.py','--out',ui,'--apply-ui','--verify']));assert(q.high_level_ui_compiled);assert((await readFile(plain)).equals(await readFile(ui)));
  assert(coreOf(await readFile(bundle)).equals(await readFile(plain)));
 }finally{await rm(d,{recursive:true,force:true});}
});
test('editing an assembly constant changes only that constant and preserves every instruction',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-source-edit-'));try{
  const text=await readFile('menu/core.lua','utf8');assert(text.includes('Str("NVHMOD", 4)'));const source=join(d,'edited.lua');await writeFile(source,text.replace('Str("NVHMOD", 4)','Str("NVHMOD SOURCE EDIT", 4)'));
  const output=join(d,'edited-core');run(['scripts/build-menu-source.py','--source',source,'--out',output]);
  run(['-c',"import sys,pathlib;sys.path.insert(0,'scripts/vendor');from lua53_codec import Reader,walk;a=Reader(pathlib.Path('client-base/core.custom.luac').read_bytes()).chunk();b=Reader(pathlib.Path(sys.argv[1]).read_bytes()).chunk();aa=list(walk(a['proto']));bb=list(walk(b['proto']));assert len(aa)==len(bb)==1000;diff=[]\nfor x,y in zip(aa,bb):\n assert x['code']==y['code'] and x['ups']==y['ups']\n for old,new in zip(x['constants'],y['constants']):\n  if old!=new:diff.append((old,new))\nassert diff==[((4,b'NVHMOD'),(4,b'NVHMOD SOURCE EDIT'))]",output]);
 }finally{await rm(d,{recursive:true,force:true});}
});
test('high-level launcher edits compile while non-display feature prototypes remain identical',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-ui-source-edit-'));try{
  await cp('menu/ui',join(d,'ui'),{recursive:true});await cp('menu/assets',join(d,'assets'),{recursive:true});const launcher=join(d,'ui/cyber_launcher.lua');const s=await readFile(launcher,'utf8');assert(s.includes('NGƯỜI: '));await writeFile(launcher,s.replace('NGƯỜI: ','NGƯỜI THỬ: '));
  const output=join(d,'edited-core');run(['scripts/build-menu-source.py','--menu-dir',d,'--out',output,'--apply-ui']);
  run(['-c',"import sys,pathlib;sys.path.insert(0,'scripts/vendor');from lua53_codec import Reader;a=Reader(pathlib.Path('client-base/core.custom.luac').read_bytes()).chunk()['proto'];b=Reader(pathlib.Path(sys.argv[1]).read_bytes()).chunk()['proto'];excluded={(0,0,1,21),(0,0,1,25,87),(0,0,1,25,88)}\ndef compare(x,y,path=()):\n if path in excluded:return\n assert x['code']==y['code'] and x['constants']==y['constants'] and x['ups']==y['ups']\n assert len(x['subs'])==len(y['subs'])\n for i,(p,q)in enumerate(zip(x['subs'],y['subs'])):compare(p,q,path+(i,))\ncompare(a,b)\np=b['subs'][0]['subs'][0]['subs'][1]['subs'][25]['subs'][87];assert any(tag in (4,20) and v=='NGƯỜI THỬ: '.encode()for tag,v in p['constants'])",output]);
 }finally{await rm(d,{recursive:true,force:true});}
});
test('text-only source rebuild succeeds without any original bytecode or server payload module',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-text-only-'));try{
  await cp('menu',join(d,'menu'),{recursive:true});await cp('scripts/vendor',join(d,'scripts/vendor'),{recursive:true});
  for(const file of['build-menu-source.py','menu-source-reader.lua'])await cp('scripts/'+file,join(d,'scripts',file));
  for(const file of['json.lua','adapter.lua'])await cp('lua/'+file,join(d,'lua',file),{recursive:true});
  const bundle=join(d,'bundle');const r=JSON.parse(run([join(d,'scripts/build-menu-source.py'),'--out',join(d,'core'),'--bundle-out',bundle,'--apply-ui']));
  assert(coreOf(await readFile(bundle)).equals(legacyCore));assert.equal(r.prototypes,1000);assert.equal(r.instructions,58691);
 }finally{await rm(d,{recursive:true,force:true});}
});
