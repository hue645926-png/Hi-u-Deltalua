-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDTwoBtnItem
-- Debug sources: @SystemSettingHDTwoBtnItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDTwoBtnItem = {}

-- Original source @SystemSettingHDTwoBtnItem.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDTwoBtnItem][string:Ctor]
SystemSettingHDTwoBtnItem.Ctor = function(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
end

-- Original source @SystemSettingHDTwoBtnItem.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDTwoBtnItem][string:OnOpen]
SystemSettingHDTwoBtnItem.OnOpen = function(self)
  self:Super().OnOpen(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self:Event("OnStateChanged", self._OnStateChanged, self)
  self._bReloading = false
end

-- Original source @SystemSettingHDTwoBtnItem.lua, lines 28-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDTwoBtnItem][string:OnShowBegin]
SystemSettingHDTwoBtnItem.OnShowBegin = function(self)
  SystemSettingHDBaseItem.OnShowBegin(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self:_InitConfig()
end

-- Original source @SystemSettingHDTwoBtnItem.lua, lines 37-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDTwoBtnItem][string:_InitConfig]
SystemSettingHDTwoBtnItem.InitConfig = function(self)
  self._bReloading = true
  local bSet = CommonSettingLogicHD.GetDataByID(self.ID)
  local index = 0
  if bSet then
    index = 1
  end
  self:BP_SetSelectedByIndex(index)
  self:BP_NotifyState()
  self._bReloading = false
end

-- Original source @SystemSettingHDTwoBtnItem.lua, lines 49-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDTwoBtnItem][string:_OnStateChanged]
SystemSettingHDTwoBtnItem.OnStateChanged = function(self, index, bExpanded)
  if self._bReloading then
    return
  end
  local bSet = false
  if index == 1 then
    bSet = true
  end
  CommonSettingLogicHD.SetDataByID(self.ID, bSet)
end

-- Original source @SystemSettingHDTwoBtnItem.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDTwoBtnItem][string:OnReloadSetting]
SystemSettingHDTwoBtnItem.OnReloadSetting = function(self)
  self:_InitConfig()
end

return SystemSettingHDTwoBtnItem
