-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.GCloudSDKModule
-- Debug sources: @GCloudSDKModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GCloudSDKModule = {}

-- Original source @GCloudSDKModule.lua, lines 47-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnInitModule]
GCloudSDKModule.OnInitModule = function(self)
  AnnounceLogic.AddListeners()
  GamePushLogic.AddListeners()
  self.Field:InitIsCN()
  DFGameLaunchManager.OnLaunchStepEnd:Add(CreateCPlusCallBack(self.OnLaunchStepEnd, self))
  TimeUtil.InitTimeConfig()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Slate.EnableIntersectTextByLayoutRect 1", nil)
end

-- Original source @GCloudSDKModule.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnLoadModule]
GCloudSDKModule.OnLoadModule = function(self)
end

-- Original source @GCloudSDKModule.lua, lines 66-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnDestroyModule]
GCloudSDKModule.OnDestroyModule = function(self)
  AnnounceLogic.RemoveListeners()
  KoreaGameTimeLogic.RemoveListeners()
  DFGameLaunchManager.OnLaunchStepEnd:Remove(self.OnLaunchStepEnd)
end

-- Original source @GCloudSDKModule.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnLaunchStepEnd]
GCloudSDKModule.OnLaunchStepEnd = function(self, stepName, result)
  logerror("[GCloudSDKModule][OnLaunchStepEnd] stepName:", stepName, "result:", result)
end

-- Original source @GCloudSDKModule.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowMainPanel]
GCloudSDKModule.ShowMainPanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.GCloudMain)
end

-- Original source @GCloudSDKModule.lua, lines 81-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:InitWhenLoginSuccess]
GCloudSDKModule.InitWhenLoginSuccess = function(self)
  OneSDKLogic.InitWhenLoginSuccess()
  CrashSightLogic.InitWhenLoginSuccess()
  GamePushLogic.InitWhenLoginSuccess()
  KoreaGameTimeLogic.InitWhenLoginSuccess()
  OnlineDurationAlertLogic.InitWhenLoginSuccess()
  self:VNInitWhenLoginSuccess()
  self:AddLuaEvent(DFMGlobalEvents.evtReportEvent, GameReportLogic.ReportEventStep, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtRoleNetbarStateChanged, self.OnRoleNetbarStateChanged, self)
end

-- Original source @GCloudSDKModule.lua, lines 102-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OpenUrl]
GCloudSDKModule.OpenUrl = function(self, url, screenType, isFullScreen, isUseURLEncode, extraJson, isBrowser, webBrowserData)
  if webBrowserData == nil then
    webBrowserData = GameBrowserLogic.GetWebBrowserDataFromUrl(url)
  end
  webBrowserData.url = webBrowserData.url or url
  webBrowserData.url = GameBrowserLogic.GetAdditionalInfo(webBrowserData)
  if not PLATFORM_WINDOWS then
    webBrowserData.webBrowserOrientation = webBrowserData.webBrowserOrientation or screenType
  end
  if webBrowserData.useURLEncode == nil then
    webBrowserData.useURLEncode = isUseURLEncode
  end
  if webBrowserData.showOutsideWebBrowserBtn == nil then
    webBrowserData.showOutsideWebBrowserBtn = isBrowser
  end
  if webBrowserData.extraData == nil then
    webBrowserData.extraData = extraJson
  end
  loginfo("GCloudSDKModule:OpenUrl", webBrowserData.url)
  if PLATFORM_WINDOWS and webBrowserData.useSDKWebBrowser ~= true then
    if isFullScreen then
      webBrowserData.width_scale = webBrowserData.width_scale or 1
      webBrowserData.height_scale = webBrowserData.height_scale or 1
    end
    if webBrowserData.useURLEncode then
      webBrowserData.url = self:GetEncodeUrl(webBrowserData.url)
    end
    GameBrowserLogic.OpenSDKWebBrowserUrl(webBrowserData)
  else
    GameBrowserLogic.OpenUrl(webBrowserData.url, webBrowserData.webBrowserOrientation, isFullScreen, webBrowserData.useURLEncode, webBrowserData.extraData, webBrowserData.showOutsideWebBrowserBtn, webBrowserData.scheduleID, webBrowserData.scheduleCallback, webBrowserData.muteGameBGM)
  end
end

-- Original source @GCloudSDKModule.lua, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:SimpleOpenUrl]
GCloudSDKModule.SimpleOpenUrl = function(self, url)
  loginfo("GCloudSDKModule:SimpleOpenUrl", url)
  GameBrowserLogic.OpenUrl(url)
end

-- Original source @GCloudSDKModule.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnWebViewOptNotify]
GCloudSDKModule.OnWebViewOptNotify = function(self, type, jsonData)
  GameBrowserLogic.OnWebViewOptNotify(type, jsonData)
end

-- Original source @GCloudSDKModule.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CallJS]
GCloudSDKModule.CallJS = function(self, jsonJSParams)
  GameBrowserLogic.CallJS(jsonJSParams)
end

-- Original source @GCloudSDKModule.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OpenSDKWebBrowserUrl]
GCloudSDKModule.OpenSDKWebBrowserUrl = function(self, params)
  GameBrowserLogic.OpenSDKWebBrowserUrl(params)
end

-- Original source @GCloudSDKModule.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:IsWebBrowserOpen]
GCloudSDKModule.IsWebBrowserOpen = function(self)
  return Module.GCloudSDK.Field:GetSDKWebBrowserPanel() ~= nil
end

-- Original source @GCloudSDKModule.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GenerateMD5Hash]
GCloudSDKModule.GenerateMD5Hash = function(self, data, secret)
  GameBrowserLogic.GenerateMD5Hash(data, secret)
end

-- Original source @GCloudSDKModule.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:RecordPlayerPos]
GCloudSDKModule.RecordPlayerPos = function(self, x, y, z)
  CrashSightLogic.RecordPlayerPos(x, y, z)
end

-- Original source @GCloudSDKModule.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:LoadNoticeData]
GCloudSDKModule.LoadNoticeData = function(self)
  AnnounceLogic.LoadNoticeData()
end

-- Original source @GCloudSDKModule.lua, lines 191-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:LaunchURL]
GCloudSDKModule.LaunchURL = function(self, url)
  loginfo("GCloudSDKModule:LaunchURL", url)
  return GameBrowserLogic.LaunchURL(url)
end

-- Original source @GCloudSDKModule.lua, lines 196-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GetEncodeUrl]
GCloudSDKModule.GetEncodeUrl = function(self, url)
  loginfo("GCloudSDKModule:GetEncodeUrl", url)
  return GameBrowserLogic.GetEncodeUrl(url)
end

-- Original source @GCloudSDKModule.lua, lines 208-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OpenAnnouncePanel]
GCloudSDKModule.OpenAnnouncePanel = function(self, announceType, isLoginState, newVersionDesc, bIsForceOpen, bIsAppUpdate, versionStr, downloadSizeStr)
  if not self:IsAnnouncementEnable() then
    logwarning("GCloudSDKModule OpenAnnouncePanel not IsAnnouncementEnable")
    return false
  end
  loginfo("GCloudSDKModule:OpenAnnouncePanel", announceType, isLoginState)
  announceType = announceType or EAnnounceContentType.Emergency
  local bShow = bIsForceOpen or announceType == EAnnounceContentType.Emergency
  if not bShow then
    logerror("Get Invalid AnnounceData!")
    return false
  end
  local announceData = Module.GCloudSDK.Field:GetAnnounceData()
  if announceData and announceData[announceType] and 0 < #announceData[announceType] then
    AnnounceLogic.OpenAnnouncePanel(announceData[announceType], announceType, isLoginState, newVersionDesc, bIsAppUpdate, versionStr, downloadSizeStr)
    return true
  elseif bIsForceOpen then
    AnnounceLogic.OpenAnnouncePanel({}, announceType, isLoginState, newVersionDesc, bIsAppUpdate, versionStr, downloadSizeStr)
    logwarning("Do Not Have Usable Announce!")
    return true
  end
  return false
end

-- Original source @GCloudSDKModule.lua, lines 237-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:AnnounceDataValid]
GCloudSDKModule.AnnounceDataValid = function(self, announceType)
  local announceData = Module.GCloudSDK.Field:GetAnnounceData()
  if not announceData then
    logwarning("Not Find Announce Data!")
    return false
  end
  if announceData[announceType] and 0 < #announceData[announceType] then
    return true
  end
  return false
end

-- Original source @GCloudSDKModule.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CreateHopeMainPanel]
GCloudSDKModule.CreateHopeMainPanel = function(self, msg, title, onClick)
  Facade.UIManager:AsyncShowUI(UIName2ID.HopeMainPanel, nil, nil, msg, title, onClick)
end

-- Original source @GCloudSDKModule.lua, lines 258-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:IsAnnouncementEnable]
GCloudSDKModule.IsAnnouncementEnable = function(self)
  if IsMobile() or IsInEditor() then
    return true
  end
  return false
end

-- Original source @GCloudSDKModule.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferInitPuffer]
GCloudSDKModule.PufferInitPuffer = function(self)
  PufferLogic:InitPuffer()
end

-- Original source @GCloudSDKModule.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferGetFileID]
GCloudSDKModule.PufferGetFileID = function(self)
  PufferLogic:GetFileID()
end

-- Original source @GCloudSDKModule.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferIsFileReady]
GCloudSDKModule.PufferIsFileReady = function(self)
  PufferLogic:IsFileReady()
end

-- Original source @GCloudSDKModule.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferDownFile]
GCloudSDKModule.PufferDownFile = function(self)
  PufferLogic:DownFile()
end

-- Original source @GCloudSDKModule.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferUninit]
GCloudSDKModule.PufferUninit = function(self)
  PufferLogic:Uninit()
end

-- Original source @GCloudSDKModule.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferSetDLMaxSpeed]
GCloudSDKModule.PufferSetDLMaxSpeed = function(self)
  PufferLogic:SetDLMaxSpeed()
end

-- Original source @GCloudSDKModule.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferSetDLMaxTask]
GCloudSDKModule.PufferSetDLMaxTask = function(self)
  PufferLogic:SetDLMaxTask()
end

-- Original source @GCloudSDKModule.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferDownloadDir]
GCloudSDKModule.PufferDownloadDir = function(self)
  PufferLogic:DownloadDir()
end

-- Original source @GCloudSDKModule.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferSetTaskPriority]
GCloudSDKModule.PufferSetTaskPriority = function(self)
  PufferLogic:SetTaskPriority()
end

-- Original source @GCloudSDKModule.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferPauseTask]
GCloudSDKModule.PufferPauseTask = function(self)
  PufferLogic:PauseTask()
end

-- Original source @GCloudSDKModule.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferResumeTask]
GCloudSDKModule.PufferResumeTask = function(self)
  PufferLogic:ResumeTask()
end

-- Original source @GCloudSDKModule.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferGetBatchDirFileCount]
GCloudSDKModule.PufferGetBatchDirFileCount = function(self)
  PufferLogic:GetBatchDirFileCount()
end

-- Original source @GCloudSDKModule.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferDownloadList]
GCloudSDKModule.PufferDownloadList = function(self)
  PufferLogic:DownloadList()
end

-- Original source @GCloudSDKModule.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferStartRestoreFiles]
GCloudSDKModule.PufferStartRestoreFiles = function(self)
  PufferLogic:StartRestoreFiles()
end

-- Original source @GCloudSDKModule.lua, lines 332-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferDeleteAll]
GCloudSDKModule.PufferDeleteAll = function(self)
  PufferLogic:DeleteAll()
end

-- Original source @GCloudSDKModule.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferDeletePartly]
GCloudSDKModule.PufferDeletePartly = function(self)
  PufferLogic:DeletePartly()
end

-- Original source @GCloudSDKModule.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferDeleteByName]
GCloudSDKModule.PufferDeleteByName = function(self, filename)
  PufferLogic:DeleteByName(filename)
end

-- Original source @GCloudSDKModule.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferUpdatePollCall]
GCloudSDKModule.PufferUpdatePollCall = function(self)
  PufferLogic:UpdatePollCall()
end

-- Original source @GCloudSDKModule.lua, lines 348-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferReleaseCurrentPuffer]
GCloudSDKModule.PufferReleaseCurrentPuffer = function(self)
  PufferLogic:ReleaseCurrentPuffer()
end

-- Original source @GCloudSDKModule.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferClearFiles]
GCloudSDKModule.PufferClearFiles = function(self)
  PufferLogic:ClearFiles()
end

-- Original source @GCloudSDKModule.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferCopyFileNamesFromRes]
GCloudSDKModule.PufferCopyFileNamesFromRes = function(self)
  PufferLogic:CopyFileNamesFromRes()
end

-- Original source @GCloudSDKModule.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferCheckMD5]
GCloudSDKModule.PufferCheckMD5 = function(self)
  PufferLogic:CheckMD5()
end

-- Original source @GCloudSDKModule.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferSetIosBgDownloadAttr]
GCloudSDKModule.PufferSetIosBgDownloadAttr = function(self)
  PufferLogic:SetIosBgDownloadAttr()
end

-- Original source @GCloudSDKModule.lua, lines 368-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferIsDirReady]
GCloudSDKModule.PufferIsDirReady = function(self)
  PufferLogic:IsDirReady()
end

-- Original source @GCloudSDKModule.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferGetDirSize]
GCloudSDKModule.PufferGetDirSize = function(self)
  PufferLogic:GetDirSize()
end

-- Original source @GCloudSDKModule.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferChangeDir]
GCloudSDKModule.PufferChangeDir = function(self)
  return PufferLogic:ChangeDir()
end

-- Original source @GCloudSDKModule.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferRemoveAfterDownload]
GCloudSDKModule.PufferRemoveAfterDownload = function(self)
  PufferLogic:RemoveAfterDownload()
end

-- Original source @GCloudSDKModule.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PufferGetFileMd5Puffer]
GCloudSDKModule.PufferGetFileMd5Puffer = function(self)
  PufferLogic:GetFileMd5Puffer()
end

-- Original source @GCloudSDKModule.lua, lines 392-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OneSDKGetAddressByName]
GCloudSDKModule.OneSDKGetAddressByName = function(self, domainName)
  return OneSDKLogic.GetAddressByName(domainName)
end

-- Original source @GCloudSDKModule.lua, lines 396-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ReportLuaErrTraceBack]
GCloudSDKModule.ReportLuaErrTraceBack = function(self, traceback)
  CrashSightLogic.ReportError(traceback)
end

-- Original source @GCloudSDKModule.lua, lines 404-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:IsReview]
GCloudSDKModule.IsReview = function(self)
  return MapleLogic.IsReview()
end

-- Original source @GCloudSDKModule.lua, lines 408-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:InitMapleServerUrl]
GCloudSDKModule.InitMapleServerUrl = function(self)
  if MapleLogic.IsReview() and not VersionUtil.IsInReview() then
    logerror("[aidenliao] Client in review but launcher set false, skip set maple server url!")
    return true
  end
  return MapleLogic.InitMapleServerUrl()
end

-- Original source @GCloudSDKModule.lua, lines 425-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:SetPerfGearData]
GCloudSDKModule.SetPerfGearData = function(self, key, value)
  CrashSightLogic.SetPerfGearData(key, value)
end

-- Original source @GCloudSDKModule.lua, lines 433-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:SetHotfixData]
GCloudSDKModule.SetHotfixData = function(self, key, value)
  CrashSightLogic.SetHotfixData(key, value)
end

-- Original source @GCloudSDKModule.lua, lines 440-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:SetGameInfoData]
GCloudSDKModule.SetGameInfoData = function(self, key, value)
  CrashSightLogic.SetGameInfoData(key, value)
end

-- Original source @GCloudSDKModule.lua, lines 447-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:SetLoadingFlowData]
GCloudSDKModule.SetLoadingFlowData = function(self, key, value)
  CrashSightLogic.SetLoadingFlowData(key, value)
end

-- Original source @GCloudSDKModule.lua, lines 452-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnGameFlowChangeEnter]
GCloudSDKModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:LuaReportLoginEvent({
    GameFlow = string.format("%d", gameFlowType)
  })
  self._startFlowTime = 0
  if gameFlowType == EGameFlowStageType.LoginToLobby or gameFlowType == EGameFlowStageType.LobbyToGame or gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.LoginToModeHall or gameFlowType == EGameFlowStageType.ModeHallToLobby or gameFlowType == EGameFlowStageType.ModeHallToSafeHouse or gameFlowType == EGameFlowStageType.SafeHouseToGame or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToGame or gameFlowType == EGameFlowStageType.LobbyToLogin or gameFlowType == EGameFlowStageType.BattleFieldToSafeHouse or gameFlowType == EGameFlowStageType.SafeHouseToBattleField or gameFlowType == EGameFlowStageType.LoginToBattleField or gameFlowType == EGameFlowStageType.LoginToSafeHouse or gameFlowType == EGameFlowStageType.ModeHallToLobbySOLChallenge or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    LuaTickController:Get():RegisterTick(self)
  else
  end
  self:SetLoadingFlowData("LoadingFlowState", tostring(gameFlowType))
  if gameFlowType == EGameFlowStageType.ModeHall then
    loginfo("Close Loading Background!!!")
    self:CloseLoadingBackground()
  end

  local function CheckNotPreLoginStage(gameflowStageType)
    loginfo("Check Pre Login Stage", gameflowStageType)
    if gameflowStageType == EGameFlowStageType.LaunchToLogin or gameflowStageType == EGameFlowStageType.Login or gameflowStageType == EGameFlowStageType.PostLaunch or gameflowStageType == EGameFlowStageType.None then
      return false
    end
    return true
  end

  if CheckNotPreLoginStage(gameFlowType) and (CloseModuleType.bIsCloseWatermark == false or BUILD_REGION_CN_EXPER) and not VersionUtil.IsInReview() then
    self:ShowWatermark(gameFlowType)
  end
  if VersionUtil.IsShipping() and BUILD_REGION_CN_EXPER and not VersionUtil.IsInReview() then
    self:ShowDebugInfo()
  end
  if self:CheckLoginToAny(gameFlowType) then
    self:CheckKoreaContentWarning()
    self:CheckJapanContentWarning()
  end
  if CheckNotPreLoginStage(gameFlowType) then
    self:ShowVietnamContentWarning(gameFlowType)
  end
  if self:CheckLoginToModehall(gameFlowType) then
    self:RemoveKoreaContentWarning()
    self:RemoveJapanContentWarning()
  end
  if IsHD() then
    if gameFlowType == EGameFlowStageType.Game then
      Loading2LoginLogic.ReleaseCommonTipView()
      GCloudSDKLogic.UnloadWebBrowser()
    elseif gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
      GCloudSDKLogic.LoadWebBrowser()
    end
    if IsInEditor() and gameFlowType == EGameFlowStageType.LaunchToLogin then
      GCloudSDKLogic.LoadWebBrowser()
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 558-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnGameFlowChangeLeave]
GCloudSDKModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  LuaTickController:Get():RemoveTick(self)
  self._startFlowTime = 0
  logerror("reset cost time", self._startFlowTime)
  self:RemoveWatermark(gameFlowType)
  self:RemoveVietnamContentWarning(gameFlowType)
  if gameFlowType == EGameFlowStageType.LaunchToLogin then
    if not IsBuildRegionCN() and not UDFStringTableManager:EnableLocalizationSqlite() then
      local LocalizeTool = require("DFM.StandaloneLua.BusinessTool.LocalizeTool")
      local UKismetInternationalizationLibrary = import("KismetInternationalizationLibrary")
      local curCulture = LocalizeTool.GetCurrentCulture()
      if curCulture == "en" then
        UKismetInternationalizationLibrary.SetCurrentCulture("zh-Hans", false)
      else
        UKismetInternationalizationLibrary.SetCurrentCulture("en", false)
      end
      LocalizeTool.SetCurrentCulture(curCulture)
    end
    local curVoiceCulture = LocalizeTool.GetCurrentAudioCulture()
    if not IsBuildRegionCN() and curVoiceCulture ~= "English" then
      local LocalizeTool = require("DFM.StandaloneLua.BusinessTool.LocalizeTool")
      local voiceConfig = Facade.TableManager:GetTable("Localize/LocalizeVoiceConfig")
      for _, voiceInfo in pairs(voiceConfig) do
        if voiceInfo.CultureWwise == curVoiceCulture and LiteDownloadManager:IsPufferInitSucceed() then
          local bHDHasBeenDownloaded = LiteDownloadManager:IsHDDownloadStatus()
          local donwload_key = voiceInfo.DownloadKey
          if bHDHasBeenDownloaded then
            donwload_key = LiteDownloadManager:GetHDRuntimeNameByModuleName(donwload_key)
          end
          if not LiteDownloadManager:IsDownloadedByModuleName(donwload_key) then
            LocalizeTool.SetCurrentAudioCulture("English")
          end
        end
      end
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 601-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:Update]
GCloudSDKModule.Update = function(self, dt)
  self._startFlowTime = self._startFlowTime + dt
  self:SetLoadingFlowData("LoadingFlowCostTime", tostring(self._startFlowTime))
  if Module.GCloudSDK.Field:GetPreCompilePSOBegin() then
    local curState = PreCompilePSOLogic.GetPSOState()
    if curState == EPSOCachePrecompileState.PrecompiledAll then
      self:UpdatePercent(100)
      Module.GCloudSDK.Config.Events.evtOnPreCompilePSOEnd:Invoke()
      return
    end
    local percent = PreCompilePSOLogic.UpdatePreCompileAllPercent()
    self:UpdatePercent(math.floor(percent * 100))
  end
end

-- Original source @GCloudSDKModule.lua, lines 619-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowLoadingBackground]
GCloudSDKModule.ShowLoadingBackground = function(self)
  logwarning("GCloudSDKModule:ShowLoadingBackground()")
  local sdkManager = Loading2LoginLogic.GetSDKManager()
  if sdkManager and sdkManager.ShowDefaultBackground then
    sdkManager:ShowDefaultBackground()
  end
end

-- Original source @GCloudSDKModule.lua, lines 627-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CloseLoadingBackground]
GCloudSDKModule.CloseLoadingBackground = function(self)
  logwarning("GCloudSDKModule:CloseLoadingBackground()")
  local sdkManager = Loading2LoginLogic.GetSDKManager()
  if sdkManager and sdkManager.RemoveDefaultBackground then
    sdkManager:RemoveDefaultBackground()
  end
end

-- Original source @GCloudSDKModule.lua, lines 635-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GetLoadingBackground]
GCloudSDKModule.GetLoadingBackground = function(self)
  return Loading2LoginLogic.GetLoadingPanel()
end

-- Original source @GCloudSDKModule.lua, lines 642-644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdateBaseInfo]
GCloudSDKModule.UpdateBaseInfo = function(self, inTipText, inPercent)
  Loading2LoginLogic.UpdateBaseInfo(inTipText, inPercent)
end

-- Original source @GCloudSDKModule.lua, lines 648-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdatePercent]
GCloudSDKModule.UpdatePercent = function(self, inPercent)
  Loading2LoginLogic.UpdatePercent(inPercent)
end

-- Original source @GCloudSDKModule.lua, lines 654-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdatePercentFloat]
GCloudSDKModule.UpdatePercentFloat = function(self, inPercent)
  Loading2LoginLogic.UpdatePercentFloat(inPercent)
end

-- Original source @GCloudSDKModule.lua, lines 660-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdatePercentTextVisibility]
GCloudSDKModule.UpdatePercentTextVisibility = function(self, inIsVisible)
  Loading2LoginLogic.UpdatePercentTextVisibility(inIsVisible)
end

-- Original source @GCloudSDKModule.lua, lines 666-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdateLoadingTips]
GCloudSDKModule.UpdateLoadingTips = function(self, inTipText)
  Loading2LoginLogic.UpdateLoadingTips(inTipText)
end

-- Original source @GCloudSDKModule.lua, lines 671-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdateLeftTimeVisibility]
GCloudSDKModule.UpdateLeftTimeVisibility = function(self, inVisible)
  Loading2LoginLogic.UpdateLeftTimeVisibility(inVisible)
end

-- Original source @GCloudSDKModule.lua, lines 676-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdateLeftTimeText]
GCloudSDKModule.UpdateLeftTimeText = function(self, inText)
  Loading2LoginLogic.UpdateLeftTimeText(inText)
end

-- Original source @GCloudSDKModule.lua, lines 682-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:SetLoadingPanelVisibility]
GCloudSDKModule.SetLoadingPanelVisibility = function(self, bIsVisible)
  Loading2LoginLogic.SetLoadingPanleVisibility(bIsVisible)
end

-- Original source @GCloudSDKModule.lua, lines 696-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowCommonTip]
GCloudSDKModule.ShowCommonTip = function(self, showText, confirmText, cancelText, bIsOnlyOneBtn, fOnConfirmCb, fOnCancelCb, bCloseAfterConfirm, bPauseGuideWhenShow, bIgnoreCache)
  local commandline = string.lower(UKismetSystemLibrary.GetCommandLine())
  if string.find(commandline, "-withoutgamelaunch") then
    if fOnConfirmCb then
      fOnConfirmCb()
    end
    return
  end
  bPauseGuideWhenShow = setdefault(bPauseGuideWhenShow, true)
  bIgnoreCache = setdefault(bIgnoreCache, false)
  return Loading2LoginLogic.ShowCommonTip(showText, confirmText, cancelText, bIsOnlyOneBtn, fOnConfirmCb, fOnCancelCb, bCloseAfterConfirm, bPauseGuideWhenShow, bIgnoreCache)
end

-- Original source @GCloudSDKModule.lua, lines 708-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowWatermark]
GCloudSDKModule.ShowWatermark = function(self, gameFlowType)
  if GCloudSDKModuleFix.CloseWaterMark() then
    return
  end
  loginfo("[Watermark] ShowWatermark()", gameFlowType)
  local bIsShowLeftDown = false
  local watermarkHandle = Facade.UIManager:AsyncShowUI(UIName2ID.Watermark, nil, nil, bIsShowLeftDown)
  Module.GCloudSDK.Field:SetWatermarkHandle(watermarkHandle)
end

-- Original source @GCloudSDKModule.lua, lines 721-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:RemoveWatermark]
GCloudSDKModule.RemoveWatermark = function(self, gameFlowType)
  loginfo("[Watermark] RemoveWatermark()", gameFlowType)
  local watermarkHandle = Module.GCloudSDK.Field:GetWatermarkHandle()
  local debugInfoHandle = Module.GCloudSDK.Field:GetDeBugInfoHandle()
  if watermarkHandle then
    Facade.UIManager:CloseUIByHandle(watermarkHandle)
  end
  if debugInfoHandle then
    Facade.UIManager:CloseUIByHandle(debugInfoHandle)
  end
end

-- Original source @GCloudSDKModule.lua, lines 734-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnRegisterSucceedReport]
GCloudSDKModule.OnRegisterSucceedReport = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.RegisterSucceed) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
    for channelName, eventName in pairs(Module.GCloudSDK.Config.RegisterSucceed1) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 746-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnLoginSucceedReport]
GCloudSDKModule.OnLoginSucceedReport = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.LoginSucceed) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
    params.login_type = Server.SDKInfoServer:GetLoginThirdType() or ""
    for channelName, eventName in pairs(Module.GCloudSDK.Config.LoginSucceed1) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 759-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnPaySucceedReport]
GCloudSDKModule.OnPaySucceedReport = function(self, currency, price)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.PaySucceed) do
      Module.GCloudSDK:ReportRevenue(eventName, currency, tostring(price), params, channelName)
    end
    price = price or 0
    if IsBuildRegionGA() then
      price = price * 1.314
    end
    for channelName, eventName in pairs(Module.GCloudSDK.Config.PaySucceed1) do
      Module.GCloudSDK:ReportRevenue(eventName, currency, tostring(price), params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 775-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnPayMidasbuyReport]
GCloudSDKModule.OnPayMidasbuyReport = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.PayMidasbuy) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 784-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnPayConsiderReport]
GCloudSDKModule.OnPayConsiderReport = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.PayConsider) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
    for channelName, eventName in pairs(Module.GCloudSDK.Config.PayConsiderComplete) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 796-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnAddFriendReport]
GCloudSDKModule.OnAddFriendReport = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.AddFriend) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 805-811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnGuideStartReport]
GCloudSDKModule.OnGuideStartReport = function()
  if REGION_OVERSEAS then
    for channelName, eventName in pairs(Module.GCloudSDK.Config.GuideStart) do
      Module.GCloudSDK:GlobalReportEvent(eventName, {}, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 813-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnGuideEndReport]
GCloudSDKModule.OnGuideEndReport = function(endGuideStageId, tryPlayNextStageId)
  if endGuideStageId ~= Module.Guide.Config.EGuideStage.newPlayerGuideStage1 then
    return
  end
  for channelName, eventName in pairs(Module.GCloudSDK.Config.GuideEnd) do
    Module.GCloudSDK:GlobalReportEvent(eventName, {}, channelName)
  end
end

-- Original source @GCloudSDKModule.lua, lines 823-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnNewPlayerGuideStartReport]
GCloudSDKModule.OnNewPlayerGuideStartReport = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.NewPlayerGuideStart) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 831-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnNewPlayerGuideEndReport]
GCloudSDKModule.OnNewPlayerGuideEndReport = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.NewPlayerGuideEnd) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 841-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnCreateOrJoinTeam]
GCloudSDKModule.OnCreateOrJoinTeam = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.CreateOrJoinTeam) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 850-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnDolphinCheckAppUpdate]
GCloudSDKModule.OnDolphinCheckAppUpdate = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.DolphinCheckAppUpdate) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 859-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnDolphinExtractResource]
GCloudSDKModule.OnDolphinExtractResource = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.DolphinExtractResource) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 868-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnPufferDownloadFinish]
GCloudSDKModule.OnPufferDownloadFinish = function(self)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    for channelName, eventName in pairs(Module.GCloudSDK.Config.PufferDownloadFinish) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 878-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GetReportEventParams]
GCloudSDKModule.GetReportEventParams = function(self)
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  local accountId = ""
  local storeChannelId = tostring(Server.SDKInfoServer:GetStoreChannel())
  if IsBuildRegionGA() then
    accountId = openId
    openId = Server.SDKInfoServer:GetCoreUserId()
  end
  local params = {
    open_id = openId,
    account_id = accountId,
    storeChannelId = storeChannelId
  }
  return params
end

-- Original source @GCloudSDKModule.lua, lines 895-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ReportEvent]
GCloudSDKModule.ReportEvent = function(self, eventName, string2stringTMap)
  eventName = setdefault(eventName, "MSDKReport_Event")
  loginfo("GCloudSDKModule:ReportEvent", eventName)
  logtable(string2stringTMap, true)
  GameReportLogic.ReportEvent(eventName, string2stringTMap)
end

-- Original source @GCloudSDKModule.lua, lines 901-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GlobalReportEvent]
GCloudSDKModule.GlobalReportEvent = function(self, eventName, string2stringTMap, channel)
  eventName = setdefault(eventName, "MSDKReport_Event")
  loginfo("GCloudSDKModule:GlobalReportEvent", eventName)
  logtable(string2stringTMap, true)
  GameReportLogic.GlobalReportEvent(eventName, string2stringTMap, channel)
end

-- Original source @GCloudSDKModule.lua, lines 907-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ReportRevenue]
GCloudSDKModule.ReportRevenue = function(self, eventName, currency, revenueValue, string2stringTMap, channel)
  eventName = setdefault(eventName, "MSDKReport_Event")
  loginfo("GCloudSDKModule:ReportRevenue", eventName)
  logtable(string2stringTMap, true)
  GameReportLogic.ReportRevenue(eventName, currency, revenueValue, string2stringTMap, channel)
end

-- Original source @GCloudSDKModule.lua, lines 913-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:LuaReportLoginEvent]
GCloudSDKModule.LuaReportLoginEvent = function(self, string2stringTMap)
  logtable(string2stringTMap, true)
  GameReportLogic.LuaReportLoginEvent(string2stringTMap)
end

-- Original source @GCloudSDKModule.lua, lines 920-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowDebugInfo]
GCloudSDKModule.ShowDebugInfo = function(self)
  if GCloudSDKModuleFix.CloseWaterMark() then
    return
  end
  loginfo("[GCloudSDKModule] ShowDebugInfo()")
  local DebugInfoHandle = Facade.UIManager:AsyncShowUI(UIName2ID.DebugInfoToPlayer, nil, nil)
  Module.GCloudSDK.Field:SetDebugInfoHandle(DebugInfoHandle)
end

-- Original source @GCloudSDKModule.lua, lines 931-969.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PreCompilePSO]
GCloudSDKModule.PreCompilePSO = function(self)
  logwarning("GCloudSDKModule:PreCompilePSO Start()")
  if PreCompilePSOLogic.ShouldPrecompilePSO() and PreCompilePSOLogic.ShouldPreCompilePSOOnProcess() then
    Module.GCloudSDK.Config.Events.evtOnPreCompilePSOEnd:AddListener(self.OnPreCompilePSOFinished, self)
    if not PreCompilePSOLogic.ShouldPrecompilePSOOnDownloading() then
      PreCompilePSOLogic.PreCompileAll()
    end
    local curState = PreCompilePSOLogic.GetPSOState()
    if curState ~= EPSOCachePrecompileState.PrecompilingAll then
      loginfo("PSO CompiledAll!")
      self:UpdatePercent(100)
      Module.GCloudSDK.Config.Events.evtOnPreCompilePSOEnd:Invoke()
      return
    end
    Module.GCloudSDK.Field:SetPreCompilePSOBegin(true)
    self:UpdatePreCompileText()
    LuaTickController:Get():RegisterTick(self)
    return
  end
  self:UpdateLeftTimeVisibility(false)
  if DFGameLaunchManager then
    DFGameLaunchManager:FinishStep("PreCompilePSO", ELaunchStepResult.ELSR_Success, "")
  end
end

-- Original source @GCloudSDKModule.lua, lines 971-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnPreCompilePSOFinished]
GCloudSDKModule.OnPreCompilePSOFinished = function(self)
  logwarning("GCloudSDKModule:OnPreCompilePSOFinsihed()")
  Module.GCloudSDK.Config.Events.evtOnPreCompilePSOEnd:RemoveListener(self.OnPreCompilePSOFinished)
  self:UpdateLeftTimeVisibility(false)
  Module.GCloudSDK.Field:SetPreCompilePSOBegin(false)
  LuaTickController:Get():RemoveTick(self)
  PreCompilePSOLogic.UpdatePSODoneVersion()
  if DFGameLaunchManager then
    DFGameLaunchManager:FinishStep("PreCompilePSO", ELaunchStepResult.ELSR_Success, "")
  end
end

-- Original source @GCloudSDKModule.lua, lines 991-993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:UpdatePreCompileText]
GCloudSDKModule.UpdatePreCompileText = function(self)
  self:UpdateLoadingTips(Module.GCloudSDK.Config.Loc.PreCompilePSOOnDownloading)
end

-- Original source @GCloudSDKModule.lua, lines 995-1008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:PreCompileAllPSOOnDownloading]
GCloudSDKModule.PreCompileAllPSOOnDownloading = function(self)
  if IsHD() then
    return
  end
  loginfo("GCloudSDKModule:PreCompileAllPSOOnDownloading")
  local shouldPreCompilePSO = PreCompilePSOLogic.ShouldPrecompilePSOOnDownloading()
  if shouldPreCompilePSO then
    PreCompilePSOLogic.PreCompileAll()
    return
  end
  logwarning("All PSO Precompile Done!")
end

-- Original source @GCloudSDKModule.lua, lines 1011-1013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ReqNotificationPermisson]
GCloudSDKModule.ReqNotificationPermisson = function(self)
  GamePushLogic.ReqNotificationPermisson()
end

-- Original source @GCloudSDKModule.lua, lines 1016-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CheckAndRequestAppStoreWindow]
GCloudSDKModule.CheckAndRequestAppStoreWindow = function(self, source)
  loginfo("[GCloudSDKModule] CheckAndRequestAppStore()")
  local bIsGooglePlayInstalled = UGameLoginIns:IsGooglePlayInstalled()
  local bIsGooglePlay = PLATFORM_ANDROID and bIsGooglePlayInstalled and not IsBuildRegionCN()
  loginfo("[GCloudSDKModule] CheckAndRequestAppStore bIsGooglePlay:", bIsGooglePlay)
  if Module.GCloudSDK.Field:GetOpenAppStoreFlag() == true and (PLATFORM_IOS or bIsGooglePlay) then
    Facade.UIManager:AsyncShowUI(UIName2ID.AppStoreRequestWindow, nil, nil, source)
    Module.GCloudSDK.Field:SetOpenAppStoreFlag(false)
  else
    loginfo("[GCloudSDKModule] CheckAndRequestAppStore no need show")
  end
end

-- Original source @GCloudSDKModule.lua, lines 1030-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:SetAppStoreFlag]
GCloudSDKModule.SetAppStoreFlag = function(self, bOpenFlag, triggerType)
  Module.GCloudSDK.Field:SetOpenAppStoreFlag(bOpenFlag)
  Module.GCloudSDK.Field:SetOpenAppStoreTriggerType(triggerType)
end

-- Original source @GCloudSDKModule.lua, lines 1035-1048.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GetTraceID]
GCloudSDKModule.GetTraceID = function(self, stepId, bForceNewID)
  if bForceNewID or stepId == 1 then
    local traceID = Server.AccountServer:GetPlayerIdStr() .. "_" .. tostring(os.time())
    logerror("GCloudSDKModule:Create new traceID:", traceID)
    Module.GCloudSDK.Field:SetTraceID(traceID)
    return traceID
  else
    local traceID = Module.GCloudSDK.Field:GetTraceID()
    if not traceID then
      logerror("GCloudSDKModule:GetTraceID error!")
    end
    return traceID
  end
end

-- Original source @GCloudSDKModule.lua, lines 1050-1076.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:LuaReportDeviceFreeSpace]
GCloudSDKModule.LuaReportDeviceFreeSpace = function(self)
  local freeSpace = litePackageMgr:GetDeviceFreeSpace()
  local totalSpace = litePackageMgr:GetDeviceTotalSpace()
  local pakTotalSize = 0
  if IsHD() and IsWeGameEnabled() then
    local pakContentPath = FPaths.ProjectDir() .. "PackContent/Paks/"
    local contentPath = FPaths.ProjectDir() .. "Content/Paks/"
    local pakSize1 = Module.WeGameSDK:GetAllPaksSizeByPath(pakContentPath)
    local pakSize2 = Module.WeGameSDK:GetAllPaksSizeByPath(contentPath)
    if pakSize1 and pakSize2 then
      logerror("GCloudSDKModule:LuaReportDeviceFreeSpace", pakSize1, pakSize2)
      pakTotalSize = pakSize1 + pakSize2
    end
  else
    local allVersionPaks = litePackageMgr:GetAllPakNames()
    if allVersionPaks and 0 < #allVersionPaks then
      for k, needCheckPakname in pairs(allVersionPaks) do
        if needCheckPakname and needCheckPakname ~= "" then
          local size = LiteDownloadManager:GetPufferFileSize(needCheckPakname)
          pakTotalSize = pakTotalSize + size
        end
      end
    end
  end
  logerror("GCloudSDKModule:LuaReportDeviceFreeSpace", freeSpace, pakTotalSize, totalSpace)
  LogAnalysisTool.DoSendPlayerMachineMemory(freeSpace, totalSpace, pakTotalSize)
end

-- Original source @GCloudSDKModule.lua, lines 1079-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CheckLoginToAny]
GCloudSDKModule.CheckLoginToAny = function(self, gameflowStageType)
  loginfo("Check Login To Stage", gameflowStageType)
  if gameflowStageType == EGameFlowStageType.LoginToIntro or gameflowStageType == EGameFlowStageType.LoginToLobby or gameflowStageType == EGameFlowStageType.LoginToModeHall or gameflowStageType == EGameFlowStageType.LoginToBattleField or gameflowStageType == EGameFlowStageType.LoginToSafeHouse then
    return true
  else
    return false
  end
end

-- Original source @GCloudSDKModule.lua, lines 1093-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CheckLoginToModehall]
GCloudSDKModule.CheckLoginToModehall = function(self, gameflowStageType)
  loginfo("Check Login To Stage", gameflowStageType)
  if gameflowStageType == EGameFlowStageType.ModeHall then
    return true
  else
    return false
  end
end

-- Original source @GCloudSDKModule.lua, lines 1104-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CheckKoreaContentWarning]
GCloudSDKModule.CheckKoreaContentWarning = function(self)
  if Server.SDKInfoServer:IsRegionKorea() then
    local GCloudConfig = Module.GCloudSDK.Config
    local loadList = {}
    for k, v in pairs(GCloudConfig.KoreaSubItemIconList) do
      table.insert(loadList, v)
    end
    Facade.ResourceManager:AsyncLoadResources(GCloudConfig.KoreaLoadingStub, loadList, self.ShowKoreaContentWarning, nil)
    if Server.SDKInfoServer:GetPlayerAdultState() == -1 and IsHD() then
      KoreaGameTimeLogic.AddListeners()
      local timerHandler = Timer:NewIns(30, 0)
      if timerHandler then
        timerHandler:AddListener(KoreaGameTimeLogic.CheckGameTime, nil)
        timerHandler:Start()
      end
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 1129-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowKoreaContentWarning]
GCloudSDKModule.ShowKoreaContentWarning = function(self)
  loginfo("[KoreaContentWarning] ShowKoreaContentWarning()")
  local Handle = Facade.UIManager:AsyncShowUI(UIName2ID.KoreaContentWarning, nil, nil)
  Module.GCloudSDK.Field:SetKoreaContentWarningHandle(Handle)
end

-- Original source @GCloudSDKModule.lua, lines 1135-1141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:RemoveKoreaContentWarning]
GCloudSDKModule.RemoveKoreaContentWarning = function(self)
  loginfo("[KoreaContentWarning] RemoveKoreaContentWarning()")
  local Handle = Module.GCloudSDK.Field:GetKoreaContentWarningHandle()
  if Handle then
    Facade.UIManager:CloseUIByHandle(Handle)
  end
end

-- Original source @GCloudSDKModule.lua, lines 1144-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CheckJapanContentWarning]
GCloudSDKModule.CheckJapanContentWarning = function(self)
  if Server.SDKInfoServer:IsRegionJapan() then
    loginfo("[JapanContentWarning] ShowJapanContentWarning()")
    local Handle = Facade.UIManager:AsyncShowUI(UIName2ID.JapanContentWarning, nil, nil)
    Module.GCloudSDK.Field:SetJapanContentWarningHandle(Handle)
  end
end

-- Original source @GCloudSDKModule.lua, lines 1152-1158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:RemoveJapanContentWarning]
GCloudSDKModule.RemoveJapanContentWarning = function(self)
  loginfo("[JapanContentWarning] RemoveJapanContentWarning()")
  local Handle = Module.GCloudSDK.Field:GetJapanContentWarningHandle()
  if Handle then
    Facade.UIManager:CloseUIByHandle(Handle)
  end
end

-- Original source @GCloudSDKModule.lua, lines 1161-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:VNInitWhenLoginSuccess]
GCloudSDKModule.VNInitWhenLoginSuccess = function(self)
  if IsBuildRegionGA() and Server.SDKInfoServer:IsRegionVietnam() then
    Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated:AddListener(Module.GCloudSDK.CheckVietnamContentWarningFlag)
  end
end

-- Original source @GCloudSDKModule.lua, lines 1168-1177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CheckVietnamContentWarningFlag]
GCloudSDKModule.CheckVietnamContentWarningFlag = function(self)
  if IsBuildRegionGA() and Server.SDKInfoServer:IsRegionVietnam() then
    Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated:RemoveListener(Module.GCloudSDK.CheckVietnamContentWarningFlag)
    local CheckResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemAgeRestrictionSign) == EFirstLockResult.Open
    loginfo("[GCloudSDKModule] VietnamContentWarningShow CheckVietnamContentWarningFlag: ", CheckResult)
    Module.GCloudSDK.Field:SetVNContentWarningFlag(CheckResult)
    Module.GCloudSDK:ShowVietnamContentWarning(Facade.GameFlowManager:GetCurrentGameFlow())
  end
end

-- Original source @GCloudSDKModule.lua, lines 1180-1189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowVietnamContentWarning]
GCloudSDKModule.ShowVietnamContentWarning = function(self, gameFlowType)
  if IsBuildRegionGA() and Server.SDKInfoServer:IsRegionVietnam() and Module.GCloudSDK.Field:GetVNContentWarningFlag() then
    local Handle = Facade.UIManager:AsyncShowUI(UIName2ID.VietnamContentWarning, nil, {}, gameFlowType)
    loginfo("[GCloudSDKModule] VietnamContentWarningShow GameFlow: ", gameFlowType)
    Module.GCloudSDK.Field:SetVietnamContentWarningHandle(Handle)
  end
end

-- Original source @GCloudSDKModule.lua, lines 1191-1196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:RemoveVietnamContentWarning]
GCloudSDKModule.RemoveVietnamContentWarning = function(self, gameFlowType)
  local Handle = Module.GCloudSDK.Field:GetVietnamContentWarningHandle()
  if Handle then
    Facade.UIManager:CloseUIByHandle(Handle)
  end
end

-- Original source @GCloudSDKModule.lua, lines 1198-1207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GA_SetDefaultCulture]
GCloudSDKModule.GA_SetDefaultCulture = function(self)
  if IsBuildRegionGA() and Facade.ConfigManager:GetBoolean("IsInstalledFirstOpen", true) then
    loginfo("[GCloudSDKModule] GA_SetDefaultCulture IsInstalledFirstOpen ")
    Facade.ConfigManager:SetBoolean("IsInstalledFirstOpen", false)
    local LocalizeTool = require("DFM.StandaloneLua.BusinessTool.LocalizeTool")
    LocalizeTool.SetCurrentCulture("en")
  end
end

-- Original source @GCloudSDKModule.lua, lines 1209-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnModeHallSelectModeReport]
GCloudSDKModule.OnModeHallSelectModeReport = function(self, modeName)
  loginfo("[GCloudSDKModule] OnModeHallSelectModeReport ", modeName)
  if REGION_OVERSEAS then
    local params = self:GetReportEventParams()
    params.mode_id = string.format("%s", modeName)
    for channelName, eventName in pairs(Module.GCloudSDK.Config.ModeHallSelectMode) do
      Module.GCloudSDK:GlobalReportEvent(eventName, params, channelName)
    end
  end
end

-- Original source @GCloudSDKModule.lua, lines 1220-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:ShowFaceWindow]
GCloudSDKModule.ShowFaceWindow = function(self, url)
  loginfo("[GCloudSDKModule] ShowFaceWindow ", url)
  if IsHD() then
    if Facade.UIManager:GetPopUIByUINavId(UIName2ID.FaceConfirmWindow, false) then
      logerror("SafeModule:ShowAccountProtectionWindow: FaceConfirmWindow is already shown")
      return
    end
    Facade.UIManager:AsyncShowUI(UIName2ID.FaceConfirmWindow, nil, nil, url)
  else
    local function callback()
      local UGameLogin = import("DFMGameLogin")
      
      local UGameLoginIns = UGameLogin.Get(GetGameInstance())
      if UGameLoginIns:IsWechatInstalled() == true then
        Module.Share:OpenGameSafeProgram(url)
      else
        loginfo("[GCloudSDKModule] ShowFaceWindow not installed wechat")
        Module.CommonTips:ShowSimpleTip(Module.GCloudSDK.Config.Loc.WeChatNotInstalled)
      end
    end
    
    local text = string.format(Module.GCloudSDK.Config.Loc.FaceRichDescText, Module.GCloudSDK.Config.Loc.FaceTips, Module.GCloudSDK.Config.Loc.FaceTipsEnd)
    local textContentInfo = {
      Content = text,
      Title = Module.GCloudSDK.Config.Loc.SafeTips,
      BtnText = Module.GCloudSDK.Config.Loc.GoToFace,
      BtnEnable = true,
      Callback = callback
    }
    if Facade.UIManager:GetPopUIByUINavId(UIName2ID.SafeCommonPopWindow, false) then
      logerror("SafeModule:ShowAccountProtectionWindow: SafeCommonPopWindow is already shown")
      return
    end
    Facade.UIManager:AsyncShowUI(UIName2ID.SafeCommonPopWindow, nil, nil, textContentInfo)
  end
end

-- Original source @GCloudSDKModule.lua, lines 1260-1263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:OnRoleNetbarStateChanged]
GCloudSDKModule.OnRoleNetbarStateChanged = function(self, NewState)
  logerror("[GCloudSDKModule][OnRoleNetbarStateChanged] NewState:", NewState)
  CrashSightLogic.SetGameInfoData("NetBarPriv", NewState)
end

-- Original source @GCloudSDKModule.lua, lines 1265-1267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:GetTpnsToken]
GCloudSDKModule.GetTpnsToken = function(self)
  return GamePushLogic.GetTpnsToken()
end

-- Original source @GCloudSDKModule.lua, lines 1269-1271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.GCloudSDKModule][string:CheckShowOnlineDurationAlertWindow]
GCloudSDKModule.CheckShowOnlineDurationAlertWindow = function(self)
  return OnlineDurationAlertLogic.CheckShowOnlineDurationAlertWindow()
end

return GCloudSDKModule
