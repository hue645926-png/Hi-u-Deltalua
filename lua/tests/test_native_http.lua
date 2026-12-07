local base=arg[1];local H=assert(loadfile(arg[2]or base..'/native_http.lua','bt'))();local JSON=dofile(base..'/json.lua')
local n=0;local function check(v,message)n=n+1;assert(v,message)end
local function fixture(limit)
 local now=100;local inside=false;local serial=0;local requests={};local weak=setmetatable({},{__mode='v'});local unsafe=0;local decoded=0
 local J={encode=JSON.encode,decode=function(text)assert(not inside,'JSON decoded inside native callback');decoded=decoded+1;return JSON.decode(text)end}
 local manager={CreateRequest=function()
  assert(not inside,'native request created from another completion callback')
  serial=serial+1;local id=serial;local delegate={Bind=function(self,fn)self.fn=fn end,Unbind=function()unsafe=unsafe+1;error('UNSAFE_UNBIND')end}
  local r={delegate=delegate,id=id,headers={}}
  function r:OnProcessRequestComplete()return delegate end
  function r:SetURL(v)self.url=v end;function r:SetVerb(v)self.verb=v end;function r:SetHeader(k,v)self.headers[k]=v end;function r:SetContentAsString(v)self.body=v end
  function r:ProcessRequest()self.processed=true;return true end
  function r:CancelRequest()unsafe=unsafe+1;error('UNSAFE_CANCEL')end
  requests[id]=r;weak[id]=r;return r
 end}
 local host={};local trace={}
 local transport=H.new(host,J,{endpoint='https://unit.invalid',clock=function()return now end,max_live=limit or 8,resolve=function(name)if name=='FHttpModule'then return{Get=function()return manager end}end end,trace=function(stage,path)
  assert(not inside,'trace/UI work performed in native callback');trace[#trace+1]={stage,path}
 end})
 local function emit(id,text,success,readError)
  local request=assert(weak[id]);inside=true
  local response={GetContentAsString=function()assert(inside,'response accessed after callback lifetime');if readError then error('mock native read failure')end;return text end,GetResponseCode=function()unsafe=unsafe+1;error('unverified response method called')end}
  request.delegate.fn(request,response,success~=false);inside=false;requests[id]=nil
 end
 return{http=transport,emit=emit,request=function(i)return weak[i]end,time=function(v)now=v end,unsafe=function()return unsafe end,decoded=function()return decoded end,drop=function(i)requests[i]=nil end,trace=trace}
end
local f=fixture();local calls=0
f.http.request('/api/auth/install',{},function(code,result)
 calls=calls+1;check(code==200 and result.device_id=='fixture-device','success decoded on tick')
 f.http.request('/api/auth/challenge',{device_id='fixture-device'},function(code)calls=calls+1;check(code==403,'structured server error maps to permanent refusal')end)
end)
check(f.request(1).verb=='POST'and f.request(1).headers['Content-Type']=='application/json','POST JSON is preserved')
check(f.request(1).url=='https://unit.invalid/api/auth/install','request URL has no credentials or query body')
f.emit(1,'{"ok":true,"device_id":"fixture-device"}')
check(calls==0 and f.decoded()==0,'native completion only queues bytes')
f.http.poll();check(calls==1 and f.request(2)~=nil,'a chained request starts from game tick instead of native callback')
f.emit(2,'{"ok":false,"code":"KEY_BLOCKED"}');check(calls==1,'chained completion is deferred too');f.http.poll();check(calls==2,'second response dispatched once')
f.time(103);f.http.poll();collectgarbage('collect');check(f.request(1)==nil and f.request(2)==nil,'completed native objects are released after callback return and grace ticks')
check(f.unsafe()==0,'no Unbind, CancelRequest or unverified response status method is invoked')
local timeout=fixture();local count=0
 timeout.http.request('/api/auth/install',{},function(code)count=count+1;check(code==0,'timeout reports a network failure')end)
 timeout.time(121);timeout.http.poll();check(count==1 and timeout.http.diagnostics().timeouts==1,'timeout reaches UI through polling')
 timeout.drop(1);collectgarbage('collect');check(timeout.request(1)~=nil,'timed-out live request remains strongly referenced')
 timeout.time(140);timeout.http.poll();check(count==1,'timeout cannot dispatch twice')
 timeout.emit(1,'{"ok":true}');timeout.http.poll();check(count==1,'late completion cannot reactivate a timed-out session')
 timeout.time(143);timeout.http.poll();collectgarbage('collect');check(timeout.request(1)==nil,'late native completion allows deferred cleanup')
 check(timeout.unsafe()==0,'timeout never cancels or unbinds a native request')
for _,case in ipairs({{text='broken json'},{text='{"ok":true}',success=false},{text='{"ok":true}',readError=true},{text=string.rep('x',32769)}})do
 local broken=fixture();local result
 broken.http.request('/api/auth/login',{key='TEST-ONLY-KEY'},function(code)result=code end)
 broken.emit(1,case.text,case.success,case.readError);check(result==nil,'failure is not dispatched from native callback');broken.http.poll();check(result==0,'invalid/failing response becomes a recoverable Lua error');check(broken.unsafe()==0,'failure path does not destroy native state in callback')
end
local limited=fixture(1);local results={}
limited.http.request('/api/auth/install',{},function(code)results[#results+1]=code end);limited.time(121);limited.http.poll()
limited.http.request('/api/auth/install',{},function(code)results[#results+1]=code end);check(#results==2 and results[2]==0,'uncompleted requests have a bounded retention limit')
local throw=fixture();throw.http.request('/api/auth/login',{},function()error('client UI failure')end);throw.emit(1,'{"ok":true}');local ok=pcall(throw.http.poll);check(ok and throw.http.diagnostics().error=='HTTP_CLIENT_CALLBACK_FAILED','Lua client failures cannot unwind through native completion')
local ram=fixture();local wire='NVHR1\n'..string.rep('A',836142);local received
ram.http.request('/api/runtime/menu',{token='test-session-token',device_id='test-device-installation'},function(code,result)received={code,result}end)
check(ram.request(1).headers['Cache-Control']=='no-store'and ram.request(1).headers.Pragma=='no-cache','RAM download explicitly forbids HTTP cache')
ram.emit(1,wire);check(received==nil and ram.decoded()==0,'large RAM response only queues bytes in native completion')
ram.http.poll();check(received[1]==200 and received[2].wire==wire and ram.decoded()==0,'RAM response bypasses the bounded JSON parser and is dispatched later')
local oversized=fixture();local refused
oversized.http.request('/api/runtime/menu',{token='test'},function(code)refused=code end)
oversized.emit(1,'NVHR1\n'..string.rep('A',1398111));oversized.http.poll();check(refused==0,'oversized RAM response fails closed without decoding')
print('Native HTTP queue PASS: '..n..' assertions; callback lifetime, reentrancy, timeout, late response and cleanup')
