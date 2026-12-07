-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @VideoSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoSettingLogicHD = {}

-- Original source @VideoSettingLogicHD.lua, lines 291-302.
-- First live path: PRIMARY.debug.registry[number:885].<upvalue:VerifyDisplayModeSettings>.<upvalue:_IsValidMonitor>
VideoSettingLogicHD.IsValidMonitor = function(monitorID)
  if monitorID == "" then
    return true
  end
  local monitorInfos = UClientVideoSettingHD.GetMonitorInfos()
  for i, monitorInfo in pairs(monitorInfos) do
    if monitorID == monitorInfo.MonitorID then
      return true
    end
  end
  return false
end

-- Original source @VideoSettingLogicHD.lua, lines 689-724.
-- First live path: PRIMARY.debug.registry[number:885].<upvalue:VerifyDisplayModeSettings>
VideoSettingLogicHD.VerifyDisplayModeSettings = function()
  local monitorID = VideoSettingLogicHD.GetSelectedMonitorID()
  local isValidMonitor = _IsValidMonitor(monitorID)
  log("IsValidMonitor", monitorID, isValidMonitor)
  if not isValidMonitor then
    CommonSettingLogicHD.ResetDataByIDImmediately("MonitorID")
  end
  local resolutionIndex = CommonSettingLogicHD.GetDataByID("Resolution")
  local resolution = VideoSettingLogicHD.GetRealResolutionByIndex(resolutionIndex)
  if resolution.X == 0 then
    CommonSettingLogicHD.ResetDataByIDImmediately("Resolution")
  end
  local refreshRate = CommonSettingLogicHD.GetDataByID("RefreshRate")
  local index, bFound = VideoSettingLogicHD.GetRefreshRateOptionIndex(refreshRate)
  if not bFound then
    CommonSettingLogicHD.ResetDataByIDImmediately("RefreshRate")
  end
  local itemsToRefresh = {
    "MonitorID",
    "Resolution",
    "RefreshRate"
  }
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  for _, id in ipairs(itemsToRefresh) do
    local item = curItems[id]
    if not hasdestroy(item) then
      item:ReloadSetting()
    end
    CommonSettingLogicHD.RefreshPrerequisite(id)
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 726-734.
-- First live path: PRIMARY.debug.registry[number:885]
VideoSettingLogicHD.VideoSettingLogicHD = function()
  Timer.DelayCall(0, function()
    UClientVideoSettingHD.ClearCachedDisplayModes()
    VerifyDisplayModeSettings()
  end)
end

-- Original source @VideoSettingLogicHD.lua, lines 1724-1726.
-- First live path: PRIMARY.debug.registry[number:888]
VideoSettingLogicHD.VideoSettingLogicHD__L1724_1726 = function()
  VideoSettingLogicHD.RefreshSyncAndFPS(true, true)
end

-- Original source @VideoSettingLogicHD.lua, lines 2668-2691.
-- First live path: PRIMARY.debug.registry[number:883].<upvalue:callDelegate>[string:callback]
VideoSettingLogicHD.callback = function()
  local gameUserSettings = UGameUserSettings.GetGameUserSettings()
  local curMode = gameUserSettings:GetFullscreenMode()
  local tarMode
  if curMode == EWindowMode.Windowed then
    if UVideoSettingHelper.IsRHIUseDualGPU() then
      tarMode = gameUserSettings:GetPreferredFullscreenMode()
    else
      tarMode = EWindowMode.WindowedFullscreen
    end
  else
    tarMode = EWindowMode.Windowed
  end
  CommonSettingLogicHD.SetDataByIDImmediately("DisplayMode", tarMode)
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  local item = curItems.DisplayMode
  if item then
    item:ReloadSetting()
  end
  VideoSettingLogicHD.RecordRealViewportResolution(true)
  SettingRegLogicHD.FlushPendingSaveObjs()
end

return VideoSettingLogicHD
