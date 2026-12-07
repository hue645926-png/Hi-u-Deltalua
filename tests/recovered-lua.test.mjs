import test from'node:test';import assert from'node:assert/strict';import{spawnSync}from'node:child_process';import{mkdtemp,writeFile,rm}from'node:fs/promises';import{tmpdir}from'node:os';import{join}from'node:path';
const lua=process.env.LUA||'lua5.3',luac=process.env.LUAC||'luac5.3';
function run(bin,args){const r=spawnSync(bin,args,{encoding:'utf8',timeout:60000});assert.equal(r.status,0,r.stdout+r.stderr);return r.stdout;}
test('recovered pure Lua preserves closures, nil varargs, comparisons, integer/float loops and metamethods',async()=>{
 const d=await mkdtemp(join(tmpdir(),'nvh-lift-'));try{
  const programs=[
   'local a=0;local f={};for i=1,8 do local x=i;f[i]=function(n)x=x+n;return x end end;return function()return f[1](2),f[8](3),f[1](1)end',
   'local function g(...) return select("#",...),... end; return function()return g(1,nil,3,nil)end',
   'local function f(a,b,...)local x={...};local n=select("#",...);return b,a,n,table.unpack(x,1,3)end;return function()return f(nil,2,3,nil,5)end',
   'return function()local t={};for i=3,1,-1 do t[#t+1]=i end;for j=1,3.9 do t[#t+1]=j end;for k=3.5,1.0,-0.5 do t[#t+1]=k end;return table.concat(t,",")end',
   'local m={__concat=function(a,b)return tostring(a)..":"..tostring(b)end,__add=function(a,b)return a.x+b.x end};local a=setmetatable({x=2},m);local b=setmetatable({x=3},m);return function()return a+b,(false and 9 or 12),not false,7//2,(7&3)|(8<<1)end',
   'return function()local t={a=2,b=3};local n=0;for k,v in pairs(t)do n=n+v end;local a=true;return n,a and 7 or 9, a==true,a~=false,2<3,3<=3 end',
   'return function()local t={};for i=1,120 do t[i]=i end;return #t,t[51],t[120],9223372036854775807+1,18010000021,1.0 end'
  ];
  for(let i=0;i<programs.length;i++){
   const src=join(d,'source.lua'),stock=join(d,'original'),out=join(d,'recovered.lua');await writeFile(src,programs[i]);run(luac,['-s','-o',stock,src]);run('python3',['scripts/recover-editable-lua.py','--input',stock,'--out',out]);
   const script=join(d,'check.lua');await writeFile(script,`local function run(p)local fn=assert(loadfile(p))();local a=table.pack(fn());local r={};for i=1,a.n do local v=a[i];r[i]=v==nil and 'nil'or(type(v)..':'..tostring(v))end;return table.concat(r,'|')end;local a,b=run(arg[1]),run(arg[2]);assert(a==b,a..' <> '..b)`);run(lua,[script,src,out]);
  }
 }finally{await rm(d,{recursive:true,force:true});}
});
