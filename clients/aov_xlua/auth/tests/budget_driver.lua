-- Scheduler-only contract test. Signed-token semantics are exercised separately.
local root=arg[1]
local R=dofile(root..'/runtime.lua')
local C={setYield=function(fn)C_hook=fn end}
local t,starts,stops,pumps,resumes=0,0,0,0,0
local callback=nil
local deps
local A={new=function(config,passed)
 deps=passed
 local busy,claims=false,false
 local function emit()passed.status({phase=claims and 'active'or(busy and 'connecting'or'login'),message='',busy=busy})end
 return{
  setDevice=function()end,
  state=function()return{busy=busy}end,
  configScope=function()return 'test-scope'end,
  isAuthorized=function()return claims end,
  poll=function()end,
  logout=function()busy=false;claims=false;emit()end,
  login=function()
   busy=true;emit()
   passed.run(function()
    for _=1,10000 do resumes=resumes+1;C_hook()end
    return true
   end,function(ok)claims=ok;busy=false;emit()end)
   return true
  end,
 }
end}
local platform={clock=function()return t end,workClock=function()return 0 end,wall=function()return 0 end,
 license=function()end,loadDevice=function()end,deviceProfile=function()return{}end,saveDevice=function()end,
 transport=function()error('Unexpected HTTP')end,cancelRequests=function()end,
 pump=function()pumps=pumps+1 end,openGui=function()end,
 startTick=function(fn)starts=starts+1;callback=fn;return function()stops=stops+1;callback=nil end end}
local api=R.new({runtime={max_crypto_resumes=16,work_budget_ms=1.5}},platform,A,C,{})
for _=1,10000 do t=t+0.05 end
assert(starts==0 and pumps==0,'Idle lobby must have no recurring work')
assert(api.login('SYNTHETIC-KEY'));assert(starts==1)
for _=1,20 do
 local before=resumes;t=t+0.05;callback()
 assert(resumes-before<=16,'Frozen work clock must still obey hard resume cap')
 assert(starts==1,'One repeating timer only')
end
api.logout();assert(stops==1 and callback==nil)
assert(api.login('SYNTHETIC-KEY'));assert(starts==2)
api.shutdown();assert(stops==2 and callback==nil)
print('Idle and bounded crypto scheduling passed (mock platform).')
