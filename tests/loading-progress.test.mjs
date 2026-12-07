import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
test('login shows the served version and real progress, waits for runtime readiness and recovers from failed startup',async()=>{
 const directory=await mkdtemp(join(tmpdir(),'nvh-progress-'));try{
  const run=(exe,args)=>{const result=spawnSync(exe,args,{encoding:'utf8',timeout:30000});assert.equal(result.status,0,result.stdout+result.stderr);process.stdout.write(result.stdout);};
  const lua=process.env.LUA||'lua5.3';run(lua,['lua/tests/test_loading_progress.lua',process.cwd()+'/lua']);
  const bytecode=join(directory,'ui.luac');run(process.env.LUAC||'luac5.3',['-s','-o',bytecode,'lua/login_ui.lua']);
  run(lua,['lua/tests/test_loading_progress.lua',process.cwd()+'/lua',bytecode]);
 }finally{await rm(directory,{recursive:true,force:true});}
});
