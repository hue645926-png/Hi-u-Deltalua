local base=arg[1];local HTTP=dofile(base..'/native_http.lua')
for _,profile in ipairs({'missing','silent','late_pulse'})do
 local e=dofile(base..'/tests/floating_ui_fixture.lua')();local now,cpu=0,0;local events={};local oldImport=e.import
 e.NVHMOD_RUNTIME_ROOT='/DFM/';e.os.time=function()return 1800000000+now end;e.os.clock=function()return cpu end
 e.import=function(name)
  if name=='KismetSystemLibrary'then return{GetPlatformTime_Seconds=function()return now end}end
  if name=='LuaTickController'and profile=='missing'then return nil end
  return oldImport(name)
 end
 if profile=='missing'then e.LuaTickController=nil end
 local delayed
 e.Timer.DelayCall=function(seconds,fn)
  if profile=='late_pulse'and seconds==.016 and not delayed then delayed={at=1.2,fn=fn};return end
  events[#events+1]={at=now+seconds,fn=fn}
 end
 local function advance(untilTime)
  while true do
   local pick
   for i,event in ipairs(events)do if event.at<=untilTime and(not pick or event.at<events[pick].at)then pick=i end end
   if delayed and delayed.at<=untilTime and(not pick or delayed.at<events[pick].at)then
    now=delayed.at;local fn=delayed.fn;delayed.at=math.huge;fn()
   elseif pick then now=events[pick].at;local fn=table.remove(events,pick).fn;fn()
   else now=untilTime;return end
  end
 end
 local hook;local C={setYield=function(fn)hook=fn end};local deps;local uiTicks=0;local doneAt;local calls=0
 local A={new=function(_,d)deps=d;return{setDevice=function()end,poll=function()end,isAuthorized=function()return false end,state=function()return{phase='login'}end}end}
 local UI={new=function()return{tick=function()uiTicks=uiTicks+1 end,status=function()end,error=function()return''end,diagnostics=function()return{visible=false,width=960,height=590,input={}}end}end}
 local state=assert(loadfile(base..'/native.lua','t',e))().start({ready=true,endpoint='https://unit.invalid',login_mode='manual'},C,{},A,UI,{},HTTP)
 advance(.1)
 deps.run(function()for i=1,900 do calls=calls+1;cpu=cpu+.010;hook()end;return'payload'end,function(ok,value)assert(ok and value=='payload');doneAt=now end)
 advance(16)
 assert(doneAt and doneAt<16 and calls==900,'900 cooperative slices must not wait 90 seconds for the UI timer: '..profile)
 assert(state.crypto_timer_ticks>=900 and state.crypto_scheduler=='Timer pulse','independent pulse must make progress with no native frames')
 assert(hook==nil and uiTicks<=161,'fast crypto pulse must not accelerate UI work or leak yield hooks')
 if profile=='late_pulse'then assert(state.crypto_pulse_restarts>=1,'lost/late pulse recovered without duplicate processing')end
 print(string.format('Crypto pulse %s PASS: 900 slices in %.3f simulated seconds; UI remained 10Hz',profile,doneAt))
end
