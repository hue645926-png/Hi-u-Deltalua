local B=assert(loadfile(arg[2]or arg[1]..'/payload_bundle.lua','bt'))();local n=0
local function check(v,message)n=n+1;assert(v,message)end
local function pack(adapter,core)return'NVHB1'..string.format('%08x%08x',#adapter,#core)..adapter..core end
local adapter='\27Lua\83\1adapter';local core='\27Lua\83\1core';local bytes=pack(adapter,core)
local c,a=B.unpack(bytes);check(c==core and a==adapter,'binary members preserved in correct order')
for _,v in ipairs({false,12,'',bytes:sub(2),bytes..'x',bytes:sub(1,-2),'NVHB1'..string.rep('z',16)..adapter..core,
 'NVHB1'..string.rep('0',16)..adapter..core,pack('return {}',core),pack(adapter,'return {}'),
 'NVHB1ffffffffffffffff'..adapter..core})do check(not pcall(B.unpack,v),'invalid bundle rejected before compiling')end
print('Protected bundle framing PASS: '..n..' assertions')
