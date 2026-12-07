import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
test('login accepts game pointer events and polled touches without native OnClicked',async()=>{
 const temp=await mkdtemp(join(tmpdir(),'nvh-touch-'));try{
 const lua=process.env.LUA||'lua5.3',luac=process.env.LUAC||'luac5.3';
 const run=args=>{const r=spawnSync(lua,args,{encoding:'utf8',timeout:30000});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);};
 run(['lua/tests/test_touch.lua',process.cwd()+'/lua']);
 const input=join(temp,'input.luac'),ui=join(temp,'ui.luac');
 for(const[src,dest]of[['lua/input_router.lua',input],['lua/login_ui.lua',ui]]){const r=spawnSync(luac,['-s','-o',dest,src],{encoding:'utf8'});assert.equal(r.status,0,r.stderr);}
 run(['lua/tests/test_touch.lua',process.cwd()+'/lua',ui,input]);
 }finally{await rm(temp,{recursive:true,force:true});}
});
