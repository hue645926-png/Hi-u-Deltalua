-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD
-- Debug sources: @VideoSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoSettingLogicHD = {}

-- Original source @VideoSettingLogicHD.lua, lines 61-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:VerifySettings].<upvalue:_BuildVideoSettingClampMap>
VideoSettingLogicHD.VerifySettings = function()
  local dataTable = Facade.TableManager:GetTable("VideoSettingClampHD")
  local curBenchmarkLevel = UVideoSettingHelper.GetBenchmarkLevelHD()
  if curBenchmarkLevel < localT.EGraphicsQualityLevelHD_Below then
    curBenchmarkLevel = localT.EGraphicsQualityLevelHD_Mid
  end
  for _, data in pairs(dataTable) do
    local settingID = data.SettingID
    local benchmarkLevel = data.BenchmarkLevel
    if not _videoSettingClampMap[settingID] then
      _videoSettingClampMap[settingID] = {-1, 0}
    end
    local settingData = _videoSettingClampMap[settingID]
    if benchmarkLevel > settingData[1] and curBenchmarkLevel >= benchmarkLevel then
      settingData[1] = benchmarkLevel
      settingData[2] = data.ClampMin
    end
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 82-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegReflectionQualityBatch>.<upvalue:_ReflectionQualityApplyFunc>.<upvalue:_TryClampSettingValue>.<upvalue:_GetVideoSettingClamp>
VideoSettingLogicHD.Register = function(settingID)
  local settingData = _videoSettingClampMap[settingID]
  if settingData and settingData[1] > 0 then
    return settingData[2]
  end
  return nil
end

-- Original source @VideoSettingLogicHD.lua, lines 90-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegReflectionQualityBatch>.<upvalue:_ReflectionQualityApplyFunc>.<upvalue:_TryClampSettingValue>
VideoSettingLogicHD.Register__L90_116 = function(settingID, rawValue)
  local ids = Module.SystemSetting.Field:GetClampedSettingID()
  if UClientVideoSettingHD.IsVideoSettingClampEnabled() then
    local clamp = _GetVideoSettingClamp(settingID)
    if clamp then
      if rawValue < clamp then
        if not ids[settingID] then
          ids[settingID] = true
          Module.SystemSetting.Field:SetClampedSettingID(ids)
          Module.SystemSetting.Config.Event.evtClampedSettingIdChanged:Invoke()
        end
        logwarning("[VideoSettingHD]", "settingID clamped fromto", settingID, rawValue, clamp)
      elseif ids[settingID] then
        ids[settingID] = nil
        Module.SystemSetting.Field:SetClampedSettingID(ids)
        Module.SystemSetting.Config.Event.evtClampedSettingIdChanged:Invoke()
      end
      return math.max(rawValue, clamp)
    end
  end
  if ids[settingID] then
    ids[settingID] = nil
    Module.SystemSetting.Field:SetClampedSettingID(ids)
    Module.SystemSetting.Config.Event.evtClampedSettingIdChanged:Invoke()
  end
  return rawValue
end

-- Original source @VideoSettingLogicHD.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandDisplayMode].<upvalue:FindBestResolution>.<upvalue:IsNearlyEqual>
VideoSettingLogicHD.RecommandDisplayMode = function(a, b)
  return math.abs(a - b) < 0.01
end

-- Original source @VideoSettingLogicHD.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetRayTracingShadows].<upvalue:log>
VideoSettingLogicHD.SetRayTracingShadows = function(...)
  loginfo("[VideoSetting]", ...)
end

-- Original source @VideoSettingLogicHD.lua, lines 126-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegDepthOfFieldADSBatch>.<upvalue:_DepthOfFieldADSApplyFunc>.<upvalue:_BoolToInt>
VideoSettingLogicHD.Register__L126_132 = function(value)
  if value then
    return 1
  else
    return 0
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 135-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ApplyPendingSettings]
VideoSettingLogicHD.ApplyPendingSettings = function()
  CommonSettingLogicHD.ApplyPendingSettings()
  Timer.DelayCall(2, function()
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Shadow.ScrollingCSMC.ForceGlobalRefresh")
  end)
  UClientVideoSettingHD.GCAfterSeveralFrames(GetGameInstance(), 2)
  VideoSettingLogicHD.RecordRealViewportResolution(true)
  local VRamSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.VRamSettingLogicHD")
  VRamSettingLogicHD.InitVRamUsage()
end

-- Original source @VideoSettingLogicHD.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ResetFrame]
VideoSettingLogicHD.ResetFrame = function()
  _displayModesUpdateFrame = 0
end

-- Original source @VideoSettingLogicHD.lua, lines 157-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_ApplyDisplayModesAllInOne]
VideoSettingLogicHD.ApplyDisplayModesAllInOne = function()
  if not UClientSettingHelperHD.IsEditor() then
    if UVideoSettingHelper.GetGFrame() == _displayModesUpdateFrame then
      return
    end
    local displayMode = CommonSettingLogicHD.GetDataByID("DisplayMode")
    local InitialApplying = CommonSettingLogicHD.GetIsInitialApplying()
    if not InitialApplying then
      UGPGameViewportClient.DisableRatioConstrain(GetGameInstance())
    end
    _displayModesUpdateFrame = UVideoSettingHelper.GetGFrame()
    local monitorID = VideoSettingLogicHD.GetSelectedMonitorID()
    if displayMode ~= EWindowMode.Windowed then
      UClientVideoSettingHD.ChangeMonitorByID(monitorID)
    end
    local gameUserSettings = UGameUserSettings.GetGameUserSettings()
    Timer.DelayCall(0, function()
      gameUserSettings:SetFullscreenMode(displayMode)
      gameUserSettings:ApplyResolutionSettings(false)
      Timer.DelayCall(0, function()
        local resolutionIndex = CommonSettingLogicHD.GetDataByID("Resolution")
        local res = VideoSettingLogicHD.GetRealResolutionByIndex(resolutionIndex)
        Timer.DelayCall(0, function()
          gameUserSettings:SetScreenResolution(res)
          UVideoSettingHelper.MarkResolutionForceRefresh()
          gameUserSettings:ApplyResolutionSettings(false)
          if displayMode == EWindowMode.Fullscreen then
            local refreshRate = CommonSettingLogicHD.GetDataByID("RefreshRate")
            if refreshRate == 0 then
              local refreshRateList = VideoSettingLogicHD.GetRefreshRateList()
              if 0 < refreshRateList:Num() then
                refreshRate = refreshRateList[1]
              end
            end
            UClientVideoSettingHD.SetRefreshRate(monitorID, refreshRate)
          end
          if not InitialApplying then
            UGPGameViewportClient.EnableRatioConstrain(GetGameInstance())
          end
          if displayMode == EWindowMode.WindowedFullscreen then
            UVideoSettingHelper.EnableMinimize()
          end
        end)
      end)
    end)
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 226-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:StartConfirmDisplayModes]
VideoSettingLogicHD.StartConfirmDisplayModes = function()
  local oldDisplayModes
  for _, id in ipairs(displayModeIDList) do
    if CommonSettingLogicHD.HasPendingSettingByID(id) then
      oldDisplayModes = {}
      break
    end
  end
  if oldDisplayModes then
    for _, id in ipairs(displayModeIDList) do
      oldDisplayModes[id] = CommonSettingLogicHD.GetDataByIDNoPending(id)
    end
    Module.SystemSetting.Field:SetOldDisplayModes(oldDisplayModes)
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 245-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:EndConfirmDisplayModes]
VideoSettingLogicHD.EndConfirmDisplayModes = function()
  local oldDisplayModes = Module.SystemSetting.Field:GetOldDisplayModes()
  if oldDisplayModes then
    Module.SystemSetting.Field:SetOldDisplayModes(nil)
    local text = Module.SystemSetting.Config.Loc.HDSetting.DisplayModesChangeTxt
    local noticeText = Module.SystemSetting.Config.Loc.HDSetting.DisplayModesCountDownTxt
    local confirmText = Module.SystemSetting.Config.Loc.HDSetting.DisplayModesReserveTxt
    local cancelText = Module.SystemSetting.Config.Loc.HDSetting.DisplayModesRecoverTxt
    local duration = 15
    
    local function confirmHandle()
    end
    
    local function cancelHandle()
      local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
      for _, id in ipairs(displayModeIDList) do
        local value = oldDisplayModes[id]
        CommonSettingLogicHD.SetDataByID(id, value)
        local item = curItems[id]
        if not hasdestroy(item) then
          item:ReloadSetting()
        end
      end
      VideoSettingLogicHD.ApplyPendingSettings()
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDDCountDownConfirmWindow, nil, self, text, noticeText, confirmHandle, cancelHandle, cancelText, confirmText, duration)
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegMonitorIDBatch>.<upvalue:_MonitorIDGetter>
VideoSettingLogicHD.Register__L304_306 = function(settingObj, key)
  return settingObj[key]
end

-- Original source @VideoSettingLogicHD.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegMonitorIDBatch>.<upvalue:_MonitorIDResetter>
VideoSettingLogicHD.Register__L312_314 = function(settingObj, key, value)
  settingObj[key] = ""
end

-- Original source @VideoSettingLogicHD.lua, lines 320-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegMonitorIDBatch>
VideoSettingLogicHD.Register__L320_325 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _MonitorIDGetter, _MonitorIDSetter, _MonitorIDApplyFunc)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _MonitorIDResetter)
  SettingRegLogicHD.RegDefaultValue(id, "")
end

-- Original source @VideoSettingLogicHD.lua, lines 327-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetMonitorIDOptions]
VideoSettingLogicHD.GetMonitorIDOptions = function()
  local monitorInfos = UClientVideoSettingHD.GetMonitorInfos()
  local options = {}
  for i, monitorInfo in pairs(monitorInfos) do
    table.insert(options, string.format("%s %d", monitorInfo.MonitorName, i + 1))
  end
  return options
end

-- Original source @VideoSettingLogicHD.lua, lines 340-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetSelectedMonitorID]
VideoSettingLogicHD.GetSelectedMonitorID = function()
  local monitorID = CommonSettingLogicHD.GetDataByID("MonitorID")
  if monitorID == "" or monitorID == -1 then
    local monitorInfos = UClientVideoSettingHD.GetMonitorInfos()
    if monitorInfos[1] then
      monitorID = monitorInfos[1].MonitorID
    else
      monitorID = ""
    end
  end
  return monitorID
end

-- Original source @VideoSettingLogicHD.lua, lines 353-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetMonitorIndexByID]
VideoSettingLogicHD.GetMonitorIndexByID = function(monitorID)
  local monitorInfos = UClientVideoSettingHD.GetMonitorInfos()
  for i, monitorInfo in pairs(monitorInfos) do
    if monitorID == monitorInfo.MonitorID then
      return i
    end
  end
  return 0
end

-- Original source @VideoSettingLogicHD.lua, lines 363-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetMonitorIDByIndex]
VideoSettingLogicHD.GetMonitorIDByIndex = function(index)
  local monitorInfos = UClientVideoSettingHD.GetMonitorInfos()
  local monitorInfo = monitorInfos[index + 1]
  monitorInfo = monitorInfo or monitorInfos[1]
  return monitorInfo.MonitorID
end

-- Original source @VideoSettingLogicHD.lua, lines 380-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegAdapterIDBatch>.<upvalue:_AdapterIDResetter>
VideoSettingLogicHD.Register__L380_383 = function(settingObj, key, value)
  settingObj[key] = -1
end

-- Original source @VideoSettingLogicHD.lua, lines 389-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegAdapterIDBatch>
VideoSettingLogicHD.Register__L389_393 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _AdapterIDGetter, _AdapterIDSetter, _AdapterIDApplyFunc)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _AdapterIDResetter)
end

-- Original source @VideoSettingLogicHD.lua, lines 398-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetAdatperInfos]
VideoSettingLogicHD.GetAdatperInfos = function()
  if not cachedAdapterInfos then
    cachedAdapterInfos = UClientVideoSettingHD.GetAdapterInfos()
  end
  return cachedAdapterInfos
end

-- Original source @VideoSettingLogicHD.lua, lines 405-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetAdapterOptions]
VideoSettingLogicHD.GetAdapterOptions = function()
  if cachedAdapterOptions == nil then
    cachedAdapterOptions = {}
    local options = CommonSettingLogicHD.GetDropDownOptionsByID("AdapterID")
    table.insert(cachedAdapterOptions, options[1])
    local adapterInfos = VideoSettingLogicHD.GetAdatperInfos()
    for _, adapterInfo in pairs(adapterInfos) do
      table.insert(cachedAdapterOptions, adapterInfo.AdapterName)
    end
  end
  return cachedAdapterOptions
end

-- Original source @VideoSettingLogicHD.lua, lines 421-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:AdapterOptionIndexToID]
VideoSettingLogicHD.AdapterOptionIndexToID = function(index)
  if index == 0 then
    return -1
  else
    local optionName = tostring(cachedAdapterOptions[index + 1])
    for _, adapterInfo in pairs(VideoSettingLogicHD.GetAdatperInfos()) do
      if adapterInfo.AdapterName == optionName then
        return adapterInfo.AdapterID
      end
    end
  end
  return -1
end

-- Original source @VideoSettingLogicHD.lua, lines 435-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:AdapterIDToOptionIndex]
VideoSettingLogicHD.AdapterIDToOptionIndex = function(id)
  if id == -1 then
    return 0
  else
    local adapterName = ""
    for _, adapterInfo in pairs(VideoSettingLogicHD.GetAdatperInfos()) do
      if adapterInfo.AdapterID == id then
        adapterName = adapterInfo.AdapterName
        break
      end
    end
    for index, option in pairs(VideoSettingLogicHD.GetAdapterOptions()) do
      if adapterName == tostring(option) then
        return index - 1
      end
    end
  end
  return 0
end

-- Original source @VideoSettingLogicHD.lua, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetAutoAdapterID]
VideoSettingLogicHD.GetAutoAdapterID = function()
  return 0
end

-- Original source @VideoSettingLogicHD.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegDisplayModeBatch>.<upvalue:_DisplayModeApplyFunc>
VideoSettingLogicHD.Register__L474_476 = function(settingObj, key, value)
  _ApplyDisplayModesAllInOne()
end

-- Original source @VideoSettingLogicHD.lua, lines 478-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegDisplayModeBatch>
VideoSettingLogicHD.Register__L478_482 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _DisplayModeApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 486-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetResolutionOptions].<upvalue:_GetCurrentDisplayModes>
VideoSettingLogicHD.GetResolutionOptions = function()
  local adapterID = VideoSettingLogicHD.GetAutoAdapterID()
  local monitorID = VideoSettingLogicHD.GetSelectedMonitorID()
  local displayModes = UClientVideoSettingHD.GetDisplayModes(adapterID, monitorID)
  return displayModes
end

-- Original source @VideoSettingLogicHD.lua, lines 493-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetResolutionOptions]
VideoSettingLogicHD.GetResolutionOptions__L493_503 = function()
  local displayModes = _GetCurrentDisplayModes()
  local resolutionList = UClientVideoSettingHD.GetPureResolutionList(displayModes)
  local options = {}
  local configOptions = CommonSettingLogicHD.GetDropDownOptionsByID("Resolution")
  table.insert(options, configOptions[1])
  for _, resolution in pairs(resolutionList) do
    table.insert(options, string.format("%dx%d", resolution.X, resolution.Y))
  end
  return options
end

-- Original source @VideoSettingLogicHD.lua, lines 505-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetScreenResolution]
VideoSettingLogicHD.SetScreenResolution = function(res)
  if CommonSettingLogicHD.GetDataByID("DisplayMode") == EWindowMode.Fullscreen then
  end
  UGameUserSettings.GetGameUserSettings():SetScreenResolution(res)
  UGameUserSettings.GetGameUserSettings():ApplyResolutionSettings(false)
end

-- Original source @VideoSettingLogicHD.lua, lines 513-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRealResolutionByIndex]
VideoSettingLogicHD.GetRealResolutionByIndex = function(index)
  local newRes = FIntPoint()
  if index == 0 then
    newRes = UClientVideoSettingHD.GetAutoResolution(CommonSettingLogicHD.GetDataByID("AdapterID"), VideoSettingLogicHD.GetSelectedMonitorID(), CommonSettingLogicHD.GetDataByID("DisplayMode"))
  else
    local displayModes = _GetCurrentDisplayModes()
    local resolutionList = UClientVideoSettingHD.GetPureResolutionList(displayModes)
    if 0 < resolutionList:Num() then
      local resolution = resolutionList[index]
      if resolution then
        newRes.X = resolution.X
        newRes.Y = resolution.Y
      end
    end
  end
  return newRes
end

-- Original source @VideoSettingLogicHD.lua, lines 539-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ForceReloadResolution]
VideoSettingLogicHD.ForceReloadResolution = function()
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  local item = curItems.Resolution
  if not hasdestroy(item) then
    item:ReloadSetting()
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 548-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegResolutionBatch>.<upvalue:_ResolutionGetter>
VideoSettingLogicHD.Register__L548_566 = function(settingObj, key, value)
  local index = settingObj[key]
  if index ~= 0 then
    local X = settingObj.ResolutionX
    local Y = settingObj.ResolutionY
    if X ~= 0 and Y ~= 0 then
      local displayModes = _GetCurrentDisplayModes()
      local resolutionList = UClientVideoSettingHD.GetPureResolutionList(displayModes)
      for i, resolution in pairs(resolutionList) do
        if X == resolution.X and Y == resolution.Y then
          return i + 1
        end
      end
    end
  end
  return index
end

-- Original source @VideoSettingLogicHD.lua, lines 568-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegResolutionBatch>.<upvalue:_ResolutionSetter>
VideoSettingLogicHD.Register__L568_574 = function(settingObj, key, value)
  settingObj[key] = value
  local res = VideoSettingLogicHD.GetRealResolutionByIndex(value)
  settingObj.ResolutionX = res.X
  settingObj.ResolutionY = res.Y
end

-- Original source @VideoSettingLogicHD.lua, lines 580-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegResolutionBatch>
VideoSettingLogicHD.Register__L580_583 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _ResolutionGetter, _ResolutionSetter, _ResolutionApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 587-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRefreshRateList]
VideoSettingLogicHD.GetRefreshRateList = function()
  local resolutionIndex = CommonSettingLogicHD.GetDataByID("Resolution")
  local resolution = VideoSettingLogicHD.GetRealResolutionByIndex(resolutionIndex)
  local displayModes = _GetCurrentDisplayModes()
  local refreshRateList = UClientVideoSettingHD.GetSupportedRefreshRateList(displayModes, resolution.X, resolution.Y)
  return refreshRateList
end

-- Original source @VideoSettingLogicHD.lua, lines 597-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ForceReloadRefreshRate]
VideoSettingLogicHD.ForceReloadRefreshRate = function()
  local curRate = CommonSettingLogicHD.GetDataByID("RefreshRate")
  if curRate ~= 0 then
    local supported = false
    local refreshRateList = _GetRefreshRateList()
    for _, rate in pairs(refreshRateList) do
      if rate == curRate then
        supported = true
        break
      end
    end
    if not supported then
      curRate = 0
      CommonSettingLogicHD.SetDataByID("RefreshRate", curRate)
    end
  end
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  local item = curItems.RefreshRate
  if not hasdestroy(item) then
    item:ReloadSetting()
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 623-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRefreshRateOptions]
VideoSettingLogicHD.GetRefreshRateOptions = function()
  local refreshRateList = _GetRefreshRateList()
  local options = {}
  local configOptions = CommonSettingLogicHD.GetDropDownOptionsByID("RefreshRate")
  table.insert(options, configOptions[1])
  for _, rate in pairs(refreshRateList) do
    table.insert(options, tostring(rate))
  end
  return options
end

-- Original source @VideoSettingLogicHD.lua, lines 634-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRefreshRateByIndex]
VideoSettingLogicHD.GetRefreshRateByIndex = function(index)
  local refreshRateList = _GetRefreshRateList()
  local refreshRate = 0
  if 0 < refreshRateList:Num() then
    if index == 0 then
      refreshRate = refreshRateList[1]
    else
      refreshRate = refreshRateList[index]
    end
  end
  return refreshRate
end

-- Original source @VideoSettingLogicHD.lua, lines 648-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRefreshRateOptionIndex]
VideoSettingLogicHD.GetRefreshRateOptionIndex = function(refreshRate)
  if refreshRate == 0 then
    return 0, true
  end
  local refreshRateList = _GetRefreshRateList()
  local index = 0
  local bFound = false
  for i, rate in pairs(refreshRateList) do
    if rate == refreshRate then
      index = i + 1
      bFound = true
      break
    end
  end
  return index, bFound
end

-- Original source @VideoSettingLogicHD.lua, lines 673-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRefreshRateBatch>.<upvalue:_RefreshRateResetter>
VideoSettingLogicHD.Register__L673_675 = function(settingObj, key, value)
  settingObj[key] = 0
end

-- Original source @VideoSettingLogicHD.lua, lines 681-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRefreshRateBatch>
VideoSettingLogicHD.Register__L681_685 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _RefreshRateGetter, _RefreshRateSetter, _RefreshRateApplyFunc)
  SettingRegLogicHD.RegResetMapping(id, settingObj, key, _RefreshRateResetter)
end

-- Original source @VideoSettingLogicHD.lua, lines 790-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetAntiAliasingMethod]
VideoSettingLogicHD.SetAntiAliasingMethod = function(method)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  local PfLevel = CommonSettingLogicHD.GetPfLevel("AntiAliasingMethod", method)
  UAdvancedVideoSetting:SetParamGroupQuality("AAMethod", method)
end

-- Original source @VideoSettingLogicHD.lua, lines 801-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_AntiAliasingMethodApplyFunc]
VideoSettingLogicHD.AntiAliasingMethodApplyFunc = function(settingObj, key, value)
  local DFHD_SUPERRES_VALUE = VideoSettingLogicHD.DFHD_SUPERRES_VALUE
  if CommonSettingLogicHD.GetDataByID("SuperResolutionMethod") ~= DFHD_SUPERRES_VALUE.None then
    return
  end
  local method = value
  VideoSettingLogicHD.SetAntiAliasingMethod(method)
end

-- Original source @VideoSettingLogicHD.lua, lines 812-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegAnitAliasingMethodBatch>
VideoSettingLogicHD.Register__L812_817 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _AntiAliasingMethodApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 831-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegViewportRatioBatch>.<upvalue:_ViewportRatioSetter>
VideoSettingLogicHD.Register__L831_836 = function(settingObj, key, value)
  settingObj[key] = value
  local ratio = ViewportRatioList[value + 1]
  settingObj.ViewportRatioValue.X = ratio[1]
  settingObj.ViewportRatioValue.Y = ratio[2]
end

-- Original source @VideoSettingLogicHD.lua, lines 838-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegViewportRatioBatch>.<upvalue:_ViewportRatioApplyFunc>
VideoSettingLogicHD.Register__L838_840 = function(settingObj, key, value)
  UGPGameViewportClient.SetViewportRatio(GetGameInstance(), settingObj.ViewportRatioValue)
end

-- Original source @VideoSettingLogicHD.lua, lines 842-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegViewportRatioBatch>
VideoSettingLogicHD.Register__L842_847 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegSetMapping(id, settingObj, key, _ViewportRatioSetter)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ViewportRatioApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 849-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Init].<upvalue:_ApplyViewportRatioRange>
VideoSettingLogicHD.Init = function()
  local min = ViewportRatioList[2]
  local max = ViewportRatioList[#ViewportRatioList]
  local minRatio = FIntPoint()
  local maxRatio = FIntPoint()
  minRatio.X = min[1]
  minRatio.Y = min[2]
  maxRatio.X = max[1]
  maxRatio.Y = max[2]
  UGPGameViewportClient.SetViewportRatioRange(GetGameInstance(), minRatio, maxRatio)
end

-- Original source @VideoSettingLogicHD.lua, lines 863-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:IsRayTracingSupported]
VideoSettingLogicHD.IsRayTracingSupported = function()
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return false
  end
  return UAdvancedVideoSetting:IsRayTracingSupported()
end

-- Original source @VideoSettingLogicHD.lua, lines 873-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:IsInRayTracingWhitelist]
VideoSettingLogicHD.IsInRayTracingWhitelist = function()
  local whitelist = {
    "nvidia geforce rtx 4090",
    "nvidia geforce rtx 4090 d",
    "nvidia geforce rtx 4090 laptop gpu"
  }
  local SystemInfoHD = UVideoSettingHelper.GetSystemInfoHD()
  local gpuBrand = string.lower(SystemInfoHD.GPUBrand)
  for _, brand in ipairs(whitelist) do
    if brand == gpuBrand then
      return true
    end
  end
  return false
end

-- Original source @VideoSettingLogicHD.lua, lines 889-895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRayTracingEnabledBatch>.<upvalue:_RayTracingEnabledGetter>
VideoSettingLogicHD.Register__L889_895 = function(settingObj, _, _)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return false
  end
  return UAdvancedVideoSetting:IsRayTracingSupported() and UAdvancedVideoSetting:IsRayTracingEnabled()
end

-- Original source @VideoSettingLogicHD.lua, lines 897-903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRayTracingEnabledBatch>.<upvalue:_RayTracingEnabledSetter>
VideoSettingLogicHD.Register__L897_903 = function(settingObj, _, value)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetRayTracingEnable(value)
end

-- Original source @VideoSettingLogicHD.lua, lines 905-911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRayTracingEnabledBatch>.<upvalue:_RayTracingEnabledApplyFunc>
VideoSettingLogicHD.Register__L905_911 = function(settingObj, key, value)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetRayTracingEnable(value)
end

-- Original source @VideoSettingLogicHD.lua, lines 913-918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRayTracingEnabledBatch>
VideoSettingLogicHD.Register__L913_918 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegGetMapping(id, settingObj, key, _RayTracingEnabledGetter)
  SettingRegLogicHD.RegSetMapping(id, settingObj, key, _RayTracingEnabledSetter)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _RayTracingEnabledApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 925-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetRayTracingQuality]
VideoSettingLogicHD.SetRayTracingQuality = function(quality)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.RayTracing.EnableInGame")
end

-- Original source @VideoSettingLogicHD.lua, lines 942-948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetRayTracingGlobalIllumination]
VideoSettingLogicHD.SetRayTracingGlobalIllumination = function(enable)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("RayTracingGI", enable)
end

-- Original source @VideoSettingLogicHD.lua, lines 962-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetRayTracingReflections]
VideoSettingLogicHD.SetRayTracingReflections = function(enable)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("RayTracingReflection", enable)
end

-- Original source @VideoSettingLogicHD.lua, lines 970-973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRayTracingReflectionsBatch>.<upvalue:_RayTracingReflectionsApplyFunc>
VideoSettingLogicHD.Register__L970_973 = function(settingObj, key, value)
  local enable = value
  VideoSettingLogicHD.SetRayTracingReflections(enable)
end

-- Original source @VideoSettingLogicHD.lua, lines 975-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRayTracingReflectionsBatch>
VideoSettingLogicHD.Register__L975_980 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _RayTracingReflectionsApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 982-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetRayTracingShadows]
VideoSettingLogicHD.SetRayTracingShadows__L982_988 = function(enable)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("RayTracingShadow", enable)
end

-- Original source @VideoSettingLogicHD.lua, lines 1002-1008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetRayTracingAmbientOcclusion]
VideoSettingLogicHD.SetRayTracingAmbientOcclusion = function(enable)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("RayTracingAO", enable)
end

-- Original source @VideoSettingLogicHD.lua, lines 1023-1029.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:IsGPUCrashDebuggingRealEnabled]
VideoSettingLogicHD.IsGPUCrashDebuggingRealEnabled = function()
  if isinvalid(_videoSetting) then
    log("Error : UClientVideoSettingHD is not valid")
    return false
  end
  return _videoSetting:IsGPUCrashDebuggingRealEnabled()
end

-- Original source @VideoSettingLogicHD.lua, lines 1031-1037.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetGPUCrashDebuggingEnable]
VideoSettingLogicHD.SetGPUCrashDebuggingEnable = function(enable)
  if isinvalid(_videoSetting) then
    log("Error : UClientVideoSettingHD is not valid")
    return
  end
  _videoSetting:SetGPUCrashDebuggingEnable(enable)
end

-- Original source @VideoSettingLogicHD.lua, lines 1040-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:IsLowMemoryModeSupported]
VideoSettingLogicHD.IsLowMemoryModeSupported = function()
  if isinvalid(localT.ULowMemoryQualityManager) then
    log("Error : localT.ULowMemoryQualityManager is not valid")
    return false
  end
  return localT.ULowMemoryQualityManager:CanOpenLowMemoryMode()
end

-- Original source @VideoSettingLogicHD.lua, lines 1048-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRecommandGraphicsQuality].<upvalue:localT>[string:_LowMemoryModeGetter]
VideoSettingLogicHD.GetRecommandGraphicsQuality_LowMemoryModeGetter = function(settingObj, key, _)
  return settingObj[key]
end

-- Original source @VideoSettingLogicHD.lua, lines 1052-1054.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRecommandGraphicsQuality].<upvalue:localT>[string:_LowMemoryModeSetter]
VideoSettingLogicHD.GetRecommandGraphicsQuality_LowMemoryModeSetter = function(settingObj, key, value)
  settingObj[key] = value
end

-- Original source @VideoSettingLogicHD.lua, lines 1056-1091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRecommandGraphicsQuality].<upvalue:localT>[string:_LowMemoryModeApplyFunc]
VideoSettingLogicHD.GetRecommandGraphicsQuality_LowMemoryModeApplyFunc = function(settingObj, key, value)
  if isinvalid(localT.ULowMemoryQualityManager) then
    log("Error : localT.ULowMemoryQualityManager is not valid")
    return
  end
  if not VideoSettingLogicHD.IsLowMemoryModeSupported() then
    log("IsLowMemoryModeSupported is not ")
    return
  end
  local InitialApplying = CommonSettingLogicHD.GetIsInitialApplying()
  if InitialApplying == false then
    if value then
      localT.ULowMemoryQualityManager:SetLowMemoryMode(1)
    else
      localT.ULowMemoryQualityManager:SetLowMemoryMode(0)
    end
    if value then
      if isinvalid(localT.ULowMemoryQualityManager) then
        log("Error : localT.ULowMemoryQualityManager is not valid")
        return
      end
      localT.ULowMemoryQualityManager:ExecuteAllLowMemoryConsoleCommand(true)
    else
      localT.ULowMemoryQualityManager:ExecuteAllLowMemoryConsoleCommand(false)
    end
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 1094-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRecommandGraphicsQuality].<upvalue:localT>[string:_RegLowMemoryModeBatch]
VideoSettingLogicHD.GetRecommandGraphicsQuality_RegLowMemoryModeBatch = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, localT._LowMemoryModeGetter, localT._LowMemoryModeSetter, localT._LowMemoryModeApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1110-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetMotionBlurQuality]
VideoSettingLogicHD.SetMotionBlurQuality = function(quality)
  quality = math.clamp(quality, 0, 4)
end

-- Original source @VideoSettingLogicHD.lua, lines 1127-1141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetSelectiveMotionBlurMode]
VideoSettingLogicHD.SetSelectiveMotionBlurMode = function()
  local worldMotionBlur = _videoSetting.bWorldMotionBlur
  local weaponMotionBlur = _videoSetting.bWeaponMotionBlur
  local mode = 0
  if worldMotionBlur then
    mode = mode + 2
  end
  if weaponMotionBlur then
    mode = mode + 1
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("r.MotionBlur.SelectiveMode %d", mode))
end

-- Original source @VideoSettingLogicHD.lua, lines 1143-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegWeaponMotionBlurBatch>.<upvalue:_SelectiveMotionBlurApplyFunc>
VideoSettingLogicHD.Register__L1143_1146 = function(settingObj, key, value)
  local quality = value
  VideoSettingLogicHD.SetSelectiveMotionBlurMode()
end

-- Original source @VideoSettingLogicHD.lua, lines 1148-1152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegWeaponMotionBlurBatch>
VideoSettingLogicHD.Register__L1148_1152 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _SelectiveMotionBlurApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1161-1169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetReflectionQuality]
VideoSettingLogicHD.SetReflectionQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality Reflection %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1171-1175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegReflectionQualityBatch>.<upvalue:_ReflectionQualityApplyFunc>
VideoSettingLogicHD.Register__L1171_1175 = function(settingObj, key, value)
  value = _TryClampSettingValue("ReflectionQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetReflectionQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1177-1181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegReflectionQualityBatch>
VideoSettingLogicHD.Register__L1177_1181 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ReflectionQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1185-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetTextureFilteringQuality]
VideoSettingLogicHD.SetTextureFilteringQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality TextureFilteringQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1195-1199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegTextureFilteringQualityBatch>.<upvalue:_TextureFilteringQualityApplyFunc>
VideoSettingLogicHD.Register__L1195_1199 = function(settingObj, key, value)
  value = _TryClampSettingValue("TextureFilteringQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetTextureFilteringQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1201-1205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegTextureFilteringQualityBatch>
VideoSettingLogicHD.Register__L1201_1205 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _TextureFilteringQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1208-1216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetAmbientOcclusionQuality]
VideoSettingLogicHD.SetAmbientOcclusionQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality AmbientOcclusionQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1218-1222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegAmbientOcclusionQualityBatch>.<upvalue:_AmbientOcclusionQualityApplyFunc>
VideoSettingLogicHD.Register__L1218_1222 = function(settingObj, key, value)
  value = _TryClampSettingValue("AmbientOcclusionQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetAmbientOcclusionQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1224-1228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegAmbientOcclusionQualityBatch>
VideoSettingLogicHD.Register__L1224_1228 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _AmbientOcclusionQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1231-1239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetParticleQuality]
VideoSettingLogicHD.SetParticleQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality ParticleQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1241-1245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegParticleQualityBatch>.<upvalue:_ParticleQualityApplyFunc>
VideoSettingLogicHD.Register__L1241_1245 = function(settingObj, key, value)
  value = _TryClampSettingValue("ParticleQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetParticleQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1247-1251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegParticleQualityBatch>
VideoSettingLogicHD.Register__L1247_1251 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ParticleQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1254-1262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetDistortionQuality]
VideoSettingLogicHD.SetDistortionQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality DistortionQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1264-1268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegDistortionQualityBatch>.<upvalue:_DistortionQualityApplyFunc>
VideoSettingLogicHD.Register__L1264_1268 = function(settingObj, key, value)
  value = _TryClampSettingValue("DistortionQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetDistortionQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1270-1274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegDistortionQualityBatch>
VideoSettingLogicHD.Register__L1270_1274 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _DistortionQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1277-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetShadingQuality]
VideoSettingLogicHD.SetShadingQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality ShadingQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1287-1291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegShadingQualityBatch>.<upvalue:_ShadingQualityApplyFunc>
VideoSettingLogicHD.Register__L1287_1291 = function(settingObj, key, value)
  value = _TryClampSettingValue("ShadingQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetShadingQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1293-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegShadingQualityBatch>
VideoSettingLogicHD.Register__L1293_1297 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ShadingQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1300-1308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetTextureQuality]
VideoSettingLogicHD.SetTextureQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality TextureQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1310-1314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegTextureQualityBatch>.<upvalue:_TextureQualityApplyFunc>
VideoSettingLogicHD.Register__L1310_1314 = function(settingObj, key, value)
  value = _TryClampSettingValue("TextureQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetTextureQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1316-1320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegTextureQualityBatch>
VideoSettingLogicHD.Register__L1316_1320 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _TextureQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1323-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetStreamingQuality]
VideoSettingLogicHD.SetStreamingQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality StreamingQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1333-1337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegStreamingQualityBatch>.<upvalue:_StreamingQualityApplyFunc>
VideoSettingLogicHD.Register__L1333_1337 = function(settingObj, key, value)
  value = _TryClampSettingValue("StreamingQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetStreamingQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1339-1343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegStreamingQualityBatch>
VideoSettingLogicHD.Register__L1339_1343 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _StreamingQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1346-1354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetShadowQuality]
VideoSettingLogicHD.SetShadowQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality ShadowQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1356-1360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegShadowQualityBatch>.<upvalue:_ShadowQualityApplyFunc>
VideoSettingLogicHD.Register__L1356_1360 = function(settingObj, key, value)
  value = _TryClampSettingValue("ShadowQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetShadowQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1362-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegShadowQualityBatch>
VideoSettingLogicHD.Register__L1362_1366 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ShadowQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1369-1383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetShadowMapResolution]
VideoSettingLogicHD.SetShadowMapResolution = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality ShadowMapResolution %d", quality))
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("r.Shadow.ScrollingCSMC.ForceGlobalRefresh"))
end

-- Original source @VideoSettingLogicHD.lua, lines 1385-1389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegShadowMapResolutionBatch>.<upvalue:_ShadowMapResolutionApplyFunc>
VideoSettingLogicHD.Register__L1385_1389 = function(settingObj, key, value)
  value = _TryClampSettingValue("ShadowMapResolution", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetShadowMapResolution(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1391-1395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegShadowMapResolutionBatch>
VideoSettingLogicHD.Register__L1391_1395 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ShadowMapResolutionApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1398-1406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetPostProcessQuality]
VideoSettingLogicHD.SetPostProcessQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality PostProcessQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1408-1412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegPostProcessQualityBatch>.<upvalue:_PostProcessQualityApplyFunc>
VideoSettingLogicHD.Register__L1408_1412 = function(settingObj, key, value)
  value = _TryClampSettingValue("PostProcessQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetPostProcessQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1414-1418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegPostProcessQualityBatch>
VideoSettingLogicHD.Register__L1414_1418 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _PostProcessQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1421-1429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetFoliageQuality]
VideoSettingLogicHD.SetFoliageQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality FoliageQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1443-1451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetAnimationQuality]
VideoSettingLogicHD.SetAnimationQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality AnimationQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1453-1457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegAnimationQualityBatch>.<upvalue:_AnimationQualityApplyFunc>
VideoSettingLogicHD.Register__L1453_1457 = function(settingObj, key, value)
  value = _TryClampSettingValue("AnimationQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetAnimationQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1459-1463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegAnimationQualityBatch>
VideoSettingLogicHD.Register__L1459_1463 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _AnimationQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1466-1474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetSceneDetailLevel]
VideoSettingLogicHD.SetSceneDetailLevel = function(level)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality SceneDetailLevel %d", level))
end

-- Original source @VideoSettingLogicHD.lua, lines 1476-1480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegSceneDetailLevelBatch>.<upvalue:_SceneDetailLevelApplyFunc>
VideoSettingLogicHD.Register__L1476_1480 = function(settingObj, key, value)
  value = _TryClampSettingValue("SceneDetailLevel", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetSceneDetailLevel(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1482-1486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegSceneDetailLevelBatch>
VideoSettingLogicHD.Register__L1482_1486 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _SceneDetailLevelApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1489-1497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetViewDistanceLevel]
VideoSettingLogicHD.SetViewDistanceLevel = function(level)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality ViewDistanceLevel %d", level))
end

-- Original source @VideoSettingLogicHD.lua, lines 1499-1503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegViewDistanceLevelBatch>.<upvalue:_ViewDistanceLevelApplyFunc>
VideoSettingLogicHD.Register__L1499_1503 = function(settingObj, key, value)
  value = _TryClampSettingValue("ViewDistanceLevel", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetViewDistanceLevel(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1505-1509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegViewDistanceLevelBatch>
VideoSettingLogicHD.Register__L1505_1509 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _ViewDistanceLevelApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1512-1515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_ArtStyleApplyFunc]
VideoSettingLogicHD.ArtStyleApplyFunc = function(settingObj, key, value)
end

-- Original source @VideoSettingLogicHD.lua, lines 1517-1521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegArtStyleBatch>
VideoSettingLogicHD.Register__L1517_1521 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, VideoSettingLogicHD._ArtStyleApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1524-1538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetDepthOfFieldADS]
VideoSettingLogicHD.SetDepthOfFieldADS = function(level)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality DepthOfFieldADS %d", level))
end

-- Original source @VideoSettingLogicHD.lua, lines 1540-1543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegDepthOfFieldADSBatch>.<upvalue:_DepthOfFieldADSApplyFunc>
VideoSettingLogicHD.Register__L1540_1543 = function(settingObj, key, value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, _BoolToInt(value))
  VideoSettingLogicHD.SetDepthOfFieldADS(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1545-1549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegDepthOfFieldADSBatch>
VideoSettingLogicHD.Register__L1545_1549 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _DepthOfFieldADSApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1553-1569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegBrightnessBatch>.<upvalue:_BrightnessApplyFunc>.<upvalue:ConvertGamma>
VideoSettingLogicHD.Register__L1553_1569 = function(Percent)
  local alpha = (Percent - 50) / 50
  local minBrightness = 0.357
  local maxBrightness = 2
  local rate = 1
  if 0 <= alpha then
    rate = UKismetMathLibrary.MapRangeClamped(alpha, 0, 1, 1, 1 / maxBrightness)
  else
    rate = UKismetMathLibrary.MapRangeClamped(alpha, -1, 0, 1 / minBrightness, 1)
  end
  return 1.0 / rate * 2.2
end

-- Original source @VideoSettingLogicHD.lua, lines 1571-1573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_JumpToBrightness>
VideoSettingLogicHD.Register__L1571_1573 = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.BrightnessSettingHDPanel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1575-1577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegBrightnessBatch>.<upvalue:_BrightnessApplyFunc>
VideoSettingLogicHD.Register__L1575_1577 = function(settingObj, key, value)
  UClientVideoSettingHD.SetGamma(GetGameInstance(), ConvertGamma(value))
end

-- Original source @VideoSettingLogicHD.lua, lines 1579-1583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegBrightnessBatch>
VideoSettingLogicHD.Register__L1579_1583 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _BrightnessApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1587-1601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:PresetIndexToLevel]
VideoSettingLogicHD.PresetIndexToLevel = function(index)
  local level = EGraphicsQualityLevelHD.BELOW
  if index == 2 then
    level = EGraphicsQualityLevelHD.LOW
  elseif index == 3 then
    level = EGraphicsQualityLevelHD.MID
  elseif index == 4 then
    level = EGraphicsQualityLevelHD.HIGH
  elseif index == 5 then
    level = EGraphicsQualityLevelHD.EPIC
  elseif index == 6 then
    level = EGraphicsQualityLevelHD.WILD
  end
  return level
end

-- Original source @VideoSettingLogicHD.lua, lines 1605-1609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegGraphicsPresetBatch>
VideoSettingLogicHD.Register__L1605_1609 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _GraphicsPresetApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1616-1688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RefreshSyncAndFPS]
VideoSettingLogicHD.RefreshSyncAndFPS = function(bFPSOnly, bForce)
  if not bForce and UVideoSettingHelper.GetGFrame() == localT.syncAndFPSRefreshFrame then
    return
  end
  localT.syncAndFPSRefreshFrame = UVideoSettingHelper.GetGFrame()
  local cpuEnergyController
  local bhdHelper = UDFBHDHelper.GetInstance(GetGameInstance())
  if bhdHelper then
    cpuEnergyController = bhdHelper:GetSubEnergyControllerByClass(UDFBHDCPUController)
  end
  if cpuEnergyController and cpuEnergyController:IsLimitingMaxFPS(GetGameInstance()) then
    if not bFPSOnly then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VSync 0")
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NvidiaAppProfile.FastSync 0")
    end
    local fps = cpuEnergyController:GetMaxFPSBackground(GetGameInstance())
    VideoSettingLogicHD._SetMaxFPSByIndex(0, true, fps)
  else
    if VideoSettingLogicHD.AnyFrameGenerationEnabled() then
      if not bFPSOnly then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NvidiaAppProfile.FastSync 0")
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VSync 0")
      end
      VideoSettingLogicHD._SetMaxFPSByIndex(0)
      return
    end
    if CommonSettingLogicHD.GetDataByID("VSync") then
      if not bFPSOnly then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NvidiaAppProfile.FastSync 0")
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VSync 1")
      end
      VideoSettingLogicHD._SetMaxFPSByIndex(0)
    elseif CommonSettingLogicHD.GetDataByID("FastSync") then
      if not bFPSOnly then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VSync 0")
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NvidiaAppProfile.FastSync 1")
      end
      VideoSettingLogicHD._SetMaxFPSByIndex(0)
    else
      if not bFPSOnly then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.VSync 0")
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NvidiaAppProfile.FastSync 0")
      end
      local fpsIdx = 1
      local bBackgound = false
      if UGPGameViewportClient.IsInBackground() then
        fpsIdx = CommonSettingLogicHD.GetDataByID("MaxFPSBackground")
        bBackgound = true
      elseif Facade.GameFlowManager:CheckIsInFrontEnd() then
        fpsIdx = CommonSettingLogicHD.GetDataByID("MaxFPSFrontEnd")
      else
        fpsIdx = CommonSettingLogicHD.GetDataByID("MaxFPS")
      end
      VideoSettingLogicHD._SetMaxFPSByIndex(fpsIdx, bBackgound)
    end
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 1690-1709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SetMaxFPSByIndex]
VideoSettingLogicHD.SetMaxFPSByIndex = function(index, bBackgound, overrideFPS)
  local fps = 0
  if overrideFPS then
    fps = overrideFPS
  elseif bBackgound then
    fps = localT.fpsArrBackgound[index + 1]
  else
    fps = localT.fpsArr[index + 1]
  end
  if fps == nil then
    fps = 0
  end
  local gameUserSettings = UGameUserSettings.GetGameUserSettings()
  if not IsConsole() then
    gameUserSettings:SetFrameRateLimit(fps)
  end
  gameUserSettings:ApplyNonResolutionSettings()
end

-- Original source @VideoSettingLogicHD.lua, lines 1711-1716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegMaxFPSBatch>.<upvalue:_MaxFPSApplyFunc>
VideoSettingLogicHD.Register__L1711_1716 = function(settingObj, key, value)
  if CommonSettingLogicHD.GetDataByID("VSync") then
    return
  end
  VideoSettingLogicHD.RefreshSyncAndFPS()
end

-- Original source @VideoSettingLogicHD.lua, lines 1718-1722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegMaxFPSBatch>
VideoSettingLogicHD.Register__L1718_1722 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _MaxFPSApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1733-1749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegVSyncBatch>.<upvalue:_VSyncApplyFunc>
VideoSettingLogicHD.Register__L1733_1749 = function(settingObj, key, value)
  if value then
    VideoSettingLogicHD._SetMaxFPSByIndex(0)
    Module.SystemSetting:SetDataByIDHD("FastSync", false)
    local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
    local item = curItems.FastSync
    if item then
      item:ReloadSetting()
    end
  end
  VideoSettingLogicHD.RefreshSyncAndFPS()
  if IsConsole() and _ConsolePerfModeChangeByVSync ~= nil then
    _ConsolePerfModeChangeByVSync(value)
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 1751-1755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegVSyncBatch>
VideoSettingLogicHD.Register__L1751_1755 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _VSyncApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1760-1817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegConsolePerfMode>
VideoSettingLogicHD.Register__L1760_1817 = function(id)
  local function _ConsolePerfModeGetter(settingObj, _)
    local hasConfig = false
    
    local perfMode = 0
    hasConfig, perfMode = UGPGConfigUtils.GetInt("ConsoleVideoSetting", "PerfMode", nil, "DeviceProfiles")
    if hasConfig then
      return perfMode
    end
    return 0
  end

  local function _ConsolePerfModeSetter(settingObj, _, value)
    if value == 0 then
      UGPGConfigUtils.SetInt("ConsoleVideoSetting", "PerfMode", 0, "DeviceProfiles")
    else
      UGPGConfigUtils.SetInt("ConsoleVideoSetting", "PerfMode", 1, "DeviceProfiles")
    end
  end

  local function _ConsolePerfModeApplyFunc(settingObj, key, value)
    local gameUserSettings = UGameUserSettings.GetGameUserSettings()
    if value == 1 then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "rhi.EnableConsole120Fps 1")
      gameUserSettings:SetFrameRateLimit(120)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.MaxFPS 120")
    else
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "rhi.EnableConsole120Fps 0")
      gameUserSettings:SetFrameRateLimit(60)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.MaxFPS 60")
    end
  end

  function _ConsolePerfModeChangeByVSync(value)
  end

  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, nil, _ConsolePerfModeGetter, _ConsolePerfModeSetter, _ConsolePerfModeApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1821-1823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:VerifySettings].<upvalue:IsFastSyncSupported>
VideoSettingLogicHD.VerifySettings__L1821_1823 = function()
  return UHardwareParamHelper.HasNVIDIADevice()
end

-- Original source @VideoSettingLogicHD.lua, lines 1825-1827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegFastSyncBatch>.<upvalue:_FastSyncApplyFunc>
VideoSettingLogicHD.Register__L1825_1827 = function(settingObj, key, value)
  VideoSettingLogicHD.RefreshSyncAndFPS()
end

-- Original source @VideoSettingLogicHD.lua, lines 1829-1833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegFastSyncBatch>
VideoSettingLogicHD.Register__L1829_1833 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _FastSyncApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1838-1842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SharpenApplyFunc]
VideoSettingLogicHD.SharpenApplyFunc = function(settingObj, key, value)
  local sharpen = UKismetMathLibrary.MapRangeClamped(value, 0, 100, 0, 4)
  local cmd = string.format("r.Tonemapper.Sharpen %f", sharpen)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd)
end

-- Original source @VideoSettingLogicHD.lua, lines 1844-1848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegSharpenBatch>
VideoSettingLogicHD.Register__L1844_1848 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, VideoSettingLogicHD._SharpenApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1851-1859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_RenderScaleApplyFunc]
VideoSettingLogicHD.RenderScaleApplyFunc = function(settingObj, key, value)
  local DFHD_SUPERRES_VALUE = VideoSettingLogicHD.DFHD_SUPERRES_VALUE
  if CommonSettingLogicHD.GetDataByID("SuperResolutionMethod") ~= DFHD_SUPERRES_VALUE.None then
    return
  end
  local cmd = string.format("r.ScreenPercentage %d", value)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd)
end

-- Original source @VideoSettingLogicHD.lua, lines 1861-1865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegRenderScaleBatch>
VideoSettingLogicHD.Register__L1861_1865 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, VideoSettingLogicHD._RenderScaleApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1869-1882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegVolumetricFogQualityBatch>.<upvalue:_VolumetricFogQualityApplyFunc>
VideoSettingLogicHD.Register__L1869_1882 = function(settingObj, key, value)
  value = _TryClampSettingValue("VolumetricFogQuality", value)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality VolumetricFogQuality %d", PfLevel))
end

-- Original source @VideoSettingLogicHD.lua, lines 1884-1888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegVolumetricFogQualityBatch>
VideoSettingLogicHD.Register__L1884_1888 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _VolumetricFogQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1891-1899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetGamePlayQuality]
VideoSettingLogicHD.SetGamePlayQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality GameplayQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1901-1904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegGamePlayQualityBatch>.<upvalue:_GamePlayQualityApplyFunc>
VideoSettingLogicHD.Register__L1901_1904 = function(settingObj, key, value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetGamePlayQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1906-1910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegGamePlayQualityBatch>
VideoSettingLogicHD.Register__L1906_1910 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _GamePlayQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1913-1921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetGIQuality]
VideoSettingLogicHD.SetGIQuality = function(quality)
  if isinvalid(UPerfGearPipeline) then
    log("Error : PerfGearPipeline is not valid")
  end
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("PerfGear.GroupQuality GIQuality %d", quality))
end

-- Original source @VideoSettingLogicHD.lua, lines 1923-1927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegGIQualityBatch>.<upvalue:_GIQualityApplyFunc>
VideoSettingLogicHD.Register__L1923_1927 = function(settingObj, key, value)
  value = _TryClampSettingValue("GIQuality", value)
  local PfLevel = CommonSettingLogicHD.GetPfLevel(key, value)
  VideoSettingLogicHD.SetGIQuality(PfLevel)
end

-- Original source @VideoSettingLogicHD.lua, lines 1929-1933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegGIQualityBatch>
VideoSettingLogicHD.Register__L1929_1933 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _GIQualityApplyFunc)
end

-- Original source @VideoSettingLogicHD.lua, lines 1936-1946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ScopeUseRTSupported]
VideoSettingLogicHD.ScopeUseRTSupported = function()
  if IsConsole() then
    return false
  end
  if not UClientSettingHelperHD.IsEditor() then
    local systemInfoHD = UVideoSettingHelper.GetSystemInfoHD()
    local gpuLevel = UVideoSettingHelper.GetGPUBenchmarkLevelHD("", false)
    return systemInfoHD.VRam >= 8 and gpuLevel >= EGraphicsQualityLevelHD.HIGH
  end
  return true
end

-- Original source @VideoSettingLogicHD.lua, lines 1948-1953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegScopeUseRTBatch>.<upvalue:ScopeUseRT_MobileFunc>
VideoSettingLogicHD.Register__L1948_1953 = function(nilParam, value)
  _gameSettingMobileClass.Get(GetWorld()):SetScopeUseRT(value)
  _gameSettingMobileClass.Get(GetWorld()):SaveDataConfig()
  CommonSettingLogicHD.GPMReportParam("GameSetting", "bScopeUseRT", value)
end

-- Original source @VideoSettingLogicHD.lua, lines 1955-1958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register].<upvalue:_RegScopeUseRTBatch>
VideoSettingLogicHD.Register__L1955_1958 = function(id, key)
  SettingRegLogicHD.RegPassThroughMapping("bScopeUseRT", "bScopeUseRT")
  SettingRegLogicHD.RegMobileMapping("bScopeUseRT", nil, ScopeUseRT_MobileFunc, nil)
end

-- Original source @VideoSettingLogicHD.lua, lines 1961-1979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ApplySettingData]
VideoSettingLogicHD.ApplySettingData = function()
end

-- Original source @VideoSettingLogicHD.lua, lines 2041-2334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register]
VideoSettingLogicHD.Register__L2041_2334 = function()
  SettingRegLogicHD.BeginRegSection(_videoSetting)
  _RegDisplayModeBatch("DisplayMode", "DisplayMode")
  _RegResolutionBatch("Resolution", "Resolution")
  _RegAnitAliasingMethodBatch("AntiAliasingMethod", "AntiAliasingMethod")
  _RegViewportRatioBatch("ViewportRatio", "ViewportRatio")
  _RegFastSyncBatch("FastSync", "FastSync")
  _RegReflectionQualityBatch("ReflectionQuality", "ReflectionQuality")
  _RegTextureFilteringQualityBatch("TextureFilteringQuality", "TextureFilteringQuality")
  _RegAmbientOcclusionQualityBatch("AmbientOcclusionQuality", "AmbientOcclusionQuality")
  _RegParticleQualityBatch("ParticleQuality", "ParticleQuality")
  _RegDistortionQualityBatch("DistortionQuality", "DistortionQuality")
  _RegWeaponMotionBlurBatch("bWeaponMotionBlur", "bWeaponMotionBlur")
  _RegWorldMotionBlurBatch("bWorldMotionBlur", "bWorldMotionBlur")
  _RegShadingQualityBatch("ShadingQuality", "ShadingQuality")
  _RegTextureQualityBatch("TextureQuality", "TextureQuality")
  _RegStreamingQualityBatch("StreamingQuality", "StreamingQuality")
  _RegShadowQualityBatch("ShadowQuality", "ShadowQuality")
  _RegShadowMapResolutionBatch("ShadowMapResolution", "ShadowMapResolution")
  _RegPostProcessQualityBatch("PostProcessQuality", "PostProcessQuality")
  _RegAnimationQualityBatch("AnimationQuality", "AnimationQuality")
  _RegSceneDetailLevelBatch("SceneDetailLevel", "SceneDetailLevel")
  _RegViewDistanceLevelBatch("ViewDistanceLevel", "ViewDistanceLevel")
  _RegVSyncBatch("VSync", "VSync")
  if IsConsole() then
    _RegConsolePerfMode("PerfMode_Console")
  end
  _RegDepthOfFieldADSBatch("bDepthOfFieldADS", "bDepthOfFieldADS")
  _RegBrightnessBatch("Brightness", "Brightness")
  _RegRayTracingEnabledBatch("RayTracingEnabled", "RayTracingEnabled")
  _RegRayTracingReflectionsBatch("RayTracingReflections", "RayTracingReflections")
  _RegGraphicsPresetBatch("GraphicsPreset", "GraphicsPreset")
  _RegMonitorIDBatch("MonitorID", "MonitorID")
  _RegAdapterIDBatch("AdapterID", "AdapterID")
  _RegRefreshRateBatch("RefreshRate", "RefreshRate")
  _RegMaxFPSBatch("MaxFPS", "MaxFPS")
  _RegMaxFPSBatch("MaxFPSFrontEnd", "MaxFPSFrontEnd")
  _RegMaxFPSBatch("MaxFPSBackground", "MaxFPSBackground")
  _RegRenderScaleBatch("RenderScale", "RenderScale")
  _RegSharpenBatch("Sharpen", "Sharpen")
  _RegVolumetricFogQualityBatch("VolumetricFogQuality", "VolumetricFogQuality")
  _RegGamePlayQualityBatch("GameplayQuality", "GameplayQuality")
  _RegGIQualityBatch("GIQuality", "GIQuality")
  _RegArtStyleBatch("ArtStyle", "ArtStyle")
  _RegScopeUseRTBatch("bScopeUseRT", "bScopeUseRT")
  localT._RegLowMemoryModeBatch("LowMemoryMode", "LowMemoryMode")
  SettingRegLogicHD.RegPassThroughMapping("bEyesProtection", "bEyesProtection")
  SettingRegLogicHD.RegPassThroughMapping("ScreenVibrates", "ScreenVibrates")
  VideoSettingLogicHD.Register2()
  SettingRegLogicHD.RegPrerequisite("Resolution", "DisplayMode", function(value)
    return value ~= 1
  end)
  SettingRegLogicHD.RegPrerequisite("RefreshRate", "DisplayMode", function(value)
    return value == EWindowMode.Fullscreen
  end)
  SettingRegLogicHD.RegPrerequisite("RefreshRate", "Resolution")
  SettingRegLogicHD.RegPrerequisite("Resolution", "MonitorID")
  SettingRegLogicHD.RegPrerequisite("MonitorID", "DisplayMode", function(value)
    return value ~= 2
  end)
  local DFHD_SUPERRES_VALUE = VideoSettingLogicHD.DFHD_SUPERRES_VALUE
  SettingRegLogicHD.RegPrerequisite("AntiAliasingMethod", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.None
  end)
  SettingRegLogicHD.RegPrerequisite("RenderScale", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.None
  end)
  SettingRegLogicHD.RegPrerequisite("ReflectionQuality", "RayTracingReflections", function(value)
    return value ~= 0
  end)
  SettingRegLogicHD.RegPrerequisite("ShadowQuality", "RayTracingShadows", function(value)
    return value ~= 2
  end)
  SettingRegLogicHD.RegPrerequisite("ShadowMapResolution", "RayTracingShadows", function(value)
    return value ~= 2
  end)
  SettingRegLogicHD.RegPrerequisite("AmbientOcclusionQuality", "RayTracingAmbientOcclusion", function(value)
    return value ~= 2
  end)
  SettingRegLogicHD.RegPrerequisite("RayTracingEnabled", nil, function()
    return IsRayTracingSupported()
  end)
  SettingRegLogicHD.RegPrerequisite("RayTracingReflections", "RayTracingEnabled", function(value)
    return value and IsRayTracingSupported() and UAdvancedVideoSetting:IsRayTracingRealEnabled()
  end)
  SettingRegLogicHD.RegPrerequisite("FastSync", "VSync", function(value)
    return value == false
  end)
  SettingRegLogicHD.RegPrerequisite("MaxFPS", "VSync", function(value)
    return value == false
  end)
  SettingRegLogicHD.RegPrerequisite("MaxFPSFrontEnd", "VSync", function(value)
    return value == false
  end)
  SettingRegLogicHD.RegPrerequisite("MaxFPSBackground", "VSync", function(value)
    return value == false
  end)
  local frameGenIDs = {
    "DLSSFrameGeneration",
    "FSR3FrameGeneration",
    "XESSFrameGeneration",
    "SuperResolutionMethod"
  }
  local frameIDs = {
    "MaxFPS",
    "MaxFPSFrontEnd",
    "MaxFPSBackground",
    "FastSync",
    "VSync"
  }
  for _, frameID in ipairs(frameIDs) do
    for _, frameGenID in ipairs(frameGenIDs) do
      SettingRegLogicHD.RegPrerequisite(frameID, frameGenID, function()
        return not VideoSettingLogicHD.AnyFrameGenerationEnabled()
      end)
    end
  end
  SettingRegLogicHD.RegPrerequisite("ArtStyle", nil, function(value)
    return false
  end)
  SettingRegLogicHD.RegPrerequisite("LowMemoryMode", nil, function(value)
    return VideoSettingLogicHD.IsLowMemoryModeSupported()
  end)
  SettingRegLogicHD.RegPrerequisite("bScopeUseRT", nil, function(value)
    return VideoSettingLogicHD.ScopeUseRTSupported()
  end)
  SettingRegLogicHD.RegJumpMapping("Brightness", _JumpToBrightness)
  SettingRegLogicHD.EndRegSection()
end

-- Original source @VideoSettingLogicHD.lua, lines 2336-2358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetGraphicsQualityByLevel]
VideoSettingLogicHD.GetGraphicsQualityByLevel = function(level)
  local key = "Below"
  if level == EGraphicsQualityLevelHD.LOW then
    key = "Low"
  elseif level == EGraphicsQualityLevelHD.MID then
    key = "Mid"
  elseif level == EGraphicsQualityLevelHD.HIGH then
    key = "High"
  elseif level == EGraphicsQualityLevelHD.EPIC then
    key = "Epic"
  elseif level == EGraphicsQualityLevelHD.WILD then
    key = "Wild"
  end
  local result = {}
  local qualityTable = Facade.TableManager:GetTable(_qualityTablePath)
  if qualityTable then
    for _, row in pairs(qualityTable) do
      result[row.SettingID] = row[key]
    end
  end
  return result
end

-- Original source @VideoSettingLogicHD.lua, lines 2360-2374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:BenchmarkLevelToPresetIndex]
VideoSettingLogicHD.BenchmarkLevelToPresetIndex = function(level)
  local index = 1
  if level == EGraphicsQualityLevelHD.LOW then
    index = 2
  elseif level == EGraphicsQualityLevelHD.MID then
    index = 3
  elseif level == EGraphicsQualityLevelHD.HIGH then
    index = 4
  elseif level == EGraphicsQualityLevelHD.EPIC then
    index = 5
  elseif level == EGraphicsQualityLevelHD.WILD then
    index = 6
  end
  return index
end

-- Original source @VideoSettingLogicHD.lua, lines 2376-2386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:IsSettingInGraphicsQualityMapping]
VideoSettingLogicHD.IsSettingInGraphicsQualityMapping = function(id)
  if id == "GraphicsPreset" then
    return false
  end
  local qualityTable = Facade.TableManager:GetTable(_qualityTablePath)
  if qualityTable then
    return qualityTable[id] ~= nil
  end
  return false
end

-- Original source @VideoSettingLogicHD.lua, lines 2388-2395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ReApplyGraphicsQuality]
VideoSettingLogicHD.ReApplyGraphicsQuality = function()
  local qualityTable = Facade.TableManager:GetTable(_qualityTablePath)
  for id, row in pairs(qualityTable) do
    if id ~= "GraphicsPreset" then
      SettingRegLogicHD.CallApplyFuncByID(id, CommonSettingLogicHD.GetDataByID(id))
    end
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 2398-2411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetRecommandGraphicsQuality]
VideoSettingLogicHD.GetRecommandGraphicsQuality = function()
  local level
  if _bForcedBenchmarkLevel and _videoSetting.BenchmarkLevel then
    level = VideoSettingLogicHD.PresetIndexToLevel(_videoSetting.BenchmarkLevel)
    logwarning("[VideoSettingLogicHD] GetRecommandGraphicsQuality: using forced BenchmarkLevel = " .. tostring(_videoSetting.BenchmarkLevel) .. ", level = " .. tostring(level))
  else
    level = UVideoSettingHelper.GetBenchmarkLevelHD()
  end
  if level < localT.EGraphicsQualityLevelHD_Below then
    level = localT.EGraphicsQualityLevelHD_Mid
  end
  return VideoSettingLogicHD.GetGraphicsQualityByLevel(level)
end

-- Original source @VideoSettingLogicHD.lua, lines 2413-2430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecordBenchmarkLevels]
VideoSettingLogicHD.RecordBenchmarkLevels = function()
  if _bForcedBenchmarkLevel then
    logwarning("[VideoSettingLogicHD] RecordBenchmarkLevels: skipped, BenchmarkLevel was forced by CMD")
    return
  end
  _videoSetting.BenchmarkLevel = VideoSettingLogicHD.BenchmarkLevelToPresetIndex(UVideoSettingHelper.GetBenchmarkLevelHD())
  _videoSetting.CPUBenchmarkLevel = VideoSettingLogicHD.BenchmarkLevelToPresetIndex(UVideoSettingHelper.GetCPUBenchmarkLevelHD(""))
  _videoSetting.GPUBenchmarkLevel = VideoSettingLogicHD.BenchmarkLevelToPresetIndex(UVideoSettingHelper.GetGPUBenchmarkLevelHD("", false))
  _videoSetting.RamBenchmarkLevel = VideoSettingLogicHD.BenchmarkLevelToPresetIndex(UVideoSettingHelper.GetRamBenchmarkLevelHD(-1))
  _videoSetting.VRamBenchmarkLevel = VideoSettingLogicHD.BenchmarkLevelToPresetIndex(UVideoSettingHelper.GetVRamBenchmarkLevelHD(-1))
  _videoSetting:SaveToSaved()
end

-- Original source @VideoSettingLogicHD.lua, lines 2432-2492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:VerifySettings]
VideoSettingLogicHD.VerifySettings__L2432_2492 = function()
  _BuildVideoSettingClampMap()
  if UVideoSettingHelper.IsRHIUseDualGPU() then
    local displayMode = CommonSettingLogicHD.GetDataByID("DisplayMode")
    if displayMode == EWindowMode.Fullscreen then
      CommonSettingLogicHD.SetDataByIDImmediately("DisplayMode", EWindowMode.WindowedFullscreen)
    end
  end
  if not IsFastSyncSupported() then
    CommonSettingLogicHD.SetDataByIDImmediately("FastSync", false)
  end
  if CommonSettingLogicHD.GetDataByID("VSync") == true then
    CommonSettingLogicHD.SetDataByIDImmediately("FastSync", false)
  end
  if not UClientSettingHelperHD.IsEditor() and not VideoSettingLogicHD.IsInRayTracingWhitelist() then
    CommonSettingLogicHD.SetDataByIDImmediately("RayTracingEnabled", false)
  end
  if not VideoSettingLogicHD.ScopeUseRTSupported() then
    local bScopeUseRT = CommonSettingLogicHD.GetDataByID("bScopeUseRT")
    if bScopeUseRT then
      CommonSettingLogicHD.SetDataByIDImmediately("bScopeUseRT", false)
    end
  end
  local brightness = CommonSettingLogicHD.GetDataByID("Brightness")
  local constrain = CommonSettingLogicHD.GetSliderContrainByID("Brightness")
  if brightness < constrain.min or brightness > constrain.max then
    brightness = math.clamp(brightness, constrain.min, constrain.max)
    CommonSettingLogicHD.SetDataByIDImmediately("Brightness", brightness)
  end
  local ratio = _videoSetting.ViewportRatioValue
  if ratio.Y ~= 0 then
    local min = ViewportRatioList[2]
    local max = ViewportRatioList[#ViewportRatioList]
    if ratio.X / ratio.Y < min[1] / min[2] then
      _videoSetting.ViewportRatioValue.X = min[1]
      _videoSetting.ViewportRatioValue.Y = min[2]
    elseif ratio.X / ratio.Y > max[1] / max[2] then
      _videoSetting.ViewportRatioValue.X = max[1]
      _videoSetting.ViewportRatioValue.Y = max[2]
    end
  end
  VideoSettingLogicHD.VerifySettings2()
  VerifyDisplayModeSettings()
end

-- Original source @VideoSettingLogicHD.lua, lines 2494-2505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ConfirmVideoSettingsBeforeLeave]
VideoSettingLogicHD.ConfirmVideoSettingsBeforeLeave = function(fConfirm, fCancel, caller)
  local resetInputTxt = Module.SystemSetting.Config.Loc.HDSetting.AskConfirmVideoTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.CancelConfirmVideoTxt
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ConfirmVideoTxt
  Module.CommonTips:ShowConfirmWindow(resetInputTxt, CreateCallBack(fConfirm, caller), CreateCallBack(fCancel, caller), cancelTxt, confirmTxt)
end

-- Original source @VideoSettingLogicHD.lua, lines 2522-2534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandDisplayMode].<upvalue:FindBestResolution>
VideoSettingLogicHD.RecommandDisplayMode__L2522_2534 = function(ratio, targetY)
  local displayModes = _GetCurrentDisplayModes()
  local resolutionList = UClientVideoSettingHD.GetPureResolutionList(displayModes)
  for index, resolution in pairs(resolutionList) do
    if IsNearlyEqual(resolution.X / resolution.Y, ratio) and targetY >= resolution.Y then
      return index + 1
    end
  end
  return 0
end

-- Original source @VideoSettingLogicHD.lua, lines 2536-2584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandDisplayMode]
VideoSettingLogicHD.RecommandDisplayMode__L2536_2584 = function(immediately)
  VideoSettingLogicHD.ResetFrame()
  local finalDisplayMode = EWindowMode.WindowedFullscreen
  local finalResolution = 0
  local preset = CommonSettingLogicHD.GetDataByID("GraphicsPreset")
  preset = math.clamp(preset, 1, 5)
  if UVideoSettingHelper.UsingIntegratedIntelGPU("", {
    "Iris",
    "UHD",
    "Arc"
  }) then
    local monitorRes = UClientVideoSettingHD.GetAutoResolution(CommonSettingLogicHD.GetDataByID("AdapterID"), VideoSettingLogicHD.GetSelectedMonitorID(), EWindowMode.Fullscreen)
    local tarWindowY = 720
    finalDisplayMode = EWindowMode.Fullscreen
    finalResolution = FindBestResolution(monitorRes.X / monitorRes.Y, tarWindowY)
  elseif UVideoSettingHelper.IsRHIUseDualGPU() or preset == 1 then
    local monitorRes = UClientVideoSettingHD.GetAutoResolution(CommonSettingLogicHD.GetDataByID("AdapterID"), VideoSettingLogicHD.GetSelectedMonitorID(), EWindowMode.Fullscreen)
    local tarWindowY = windowResTable[preset]
    if tarWindowY < monitorRes.Y then
      finalDisplayMode = EWindowMode.Windowed
      finalResolution = FindBestResolution(monitorRes.X / monitorRes.Y, tarWindowY)
    end
  end
  if immediately then
    CommonSettingLogicHD.SetDataByID("DisplayMode", finalDisplayMode)
    CommonSettingLogicHD.SetDataByID("Resolution", finalResolution)
    CommonSettingLogicHD.ApplyPendingSettings()
  else
    CommonSettingLogicHD.SetDataByID("DisplayMode", finalDisplayMode)
    CommonSettingLogicHD.SetDataByID("Resolution", finalResolution)
  end
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  local displayModeItem = curItems.DisplayMode
  local resolutionItem = curItems.Resolution
  if not hasdestroy(displayModeItem) then
    displayModeItem:ReloadSetting()
  end
  if not hasdestroy(resolutionItem) then
    resolutionItem:ReloadSetting()
  end
  if immediately then
    SettingRegLogicHD.FlushPendingSaveObjs()
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 2587-2644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandMaxFPSSetting]
VideoSettingLogicHD.RecommandMaxFPSSetting = function(immediately)
  local preset = CommonSettingLogicHD.GetDataByID("GraphicsPreset")
  local tarMaxFps = 0
  if preset <= 3 then
    tarMaxFps = VideoSettingLogicHD.REC_MAXFPS_MID
    if preset == 1 then
      tarMaxFps = VideoSettingLogicHD.REC_MAXFPS_LOW
    end
  elseif preset == 4 then
    local function _isLaptop()
      local SystemInfoHD = UVideoSettingHelper.GetSystemInfoHD()
      
      local gpuBrand = string.lower(SystemInfoHD.GPUBrand)
      local gpuList = {
        "nvidia geforce rtx 4060 laptop gpu",
        "nvidia geforce rtx 3070 laptop gpu",
        "nvidia geforce rtx 3070 ti laptop gpu",
        "nvidia geforce rtx 3080 laptop gpu",
        "nvidia geforce rtx 4070 laptop gpu",
        "amd radeon rx 6850m xt",
        "amd radeon rx 6800s",
        "amd radeon rx 7900m"
      }
      for _, gpu in ipairs(gpuList) do
        if gpu == gpuBrand then
          return true
        end
      end
      return false
    end
    
    if _isLaptop() then
      tarMaxFps = 3
    else
      tarMaxFps = 5
    end
  else
    tarMaxFps = 0
  end
  if immediately then
    CommonSettingLogicHD.SetDataByIDImmediately("MaxFPS", tarMaxFps)
  else
    CommonSettingLogicHD.SetDataByID("MaxFPS", tarMaxFps)
  end
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  local fpsItem = curItems.MaxFPS
  if not hasdestroy(fpsItem) then
    fpsItem:ReloadSetting()
  end
  if immediately then
    SettingRegLogicHD.FlushPendingSaveObjs()
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 2646-2648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandMisc]
VideoSettingLogicHD.RecommandMisc = function(immediately)
  VideoSettingLogicHD.RecommandMaxFPSSetting(immediately)
end

-- Original source @VideoSettingLogicHD.lua, lines 2655-2717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Init]
VideoSettingLogicHD.Init__L2655_2717 = function()
  UVideoSettingHelper.CheckGPUDriverVersionV2(true, nil, nil, nil, nil)
  _ApplyViewportRatioRange()
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if _hSwitchDisplayMode then
    inputMonitor:RemoveDisplayActoinBingingForHandle(_hSwitchDisplayMode)
    _hSwitchDisplayMode = nil
  end
  _hSwitchDisplayMode = inputMonitor:AddDisplayActionBinding("SwitchDisplayMode", EInputEvent.IE_Pressed, function()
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
  end, nil, EDisplayInputActionPriority.Always, true)
  _hDisplayMetricsChanged = UGPGameplayGlobalDelegates.Get(GetGameInstance()).OnDisplayMetricsChangedHD:Add(OnDisplayMetricsChangedHD)
  if UGPGameViewportClient.Get(GetGameInstance()) and UGPGameViewportClient.Get(GetGameInstance()).OnBackgroundStateChanged then
    localT._hBackgourndStateChanged = UGPGameViewportClient.Get(GetGameInstance()).OnBackgroundStateChanged:Add(VideoSettingLogicHD._OnBackgroundStateChanged)
  end
  local bhdHelper = UDFBHDHelper.GetInstance(GetGameInstance())
  if bhdHelper then
    local cpuEnergyController = bhdHelper:GetSubEnergyControllerByClass(UDFBHDCPUController)
    if cpuEnergyController then
      localT._hBHDFPSLimitStateChanged = cpuEnergyController.OnFPSLimitStateChanged:Add(VideoSettingLogicHD._OnBHDFPSLimitStateChanged)
    end
    local menEnergyController = bhdHelper:GetSubEnergyControllerByClass(UDFBHDMemoryController)
    if menEnergyController then
      localT._hBHDMinimizeSwapchainStateChanged = menEnergyController.OnMinimizeSwapchainStateChanged:Add(VideoSettingLogicHD._OnMinimizeSwapchainStateChanged)
    end
  end
  VideoSettingLogicHD.Init2()
end

-- Original source @VideoSettingLogicHD.lua, lines 2719-2756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Uninit]
VideoSettingLogicHD.Uninit = function()
  if _hDisplayMetricsChanged then
    UGPGameplayGlobalDelegates.Get(GetGameInstance()).OnDisplayMetricsChangedHD:Remove(_hDisplayMetricsChanged)
    _hDisplayMetricsChanged = nil
  end
  local bhdHelper = UDFBHDHelper.GetInstance(GetGameInstance())
  if localT._hBHDFPSLimitStateChanged then
    local cpuEnergyController = bhdHelper:GetSubEnergyControllerByClass(UDFBHDCPUController)
    if cpuEnergyController then
      cpuEnergyController.OnFPSLimitStateChanged:Remove(localT._hBHDFPSLimitStateChanged)
    end
    localT._hBHDFPSLimitStateChanged = nil
  end
  if localT._hBackgourndStateChanged then
    if UGPGameViewportClient.Get(GetGameInstance()) and UGPGameViewportClient.Get(GetGameInstance()).OnBackgroundStateChanged then
      UGPGameViewportClient.Get(GetGameInstance()).OnBackgroundStateChanged:Remove(localT._hBackgourndStateChanged)
    end
    localT._hBackgourndStateChanged = nil
  end
  if localT._hBHDMinimizeSwapchainStateChanged then
    local menEnergyController = bhdHelper:GetSubEnergyControllerByClass(UDFBHDMemoryController)
    if menEnergyController then
      menEnergyController.OnMinimizeSwapchainStateChanged:Remove(localT._hBHDMinimizeSwapchainStateChanged)
    end
    localT._hBHDMinimizeSwapchainStateChanged = nil
  end
  if _hSwitchDisplayMode then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:RemoveDisplayActoinBingingForHandle(_hSwitchDisplayMode)
    _hSwitchDisplayMode = nil
  end
  VideoSettingLogicHD.Uninit2()
end

-- Original source @VideoSettingLogicHD.lua, lines 2758-2777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ReloadExtraDefaults]
VideoSettingLogicHD.ReloadExtraDefaults = function()
  _videoSetting.BenchmarkLevel = 1
  _videoSetting.CPUBenchmarkLevel = 1
  _videoSetting.GPUBenchmarkLevel = 1
  _videoSetting.RamBenchmarkLevel = 1
  _videoSetting.VRamBenchmarkLevel = 1
  _videoSetting.RealViewportResolution.X = 1920
  _videoSetting.RealViewportResolution.Y = 1080
  _videoSetting.ResolutionX = 1920
  _videoSetting.ResolutionY = 1080
  _videoSetting.bOnceGPUDriverWarning = false
  _videoSetting.bOnceReBarWarning = false
  _videoSetting.bOnceGPUCrashDebuggingWarning = false
  _videoSetting.bAutoGPUCrashDebugging = true
  _videoSetting.GPUCrashCount = 0
  _videoSetting.GPUCrashReportCount = 0
  _videoSetting.GPUCrashTimeFirstRecord = 0
  _videoSetting.GPUCrashDebuggingVersion = ""
  _videoSetting.RecommandVersion = VideoSettingLogicHD.VideoSettingRecommandVersion
end

-- Original source @VideoSettingLogicHD.lua, lines 2786-2818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ShowSettingExceedRecommendPopup].<upvalue:_ShouldShowSettingExceedPopup>
VideoSettingLogicHD.ShowSettingExceedRecommendPopup = function()
  logwarning("[SettingExceedPopup] _ShouldShowSettingExceedPopup called")
  local configMgr = Facade.ConfigManager
  if not configMgr then
    logwarning("[SettingExceedPopup] configMgr is nil, return false")
    return false
  end
  if configMgr._playerIdStr == "-1" then
    logwarning("[SettingExceedPopup] playerIdStr is -1 (not logged in), return false")
    return false
  end
  logwarning("[SettingExceedPopup] playerIdStr = " .. tostring(configMgr._playerIdStr))
  local neverRemind = configMgr:GetUserString(POPUP_NEVER_REMIND_KEY, "0")
  logwarning("[SettingExceedPopup] neverRemind = " .. tostring(neverRemind) .. ", key = " .. tostring(POPUP_NEVER_REMIND_KEY))
  if neverRemind == "1" then
    logwarning("[SettingExceedPopup] neverRemind is 1, return false")
    return false
  end
  local today = os.date("%Y%m%d")
  local lastDate = configMgr:GetUserString(POPUP_LAST_DATE_KEY, "")
  logwarning("[SettingExceedPopup] today = " .. tostring(today) .. ", lastDate = " .. tostring(lastDate) .. ", key = " .. tostring(POPUP_LAST_DATE_KEY))
  if lastDate == today then
    logwarning("[SettingExceedPopup] already shown today, return false")
    return false
  end
  local result = VideoSettingLogicHD.CurrentSettingDontMatchRecommendations()
  logwarning("[SettingExceedPopup] CurrentSettingDontMatchRecommendations = " .. tostring(result))
  return result
end

-- Original source @VideoSettingLogicHD.lua, lines 2821-2834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ShowSettingExceedRecommendPopup].<upvalue:_MarkPopupShownToday>
VideoSettingLogicHD.ShowSettingExceedRecommendPopup__L2821_2834 = function()
  local configMgr = Facade.ConfigManager
  if configMgr then
    local today = os.date("%Y%m%d")
    local userKey = tostring(configMgr._playerIdStr) .. "_" .. POPUP_LAST_DATE_KEY
    logwarning("[SettingExceedPopup] _MarkPopupShownToday: writing key = " .. userKey .. ", value = " .. today)
    configMgr:SetUserString(POPUP_LAST_DATE_KEY, today)
    local verify = configMgr:GetUserString(POPUP_LAST_DATE_KEY, "")
    logwarning("[SettingExceedPopup] _MarkPopupShownToday: verify read back = " .. tostring(verify))
  else
    logwarning("[SettingExceedPopup] _MarkPopupShownToday: configMgr is nil, cannot save")
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 2837-2846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ShowSettingExceedRecommendPopup].<upvalue:_MarkPopupNeverRemind>
VideoSettingLogicHD.ShowSettingExceedRecommendPopup__L2837_2846 = function()
  local configMgr = Facade.ConfigManager
  if configMgr then
    local userKey = tostring(configMgr._playerIdStr) .. "_" .. POPUP_NEVER_REMIND_KEY
    logwarning("[SettingExceedPopup] _MarkPopupNeverRemind: writing key = " .. userKey .. ", value = 1")
    configMgr:SetUserString(POPUP_NEVER_REMIND_KEY, "1")
  else
    logwarning("[SettingExceedPopup] _MarkPopupNeverRemind: configMgr is nil, cannot save")
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 2851-2893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:CollectVideoSettingReportDataWithOpenid]
VideoSettingLogicHD.CollectVideoSettingReportDataWithOpenid = function()
  local reportData = {}
  local gopenid = ""
  if Server and Server.SDKInfoServer and Server.SDKInfoServer.GetOpenIdStr then
    gopenid = Server.SDKInfoServer:GetOpenIdStr() or ""
  end
  reportData.gopenid = tostring(gopenid)
  reportData.benchmark_level = tonumber(_videoSetting and _videoSetting.BenchmarkLevel or 0) or 0
  reportData.current_preset = tonumber(CommonSettingLogicHD.GetDataByID("GraphicsPreset") or 0) or 0
  if _videoSetting then
    reportData.Resolution = _videoSetting.ResolutionX .. "," .. _videoSetting.ResolutionY
    if _videoSetting.RealViewportResolution then
      reportData.RealViewportResolution = _videoSetting.RealViewportResolution.X .. "," .. _videoSetting.RealViewportResolution.Y
    end
  end
  local SetMapping = SettingRegLogicHD.GetSetMapping()
  for _, id in ipairs(VideoSettingLogicHD.APMUploadIDTable) do
    if SetMapping[id] ~= nil then
      local value = CommonSettingLogicHD.GetDataByID(id)
      if value ~= nil then
        reportData[id] = value
      end
    end
  end
  if SetMapping.bScopeUseRT ~= nil then
    local value = CommonSettingLogicHD.GetDataByID("bScopeUseRT")
    if value ~= nil then
      reportData.bScopeUseRT = value
    end
  end
  return reportData
end

-- Original source @VideoSettingLogicHD.lua, lines 2899-2953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ShowSettingExceedRecommendPopup].<upvalue:_ReportSettingExceedPopupChoice>
VideoSettingLogicHD.ShowSettingExceedRecommendPopup__L2899_2953 = function(bIsConfirm, bIsNeverRemind)
  local VersionUtil = require("DFM.YxFramework.Util.VersionUtil")
  local bIsShipping = VersionUtil.IsShipping()
  if bIsShipping and (not PLATFORM_WINDOWS or not IsWeGameEnabled()) then
    return
  end
  local bCanReport = PLATFORM_WINDOWS and IsWeGameEnabled()
  local weGameMgr
  if bCanReport then
    local UWeGameManager = import("WeGameSDKManager")
    weGameMgr = UWeGameManager and UWeGameManager.Get(GetGameInstance()) or nil
    if not weGameMgr then
      logwarning("[SettingExceedPopup] _ReportSettingExceedPopupChoice: WeGameManager is nil, skip report")
      bCanReport = false
    end
  end
  local action = "SettingExceedPopup"
  local status = bIsConfirm and "confirm" or "cancel"
  local gopenid = ""
  if Server and Server.SDKInfoServer and Server.SDKInfoServer.GetOpenIdStr then
    gopenid = Server.SDKInfoServer:GetOpenIdStr() or ""
  end
  local benchmarkLevel = tonumber(_videoSetting and _videoSetting.BenchmarkLevel or 0) or 0
  local currentPreset = tonumber(CommonSettingLogicHD.GetDataByID("GraphicsPreset") or 0) or 0
  local extStr = string.format("{\"gopenid\":\"%s\",\"current_preset\":%d,\"benchmark_level\":%d,\"is_confirm\":%s,\"is_never_remind\":%s}", tostring(gopenid), currentPreset, benchmarkLevel, tostring(bIsConfirm), tostring(bIsNeverRemind))
  logwarning("[SettingExceedPopup] _ReportSettingExceedPopupChoice: action=" .. action .. ", status=" .. status .. ", extStr=" .. extStr)
  if bCanReport then
    local ok, err = pcall(function()
      weGameMgr:ReportToWeGame(action, status, extStr)
    end)
    if not ok then
      logwarning("[SettingExceedPopup] _ReportSettingExceedPopupChoice: ReportToWeGame failed, err=" .. tostring(err))
    end
  else
    logwarning("[SettingExceedPopup] _ReportSettingExceedPopupChoice: 非WeGame环境，仅打印log，不执行实际上报")
  end
end

-- Original source @VideoSettingLogicHD.lua, lines 2957-3026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ShowSettingExceedRecommendPopup]
VideoSettingLogicHD.ShowSettingExceedRecommendPopup__L2957_3026 = function()
  logwarning("[SettingExceedPopup] ShowSettingExceedRecommendPopup called")
  local p = Promise.New()
  if not _ShouldShowSettingExceedPopup() then
    logwarning("[SettingExceedPopup] _ShouldShowSettingExceedPopup returned false, popup will NOT show")
    p:Resolve()
    return p
  end
  logwarning("[SettingExceedPopup] Popup WILL show, marking shown today")
  _MarkPopupShownToday()
  local contentTxt = Module.SystemSetting.Config.Loc.HDSetting.SettingExceedRecommendTxt
  local checkBoxTxt = Module.SystemSetting.Config.Loc.HDSetting.SettingExceedNeverRemindTxt
  local confirmBtnTxt = Module.SystemSetting.Config.Loc.HDSetting.SettingExceedConfirmTxt
  local cancelBtnTxt = Module.SystemSetting.Config.Loc.HDSetting.SettingExceedCancelTxt
  local confirmWindowRef

  local function fConfirmBtnHandler(bIsChecked)
    logwarning("[SettingExceedPopup] ConfirmBtn clicked: bIsChecked = " .. tostring(bIsChecked))
    if bIsChecked then
      _MarkPopupNeverRemind()
    end
    _ReportSettingExceedPopupChoice(true, bIsChecked or false)
    local SettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.SettingLogicHD")
    SettingLogicHD.ApplyRecommandGraphicsQulitySetting(true)
    p:Resolve()
  end

  local function fCancelBtnHandler()
    local bIsChecked = false
    if confirmWindowRef and confirmWindowRef._GetCheckBoxChecked then
      bIsChecked = confirmWindowRef:_GetCheckBoxChecked()
    end
    logwarning("[SettingExceedPopup] CancelBtn clicked: bIsChecked = " .. tostring(bIsChecked))
    if bIsChecked then
      _MarkPopupNeverRemind()
    end
    _ReportSettingExceedPopupChoice(false, bIsChecked)
    p:Resolve()
  end

  local function fFinishCallback(uiInstance)
    if uiInstance then
      confirmWindowRef = uiInstance
    end
  end

  Module.CommonTips:ShowConfirmWindow(contentTxt, fConfirmBtnHandler, fCancelBtnHandler, cancelBtnTxt, confirmBtnTxt, nil, nil, nil, checkBoxTxt, fFinishCallback)
  return p
end

-- Original source @VideoSettingLogicHD.lua, lines 3028-3092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:CurrentSettingDontMatchRecommendations]
VideoSettingLogicHD.CurrentSettingDontMatchRecommendations = function()
  local benchmarkLevel = _videoSetting.BenchmarkLevel
  logwarning("[SettingExceedPopup] CurrentSettingDontMatchRecommendations: BenchmarkLevel = " .. tostring(benchmarkLevel))
  if not benchmarkLevel or 2 < benchmarkLevel then
    logwarning("[SettingExceedPopup] BenchmarkLevel > 2 or nil, return false (high-tier machine)")
    return false
  end
  local mappings = VideoSettingLogicHD.GetRecommandGraphicsQuality()
  local recPreset = mappings.GraphicsPreset
  local curPreset = CommonSettingLogicHD.GetDataByID("GraphicsPreset")
  logwarning("[SettingExceedPopup] GraphicsPreset check: curPreset = " .. tostring(curPreset) .. ", recPreset = " .. tostring(recPreset))
  if recPreset and curPreset and recPreset < curPreset then
    logwarning("[SettingExceedPopup] GraphicsPreset exceeds recommendation, return true")
    return true
  end
  local tarMaxFps = VideoSettingLogicHD.REC_MAXFPS_MID
  if benchmarkLevel == 1 then
    tarMaxFps = VideoSettingLogicHD.REC_MAXFPS_LOW
  end
  local curMaxFps = CommonSettingLogicHD.GetDataByID("MaxFPS")
  logwarning("[SettingExceedPopup] MaxFPS check: curMaxFps = " .. tostring(curMaxFps) .. ", tarMaxFps = " .. tostring(tarMaxFps))
  if curMaxFps ~= nil and 0 < tarMaxFps and (curMaxFps == 0 or tarMaxFps < curMaxFps) then
    logwarning("[SettingExceedPopup] MaxFPS exceeds recommendation, return true")
    return true
  end
  local DFHD_SUPERRES_VALUE = VideoSettingLogicHD.DFHD_SUPERRES_VALUE
  local curMethod = CommonSettingLogicHD.GetDataByID("SuperResolutionMethod")
  if curMethod and curMethod ~= DFHD_SUPERRES_VALUE.None then
    local recQuality = benchmarkLevel == 1 and VideoSettingLogicHD.REC_SUPERRES_QUALITY_LOW or VideoSettingLogicHD.REC_SUPERRES_QUALITY_MID
    local curQuality = 0
    if curMethod == DFHD_SUPERRES_VALUE.DLSS then
      curQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityDLSS") or 0
    elseif curMethod == DFHD_SUPERRES_VALUE.TSR then
      curQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityTSR") or 0
    elseif curMethod == DFHD_SUPERRES_VALUE.FSR2 then
      curQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityFSR2") or 0
    elseif curMethod == DFHD_SUPERRES_VALUE.FSR3 then
      curQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityFSR3") or 0
    elseif curMethod == DFHD_SUPERRES_VALUE.XESS then
      curQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityXESS") or 0
    end
    logwarning("[SettingExceedPopup] SuperRes check: curMethod = " .. tostring(curMethod) .. ", curQuality = " .. tostring(curQuality) .. ", recQuality = " .. tostring(recQuality))
    if recQuality < curQuality then
      logwarning("[SettingExceedPopup] SuperRes quality exceeds recommendation, return true")
      return true
    end
  else
    logwarning("[SettingExceedPopup] SuperRes check: curMethod = " .. tostring(curMethod) .. " (None or nil, skip)")
  end
  logwarning("[SettingExceedPopup] All checks passed, no setting exceeds recommendation, return false")
  return false
end

-- Original source @VideoSettingLogicHD.lua, lines 3098-3133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:CMD_ForceBenchmarkLevel]
VideoSettingLogicHD.CMD_ForceBenchmarkLevel = function(level)
  if VersionUtil.IsShipping() then
    logerror("[VideoSettingLogicHD] CMD_ForceBenchmarkLevel: not available in shipping build")
    return
  end
  level = tonumber(level)
  if not level or level ~= 1 and level ~= 2 and level ~= 99 then
    logerror("[VideoSettingLogicHD] CMD_ForceBenchmarkLevel: invalid level, must be 1 (low), 2 (mid) or 99 (reset to hardware detection). Got: " .. tostring(level))
    return
  end
  if level == 99 then
    _bForcedBenchmarkLevel = false
    VideoSettingLogicHD.RecordBenchmarkLevels()
    logwarning("[VideoSettingLogicHD] CMD_ForceBenchmarkLevel: reset to hardware detection, BenchmarkLevel = " .. tostring(_videoSetting.BenchmarkLevel) .. ", CPUBenchmarkLevel = " .. tostring(_videoSetting.CPUBenchmarkLevel) .. ", GPUBenchmarkLevel = " .. tostring(_videoSetting.GPUBenchmarkLevel) .. ", RamBenchmarkLevel = " .. tostring(_videoSetting.RamBenchmarkLevel) .. ", VRamBenchmarkLevel = " .. tostring(_videoSetting.VRamBenchmarkLevel))
    return
  end
  _videoSetting.BenchmarkLevel = level
  _videoSetting.CPUBenchmarkLevel = level
  _videoSetting.GPUBenchmarkLevel = level
  _videoSetting.RamBenchmarkLevel = level
  _videoSetting.VRamBenchmarkLevel = level
  _videoSetting:SaveToSaved()
  _bForcedBenchmarkLevel = true
  local levelName = level == 1 and "Low" or "Mid"
  logwarning("[VideoSettingLogicHD] CMD_ForceBenchmarkLevel: BenchmarkLevel forced to " .. tostring(level) .. " (" .. levelName .. "), RecordBenchmarkLevels will be skipped")
end

return VideoSettingLogicHD
