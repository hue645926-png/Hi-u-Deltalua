-- Captured native VM2/36 -> original GUI/chat -> VM38/7 -> real SDK. Unity bindings are mocked.
local root,programFile,scenario=arg[1],arg[2],arg[3]or 'idle'
local J=dofile(root..'/vendor/json.lua')
local f=assert(io.open(programFile,'rb'));local program=J.decode(f:read('*a'));f:close()
local nativeCompile=load
local objects,buttons,prefs={},{},{}
local t,requests,nativeLoads=0,0,0
local menuDue=nil
local rootName='키인증인터페이스루트'
local markerName='리소스동기화완료표식'
local manager=dofile(root..'/tests/fake_timer.lua').new()
local clipboard=''
local go={Find=function(name)local g=objects[name];return g and g.activeInHierarchy and g or nil end}
setmetatable(go,{__call=function(_,name)
 local g={name=name,activeInHierarchy=true}
 function g:SetActive(value)self.activeInHierarchy=value end
 function g:AddComponent(kind)
  local c={kind=kind,gameObject=self}
  if kind=='RectTransform'then function c:SetParent(parent)self.parent=parent end end
  if kind=='Button'then c.onClick={AddListener=function(_,fn)buttons[name]=fn end}end
  self[kind]=c;return c
 end
 function g:GetComponent(kind)return self[kind]end
 g.transform={};objects[name]=g;return g
end})
local ue={GameObject=go,Object={DontDestroyOnLoad=function()end,Destroy=function(g)g.activeInHierarchy=false;g.destroyed=true end},
 RectTransform='RectTransform',Canvas='Canvas',Font='Font',Component='Component',
 UI={Image='Image',Text='Text',Button='Button',InputField='InputField',Shadow='Shadow',GraphicRaycaster='GraphicRaycaster'},
 Color=function(...)return{...}end,Vector2=function(...)return{...}end,
 RenderMode={ScreenSpaceOverlay=0},FontStyle={Bold=1,Normal=0},TextAnchor={MiddleLeft=0,MiddleCenter=1},
 Time=setmetatable({},{__index=function()return t end}),SystemInfo={deviceModel='NVH full startup synthetic test',operatingSystem='mock iOS'},
 Resources={FindObjectsOfTypeAll=function()return{Length=0}end,GetBuiltinResource=function()return'font'end},
 PlayerPrefs={GetString=function(k,d)return prefs[k]or d end,GetInt=function(k,d)return prefs[k]or d end,SetInt=function(k,v)prefs[k]=v end,SetString=function(k,v)prefs[k]=v end,DeleteKey=function(k)prefs[k]=nil end,Save=function()end},
}
_G.typeof=function(value)return value end
_G.CS={UnityEngine=ue,OLDSYS_CTimerManager={instance=manager},
 System={Text={Encoding={UTF8={GetBytes=function(_,s)return s end}}}},
 Assets={LuaAdapter={LuaRoot={LuaEnv={DoString=function(_,bytes,name)
  nativeLoads=nativeLoads+1;assert(nativeCompile(bytes,name))()
 end}}},Scripts={UI={ClipboardManager={GetTextFromClipboard=function()return clipboard end,CopyToClipboard=function(v)clipboard=v end}},GameSystem={}}}}
local function execute(item)assert(nativeCompile(item.source,item.chunk))()end
local cc={}
function cc:CChatNetUT_Send_Lobby_Chat(command)
 if command:sub(1,#'/__nvh_aov_menu_v1:')=='/__nvh_aov_menu_v1:'then
  local operation=command:sub(#'/__nvh_aov_menu_v1:'+1)
  if operation=='paint'then
   if not menuDue then return end -- fast-forward idle test time after the first real paint
   io.write(J.encode({native_menu={operation=operation}}),'\n');io.flush()
   local packet=J.decode(assert(io.read('*l')));local frame=assert(packet.native_reply)
   assert(frame.ui_body_interpreted)
   for _,widget in ipairs(frame.widgets)do
    local g=go(widget.name);g:SetActive(widget.active)
    if widget.text~=''then local text=g:AddComponent('Text');text.font=widget.font and'modeled Unity font'or nil;text.text=widget.text end
   end
   for k,v in pairs(frame.prefs)do prefs[k]=v end
   menuDue=nil;return
  end
  io.write(J.encode({native_menu={operation=operation}}),'\n');io.flush()
  local packet=J.decode(assert(io.read('*l')));local reply=assert(packet.native_reply)
  for _,item in ipairs(reply.scripts or {})do assert(nativeCompile(item.source,item.chunk))()end
  prefs['NVHMOD.AOV.menu.error']=reply.error or ''
  if NVH_AOV_MENU_RESULT and NVH_AOV_MENU_RESULT.ok then
   if operation:sub(1,9)=='mount_ok:'then menuDue=t+0.15
   else menuDue=nil;if objects.__nvhMenuCanvas then objects.__nvhMenuCanvas.activeInHierarchy=false end end
  end
  return
 end
 if command:sub(1,#'/__nvh_aov_v1:')=='/__nvh_aov_v1:'then
  local operation,payload=command:sub(#'/__nvh_aov_v1:'+1):match('^(%a+):(.*)$')
  assert(operation)
  io.write(J.encode({native_http={operation=operation,payload=payload}}),'\n');io.flush()
  local packet=J.decode(assert(io.read('*l')));local reply=assert(packet.native_reply)
  for _,item in ipairs(reply.scripts or {})do assert(nativeCompile(item.source,item.chunk))()end
  prefs['NVHMOD.AOV.http.trace']=reply.trace
  prefs['NVHMOD.AOV.http.error']=reply.error
  if operation~='poll'and operation~='cancel'and NVH_AOV_RESULT and NVH_AOV_RESULT.code==-1 then requests=requests+1 end
  return
 end
 assert(command:sub(1,5)=='/key ')
 local key=command:sub(6)
 local escaped=key:gsub('\\','\\\\'):gsub("'","\\'"):gsub('\r',''):gsub('\n','\\n')
 for _,item in ipairs(program.submit)do
  local source=item.source:gsub('NVH%-VM%-CAPTURE%-KEY',function()return escaped end)
  execute({source=source,chunk=item.chunk})
 end
end
CS.Assets.Scripts.GameSystem.CChatController={instance=cc}
assert(#program.startup==1 and #program.submit==2)
execute(program.startup[1])
assert(not objects[rootName],'The measured 1200ms GUI delay must be exercised')
local function advance(frames,ms)
 for _=1,frames do
  t=t+(ms or 50)/1000
  manager:frame(ms or 50,5)
 end
end
advance(24,50)
assert(objects[rootName]and objects[rootName].activeInHierarchy and buttons.Act)
assert(NVH_AOV_AUTH==nil and NVH_AOV_DIRECT==nil and requests==0 and manager:active()==0,
 'Opening the original GUI must not execute or prepare the SDK')
local function click(key)
 objects.InBox.InputField.text=key;buttons.Act();advance(2,50)
end
if scenario=='idle'then
 advance(1000,100)
 assert(objects[rootName].activeInHierarchy and requests==0 and manager:active()==0)
elseif scenario=='missing_http'then
 click('NVH-LOCAL-TEST-12345')
 assert(objects[rootName].activeInHierarchy and requests==0 and manager:active()==0)
 assert(objects.StT.Text.text:find('NVH-AOV-CREATE',1,true))
elseif scenario=='publisher_failure'then
 click('NVH-LOCAL-TEST-12345');advance(20,50)
 assert(objects[rootName].activeInHierarchy and manager:active()==0)
 assert(objects.StT.Text.text:find('NVH-AOV-WRITE',1,true))
 assert(objects.StT.Text.text:find('MissingMethodException',1,true))
elseif scenario=='network_failure'then
 click('NVH-LOCAL-TEST-12345');advance(20,50)
 assert(objects[rootName].activeInHierarchy and requests==1 and manager:active()==0)
 assert(objects.StT.Text.text:find('synthetic offline',1,true))
 assert(__kr_key_gui_wait==nil and __kr_key_gui_finish==nil and __kr_key_gui_pending==nil)
 -- A failed key must leave the original input and button reusable.
 click('NVH-LOCAL-TEST-54321');advance(20,50)
 assert(requests==2 and objects[rootName].activeInHierarchy and manager:active()==0)
elseif scenario=='invalid_key'then
 click('!')
 assert(objects[rootName].activeInHierarchy and requests==0 and manager:active()==0)
 assert(objects.StT.Text.text:find('định dạng',1,true))
elseif scenario=='close_pending'then
 click('NVH-LOCAL-TEST-12345');buttons.Close();advance(400,50)
 assert(not objects[rootName].activeInHierarchy and __kr_key_gui_finish==nil and requests==1)
elseif scenario=='timeout'then
 click('NVH-LOCAL-TEST-12345');advance(1000,50)
 assert(objects[rootName].activeInHierarchy and requests==1 and manager:active()==0)
 assert(__kr_key_gui_pending==nil and __kr_key_gui_wait==nil)
elseif scenario=='live'then
 local input=J.decode(assert(io.read('*l')))
 local testKey=input.key;input.key=nil;click(testKey)
 advance(600,50)
 assert(NVH_AOV_AUTH and NVH_AOV_AUTH.isAuthorized(),NVH_AOV_AUTH and NVH_AOV_AUTH.state().message or 'client absent')
 assert(not objects[rootName].activeInHierarchy and objects[markerName],'Only verified success may close GUI and create marker')
 assert(objects.__nvhMenuCanvas and objects.__nvhMenuCanvas.activeInHierarchy,'Key GUI must remain open until the menu canvas is ready')
 local function control(path)
  io.write(J.encode({path=path,data={}}),'\n');io.flush()
  local response=J.decode(assert(io.read('*l')));assert(response.status==200)
 end
 control('/test/authorized')
 -- Reopen the original board and change key while an authorized session exists.
 -- Use the same disposable key/device; this exercises logout notifications.
 execute(program.startup[1]);advance(24,50);click(testKey);testKey=nil
 advance(600,50)
 assert(NVH_AOV_AUTH.isAuthorized() and not objects[rootName].activeInHierarchy,
  'Changing key must finish the new attempt, not the old logout notification')
 advance(2400,50)
 assert(NVH_AOV_AUTH.isAuthorized())
 control('/test/block');advance(2600,50)
 assert(not NVH_AOV_AUTH.isAuthorized()and not go.Find(markerName)and manager:active()==0)
 assert(not go.Find('__nvhMenuCanvas'),'Revocation must remove the feature menu')
 NVH_AOV_AUTH.shutdown()
 io.write(J.encode({done=true,signature_verified=true,refresh_verified=true,revocation_verified=true,
  startup_gui_verified=true,login_gui_closed_on_verified_success=true,original_vm7_path_verified=true,native_ifix_http_interpreted=true,
  change_key_while_authorized_verified=true,menu_canvas_lifecycle_mock=true,menu_runtime_loaded=true,
  menu_ui_ifix_body_interpreted=true,frame_hook_invocation_mock=false,lobby_timer_paint=true,unity_runtime='mock'}),'\n');io.flush()
else error('unknown scenario')end
if scenario~='live'then print('Original client path passed: '..scenario..' (mock Unity)')end
