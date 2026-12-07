-- Deliberate live smoke test, run only by scripts/smoke-production.mjs.
local base=arg[1];local C=dofile(base..'/crypto.lua');local J=dofile(base..'/json.lua');local A=dofile(base..'/auth_client.lua')
local f=assert(io.open(arg[2],'rb'));local config=J.decode(f:read('*a'));f:close()
local clock=0;local active,revoked=0,0
local function transport(path,data,done)
 io.write(J.encode({path=path,data=data}), '\n');io.flush();local response=J.decode(assert(io.read('*l')));done(response.status,response.body)
end
local client=A.new(config,{transport=transport,clock=function()return clock end,wall=os.time,run=function(fn,done)done(pcall(fn))end,authorized=function()active=active+1 end,revoked=function()revoked=revoked+1 end},C,J)
assert(client.login(config.test_key));assert(client.isAuthorized(),client.state().message);assert(active==1)
f=assert(io.open(arg[3],'rb'));local encrypted=f:read('*a');f:close();local decrypted=false
client.openPayload(encrypted,function(ok,plain)
 assert(ok,plain);assert(C.hex(C.sha256(plain))==config.payload_sha256)
 if config.payload_layout=='bundle_v1'then
  local core,adapter=dofile(base..'/payload_bundle.lua').unpack(plain)
  assert(core:sub(1,5)=='\27Lua\83'and adapter:sub(1,5)=='\27Lua\83')
 else assert(plain:sub(1,4)=='\27Lua')end
 decrypted=true
end);assert(decrypted)
clock=121;client.poll();assert(client.isAuthorized(),client.state().message);assert(active==1)
transport('/test/block',{},function(code)assert(code==200,'BLOCK_FAILED')end)
clock=242;client.poll();assert(not client.isAuthorized(),'REVOKED_SESSION_STILL_ACTIVE');assert(revoked==1)
io.write(J.encode({done=true,authenticated=true,encrypted_core_verified=true,encrypted_adapter_verified=config.payload_layout=='bundle_v1',payload_layout=config.payload_layout or 'core_v1',refresh_verified=true,revocation_verified=true}), '\n');io.flush()
