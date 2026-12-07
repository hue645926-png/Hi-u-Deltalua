-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AppSettingUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AppSettingUtil = {}

-- Original source @AppSettingUtil.lua, lines 7-9.
-- First live path: PRIMARY._G[string:AppSettingUtil][string:GetAppSetting]
AppSettingUtil.AppSettingUtil_GetAppSetting = function()
  return AppSettingUtil.AppSettingData
end

-- Original source @AppSettingUtil.lua, lines 12-14.
-- First live path: PRIMARY._G[string:AppSettingUtil][string:GetRegionCode]
AppSettingUtil.AppSettingUtil_GetRegionCode = function()
  return AppSettingUtil.AppSettingData.RegionCode or ""
end

return AppSettingUtil
