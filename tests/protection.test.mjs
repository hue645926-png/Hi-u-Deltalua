import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm,writeFile}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
const lua=process.env.LUA||'lua5.3',luac=process.env.LUAC||'luac5.3';
function run(executable,args){const r=spawnSync(executable,args,{encoding:'utf8',timeout:60000});assert.equal(r.status,0,r.stdout+r.stderr);return r.stdout;}
test('protected bundle rejects malformed framing in source and compiled readers',async()=>{
 const temp=await mkdtemp(join(tmpdir(),'nvh-frame-'));try{
  process.stdout.write(run(lua,['lua/tests/test_payload_bundle.lua',process.cwd()+'/lua']));
  const compiled=join(temp,'reader.luac');run(luac,['-s','-o',compiled,'lua/payload_bundle.lua']);
  process.stdout.write(run(lua,['lua/tests/test_payload_bundle.lua',process.cwd()+'/lua',compiled]));
 }finally{await rm(temp,{recursive:true,force:true});}
});
test('protected build keeps core and game instructions with localized welcome; adapter lives only in private bundle',async()=>{
 const temp=await mkdtemp(join(tmpdir(),'nvh-protection-'));try{
  const payload=join(temp,'bundle');const report=JSON.parse(run('python3',['scripts/build-native.py','--prepare-bundle',payload,'--luac',luac]));assert.equal(report.payload_layout,'bundle_v1');assert(report.instructions_preserved);
  const config=join(temp,'config.json');await writeFile(config,JSON.stringify({endpoint:'https://unit.invalid',ready:false,payload_layout:'bundle_v1',login_mode:'manual'}));
  const publicDir=join(temp,'public');const built=JSON.parse(run('python3',['scripts/build-native.py','--config',config,'--out',publicDir,'--no-static-pack','--luac',luac]));assert(built.embedded_game_instructions_preserved);assert.equal(built.embedded_game_text_changes,2);
  run('python3',['-c',`import pathlib,sys\nsys.path.insert(0,'scripts/vendor')\nfrom lua53_codec import Reader,walk,to_stock\np=pathlib.Path(sys.argv[1]);data=(p/'bundle').read_bytes();assert data[:5]==b'NVHB1';n=int(data[5:13],16);m=int(data[13:21],16);assert len(data)==21+n+m\nadapter=data[21:21+n];core=data[21+n:]\nfor value in (adapter,core):\n for proto in walk(Reader(value).chunk()['proto']):\n  assert proto['source'] is None and not proto['lines'] and not proto['locals'] and not proto['upnames']\noriginal=Reader(pathlib.Path('client-base/core.custom.luac').read_bytes()).chunk();stripped=Reader(core).chunk();assert [p['code']for p in walk(original['proto'])]==[p['code']for p in walk(stripped['proto'])]\n(p/'adapter.luac').write_bytes(to_stock(adapter));(p/'core.luac').write_bytes(to_stock(core))\npublic=p/'public'\nfor name in ['0','30','EntranceFlow.lua']:\n for proto in walk(Reader((public/name).read_bytes()).chunk()['proto']):\n  assert proto['source'] is None and not proto['lines'] and not proto['locals'] and not proto['upnames']\n  for tag,v in proto['constants']:\n   if tag in (4,20):assert v!=adapter and v!=core\n(p/'stub.luac').write_bytes(to_stock((public/'30').read_bytes()))`,temp]);
  run(lua,['-e',`local stub=assert(loadfile(${JSON.stringify(join(temp,'stub.luac'))},'b'))();assert(stub.protected and stub.new==nil)`]);
  process.stdout.write(run(lua,['lua/tests/test_core.lua',join(temp,'adapter.luac'),join(temp,'core.luac'),process.cwd()+'/public/logo.png']));
 }finally{await rm(temp,{recursive:true,force:true});}
});
