-- Lua 5.3: SHA-256/HMAC, RSA-2048+ PKCS#1 v1.5 verification, AES-256-CTR.
-- Public exponent is deliberately pinned to 65537; signatures are checked byte-for-byte.
local C={};local mask=0xffffffff;local hook=function()end
function C.setYield(fn)hook=fn or function()end end
local function rotr(x,n)return ((x>>n)|(x<<(32-n)))&mask end
local K={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}
local function u32(v)return string.char((v>>24)&255,(v>>16)&255,(v>>8)&255,v&255)end
function C.sha256(data,progress)
 assert(type(data)=='string','SHA256 input')
 local length=#data;local bits=length*8;data=data..'\128'..string.rep('\0',(55-length)%64)..u32(bits>>32)..u32(bits&mask)
 local h={0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19}
 local w={}
 for offset=1,#data,64 do
  for i=0,15 do local a,b,c,d=data:byte(offset+i*4,offset+i*4+3);w[i]=((a<<24)|(b<<16)|(c<<8)|d)&mask end
  for i=16,63 do local x,y=w[i-15],w[i-2];local s0=((x>>7)|(x<<25))~((x>>18)|(x<<14))~(x>>3);local s1=((y>>17)|(y<<15))~((y>>19)|(y<<13))~(y>>10);w[i]=(w[i-16]+s0+w[i-7]+s1)&mask end
  local a,b,c,d,e,f,g,hh=table.unpack(h)
  for i=0,63 do
   local s1=((e>>6)|(e<<26))~((e>>11)|(e<<21))~((e>>25)|(e<<7));local ch=(e&f)~((~e)&g)
   local t1=(hh+s1+ch+K[i+1]+w[i])&mask;local s0=((a>>2)|(a<<30))~((a>>13)|(a<<19))~((a>>22)|(a<<10));local maj=(a&b)~(a&c)~(b&c);local t2=(s0+maj)&mask
   hh=g;g=f;f=e;e=(d+t1)&mask;d=c;c=b;b=a;a=(t1+t2)&mask
  end
  h[1]=(h[1]+a)&mask;h[2]=(h[2]+b)&mask;h[3]=(h[3]+c)&mask;h[4]=(h[4]+d)&mask
  h[5]=(h[5]+e)&mask;h[6]=(h[6]+f)&mask;h[7]=(h[7]+g)&mask;h[8]=(h[8]+hh)&mask
  if offset%512==1 then if progress then progress(math.min(length,offset+63),length)end;hook()end
 end
 local out={};for i=1,8 do out[i]=u32(h[i])end;return table.concat(out)
end
function C.hex(data)return(data:gsub('.',function(c)return string.format('%02x',c:byte())end))end
function C.unhex(data)assert(#data%2==0 and not data:find('[^%x]'),'hex');return(data:gsub('%x%x',function(p)return string.char(tonumber(p,16))end))end
function C.equal(a,b)if type(a)~='string'or type(b)~='string'then return false end;local diff=#a~#b;for i=1,math.max(#a,#b)do diff=diff|((a:byte(i)or 0)~(b:byte(i)or 0))end;return diff==0 end
function C.hmac(key,data,progress)
 if #key>64 then key=C.sha256(key)end;key=key..string.rep('\0',64-#key)
 local inner,outer={},{};for i=1,64 do local b=key:byte(i);inner[i]=string.char(b~0x36);outer[i]=string.char(b~0x5c)end
 return C.sha256(table.concat(outer)..C.sha256(table.concat(inner)..data,progress))
end
local alphabet='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_';local lookup={};for i=1,#alphabet do lookup[alphabet:sub(i,i)]=i-1 end
function C.b64decode(s,progress)
 assert(type(s)=='string'and #s%4~=1 and not s:find('[^A-Za-z0-9_%-]'),'base64url')
 local out={};local length=#s
 for i=1,length,4 do
  local a,b=assert(lookup[s:sub(i,i)]),assert(lookup[s:sub(i+1,i+1)])
  local c,d=lookup[s:sub(i+2,i+2)],lookup[s:sub(i+3,i+3)]
  if d then out[#out+1]=string.char((a<<2)|(b>>4),((b&15)<<4)|(c>>2),((c&3)<<6)|d)
  elseif c then assert((c&3)==0,'noncanonical base64url');out[#out+1]=string.char((a<<2)|(b>>4),((b&15)<<4)|(c>>2))
  else assert((b&15)==0,'noncanonical base64url');out[#out+1]=string.char((a<<2)|(b>>4))end
  if i%4096==1 then if progress then progress(math.min(length,i+3),length)end;hook()end
 end
 if progress then progress(length,length)end;return table.concat(out)
end
function C.b64encode(s)
 local out,acc,bits={},0,0
 for i=1,#s do acc=(acc<<8)|s:byte(i);bits=bits+8;while bits>=6 do bits=bits-6;local n=(acc>>bits)&63;out[#out+1]=alphabet:sub(n+1,n+1)end;acc=acc&((1<<bits)-1)end
 if bits>0 then local n=(acc<<(6-bits))&63;out[#out+1]=alphabet:sub(n+1,n+1)end;return table.concat(out)
end
local sboxHex='637c777bf26b6fc53001672bfed7ab76ca82c97dfa5947f0add4a2af9ca472c0b7fd9326363ff7cc34a5e5f171d8311504c723c31896059a071280e2eb27b27509832c1a1b6e5aa0523bd6b329e32f8453d100ed20fcb15b6acbbe394a4c58cfd0efaafb434d338545f9027f503c9fa851a3408f929d38f5bcb6da2110fff3d2cd0c13ec5f974417c4a77e3d645d197360814fdc222a908846eeb814de5e0bdbE0323a0a4906245cc2d3ac629195e479e7c8376d8dd54ea96c56f4ea657aae08ba78252e1ca6b4c6e8dd741f4bbd8b8a703eb5664803f60e613557b986c11d9ee1f8981169d98e949b1e87e9ce5528df8ca1890dbfe6426841992d0fb054bb16'
local S={};for i=0,255 do S[i]=tonumber(sboxHex:sub(i*2+1,i*2+2),16)end
local function xtime(v)return ((v<<1)~((v&128)~=0 and 0x11b or 0))&255 end
local function expand(key)
 assert(#key==32,'AES256 key');local w={key:byte(1,32)};local generated,rcon=32,1
 while generated<240 do
  local t={w[generated-3],w[generated-2],w[generated-1],w[generated]}
  if generated%32==0 then t={S[t[2]]~rcon,S[t[3]],S[t[4]],S[t[1]]};rcon=xtime(rcon)
  elseif generated%32==16 then for i=1,4 do t[i]=S[t[i]]end end
  for i=1,4 do generated=generated+1;w[generated]=w[generated-32]~t[i]end
 end;return w
end
-- Standard AES T-tables combine SubBytes/MixColumns; keys and CTR framing are unchanged.
local T0,T1,T2,T3={},{},{},{}
for i=0,255 do
 local v=S[i];local twice=xtime(v);local word=(twice<<24)|(v<<16)|(v<<8)|(twice~v)
 T0[i]=word;T1[i]=rotr(word,8);T2[i]=rotr(word,16);T3[i]=rotr(word,24)
end
local function wordAt(data,i)local a,b,c,d=data:byte(i,i+3);return(a<<24)|(b<<16)|(c<<8)|d end
local function aesWords(a,b,c,d,k)
 a=a~k[0];b=b~k[1];c=c~k[2];d=d~k[3]
 for round=1,13 do
  local o=round*4
  local x=T0[a>>24]~T1[(b>>16)&255]~T2[(c>>8)&255]~T3[d&255]~k[o]
  local y=T0[b>>24]~T1[(c>>16)&255]~T2[(d>>8)&255]~T3[a&255]~k[o+1]
  local z=T0[c>>24]~T1[(d>>16)&255]~T2[(a>>8)&255]~T3[b&255]~k[o+2]
  local w=T0[d>>24]~T1[(a>>16)&255]~T2[(b>>8)&255]~T3[c&255]~k[o+3]
  a,b,c,d=x,y,z,w
 end
 return ((S[a>>24]<<24)|(S[(b>>16)&255]<<16)|(S[(c>>8)&255]<<8)|S[d&255])~k[56],
        ((S[b>>24]<<24)|(S[(c>>16)&255]<<16)|(S[(d>>8)&255]<<8)|S[a&255])~k[57],
        ((S[c>>24]<<24)|(S[(d>>16)&255]<<16)|(S[(a>>8)&255]<<8)|S[b&255])~k[58],
        ((S[d>>24]<<24)|(S[(a>>16)&255]<<16)|(S[(b>>8)&255]<<8)|S[c&255])~k[59]
end
function C.aesCtr(key,iv,data,progress)
 assert(#iv==16,'AES CTR IV');local bytes=expand(key);local k={}
 for i=0,59 do local p=i*4+1;k[i]=(bytes[p]<<24)|(bytes[p+1]<<16)|(bytes[p+2]<<8)|bytes[p+3]end
 local a,b,c,d=wordAt(iv,1),wordAt(iv,5),wordAt(iv,9),wordAt(iv,13);local chunks={}
 for offset=1,#data,16 do
  local x,y,z,w=aesWords(a,b,c,d,k)
  if offset+15<=#data then
   chunks[#chunks+1]=u32(x~wordAt(data,offset))..u32(y~wordAt(data,offset+4))..u32(z~wordAt(data,offset+8))..u32(w~wordAt(data,offset+12))
  else
   local stream=u32(x)..u32(y)..u32(z)..u32(w);local tail={}
   for i=1,#data-offset+1 do tail[i]=string.char(data:byte(offset+i-1)~stream:byte(i))end
   chunks[#chunks+1]=table.concat(tail)
  end
  d=(d+1)&mask;if d==0 then c=(c+1)&mask;if c==0 then b=(b+1)&mask;if b==0 then a=(a+1)&mask end end end
  if offset%128==1 then if progress then progress(math.min(#data,offset+15),#data)end;hook()end
 end;return table.concat(chunks)
end
local function limbs(data,n)local out={};for i=0,n-1 do local pos=#data-i*2;out[i]=(data:byte(pos)or 0)|((data:byte(pos-1)or 0)<<8)end;return out end
local function ge(a,b,n)for i=n-1,0,-1 do if a[i]~=b[i]then return a[i]>b[i]end end;return true end
local function subtract(a,b,n)local borrow=0;for i=0,n-1 do local v=a[i]-b[i]-borrow;borrow=v<0 and 1 or 0;a[i]=v&65535 end;return borrow end
local function doubled(a,mod,n)local out,carry={},0;for i=0,n-1 do local v=a[i]*2+carry;out[i]=v&65535;carry=v>>16 end;if carry>0 or ge(out,mod,n)then subtract(out,mod,n)end;return out end
local function montgomery(a,b,mod,n,inverse)
 local t={};for i=0,n*2+2 do t[i]=0 end
 for i=0,n-1 do
  local carry=0;for j=0,n-1 do local v=t[i+j]+a[j]*b[i]+carry;t[i+j]=v&65535;carry=v>>16 end
  local k=i+n;while carry>0 do local v=t[k]+carry;t[k]=v&65535;carry=v>>16;k=k+1 end
 end
 for i=0,n-1 do
  local m=(t[i]*inverse)&65535;local carry=0
  for j=0,n-1 do local v=t[i+j]+m*mod[j]+carry;t[i+j]=v&65535;carry=v>>16 end
  local k=i+n;while carry>0 do local v=t[k]+carry;t[k]=v&65535;carry=v>>16;k=k+1 end
  if i%2==0 then hook()end
 end
 local out={};for i=0,n-1 do out[i]=t[n+i]end
 if t[n*2]>0 or ge(out,mod,n)then subtract(out,mod,n)end;return out
end
function C.rsaVerify(modulus,signature,message)
 local k=#modulus;if k<256 or k>512 or k%2~=0 or #signature~=k then return false end
 local n=k//2;local mod=limbs(modulus,n);if mod[0]%2==0 then return false end
 local a=limbs(signature,n);if ge(a,mod,n)then return false end
 local inverse=1;for _=1,16 do inverse=(inverse*(2-mod[0]*inverse))&65535 end;inverse=(-inverse)&65535
 for i=1,n*16 do a=doubled(a,mod,n);if i%32==0 then hook()end end
 local result=a;for _=1,16 do result=montgomery(result,result,mod,n,inverse)end;result=montgomery(result,a,mod,n,inverse)
 local one={};for i=0,n-1 do one[i]=i==0 and 1 or 0 end;result=montgomery(result,one,mod,n,inverse)
 local out={};for i=n-1,0,-1 do out[#out+1]=string.char(result[i]>>8,result[i]&255)end
 local digestInfo=C.unhex('3031300d060960864801650304020105000420')..C.sha256(message)
 local expected='\0\1'..string.rep('\255',k-#digestInfo-3)..'\0'..digestInfo
 return C.equal(table.concat(out),expected)
end
function C.openPayload(data,enc,mac,plainHash,progress)
 assert(type(data)=='string'and #data>=53 and #data<=4194304 and data:sub(1,5)=='NVHE1','PAYLOAD_FORMAT')
 local notify=progress or function()end
 local authenticated=data:sub(1,-33);notify('payload_mac',0,#authenticated)
 assert(C.equal(C.hmac(mac,authenticated,function(done,total)notify('payload_mac',done,total)end),data:sub(-32)),'PAYLOAD_MAC')
 notify('payload_mac',#authenticated,#authenticated)
 local ciphertext=data:sub(22,-33);notify('payload_decrypt',0,#ciphertext)
 local plain=C.aesCtr(enc,data:sub(6,21),ciphertext,function(done,total)notify('payload_decrypt',done,total)end)
 notify('payload_decrypt',#plain,#plain);notify('payload_hash',0,#plain)
 assert(C.hex(C.sha256(plain,function(done,total)notify('payload_hash',done,total)end))==plainHash,'PAYLOAD_HASH')
 notify('payload_hash',#plain,#plain);return plain
end
return C
