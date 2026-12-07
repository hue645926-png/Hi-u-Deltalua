-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HD.SafeHouseHUD.SeamlessEntryMsgPanel
-- Debug sources: @SeamlessEntryMsgPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SeamlessEntryMsgPanel = {}

-- Original source @SeamlessEntryMsgPanel.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.SafeHouseHUD.SeamlessEntryMsgPanel][string:Ctor]
SeamlessEntryMsgPanel.Ctor = function(self)
  self.uiName = "SeamlessEntryMsgPanel"
  self:AddStateToAlwaysShowGameHudState(EGameHUDState.GHS_SeamlessEntry)
end

-- Original source @SeamlessEntryMsgPanel.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.SafeHouseHUD.SeamlessEntryMsgPanel][string:OnShow]
SeamlessEntryMsgPanel.OnShow = function(self)
  loginfo("SeamlessEntryMsgPanel:OnShow")
  MsgPanelHDBase.OnShow(self)
  self:RemoveInputActionBinding(self._switchChatWindowHandle)
end

-- Original source @SeamlessEntryMsgPanel.lua, lines 31-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.SafeHouseHUD.SeamlessEntryMsgPanel][string:_BindEvent]
SeamlessEntryMsgPanel.BindEvent = function(self)
  loginfo("SeamlessEntryMsgPanel:_BindEvent")
  MsgPanelHDBase._BindEvent(self)
end

-- Original source @SeamlessEntryMsgPanel.lua, lines 39-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.SafeHouseHUD.SeamlessEntryMsgPanel][string:_UnbindEvent]
SeamlessEntryMsgPanel.UnbindEvent = function(self)
  loginfo("SeamlessEntryMsgPanel:_UnbindEvent")
  MsgPanelHDBase._UnbindEvent(self)
end

-- Original source @SeamlessEntryMsgPanel.lua, lines 47-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.SafeHouseHUD.SeamlessEntryMsgPanel][string:OnGameHUDStateChanged]
SeamlessEntryMsgPanel.OnGameHUDStateChanged = function(self)
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if isvalid(hudStateManager) then
    local stateArray = hudStateManager.Get(GetWorld()):GetStateArray()
    if table.contains(stateArray, EGameHUDState.GHS_SeamlessEntry) then
    elseif not table.contains(stateArray, EGameHUDState.GHS_SeamlessEntry) then
    end
  end
end

-- Original source @SeamlessEntryMsgPanel.lua, lines 59-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.SafeHouseHUD.SeamlessEntryMsgPanel][string:ShowMsgHistory]
SeamlessEntryMsgPanel.ShowMsgHistory = function(self)
  MsgPanelHDBase.ShowMsgHistory(self)
  if self.bInOperation then
    self:SetType(0)
  else
    self:SetType(1)
  end
end

return SeamlessEntryMsgPanel
