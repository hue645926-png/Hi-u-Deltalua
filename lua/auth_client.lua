-- Online license client. Dependencies are injected for native and protocol tests.
-- This is a licensing boundary, not a claim of protection against runtime memory dumps.
local A={}
function A.new(config,deps,C,J)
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
  if config.channel_id then assert(v.channel==config.channel_id and v.abi==config.abi and type(v.rid)=='string'and #v.rid<=80,'TOKEN_CHANNEL')else assert(v.rid==config.release_id,'TOKEN_SCOPE')end
  assert(v.nonce==expected and v.cnonce==expectedClient and v.did==C.hex(C.sha256(device)),'TOKEN_BINDING')
  for _,k in ipairs({'iat','nbf','exp','lexp'})do assert(type(v[k])=='number'and v[k]%1==0,'TOKEN_TIME')end
  assert(v.nbf<=v.iat and v.exp>v.iat and v.exp<=v.iat+900 and v.lexp>=v.exp,'TOKEN_TIME')
  assert(math.abs(deps.wall()-v.iat)<=300 and deps.wall()<v.exp,'CLOCK_SKEW')
  assert(type(v.sub)=='string'and type(v.sid)=='string','TOKEN_SESSION')
  local core=false;for _,feature in ipairs(v.features or {})do if feature=='core'then core=true end end;assert(core,'TOKEN_FEATURE')
  if config.channel_id then assert(type(v.psha)=='string'and #v.psha==64 and not v.psha:find('[^a-f0-9]'),'TOKEN_RELEASE_HASH')else assert(v.psha==config.payload_sha256,'TOKEN_RELEASE_HASH')end
  if v.dhw~=nil then assert(deviceInfo and v.dhw==deviceInfo.native_hash and #v.dhw==64,'TOKEN_DEVICE_IDENTITY')end
  if config.payload_delivery=='ram_v1'then
   assert(v.delivery=='ram_v1'and type(v.pbytes)=='number'and v.pbytes%1==0 and v.pbytes>21 and v.pbytes<=(config.max_payload_bytes or 1048576)and(config.channel_id or v.pbytes==config.payload_bytes),'TOKEN_DELIVERY')
  else assert(v.delivery==nil and #C.b64decode(v.pk_enc)==32 and #C.b64decode(v.pk_mac)==32,'TOKEN_KEYS')end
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
  if config.channel_id then challengeData.channel_id=config.channel_id;if renewal then challengeData.refresh_token=refresh end else challengeData.release_id=config.release_id end
  request('/api/auth/challenge',challengeData,function(code,challenge)
   if serial~=generation then return end
   if code~=200 or type(challenge)~='table'or type(challenge.nonce)~='string'or type(challenge.challenge_id)~='string'then failure(code,challenge,renewal);return end
   local data={device_id=device,nonce=challenge.nonce,challenge_id=challenge.challenge_id,device_info=deviceInfo}
   if config.channel_id and(challenge.channel_id~=config.channel_id or type(challenge.release_id)~='string')then failure(401,{message='Kênh menu trả về không hợp lệ.'},renewal);return end
   if not renewal then progress('challenge')end
   local releaseId=config.channel_id and challenge.release_id or config.release_id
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
     status('active','Key hợp lệ. Đã mở '..brand..'.')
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
    if code~=200 or type(result)~='table'or type(result.device_id)~='string'or not result.device_id:match('^[A-Za-z0-9_-]+$')or #result.device_id~=43 then failure(code,result,false);return end
    device=result.device_id;progress('device')
    if deps.saveDevice then deps.saveDevice(device)end
    exchange(key,false)
   end)
  end;return true
 end
 function client.setDevice(value)assert(not claims and not busy);if type(value)=='string'and value:match('^[A-Za-z0-9_-]+$')and #value==43 then device=value end end
 function client.isAuthorized()return claims~=nil and clock()<deadline end
 function client.poll()
  if not claims then return end
  if clock()>=deadline then revoke('Không xác thực lại được phiên. Đăng nhập để tiếp tục.');return end
  if not busy and clock()>=refreshAt then exchange(nil,true)end
 end
 function client.logout()revoke('Đã đăng xuất. Nhập key để tiếp tục.')end
 function client.state()return{phase=phase,message=message,busy=busy,license_expires_at=claims and claims.lexp or nil,release_id=claims and claims.rid or nil,menu_version=claims and claims.version or nil}end
 function client.openPayload(blob,done,progress)
  if not client.isAuthorized()then done(false,'LICENSE_REQUIRED');return end
  if config.payload_delivery=='ram_v1'then done(false,'REMOTE_PAYLOAD_REQUIRED');return end
  local serial=generation;local enc,mac,hash=claims.pk_enc,claims.pk_mac,claims.psha
  deps.run(function()return C.openPayload(blob,C.b64decode(enc),C.b64decode(mac),hash,progress)end,function(ok,value)
   if generation~=serial or not client.isAuthorized()then done(false,'LICENSE_EXPIRED');return end;done(ok,value)
  end)
 end
 function client.fetchMenu(done,progress)
  if not client.isAuthorized()then done(false,'LICENSE_REQUIRED');return end
  if config.payload_delivery~='ram_v1'then done(false,'REMOTE_DELIVERY_REQUIRED');return end
  local serial=generation;local hash,size=claims.psha,claims.pbytes
  request('/api/runtime/menu',{token=access,device_id=device,device_info=deviceInfo},function(code,result)
   if serial~=generation or not client.isAuthorized()then done(false,'LICENSE_EXPIRED');return end
   if code~=200 or type(result)~='table'or type(result.wire)~='string'then done(false,'MENU_DOWNLOAD_FAILED');return end
   if progress then progress('payload_download',claims.pbytes,claims.pbytes)end
   local wire=result.wire;result.wire=nil
   deps.run(function()
    assert(#wire==6+math.floor((size*8+5)/6)and wire:sub(1,6)=='NVHR1\n','MENU_WIRE_SIZE')
    local plain=C.b64decode(wire:sub(7),function(n,total)if progress then progress('payload_decode',n,total)end end);wire=nil
    assert(#plain==size,'MENU_SIZE')
    assert(C.hex(C.sha256(plain,function(n,total)if progress then progress('payload_hash',n,total)end end))==hash,'MENU_HASH')
    if progress then progress('payload_hash',size,size)end
    return plain
   end,function(ok,value)
    wire=nil
    if serial~=generation or not client.isAuthorized()then done(false,'LICENSE_EXPIRED');return end
    done(ok,value)
   end)
  end)
 end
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
