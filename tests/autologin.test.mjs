import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';
test('saved-key auto-login is opt-in, waits for UI and runs once without credential logs',()=>{
 const r=spawnSync(process.env.LUA||'lua5.3',['lua/tests/test_autologin.lua',process.cwd()+'/lua'],{encoding:'utf8',timeout:30000});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);
});
