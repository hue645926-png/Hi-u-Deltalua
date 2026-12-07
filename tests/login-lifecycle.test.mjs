import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
function run(exe,args){const r=spawnSync(exe,args,{encoding:'utf8',timeout:30000});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);}
test('login avoids native work in input callbacks and repeated UMG work while idle; transitions cleanly',async()=>{
 const temp=await mkdtemp(join(tmpdir(),'nvh-login-lifecycle-'));try{
  const lua=process.env.LUA||'lua5.3';run(lua,['lua/tests/test_login_lifecycle.lua',process.cwd()+'/lua']);
  run(process.env.LUAC||'luac5.3',['-s','-o',join(temp,'ui.luac'),'lua/login_ui.lua']);run(lua,['lua/tests/test_login_lifecycle.lua',process.cwd()+'/lua',join(temp,'ui.luac')]);
 }finally{await rm(temp,{recursive:true,force:true});}
});
test('crypto yields never leak coroutine hooks and completion is deferred from frame callbacks',()=>{run(process.env.LUA||'lua5.3',['lua/tests/test_crypto_schedule.lua',process.cwd()+'/lua']);});
