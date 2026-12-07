-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Util.UISimulatorUtil
-- Debug sources: @UISimulatorUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISimulatorUtil = {}

-- Original source @UISimulatorUtil.lua, lines 19-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UISimulatorUtil][string:IsAndroidPlatfrom]
UISimulatorUtil.IsAndroidPlatfrom = function(bStrict)
  if bStrict then
    return PLATFORM_ANDROID
  else
    return PLATFORM_ANDROID or ConfigSimulatorType == UISimulatorUtil.ESimulatorType.Android
  end
end

-- Original source @UISimulatorUtil.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UISimulatorUtil][string:IsOpenHarmonyPlatfrom]
UISimulatorUtil.IsOpenHarmonyPlatfrom = function(bStrict)
  if bStrict then
    return PLATFORM_OPENHARMONY
  else
    return PLATFORM_OPENHARMONY or ConfigSimulatorType == UISimulatorUtil.ESimulatorType.OpenHarmony
  end
end

-- Original source @UISimulatorUtil.lua, lines 35-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UISimulatorUtil][string:IsIOSPlatfrom]
UISimulatorUtil.IsIOSPlatfrom = function(bStrict)
  if bStrict then
    return PLATFORM_IOS
  else
    return PLATFORM_IOS or ConfigSimulatorType == UISimulatorUtil.ESimulatorType.IOS
  end
end

-- Original source @UISimulatorUtil.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UISimulatorUtil][string:IsWindowsPlatfrom]
UISimulatorUtil.IsWindowsPlatfrom = function(bStrict)
  if bStrict then
    return PLATFORM_WINDOWS
  else
    return PLATFORM_WINDOWS or ConfigSimulatorType == UISimulatorUtil.ESimulatorType.Windows
  end
end

-- Original source @UISimulatorUtil.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Util.UISimulatorUtil][string:IsSimulatorEnable]
UISimulatorUtil.IsSimulatorEnable = function()
  return ConfigSimulatorType ~= UISimulatorUtil.ESimulatorType.Windows
end

return UISimulatorUtil
