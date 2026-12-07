-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.DataStruct.HeroPreferenceMobileStruct.HeroPreferenceMobileTableItem
-- Debug sources: @HeroPreferenceMobileTableItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroPreferenceMobileTableItem = {}

-- Original source @HeroPreferenceMobileTableItem.lua, lines 3-5.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.HeroPreferenceMobileStruct.HeroPreferenceMobileTableItem][string:Ctor]
HeroPreferenceMobileTableItem.Ctor = function(self, data)
  self:InitClientInfo(data)
end

-- Original source @HeroPreferenceMobileTableItem.lua, lines 7-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.HeroPreferenceMobileStruct.HeroPreferenceMobileTableItem][string:InitClientInfo]
HeroPreferenceMobileTableItem.InitClientInfo = function(self, data)
  if data == nil then
    return
  end
  self.SettingName = data.SettingName
  self.HeroID = data.HeroID
  self.DisplayName = data.DisplayName
  self.InputType = data.InputType
  self.IsActive = data.IsActive
  self.Min = data.Min
  self.Max = data.Max
end

return HeroPreferenceMobileTableItem
