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
