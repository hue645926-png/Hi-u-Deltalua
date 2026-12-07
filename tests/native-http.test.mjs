import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
test('native HTTP completion defers callbacks and never unbinds or cancels live native requests',async()=>{
 const temp=await mkdtemp(join(tmpdir(),'nvh-native-http-'));try{
 const lua=process.env.LUA||'lua5.3',luac=process.env.LUAC||'luac5.3';const run=args=>{const r=spawnSync(lua,args,{encoding:'utf8',timeout:30000});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);};
 run(['lua/tests/test_native_http.lua',process.cwd()+'/lua']);const dest=join(temp,'http.luac');const c=spawnSync(luac,['-s','-o',dest,'lua/native_http.lua'],{encoding:'utf8'});assert.equal(c.status,0,c.stderr);run(['lua/tests/test_native_http.lua',process.cwd()+'/lua',dest]);
 }finally{await rm(temp,{recursive:true,force:true});}
});
