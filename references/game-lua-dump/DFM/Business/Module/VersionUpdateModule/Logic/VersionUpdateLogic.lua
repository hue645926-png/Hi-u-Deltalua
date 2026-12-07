-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic
-- Debug sources: @VersionUpdateLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VersionUpdateLogic = {}

-- Original source @VersionUpdateLogic.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:IsSkipByLauncher].<upvalue:loginfo>
VersionUpdateLogic.IsSkipByLauncher = function(...)
  SdkUtil.LogInfo("dolphin", ...)
end

-- Original source @VersionUpdateLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:BeginVersionUpdateStep].<upvalue:logwarning>
VersionUpdateLogic.BeginVersionUpdateStep = function(...)
  SdkUtil.LogWarning("dolphin", ...)
end

-- Original source @VersionUpdateLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_LoadPS5RestartThreshold].<upvalue:logerror>
VersionUpdateLogic.LoadPS5RestartThreshold = function(...)
  SdkUtil.LogError("dolphin", ...)
end

-- Original source @VersionUpdateLogic.lua, lines 51-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_LoadPS5RestartThreshold]
VersionUpdateLogic.LoadPS5RestartThreshold__L51_64 = function()
  if not IsPS5Family() then
    return
  end
  local UGPGConfigUtils = import("GPGConfigUtils")
  local result, thresholdMB = UGPGConfigUtils.GetInt("PS5HotUpdate", "RestartThresholdMB", nil, "Game")
  if result and thresholdMB and 0 < thresholdMB then
    _ps5RestartThresholdMB = thresholdMB
    logerror("[VersionUpdateLogic] PS5 restart threshold loaded: " .. tostring(_ps5RestartThresholdMB) .. " MB")
  else
    _ps5RestartThresholdMB = 1000
    logerror("[VersionUpdateLogic] PS5 restart threshold use default: " .. tostring(_ps5RestartThresholdMB) .. " MB")
  end
end

-- Original source @VersionUpdateLogic.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_SetPS5SSDRestartFlag]
VersionUpdateLogic.SetPS5SSDRestartFlag = function(bValue)
  Facade.ConfigManager:SetBoolean(PS5_SSD_RESTART_FLAG_KEY, bValue)
  logerror("[VersionUpdateLogic] PS5 SSD restart flag set to: " .. tostring(bValue))
end

-- Original source @VersionUpdateLogic.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_GetPS5SSDRestartFlag]
VersionUpdateLogic.GetPS5SSDRestartFlag = function()
  return Facade.ConfigManager:GetBoolean(PS5_SSD_RESTART_FLAG_KEY, false)
end

-- Original source @VersionUpdateLogic.lua, lines 78-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_ExecutePS5Restart]
VersionUpdateLogic.ExecutePS5Restart = function()
  logerror("[VersionUpdateLogic] Executing PS5 application restart for SSD Write Throttling avoidance")
  VersionUpdateLogic._SetPS5SSDRestartFlag(true)
  local UGPConfigSaveBlueprintLibrary = import("GPConfigSaveBlueprintLibrary")
  if UGPConfigSaveBlueprintLibrary and UGPConfigSaveBlueprintLibrary.FlushSaveConfig then
    UGPConfigSaveBlueprintLibrary.FlushSaveConfig()
  end
  local UGameSDKStatics = import("GameSDKStatics")
  local UKismetSystemLibrary = import("KismetSystemLibrary")
  local commandLine = UKismetSystemLibrary.GetCommandLine()
  logerror("[VersionUpdateLogic] Executing PS5 application restart for SSD Write Throttling avoidance, command line: " .. commandLine)
  UGameSDKStatics.StartNewApplication("/app0/eboot.bin", commandLine)
end

-- Original source @VersionUpdateLogic.lua, lines 94-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_CheckPS5RestartForSSDThrottle]
VersionUpdateLogic.CheckPS5RestartForSSDThrottle = function(totalSize)
  if not IsPS5Family() then
    return false
  end
  if _ps5RestartThresholdMB <= 0 then
    return false
  end
  local totalSizeMB = totalSize / 1048576
  logerror("[VersionUpdateLogic] PS5 check restart: download size = " .. string.format("%.1f", totalSizeMB) .. " MB, threshold = " .. tostring(_ps5RestartThresholdMB) .. " MB")
  if totalSizeMB >= _ps5RestartThresholdMB then
    logerror("[VersionUpdateLogic] PS5 download size exceeds threshold, triggering restart flow")
    VersionUpdateLogic._ShowPS5RestartDialog()
    return true
  end
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 113-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_ShowPS5RestartDialog]
VersionUpdateLogic.ShowPS5RestartDialog = function()
  _ps5RestartPending = true
  _ps5RestartTimerHandle = Timer.DelayCall(PS5_RESTART_COUNTDOWN_SEC, function()
    logerror("[VersionUpdateLogic] PS5 restart countdown expired, auto restarting")
    _ps5RestartPending = false
    _ps5RestartTimerHandle = nil
    VersionUpdateLogic._ExecutePS5Restart()
  end)
  Module.GCloudSDK:ShowCommonTip(Module.VersionUpdate.Config.Loc.PS5RestartText, Module.VersionUpdate.Config.Loc.PS5ConfirmRestartText, nil, true, function()
    if _ps5RestartTimerHandle then
      Timer.CancelDelay(_ps5RestartTimerHandle)
      _ps5RestartTimerHandle = nil
    end
    _ps5RestartPending = false
    VersionUpdateLogic._ExecutePS5Restart()
  end, nil, false)
end

-- Original source @VersionUpdateLogic.lua, lines 139-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:IsEnable]
VersionUpdateLogic.IsEnable = function()
  if _dolphinManager == nil then
    return false
  end
  return _dolphinManager:IsEnable() and not IsInEditor()
end

-- Original source @VersionUpdateLogic.lua, lines 152-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:IsSkipByLauncher]
VersionUpdateLogic.IsSkipByLauncher__L152_160 = function()
  local UGameVersionUtils = import("GameVersionUtils")
  local skipUpdateStr = UGameVersionUtils.GetLauncherParamsByKey("skipUpdate")
  if skipUpdateStr == "yes" then
    loginfo("VersionUpdateLogic:IsSkipByLauncher")
    return true
  end
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 163-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:SkipVersionUpdateStep]
VersionUpdateLogic.SkipVersionUpdateStep = function()
  logwarning("VersionUpdateLogic:SkipVersionUpdateStep")
  Module.VersionUpdate:FinishVersionUpdateStep(true)
end

-- Original source @VersionUpdateLogic.lua, lines 169-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_InitVersionUpdateStepSkipList]
VersionUpdateLogic.InitVersionUpdateStepSkipList = function()
  local bIsShipping = VersionUtil.IsShipping()
  _dolphinManager:ClearSkipStepList()
  _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.Extract)
  local bResourceIntegrity = VersionUpdateLogic.VerifyResourceIntegrity()
  if bResourceIntegrity then
    _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.CheckResource)
    loginfo("VersionUpdateLogic._InitVersionUpdateStepSkipList dolphin no need to CheckResource")
  else
    _bNeedUnMountLaunchRes = true
    logerror("VersionUpdateLogic._InitVersionUpdateStepSkipList dolphin need to CheckResource")
  end
  if PLATFORM_ANDROID then
    if not bIsShipping then
      _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.App)
    end
  elseif PLATFORM_OPENHARMONY then
    if not bIsShipping then
      _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.App)
    end
  elseif PLATFORM_IOS then
    if not bIsShipping then
      _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.App)
    end
  elseif PLATFORM_WINDOWS then
    _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.App)
  elseif IsXboxSeries() then
    _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.App)
  elseif IsPS5Family() then
    _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.App)
  end
end

-- Original source @VersionUpdateLogic.lua, lines 208-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:BeginVersionUpdateStep]
VersionUpdateLogic.BeginVersionUpdateStep__L208_228 = function()
  _bNeedUnMountLaunchRes = false
  _bUnMountLaunchResFinish = false
  local bIsShipping = VersionUtil.IsShipping()
  _dolphinManager.EnableDebugLog = not bIsShipping
  _dolphinManager.EnableErrorLog = true
  local version = UGameVersionUtils.GetVersion()
  _dolphinManager.AppUpdateSavePath = AppUpdateSavePath .. "." .. version
  _dolphinManager.ResUpdateSavePath = ResUpdateSavePath .. "/" .. version
  logwarning("ResUpdateSavePath:" .. _dolphinManager.ResUpdateSavePath)
  VersionUpdateLogic._InitVersionUpdateStepSkipList()
  VersionUpdateLogic.CheckUnMountResource()
  _dolphinManager:CreateDolphin()
  VersionUpdateLogic.AddEvents()
  _dolphinManager:PrepareDolphinConfig()
  if IsPS5Family() then
    VersionUpdateLogic._LoadPS5RestartThreshold()
  end
  _dolphinManager:BeginUpdateStep()
end

-- Original source @VersionUpdateLogic.lua, lines 230-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:FinishVersionUpdateStep]
VersionUpdateLogic.FinishVersionUpdateStep = function()
  if not VersionUpdateLogic.IsEnable() then
    return
  end
  VersionUpdateLogic.RemoveEvents()
  _dolphinManager:FinishUpdateStep()
end

-- Original source @VersionUpdateLogic.lua, lines 238-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:AddEvents]
VersionUpdateLogic.AddEvents = function()
  if not VersionUpdateLogic.IsEnable() then
    return
  end
  local dolphinController = _dolphinManager.DolphinController
  if isvalid(dolphinController) then
    dolphinController.OnDolphinUpdateProgressDelegate:Add(VersionUpdateLogic._OnDolphinUpdateProgressDelegate)
  else
    logerror("VersionUpdateLogic.AddEvents dolphinController is nil")
  end
end

-- Original source @VersionUpdateLogic.lua, lines 250-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:RemoveEvents]
VersionUpdateLogic.RemoveEvents = function()
  if not VersionUpdateLogic.IsEnable() then
    return
  end
  local dolphinController = _dolphinManager.DolphinController
  if isvalid(dolphinController) then
    dolphinController.OnDolphinUpdateProgressDelegate:Clear()
  else
    logerror("VersionUpdateLogic.RemoveEvents dolphinController is nil")
  end
end

-- Original source @VersionUpdateLogic.lua, lines 262-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:GetMountFileList].<upvalue:LoadStringFunc>
VersionUpdateLogic.GetMountFileList = function(FileSysPath)
  local ULuaExtension = import("LuaExtension")
  if ULuaExtension.Ext_FileExists(FileSysPath) then
    local IsTrue, String = ULuaExtension.Ext_LoadFileToString("", FileSysPath)
    return String
  end
  return ""
end

-- Original source @VersionUpdateLogic.lua, lines 275-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:VerifyResourceIntegrity]
VersionUpdateLogic.VerifyResourceIntegrity = function()
  local mountFileList = VersionUpdateLogic.GetMountFileList()
  local mountFileListNum = #mountFileList
  if mountFileListNum == 0 then
    logerror("VersionUpdateLogic.VerifyResourceIntegrity dolphin mountFileListNum == 0")
    return false
  end
  local version = UGameVersionUtils.GetVersion()
  local savedDolphinPath = ResUpdateSavePath .. "/" .. version
  local bIsShipping = UGameVersionUtils.IsShipping()
  savedDolphinPath = _gameSDKManager:GetSavedPath(bIsShipping, savedDolphinPath)
  local pakFiles = UFlibPakHelper.ScanPakFilesByPath(savedDolphinPath)
  local dolphinFileList = {}
  for _, value in pairs(pakFiles) do
    if value then
      local fileName = string.match(value, "([^/\\]+)$")
      table.insert(dolphinFileList, fileName)
    end
  end
  for _, value in pairs(mountFileList) do
    local bDolphinFileExsist = table.contains(dolphinFileList, value)
    if not bDolphinFileExsist then
      logerror("VersionUpdateLogic.VerifyResourceIntegrity dolphin not exsist ", value)
      return false
    end
  end
  return true
end

-- Original source @VersionUpdateLogic.lua, lines 307-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:GetMountFileList]
VersionUpdateLogic.GetMountFileList__L307_330 = function()
  local mountFileList = {}
  local bIsShipping = UGameVersionUtils.IsShipping()
  local version = UGameVersionUtils.GetVersion()
  local manifestPath = ResUpdateSavePath .. "/" .. version .. "/Paks/manifest.txt"
  manifestPath = _gameSDKManager:GetSavedPath(bIsShipping, manifestPath)
  local manifest = LoadStringFunc(manifestPath)
  if not manifest then
    logerror("VersionUpdateLogic.GetMountFileList file read fail:", manifestPath)
    return mountFileList
  end
  if string.isempty(manifest) then
    logerror("VersionUpdateLogic.GetMountFileList file read fail manifest is empty")
    return mountFileList
  end
  local fileLines = string.split(manifest, "\n")
  for k, v in pairs(fileLines) do
    local filename = string.trim(v)
    loginfo("VersionUpdateLogic.GetMountFileList filename:", filename)
    table.insert(mountFileList, filename)
  end
  return mountFileList
end

-- Original source @VersionUpdateLogic.lua, lines 332-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:LoadResource]
VersionUpdateLogic.LoadResource = function()
  loginfo("VersionUpdateLogic.LoadResource")
  local version = UGameVersionUtils.GetVersion()
  local savedDolphinPath = ResUpdateSavePath .. "/" .. version
  local mountFileList = VersionUpdateLogic.GetMountFileList()
  local bIsShipping = UGameVersionUtils.IsShipping()
  savedDolphinPath = _gameSDKManager:GetSavedPath(bIsShipping, savedDolphinPath)
  local pakFiles = UFlibPakHelper.ScanPakFilesByPath(savedDolphinPath)
  for _, value in pairs(pakFiles) do
    if value then
      local fileName = string.match(value, "([^/\\]+)$")
      local _, _, build_id = string.find(value, "%d+%.%d+.%d+.%d+.(%d+)_")
      local MoundOrder = build_id or 10
      local bInMountFileList = table.contains(mountFileList, fileName)
      if bInMountFileList then
        local ret = UFlibPakHelper.MountPak(value, MoundOrder, "")
        loginfo("VersionUpdateLogic.LoadResource >> MountPak Dolphin:", value, ",ret:", ret, ",fileName:", fileName)
      else
        loginfo("VersionUpdateLogic.LoadResource >> MountPak Dolphin not in manifest:", value, ",fileName:", fileName)
      end
    end
  end
end

-- Original source @VersionUpdateLogic.lua, lines 367-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CheckUnMountResource]
VersionUpdateLogic.CheckUnMountResource = function()
  loginfo("VersionUpdateLogic.CheckUnMountResource", _bNeedUnMountLaunchRes, _bUnMountLaunchResFinish)
  if _bNeedUnMountLaunchRes and not _bUnMountLaunchResFinish then
    _bUnMountLaunchResFinish = true
    local version = UGameVersionUtils.GetVersion()
    local savedDolphinPath = ResUpdateSavePath .. "/" .. version
    local bIsShipping = UGameVersionUtils.IsShipping()
    savedDolphinPath = _gameSDKManager:GetSavedPath(bIsShipping, savedDolphinPath)
    local pakFiles = UFlibPakHelper.ScanPakFilesByPath(savedDolphinPath)
    for _, value in pairs(pakFiles) do
      local ret = UFlibPakHelper.UnMountPak(value)
      loginfo("VersionUpdateLogic.CheckUnMountResource >> UnMountPak Dolphin:", value, ",ret:", ret)
    end
  end
end

-- Original source @VersionUpdateLogic.lua, lines 384-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:BeginVersionUpdateStep_Debug]
VersionUpdateLogic.BeginVersionUpdateStep_Debug = function()
  local bIsShipping = VersionUtil.IsShipping()
  _dolphinManager:ClearSkipStepList()
  _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.Extract)
  _dolphinManager:AddSkipStep(EDolphinVersionUpdateStep.CheckResource)
  _dolphinManager.EnableDebugLog = true
  _dolphinManager.EnableErrorLog = true
  _dolphinManager.bIsGrayUpdate = false
  _dolphinManager.AppUpdateSavePath = AppUpdateSavePath
  _dolphinManager.ResUpdateSavePath = ResUpdateSavePath
  _dolphinManager.GcloudURLDebug = "pre-download.500638030-1-2.gcloudsvcs.com"
  _dolphinManager.AppVersionDebug = "1.0.0.0"
  _dolphinManager.ResVersionDebug = "1.0.0.0"
  _dolphinManager.DolphinChannelIdDebug = 1003463
  if IsBuildRegionGlobal() then
    _dolphinManager.GcloudURLDebug = "pre-download.200061208-1-2.dmpplat.com"
    _dolphinManager.DolphinChannelIdDebug = 1001639
  elseif IsBuildRegionGA() then
    _dolphinManager.GcloudURLDebug = "pre-download.857531452-1-2.gcloudv2.cros.garena.com"
    _dolphinManager.DolphinChannelIdDebug = 1001240
  end
  _dolphinManager:CreateDolphin()
  VersionUpdateLogic.AddEvents()
  _dolphinManager:PrepareDolphinConfig_Debug()
  _dolphinManager:BeginUpdateStep_Debug(EDolphinVersionUpdateStep.Begin)
end

-- Original source @VersionUpdateLogic.lua, lines 434-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_OnDolphinUpdateProgressDelegate]
VersionUpdateLogic.OnDolphinUpdateProgressDelegate = function(stage, totalSize, curSize)
  loginfo("VersionUpdateLogic._OnDolphinUpdateProgressDelegate >> stage :", stage, ", totalSize :", totalSize, ", curSize :", curSize)
  if IsPS5Family() then
    if stage == Module.VersionUpdate.Config.EVersionUpdateDolphinStage.SourceDownload then
      _ps5DownloadTotalSize = totalSize
    end
    if stage == Module.VersionUpdate.Config.EVersionUpdateDolphinStage.SourceExtract then
      if 0 < _ps5DownloadTotalSize and not _ps5RestartPending then
        local bNeedRestart = VersionUpdateLogic._CheckPS5RestartForSSDThrottle(_ps5DownloadTotalSize)
        if bNeedRestart then
          _ps5DownloadTotalSize = 0
          return
        end
      end
      if _ps5RestartPending then
        return
      end
    end
  end
  if VersionUpdateLogic.CheckShowProgress(stage) then
    Module.GCloudSDK:UpdatePercentFloat(Module.VersionUpdate.Field:GetDownloadPercent() * 100)
    Module.GCloudSDK:UpdateLeftTimeText(Module.VersionUpdate.Field:GetDownloadProgressInfo())
  else
    Module.GCloudSDK:UpdatePercentFloat(100)
    Module.GCloudSDK:UpdateLeftTimeText("")
  end
  Module.VersionUpdate.Field:UpdateProgress(stage, totalSize, curSize)
  Module.VersionUpdate:UpdateProgressDesc()
  if stage == Module.VersionUpdate.Config.EVersionUpdateDolphinStage.SourceExtract then
    Module.GCloudSDK:OnDolphinExtractResource()
  end
end

-- Original source @VersionUpdateLogic.lua, lines 474-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:OnUpdateStep]
VersionUpdateLogic.OnUpdateStep = function(step)
  if step == EDolphinVersionUpdateStep.App then
    Module.GCloudSDK:OnDolphinCheckAppUpdate()
  end
end

-- Original source @VersionUpdateLogic.lua, lines 481-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:IsAppStoreDownload]
VersionUpdateLogic.IsAppStoreDownload = function()
  if IsBuildRegionCN() then
    if PLATFORM_IOS then
      return true
    elseif PLATFORM_OPENHARMONY then
      return true
    end
  elseif PLATFORM_ANDROID then
    local bIsAAB = UGameVersionUtils.IsAndroidAppBundle()
    if bIsAAB then
      return true
    elseif IsBuildRegionGlobal() and IsChannelStoreAPK() then
      return true
    else
      return false
    end
  elseif PLATFORM_IOS then
    return true
  end
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 515-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:ShowUpdateAnnounceWindow]
VersionUpdateLogic.ShowUpdateAnnounceWindow = function(versionStr, bIsForceUpdate, bIsAppUpdate, bIsWifi, downloadSize)
  logwarning("VersionUpdateLogic.ShowUpdateConfirmWindow >> versionStr :", versionStr, "bIsForceUdpate: ", tostring(bIsForceUpdate), "bIsAppUpdate:", tostring(bIsAppUpdate), "bIsWifi: ", tostring(bIsWifi), "downloadSize:", tostring(downloadSize))
  if not bIsAppUpdate then
    _bNeedUnMountLaunchRes = true
    VersionUpdateLogic.CheckUnMountResource()
  end
  if IsConsole() then
    if IsPS5Family() and VersionUpdateLogic.IsPreCleaning() then
      VersionUpdateLogic.CleanupDolphinResVersion()
      local freeSpace = litePackageMgr:GetDeviceFreeSpace()
      logerror("ShowUpdateConfirmWindow >> PShowUpdateAnnounceWindow check ps5 space free " .. freeSpace)
    end
    VersionUpdateLogic.OnAnnounceConfirmCallback(true)
    return
  end
  if IsHD() then
    VersionUpdateLogic.OnAnnounceConfirmCallback(true)
    return
  end
  versionStr = versionStr or ""
  downloadSize = downloadSize or 0
  local bIsDownloadSizeExceed = downloadSize > WifiDownloadSize * 1024 * 1024
  local downloadSizeStr = Module.VersionUpdate.Field:GetSizeStr(downloadSize)
  local newVersionDesc = "%s%s"
  local bIsForceOpen = false
  if bIsAppUpdate then
    local bIsAppStoreDownload = VersionUpdateLogic.IsAppStoreDownload()
    loginfo("ShowUpdateConfirmWindow >> bIsAppStoreDownload :", bIsAppStoreDownload)
    bIsForceOpen = true
    if bIsAppStoreDownload then
      if bIsForceUpdate then
        newVersionDesc = Module.VersionUpdate.Config.Loc.UpdateNewAppVersionForceAppStoreUpdate
      else
        newVersionDesc = Module.VersionUpdate.Config.Loc.UpdateNewAppVersionOptionalAppStoreUpdate
      end
      newVersionDesc = string.format(newVersionDesc, versionStr)
    else
      if bIsForceUpdate then
        newVersionDesc = Module.VersionUpdate.Config.Loc.UpdateNewAppVersionForceUpdate
      else
        newVersionDesc = Module.VersionUpdate.Config.Loc.UpdateNewAppVersionOptionalUpdate
      end
      newVersionDesc = string.format(newVersionDesc, versionStr, downloadSizeStr)
    end
  else
    bIsForceOpen = bIsDownloadSizeExceed and not bIsWifi
    if bIsForceUpdate then
      newVersionDesc = Module.VersionUpdate.Config.Loc.UpdateNewResVersionForceUpdate
    else
      newVersionDesc = Module.VersionUpdate.Config.Loc.UpdateNewResVersionOptionalUpdate
    end
    newVersionDesc = string.format(newVersionDesc, versionStr, downloadSizeStr)
  end
  loginfo("ShowUpdateConfirmWindow >> bIsForceOpen :", bIsForceOpen)
  if IsMobile() and not bIsWifi then
    newVersionDesc = newVersionDesc .. Module.VersionUpdate.Config.Loc.UpdateDownloadWifi
  end
  if Module.VersionUpdate:CheckShowAppCDNInfoWindow() then
    return
  end
  if Module.VersionUpdate:CheckShowCDNAnnounceWindow() then
    return
  end
  local listenerHandle
  listenerHandle = Module.GCloudSDK.Config.Events.evtOnLoadAnnounceData:AddListener(function()
    Module.GCloudSDK.Config.Events.evtOnLoadAnnounceData:RemoveListenerByHandle(listenerHandle)
    Module.VersionUpdate:ShowAnnounceStep(newVersionDesc, bIsForceUpdate, bIsForceOpen, bIsAppUpdate, versionStr, downloadSizeStr)
  end, self)
  Module.GCloudSDK:LoadNoticeData()
end

-- Original source @VersionUpdateLogic.lua, lines 604-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:ShowUpdateConfirmWindow]
VersionUpdateLogic.ShowUpdateConfirmWindow = function(updateDesc, bIsForceUpdate)
  local title = Module.VersionUpdate.Config.Loc.UpdateConfirmWindowTittle
  local text = updateDesc
  local cancelTxt = Module.VersionUpdate.Config.Loc.UpdateConfirmWindowCancel
  local confirmTxt = Module.VersionUpdate.Config.Loc.UpdateConfirmWindowConfirm

  local function confirmHandle()
    _dolphinManager:OnUpdateConfirmWindowCallBack(true)
  end

  local function cancelHandle()
    _dolphinManager:OnUpdateConfirmWindowCallBack(false)
  end

  Module.GCloudSDK:ShowCommonTip(text, confirmTxt, cancelTxt, false, confirmHandle, cancelHandle)
end

-- Original source @VersionUpdateLogic.lua, lines 621-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:OnAnnounceConfirmCallback]
VersionUpdateLogic.OnAnnounceConfirmCallback = function(bIsConfirm)
  bIsConfirm = bIsConfirm or false
  _dolphinManager:OnAnnounceConfirmWindowCallBack(bIsConfirm)
end

-- Original source @VersionUpdateLogic.lua, lines 627-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:GetErrorText]
VersionUpdateLogic.GetErrorText = function(errorCode, errorType)
  local text = ""
  if 10000 < errorCode and errorCode < 99999 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[errorCode] or ""
  elseif errorCode == 154140709 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[154140709] or ""
  elseif errorCode == 289407004 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[289407004] or ""
  elseif errorCode == 353501190 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[353501190] or ""
  elseif errorCode == 422576143 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[422576143] or ""
  elseif errorCode == 554696704 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[554696704] or ""
  elseif errorCode == 555745297 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[555745297] or ""
  elseif 154140673 <= errorCode and errorCode <= 154140697 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[154140673] or ""
  elseif 158334977 <= errorCode and errorCode <= 158335076 then
    text = Module.VersionUpdate.Config.Loc.ErrorCodeText[158334977] or ""
  elseif errorType and 0 < errorType then
    text = Module.VersionUpdate.Config.Loc.ErrorTypeText[errorType] or ""
  else
    text = Module.VersionUpdate.Config.Loc.ErrorDefaultText
  end
  if string.isempty(text) then
    text = Module.VersionUpdate.Config.Loc.ErrorDefaultText
  end
  text = text .. "(" .. errorCode .. ")"
  return text
end

-- Original source @VersionUpdateLogic.lua, lines 664-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:IsAppUpdate]
VersionUpdateLogic.IsAppUpdate = function()
  if IsMobile() then
    local EDolphinVersionUpdateStep = import("EDolphinVersionUpdateStep")
    return Module.VersionUpdate.Field:GetUpdateStep() == EDolphinVersionUpdateStep.App
  end
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 673-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:IsFatalError]
VersionUpdateLogic.IsFatalError = function(errorCode, errorType)
  if IsMobile() and VersionUpdateLogic.IsAppUpdate() and not VersionUpdateLogic.IsAppStoreDownload() then
    return true
  end
  if errorType == Module.VersionUpdate.Config.EErrorType.NoSpace then
    return true
  elseif errorType == Module.VersionUpdate.Config.EErrorType.NotSupportUpdate then
    return true
  elseif errorType == Module.VersionUpdate.Config.EErrorType.CurNetNotSupportUpdate then
    return true
  end
  local fatalErrorList = {
    10001,
    10002,
    10003,
    10004,
    10005,
    10006,
    289407004,
    555745297
  }
  return table.contains(fatalErrorList, errorCode)
end

-- Original source @VersionUpdateLogic.lua, lines 705-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:ShowUpdateFailWindow]
VersionUpdateLogic.ShowUpdateFailWindow = function(errorCode, errorType)
  local text = VersionUpdateLogic.GetErrorText(errorCode, errorType)
  local title = Module.VersionUpdate.Config.Loc.UpdateFailWindowTittle
  local cancelTxt = Module.VersionUpdate.Config.Loc.UpdateFailWindowCancel
  local confirmTxt = Module.VersionUpdate.Config.Loc.UpdateFailWindowConfirm
  local isFatalError = VersionUpdateLogic.IsFatalError(errorCode, errorType)

  local function confirmHandle()
    if isFatalError then
      if errorCode == 10003 then
        VersionUpdateLogic._TryFileSystemFix()
      end
      _dolphinManager:OnUpdateFailWindowCallBack(true)
    else
      _dolphinManager:OnUpdateFailWindowCallBack(false)
    end
  end

  local function cancelHandle()
    _dolphinManager:OnUpdateFailWindowCallBack(false)
  end

  if not VersionUtil.IsShipping() then
    text = text .. Module.VersionUpdate.Config.Loc.UpdateFailWindowFailFinishDebugDesc
    
    function confirmHandle()
      logwarning("VersionUpdateLogic:ShowUpdateFailWindow fail skip dev")
      _dolphinManager:OnUpdateFailWindowCallBack(false)
    end
  end
  local onlyConfirmBtn = true
  Module.GCloudSDK:ShowCommonTip(text, confirmTxt, cancelTxt, onlyConfirmBtn, confirmHandle, cancelHandle)
end

-- Original source @VersionUpdateLogic.lua, lines 736-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:ShowAppCDNInfoWindow]
VersionUpdateLogic.ShowAppCDNInfoWindow = function(notice, url)
  local title = Module.VersionUpdate.Config.Loc.UpdateFailWindowTittle
  local text = notice
  local cancelTxt = Module.VersionUpdate.Config.Loc.UpdateFailWindowCancel
  local confirmTxt = Module.VersionUpdate.Config.Loc.UpdateFailWindowConfirm

  local function confirmHandle()
    Module.GCloudSDK:OpenUrl(url, 1, true, false, nil, true)
  end

  Module.GCloudSDK:ShowCommonTip(text, confirmTxt, cancelTxt, true, confirmHandle, nil, false)
end

-- Original source @VersionUpdateLogic.lua, lines 749-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CheckShowAppCDNInfoWindow]
VersionUpdateLogic.CheckShowAppCDNInfoWindow = function()
  local CDNInfoManager = UCDNInfoManager.GetCDNInfoMgrIns(GetGameInstance())
  if CDNInfoManager and CDNInfoManager:GetInited() then
    local appUpdateInfo = CDNInfoManager:GetAppUpdateInfo()
    if appUpdateInfo and appUpdateInfo.bIsUsable and not string.isempty(appUpdateInfo.Notice) and not string.isempty(appUpdateInfo.Url) then
      VersionUpdateLogic.ShowAppCDNInfoWindow(appUpdateInfo.Notice, appUpdateInfo.Url)
      return true
    end
  end
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 761-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:_TryFileSystemFix]
VersionUpdateLogic.TryFileSystemFix = function()
  logerror("VersionUpdateLogic._TryFileSystemFix")
  if PLATFORM_ANDROID then
    local ULuaExtension = import("LuaExtension")
    local path = FPaths.ProjectPersistentDownloadDir()
    if ULuaExtension.Ext_DirectoryExists(path) then
      local bFixed = true
      local fixFunc = "os.rename"
      local idx = 1
      local newFilesName = path .. idx
      while ULuaExtension.Ext_DirectoryExists(newFilesName) and idx < 10 do
        newFilesName = newFilesName .. "1"
        idx = idx + 1
      end
      local bRenamed, renameErr = os.rename(path, newFilesName)
      logerror("VersionUpdateLogic._TryFileSystemFix >>>>>>>>> filesPath:", path, ", newFilesPath:", newFilesName, ", bRenamed:", bRenamed, ", Err:", renameErr)
      if not bRenamed then
        local bRemoved, removeErr = os.remove(path)
        fixFunc = "os.remove"
        logerror("VersionUpdateLogic._TryFileSystemFix >>>>>>>>> remove path, bRemoved:", bRemoved, ", Err:", removeErr)
        if not bRemoved then
          ULuaExtension.DeleteMoLiDirectoryRecursivelyByPath(path)
          fixFunc = "DeleteMoLiDirectoryRecursivelyByPath"
          local bFileExists = ULuaExtension.Ext_DirectoryExists(path)
          logerror("VersionUpdateLogic._TryFileSystemFix >>>>>>>>> DeleteMoLiDirectoryRecursivelyByPath, bFileExists:", bFileExists)
          if bFileExists then
            ULuaExtension.Ext_DeleteDirectory(path, true, true)
            fixFunc = "Ext_DeleteDirectory"
            bFileExists = ULuaExtension.Ext_DirectoryExists(path)
            logerror("VersionUpdateLogic._TryFileSystemFix >>>>>>>>> Ext_DirectoryExists, bFileExists:", bFileExists)
            if bFileExists then
              fixFunc = "noFix"
              bFixed = false
            end
          end
        end
      end
      logerror("VersionUpdateLogic._TryFileSystemFix >>>>>>>>> bFilesFixed:", bFixed, ", fixFunc:", fixFunc)
      local traceStr = "bManualFixed:" .. tostring(bFixed) .. ",idx:" .. idx
      local UDFMCrashSight = import("DFMCrashSight")
      UDFMCrashSight.ReportException(6, "VersionUpdateLogicLuaSourceFix", fixFunc, traceStr, "{\"tracelyl\":\"errorlyl\"}", false)
      return bFixed
    end
    return true
  end
end

-- Original source @VersionUpdateLogic.lua, lines 809-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CheckShowCDNAnnounceInfo]
VersionUpdateLogic.CheckShowCDNAnnounceInfo = function()
  local CDNInfoManager = UCDNInfoManager.GetCDNInfoMgrIns(GetGameInstance())
  if CDNInfoManager and CDNInfoManager:GetInited() then
    local announcementData = CDNInfoManager:GetCDNNoticeInfo()
    loginfo("[AnnounceContent]", announcementData.Content)
    if announcementData and announcementData.bIsUsable and not string.isempty(announcementData.Content) then
      local content = VersionUpdateLogic.ConvertCDNAnnounce2NoticeInfo(announcementData)
      local noticeType = announcementData.NoticeType
      if noticeType == 1000 then
        Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginShow:Invoke(content, nil, nil)
      elseif noticeType == 1001 then
        Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginShow:Invoke(nil, content, nil)
      else
        Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginShow:Invoke(nil, nil, content)
      end
      Module.GCloudSDK.Config.Events.evtOnAnnouncementFinishPanel:Invoke(0)
      return true
    end
  end
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 834-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:ConvertCDNAnnounce2NoticeInfo]
VersionUpdateLogic.ConvertCDNAnnounce2NoticeInfo = function(cdnAnnounceData)
  local extraJson = string.format("{\"Version\":\"%s\"}", tostring(cdnAnnounceData.Version))
  local content = {
    [1] = {
      textInfo = {
        noticeTitle = cdnAnnounceData.Title,
        noticeContent = cdnAnnounceData.Content
      },
      contentType = 1,
      extraJson = extraJson
    }
  }
  return content
end

-- Original source @VersionUpdateLogic.lua, lines 852-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CheckShowProgress]
VersionUpdateLogic.CheckShowProgress = function(stage)
  if stage == Module.VersionUpdate.Config.EVersionUpdateDolphinStage.ApkUpdateDownDiffFile or stage == Module.VersionUpdate.Config.EVersionUpdateDolphinStage.ApkUpdateDownFullApk or stage == Module.VersionUpdate.Config.EVersionUpdateDolphinStage.SourceDownload then
    return true
  end
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 865-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:GetErrorCode]
VersionUpdateLogic.GetErrorCode = function()
  if _dolphinManager then
    return _dolphinManager:GetErrorCode()
  end
  return 0
end

-- Original source @VersionUpdateLogic.lua, lines 874-879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:GetErrorType]
VersionUpdateLogic.GetErrorType = function()
  if _dolphinManager then
    return _dolphinManager:GetErrorType()
  end
  return 0
end

-- Original source @VersionUpdateLogic.lua, lines 882-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:IsPreCleaning]
VersionUpdateLogic.IsPreCleaning = function()
  return false
end

-- Original source @VersionUpdateLogic.lua, lines 888-894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CleanupDirectory]
VersionUpdateLogic.CleanupDirectory = function(folderPath)
  local expansionFolderPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(folderPath, "")
  if ULuaExtension.Ext_DirectoryExists(expansionFolderPath) then
    logerror("[VersionUpdateLogic] Cleanup directory " .. expansionFolderPath)
    ULuaExtension.DeleteMoLiDirectoryRecursivelyByPath(expansionFolderPath)
  end
end

-- Original source @VersionUpdateLogic.lua, lines 898-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CleanupFile]
VersionUpdateLogic.CleanupFile = function(filePath)
  local expansionFilePath = UBlueprintPathsLibrary.ConvertRelativePathToFull(filePath, "")
  if ULuaExtension.Ext_FileExists(expansionFilePath) then
    logerror("[VersionUpdateLogic] Cleanup file " .. expansionFilePath)
    os.remove(expansionFilePath)
  end
end

-- Original source @VersionUpdateLogic.lua, lines 910-933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CleanupDolphinCures]
VersionUpdateLogic.CleanupDolphinCures = function()
  if IsPS5Family() and VersionUpdateLogic._GetPS5SSDRestartFlag() then
    logerror("[VersionUpdateLogic] PS5 SSD restart detected, skipping cures cleanup to preserve Dolphin resume data")
    VersionUpdateLogic._SetPS5SSDRestartFlag(false)
    return
  end
  local dolphinPath = FPaths.ProjectPersistentDownloadDir() .. "dolphin/"
  dolphinPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(dolphinPath, "")
  if ULuaExtension.Ext_DirectoryExists(dolphinPath) then
    local files = {}
    files = ULuaExtension.Ext_FindFilesRecursive(files, dolphinPath, "*.cures", true, false, false)
    if 0 < #files then
      for k, v in pairs(files) do
        logerror("[VersionUpdateLogic] Find cures to clean " .. v)
        VersionUpdateLogic.CleanupFile(v)
      end
    end
  else
    logerror("[VersionUpdateLogic] Dolphin directory does not exist")
  end
end

-- Original source @VersionUpdateLogic.lua, lines 936-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CleanupDolphinAppVersion]
VersionUpdateLogic.CleanupDolphinAppVersion = function()
  local currentVersion = UGameVersionUtils.GetVersion()
  local dolphinPath = FPaths.ProjectPersistentDownloadDir() .. "dolphin/"
  dolphinPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(dolphinPath, "")
  if ULuaExtension.Ext_DirectoryExists(dolphinPath) then
    local files = {}
    files = ULuaExtension.Ext_FindFilesRecursive(files, dolphinPath, "*", false, true, false)
    if 0 < #files then
      for k, v in pairs(files) do
        if string.find(v, currentVersion) == nil then
          logerror("[VersionUpdateLogic] Cleanup dolphin old version directory " .. v)
          VersionUpdateLogic.CleanupDirectory(v)
        end
      end
    end
  else
    logerror("[VersionUpdateLogic] Dolphin directory does not exist")
  end
end

-- Original source @VersionUpdateLogic.lua, lines 957-972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CleanupDolphinAllVersion]
VersionUpdateLogic.CleanupDolphinAllVersion = function()
  local dolphinPath = FPaths.ProjectPersistentDownloadDir() .. "dolphin/"
  dolphinPath = UBlueprintPathsLibrary.ConvertRelativePathToFull(dolphinPath, "")
  if ULuaExtension.Ext_DirectoryExists(dolphinPath) then
    local files = {}
    files = ULuaExtension.Ext_FindFilesRecursive(files, dolphinPath, "*", false, true, false)
    if 0 < #files then
      for k, v in pairs(files) do
        logerror("[VersionUpdateLogic] Cleanup dolphin directory " .. v)
        VersionUpdateLogic.CleanupDirectory(v)
      end
    end
  else
    logerror("[VersionUpdateLogic] Dolphin directory does not exist")
  end
end

-- Original source @VersionUpdateLogic.lua, lines 975-981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.Logic.VersionUpdateLogic][string:CleanupDolphinResVersion]
VersionUpdateLogic.CleanupDolphinResVersion = function()
  logerror("[VersionUpdateLogic] Check res version current: " .. UGameVersionUtils.GetResVersion() .. " new: " .. UGameVersionUtils.GetResNewVersion())
  if UGameVersionUtils.GetResNewVersion() ~= UGameVersionUtils.GetResVersion() then
    logerror("[VersionUpdateLogic] Res version change, force cleanup dolphin")
    VersionUpdateLogic.CleanupDolphinAllVersion()
  end
end

return VersionUpdateLogic
