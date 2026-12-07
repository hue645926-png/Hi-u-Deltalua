-- Self-contained static packing. The local decoding material is recoverable.
-- This is not the server-held AES/HMAC licensing boundary used by payload 31.
local a=__PACK_A__
local b=__PACK_B__
local n=__PACK_NONCE__
local data=__PACK_DATA__
local expected=__PACK_CHECKSUM__
local function rotate(v,k)return((v<<k)|(v>>(32-k)))&0xffffffff end
local function quarter(x,i,j,k,l)
 x[i]=(x[i]+x[j])&0xffffffff;x[l]=rotate(x[l]~x[i],16)
 x[k]=(x[k]+x[l])&0xffffffff;x[j]=rotate(x[j]~x[k],12)
 x[i]=(x[i]+x[j])&0xffffffff;x[l]=rotate(x[l]~x[i],8)
 x[k]=(x[k]+x[l])&0xffffffff;x[j]=rotate(x[j]~x[k],7)
end
local state={0x61707865,0x3320646e,0x79622d32,0x6b206574}
for i=1,8 do state[i+4]=a[i]~b[i]end
state[13]=1;state[14]=n[1];state[15]=n[2];state[16]=n[3]
a=nil;b=nil;n=nil
local parts={};local sum1,sum2=1,0
for offset=1,#data,64 do
 local x={};for i=1,16 do x[i]=state[i]end
 for _=1,10 do
  quarter(x,1,5,9,13);quarter(x,2,6,10,14);quarter(x,3,7,11,15);quarter(x,4,8,12,16)
  quarter(x,1,6,11,16);quarter(x,2,7,12,13);quarter(x,3,8,9,14);quarter(x,4,5,10,15)
 end
 for i=1,16 do x[i]=(x[i]+state[i])&0xffffffff end
 local part={}
 for j=0,math.min(63,#data-offset)do
  local v=data:byte(offset+j)~((x[j//4+1]>>((j%4)*8))&255)
  part[j+1]=string.char(v);sum1=(sum1+v)%65521;sum2=(sum2+sum1)%65521
 end
 parts[#parts+1]=table.concat(part);state[13]=(state[13]+1)&0xffffffff
end
assert(((sum2<<16)|sum1)==expected,'P1')
local plain=table.concat(parts);data=nil;parts=nil;state=nil
local legacy=rawget(_G,'loadstring');local fn
if legacy then fn=legacy(plain,'@')else fn=load(plain,'@','b',_ENV)end
plain=nil;assert(type(fn)=='function','P2')
return fn(...)
