local root=arg[1]
local J=dofile(root..'/vendor/json.lua');local C=dofile(root..'/vendor/crypto.lua')
local U=dofile(root..'/unity.lua');local H=dofile(root..'/native_transport.lua')
local t,records,prefs,objects=0,{},{},{}
local marker='리소스동기화완료표식'
local go={Find=function(name)return objects[name]end}
setmetatable(go,{__call=function(_,name)local g={name=name,active=true,SetActive=function(self,v)self.active=v end};objects[name]=g;return g end})
local manager=dofile(root..'/tests/fake_timer.lua').new()
local cc={};local byid={}
function cc:CChatNetUT_Send_Lobby_Chat(command)
 local op,payload=command:match('^/__nvh_aov_v1:(%a+):(.*)$');assert(op)
 if op=='poll'or op=='cancel'then
  local r=assert(byid[payload])
  if op=='cancel'then r.aborted=true;r.disposes=1;NVH_AOV_RESULT={id=payload,code=0,text='',error='cancel'}
  elseif r.ready then r.disposes=1;NVH_AOV_RESULT={id=payload,code=r.code,text=r.text,error=r.error or ''}
  else NVH_AOV_RESULT={id=payload,code=-1,text='',error=''}end
 else
  local id=string.format('%032x',#records+1)
  local r={id=id,body=C.b64decode(payload),disposes=0};records[#records+1]=r;byid[id]=r
  NVH_AOV_RESULT={id=id,code=-1,text='',error=''}
 end
end
_G.CS={Assets={Scripts={GameSystem={CChatController={instance=cc}}}},OLDSYS_CTimerManager={instance=manager},UnityEngine={Time={},GameObject=go,
 Object={DontDestroyOnLoad=function()end,Destroy=function(g)objects[g.name]=nil;g.destroyed=true end},
 PlayerPrefs={GetString=function(k,d)return prefs[k]or d end,SetString=function(k,v)prefs[k]=v end,DeleteKey=function(k)prefs[k]=nil end,Save=function()end},
 SystemInfo={deviceModel='synthetic-model',operatingSystem='iOS test'}}}
setmetatable(CS.UnityEngine.Time,{__index=function(_,k)if k=='realtimeSinceStartup'then return t end end})
assert(CS.UnityEngine.Networking==nil and CS.System==nil)
local p=U.new({endpoint='https://owned.example'},J,C,H)
assert(select('#',p.clock())==1)
local called,code,body=0,nil,nil
local function done(c,b)called=called+1;code=c;body=b end
p.transport('/api/auth/install',{},done);assert(#records==0,'No network inside VM7')
p.pump();local r=records[#records];assert(r.body=='{}'and called==0)
p.pump();assert(called==0)
r.ready=true;r.code=200;r.text='{"ok":true}'
p.pump();assert(called==1 and code==200 and body.ok and r.disposes==1 and NVH_AOV_RESULT==nil)
p.transport('/api/auth/challenge',{},function()p.transport('/api/auth/login',{key='SYNTHETIC-KEY'},done)end);p.pump()
r=records[#records];r.ready=true;r.code=200;r.text='{}';p.pump();p.pump()
r=records[#records];r.ready=true;r.code=401;r.text='{"message":"blocked"}';p.pump();assert(called==2 and code==401)
p.transport('/api/auth/install',{},done);p.pump();r=records[#records];t=t+19;p.pump();assert(code==0 and r.aborted)
p.transport('/api/auth/install',{},done);p.pump();r=records[#records];local n=called;p.cancelRequests();assert(called==n and r.aborted)
assert(not pcall(p.transport,'/api/runtime/menu',{},done));assert(not pcall(p.transport,'https://other.example',{},done))
local before=#records;p.transport('/api/auth/install',{},done);p.cancelRequests();p.pump();assert(#records==before)
local saved=cc.CChatNetUT_Send_Lobby_Chat;cc.CChatNetUT_Send_Lobby_Chat=function()error('missing bridge')end
p.transport('/api/auth/install',{},done);p.pump();assert(code==0 and body.message:find('NVH%-AOV%-BRIDGE'))
cc.CChatNetUT_Send_Lobby_Chat=saved
p.saveDevice('AOV1_'..string.rep('A',43));assert(p.loadDevice()=='AOV1_'..string.rep('A',43))
local profile=p.deviceProfile();assert(profile.platform=='ios'and profile.id_source=='installation_only'and profile.native_hash==nil)
p.license({license_expires_at=123},true,'1234567890abcdef');assert(objects[marker]and prefs['라이선스상태저장소.만료시각']=='123')
p.license({},false,nil);assert(not objects[marker]and not prefs['라이선스상태저장소.표시코드'])
local ticks=0;local stop=p.startTick(function()ticks=ticks+1 end)
assert(manager.registrations==1 and manager.entries[1].left==-1)
for _,ms in ipairs({16,33,50,100,1000})do
 local before=ticks;manager:frame(ms,1);assert(ticks-before<=1)
end
assert(manager.registrations==1,'Callback must never append another timer')
local before=ticks;stop();stop();manager:frame(1000);assert(ticks==before and manager:active()==0)
for k,v in pairs(prefs)do assert(not tostring(v):find('SYNTHETIC%-KEY'))end
print('Native bridge adapter passed (mock CS; native IFix checked separately).')
