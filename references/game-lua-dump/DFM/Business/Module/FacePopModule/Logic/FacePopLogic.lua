-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FacePopModule.Logic.FacePopLogic
-- Debug sources: @FacePopLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FacePopLogic = {}

-- Original source @FacePopLogic.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:CloseMainPanelProcess]
FacePopLogic.CloseMainPanelProcess = function()
  if Module.FacePop.Field._posterMainPanelHandle ~= nil then
    Facade.UIManager:CloseUIByHandle(Module.FacePop.Field._posterMainPanelHandle)
    Module.FacePop.Field._posterMainPanelHandle = nil
  end
end

-- Original source @FacePopLogic.lua, lines 18-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:CanShowFacePop]
FacePopLogic.CanShowFacePop = function()
  local function info(...)
    loginfo("[FacePopLogic::CanShowFacePop]", ...)
  end

  local function warn(...)
    logwarning("[FacePopLogic::CanShowFacePop]", ...)
  end

  local curFacePopStage, curSwitchModuleId = FacePopLogic.GetCurPosterStageAndModule()
  if curFacePopStage == nil or curSwitchModuleId == nil then
    warn(" Invalid context with substage", curFacePopStage, curSwitchModuleId)
    return false
  end
  if Server.FacePopServer:HasShownFacePop(curFacePopStage) then
    info("current mode has shown facepop before", curFacePopStage)
    return false
  end
  local bOpeningUI = Module.FacePop.Field._bOpeningUI
  local bIsUIOpenedVar = Module.FacePop.Field:GetIsUIOpenedVar()
  local bForceGuideActive = Module.Guide:IsForcedGuideActive()
  local bModuleValid = false
  local moduleSwitcherState = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemFacePop)
  local moduleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(curSwitchModuleId)
  bModuleValid = moduleSwitcherState == EFirstLockResult.Open and moduleUnlockInfo and moduleUnlockInfo.bIsUnlocked
  bModuleValid = Server.FacePopServer.bDevMockPromptData or bModuleValid
  info("bOpeningUI: ", bOpeningUI, "bIsUIOpenedVar: ", bIsUIOpenedVar, "bForceGuideActive: ", bForceGuideActive, "ModuleSwitcherState: ", moduleSwitcherState, "ModuleUnlockInfo: ", moduleUnlockInfo.bIsUnlocked)
  return not bOpeningUI and not bIsUIOpenedVar and not bForceGuideActive and bModuleValid
end

-- Original source @FacePopLogic.lua, lines 78-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:ShowFacePop]
FacePopLogic.ShowFacePop = function(faceIds, sequentialRemainingIds)
  if Module.FacePop.Field._bOpeningUI then
    logerror("[ScreenPoster][FacePopLogic] already opening")
    return
  end
  Module.FacePop.Field._bOpeningUI = true
  loginfo("[ScreenPoster][FacePopLogic] ShowFacePop ids:", #faceIds, "sequentialRemaining:", sequentialRemainingIds and #sequentialRemainingIds or 0)
  for _, v in pairs(faceIds) do
    loginfo("[ScreenPoster][FacePopLogic]要弹出的数据", v)
  end

  local function OnCreateCallback(uiIns)
    Module.FacePop.Field._bOpeningUI = false
    Module.FacePop.Field:SetMainPanel(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.PosterMain, OnCreateCallback, nil, faceIds, sequentialRemainingIds)
end

-- Original source @FacePopLogic.lua, lines 109-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:CheckLiteDownload]
FacePopLogic.CheckLiteDownload = function(jumpId)
  local TAG = "[FacePopLogic::CheckLiteDownload]"
  loginfo(TAG, "enter, jumpId =", jumpId)
  if not jumpId or jumpId <= 0 then
    logwarning(TAG, "early return: invalid jumpId =", jumpId)
    return false
  end
  local bSupportLite = Module.ExpansionPackCoordinator:IsSupportLitePackage()
  loginfo(TAG, "IsSupportLitePackage =", bSupportLite)
  if not bSupportLite then
    logwarning(TAG, "early return: not support lite package")
    return false
  end
  local jumpCfg = Server.JumpServer:GetJumpConfigById(jumpId)
  loginfo(TAG, "jumpCfg =", jumpCfg, "ExParams =", jumpCfg and jumpCfg.ExParams or "<nil>")
  if not (jumpCfg and jumpCfg.ExParams) or jumpCfg.ExParams == "" then
    logwarning(TAG, "early return: jumpCfg or ExParams empty, jumpId =", jumpId)
    return false
  end
  local params = string.split(jumpCfg.ExParams, ",")
  local activityID = tonumber(params[1])
  loginfo(TAG, "parsed activityID =", activityID, "expect =", FACEPOP_LITE_DOWNLOAD_ACTIVITY_ID)
  if activityID ~= FACEPOP_LITE_DOWNLOAD_ACTIVITY_ID then
    logwarning(TAG, "early return: activityID mismatch =", activityID)
    return false
  end
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(FACEPOP_LITE_DOWNLOAD_MODULE_KEY)
  loginfo(TAG, "moduleKey =", FACEPOP_LITE_DOWNLOAD_MODULE_KEY, "IsDownloadedByModuleName =", bDownloaded)
  if bDownloaded then
    logwarning(TAG, "early return: pak already downloaded")
    return false
  end
  loginfo(TAG, "show confirm window, will intercept jump")
  local moduleKey = FACEPOP_LITE_DOWNLOAD_MODULE_KEY

  local function fConfirm()
    loginfo(TAG, "fConfirm clicked, start download moduleKey =", moduleKey)
    Module.ExpansionPackCoordinator:DownloadByModuleName(moduleKey)
    Module.ExpansionPackCoordinator:ShowExpansionPackDownloadPanel()
  end

  local function fCancel()
    loginfo(TAG, "fCancel clicked")
  end

  local pakTotalSize = LiteDownloadManager:GetTotalSizeByModuleName(moduleKey)
  local pakNowSize = LiteDownloadManager:GetNowSizeByModuleName(moduleKey)
  local pakTotalSizeMBStr = string.format("%.1f", (pakTotalSize - pakNowSize) / 1024 / 1024)
  local msg = StringUtil.Key2StrFormat(ActivityConfig.Loc.OperatorSkinDownloadTips, {PakSize = pakTotalSizeMBStr})
  Module.CommonTips:ShowConfirmWindow(msg, fConfirm, fCancel, Module.SystemSetting.Config.Loc.cancelBtnText, Module.SystemSetting.Config.Loc.confirmBtnText)
  return true
end

-- Original source @FacePopLogic.lua, lines 174-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:JumpWithID]
FacePopLogic.JumpWithID = function(id)
  local facepopData = Server.FacePopServer:GetFacePopDataByID(id)
  if facepopData ~= nil then
    if REGION_OVERSEAS and FacePopLogic.CheckLiteDownload(facepopData.jump_id) then
      loginfo("[FacePopLogic::JumpWithID] intercepted by CheckLiteDownload")
      return
    end
    Module.GameMode:JumpMapWithRedirectParam(tonumber(facepopData.direct_info1), tonumber(facepopData.direct_info2), tonumber(facepopData.direct_info3), tonumber(facepopData.direct_info4))
  end
end

-- Original source @FacePopLogic.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:OnMainPanelCreateFinished]
FacePopLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.FacePop.Field:SetMainPanel(uiIns)
end

-- Original source @FacePopLogic.lua, lines 197-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:GameFlow2FacePopStage]
FacePopLogic.GameFlow2FacePopStage = function(gameflow)
  if gameflow == EGameFlowStageType.ModeHall then
    return Server.FacePopServer.EFacePopFlowMode.ModeHall
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameflow) then
    return Server.FacePopServer.EFacePopFlowMode.SOLSafeHouse
  elseif gameflow == EGameFlowStageType.Lobby then
    return Server.FacePopServer.EFacePopFlowMode.MPLobby
  end
  return nil
end

-- Original source @FacePopLogic.lua, lines 211-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:GameFlow2SwitchModuleId]
FacePopLogic.GameFlow2SwitchModuleId = function(gameflow)
  if gameflow == EGameFlowStageType.ModeHall then
    return SwitchModuleID.ModulePromptModeLobby
  elseif Facade.GameFlowManager:CheckMainFlowSOL(gameflow) then
    return SwitchModuleID.ModulePromptSOL
  elseif gameflow == EGameFlowStageType.Lobby then
    return SwitchModuleID.ModulePromptMP
  end
  return nil
end

-- Original source @FacePopLogic.lua, lines 225-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:GetCurPosterStageAndModule]
FacePopLogic.GetCurPosterStageAndModule = function()
  local currentGameFlowStage = Facade.GameFlowManager:GetCurrentGameFlow()
  local facePopGameFlowSubStage = FacePopLogic.GameFlow2FacePopStage(currentGameFlowStage)
  local switchModuleId = FacePopLogic.GameFlow2SwitchModuleId(currentGameFlowStage)
  return facePopGameFlowSubStage, switchModuleId
end

-- Original source @FacePopLogic.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:IsValidStr]
FacePopLogic.IsValidStr = function(text)
  return text and text ~= ""
end

-- Original source @FacePopLogic.lua, lines 237-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:IsExclusive]
FacePopLogic.IsExclusive = function(faceData)
  if faceData == nil then
    return false
  end
  local v = faceData.exclusive
  return v ~= nil and v ~= false and v ~= 0
end

-- Original source @FacePopLogic.lua, lines 247-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.Logic.FacePopLogic][string:SetCDNImage]
FacePopLogic.SetCDNImage = function(cdnWidget, resource_str, bAutoSize)
  bAutoSize = setdefault(bAutoSize, false)
  loginfo("PosterPanel:FacePopLogic.SetCDNImage: resource_str: ", resource_str, " bAutoSize: ", bAutoSize)
  if FacePopLogic.IsValidStr(resource_str) then
    if cdnWidget.SetCDNImage then
      cdnWidget:SetCDNImage("Resource/Texture/Prompt/" .. resource_str, bAutoSize, Module.CDNIcon.Config.ECdnTagEnum.Poster)
    else
      logerror("PosterPanel:FacePopLogic.SetCDNImage: cdnWidget.SetCDNImage is nil")
    end
  end
end

return FacePopLogic
