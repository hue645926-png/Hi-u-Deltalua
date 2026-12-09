-- NVHMOD V1 độc lập: không nạp module từ các phiên bản cũ.
-- 31 giữ code của initializer V1; chỉ _ENV được nối qua adapter Android này.
local exports={}
local parent=_G
local function read(object,key)
 if object==nil then return nil end
 local ok,v=pcall(function()return object[key]end);if ok then return v end
end
function exports.new(options)
 local opt=options or {};local host=opt.host or parent
 local root=assert(opt.root or rawget(host,"NVHMOD_RUNTIME_ROOT"),'Thiếu thư mục DFM')
 local state={version=1,phase='starting',root=root,errors={},ticks=0,networkCalls=0}
 local env=setmetatable({}, {__index=host});state.environment=env;env._G=env
 if type(opt.brand)=='string'and opt.brand~=''then env.NVHMOD_BRAND=opt.brand end
 if type(opt.brandLogo)=='string'and #opt.brandLogo>24 then env.NVHMOD_BRAND_LOGO=opt.brandLogo end
 local importer=read(host,'import')
 for alias,name in pairs({ESlateVisibility='ESlateVisibility',EHorizontalAlignment='EHorizontalAlignment',EVerticalAlignment='EVerticalAlignment',
  EWidgetClipping='EWidgetClipping',ESlateSizeRule='ESlateSizeRule',FVector2D='Vector2D',FVector='Vector',FLinearColor='LinearColor',FMargin='Margin'})do
  if read(host,alias)==nil then
   local value=read(read(host,'UE'),name)
   if value==nil and type(importer)=='function'then local ok,v=pcall(importer,name);if ok then value=v end end
   env[alias]=value
  end
 end
 assert(type(opt.isAuthorized)=='function','Thiếu phiên online')
 state.active=true
 local function authorized()return state.active and opt.isAuthorized()end
 local function path(value)
  if type(value)~='string'then return value end
  local relative=value:match('^/private/var/mobile/Containers/Data/Application/[^/]+/Documents/(.*)$')
  if relative==nil then relative=value:match('^/var/mobile/Containers/Data/Application/[^/]+/Documents/(.*)$')end
  if relative~=nil then return root..relative end
  return value
 end
 state.mapPath=path
 env.io=setmetatable({open=function(name,mode)
  return host.io.open(path(name),mode)
 end},{__index=host.io})
 env.os=setmetatable({rename=function(a,b)return host.os.rename(path(a),path(b))end,
  remove=function(a)return host.os.remove(path(a))end},{__index=host.os})
 env.rawget=function(object,key)
  if object==env then local v=rawget(env,key);if v~=nil then return v end;return rawget(host,key)end
  return rawget(object,key)
 end
 env.rawset=function(object,key,v)
  if object==env then rawset(env,key,v);return env end
  return rawset(object,key,v)
 end
 -- Bộ nạp truyền hàm kiểm tra phiên đã xác minh chữ ký.
 -- Chặn riêng payload gate đã nhận diện; không gửi key/UUID đến server của V1.
 local function activateGate()
  env.NVHMOD_KEYOK=authorized()
  env.NVHMOD_DFGATE3='ready';env.NVHMOD_DFGATE='armed'
  env.NVHMOD_KEYSTATE3={flying=false}
  env.NVHMOD_TRYKEY=function()
   local ok=authorized();env.NVHMOD_KEYOK=ok
   return ok,ok and 'Đã xác thực key NVHMOD' or 'Key NVHMOD chưa được xác thực'
  end
 end
 local function compiler(bytes,name,mode,target)
  if name=='NVHMODGateV3' and type(bytes)=='string' and bytes=='NVHMOD_OFFLINE_GATE_V1' then
   state.gateIntercepted=true;return activateGate
  end
  local legacy=rawget(host,'loadstring')
  if legacy then return legacy(bytes,name) end
  return host.load(bytes,name,mode,target or env)
 end
 env.load=compiler;env.loadstring=function(bytes,name)return compiler(bytes,name)end
 local function blockedNetwork()
  state.networkCalls=state.networkCalls+1
  error('Chỉ SDK cấp phép được gọi máy chủ key',0)
 end
 env.CoHttpRequest=blockedNetwork;env.HttpRequest=blockedNetwork
 if type(opt.configScope)=='string'and opt.configScope:match('^[A-Za-z0-9]+$')then env.NVHMOD_CONFIG_SCOPE=opt.configScope end

 -- Native callbacks stop at the next dispatch after the signed lease is invalid.
 local owners={};state.tickOwners=owners
 local sourceTimer=read(host,'Timer')
 if sourceTimer then
  env.Timer=setmetatable({DelayCall=function(seconds,callback,...)
   if not authorized()then return end
   return sourceTimer.DelayCall(seconds,function(...)
    if authorized()then return callback(...)end
   end,...)
  end},{__index=sourceTimer})
 end
 local controllerClass=read(host,'LuaTickController')
 if controllerClass and type(read(controllerClass,'Get'))=='function'then
  local proxy
  env.LuaTickController=setmetatable({Get=function()
   if proxy then return proxy end
   local ok,actual=pcall(controllerClass.Get,controllerClass)
   if not ok or not actual then ok,actual=pcall(controllerClass.Get)end
   if not ok or not actual then return end
   proxy=setmetatable({
    RegisterTick=function(_,owner,...)
     if not authorized()then return end
     local wrapper=setmetatable({},{__index=function(_,key)
      local value=owner[key]
      if type(value)~='function'then return value end
      return function(_,...)if authorized()then return value(owner,...)end end
     end})
     owners[owner]={actual=actual,wrapper=wrapper}
     return actual:RegisterTick(wrapper,...)
    end,
    RemoveTick=function(_,owner,...)
     local item=owners[owner];owners[owner]=nil
     return actual:RemoveTick(item and item.wrapper or owner,...)
    end
   },{__index=function(_,key)local value=actual[key];if type(value)=='function'then return function(_,...)return value(actual,...)end end;return value end})
   return proxy
  end},{__index=controllerClass})
 end
 function state.stop(reason)
  if not state.active then return end;state.active=false;state.stopped=true;state.phase='license_revoked'
  local runtime=rawget(env,'ASGA8_20260926')
  if runtime then
   for _,name in ipairs({'custom_esp_cleanup','custom_alive_hud_cleanup','volume_cleanup','status_overlay_cleanup','floating_cleanup','cleanup'})do
    if type(runtime[name])=='function'then pcall(runtime[name])end
   end
  end
  for owner,item in pairs(owners)do pcall(function()item.actual:RemoveTick(item.wrapper)end);owners[owner]=nil end
  state.reason=reason;if state.report then pcall(state.report)end
 end
 local function report()
  local runtime=rawget(env,'ASGA8_20260926');state.runtime=runtime
  if runtime and runtime.ready then
   state.phase='ready'
   if not state.configLoaded and type(runtime.load_config)=='function'then
    state.configLoaded=true;local ok,err=pcall(runtime.load_config)
    if not ok then state.configError=tostring(err)end
   end
  elseif rawget(env,'ASGA8_20260926_ERROR')then state.phase='runtime_error' end
  local lines={'version=NVHMOD V1','phase='..state.phase,'key_passed='..tostring(authorized()),
   'gate_intercepted='..tostring(state.gateIntercepted),'network_calls='..state.networkCalls,
   'runtime_ready='..tostring(runtime and runtime.ready),'startup_error='..tostring(rawget(env,'ASGA8_20260926_ERROR')or state.error or ''),
   'last_error='..tostring(runtime and runtime.last_error or ''),'config_error='..tostring(state.configError or ''),
   'floating_error='..tostring(runtime and runtime.floating_error or ''),
   'count_hud_error='..tostring(runtime and runtime.count_hud_error or ''),
   'status_overlay_error='..tostring(runtime and runtime.status_overlay_error or ''),
   'feature_context='..tostring(runtime and runtime.feature_context_status or ''),
   'build='..tostring(runtime and runtime.custom_build_id or ''),'monitor_ticks='..state.ticks}
  local f=host.io.open(root..'NVHMOD_V1_STATUS.txt','w')
  if f then f:write(table.concat(lines,'\n')..'\n');f:close()end
 end
 state.report=report
 if not authorized()then state.phase='key_required';report();return state end
 activateGate()
 local factory=assert(opt.factory,'Thiếu lõi đã giải mã')
 local ok,err=pcall(function()return factory(env)()end)
 if not ok then state.error=tostring(err);state.phase='initializer_error'else state.phase='waiting_runtime'end
 report()
 local timer=read(host,'Timer');local delay=read(timer,'DelayCall')
 if type(delay)=='function'then
  local function monitor()
   if state.stopped then return end
   state.ticks=state.ticks+1;pcall(report);pcall(delay,2,monitor)
  end
  pcall(delay,2,monitor)
 end
 return state
end
return exports
