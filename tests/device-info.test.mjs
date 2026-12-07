import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
test('device collection uses only documented APIs and distinguishes engine IDs from installation IDs',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-device-'));try{
  const lua=process.env.LUA||'lua5.3',luac=process.env.LUAC||'luac5.3';const compiled=join(d,'device.luac');let r=spawnSync(luac,['-s','-o',compiled,'lua/device_info.lua'],{encoding:'utf8'});assert.equal(r.status,0,r.stderr);
  for(const path of['lua/device_info.lua',compiled]){r=spawnSync(lua,['lua/tests/test_device_info.lua',process.cwd()+'/lua',path],{encoding:'utf8'});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);}
 }finally{await rm(d,{recursive:true,force:true});}
});
