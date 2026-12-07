local directory=arg[1]
local function read(name)local f=assert(io.open(directory..'/'..name,'rb'));local v=f:read('*a');f:close();return v end
for _,kind in ipairs({'stock','custom'})do
 local e=setmetatable({},{__index=_G});e._G=e;local compiled=0
 if kind=='custom'then
  e.loadstring=function(bytes)
   compiled=compiled+1;assert(bytes==read('inner.custom'),'decoded custom payload must match exactly')
   return load(read('inner.stock'),'@','b',e)
  end
 end
 local fn=assert(loadfile(directory..'/'..kind..'.packed.stock','b',e))
 local results=table.pack(fn(7,8));assert(results.n==3 and results[1]==15 and results[2]==nil and results[3]=='Đã mở')
 assert(e.pack_environment=='retained'and(kind=='stock'or compiled==1),'environment and loader behavior preserved')
 if kind=='custom'then
  local before=compiled;local ok,err=pcall(assert(loadfile(directory..'/corrupt.packed.stock','b',e)),7,8)
  assert(not ok and tostring(err):find('P1',1,true)and compiled==before,'corrupted packed data rejected before native load')
 end
end
print('Static loader PASS: exact bytecode, both compiler branches, environment, varargs, nil results and corruption check')
