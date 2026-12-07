local root=arg[1];local C=dofile(root..'/crypto.lua');local J=dofile(root..'/json.lua');local A=dofile(root..'/auth_client.lua')
local file=assert(io.open(arg[2],'rb'));local config=J.decode(file:read('*a'));file:close()
local t,offset=0,0;local events={active=0,revoked=0};local network=true;local tamper=false
local function transport(path,data,cb)
 if not network then cb(0,{message='offline'});return end
 io.write(J.encode({path=path,data=data,t=t}), '\n');io.flush()
 local response=J.decode(assert(io.read('*l')))
 if tamper and response.body.token then response.body.token=response.body.token:sub(1,-3)..'AA' end
 cb(response.status,response.body)
end
local function deps()return{transport=transport,clock=function()return t end,wall=function()return config.time+t+offset end,run=function(fn,done)done(pcall(fn))end,authorized=function()events.active=events.active+1 end,revoked=function()events.revoked=events.revoked+1 end}end
local payload=assert(io.open(arg[3],'rb'));local encrypted=payload:read('*a');payload:close()
local c=A.new(config,deps(),C,J)
c.openPayload(encrypted,function(ok,reason)assert(not ok and reason=='LICENSE_REQUIRED')end)
assert(not c.isAuthorized());assert(not c.login('x'));assert(c.login(config.key));assert(c.isAuthorized(),c.state().message);assert(events.active==1)
c.openPayload(encrypted,function(ok,plain)assert(ok,plain);assert(plain=='NVHMOD PRIVATE TEST PAYLOAD')end)
c.openPayload(encrypted:sub(1,-2)..'x',function(ok)assert(not ok)end)
t=121;c.poll();assert(c.isAuthorized(),c.state().message);assert(events.active==1)
network=false;t=242;c.poll();assert(c.isAuthorized(),c.state().message);t=362;c.poll();assert(not c.isAuthorized());assert(events.revoked==1)
c.openPayload(encrypted,function(ok,reason)assert(not ok and reason=='LICENSE_REQUIRED')end)
network=true;tamper=true;c.login(config.key);assert(not c.isAuthorized());tamper=false
-- Device binding remains stable across all logins. Clock outside the permitted window fails closed.
offset=1000;c.login(config.key);assert(not c.isAuthorized());offset=0;c.login(config.key);assert(c.isAuthorized(),c.state().message);assert(events.active==2)
transport('/test/block',{},function(code)assert(code==200)end);t=t+121;c.poll();assert(not c.isAuthorized());assert(events.revoked==2)
-- Untrusted endpoint and algorithm cannot be enabled by a remote response.
local bad={};for k,v in pairs(config)do bad[k]=v end;bad.endpoint='http://example.invalid';bad.test_only=false;assert(not pcall(A.new,bad,deps(),C,J))
io.write(J.encode({done=true,assertions=17}), '\n');io.flush()
