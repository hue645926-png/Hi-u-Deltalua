import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
function run(exe,args){const r=spawnSync(exe,args,{encoding:'utf8',timeout:30000});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);}
test('rounding paints transparent corners even without native texture or Border.SetBrush APIs',async()=>{
 const temp=await mkdtemp(join(tmpdir(),'nvh-round-fallback-'));try{
  const lua=process.env.LUA||'lua5.3';run(lua,['lua/tests/test_round_fallback.lua',process.cwd()+'/lua']);
  run(process.env.LUAC||'luac5.3',['-s','-o',join(temp,'ui.luac'),'lua/login_ui.lua']);run(lua,['lua/tests/test_round_fallback.lua',process.cwd()+'/lua',join(temp,'ui.luac')]);
 }finally{await rm(temp,{recursive:true,force:true});}
});
