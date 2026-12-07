import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
test('native login and adapter preserve game UI and stop callbacks after revocation',async()=>{
 const directory=await mkdtemp(join(tmpdir(),'nvh-native-'));try{
 const r=spawnSync('python3',['-c',`import sys,pathlib\nsys.path.insert(0,'scripts/vendor')\nfrom lua53_codec import to_stock\npathlib.Path(sys.argv[1]).write_bytes(to_stock(pathlib.Path('client-base/core.custom.luac').read_bytes()))`,join(directory,'core.luac')],{encoding:'utf8'});assert.equal(r.status,0,r.stderr);
 const result=spawnSync(process.env.LUA||'lua5.3',['lua/tests/test_native.lua',process.cwd()+'/lua'],{encoding:'utf8',timeout:60000});assert.equal(result.status,0,result.stdout+result.stderr);process.stdout.write(result.stdout);
 const compiled=join(directory,'login-ui.luac');const compile=spawnSync(process.env.LUAC||'luac5.3',['-s','-o',compiled,'lua/login_ui.lua'],{encoding:'utf8'});assert.equal(compile.status,0,compile.stderr);
 const bytecode=spawnSync(process.env.LUA||'lua5.3',['lua/tests/test_native.lua',process.cwd()+'/lua',compiled],{encoding:'utf8',timeout:60000});assert.equal(bytecode.status,0,bytecode.stdout+bytecode.stderr);process.stdout.write(bytecode.stdout);

 const core=spawnSync(process.env.LUA||'lua5.3',['lua/tests/test_core.lua',process.cwd()+'/lua/adapter.lua',join(directory,'core.luac'),process.cwd()+'/public/logo.png'],{encoding:'utf8',timeout:60000});assert.equal(core.status,0,core.stdout+core.stderr);process.stdout.write(core.stdout);
 }finally{await rm(directory,{recursive:true,force:true});}
});
