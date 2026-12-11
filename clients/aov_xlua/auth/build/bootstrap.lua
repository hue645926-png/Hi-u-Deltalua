do
if rawget(_G,'NVH_AOV_DIRECT_TAG')~="e82fec9094db4f23d25d18b6508f409aceb3fb2d7a7430dbaaa3427ed9c8927a" then

 local old=rawget(_G,'NVH_AOV_AUTH')
 if old and type(old.shutdown)=='function' then old.shutdown() end
 rawset(_G,'NVH_AOV_AUTH',nil);rawset(_G,'NVH_AOV_DIRECT',nil)
local C=(function()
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

end)()
local J=(function()
-- Bounded JSON parser/encoder; rejects duplicate object keys and executable syntax.
local J={};local null={};J.null=null
function J.decode(source)
 assert(type(source)=='string'and #source<=131072,'JSON_SIZE');local pos=1
 local function skip()local _,last=source:find('^[ \r\n\t]*',pos);pos=(last or pos-1)+1 end
 local function utf(code)
  if code<128 then return string.char(code)elseif code<2048 then return string.char(192|(code>>6),128|(code&63))elseif code<65536 then return string.char(224|(code>>12),128|((code>>6)&63),128|(code&63))end
  return string.char(240|(code>>18),128|((code>>12)&63),128|((code>>6)&63),128|(code&63))
 end
 local function stringValue()
  assert(source:sub(pos,pos)=='"','JSON_STRING');pos=pos+1;local out={}
  while pos<=#source do
   local c=source:sub(pos,pos);pos=pos+1
   if c=='"'then return table.concat(out)end
   if c=='\\'then
    local e=source:sub(pos,pos);pos=pos+1;local map={['"']='"',['\\']='\\',['/']='/',b='\b',f='\f',n='\n',r='\r',t='\t'}
    if e=='u'then
     local h=source:sub(pos,pos+3);assert(h:match('^%x%x%x%x$'),'JSON_UNICODE');local cp=tonumber(h,16);pos=pos+4
     if cp>=0xd800 and cp<=0xdbff then assert(source:sub(pos,pos+1)=='\\u','JSON_SURROGATE');local low=tonumber(source:sub(pos+2,pos+5),16);assert(low and low>=0xdc00 and low<=0xdfff,'JSON_SURROGATE');cp=0x10000+((cp-0xd800)<<10)+(low-0xdc00);pos=pos+6
     else assert(cp<0xdc00 or cp>0xdfff,'JSON_SURROGATE')end
     out[#out+1]=utf(cp)
    else assert(map[e],'JSON_ESCAPE');out[#out+1]=map[e]end
   else assert(c:byte()>=32,'JSON_CONTROL');out[#out+1]=c end
  end;error('JSON_UNCLOSED_STRING')
 end
 local value
 value=function(depth)
  assert(depth<=20,'JSON_DEPTH');skip();local c=source:sub(pos,pos)
  if c=='"'then return stringValue()end
  if c=='{'then
   pos=pos+1;skip();local result={};if source:sub(pos,pos)=='}'then pos=pos+1;return result end
   while true do skip();local key=stringValue();assert(result[key]==nil,'JSON_DUPLICATE_KEY');skip();assert(source:sub(pos,pos)==':','JSON_COLON');pos=pos+1;result[key]=value(depth+1);skip();local nextc=source:sub(pos,pos);pos=pos+1;if nextc=='}'then return result end;assert(nextc==',','JSON_COMMA')end
  elseif c=='['then
   pos=pos+1;skip();local result={};if source:sub(pos,pos)==']'then pos=pos+1;return result end
   while true do result[#result+1]=value(depth+1);skip();local nextc=source:sub(pos,pos);pos=pos+1;if nextc==']'then return result end;assert(nextc==',','JSON_COMMA')end
  end
  for literal,result in pairs({['true']=true,['false']=false,['null']=null})do if source:sub(pos,pos+#literal-1)==literal then pos=pos+#literal;return result end end
  local start=pos;if source:sub(pos,pos)=='-'then pos=pos+1 end
  local digit=source:sub(pos,pos)
  if digit=='0'then pos=pos+1;assert(not source:sub(pos,pos):match('%d'),'JSON_NUMBER')
  else assert(digit:match('[1-9]'),'JSON_VALUE');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  if source:sub(pos,pos)=='.'then pos=pos+1;assert(source:sub(pos,pos):match('%d'),'JSON_NUMBER');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  if source:sub(pos,pos):match('[eE]')then pos=pos+1;if source:sub(pos,pos):match('[+-]')then pos=pos+1 end;assert(source:sub(pos,pos):match('%d'),'JSON_NUMBER');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  local result=tonumber(source:sub(start,pos-1));assert(result and result==result and result~=math.huge and result~=-math.huge,'JSON_NUMBER');return result
 end
 local result=value(0);skip();assert(pos>#source,'JSON_TRAILING');return result
end
local function quote(value)return '"'..value:gsub('[%z\1-\31\\"]',function(c)local simple={['"']='\\"',['\\']='\\\\',['\n']='\\n',['\r']='\\r',['\t']='\\t'};return simple[c]or string.format('\\u%04x',c:byte())end)..'"'end
function J.encode(value)
 local function encode(v,depth)
  assert(depth<20,'JSON_DEPTH');local kind=type(v)
  if v==null or kind=='nil'then return 'null'elseif kind=='boolean'then return v and 'true'or 'false'elseif kind=='number'then assert(v==v and v~=math.huge and v~=-math.huge);return tostring(v)elseif kind=='string'then return quote(v)end
  assert(kind=='table','JSON_TYPE');local out={};local array=#v>0
  if array then for i=1,#v do out[i]=encode(v[i],depth+1)end;return '['..table.concat(out,',')..']'end
  for k,val in pairs(v)do assert(type(k)=='string','JSON_KEY');out[#out+1]=quote(k)..':'..encode(val,depth+1)end;table.sort(out);return '{'..table.concat(out,',')..'}'
 end;return encode(value,0)
end
return J

end)()
local A=(function()
-- Online license client. Dependencies are injected for native and protocol tests.
-- This is a licensing boundary, not a claim of protection against runtime memory dumps.
local A={}
function A.new(config,deps,C,J)
 assert(config.game=='aov'and config.client_abi=='aov-xlua-5013-v1'and not config.channel_id and not config.payload_delivery and config.release_id:match('^aov%-5013%-'),'AOV_CONFIG')
 assert(config.endpoint:match('^https://[^/]+$')or(config.test_only and config.endpoint:match('^http://127%.0%.0%.1:%d+$')),'HTTPS_REQUIRED')
 assert(config.public_key.e=='AQAB','RSA_EXPONENT')
 local brand=(type(deps.brand)=='string'and deps.brand:match('^%s*(.-)%s*$')~='')and deps.brand:match('^%s*(.-)%s*$')or 'NVHMOD'
 local phase,message='login','Nhập key để đăng nhập '..brand..'.'
 local device,refresh,claims,deadline,refreshAt,busy,generation=nil,nil,nil,0,0,false,0
 local access,deviceInfo,brandLogo
 local sequence=0;local lastClock=0
 local function clock()lastClock=math.max(lastClock,deps.clock());return lastClock end
 local function emit()if deps.status then deps.status({phase=phase,message=message,license_expires_at=claims and claims.lexp or nil,busy=busy,menu_version=claims and claims.version or nil,release_id=claims and claims.rid or nil})end end
 local function progress(stage)if deps.progress then deps.progress(stage)end end
 local function status(p,m)phase=p;message=m;emit()end
 local function revoke(reason)
  local was=claims~=nil;generation=generation+1;claims=nil;refresh=nil;access=nil;deadline=0;busy=false
  status('login',reason or 'Phiên đã kết thúc. Vui lòng đăng nhập lại.')
  if was and deps.revoked then deps.revoked(message)end
 end
 local function nonce()
  sequence=sequence+1
  -- Freshness identifier, not a secret or encryption key. Keys come from server CSPRNG.
  return C.hex(C.sha256((device or '')..'|'..deps.wall()..'|'..clock()..'|'..sequence..'|'..tostring({})))
 end
 local function verify(token,expected,expectedClient)
  assert(type(token)=='string'and #token<16384,'TOKEN_FORMAT')
  local h,p,s=token:match('^([A-Za-z0-9_-]+)%.([A-Za-z0-9_-]+)%.([A-Za-z0-9_-]+)$');assert(h,'TOKEN_FORMAT')
  local header=J.decode(C.b64decode(h));assert(header.alg=='RS256'and header.typ=='JWT'and header.kid==config.public_key.kid,'TOKEN_HEADER')
  assert(C.rsaVerify(C.b64decode(config.public_key.n),C.b64decode(s),h..'.'..p),'TOKEN_SIGNATURE')
  local v=J.decode(C.b64decode(p));assert(v.iss==config.issuer and v.aud==config.audience and v.kid==config.public_key.kid,'TOKEN_SCOPE')
  assert(v.game==config.game and v.client_abi==config.client_abi,'AOV_TOKEN_RUNTIME')
  assert(v.rid==config.release_id,'TOKEN_SCOPE')
  assert(v.nonce==expected and v.cnonce==expectedClient and v.did==C.hex(C.sha256(device)),'TOKEN_BINDING')
  for _,k in ipairs({'iat','nbf','exp','lexp'})do assert(type(v[k])=='number'and v[k]%1==0,'TOKEN_TIME')end
  assert(v.nbf<=v.iat and v.exp>v.iat and v.exp<=v.iat+900 and v.lexp>=v.exp,'TOKEN_TIME')
  assert(math.abs(deps.wall()-v.iat)<=300 and deps.wall()<v.exp,'CLOCK_SKEW')
  assert(type(v.sub)=='string'and type(v.sid)=='string','TOKEN_SESSION')
  local core=false;for _,feature in ipairs(v.features or {})do if feature=='core'then core=true end end;assert(core,'TOKEN_FEATURE')
  assert(v.psha==config.payload_sha256,'TOKEN_RELEASE_HASH')
  if v.dhw~=nil then assert(deviceInfo and v.dhw==deviceInfo.native_hash and #v.dhw==64,'TOKEN_DEVICE_IDENTITY')end
  assert(v.delivery==nil and #C.b64decode(v.pk_enc)==32 and #C.b64decode(v.pk_mac)==32,'TOKEN_KEYS')
  return v
 end
 local function request(path,data,callback)
  local done=false
  local ok,err=pcall(deps.transport,path,data,function(code,result)
   if done then return end;done=true;callback(code,result)
  end)
  if not ok and not done then done=true;callback(0,{code='NETWORK_ERROR',message='Không tạo được kết nối HTTPS.'})end
 end
 local function failure(code,result,renewal)
  busy=false
  if renewal and code==0 or renewal and code>=500 or renewal and code==429 then
   message='Mất kết nối máy chủ. Đang thử lại…';refreshAt=clock()+15;emit();return
  end
  revoke(result and result.message or 'Không thể xác thực key. Vui lòng thử lại.')
 end
 local function exchange(key,renewal)
  busy=true;local serial=generation;local began=clock();local clientNonce=nonce();status(renewal and 'active'or 'connecting',renewal and 'Đang kiểm tra phiên…'or 'Đang xác thực key…')
  local challengeData={device_id=device,client_nonce=clientNonce}
  challengeData.release_id=config.release_id
  request('/api/auth/challenge',challengeData,function(code,challenge)
   if serial~=generation then return end
   if code~=200 or type(challenge)~='table'or type(challenge.nonce)~='string'or type(challenge.challenge_id)~='string'then failure(code,challenge,renewal);return end
   local data={device_id=device,nonce=challenge.nonce,challenge_id=challenge.challenge_id,device_info=deviceInfo}
   if not renewal then progress('challenge')end
   local releaseId=config.release_id
   if renewal then data.refresh_token=refresh else data.key=key;data.release_id=releaseId end
   request(renewal and '/api/auth/refresh'or '/api/auth/login',data,function(http,result)
    data.key=nil;data.refresh_token=nil
    if serial~=generation then return end
    if http~=200 or type(result)~='table'then failure(http,result,renewal);return end
    deps.run(function()local v=verify(result.token,challenge.nonce,clientNonce);assert(v.rid==releaseId,'TOKEN_RELEASE_BINDING');if renewal and claims then assert(v.rid==claims.rid,'TOKEN_SESSION_VERSION')end;return v end,function(ok,value)
     if serial~=generation then return end
     if not ok then failure(401,{message=tostring(value):find('CLOCK_SKEW',1,true)and 'Ngày giờ thiết bị chưa đúng. Bật thời gian tự động rồi thử lại.'or 'Chữ ký hoặc dữ liệu xác thực không hợp lệ.'},renewal);return end
     if type(result.refresh_token)~='string'or #result.refresh_token<32 then failure(401,{message='Máy chủ trả về phiên không hợp lệ.'},renewal);return end
     local was=claims~=nil;claims=value;access=result.token;refresh=result.refresh_token;busy=false
     if type(result.brand_logo_b64)=='string'and #result.brand_logo_b64>24 then
      local okLogo,decodedLogo=pcall(C.b64decode,result.brand_logo_b64)
      if okLogo and type(decodedLogo)=='string'and #decodedLogo>24 then brandLogo=decodedLogo end
     elseif not renewal then brandLogo=nil end
     if type(value.brand)=='string'and value.brand:match('^%s*(.-)%s*$')~=''then brand=value.brand:match('^%s*(.-)%s*$')end
     local t=clock();local remaining=value.exp-value.iat-(t-began);if remaining<=0 then revoke('Key đã hết hạn.');return end;deadline=t+math.min(remaining,240);refreshAt=t+math.min(120,remaining)
     status('active','Key hợp lệ.')
     if not was and deps.authorized then deps.authorized()end
    end)
   end)
  end)
 end
 local client={}
 function client.login(key)
  if busy or claims then return false end
  if type(key)~='string'then return false end;key=key:match('^%s*(.-)%s*$'):upper()
  if #key<10 or #key>96 or not key:match('^[A-Z0-9-]+$')then status('login','Key không đúng định dạng.');return false end
  generation=generation+1;progress('begin')
  if deps.deviceProfile then local ok,info=pcall(deps.deviceProfile);deviceInfo=ok and type(info)=='table'and info or nil end
  if device then progress('device');exchange(key,false)else
   busy=true;status('connecting','Đang đăng ký thiết bị…');local serial=generation
   request('/api/auth/install',{},function(code,result)
    if serial~=generation then return end
    if code~=200 or type(result)~='table'or type(result.device_id)~='string'or not result.device_id:match('^[A-Za-z0-9_-]+$')or #result.device_id~=48 or not result.device_id:match('^AOV1_') then failure(code,result,false);return end
    device=result.device_id;progress('device')
    if deps.saveDevice then deps.saveDevice(device)end
    exchange(key,false)
   end)
  end;return true
 end
 function client.setDevice(value)assert(not claims and not busy);if type(value)=='string'and value:match('^[A-Za-z0-9_-]+$')and #value==48 and value:match('^AOV1_')then device=value end end
 function client.isAuthorized()return claims~=nil and clock()<deadline end
 function client.poll()
  if not claims then return end
  if clock()>=deadline then revoke('Không xác thực lại được phiên. Đăng nhập để tiếp tục.');return end
  if not busy and clock()>=refreshAt then exchange(nil,true)end
 end
 function client.logout()revoke('Đã đăng xuất. Nhập key để tiếp tục.')end
 function client.state()return{phase=phase,message=message,busy=busy,license_expires_at=claims and claims.lexp or nil,release_id=claims and claims.rid or nil,menu_version=claims and claims.version or nil}end
 function client.brand()
  return (claims and type(claims.brand)=='string'and claims.brand~='')and claims.brand or nil
 end
 function client.brandLogo()
  return brandLogo
 end
 function client.configScope()
  if not claims or type(claims.sub)~='string'then return nil end
  local clean=claims.sub:gsub('[^A-Za-z0-9]',''):sub(1,16)
  return #clean>=6 and clean or nil
 end
 return client
end
return A

end)()
local H=(function()
-- AOV-only wire adapter. Crosses XLua using strings; native owns all requests.
local H={}
function H.new(J,cs,clock,C)
 local pp=assert(cs.UnityEngine.PlayerPrefs);local requests={}
 local traceSlot,errorSlot='NVHMOD.AOV.http.trace','NVHMOD.AOV.http.error'
 local function bridge(operation,payload)
  rawset(_G,'NVH_AOV_RESULT',nil);pp.SetString(traceSlot,'LUA-CALL');pp.DeleteKey(errorSlot)
  local ok,reason=pcall(function()
   local cls=cs.Assets.Scripts.GameSystem.CChatController
   local cc=cls.instance or(cls.GetInstance and cls.GetInstance());assert(cc,'NVH_NO_CHAT_BRIDGE')
   cc:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_v1:'..operation..':'..payload)
  end)
  local r=rawget(_G,'NVH_AOV_RESULT');rawset(_G,'NVH_AOV_RESULT',nil)
  local trace,nativeError=pp.GetString(traceSlot,'NO-TRACE'),pp.GetString(errorSlot,'')
  pp.DeleteKey(traceSlot);pp.DeleteKey(errorSlot)
  if nativeError~=''then return{code=0,error=nativeError}end
  if not ok or type(r)~='table'then
   local kind=not ok and(tostring(reason):match('([A-Za-z_][A-Za-z0-9_.]*Exception)')or 'CALL-FAILED')or 'NO-RESULT'
   return{code=0,error='NVH-AOV-BRIDGE/'..trace..'/'..kind}
  end
  if type(r.code)~='number'or r.code%1~=0 or type(r.id)~='string'or type(r.text)~='string'or type(r.error)~='string'then return{code=0,error='NVH-AOV-RESULT'}end
  return r
 end
 local function cancel(item)
  item.payload=nil
  if item.id then bridge('cancel',item.id);item.id=nil end
 end
 local h={}
 function h.cancelRequests()local old=requests;requests={};for _,item in ipairs(old)do cancel(item)end end
 function h.transport(path,data,done)
  local operation=path:match('^/api/auth/(%a+)$')
  assert(operation=='install'or operation=='challenge'or operation=='login'or operation=='refresh','NVH_AOV_ROUTE')
  assert(#requests<1,'NVH_AOV_BUSY')
  local body=J.encode(data);assert(#body<=8192,'NVH_AOV_REQUEST_SIZE')
  requests[#requests+1]={operation=operation,payload=C.b64encode(body),began=clock(),done=done}
 end
 function h.pump()
  local old=requests;requests={}
  for _,item in ipairs(old)do
   if clock()-item.began>=18 then cancel(item);item.done(0,{message='NVH-AOV-TIMEOUT'})
   else
    local r
    if item.id then r=bridge('poll',item.id)else r=bridge(item.operation,item.payload);item.payload=nil end
    if r.code==-1 and #r.id==32 and not r.id:find('[^a-f0-9]')then
     item.id=r.id;requests[#requests+1]=item
    else
     if r.code==0 and r.error and r.error:find('NVH-AOV-BRIDGE',1,true)then cancel(item)else item.id=nil end
     if r.code>0 and type(r.text)=='string'and #r.text<=131072 then
      local ok,value=pcall(J.decode,r.text)
      if ok and type(value)=='table'then item.done(r.code,value)else item.done(0,{message='NVH-AOV-JSON'})end
     else item.done(0,{message='Lỗi đăng nhập Liên Quân. '..(r.error or 'NVH-AOV-RESPONSE')})end
    end
   end
  end
 end
 return h
end
return H

end)()
local M=(function()
-- Mount the rebuilt runtime only after signed authorization; verify its canvas.
local M={}
function M.new(cs,clock)
 local ue=assert(cs.UnityEngine);local pp=assert(ue.PlayerPrefs)
 local pending,loaded,ready,reason=nil,false,false,nil
 local roots={}
 local names={'__nvhMenuCanvas','__nvhOpenerCv'}
 local required={'__nvhMenuCanvas','__nvhPanel','__nvhHeaderTx','__nvhClose','__nvhTab0','__nvhSw0'}
 local errorSlot='NVHMOD.AOV.menu.error'
 local fontChecked=false
 local function textReady()
  local ok,valid=pcall(function()
   local root=ue.GameObject.Find('__nvhMenuCanvas')
   local header=ue.GameObject.Find('__nvhHeaderTx')
   if root==nil or header==nil then return false end
   local kind=typeof(ue.UI.Text);local title=header:GetComponent(kind)
   if title==nil then return false end
   if title.font==nil and not fontChecked then
    local font=nil
    pcall(function()local all=ue.Resources.FindObjectsOfTypeAll(typeof(ue.Font));if all and all.Length>0 then font=all[0]end end)
    for _,name in ipairs({'LegacyRuntime.ttf','Arial.ttf'})do
     if font==nil then pcall(function()font=ue.Resources.GetBuiltinResource(typeof(ue.Font),name)end)end
    end
    if font~=nil then
     local labels=root:GetComponentsInChildren(kind,true)
     for i=0,labels.Length-1 do if labels[i].font==nil then labels[i].font=font end end
    end
    fontChecked=true
   end
   return title.font~=nil and type(title.text)=='string'and title.text~=''
  end)
  return ok and valid==true
 end
 local function remember()
  for _,name in ipairs(names)do
   local current=ue.GameObject.Find(name)
   if current~=nil then
    local previous=roots[name]
    if previous~=nil and previous~=current then pcall(function()previous:SetActive(false);ue.Object.Destroy(previous)end)end
    roots[name]=current
   end
  end
 end
 local function hide()
  remember()
  for name,g in pairs(roots)do pcall(function()g:SetActive(false);ue.Object.Destroy(g)end);roots[name]=nil end
 end
 local function send(operation)
  rawset(_G,'NVH_AOV_MENU_RESULT',nil);pp.DeleteKey(errorSlot)
  local cls=cs.Assets.Scripts.GameSystem.CChatController
  local cc=cls.instance or(cls.GetInstance and cls.GetInstance())
  assert(cc and cc.CChatNetUT_Send_Lobby_Chat,'NVH-MENU-CHAT')
  cc:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_menu_v1:'..operation)
  local reply=rawget(_G,'NVH_AOV_MENU_RESULT')
  if operation=='mount'and type(reply)=='table'and type(reply.challenge)=='string'then
   local client=rawget(_G,'NVH_AOV_AUTH')
   if not client or not client.isAuthorized()then return false,'NVH-MENU-NOT-AUTHORIZED'end
   rawset(_G,'NVH_AOV_MENU_RESULT',nil)
   cc:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_menu_v1:mount_ok:'..reply.challenge)
   reply=rawget(_G,'NVH_AOV_MENU_RESULT')
  end
  if type(reply)~='table'then return false,pp.GetString(errorSlot,'NVH-MENU-NO-REPLY')end
  if reply.ok~=true then return false,tostring(reply.error or 'NVH-MENU-LOAD')end
  return true
 end
 local api={}
 function api.start()
  if pending or loaded then return true end
  reason=nil;ready=false;fontChecked=false
  pp.DeleteKey('NVHMOD.AOV.menu.ui.error');pp.DeleteKey('NVHMOD.AOV.menu.ui.calls')
  pp.SetInt('NVHMOD.AOV.menu.lobbyPaint',1)
  pp.SetInt('__nvhMenuOpen',1);pp.SetInt('__nvhTab',0)
  pending={phase='queued',untilTime=clock()+15}
  return true
 end
 function api.stop()
  local needsNative=loaded or(pending and pending.phase~='queued')
  pending=nil;loaded=false;ready=false
  local ok,error=true,nil
  if needsNative then
   local called,a,b=pcall(send,'unmount')
   ok=called and a==true;error=called and b or 'NVH-MENU-UNMOUNT'
  end
  pp.DeleteKey('NVHMOD.AOV.menu.lobbyPaint')
  hide()
  if not ok then reason=error or 'NVH-MENU-ROLLBACK'end
  return ok,reason
 end
 function api.pump()
  if loaded then remember()end
  if not pending and not loaded then return end
  if pending and pending.phase=='queued'then
   pending.phase='sent'
   local called,ok,error=pcall(send,'mount')
   if not called or not ok then
    reason=called and(error or 'NVH-MENU-LOAD')or 'NVH-MENU-BRIDGE'
    api.stop();return
   end
   loaded=true;pending.phase='canvas'
  end
  local cc=cs.Assets.Scripts.GameSystem.CChatController
  local instance=cc.instance or cc.GetInstance()
  instance:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_menu_v1:paint')
  if not pending then return end
  remember()
  if pp.GetInt('NVHMOD.AOV.menu.ui.error',0)~=0 then
   reason='NVH-MENU-UI-EXCEPTION';api.stop();return
  end
  local missing=nil
  for _,name in ipairs(required)do
   local g=ue.GameObject.Find(name)
   if g==nil or not g.activeInHierarchy then missing=name;break end
  end
  if not missing and not textReady()then missing='menu_text_or_font'end
  if not missing then ready=true;pending=nil;return end
  if clock()>=pending.untilTime then
   local calls=pp.GetInt('NVHMOD.AOV.menu.ui.calls',0)
   reason='NVH-MENU-UI-TIMEOUT: '..missing..' [ui='..tostring(calls)..']';api.stop()
  end
 end
 function api.state()return{loading=pending~=nil,loaded=loaded,ready=ready,error=reason}end
 return api
end
return M

end)()
local U=(function()
-- Native API names are checked against UnityFramework/metadata for build 1.64.1.1810130.
local U={}
function U.new(config,J,C,H,M)
 local cs=assert(rawget(_G,'CS'),'NVH_NO_CS')
 local ue=assert(cs.UnityEngine,'NVH_NO_UNITY')
 local pp=assert(ue.PlayerPrefs,'NVH_NO_PREFS')
 local fields={
  code='라이선스상태저장소.표시코드',expiry='라이선스상태저장소.만료시각',
  plan='라이선스상태저장소.패키지명',features='라이선스상태저장소.활성기능수',
 }
 local deviceSlot='NVHMOD.AOV5013.install.v2'
 local markerName='리소스동기화완료표식'
 local p={}
 function p.clock()
  local value=tonumber(ue.Time.realtimeSinceStartup)
  assert(value,'NVH_NO_CLOCK');return value
 end
 function p.wall()return os.time()end
 function p.loadDevice()return pp.GetString(deviceSlot,'')end
 function p.saveDevice(value)pp.SetString(deviceSlot,value);pp.Save()end
 function p.deviceProfile()
  -- The deployed backend accepts installation identity and UE-specific native sources.
  -- Use its supported installation identity; never label a Unity ID as a UE ID.
  local info={id_source='installation_only',platform='ios',platform_source='measured_ios_ipa',
   model=tostring(ue.SystemInfo.deviceModel or ''),os_version=tostring(ue.SystemInfo.operatingSystem or ''),
   client_build='aov-xlua-5013-v1',package_name='com.garena.game.kgvn'}
  local ok,uid=pcall(function()return ue.SystemInfo.deviceUniqueIdentifier end)
  if ok and type(uid)=='string'and #uid>=16 and #uid<=256 and not uid:gsub('-',''):match('^0+$')then info.id_source='UnityEngine.SystemInfo.deviceUniqueIdentifier';info.native_hash=C.hex(C.sha256(uid))end
  return info
 end
 function p.license(s,authorized,scope)
  local marker=ue.GameObject.Find(markerName)
  if authorized then
   if marker==nil then marker=ue.GameObject(markerName);ue.Object.DontDestroyOnLoad(marker)end
   pp.SetString(fields.code,'NVHMOD-'..(scope or 'SESSION'))
   pp.SetString(fields.expiry,tostring(s.license_expires_at or 0))
   pp.SetString(fields.plan,'NVHMOD');pp.SetString(fields.features,'Phiên có chữ ký')
  else
   if marker~=nil then marker:SetActive(false);ue.Object.Destroy(marker)end
   for _,key in pairs(fields)do pp.DeleteKey(key)end
  end
 end
 local http=assert(H,'NVH_NO_NATIVE_HTTP_MODULE').new(J,cs,p.clock,C)
 local menu=config.runtime_menu_required and assert(M,'NVH_NO_MENU_MODULE').new(cs,p.clock)or nil
 p.transport=http.transport;p.cancelRequests=http.cancelRequests
 function p.pump()http.pump();if menu then menu.pump()end end
 if menu then p.menuStart=menu.start;p.menuStop=menu.stop;p.menuState=menu.state end
 function p.startTick(callback)
  local n=rawget(_G,'N')
  local cls=(n and n.OLDSYS_CTimerManager)or cs.OLDSYS_CTimerManager
  assert(cls,'NVH_NO_TIMER_CLASS')
  local tm=cls.instance or(cls.GetInstance and cls.GetInstance())
  assert(tm,'NVH_NO_TIMER_INSTANCE')
  local interval=(config.runtime and config.runtime.tick_ms)or 50
  assert(interval>=50 and interval<=1000,'NVH_TIMER_INTERVAL')
  local alive=true
  -- Measured _AddTimer maps count=0 to -1 (repeat). Register once; never
  -- append another timer from this callback: UpdateTimer visits new entries.
  local id=tm:AddTimer(interval,0,function()if alive then callback()end end)
  assert(type(tonumber(id))=='number','NVH_TIMER_START_FAILED')
  return function()
   if not alive then return end
   alive=false
   pcall(function()tm:RemoveTimer(id)end)
   p.cancelRequests()
  end
 end
 function p.openGui(key,submit)
  local fn=rawget(_G,'NVH_AOV_OPEN_GUI')
  if type(fn)=='function'then fn(key,submit)end
 end
 return p
end
return U

end)()
local R=(function()
-- License lifecycle and cooperative signature verification for the AOV client.
-- No HTTP, recurring timer or RSA job is started merely by opening the lobby.
local R={}
function R.new(config,platform,A,C,J)
 local api,client={},nil
 local listeners,serial={},0
 local jobs,activeCoroutine={},nil
 local closed,processing=false,false
 local stopTimer=nil
 local attemptUntil=0
 local lastDiagnostic=nil
 local menuPhase='idle'
 local resetting=false
 local last={phase='login',message='Nhập key NVHMOD để đăng nhập.',busy=false}
 local policy=config.runtime or {}
 local maxResumes=policy.max_crypto_resumes or 16
 local workBudget=(policy.work_budget_ms or 1.5)/1000
 local workClock=platform.workClock or os.clock
 assert(maxResumes>=1 and maxResumes<=16,'NVH_CRYPTO_BATCH')
 assert(workBudget>0 and workBudget<=0.002,'NVH_CRYPTO_BUDGET')

 local function notify(state)
  local authorized=client and client.isAuthorized()
  if config.runtime_menu_required then
   if not authorized then
    if menuPhase~='idle'then
     local ok,reason=platform.menuStop();if not ok then lastDiagnostic=reason end
     menuPhase='idle'
    end
   elseif menuPhase=='idle'then
    assert(platform.menuStart and platform.menuState and platform.menuStop,'NVH-MENU-PLATFORM')
    platform.menuStart();menuPhase='loading'
   end
   if authorized then
    local original=state;state={};for k,v in pairs(original)do state[k]=v end
    if menuPhase~='ready'then state.phase='loading_menu';state.busy=true;state.message='Key hợp lệ. Đang nạp menu Liên Quân…'
    else state.message='Menu Liên Quân đã sẵn sàng.';state.menu_ready=true end
   end
  end
  last=state
  platform.license(state,client and client.isAuthorized(),client and client.configScope())
  local snapshot={}
  for id,fn in pairs(listeners)do snapshot[#snapshot+1]={id,fn}end
  for _,item in ipairs(snapshot)do
   if listeners[item[1]]==item[2]then pcall(item[2],state)end
  end
 end
 local function enqueue(fn,done)
  jobs[#jobs+1]={co=coroutine.create(fn),done=done}
 end
 C.setYield(function()
  local co,main=coroutine.running()
  if not main and co==activeCoroutine then coroutine.yield()end
 end)
 client=A.new(config,{
  clock=platform.clock,wall=platform.wall,transport=platform.transport,run=enqueue,
  deviceProfile=platform.deviceProfile,saveDevice=platform.saveDevice,brand='NVHMOD',
  status=function(state)
   if resetting then return end
   if not state.busy then attemptUntil=0 end
   if state.phase=='login'and not state.busy then jobs={}end
   notify(state)
  end,
 },C,J)
 client.setDevice(platform.loadDevice())
 platform.license(last,false,nil)

 local function hasWork()
  return client.state().busy or client.isAuthorized()or #jobs>0
 end
 local function suspendIfIdle()
  if processing or(not closed and hasWork())then return end
  local cancel=stopTimer;stopTimer=nil
  if cancel then cancel()end
 end
 local function reset(silent)
  local previous=resetting;resetting=silent or resetting
  local ok,reason=pcall(function()
   platform.cancelRequests()
   jobs={};activeCoroutine=nil;attemptUntil=0
   client.logout()
  end)
  resetting=previous
  if not ok then error(reason,0)end
 end
 local function tick()
  if closed then return end
  client.poll()
  platform.pump()
  local began=workClock()
  local resumed=0
  -- CPU time plus a hard batch limit: a coarse Unity frame clock cannot turn
  -- a signature job into an unbounded batch on the main thread.
  while #jobs>0 and resumed<maxResumes and workClock()-began<workBudget do
   local job=jobs[1]
   activeCoroutine=job.co
   local ok,value=coroutine.resume(job.co)
   activeCoroutine=nil
   resumed=resumed+1
   if not ok or coroutine.status(job.co)=='dead'then
    table.remove(jobs,1)
    job.done(ok,value)
   end
  end
  client.poll()
  if config.runtime_menu_required and menuPhase=='loading'and client.isAuthorized()then
   local status=platform.menuState()
   if status.error then
    lastDiagnostic=status.error;reset(true)
    notify({phase='login',message='Không mở được menu Liên Quân: '..tostring(status.error),busy=false})
   elseif status.ready then menuPhase='ready';notify(client.state())end
  end
  if attemptUntil>0 and platform.clock()>=attemptUntil then
   reset(true)
   notify({phase='login',message='Hết thời gian kết nối panel NVHMOD. Vui lòng thử lại.',busy=false})
  end
 end
 local function onTick()
  if processing then return end
  processing=true
  local ok,reason=pcall(tick)
  if not ok then
   lastDiagnostic=tostring(reason)
   reset(true)
   notify({phase='login',message='Lỗi client NVHMOD. Vui lòng mở lại bảng đăng nhập.',busy=false})
  end
  processing=false
  suspendIfIdle()
 end
 local function ensureTimer()
  if stopTimer or not hasWork()then return true end
  local ok,cancel=pcall(platform.startTick,onTick)
  if not ok or type(cancel)~='function'then
   lastDiagnostic=tostring(cancel)
   reset(true)
   notify({phase='login',message='Không khởi tạo được bộ xử lý đăng nhập NVHMOD.',busy=false})
   return false
  end
  stopTimer=cancel
  return true
 end

 function api.subscribe(fn)
  assert(type(fn)=='function')
  serial=serial+1;local id=serial;listeners[id]=fn;pcall(fn,last)
  return function()listeners[id]=nil end
 end
 function api.state()
  local result={};for key,value in pairs(last)do result[key]=value end
  return result
 end
 function api.diagnostic()return lastDiagnostic end
 function api.isAuthorized()return not closed and client.isAuthorized()end
 function api.login(key)
  if closed or client.state().busy then return false end
  if client.isAuthorized()then reset()end
  attemptUntil=platform.clock()+45
  local accepted=client.login(key)
  if not accepted then attemptUntil=0;suspendIfIdle();return false end
  if not ensureTimer()then return false end
  suspendIfIdle()
  return true
 end
 function api.logout()
  if closed then return end
  reset();suspendIfIdle()
 end
 function api.command(value)
  value=type(value)=='string'and value:match('^%s*(.-)%s*$')or ''
  local lower=value:lower()
  if lower=='off'or lower=='clear'or lower=='reset'then
   api.logout();platform.openGui('',false)
  else platform.openGui(value,value~='')end
 end
 function api.shutdown()
  if closed then return end
  reset();closed=true;listeners={}
  suspendIfIdle();C.setYield(nil)
 end
 return api
end
return R

end)()
local B=(function()
-- Runs only from native VM7; connects verified results to the original GUI.
local B={}
function B.new(client)
 local active,terminal=false,false
 local function complete(state)
  if not active then return end
  local waiting=rawget(_G,'__kr_key_gui_wait')
  if waiting then
   rawset(_G,'__kr_key_gui_msg',state.message or '')
   rawset(_G,'__kr_key_gui_pending',state.busy and true or nil)
  end
  if state.busy then return end
  terminal=true;active=false
  local authorized=client.isAuthorized()and state.menu_ready~=false
  rawset(_G,'__kr_key_gui_ok',authorized)
  rawset(_G,'__kr_key_gui_msg',state.message or '')
  rawset(_G,'__kr_key_gui_ttl',authorized and 'KÍCH HOẠT NVHMOD THÀNH CÔNG' or 'XÁC THỰC NVHMOD THẤT BẠI')
  rawset(_G,'__kr_key_gui_pending',nil)
  local finish=rawget(_G,'__kr_key_gui_finish')
  if waiting and type(finish)=='function' then finish(true)
  elseif not waiting then
   pcall(function()
    local n=rawget(_G,'N');local cls=n and n.OLDSYS_CUIManager
    if not cls then cls=CS.Assets.Scripts.UI.OLDSYS_CUIManager end
    local ui=cls and (cls.instance or (cls.GetInstance and cls.GetInstance()))
    if authorized then
     if ui and ui.OpenTips then ui:OpenTips('NVHMOD Liên Quân',false,2.0)end
    elseif ui and ui.OpenMessageBoxWithTitle then ui:OpenMessageBoxWithTitle(state.message or '',rawget(_G,'__kr_key_gui_ttl'),false)end
   end)
  end
 end
 client.subscribe(complete)
 function B.start(key)
  if client.state().busy then rawset(_G,'__kr_key_gui_pending',true);return false end
  -- Suppress the old session's logout notification before starting a new key.
  -- Otherwise it could complete the new GUI attempt before login has begun.
  if client.isAuthorized() then active=false;client.logout() end
  active=true;terminal=false
  local accepted=client.login(key)
  if not accepted and not terminal then complete(client.state()) end
  return accepted
 end
 function B.logout()
  active=false;terminal=true
  rawset(_G,'__kr_key_gui_pending',nil)
  rawset(_G,'__kr_key_gui_finish',nil)
  rawset(_G,'__kr_key_gui_wait',nil)
  client.logout()
 end
 return B
end
return B

end)()
local config=J.decode("{\"audience\":\"NVHMOD\",\"client_abi\":\"aov-xlua-5013-v1\",\"endpoint\":\"https://nvhmod-license-v1.nguyenhieu1842006.workers.dev\",\"game\":\"aov\",\"issuer\":\"nvhmod-license\",\"payload_sha256\":\"e82fec9094db4f23d25d18b6508f409aceb3fb2d7a7430dbaaa3427ed9c8927a\",\"public_key\":{\"e\":\"AQAB\",\"kid\":\"nvh-BWTp3xachqs\",\"kty\":\"RSA\",\"n\":\"xxK5_mP_ZKHclxywy6dHQiJCxUWEgRNJuYRfa_xEzcjnDXqN4H8qQcFYxQ0mdZTrrUPETUsApiH77xzGh4FuxByBQaetL5nIRwFqpLsGkQh0TMXBGTKZns0sgyPgvlu4QF4HRPyO3VO9fOW96Lfzd3KJhxuozDMxXjqnPsS-bnM_1Ski4DW5CY9Jok8nMvun9ZozqJEiZ-bLtHxVPfZxRBB084i03MspXtFx8NRF96ALYROkfI3VFlPJywBq2-Sw_n0Zd5lKG-9ifRIr9tW9aPUX6Fxu-Ay__ewDqeUuPZVQkZqLrZg-jHvJ-a750yD-23fi6CwcpdFdYebVaDII9Q\"},\"release_id\":\"aov-5013-auth-v7-e82fec9094db\",\"runtime\":{\"lazy_timer\":true,\"max_crypto_resumes\":16,\"tick_ms\":50,\"work_budget_ms\":1.5},\"runtime_menu_required\":true}")

 local client=R.new(config,U.new(config,J,C,H,M),A,C,J)
 rawset(_G,'NVH_AOV_AUTH',client);rawset(_G,'NVH_AOV_DIRECT',B.new(client))
rawset(_G,'NVH_AOV_DIRECT_TAG',"e82fec9094db4f23d25d18b6508f409aceb3fb2d7a7430dbaaa3427ed9c8927a")
end
end
