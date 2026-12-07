-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement
-- Debug sources: @ChatMsgWidgetSettlement.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatMsgWidgetSettlement = {}

-- Original source @ChatMsgWidgetSettlement.lua, lines 16-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:Ctor]
ChatMsgWidgetSettlement.Ctor = function(self)
  logframe("ChatMsgWidget:Ctor")
  self._wtDFMButton = self:Wnd("ShowMsgBtn", UIButton)
  self._wtDFMButton:Event("OnPressed", self._OnDFMButtonPressed, self)
  self._wtDFMButton:Event("OnReleased", self._OnDFMButtonReleased, self)
  self._wtTypeWidget = self:Wnd("WBP_ControllerButtonType", UIWidgetBase)
  self:AddLuaEvent(Module.Chat.Config.evtSelectMsgStateUI, self._OnRefreshSelectMsgState, self)
  local key = string.format("ChatUnreadMsg_Type%s", 0)
  local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.ChatMsgWidget, key)
  self._reddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtDFMButton, {
    {
      reddotData = data,
      reddotStyle = {
        reddotType = EReddotType.Normal
      }
    }
  })
  self._btnEnable = true
end

-- Original source @ChatMsgWidgetSettlement.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:Destroy]
ChatMsgWidgetSettlement.Destroy = function(self)
  self._reddot = nil
end

-- Original source @ChatMsgWidgetSettlement.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:OnHide]
ChatMsgWidgetSettlement.OnHide = function(self)
  Module.Chat.Config.evtHiddenMsgWidget:Invoke()
end

-- Original source @ChatMsgWidgetSettlement.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:_OnRefreshSelectMsgState]
ChatMsgWidgetSettlement.OnRefreshSelectMsgState = function(self)
  logframe("ChatMsgWidget:_OnRefreshSelectMsgState")
  self:BP_SetMsgWidgetState(1)
  self._wtTypeWidget:SetIsPressed(false)
  self._btnEnable = true
end

-- Original source @ChatMsgWidgetSettlement.lua, lines 49-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:_OnDFMButtonPressed]
ChatMsgWidgetSettlement.OnDFMButtonPressed = function(self)
  logframe("ChatMsgWidget:_OnDFMButtonPressed")
  if self._btnEnable then
    self._wtTypeWidget:SetIsPressed(true)
    self._btnReleaseEnable = true
  else
    self._btnReleaseEnable = false
  end
end

-- Original source @ChatMsgWidgetSettlement.lua, lines 59-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:_OnDFMButtonReleased]
ChatMsgWidgetSettlement.OnDFMButtonReleased = function(self)
  logframe("ChatMsgWidget:_OnDFMButtonReleased", self._btnEnable)
  if self._btnReleaseEnable then
    self._btnEnable = false
    Module.GVoice:OpenMsgPanel(self._wtDFMButton, nil, nil, LuaGlobalConst.TOP_RIGHT_VECTOR, LuaGlobalConst.TOP_LEFT_VECTOR, 5)
    self:BP_SetMsgWidgetState(0)
  end
end

-- Original source @ChatMsgWidgetSettlement.lua, lines 72-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:OnOpen]
ChatMsgWidgetSettlement.OnOpen = function(self)
  self._wtTypeWidget:SetIsPressed(false)
  if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
    self._wtDFMButton:RemoveEvent("OnPressed")
    self._wtDFMButton:RemoveEvent("OnReleased")
  end
end

-- Original source @ChatMsgWidgetSettlement.lua, lines 81-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.ChatMsgWidgetSettlement][string:OnClose]
ChatMsgWidgetSettlement.OnClose = function(self)
  if self._reddot ~= nil then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddot)
  end
  if self._msgPanelHandle ~= nil then
    Facade.UIManager:CloseUIByHandle(self._msgPanelHandle)
  end
  local world = GetWorld()
  if isinvalid(world) then
    logframe("UnRegisterDelegate isinvalid(world) return")
    return
  end
end

return ChatMsgWidgetSettlement
