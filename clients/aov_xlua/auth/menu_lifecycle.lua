-- Mount the rebuilt runtime only after signed authorization; verify its canvas.
local M={}
function M.new(cs,clock)
 local ue=assert(cs.UnityEngine);local pp=assert(ue.PlayerPrefs)
 local pending,loaded,ready,reason=nil,false,false,nil
 local roots={}
 local names={'__nvhMenuCanvas','__nvhOpenerCv'}
 local required={'__nvhMenuCanvas','__nvhPanel','__nvhHeaderTx','__nvhClose','__nvhTab0','__nvhSw0'}
 local errorSlot='NVHMOD.AOV.menu.error'
 local fontChecked=false
 local function textReady()
  local ok,valid=pcall(function()
   local root=ue.GameObject.Find('__nvhMenuCanvas')
   local header=ue.GameObject.Find('__nvhHeaderTx')
   if root==nil or header==nil then return false end
   local kind=typeof(ue.UI.Text);local title=header:GetComponent(kind)
   if title==nil then return false end
   if title.font==nil and not fontChecked then
    local font=nil
    pcall(function()local all=ue.Resources.FindObjectsOfTypeAll(typeof(ue.Font));if all and all.Length>0 then font=all[0]end end)
    for _,name in ipairs({'LegacyRuntime.ttf','Arial.ttf'})do
     if font==nil then pcall(function()font=ue.Resources.GetBuiltinResource(typeof(ue.Font),name)end)end
    end
    if font~=nil then
     local labels=root:GetComponentsInChildren(kind,true)
     for i=0,labels.Length-1 do if labels[i].font==nil then labels[i].font=font end end
    end
    fontChecked=true
   end
   return title.font~=nil and type(title.text)=='string'and title.text~=''
  end)
  return ok and valid==true
 end
 local function remember()
  for _,name in ipairs(names)do
   local current=ue.GameObject.Find(name)
   if current~=nil then
    local previous=roots[name]
    if previous~=nil and previous~=current then pcall(function()previous:SetActive(false);ue.Object.Destroy(previous)end)end
    roots[name]=current
   end
  end
 end
 local function hide()
  remember()
  for name,g in pairs(roots)do pcall(function()g:SetActive(false);ue.Object.Destroy(g)end);roots[name]=nil end
 end
 local function send(operation)
  rawset(_G,'NVH_AOV_MENU_RESULT',nil);pp.DeleteKey(errorSlot)
  local cls=cs.Assets.Scripts.GameSystem.CChatController
  local cc=cls.instance or(cls.GetInstance and cls.GetInstance())
  assert(cc and cc.CChatNetUT_Send_Lobby_Chat,'NVH-MENU-CHAT')
  cc:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_menu_v1:'..operation)
  local reply=rawget(_G,'NVH_AOV_MENU_RESULT')
  if operation=='mount'and type(reply)=='table'and type(reply.challenge)=='string'then
   local client=rawget(_G,'NVH_AOV_AUTH')
   if not client or not client.isAuthorized()then return false,'NVH-MENU-NOT-AUTHORIZED'end
   rawset(_G,'NVH_AOV_MENU_RESULT',nil)
   cc:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_menu_v1:mount_ok:'..reply.challenge)
   reply=rawget(_G,'NVH_AOV_MENU_RESULT')
  end
  if type(reply)~='table'then return false,pp.GetString(errorSlot,'NVH-MENU-NO-REPLY')end
  if reply.ok~=true then return false,tostring(reply.error or 'NVH-MENU-LOAD')end
  return true
 end
 local api={}
 function api.start()
  if pending or loaded then return true end
  reason=nil;ready=false;fontChecked=false
  pp.DeleteKey('NVHMOD.AOV.menu.ui.error');pp.DeleteKey('NVHMOD.AOV.menu.ui.calls')
  pp.SetInt('NVHMOD.AOV.menu.lobbyPaint',1)
  pp.SetInt('__nvhMenuOpen',1);pp.SetInt('__nvhTab',0)
  pending={phase='queued',untilTime=clock()+15}
  return true
 end
 function api.stop()
  local needsNative=loaded or(pending and pending.phase~='queued')
  pending=nil;loaded=false;ready=false
  local ok,error=true,nil
  if needsNative then
   local called,a,b=pcall(send,'unmount')
   ok=called and a==true;error=called and b or 'NVH-MENU-UNMOUNT'
  end
  pp.DeleteKey('NVHMOD.AOV.menu.lobbyPaint')
  hide()
  if not ok then reason=error or 'NVH-MENU-ROLLBACK'end
  return ok,reason
 end
 function api.pump()
  if loaded then remember()end
  if not pending and not loaded then return end
  if pending and pending.phase=='queued'then
   pending.phase='sent'
   local called,ok,error=pcall(send,'mount')
   if not called or not ok then
    reason=called and(error or 'NVH-MENU-LOAD')or 'NVH-MENU-BRIDGE'
    api.stop();return
   end
   loaded=true;pending.phase='canvas'
  end
  local cc=cs.Assets.Scripts.GameSystem.CChatController
  local instance=cc.instance or cc.GetInstance()
  instance:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_menu_v1:paint')
  if not pending then return end
  remember()
  if pp.GetInt('NVHMOD.AOV.menu.ui.error',0)~=0 then
   reason='NVH-MENU-UI-EXCEPTION';api.stop();return
  end
  local missing=nil
  for _,name in ipairs(required)do
   local g=ue.GameObject.Find(name)
   if g==nil or not g.activeInHierarchy then missing=name;break end
  end
  if not missing and not textReady()then missing='menu_text_or_font'end
  if not missing then ready=true;pending=nil;return end
  if clock()>=pending.untilTime then
   local calls=pp.GetInt('NVHMOD.AOV.menu.ui.calls',0)
   reason='NVH-MENU-UI-TIMEOUT: '..missing..' [ui='..tostring(calls)..']';api.stop()
  end
 end
 function api.state()return{loading=pending~=nil,loaded=loaded,ready=ready,error=reason}end
 return api
end
return M
