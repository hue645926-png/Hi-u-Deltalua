local base=arg[1];local HTTP=dofile(base..'/native_http.lua');local N=dofile(base..'/native.lua');local n=0;local key='NVH-ABCDE-FGHIJ-KLMNO-PQRST-UVWXY-Z2345'
local function check(v,message)n=n+1;assert(v,message)end
local function scenario(flag,ready,valid,manual)
 local e=dofile(base..'/tests/floating_ui_fixture.lua')();local calls,seen=0,nil;local visible=false;local busy=false
 e.NVHMOD_RUNTIME_ROOT='/DFM/';e.os.time=os.time
 e.files['/DFM/NVHMOD_LICENSE_KEY.txt']=valid and '\239\187\191 '..key..'\n'or 'bad'
 if flag then e.files['/DFM/NVHMOD_AUTO_LOGIN.txt']='1\n'end
 local readValue,uiPreferences
 local A={new=function()
  return{setDevice=function()end,poll=function()end,isAuthorized=function()return false end,state=function()return{busy=busy}end,login=function(value)calls=calls+1;seen=value;return true end}
 end}
 local UI={new=function(_,_,readKey,_,_,preferences)
  readValue=readKey();uiPreferences=preferences
  return{tick=function()end,status=function()end,error=function()return''end,diagnostics=function()return{build='test',visible=visible,host='viewport',width=1120,height=690,input={}}end}
 end}
 local native=assert(loadfile(base..'/native.lua','t',e))();local state=native.start({ready=ready,endpoint='https://unit.invalid',login_mode=manual and 'manual'or nil},{},{},A,UI,{},HTTP)
 for i=1,3 do e.runJobs(.1)end
 check(calls==0,'auto-login waits for visible UI and world')
 visible=true;busy=true;e.runJobs(.1);check(calls==0,'auto-login does not race an existing request')
 busy=false
 for i=1,10 do e.runJobs(.1)end
 if flag and ready and valid and not manual then
  check(calls==1 and seen==key,'explicit auto-login flag submits the normalized saved key once')
  check(state.auto_login=='attempted','attempt state is recorded')
 else check(calls==0,'missing flag, invalid key or unconfigured build cannot auto-submit')end
 for i=1,10 do e.runJobs(.1)end
 check(calls<=1,'failed or pending login cannot cause a retry loop')
 native.start({ready=ready,endpoint='https://unit.invalid',login_mode=manual and 'manual'or nil},{},{},A,UI,{},HTTP)
 for i=1,3 do e.runJobs(.1)end
 check(calls<=1,'reloading bootstrap cannot duplicate an attempt')
 if manual then check(readValue==''and uiPreferences.manual==true,'manual build ignores cached key before UI creation');check(state.auto_login=='disabled'and state.login_mode=='manual','manual build overrides AUTO_LOGIN=1')end
 local log=e.files['/DFM/NVHMOD_LICENSE_STATUS.txt']or'';check(not log:find(key,1,true),'status file never records the key')
end
scenario(true,true,true)
scenario(false,true,true)
scenario(true,false,true)
scenario(true,true,false)
scenario(true,true,true,true)
print('Opt-in saved-key auto-login PASS: '..n..' assertions')
