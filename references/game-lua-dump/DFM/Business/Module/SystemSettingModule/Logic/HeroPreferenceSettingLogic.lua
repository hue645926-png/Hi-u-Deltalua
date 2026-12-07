-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HeroPreferenceSettingLogic
-- Debug sources: @HeroPreferenceSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroPreferenceSettingLogic = {}

-- Original source @HeroPreferenceSettingLogic.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HeroPreferenceSettingLogic][string:ProcessbC302_RushLimitedFourDirs]
HeroPreferenceSettingLogic.ProcessbC302_RushLimitedFourDirs = function(bool)
  if clientHeroPreferenceSetting then
    clientHeroPreferenceSetting.bC302_RushLimitedFourDirs = bool
    clientHeroPreferenceSetting:SaveDataConfig()
  end
end

-- Original source @HeroPreferenceSettingLogic.lua, lines 17-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HeroPreferenceSettingLogic][string:ProcessC402_MissleSensitivity]
HeroPreferenceSettingLogic.ProcessC402_MissleSensitivity = function(InSensitivity)
  if clientHeroPreferenceSetting then
    clientHeroPreferenceSetting.C402_MissleSensitivity = InSensitivity
    clientHeroPreferenceSetting:SaveDataConfig()
  end
end

-- Original source @HeroPreferenceSettingLogic.lua, lines 24-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HeroPreferenceSettingLogic][string:ProcessbC304_RollLimitedFourDirs]
HeroPreferenceSettingLogic.ProcessbC304_RollLimitedFourDirs = function(bool)
  if clientHeroPreferenceSetting then
    clientHeroPreferenceSetting.bC304_RollLimitedFourDirs = bool
    clientHeroPreferenceSetting:SaveDataConfig()
  end
end

-- Original source @HeroPreferenceSettingLogic.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HeroPreferenceSettingLogic][string:ProcessC203_DroneSensitivity]
HeroPreferenceSettingLogic.ProcessC203_DroneSensitivity = function(InSensitivity)
  if clientHeroPreferenceSetting then
    clientHeroPreferenceSetting.C203_DroneSensitivity = InSensitivity
    clientHeroPreferenceSetting:SaveDataConfig()
  end
end

-- Original source @HeroPreferenceSettingLogic.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HeroPreferenceSettingLogic][string:Process_EnableSwipeSlidingTackleJump]
HeroPreferenceSettingLogic.Process_EnableSwipeSlidingTackleJump = function(bool)
  if clientHeroPreferenceSetting then
    clientHeroPreferenceSetting.bEnableSwipeSlidingTackleJump = bool
    clientHeroPreferenceSetting:SaveDataConfig()
  end
end

-- Original source @HeroPreferenceSettingLogic.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HeroPreferenceSettingLogic][string:ProcessSensitivity]
HeroPreferenceSettingLogic.ProcessSensitivity = function(settingName, value)
  if clientHeroPreferenceSetting then
    clientHeroPreferenceSetting[settingName] = value
    clientHeroPreferenceSetting:SaveDataConfig()
  end
end

return HeroPreferenceSettingLogic
