-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem
-- Debug sources: @SystemSettingHDMDVItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDMDVItem = {}

-- Original source @SystemSettingHDMDVItem.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:Ctor]
SystemSettingHDMDVItem.Ctor = function(self)
end

-- Original source @SystemSettingHDMDVItem.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:OnOpen]
SystemSettingHDMDVItem.OnOpen = function(self)
  SystemSettingHDZoomratedItem.OnOpen(self)
end

-- Original source @SystemSettingHDMDVItem.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:OnGetDefaultValue]
SystemSettingHDMDVItem.OnGetDefaultValue = function(self)
  return self:_GetDefaultMDV()
end

-- Original source @SystemSettingHDMDVItem.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:OnGetValue]
SystemSettingHDMDVItem.OnGetValue = function(self)
  return self:_GetMDV()
end

-- Original source @SystemSettingHDMDVItem.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:OnSetValue]
SystemSettingHDMDVItem.OnSetValue = function(self, value)
  self:_SetMDV(value)
end

-- Original source @SystemSettingHDMDVItem.lua, lines 34-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:OnGetConstrainData]
SystemSettingHDMDVItem.OnGetConstrainData = function(self)
  return {
    min = self.zoomData.MinMDV,
    max = self.zoomData.MaxMDV,
    decimalPrecision = 2,
    stepSize = 0.1
  }
end

-- Original source @SystemSettingHDMDVItem.lua, lines 45-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:_GetMDV]
SystemSettingHDMDVItem.GetMDV = function(self)
  local raw = InputSettingLogicHD.GetZoomratedMDV(self.mode, self.index, self.bUsingForGamepad)
  return raw
end

-- Original source @SystemSettingHDMDVItem.lua, lines 59-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:_GetDefaultMDV]
SystemSettingHDMDVItem.GetDefaultMDV = function(self)
  local raw = self.zoomData.DefaultMDV
  return raw
end

-- Original source @SystemSettingHDMDVItem.lua, lines 73-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:_SetMDV]
SystemSettingHDMDVItem.SetMDV = function(self, value)
  InputSettingLogicHD.SetZoomratedMDV(self.mode, self.index, value, self.bUsingForGamepad)
end

-- Original source @SystemSettingHDMDVItem.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDMDVItem][string:ReloadSetting]
SystemSettingHDMDVItem.ReloadSetting = function(self)
  self:_InitConfig()
end

return SystemSettingHDMDVItem
