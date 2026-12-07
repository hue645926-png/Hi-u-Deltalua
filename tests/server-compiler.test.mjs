import test from'node:test';import assert from'node:assert/strict';import{readFile,writeFile,mkdtemp,rm}from'node:fs/promises';import{spawnSync}from'node:child_process';import{join}from'node:path';import{tmpdir}from'node:os';import{compileLua}from'#nvh-lua-compiler';
const lua=process.env.LUA||'lua5.3',luac=process.env.LUAC||'luac5.3';
function run(bin,args){const r=spawnSync(bin,args,{encoding:'utf8',timeout:60000});assert.equal(r.status,0,r.stdout+r.stderr);return r.stdout;}
test('server WASM compiler matches native Lua 5.3 including int64, floats, Unicode, varargs and closures',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-wasm-'));try{
  const source='local n=9223372036854775807; local x=18010000021; return function(a,...) local v={...};local z=1.0; return function(b) return n,x,a+b,z,"Tiếng Việt",table.unpack(v) end end';await writeFile(join(d,'source.lua'),source);run(luac,['-s','-o',join(d,'native'),'--',join(d,'source.lua')]);const r=await compileLua(source);await writeFile(join(d,'wasm'),r.bytes);
  run('python3',['-c',"import sys,pathlib;sys.path.insert(0,'scripts/vendor');from lua53_codec import Reader,dump,to_custom,walk;a=Reader(to_custom(pathlib.Path(sys.argv[1]).read_bytes())).chunk();b=pathlib.Path(sys.argv[2]).read_bytes();[p.update(source=None,first=0,last=0,lines=[],locals=[],upnames=[])for p in walk(a['proto'])];assert dump(a)==b",join(d,'native'),join(d,'wasm')]);
  await assert.rejects(()=>compileLua('return function('),/menu.lua:1/);
  await compileLua('while true do end; os.execute("this is compiled, never executed")');
  await assert.rejects(()=>compileLua(''),/SOURCE_SIZE/);
 }finally{await rm(d,{recursive:true,force:true});}
});
test('complete recovered Lua text compiles on the server and preserves the V1 runtime fixture',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-editable-core-'));try{
  const r=await compileLua(await readFile('menu/editable/menu.lua','utf8'));assert(r.prototypes>=1000);await writeFile(join(d,'custom'),r.bytes);
  run('python3',['-c',"import sys,pathlib;sys.path.insert(0,'scripts/vendor');from lua53_codec import to_stock;pathlib.Path(sys.argv[2]).write_bytes(to_stock(pathlib.Path(sys.argv[1]).read_bytes()))",join(d,'custom'),join(d,'stock')]);
  process.stdout.write(run(lua,['lua/tests/test_core.lua','lua/adapter.lua',join(d,'stock'),'public/logo.png']));
 }finally{await rm(d,{recursive:true,force:true});}
});
