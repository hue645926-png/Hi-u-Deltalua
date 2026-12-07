-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SafeModule.SafeModule
-- Debug sources: @SafeModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeModule = {}

-- Original source @SafeModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:Ctor]
SafeModule.Ctor = function(self)
end

-- Original source @SafeModule.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:OnInitModule]
SafeModule.OnInitModule = function(self)
  SafeLogic.AddListener()
end

-- Original source @SafeModule.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:OnDestroyModule]
SafeModule.OnDestroyModule = function(self)
  SafeLogic.RemoveListener()
end

-- Original source @SafeModule.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:OnGameFlowChangeLeave]
SafeModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @SafeModule.lua, lines 26-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:OnGameFlowChangeEnter]
SafeModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall then
    local is_extreme_black = Server.RoleInfoServer:IsAccountObserved()
    if is_extreme_black then
      Module.Safe:ShowAccountRiskTips()
    end
    local has_aq_notify = Server.AccountServer:GetAqNotify()
    logerror("SafeModule:OnGameFlowChangeEnter has_aq_notify:", has_aq_notify)
    if has_aq_notify then
      Server.AccountServer:FetchAqNotify(SafeLogic.FetchAqNotifyCallback)
    end
    SafeLogic.UpdateSecondPwdInfo()
  end
end

-- Original source @SafeModule.lua, lines 45-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowAccountLimitWindow]
SafeModule.ShowAccountLimitWindow = function(self, retMsg, confirmText, cancelText)
  local UDFMGameLoadingManager = import("DFMGameLoadingManager")
  local DFMGameLoadingManager = UDFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
  local bIsLoading = DFMGameLoadingManager and DFMGameLoadingManager:IsLoading() or Server.MatchServer:IsSeamlessTravel() or Server.MatchServer:GetIsWaitForGotoGame()
  local bIsInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game or Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.SafeHouseToGame
  logerror("SafeModule:ShowAccountLimitWindow hotfix:", bIsLoading, bIsInGame)
  if bIsLoading or bIsInGame then
    Module.GCloudSDK:ShowCommonTip(retMsg, confirmText, nil, true, SafeCallBack(SafeLogic.BackToLogin, nil, false), nil, true)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.AccountLimitPop, nil, nil, retMsg, confirmText, cancelText)
  end
end

-- Original source @SafeModule.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:OpenCustomerService]
SafeModule.OpenCustomerService = function(self)
  SafeLogic.OpenCustomerService()
end

-- Original source @SafeModule.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:BackToLogin]
SafeModule.BackToLogin = function(self)
  SafeLogic.BackToLogin()
end

-- Original source @SafeModule.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:IsCustomServiceEnabled]
SafeModule.IsCustomServiceEnabled = function(self)
  return SafeLogic.IsCustomServiceEnabled()
end

-- Original source @SafeModule.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:OpenGameSafeProgram]
SafeModule.OpenGameSafeProgram = function(self, url)
  SafeLogic.OpenGameSafeProgram(url)
end

-- Original source @SafeModule.lua, lines 78-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowAccountRiskTips]
SafeModule.ShowAccountRiskTips = function(self)
  local timestamp = Server.RoleInfoServer:GetObservedEndTime()
  local timeStr = ""
  if IsBuildRegionCN() then
    timeStr = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(timestamp)
  else
    timeStr = TimeUtil.TransUnixTimestamp2YYMMDDHHMMSSString(timestamp)
  end
  local tips = string.format(Module.Safe.Config.Loc.ObserveTimeTips, timeStr)
  local info = {
    Content = tips,
    IsOneBtn = true,
    ConfirmText = Module.Safe.Config.Loc.ConfirmText
  }
  logerror("SafeModule:ShowAccountRiskTips", tips)
  Module.Safe:ShowSafePopWindow(info)
end

-- Original source @SafeModule.lua, lines 100-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowBootWindow]
SafeModule.ShowBootWindow = function(self, type)
  if not SafeLogic.IsBootServiceEnabled() then
    return
  end
  if type == BootType.WeakOpen and Module.Safe.Field:IsNoticeLimited() then
    logerror("SafeModule:ShowBootWindow: IsNoticeLimited")
    return
  end
  local popupPromise = Promise.New()
  Facade.UIManager:AsyncShowUI(UIName2ID.BootWindow, nil, nil, type, popupPromise)
  return popupPromise
end

-- Original source @SafeModule.lua, lines 116-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:CheckBootInstalled]
SafeModule.CheckBootInstalled = function(self)
  if not SafeLogic.IsBootServiceEnabled() then
    return true
  end
  local bootState = SafeLogic.GetBootState()
  local bIsRunning = SafeLogic.IsBootRunning()
  local bIsInstalled = SafeLogic.IsBootInstalled()
  if bootState == BootStatus.ForceOpen then
    if not bIsInstalled then
      logerror("SafeModule:CheckForceBootWindow need install boot")
      Module.Safe:ShowBootWindow(BootType.Install)
      return false
    elseif bIsInstalled and not bIsRunning then
      logerror("SafeModule:CheckForceBootWindow need run boot")
      Module.Safe:ShowBootWindow(BootType.Restart)
      return false
    end
  end
  return true
end

-- Original source @SafeModule.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:InstallBoot]
SafeModule.InstallBoot = function(self)
  SafeLogic.InstallBoot()
end

-- Original source @SafeModule.lua, lines 145-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:CheckWeakBoot]
SafeModule.CheckWeakBoot = function(self)
  local bootState = SafeLogic.GetBootState()
  local bIsInstalled = SafeLogic.IsBootInstalled()
  logerror("SafeModule:CheckWeakBoot", bootState, bIsInstalled)
  if bootState == BootStatus.WeakOpen and not bIsInstalled then
    return Module.Safe:ShowBootWindow(BootType.WeakOpen)
  end
end

-- Original source @SafeModule.lua, lines 157-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowAccountProtectionWindow]
SafeModule.ShowAccountProtectionWindow = function(self, url)
  if Facade.UIManager:GetPopUIByUINavId(UIName2ID.CommonPopWindowsRichText, false) then
    logerror("SafeModule:ShowAccountProtectionWindow: CommonPopWindowsRichText is already shown")
    return
  end
  loginfo("[GCloudSDKModule] ShowAccountProtectionWindow ", url)

  local function callback()
    local url = SafeLogic.GetAccountProtectionUrl(url)
    Module.GCloudSDK:OpenUrl(url)
  end

  local textContentInfo = {
    Content = Module.GCloudSDK.Config.Loc.AccountProtectText,
    Title = Module.GCloudSDK.Config.Loc.SafeTips,
    BtnText = Module.GCloudSDK.Config.Loc.GoToFace,
    BtnEnable = true,
    Callback = callback
  }
  Module.CommonWidget:ShowCommonPopWindowV2Confirm(nil, nil, textContentInfo)
end

-- Original source @SafeModule.lua, lines 180-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowSafePopWindow]
SafeModule.ShowSafePopWindow = function(self, info)
  local popupPromise = Promise.New()
  Facade.UIManager:AsyncShowUI(UIName2ID.SafePopWindow, nil, nil, info, popupPromise)
  return popupPromise
end

-- Original source @SafeModule.lua, lines 186-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowKickOutWindow]
SafeModule.ShowKickOutWindow = function(self, showTxt, confirmText)
  local UDFMGameLoadingManager = import("DFMGameLoadingManager")
  local DFMGameLoadingManager = UDFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
  local bIsLoading = DFMGameLoadingManager and DFMGameLoadingManager:IsLoading() or Server.MatchServer:IsSeamlessTravel() or Server.MatchServer:GetIsWaitForGotoGame()
  local bIsInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game or Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.SafeHouseToGame
  logerror("SafeModule:ShowKickOutWindow:", bIsLoading, bIsInGame)
  if bIsLoading or bIsInGame then
    Module.GCloudSDK:ShowCommonTip(showTxt, confirmText, nil, true, SafeCallBack(SafeLogic.BackToLogin, nil, false), nil, true)
  else
    local info = {
      Content = showTxt,
      IsOneBtn = true,
      ConfirmText = confirmText,
      ConfirmCallback = SafeCallBack(SafeLogic.BackToLogin)
    }
    Module.Safe:ShowSafePopWindow(info)
  end
end

-- Original source @SafeModule.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:CheckNtfs]
SafeModule.CheckNtfs = function(self)
  return SafeLogic.CheckNtfs()
end

-- Original source @SafeModule.lua, lines 210-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowSecondPwdSetPanel]
SafeModule.ShowSecondPwdSetPanel = function(self, params)
  logerror("SafeModule:ShowSecondPwdSetPanel")
  Facade.UIManager:AsyncShowUI(UIName2ID.SecondPwdSetPanel, nil, nil, params)
end

-- Original source @SafeModule.lua, lines 215-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowSecondPwdVerifyPanel]
SafeModule.ShowSecondPwdVerifyPanel = function(self, params)
  logerror("SafeModule:ShowSecondPwdVerifyPanel")
  Facade.UIManager:AsyncShowUI(UIName2ID.SecondPwdVerifyPanel, nil, nil, params)
end

-- Original source @SafeModule.lua, lines 220-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowSecondPwdProtectPanel]
SafeModule.ShowSecondPwdProtectPanel = function(self, params)
  logerror("SafeModule:ShowSecondPwdProtectPanel")
  Facade.UIManager:AsyncShowUI(UIName2ID.SecondPwdProtectPanel, nil, nil, params, bIsSet)
end

-- Original source @SafeModule.lua, lines 225-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SafeModule.SafeModule][string:ShowFreeLimitSetPanel]
SafeModule.ShowFreeLimitSetPanel = function(self, params)
  logerror("SafeModule:ShowFreeLimitSetPanel")
  Facade.UIManager:AsyncShowUI(UIName2ID.SecondPwdFreeLitmitSetPanel, nil, nil, params)
end

return SafeModule
