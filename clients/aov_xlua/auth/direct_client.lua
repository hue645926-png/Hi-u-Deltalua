-- Runs only from native VM7; connects verified results to the original GUI.
local B={}
function B.new(client)
 local active,terminal=false,false
 local function complete(state)
  if not active then return end
  local waiting=rawget(_G,'__kr_key_gui_wait')
  if waiting then
   rawset(_G,'__kr_key_gui_msg',state.message or '')
   rawset(_G,'__kr_key_gui_pending',state.busy and true or nil)
  end
  if state.busy then return end
  terminal=true;active=false
  local authorized=client.isAuthorized()and state.menu_ready~=false
  rawset(_G,'__kr_key_gui_ok',authorized)
  rawset(_G,'__kr_key_gui_msg',state.message or '')
  rawset(_G,'__kr_key_gui_ttl',authorized and 'KÍCH HOẠT NVHMOD THÀNH CÔNG' or 'XÁC THỰC NVHMOD THẤT BẠI')
  rawset(_G,'__kr_key_gui_pending',nil)
  local finish=rawget(_G,'__kr_key_gui_finish')
  if waiting and type(finish)=='function' then finish(true)
  elseif not waiting then
   pcall(function()
    local n=rawget(_G,'N');local cls=n and n.OLDSYS_CUIManager
    if not cls then cls=CS.Assets.Scripts.UI.OLDSYS_CUIManager end
    local ui=cls and (cls.instance or (cls.GetInstance and cls.GetInstance()))
    if authorized then
     if ui and ui.OpenTips then ui:OpenTips('NVHMOD Liên Quân',false,2.0)end
    elseif ui and ui.OpenMessageBoxWithTitle then ui:OpenMessageBoxWithTitle(state.message or '',rawget(_G,'__kr_key_gui_ttl'),false)end
   end)
  end
 end
 client.subscribe(complete)
 function B.start(key)
  if client.state().busy then rawset(_G,'__kr_key_gui_pending',true);return false end
  -- Suppress the old session's logout notification before starting a new key.
  -- Otherwise it could complete the new GUI attempt before login has begun.
  if client.isAuthorized() then active=false;client.logout() end
  active=true;terminal=false
  local accepted=client.login(key)
  if not accepted and not terminal then complete(client.state()) end
  return accepted
 end
 function B.logout()
  active=false;terminal=true
  rawset(_G,'__kr_key_gui_pending',nil)
  rawset(_G,'__kr_key_gui_finish',nil)
  rawset(_G,'__kr_key_gui_wait',nil)
  client.logout()
 end
 return B
end
return B
