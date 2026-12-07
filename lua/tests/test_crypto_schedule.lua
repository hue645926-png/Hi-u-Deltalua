local base=arg[1];local e=dofile(base..'/tests/floating_ui_fixture.lua')();local HTTP=dofile(base..'/native_http.lua');local N=assert(loadfile(base..'/native.lua','t',e))()
e.NVHMOD_RUNTIME_ROOT='/DFM/';e.os.time=os.time;local cpu=0;e.os.clock=function()cpu=cpu+.002;return cpu end
local hook;local C={setYield=function(fn)hook=fn end};local deps;local login
local A={new=function(_,d)deps=d;return{setDevice=function()end,poll=function()end,isAuthorized=function()return false end,state=function()return{phase='login'}end,login=function()end}end}
local UI={new=function(_,fn)login=fn;return{tick=function()end,status=function()end,error=function()return''end,diagnostics=function()return{visible=false,width=960,height=590,input={}}end}end}
local state=N.start({ready=true,endpoint='https://unit.invalid',login_mode='manual'},C,{},A,UI,{},HTTP)
e.runJobs(.1);local done=0;local slices=0
deps.run(function()for i=1,3 do slices=slices+1;hook()end;return'complete'end,function(ok,value)assert(ok and value=='complete');done=done+1 end)
assert(slices==0,'submitting crypto does not execute synchronously in caller')
e.frames(1);assert(slices==1 and hook==nil,'yield hook reset immediately after a suspended slice')
if hook then hook()end -- A synchronous nonce/hash may run between slices.
e.frames(4);assert(done==0,'completion does not dispatch from native frame callback')
e.runJobs(.1);assert(done==1 and state.crypto_slices>=4 and hook==nil,'completion dispatched once on ordinary poll')
deps.run(function()error('test computation failure')end,function(ok)assert(not ok);done=done+1 end)
e.frames(1);assert(hook==nil);e.runJobs(.1);assert(done==2,'failure resets hook and dispatches once')
print('Crypto scheduling PASS: bounded slices, no synchronous launch, yield-hook isolation and deferred completion/error dispatch')
