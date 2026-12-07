-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.GCloudSDKModuleFix
-- Debug sources: @GCloudSDKModuleFix.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GCloudSDKModuleFix = {}

-- Original source @GCloudSDKModuleFix.lua, lines 8-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GCloudSDKModuleFix][string:CloseWaterMark]
GCloudSDKModuleFix.CloseWaterMark = function()
  if false then
    local curTime = TimeUtil.GetCurrentTime()
    local enableMaxTime = TimeUtil.GetTimeStame("2025-1-25 0:0:0")
    logerror(string.format("GCloudSDKModuleFix.FixCloseWaterMark cur = %d, max = %d", curTime, enableMaxTime))
    if curTime < enableMaxTime then
      return true
    end
  end
  return false
end

return GCloudSDKModuleFix
