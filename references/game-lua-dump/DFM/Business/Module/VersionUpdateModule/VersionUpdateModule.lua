-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VersionUpdateModule.VersionUpdateModule
-- Debug sources: @VersionUpdateModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VersionUpdateModule = {}

-- Original source @VersionUpdateModule.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:SetUpdateState].<upvalue:loginfo>
VersionUpdateModule.SetUpdateState = function(...)
  SdkUtil.LogInfo("dolphin", ...)
end

-- Original source @VersionUpdateModule.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:FinishVersionUpdateStep].<upvalue:logwarning>
VersionUpdateModule.FinishVersionUpdateStep = function(...)
  SdkUtil.LogWarning("dolphin", ...)
end

-- Original source @VersionUpdateModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:OnAppVersionChange].<upvalue:logerror>
VersionUpdateModule.OnAppVersionChange = function(...)
  SdkUtil.LogError("dolphin", ...)
end

-- Original source @VersionUpdateModule.lua, lines 36-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:OnInitModule]
VersionUpdateModule.OnInitModule = function(self)
end

-- Original source @VersionUpdateModule.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:OnLoadModule]
VersionUpdateModule.OnLoadModule = function(self)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnLaunchToLogin_OnAppVersionChange:Add(self.OnAppVersionChange, self)
end

-- Original source @VersionUpdateModule.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:OnUnloadModule]
VersionUpdateModule.OnUnloadModule = function(self)
  Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginVersionUpdate:RemoveListener(self.BeginUpdateGame, self)
  Module.GCloudSDK.Config.Events.evtOnAnnouncementFinishPanel:RemoveListener(self.OnAnnouncementFinishPanel, self)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnLaunchToLogin_OnAppVersionChange:Remove(self.OnAppVersionChange, self)
end

-- Original source @VersionUpdateModule.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:OnAppVersionChange]
VersionUpdateModule.OnAppVersionChange__L64_70 = function(self)
  logerror("VersionUpdateModule:OnAppVersionChange")
  local toWriteAppversion = UGameVersionUtils.ToWriteGameAppVersionStr
  logerror("VersionUpdateModule:OnAppVersionChange() toWriteAppversion:" .. toWriteAppversion)
  Facade.ConfigManager:SetString("LastAppVersionForPuffer", toWriteAppversion)
end

-- Original source @VersionUpdateModule.lua, lines 73-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:OnAnnouncementFinishPanel]
VersionUpdateModule.OnAnnouncementFinishPanel = function(self, contentType, bConfirm)
  logwarning("VersionUpdateModule:OnAnnouncementFinishPanel", contentType, bConfirm)
  Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginVersionUpdate:RemoveListener(self.BeginUpdateGame, self)
  Module.GCloudSDK.Config.Events.evtOnAnnouncementFinishPanel:RemoveListener(self.OnAnnouncementFinishPanel, self)
  if contentType == EAnnounceContentType.ForceUpdate then
    if bConfirm then
      VersionUpdateLogic.OnAnnounceConfirmCallback(true)
    else
      local UKismetSystemLibrary = import("KismetSystemLibrary")
      local EQuitPreference = import("EQuitPreference")
      UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
    end
    return
  end
  if contentType == EAnnounceContentType.ShouldUpdate then
    if bConfirm then
      VersionUpdateLogic.OnAnnounceConfirmCallback(true)
    else
      VersionUpdateLogic.OnAnnounceConfirmCallback(false)
    end
    return
  end
  VersionUpdateLogic.OnAnnounceConfirmCallback(true)
end

-- Original source @VersionUpdateModule.lua, lines 116-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:ShowAnnounceStep]
VersionUpdateModule.ShowAnnounceStep = function(self, newVersionDesc, bIsForceUpdate, bIsForceOpen, bIsAppUpdate, versionStr, downloadSizeStr)
  Module.GCloudSDK.Config.Events.evtOnLoadAnnounceData:RemoveListener(self.ShowAnnounceStep, self)
  if bIsForceUpdate then
    local ret = Module.GCloudSDK:OpenAnnouncePanel(EAnnounceContentType.ForceUpdate, false, newVersionDesc, bIsForceOpen, bIsAppUpdate, versionStr, downloadSizeStr)
    if ret then
      Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginVersionUpdate:AddListener(self.BeginUpdateGame, self)
      Module.GCloudSDK.Config.Events.evtOnAnnouncementFinishPanel:AddListener(self.OnAnnouncementFinishPanel, self)
      return
    end
    self:OnAnnouncementFinishPanel(EAnnounceContentType.ForceUpdate, true)
  else
    local ret = Module.GCloudSDK:OpenAnnouncePanel(EAnnounceContentType.ShouldUpdate, false, newVersionDesc, bIsForceOpen, bIsAppUpdate, versionStr, downloadSizeStr)
    if ret then
      Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginVersionUpdate:AddListener(self.BeginUpdateGame, self)
      Module.GCloudSDK.Config.Events.evtOnAnnouncementFinishPanel:AddListener(self.OnAnnouncementFinishPanel, self)
      return
    end
    self:OnAnnouncementFinishPanel(EAnnounceContentType.ShouldUpdate, true)
  end
end

-- Original source @VersionUpdateModule.lua, lines 152-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:BeginVersionUpdateStep]
VersionUpdateModule.BeginVersionUpdateStep = function(self)
  logwarning("[VersionUpdate] BeginVersionUpdateStep >> isDebugMode:", tostring(self:IsDebugMode()))
  if IsPS5Family() then
    logerror("[VersionUpdate] PS5 clean download0 before version update")
    VersionUpdateLogic.CleanupDirectory(FPaths.ProjectPersistentDownloadDir() .. ".gcloud/")
    VersionUpdateLogic.CleanupDirectory(FPaths.ProjectPersistentDownloadDir() .. "intl/log/")
    VersionUpdateLogic.CleanupDolphinCures()
    VersionUpdateLogic.CleanupDolphinAppVersion()
    local freeSpace = litePackageMgr:GetDeviceFreeSpace()
    logerror("[VersionUpdate] Precheck before version update, device space free " .. freeSpace)
  end
  if self:IsDebugMode() then
    VersionUpdateLogic.BeginVersionUpdateStep_Debug()
  else
    VersionUpdateLogic.BeginVersionUpdateStep()
  end
end

-- Original source @VersionUpdateModule.lua, lines 174-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:BeginVersionUpdate]
VersionUpdateModule.BeginVersionUpdate = function(self)
  if not self:IsEnable() then
    logwarning("[VersionUpdate] VersionUpdateModule:BeginVersionUpdate not enable, skip version update")
    VersionUpdateLogic.SkipVersionUpdateStep()
    return
  end
  if VersionUpdateLogic.IsSkipByLauncher() then
    logwarning("[VersionUpdate] VersionUpdateModule:BeginVersionUpdate skip version update by launcher")
    VersionUpdateLogic.SkipVersionUpdateStep()
    return
  end
  self:BeginVersionUpdateStep()
end

-- Original source @VersionUpdateModule.lua, lines 192-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:OnlyShowMainPanel]
VersionUpdateModule.OnlyShowMainPanel = function(self)
  logwarning("VersionUpdateModule:OnlyShowMainPanel")
end

-- Original source @VersionUpdateModule.lua, lines 197-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:CloseMainPanel]
VersionUpdateModule.CloseMainPanel = function(self)
  logwarning("[VersionUpdate] VersionUpdateModule.CloseMainPanel...")
end

-- Original source @VersionUpdateModule.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:IsEnable]
VersionUpdateModule.IsEnable = function(self)
  return VersionUpdateLogic.IsEnable()
end

-- Original source @VersionUpdateModule.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:IsDebugMode]
VersionUpdateModule.IsDebugMode = function(self)
  return VersionUpdateLogic.IsDebugMode()
end

-- Original source @VersionUpdateModule.lua, lines 212-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:BeginUpdateGame]
VersionUpdateModule.BeginUpdateGame = function(self)
  logwarning("[VersionUpdate] BeginUpdateGame >> isDebugMode:", tostring(self:IsDebugMode()))
  Module.GCloudSDK.Config.Events.evtOnAnnouncementBeginVersionUpdate:RemoveListener(self.BeginUpdateGame, self)
  Module.GCloudSDK.Config.Events.evtOnAnnouncementFinishPanel:RemoveListener(self.OnAnnouncementFinishPanel, self)
  VersionUpdateLogic.OnAnnounceConfirmCallback(true)
end

-- Original source @VersionUpdateModule.lua, lines 222-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:FinishVersionUpdateStep]
VersionUpdateModule.FinishVersionUpdateStep__L222_304 = function(self, bSuc)
  logwarning("[VersionUpdate] FinishVersionUpdateStep >> suc :", tostring(bSuc))
  Module.GCloudSDK:UpdatePercentFloat(100)
  self:ShowProgressbar(false)
  local errorCode = VersionUpdateLogic.GetErrorCode()
  local errortype = VersionUpdateLogic.GetErrorType()
  local isFatalError = VersionUpdateLogic.IsFatalError(errorCode, errortype)
  VersionUpdateLogic.FinishVersionUpdateStep()
  if bSuc and not IsInEditor() then
    VersionUpdateLogic.LoadResource()
    UGameVersionUtils.UpdateStringTableVersion()
  end
  self:CloseMainPanel()
  local DFGameLaunchManager = import("DFGameLaunchManager").GetGameLaunchManager(GetGameInstance())
  local ELaunchStepResult = import("ELaunchStepResult")
  if bSuc then
    if bRestartLua then
      UDFMGameplayGlobalDelegates.Get(GetWorld()):OnVersionUpdateEnd(false, "RestartLua")
    else
      UDFMGameplayGlobalDelegates.Get(GetWorld()):OnVersionUpdateEnd(true, "")
    end
    if PLATFORM_ANDROID and ApmUtil.DoesDeviceNeedToReboot() then
      logwarning("[cobyli] VersionUpdateModule DoesDeviceNeedToReboot return true")
      local HasRebooted = Facade.ConfigManager:GetBoolean("HasRebootedAfterUpdate", false)
      if not HasRebooted then
        Facade.ConfigManager:SetBoolean("HasRebootedAfterUpdate", true)
        local NeedToRebootText = NSLOCTEXT("VersionUpdateModule", "Lua_EntranceFlow_NeedReboot", "亲爱的干员，游戏更新完毕，请您重新启动游戏以使更新生效。")
        local ConfirmQuitGame = NSLOCTEXT("VersionUpdateModule", "Lua_EntranceFlow_QuitGame", "确定")
        Module.GCloudSDK:ShowCommonTip(NeedToRebootText, ConfirmQuitGame, nil, true, function()
          local EQuitPreference = import("EQuitPreference")
          UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
        end, nil, false)
        return
      end
    end
    if DFGameLaunchManager then
      DFGameLaunchManager:FinishStep("VersionUpdate", ELaunchStepResult.ELSR_Success, "")
    end
    if REGION_OVERSEAS then
      local ok, Tracker = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS")
      if ok and Tracker and Tracker.ReportLaunchStep_VersionUpdate then
        Tracker.ReportLaunchStep_VersionUpdate()
      end
    end
  elseif isFatalError then
    if DFGameLaunchManager then
      DFGameLaunchManager:FinishStep("VersionUpdate", ELaunchStepResult.ELSR_Failed, tostring(errorCode))
    end
  elseif DFGameLaunchManager then
    DFGameLaunchManager:FinishStep("VersionUpdate", ELaunchStepResult.ELSR_Warning, tostring(errorCode))
  end
end

-- Original source @VersionUpdateModule.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:ShowUpdateAnnounceWindow]
VersionUpdateModule.ShowUpdateAnnounceWindow = function(self, versionStr, bIsForceUpdate, bIsAppUpdate, bIsWifi, downloadSize)
  VersionUpdateLogic.ShowUpdateAnnounceWindow(versionStr, bIsForceUpdate, bIsAppUpdate, bIsWifi, downloadSize)
end

-- Original source @VersionUpdateModule.lua, lines 317-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:ShowUpdateConfirmWindow]
VersionUpdateModule.ShowUpdateConfirmWindow = function(self, updateDesc, bIsForceUpdate)
  logwarning("[VersionUpdate] ShowUpdateConfirmWindow >> updateDesc :", updateDesc, "bIsForceUdpate: ", tostring(bIsForceUpdate))
  VersionUpdateLogic.ShowUpdateConfirmWindow(updateDesc, bIsForceUpdate)
end

-- Original source @VersionUpdateModule.lua, lines 325-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:ShowUpdateFailWindow]
VersionUpdateModule.ShowUpdateFailWindow = function(self, errorCode, errorType)
  logwarning("[VersionUpdate] ShowUpdateFailWindow >>errorCode:", errorCode, " >> errorType :", errorType)
  VersionUpdateLogic.ShowUpdateFailWindow(errorCode, errorType)
end

-- Original source @VersionUpdateModule.lua, lines 332-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:ShowProgressbar]
VersionUpdateModule.ShowProgressbar = function(self, bShow)
  loginfo("[VersionUpdate] ShowProgressbar >> bShow :", bShow)
  Module.GCloudSDK:UpdateLeftTimeVisibility(bShow)
end

-- Original source @VersionUpdateModule.lua, lines 339-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:SetUpdateStep]
VersionUpdateModule.SetUpdateStep = function(self, step)
  loginfo("[VersionUpdate] SetUpdateStep >> step :", step)
  Module.VersionUpdate.Field:SetUpdateStep(step)
  VersionUpdateLogic.OnUpdateStep(step)
  self:UpdateProgressDesc()
end

-- Original source @VersionUpdateModule.lua, lines 348-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:SetUpdateState]
VersionUpdateModule.SetUpdateState__L348_365 = function(self, state)
  loginfo("[VersionUpdate] SetUpdateState >> state :", state)
  Module.VersionUpdate.Field:SetUpdateState(state)
  self:ShowProgressbar(state == Module.VersionUpdate.Config.EVersionUpdateState.Downloading)
  self:UpdateProgressDesc()
  if IsPS5Family() and state == Module.VersionUpdate.Config.EVersionUpdateState.Failed then
    logerror("[VersionUpdate] Update failed, cleanup dolphin on ps5")
    VersionUpdateLogic.CleanupDolphinAllVersion()
    VersionUpdateLogic.CleanupDirectory(FPaths.ProjectPersistentDownloadDir() .. "ue4game/deltaforce/deltaforce/saved/cdn/")
    local freeSpace = litePackageMgr:GetDeviceFreeSpace()
    logerror("[VersionUpdate] Failed check ps5 space free " .. freeSpace)
  end
end

-- Original source @VersionUpdateModule.lua, lines 368-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:UpdateProgressDesc]
VersionUpdateModule.UpdateProgressDesc = function(self)
  if Module.VersionUpdate.Field:CheckNeedUpdateProgressDesc() then
    Module.GCloudSDK:UpdateLoadingTips(Module.VersionUpdate.Field:GetProgressDesc())
    Module.VersionUpdate.Field:FinishUpdateProgressDesc()
  end
end

-- Original source @VersionUpdateModule.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:PrepareRestartLua]
VersionUpdateModule.PrepareRestartLua = function(self)
  bRestartLua = true
end

-- Original source @VersionUpdateModule.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:CheckShowAppCDNInfoWindow]
VersionUpdateModule.CheckShowAppCDNInfoWindow = function(self)
  return VersionUpdateLogic.CheckShowAppCDNInfoWindow()
end

-- Original source @VersionUpdateModule.lua, lines 386-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:CheckShowCDNAnnounceWindow]
VersionUpdateModule.CheckShowCDNAnnounceWindow = function(self)
  return VersionUpdateLogic.CheckShowCDNAnnounceInfo()
end

-- Original source @VersionUpdateModule.lua, lines 391-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateModule][string:IsAppStoreDownload]
VersionUpdateModule.IsAppStoreDownload = function(self)
  return VersionUpdateLogic.IsAppStoreDownload()
end

return VersionUpdateModule
