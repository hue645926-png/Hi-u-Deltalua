local N={}
function N.start(config,C,J,A,UI,Input,HTTP,Bundle,Device)
 local host=_G;local state={phase='starting',version='V1_ONLINE',boot_build=config.channel_id and 'CHANNEL_V15'or config.device_identity and 'DEVICE_V14'or(config.inline_bootstrap and 'SINGLE_FILE_V13'or 'RAM_MENU_V12'),attempts=0};local root=assert(rawget(host,'NVHMOD_RUNTIME_ROOT'),'DFM_ROOT_MISSING')
 local timer=assert(rawget(host,'Timer'),'TIMER_MISSING')
 local old=rawget(host,'NVHMOD_BOOT_STATE');if old then return old end;rawset(host,'NVHMOD_BOOT_STATE',state)
 local function read(path)local f=io.open(path,'rb');if not f then return end;local v=f:read('*a');f:close();return v end
 local function write(path,value)local f=io.open(path,'wb');if f then f:write(value);f:close()end end
 local function delay(seconds,fn)return timer.DelayCall(seconds,fn)end
 local function resolve(name)local v=rawget(host,name);if v then return v end;local importer=rawget(host,'import');if importer then local ok,r=pcall(importer,name);if ok then return r end end end
 local platform=resolve('KismetSystemLibrary');local clockMethod=platform and platform.GetPlatformTime_Seconds
 local function clock()if type(clockMethod)=='function'then local ok,v=pcall(clockMethod);if ok and type(v)=='number'then return v end end;return os.time()end
 local reportDirty=true;local reportAt=-1e9
 local function report(force)
  reportDirty=true;if not force and clock()-reportAt<.75 then return end;reportAt=clock();reportDirty=false
  pcall(write,root..'NVHMOD_LICENSE_STATUS.txt',table.concat({'version=V1_ONLINE','boot_build='..tostring(state.boot_build),'payload_delivery='..tostring(config.payload_delivery or 'local_encrypted'),'menu_bytes='..tostring(state.menu_bytes or 0),'menu_channel='..tostring(config.channel_id or ''),'menu_version='..tostring(state.menu_version or ''),'menu_release='..tostring(state.menu_release or ''),'device_platform='..tostring(state.device_platform or ''),'device_model='..tostring(state.device_model or ''),'device_id_source='..tostring(state.device_id_source or ''),'device_identity='..tostring(state.device_identity or ''),'phase='..tostring(state.phase),'auto_login='..tostring(state.auto_login or 'disabled'),'login_mode='..tostring(state.login_mode or ''),'message='..tostring(state.message or ''),'license_expires_at='..tostring(state.license_expires_at or ''),'ui_error='..tostring(state.ui_error or ''),'ui_build='..tostring(state.ui_build or ''),'ui_entry_mode='..tostring(state.ui_entry_mode or ''),'ui_rounded='..tostring(state.ui_rounded),'ui_round_mode='..tostring(state.ui_round_mode or ''),'ui_round_error='..tostring(state.ui_round_error or ''),'ui_queued_actions='..tostring(state.ui_queued_actions or 0),'ui_host='..tostring(state.ui_host or ''),'clipboard='..tostring(state.clipboard or ''),'clipboard_state='..tostring(state.clipboard_state or ''),'clipboard_api='..tostring(state.clipboard_api or ''),'clipboard_return='..tostring(state.clipboard_return or ''),'ui_size='..tostring(state.ui_size or ''),'input_mode='..tostring(state.input_mode or ''),'input_events='..tostring(state.input_events or 0),'input_downs='..tostring(state.input_downs or 0),'input_actions='..tostring(state.input_actions or 0),'input_scheduler='..tostring(state.input_scheduler or ''),'input_poll_frames='..tostring(state.input_poll_frames or 0),'input_last_target='..tostring(state.input_last_target or ''),'input_error='..tostring(state.input_error or ''),'http_stage='..tostring(state.http_stage or ''),'http_path='..tostring(state.http_path or ''),'http_request='..tostring(state.http_request or 0),'http_error='..tostring(state.http_error or ''),'http_live='..tostring(state.http_live or 0),'http_callbacks='..tostring(state.http_callbacks or 0),'http_timeouts='..tostring(state.http_timeouts or 0),'crypto_scheduler='..tostring(state.crypto_scheduler or ''),'crypto_timer_ticks='..tostring(state.crypto_timer_ticks or 0),'crypto_native_ticks='..tostring(state.crypto_native_ticks or 0),'crypto_pulse_restarts='..tostring(state.crypto_pulse_restarts or 0),'crypto_phase='..tostring(state.crypto_phase or ''),'payload_percent='..tostring(state.payload_percent or 0),'payload_elapsed_ms='..tostring(state.payload_elapsed_ms or 0),'crypto_slices='..tostring(state.crypto_slices or 0),'crypto_max_ms='..tostring(state.crypto_max_ms or 0),'core_stage='..tostring(state.core_stage or ''),'boot_error='..tostring(state.boot_error or '')},'\n')..'\n')
 end
 local jobs,finished={},{};local currentJob,workerOwner;local frameSerial,pulseSeenSerial=0,0;local pulseScheduled=false;local pulsePoll=0;local pollSerial=0;local pulseTicket=0;local workerCheckAt=-1e9;local schedulePulse
 local function run(fn,done)
  assert(type(fn)=='function'and type(done)=='function')
  if #jobs>=4 then finished[#finished+1]={done=done,ok=false,value='CRYPTO_QUEUE_FULL'};return end
  jobs[#jobs+1]={fn=fn,done=done};schedulePulse()
 end
 local function pump(seconds,source)
  if not currentJob then
   currentJob=table.remove(jobs,1);if not currentJob then return end
   currentJob.co=coroutine.create(currentJob.fn);currentJob.fn=nil
  end
  local began=os.clock();local budget=began+(seconds or .0015)
  C.setYield(function()if os.clock()>=budget then coroutine.yield()end end)
  local ok,value=coroutine.resume(currentJob.co)
  -- The yield hook is global to C: never leave a coroutine-only hook installed.
  C.setYield(nil)
  state.crypto_scheduler=source or 'LateUpdate';state.crypto_slices=(state.crypto_slices or 0)+1
  local counter=source=='Timer pulse'and 'crypto_timer_ticks'or 'crypto_native_ticks';state[counter]=(state[counter]or 0)+1
  state.crypto_max_ms=math.max(state.crypto_max_ms or 0,(os.clock()-began)*1000)
  if not ok or coroutine.status(currentJob.co)=='dead'then
   finished[#finished+1]={done=currentJob.done,ok=ok,value=value};currentJob=nil
  end
 end
 schedulePulse=function()
  if pulseScheduled then
   if pollSerial-pulsePoll<3 then return end
   pulseScheduled=false;state.crypto_pulse_restarts=(state.crypto_pulse_restarts or 0)+1
  end
  if not currentJob and #jobs==0 then return end
  pulseScheduled=true;pulsePoll=pollSerial;pulseTicket=pulseTicket+1;local ticket=pulseTicket
  delay(.016,function()
   if ticket~=pulseTicket then return end
   pulseScheduled=false
   -- Registration can succeed while LateUpdate is silent on a mobile build.
   -- An independent pulse keeps work moving without waiting for the 100ms UI poll.
   if frameSerial==pulseSeenSerial then pump(.004,'Timer pulse')end
   pulseSeenSerial=frameSerial
   schedulePulse()
  end)
 end
 local function attachWorker()
  if workerOwner or clock()<workerCheckAt then return end;workerCheckAt=clock()+1
  local class=resolve('LuaTickController');if not class or type(class.Get)~='function'then return end
  local ok,controller=pcall(class.Get);if not ok or not controller then return end
  local owner={LateUpdate=function()frameSerial=frameSerial+1;pump(.0015,'LateUpdate')end}
  local good,result=pcall(function()return controller:RegisterTick(owner)end)
  if good and result~=false then workerOwner=owner;state.crypto_scheduler='LateUpdate'end
 end
 local function pollWork()
  pollSerial=pollSerial+1;attachWorker()
  local ready=finished;finished={}
  for _,job in ipairs(ready)do
   local ok=pcall(job.done,job.ok,job.value);job.value=nil
   if not ok then state.boot_error='CRYPTO_CALLBACK_ERROR';report()end
  end
  schedulePulse()
 end
 assert(HTTP and type(HTTP.new)=='function','HTTP_ADAPTER_MISSING')
 local network=HTTP.new(host,J,{endpoint=config.endpoint,clock=clock,resolve=resolve,max_payload_wire=config.max_payload_bytes and(6+math.floor((config.max_payload_bytes*8+5)/6))or nil,trace=function(stage,path,id)
  state.http_stage=stage;state.http_path=path;state.http_request=id;report()
 end})
 local function transport(path,data,done)return network.request(path,data,done)end
 local ui,client,adapter,starting,pendingCore,payloadStarted;local activation=0
 local function advance(percent)
  -- Completion events / processed bytes only. Never advance on elapsed time.
  state.load_percent=math.max(state.load_percent or 0,math.min(99,math.floor(percent)))
  state.payload_percent=state.load_percent
 end
 local function setStatus(value)
  local view={};for k,v in pairs(value)do view[k]=v end
  if value.phase=='login'then state.load_percent=nil;state.payload_percent=0;state.menu_version=nil;state.menu_release=nil end
  if value.menu_version then state.menu_version=value.menu_version end;if value.release_id then state.menu_release=value.release_id end
  if value.phase=='active'and starting then view.phase=pendingCore and 'opening'or 'connecting';view.busy=true end
  view.menu_version=state.menu_version;view.load_percent=state.load_percent
  if view.load_percent~=nil and view.phase~='login'and view.phase~='active'then view.message=(view.load_percent==100 and 'Đã tải xong.'or 'Đang tải…')..' '..view.load_percent..'%'end
  state.phase=view.phase;state.message=view.message;if value.license_expires_at~=nil or value.phase=='login'then state.license_expires_at=value.license_expires_at end
  if ui then ui.status(view)end;report()
 end
 local function authorized()
  if starting or adapter then return end;starting=true;activation=activation+1
  advance(20);setStatus({phase='connecting',busy=true})
  local remote=config.payload_delivery=='ram_v1';local attempt=activation
  state.crypto_phase=remote and 'payload_download'or 'payload_mac';payloadStarted=clock()
  local function opened(ok,plain)
   if attempt~=activation then return end
   if not ok then starting=false;state.boot_error=remote and('RAM_MENU_FAILED:'..tostring(plain))or 'PAYLOAD_VALIDATION_FAILED';client.logout();return end
   state.menu_bytes=#plain
   pendingCore={bytes=plain,activation=activation,stable=0,stage='compile'};plain=nil;advance(88)
   setStatus({phase='opening',busy=true})
  end
  local function progress(stage,done,total)
   if attempt~=activation or not starting then return end
   state.crypto_phase=stage
   local fraction=total>0 and math.min(1,done/total)or 0
   if remote then
    if stage=='payload_download'then advance(60)
    elseif stage=='payload_decode'then advance(60+17*fraction)
    elseif stage=='payload_hash'then advance(77+11*fraction)end
   else
    local base=stage=='payload_mac'and 0 or(stage=='payload_decrypt'and 1 or 2)
    advance(20+(base+fraction)*68/3)
   end
  end
  if remote then client.fetchMenu(opened,progress)else client.openPayload(read(root..'BusinessEntrance/31'),opened,progress)end
 end
 client=A.new(config,{deviceProfile=function()
  if not config.device_identity or not Device then return end
  local info=Device.collect(host,C,root,state.boot_build)
  state.device_platform=info.platform;state.device_model=info.model;state.device_id_source=info.id_source;state.device_identity=info.native_hash~=''and 'engine_id'or 'installation_only'
  return info
 end,transport=transport,run=run,clock=clock,wall=os.time,brand=rawget(_ENV,'NVHMOD_LOGIN_BRAND')or config.brand,status=setStatus,progress=function(stage)
  if stage=='begin'then state.load_percent=0;state.payload_percent=0;state.menu_version=nil;state.menu_release=nil
  elseif stage=='device'then advance(4)elseif stage=='challenge'then advance(8)end
 end,saveDevice=function(id)write(root..'NVHMOD_INSTALL_ID.txt',id)end,authorized=authorized,revoked=function(reason)
  activation=activation+1;pendingCore=nil;starting=false;state.crypto_phase='';state.payload_percent=0;state.load_percent=nil
  rawset(host,'NVHMOD_KEY_PASSED',false)
  if adapter then pcall(adapter.stop,reason);adapter=nil;rawset(host,'NVHMOD_V1_STATE',nil)end
 end},C,J)
 client.setDevice(read(root..'NVHMOD_INSTALL_ID.txt'))
 local manualLogin=config.login_mode=='manual';state.login_mode=manualLogin and 'manual'or 'file_flag'
 ui=UI.new(host,function(key)if config.ready==false then setStatus({phase='login',message='Bản kiểm tra chưa có API triển khai. Cần cấu hình Cloudflare trước.'});return end;client.login(key)end,function()if manualLogin then return ''end;return read(root..'NVHMOD_LICENSE_KEY.txt')end,function(key)if key then write(root..'NVHMOD_LICENSE_KEY.txt',key)else os.remove(root..'NVHMOD_LICENSE_KEY.txt')end end,Input,{manual=manualLogin,device_identity=config.device_identity==true,brand=rawget(_ENV,'NVHMOD_LOGIN_BRAND')or config.brand})
 local autoRequested=not manualLogin and config.ready~=false and((read(root..'NVHMOD_AUTO_LOGIN.txt')or ''):match('^%s*(.-)%s*$')=='1')
 local autoTried=false;state.auto_login=autoRequested and 'waiting_for_ui'or 'disabled'
 if manualLogin then setStatus({phase='login',message='Sao chép key rồi bấm Dán key hoặc Dán và đăng nhập.',busy=false})end
 local function startCore()
  local item=pendingCore;state.core_stage=item and item.stage or '';if not item then return end
  if item.activation~=activation or not client.isAuthorized()then pendingCore=nil;starting=false;return end
  local getter=rawget(host,'GetWorld');local ok,world=pcall(getter or function()end)
  if not ok or not world then item.stable=0;return end
  if item.world~=world then item.world=world;item.stable=1;return end
  item.stable=item.stable+1
  local uiInfo=ui and ui.diagnostics()
  if item.stable<2 or((item.stage=='compile'or item.stage=='initialize')and uiInfo and uiInfo.visible and not uiInfo.handoff_ready)then return end
  local good,err=pcall(function()
   if item.stage=='compile'then
    local coreBytes,adapterBytes
    if config.payload_layout=='bundle_v1' then
     assert(Bundle and type(Bundle.unpack)=='function','BUNDLE_READER_MISSING')
     coreBytes,adapterBytes=Bundle.unpack(item.bytes)
    else coreBytes=item.bytes;adapterBytes=assert(read(root..'BusinessEntrance/30'))end
    item.bytes=nil
    local compiler=rawget(host,'loadstring')or load
    item.factory=assert(compiler(coreBytes,'@NVHMOD/private'))();coreBytes=nil
    item.exports=assert(compiler(adapterBytes,'@NVHMOD/30'))();adapterBytes=nil
    item.stage='initialize';advance(94);return
   end
   if item.stage=='initialize'then
    local tokenBrand=(client.brand and client.brand())or rawget(_ENV,'NVHMOD_LOGIN_BRAND')or config.brand
    local liveLogo=client.brandLogo and client.brandLogo() or nil
    adapter=item.exports.new({root=root,host=host,factory=item.factory,isAuthorized=client.isAuthorized,configScope=client.configScope and client.configScope() or nil,brand=tokenBrand,brandLogo=liveLogo})
    assert(adapter.phase~='initializer_error','CORE_INITIALIZER_FAILED')
    rawset(host,'NVHMOD_V1_STATE',adapter);item.factory=nil;item.exports=nil;item.stage='ready';item.ready_at=clock();advance(96)
   end
   if item.stage=='ready'then
    local runtime=adapter.environment and rawget(adapter.environment,'ASGA8_20260926')or adapter.runtime
    assert(adapter.phase~='runtime_error'and not(adapter.environment and rawget(adapter.environment,'ASGA8_20260926_ERROR')),'CORE_RUNTIME_FAILED')
    if not(runtime and runtime.ready)and adapter.phase~='ready'then assert(clock()-item.ready_at<30,'CORE_READY_TIMEOUT');return end
    state.load_percent=100;state.payload_percent=100;item.stage='complete';item.complete_ticks=0
    setStatus({phase='complete',busy=true});return
   end
   if item.stage=='complete'then
    item.complete_ticks=item.complete_ticks+1;if item.complete_ticks<2 then return end
    pendingCore=nil;starting=false;setStatus(client.state())
   end
  end)
  if not good then
   pendingCore=nil;starting=false;if adapter then pcall(adapter.stop,'boot_failed')end;adapter=nil;rawset(host,'NVHMOD_V1_STATE',nil)
   state.boot_error=tostring(err);client.logout();report()
  end
 end
 local progressLabelAt=0;local count=0
 local function tick()
  network.poll();local net=network.diagnostics();state.http_error=net.error;state.http_live=net.live;state.http_callbacks=net.callbacks;state.http_timeouts=net.timeouts
  client.poll();pollWork();local licensed=client.state();state.menu_version=licensed.menu_version;state.menu_release=licensed.release_id;rawset(host,'NVHMOD_KEY_PASSED',client.isAuthorized())
  if ui then local ok=pcall(ui.tick,.1);if not ok then state.ui_error='LOGIN_UI_UPDATE_FAILED'else state.ui_error=ui.error();local info=ui.diagnostics();state.ui_build=info.build;state.ui_entry_mode=info.entry_mode;state.ui_rounded=info.rounded;state.ui_round_mode=info.round_mode;state.ui_round_error=info.round_error;state.ui_queued_actions=info.queued_actions;state.ui_host=info.host;state.clipboard=info.clipboard;state.clipboard_state=info.clipboard_state;state.clipboard_api=info.clipboard_api;state.clipboard_return=info.clipboard_return;state.ui_size=info.width..'x'..info.height;for _,k in ipairs({'mode','events','downs','actions','scheduler','poll_frames','last_target','error'})do state['input_'..k]=info.input[k]end end end
  if autoRequested and not autoTried and ui and ui.diagnostics().visible and not client.state().busy then
   autoTried=true;state.auto_login='attempted'
   local saved=(read(root..'NVHMOD_LICENSE_KEY.txt')or ''):gsub('^\239\187\191',''):match('^%s*(.-)%s*$'):upper()
   if #saved>=10 and #saved<=96 and saved:match('^[A-Z0-9-]+$')then client.login(saved)
   else state.auto_login='invalid_key_file';setStatus({phase='login',message='Tệp key chưa đúng định dạng. Bạn có thể nhập lại bằng ABC.'})end
   report()
  end
  if starting and state.load_percent~=nil and clock()>=progressLabelAt then
   progressLabelAt=clock()+.2
   setStatus({phase=pendingCore and(pendingCore.stage=='complete'and 'complete'or 'opening')or 'connecting',busy=true})
  end
  if payloadStarted and starting then state.payload_elapsed_ms=math.max(0,math.floor((clock()-payloadStarted)*1000))end
  startCore()
  count=count+1;if reportDirty or count%20==0 then report()end
  delay(.1,tick)
 end
 delay(.1,tick);return state
end
return N
