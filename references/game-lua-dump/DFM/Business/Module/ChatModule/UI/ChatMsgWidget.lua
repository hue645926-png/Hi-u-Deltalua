-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatMsgWidget
-- Debug sources: @ChatMsgWidget.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatMsgWidget = {}

-- Original source @ChatMsgWidget.lua, lines 15-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:Ctor]
ChatMsgWidget.Ctor = function(self)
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
  self:AddStatesToInVisibleGameHudState(Module.HUD.Config.HUDGroup.BaseGroup)
  self:RemoveStateFromInVisibleGameHudState(EGameHUDState.GHS_Dead)
  self:AddStateToInVisibleGameHudState(EGameHUDState.GHS_SafeHouseRange)
  self:AddStateToInVisibleGameHudState(EGameHUDState.GHS_BreakthroughSupportReleaseView)
  if DFHD_LUA == 1 then
    self:AddStateToInVisibleGameHudState(EGameHUDState.GHS_Redeploy)
  end
end

-- Original source @ChatMsgWidget.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:Destroy]
ChatMsgWidget.Destroy = function(self)
  self:UnRegisterCppSubSystemDelegate()
  self._reddot = nil
end

-- Original source @ChatMsgWidget.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:OnHide]
ChatMsgWidget.OnHide = function(self)
  Module.Chat.Config.evtHiddenMsgWidget:Invoke()
end

-- Original source @ChatMsgWidget.lua, lines 54-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:_OnRefreshSelectMsgState]
ChatMsgWidget.OnRefreshSelectMsgState = function(self)
  logframe("ChatMsgWidget:_OnRefreshSelectMsgState")
  self:BP_SetMsgWidgetState(1)
  self._wtTypeWidget:SetIsPressed(false)
  self._btnEnable = true
end

-- Original source @ChatMsgWidget.lua, lines 62-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:_OnDFMButtonPressed]
ChatMsgWidget.OnDFMButtonPressed = function(self)
  logframe("ChatMsgWidget:_OnDFMButtonPressed")
  if self._btnEnable then
    self._wtTypeWidget:SetIsPressed(true)
    self._btnReleaseEnable = true
  else
    self._btnReleaseEnable = false
  end
end

-- Original source @ChatMsgWidget.lua, lines 72-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:_OnDFMButtonReleased]
ChatMsgWidget.OnDFMButtonReleased = function(self)
  logframe("ChatMsgWidget:_OnDFMButtonReleased", self._btnEnable)
  if self._btnReleaseEnable then
    self._btnEnable = false
    Module.GVoice:OpenMsgPanel(self._wtDFMButton, nil, nil, LuaGlobalConst.TOP_RIGHT_VECTOR, LuaGlobalConst.TOP_LEFT_VECTOR, 5)
    self:BP_SetMsgWidgetState(0)
  end
end

-- Original source @ChatMsgWidget.lua, lines 85-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:OnOpen]
ChatMsgWidget.OnOpen = function(self)
  self._wtTypeWidget:SetIsPressed(false)
  self:RegisterCppSubSystemDelegate()
  if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
    self._wtDFMButton:RemoveEvent("OnPressed")
    self._wtDFMButton:RemoveEvent("OnReleased")
  end
end

-- Original source @ChatMsgWidget.lua, lines 96-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:RegisterCppSubSystemDelegate]
ChatMsgWidget.RegisterCppSubSystemDelegate = function(self)
  UDFMGameplayDelegates.Get(GetWorld()).OnInHighView:Add(self.OnInHighView, self)
  UDFMGameplayDelegates.Get(GetWorld()).OnShowLandingAc:Add(self.OnShowLandingAc, self)
end

-- Original source @ChatMsgWidget.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:OnInHighView]
ChatMsgWidget.OnInHighView = function(self)
  self:ChangePos(true)
end

-- Original source @ChatMsgWidget.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:OnShowLandingAc]
ChatMsgWidget.OnShowLandingAc = function(self, AnimDuration)
  self:ChangePos(false)
end

-- Original source @ChatMsgWidget.lua, lines 114-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:ChangePos]
ChatMsgWidget.ChangePos = function(self, showRedeployType)
  if DFHD_LUA == 1 then
    return
  end
  if showRedeployType then
    if self.MainScreenPos == nil and self.MainScreenAnchor == nil then
      self.MainScreenPos = self._wtDFMButton.Slot:GetPosition()
      self.MainScreenAnchor = self._wtDFMButton.Slot:GetAnchors()
      self:SetPositionType(1)
    end
  elseif self.MainScreenPos ~= nil and self.MainScreenAnchor ~= nil then
    self:SetPositionType(0)
    self._wtDFMButton.Slot:SetPosition(self.MainScreenPos)
    self._wtDFMButton.Slot:SetAnchors(self.MainScreenAnchor)
    self.MainScreenPos = nil
    self.MainScreenAnchor = nil
  end
end

-- Original source @ChatMsgWidget.lua, lines 140-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:UnRegisterCppSubSystemDelegate]
ChatMsgWidget.UnRegisterCppSubSystemDelegate = function(self)
  UDFMGameplayDelegates.Get(GetWorld()).OnInHighView:Remove(self.OnInHighView, self)
  UDFMGameplayDelegates.Get(GetWorld()).OnShowLandingAc:Remove(self.OnShowLandingAc, self)
end

-- Original source @ChatMsgWidget.lua, lines 147-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgWidget][string:OnClose]
ChatMsgWidget.OnClose = function(self)
  self:UnRegisterCppSubSystemDelegate()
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

return ChatMsgWidget
