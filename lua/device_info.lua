-- Only documented zero-argument FString APIs from the game's SDK.
-- Native identity is app/engine scoped, not hardware attestation or a serial number.
local D={}
function D.collect(host,C,root,build)
 local cache={}
 local function resolve(name)
  if cache[name]~=nil then return cache[name]or nil end
  local v=rawget(host,name)
  if not v and type(rawget(host,'import'))=='function'then local ok,r=pcall(host.import,name);if ok then v=r end end
  cache[name]=v or false;return v
 end
 local function text(v,max)
  if type(v)=='table'then v=rawget(v,'ReturnValue')end
  if type(v)~='string'then return end
  v=v:gsub('[%z\1-\31\127]',''):match('^%s*(.-)%s*$')
  if #v==0 or #v>(max or 128)then return end
  local lower=v:lower();if lower=='unknown'or lower=='none'or lower=='null'or lower=='nil'or lower=='n/a'then return end
  return v
 end
 local function call(class,method,max)
  local object=resolve(class);if not object then return end
  local ok,fn=pcall(function()return object[method]end);if not ok or type(fn)~='function'then return end
  local good,value=pcall(fn);if good then return text(value,max)end
 end
 local info={version=1,platform='unknown',platform_source='unavailable',native_hash='',id_source='installation_only',serial_status='unavailable',client_build=build or 'DEVICE_V14'}
 local platform=call('GameplayStatics','GetPlatformName',40)
 if platform then
  local p=platform:lower()
  if p:find('android',1,true)then info.platform='android'
  elseif p:find('ios',1,true)or p:find('iphone',1,true)then info.platform='ios'
  elseif p:find('windows',1,true)then info.platform='windows'
  elseif p:find('mac',1,true)then info.platform='macos'
  elseif p:find('linux',1,true)then info.platform='linux'end
  if info.platform~='unknown'then info.platform_source='GameplayStatics.GetPlatformName'end
 end
 if info.platform=='unknown'and type(root)=='string'then
  if root:find('/storage/emulated/',1,true)then info.platform='android';info.platform_source='runtime_path'
  elseif root:find('/var/mobile/',1,true)then info.platform='ios';info.platform_source='runtime_path'end
 end
 if type(root)=='string'then info.package_name=root:match('/Android/data/([^/]+)/')end
 for _,class in ipairs({'ULuaExtension','LuaExtension','KismetSystemLibrary'})do
  local value=call(class,'GetDeviceID',256)
  if value and #value>=8 and not value:gsub('[-{}:]',''):match('^0+$')then
   info.native_hash=C.hex(C.sha256('NVHMOD_ENGINE_ID_V1|'..info.platform..'|'..value))
   info.id_source=class..'.GetDeviceID';break
  end
 end
 info.model=call('ULuaExtension','GetDeviceMakeAndModel')or call('LuaExtension','GetDeviceMakeAndModel')
 info.os_version=call('ULuaExtension','GetOSVersion',96)or call('LuaExtension','GetOSVersion',96)
 return info
end
return D
