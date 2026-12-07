-- Framing only. The complete bundle must pass the signed-release hash and MAC first.
local B={}
function B.unpack(bytes)
 assert(type(bytes)=='string'and #bytes<=4194251 and bytes:sub(1,5)=='NVHB1','BUNDLE_FORMAT')
 local sizes=bytes:sub(6,21)
 assert(#sizes==16 and sizes:match('^[0-9a-f]+$'),'BUNDLE_LENGTH')
 local adapterSize=tonumber(sizes:sub(1,8),16);local coreSize=tonumber(sizes:sub(9,16),16)
 assert(adapterSize>=6 and coreSize>=6 and #bytes==21+adapterSize+coreSize,'BUNDLE_LENGTH')
 local adapter=bytes:sub(22,21+adapterSize);local core=bytes:sub(22+adapterSize)
 assert(adapter:sub(1,5)=='\27Lua\83'and core:sub(1,5)=='\27Lua\83','BUNDLE_BYTECODE')
 return core,adapter
end
return B
