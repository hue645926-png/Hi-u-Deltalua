import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';
test('cached or pasted key survives missing/stale native text and is not activated until submitted',()=>{
 const r=spawnSync(process.env.LUA||'lua5.3',['lua/tests/test_key_model.lua',process.cwd()+'/lua'],{encoding:'utf8',timeout:30000});assert.equal(r.status,0,r.stdout+r.stderr);process.stdout.write(r.stdout);
});
