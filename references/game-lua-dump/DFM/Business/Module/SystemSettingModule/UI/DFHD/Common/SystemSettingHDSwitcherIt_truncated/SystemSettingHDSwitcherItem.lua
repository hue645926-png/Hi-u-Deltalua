-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>
-- Debug sources: @SystemSettingHDSwitcherItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDSwitcherIt_truncated = {}

-- Original source @SystemSettingHDSwitcherItem.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>][string:Ctor]
SystemSettingHDSwitcherIt_truncated.Ctor = function(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self.evtOnStateChanged = LuaEvent:NewIns("evtOnStateChanged")
  self._CheckBox = self:Wnd("CheckBox_62", UIWidgetBase)
end

-- Original source @SystemSettingHDSwitcherItem.lua, lines 25-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>][string:OnOpen]
SystemSettingHDSwitcherIt_truncated.OnOpen = function(self)
  self:Super().OnOpen(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self:Event("OnStageChanged", self._OnStateChange, self)
end

-- Original source @SystemSettingHDSwitcherItem.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>][string:OnShowBegin]
SystemSettingHDSwitcherIt_truncated.OnShowBegin = function(self)
  SystemSettingHDBaseItem.OnShowBegin(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self:_InitConfig()
end

-- Original source @SystemSettingHDSwitcherItem.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>][string:_InitConfig]
SystemSettingHDSwitcherIt_truncated.InitConfig = function(self)
  local bEnabled = CommonSettingLogicHD.GetDataByID(self.ID)
  self:BP_SetIsEnabled(bEnabled)
  VRamSettingLogicHD.UpdateSwitcherEstimatedVRamUsage(self.ID, bEnabled)
end

-- Original source @SystemSettingHDSwitcherItem.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>][string:_OnStateChange]
SystemSettingHDSwitcherIt_truncated.OnStateChange = function(self, bIsEnabled)
  CommonSettingLogicHD.SetDataByID(self.ID, bIsEnabled)
  VRamSettingLogicHD.UpdateSwitcherEstimatedVRamUsage(self.ID, bIsEnabled)
  self.evtOnStateChanged:Invoke(bIsEnabled)
end

-- Original source @SystemSettingHDSwitcherItem.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>][string:OnReloadSetting]
SystemSettingHDSwitcherIt_truncated.OnReloadSetting = function(self)
  self:_InitConfig()
end

-- Original source @SystemSettingHDSwitcherItem.lua, lines 59-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSwitcherIt<truncated>][string:DisableItem]
SystemSettingHDSwitcherIt_truncated.DisableItem = function(self, bDisable)
  SystemSettingHDBaseItem.DisableItem(self, bDisable)
  if self._CheckBox then
    self._CheckBox:SetIsEnabled(not bDisable)
  end
end

return SystemSettingHDSwitcherIt_truncated
