import test from'node:test';import assert from'node:assert/strict';import{readFile,writeFile,mkdtemp,rm}from'node:fs/promises';
import{spawnSync}from'node:child_process';import{join,resolve}from'node:path';import{tmpdir}from'node:os';import{compileLua}from'#nvh-lua-compiler';
const lua=process.env.LUA||'lua5.3';const directory=resolve('menu/engine_source');
function run(command,args,cwd){const r=spawnSync(command,args,{cwd,encoding:'utf8',timeout:60000});assert.equal(r.status,0,r.stdout+r.stderr);return r.stdout;}
test('authored engine modules expose ordinary Lua logic and pass gameplay/UMG scenarios',()=>{
 process.stdout.write(run(lua,['tests/engine_test.lua'],directory));
 process.stdout.write(run(lua,['tests/aim_recoil_test.lua'],directory));
 process.stdout.write(run(lua,['tests/aim_prediction_test.lua'],directory));
 process.stdout.write(run(lua,['tests/aim_regions_test.lua'],directory));
 process.stdout.write(run(lua,['tests/slider_test.lua'],directory));
 process.stdout.write(run(lua,['tests/runtime_test.lua'],directory));
 process.stdout.write(run(lua,['tests/viewport_test.lua'],directory));
 process.stdout.write(run(lua,['tests/render_test.lua'],directory));
 process.stdout.write(run(lua,['tests/interaction_test.lua'],directory));
 process.stdout.write(run(lua,['tests/dump_api_test.lua'],directory));
 process.stdout.write(run(lua,['tests/defense_test.lua'],directory));
 process.stdout.write(run(lua,['tests/prepared_ui_test.lua'],directory));
});
test('single readable source compiles with server WASM, runs all feature groups and obeys the real license adapter',async()=>{
 run('python3',['build.py'],directory);
 const source=await readFile(join(directory,'dist/NVHMOD_MENU_SOURCE.lua'),'utf8');
 assert(!source.includes('::PC')&&!source.includes('readUp(')&&!source.includes('core.custom.luac'));
 const d=await mkdtemp(join(tmpdir(),'nvh-readable-'));try{
  const compiled=await compileLua(source);await writeFile(join(d,'core'),compiled.bytes);
  run('python3',['-c',"import sys,pathlib;sys.path.insert(0,'scripts/vendor');from lua53_codec import to_stock;pathlib.Path(sys.argv[2]).write_bytes(to_stock(pathlib.Path(sys.argv[1]).read_bytes()))",join(d,'core'),join(d,'stock')],process.cwd());
  process.stdout.write(run(lua,['tests/runtime_test.lua',join(d,'stock')],directory));
  process.stdout.write(run(lua,['tests/adapter_test.lua',join(d,'stock'),resolve('lua/adapter.lua')],directory));
 }finally{await rm(d,{recursive:true,force:true});}
});
