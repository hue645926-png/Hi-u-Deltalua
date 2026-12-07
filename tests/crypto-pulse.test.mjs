import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';
test('fallback crypto timer advances independently from the 100ms UI loop, including silent and late callbacks',()=>{
 const r=spawnSync(process.env.LUA||'lua5.3',['lua/tests/test_crypto_pulse.lua',process.cwd()+'/lua'],{encoding:'utf8',timeout:30000});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);
});
