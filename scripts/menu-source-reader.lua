-- Build-time sandbox for the editable core assembly; no game code is executed.
local source,assetRoot,luaRoot=assert(arg[1]),assert(arg[2]),assert(arg[3])
local J=dofile(luaRoot..'/json.lua');local env={};local prototypes={}
local function integer(v,low,high)assert(type(v)=='number'and math.type(v)=='integer'and v>=low and v<=high,'assembly integer out of range');return v end
local function hex(s)return(s:gsub('.',function(c)return string.format('%02x',c:byte())end))end
function env.asset(name)
 assert(type(name)=='string'and name:match('^[A-Za-z0-9_-]+%.png$'),'asset must be a PNG basename')
 local f=assert(io.open(assetRoot..'/'..name,'rb'));local s=f:read('*a');f:close();return s
end
function env.Str(value,tag)assert(type(value)=='string');assert(tag==4 or tag==20);return{tag=tag,hex=hex(value)}end
function env.I64(value)assert(type(value)=='string'and #value==16 and not value:find('[^%x]'));return{tag=19,hex=value}end
function env.F64(value)assert(type(value)=='string'and #value==16 and not value:find('[^%x]'));return{tag=3,hex=value}end
function env.Nil()return{tag=0}end
function env.Bool(value)assert(type(value)=='boolean');return{tag=1,value=value and 1 or 0}end
function env.Proto(p)
 integer(p.params,0,255);integer(p.vararg,0,255);integer(p.stack,1,255);integer(p.tag,0,0xffffffff)
 for _,v in ipairs(p.upvalues)do integer(v[1],0,1);integer(v[2],0,255)end
 prototypes[#prototypes+1]=p;return #prototypes
end
function env.Chunk(c)assert(c.format==1 and c.size_t==4);integer(c.nups,0,255);c.prototypes=prototypes;return c end
local names='move self add sub mul mod pow div idiv band bor bxor shl shr unm bnot not len concat jmp eq lt le test testset call tailcall return forloop forprep tforcall tforloop setlist closure vararg loadk loadkx loadbool loadnil getupval gettabup gettable settabup setupval settable newtable extraarg'
local index=0
for name in names:gmatch('%S+')do
 local opcode=index;index=index+1
 env[name:upper()]=function(v)
  if name=='extraarg'then return opcode|(integer(v.Ax,0,0x3ffffff)<<6)end
  local a=integer(v.A,0,255)
  if name=='loadk'or name=='loadkx'or name=='closure'then return opcode|(a<<6)|(integer(v.Bx,0,0x3ffff)<<14)end
  if name=='jmp'or name=='forloop'or name=='forprep'or name=='tforloop'then return opcode|(a<<6)|((integer(v.sBx,-131071,131072)+131071)<<14)end
  return opcode|(a<<6)|(integer(v.C,0,511)<<14)|(integer(v.B,0,511)<<23)
 end
end
local result=assert(loadfile(source,'t',env))();io.write(J.encode(result))
