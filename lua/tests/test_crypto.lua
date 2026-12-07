local root=assert(arg[1]);local C=dofile(root..'/crypto.lua');local J=dofile(root..'/json.lua')
local f=assert(io.open(assert(arg[2]),'rb'));local vectors=J.decode(f:read('*a'));f:close()
local n=0;local function check(value,message)n=n+1;assert(value,message)end
check(C.hex(C.sha256(''))=='e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855','SHA256 empty')
check(C.hex(C.sha256('abc'))=='ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad','SHA256 abc')
check(C.hex(C.sha256(string.rep('a',1000000)))=='cdc76e5c9914fb9281a1c7e284d73e67f1809a48a497200e046d39ccc7112cd0','SHA256 million-byte standard vector')
for _,v in ipairs(vectors.sha or{})do check(C.hex(C.sha256(C.unhex(v.data)))==v.hash,'SHA256 random input and padding boundary match independent Node')end
local large=assert(io.open(assert(arg[3]),'rb'));local largeData=large:read('*a');large:close()
check(C.hex(C.sha256(largeData))==vectors.sha_large_hash,'SHA256 large random input matches independent Node')
check(C.hex(C.hmac(string.rep('\11',20),'Hi There'))=='b0344c61d8db38535ca8afceaf0bf12b881dc200c9833da726e9376c2e32cff7','HMAC RFC4231')
for _,v in ipairs(vectors.aes)do
 local key,iv,plain=C.unhex(v.key),C.unhex(v.iv),C.unhex(v.plain)
 check(C.hex(C.aesCtr(key,iv,plain))==v.cipher,'AES256 CTR encryption matches Node')
 check(C.aesCtr(key,iv,C.unhex(v.cipher))==plain,'AES256 CTR roundtrip')
end
for size=0,65 do local data={};for i=1,size do data[i]=string.char((i*79)%256)end;data=table.concat(data);check(C.b64decode(C.b64encode(data))==data,'base64url roundtrip')end
check(not pcall(C.b64decode,'AB'),'noncanonical base64 is rejected')
for _,v in ipairs(vectors.rsa)do
 local modulus,signature=C.b64decode(v.n),C.b64decode(v.signature)
 check(C.rsaVerify(modulus,signature,v.message),'RSA signature verifies')
 check(not C.rsaVerify(modulus,signature,v.message..'x'),'RSA rejects modified payload')
 check(not C.rsaVerify(modulus,signature:sub(1,-2),v.message),'RSA rejects truncated signature')
end
local p=vectors.payload;local encoded=C.unhex(p.encrypted)
check(C.openPayload(encoded,C.unhex(p.enc),C.unhex(p.mac),p.hash)==C.unhex(p.plain),'authenticated payload decrypts')
local phases={};local order={payload_mac=1,payload_decrypt=2,payload_hash=3};local last=0
check(C.openPayload(encoded,C.unhex(p.enc),C.unhex(p.mac),p.hash,function(stage,done,total)
 check(order[stage]>=last and done>=0 and done<=total,'progress follows authenticated stages and valid byte counts')
 last=order[stage];phases[stage]=done==total or phases[stage]
end)==C.unhex(p.plain),'progress preserves decrypted output')
check(phases.payload_mac and phases.payload_decrypt and phases.payload_hash,'all authenticated stages complete')
local decrypted=false
check(not pcall(C.openPayload,encoded:sub(1,-2)..string.char(encoded:byte(-1)~1),C.unhex(p.enc),C.unhex(p.mac),p.hash,function(stage)if stage=='payload_decrypt'then decrypted=true end end)and not decrypted,'invalid MAC never advances to decryption')
check(not pcall(C.openPayload,encoded:sub(1,-2)..string.char(encoded:byte(-1)~1),C.unhex(p.enc),C.unhex(p.mac),p.hash),'modified payload tag rejected')
check(not pcall(C.openPayload,encoded,C.unhex(p.enc),C.unhex(p.mac),string.rep('0',64)),'wrong payload hash rejected')
for _,invalid in ipairs({'{"x":1,"x":2}','1.e2','01','[1,]','{"x":true,}','{"x":"\\uD800"}','1e+','{"a":NaN}'})do check(not pcall(J.decode,invalid),'malformed JSON rejected: '..invalid)end
local decoded=J.decode('{"text":"Tiếng Việt \\uD83D\\uDD11","n":1.25e2,"ok":false,"nothing":null}')
check(decoded.n==125 and decoded.ok==false and decoded.nothing==J.null,'JSON primitives decode')
check(J.decode(J.encode(decoded)).text==decoded.text,'Unicode JSON roundtrip')
print('Lua crypto/JSON PASS: '..n..' assertions')
