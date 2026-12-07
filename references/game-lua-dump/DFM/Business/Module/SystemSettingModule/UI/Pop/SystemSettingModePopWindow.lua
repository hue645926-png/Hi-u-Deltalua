-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModePopWindow
-- Debug sources: @SystemSettingModePopWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingModePopWindow = {}

-- Original source @SystemSettingModePopWindow.lua, lines 19-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModePopWindow][string:Ctor]
SystemSettingModePopWindow.Ctor = function(self)
  self._wtSwitchModeItemSOL = self:Wnd("WBP_SetUp_GameMode_Item_SOL", SystemSettingModeSubItem)
  self._wtSwitchModeItemMP = self:Wnd("WBP_SetUp_GameMode_Item_MP", SystemSettingModeSubItem)
  self._wtSwitchModeItemSOL:InitMode(ESwitchMode.SOL)
  self._wtSwitchModeItemMP:InitMode(ESwitchMode.MP)
  self._wtCommonButtonV1S1 = self:Wnd("WBP_CommonButtonV1S1", DFCommonButtonOnly)
  self._wtCommonButtonV1S1:Event("OnClicked", self.OnCommonButtonS1Clicked, self)
  self._wtCommonButtonV1S1:SetMainTitle(CommonConfig.Loc.Confirm)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSettingSwitchModeChanged, self.OnSwitchModeChanged, self)
end

-- Original source @SystemSettingModePopWindow.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModePopWindow][string:OnClose]
SystemSettingModePopWindow.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingModePopWindow.lua, lines 45-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModePopWindow][string:OnSwitchModeChanged]
SystemSettingModePopWindow.OnSwitchModeChanged = function(self)
end

-- Original source @SystemSettingModePopWindow.lua, lines 48-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModePopWindow][string:OnCommonButtonS1Clicked]
SystemSettingModePopWindow.OnCommonButtonS1Clicked = function(self)
  local eSwitchMode = Module.SystemSetting.Field:GetTrySwitchMode()
  Module.GameMode:TrySwitchMode(eSwitchMode)
  Facade.UIManager:CloseUI(self)
end

return SystemSettingModePopWindow
