-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem
-- Debug sources: @SystemSettingHDADSItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDADSItem = {}

-- Original source @SystemSettingHDADSItem.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:Ctor]
SystemSettingHDADSItem.Ctor = function(self)
end

-- Original source @SystemSettingHDADSItem.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:OnOpen]
SystemSettingHDADSItem.OnOpen = function(self)
  SystemSettingHDZoomratedItem.OnOpen(self)
end

-- Original source @SystemSettingHDADSItem.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:OnGetDefaultValue]
SystemSettingHDADSItem.OnGetDefaultValue = function(self)
  return self:_GetDefaultSensitivity()
end

-- Original source @SystemSettingHDADSItem.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:OnGetValue]
SystemSettingHDADSItem.OnGetValue = function(self)
  return self:_GetSensitivity()
end

-- Original source @SystemSettingHDADSItem.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:OnSetValue]
SystemSettingHDADSItem.OnSetValue = function(self, value)
  self:_SetSensitivity(value)
end

-- Original source @SystemSettingHDADSItem.lua, lines 35-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:OnGetConstrainData]
SystemSettingHDADSItem.OnGetConstrainData = function(self)
  return {
    min = _minSlider,
    max = _maxSlider,
    decimalPrecision = 2,
    stepSize = 0.1
  }
end

-- Original source @SystemSettingHDADSItem.lua, lines 46-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_GetSensitivity]
SystemSettingHDADSItem.GetSensitivity = function(self)
  local subIndex = InputSettingLogicHD.GetCurrentADSSubIndex(self.mode, self.bUsingForGamepad)
  local raw = InputSettingLogicHD.GetADSSensitivity(self.mode, self.index, subIndex, self.bUsingForGamepad)
  return raw
end

-- Original source @SystemSettingHDADSItem.lua, lines 64-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_GetDefaultSensitivity]
SystemSettingHDADSItem.GetDefaultSensitivity = function(self)
  local subIndex = InputSettingLogicHD.GetCurrentADSSubIndex(self.mode)
  local raw
  if subIndex == 0 then
    raw = self.zoomData.DefaultADSSensitivity
  elseif subIndex == 1 then
    raw = self.zoomData.DefaultADSSensitivity2
  end
  return raw
end

-- Original source @SystemSettingHDADSItem.lua, lines 84-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_SetSensitivity]
SystemSettingHDADSItem.SetSensitivity = function(self, value)
  local subIndex = InputSettingLogicHD.GetCurrentADSSubIndex(self.mode, self.bUsingForGamepad)
  InputSettingLogicHD.SetADSSensitivity(self.mode, self.index, subIndex, value, self.bUsingForGamepad)
end

-- Original source @SystemSettingHDADSItem.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:ReloadSetting]
SystemSettingHDADSItem.ReloadSetting = function(self)
  self:_InitConfig()
end

return SystemSettingHDADSItem
