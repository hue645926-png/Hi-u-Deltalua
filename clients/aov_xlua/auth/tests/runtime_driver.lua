local root=arg[1]
local J=dofile(root..'/vendor/json.lua')
local C=dofile(root..'/vendor/crypto.lua')
local A=dofile(root..'/vendor/auth_client.lua')
local R=dofile(root..'/runtime.lua')
local config=J.decode(assert(io.read('*l')))
local t,wall=0,config.now
local callbacks,saved,marked={},nil,false
local ticks,markerHistory=0,{}
local stopped=false
local timerStarts=0
local tick
local function rpc(path,data)
 io.write(J.encode({path=path,data=data,t=t}),'\n');io.flush()
 local response=J.decode(assert(io.read('*l')))
 return response.status,response.body
end
local p={
 clock=function()return t end,wall=function()return wall+t end,
 loadDevice=function()return saved end,saveDevice=function(v)saved=v end,
 deviceProfile=function()return{id_source='installation_only',platform='ios',model='synthetic-test'}end,
 license=function(s,yes)marked=not not yes;markerHistory[#markerHistory+1]=marked end,
 transport=function(path,data,done)
  local code,body=rpc(path,data);callbacks[#callbacks+1]=function()done(code,body)end
 end,
 cancelRequests=function()callbacks={}end,
 pump=function()local old=callbacks;callbacks={};for _,fn in ipairs(old)do fn()end end,
 startTick=function(fn)timerStarts=timerStarts+1;tick=fn;return function()stopped=true;tick=nil end end,
 openGui=function()end,
}
local function advance(n)
 for _=1,n do t=t+0.025;ticks=ticks+1;if tick then tick()end end
end
local api=R.new(config,p,A,C,J)
local notifications=0
local off=api.subscribe(function()notifications=notifications+1 end)
assert(not api.isAuthorized()and not marked)
assert(timerStarts==0 and tick==nil,'Lobby must be idle before login')
assert(not api.login('x'));assert(not api.isAuthorized())
assert(timerStarts==0,'Invalid input must not start a timer')
assert(api.login(config.test_key))
assert(not api.isAuthorized(),'Must wait for signature verification')
advance(200)
assert(api.isAuthorized(),api.state().message);assert(marked and saved and #saved==48)
rpc('/test/mode',{value='tamper_signature'})
api.logout();assert(not api.isAuthorized()and not marked)
assert(tick==nil,'Logout must stop the repeating timer')
assert(api.login(config.test_key));advance(200);assert(not api.isAuthorized()and not marked)
for _,mode in ipairs({'bad_game','bad_abi','bad_audience','bad_device','bad_nonce','bad_cnonce','bad_hash','expired','bad_kid'})do
 rpc('/test/mode',{value=mode})
 assert(api.login(config.test_key));advance(200);assert(not api.isAuthorized()and not marked,mode)
end
rpc('/test/mode',{value='normal'})
assert(api.login(config.test_key));advance(200);assert(api.isAuthorized()and marked)
-- Renewal keeps the same installation binding and a verified lease.
advance(4900);assert(api.isAuthorized()and marked,api.state().message)
-- Blocked refresh revokes the marker, even though the GUI has been closed.
rpc('/test/mode',{value='blocked'})
advance(4900);assert(not api.isAuthorized()and not marked)
rpc('/test/mode',{value='normal'})
assert(api.login(config.test_key));api.logout();advance(200)
assert(not api.isAuthorized()and not marked,'Canceled login callback must be stale')
assert(api.login(config.test_key));advance(200);assert(api.isAuthorized())
rpc('/test/mode',{value='offline'})
advance(10000);assert(not api.isAuthorized()and not marked,'Offline grace must expire')
local before=notifications;off();api.logout();assert(before==notifications)
api.shutdown();assert(stopped and not api.isAuthorized())
io.write(J.encode({done=true,checks=24,ticks=ticks,installation_persisted=true}),'\n');io.flush()
