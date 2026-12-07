-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.HeroPreferenceSettingLogicHD
-- Debug sources: @HeroPreferenceSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroPreferenceSettingLogicHD = {}

-- Original source @HeroPreferenceSettingLogicHD.lua, lines 11-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.HeroPreferenceSettingLogicHD][string:Register]
HeroPreferenceSettingLogicHD.Register = function()
  SettingRegLogicHD.BeginRegSection(_heroPreferenceSetting)
  SettingRegLogicHD.RegPassThroughMapping("bC302_RushLimitedFourDirs", "bC302_RushLimitedFourDirs")
  SettingRegLogicHD.RegMobileMapping("bC302_RushLimitedFourDirs", _heroPreferenceSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bC302_RushLimitedFourDirs = value
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("C402_MissleSensitivity", "C402_MissleSensitivity")
  SettingRegLogicHD.RegMobileMapping("C402_MissleSensitivity", _heroPreferenceSettingMobile, function(settingMobileObj, value)
    settingMobileObj.C402_MissleSensitivity = value
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("bC304_RollLimitedFourDirs", "bC304_RollLimitedFourDirs")
  SettingRegLogicHD.RegMobileMapping("bC304_RollLimitedFourDirs", _heroPreferenceSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bC304_RollLimitedFourDirs = value
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("C203_DroneSensitivity", "C203_DroneSensitivity")
  SettingRegLogicHD.RegMobileMapping("C203_DroneSensitivity", _heroPreferenceSettingMobile, function(settingMobileObj, value)
    settingMobileObj.C203_DroneSensitivity = value
  end, nil)
  SettingRegLogicHD.EndRegSection()
end

return HeroPreferenceSettingLogicHD
