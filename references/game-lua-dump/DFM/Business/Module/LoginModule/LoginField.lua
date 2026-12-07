-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.LoginField
-- Debug sources: @LoginField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginField = {}

-- Original source @LoginField.lua, lines 11-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:Ctor]
LoginField.Ctor = function(self)
  self.bAutoLogin = false
  self.bTestAutoMatch = false
  self.bTestMatchId = 0
  self.currentServerGroup = nil
  self.matchGameMode = 0
  self.autoLoginParam = nil
  self.guideStageIdList = nil
  self.stackUI = {}
  self.useLogoutRet = false
  self.ageBtnClickEnable = true
  self._RefreshTokenFlag = false
  self._bIsInCenterControlFlow = false
  if IsPS5Family() or IsXboxSeries() then
    self.bHasBoundLiPass = false
    self.bConnectSucceed = false
    self.bHasCheckedPlatformMultiplayerPrivilege = false
    self.bCanEnterMultiplayerMode = false
  end
end

-- Original source @LoginField.lua, lines 33-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetIsFirstEnterLogin]
LoginField.GetIsFirstEnterLogin = function(self)
  local gameLoginIns = UGameLogin.Get(GetGameInstance())
  if gameLoginIns then
    return gameLoginIns:GetIsFirstEnterLogin()
  else
    return false
  end
end

-- Original source @LoginField.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:AlreadyEnteredLogin]
LoginField.AlreadyEnteredLogin = function(self)
  local gameLoginIns = UGameLogin.Get(GetGameInstance())
  if gameLoginIns then
    gameLoginIns:AlreadyEnteredLogin()
  end
end

-- Original source @LoginField.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetAutoLogin]
LoginField.SetAutoLogin = function(self, bAutoLogin, bOnlyShipping)
  if bOnlyShipping and not VersionUtil.IsShipping() then
    logerror("LoginField:SetAutoLogin bOnlyShipping, so return")
    return
  end
  Facade.ConfigManager:SetBoolean("AutoLogin", bAutoLogin)
end

-- Original source @LoginField.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetAutoLogin]
LoginField.GetAutoLogin = function(self)
  return Facade.ConfigManager:GetBoolean("AutoLogin", false)
end

-- Original source @LoginField.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetLoginFailedNum]
LoginField.SetLoginFailedNum = function(self, failedNum)
  Facade.ConfigManager:SetNumber("LoginFailedNum", failedNum)
end

-- Original source @LoginField.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetLoginFailedNum]
LoginField.GetLoginFailedNum = function(self)
  return Facade.ConfigManager:GetNumber("LoginFailedNum", 0)
end

-- Original source @LoginField.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetForbidLoginTime]
LoginField.SetForbidLoginTime = function(self, forbidTime)
  Facade.ConfigManager:SetNumber("LoginForbidTime", forbidTime)
end

-- Original source @LoginField.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetForbidLoginTime]
LoginField.GetForbidLoginTime = function(self)
  return Facade.ConfigManager:GetNumber("LoginForbidTime", 0)
end

-- Original source @LoginField.lua, lines 78-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetForBidLoginTips]
LoginField.GetForBidLoginTips = function(self)
  local sec = self:GetForbidLoginTime() - TimeUtil.GetCurrentTime()
  if 0 <= sec then
    return string.format(Module.Login.Config.Loc.LoginLimitTips, sec)
  else
    return string.format(Module.Login.Config.Loc.LoginLimitTips, 0)
  end
end

-- Original source @LoginField.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetTestAutoLoginMatch]
LoginField.SetTestAutoLoginMatch = function(self, bTestAutoMatch)
  self.bTestAutoMatch = bTestAutoMatch
end

-- Original source @LoginField.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetTestAutoLoginMatch]
LoginField.GetTestAutoLoginMatch = function(self)
  return self.bTestAutoMatch
end

-- Original source @LoginField.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetTestMatchId]
LoginField.SetTestMatchId = function(self, bTestMatchId)
  self.bTestMatchId = bTestMatchId
end

-- Original source @LoginField.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetTestMatchId]
LoginField.GetTestMatchId = function(self)
  return self.bTestMatchId
end

-- Original source @LoginField.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetServiceAgreeFlag]
LoginField.SetServiceAgreeFlag = function(self, bIsReadServiceInfo)
  Facade.ConfigManager:SetBoolean("ReadServiceFlag", bIsReadServiceInfo)
end

-- Original source @LoginField.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetServiceAgreeFlag]
LoginField.GetServiceAgreeFlag = function(self)
  return Facade.ConfigManager:GetBoolean("ReadServiceFlag", false)
end

-- Original source @LoginField.lua, lines 112-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetCurrentServerGroup]
LoginField.GetCurrentServerGroup = function(self)
  if self then
    return self.currentServerGroup
  else
    return nil
  end
end

-- Original source @LoginField.lua, lines 120-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetCurrentServerGroup]
LoginField.SetCurrentServerGroup = function(self, groupName)
  if self then
    self.currentServerGroup = groupName
  end
end

-- Original source @LoginField.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetTestAutoLoginMatchGameMode]
LoginField.SetTestAutoLoginMatchGameMode = function(self, matchGameMode)
  self.matchGameMode = matchGameMode
end

-- Original source @LoginField.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetTestAutoLoginMatchGameMode]
LoginField.GetTestAutoLoginMatchGameMode = function(self)
  return self.matchGameMode
end

-- Original source @LoginField.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetTestAutoLoginParam]
LoginField.SetTestAutoLoginParam = function(self, param)
  self.autoLoginParam = param
end

-- Original source @LoginField.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetTestAutoLoginParam]
LoginField.GetTestAutoLoginParam = function(self)
  return self.autoLoginParam
end

-- Original source @LoginField.lua, lines 142-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetCurGuideStage]
LoginField.GetCurGuideStage = function(self)
  local playerInfo = Server.SDKInfoServer:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:GetGuideStageIdList()
  else
    log("GetCurGuideStage stageIdList is nil")
    return nil
  end
end

-- Original source @LoginField.lua, lines 152-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetCurGuideStage]
LoginField.SetCurGuideStage = function(self, stageIdList)
  local playerInfo = Server.SDKInfoServer:GetGamePlayerInfo()
  if playerInfo and stageIdList then
    playerInfo:SetGuideStageIdList(stageIdList)
  else
    log("SetCurGuideStage stageIdList is nil")
  end
end

-- Original source @LoginField.lua, lines 161-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:AddStackUI]
LoginField.AddStackUI = function(self, ui)
  loginfo("LoginField:AddStackUI")
  if ui == nil then
    return
  end
  table.insert(self.stackUI, ui)
end

-- Original source @LoginField.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetStackUI]
LoginField.GetStackUI = function(self)
  return self.stackUI
end

-- Original source @LoginField.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:ClearStackUI]
LoginField.ClearStackUI = function(self)
  self.stackUI = {}
end

-- Original source @LoginField.lua, lines 178-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:OnClearField]
LoginField.OnClearField = function(self)
  for index, value in ipairs(self.stackUI) do
    if value then
      loginfo("LoginField:CloseUI")
      Facade.UIManager:CloseUIByHandle(value)
    end
  end
  self:ClearStackUI()
  if self._INTLPanel then
    Facade.UIManager:CloseUI(self._INTLPanel)
    self._INTLPanel = nil
  end
end

-- Original source @LoginField.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:IsPlayerKickOut]
LoginField.IsPlayerKickOut = function(self)
  return self.IsKickout
end

-- Original source @LoginField.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetIsKickOut]
LoginField.SetIsKickOut = function(self, IsKickout)
  self.IsKickout = IsKickout
end

-- Original source @LoginField.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetLoginState]
LoginField.SetLoginState = function(self, IsLoginNow)
  self.IsLoginNow = IsLoginNow
end

-- Original source @LoginField.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetLoginState]
LoginField.GetLoginState = function(self)
  return self.IsLoginNow
end

-- Original source @LoginField.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetDirectLogin]
LoginField.SetDirectLogin = function(self, bIsDirectLogin)
  self.bIsDirectLogin = bIsDirectLogin
end

-- Original source @LoginField.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetDirectLogin]
LoginField.GetDirectLogin = function(self)
  return self.bIsDirectLogin
end

-- Original source @LoginField.lua, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetINTLPanel]
LoginField.SetINTLPanel = function(self, panel)
  self._INTLPanel = panel
end

-- Original source @LoginField.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetINTLPanel]
LoginField.GetINTLPanel = function(self)
  return self._INTLPanel
end

-- Original source @LoginField.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetLogoutRet]
LoginField.GetLogoutRet = function(self)
  return Facade.ConfigManager:GetBoolean("LogoutRet", false)
end

-- Original source @LoginField.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetLogoutRet]
LoginField.SetLogoutRet = function(self, bLogoutRet)
  Facade.ConfigManager:SetBoolean("LogoutRet", bLogoutRet)
end

-- Original source @LoginField.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetRefreshTokenFlag]
LoginField.SetRefreshTokenFlag = function(self, flag)
  self._RefreshTokenFlag = flag
end

-- Original source @LoginField.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetRefreshTokenFlag]
LoginField.GetRefreshTokenFlag = function(self, flag)
  return self._RefreshTokenFlag
end

-- Original source @LoginField.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetVnAgeInfoRequestHandle]
LoginField.SetVnAgeInfoRequestHandle = function(self, handle)
  self._VnAgeInfoRequestHandle = handle
end

-- Original source @LoginField.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetVnAgeInfoRequestHandle]
LoginField.GetVnAgeInfoRequestHandle = function(self)
  return self._VnAgeInfoRequestHandle
end

-- Original source @LoginField.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetGarenaLoadingUIHandle]
LoginField.GetGarenaLoadingUIHandle = function(self)
  return self.GarenaLoadingUIHandle
end

-- Original source @LoginField.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetGarenaLoadingUIHandle]
LoginField.SetGarenaLoadingUIHandle = function(self, GarenaLoadingUIHandle)
  self.GarenaLoadingUIHandle = GarenaLoadingUIHandle
end

-- Original source @LoginField.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetHasBoundLiPass]
LoginField.SetHasBoundLiPass = function(self, bHasBoundLiPass)
  self.bHasBoundLiPass = bHasBoundLiPass
end

-- Original source @LoginField.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetHasBoundLiPass]
LoginField.GetHasBoundLiPass = function(self)
  return self.bHasBoundLiPass
end

-- Original source @LoginField.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetConnectSucceed]
LoginField.SetConnectSucceed = function(self, bConnectSucceed)
  self.bConnectSucceed = bConnectSucceed
end

-- Original source @LoginField.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetConnectSucceed]
LoginField.GetConnectSucceed = function(self)
  return self.bConnectSucceed
end

-- Original source @LoginField.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetCanEnterMultiplayerMode]
LoginField.GetCanEnterMultiplayerMode = function(self)
  return self.bCanEnterMultiplayerMode
end

-- Original source @LoginField.lua, lines 278-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SaveAccountLimitStatus]
LoginField.SaveAccountLimitStatus = function(self, bIsLimit, showText)
  self._bIsLimit = bIsLimit
  self._showText = showText
end

-- Original source @LoginField.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetAccountLimitStatus]
LoginField.GetAccountLimitStatus = function(self)
  return {
    bIsLimit = self._bIsLimit or false,
    showText = self._showText
  }
end

-- Original source @LoginField.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SaveRefreshTokenTimeStamp]
LoginField.SaveRefreshTokenTimeStamp = function(self)
  Facade.ConfigManager:SetNumber("RefreshTokenTimeStamp", os.time())
end

-- Original source @LoginField.lua, lines 291-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:CheckRefreshTokenLock]
LoginField.CheckRefreshTokenLock = function(self)
  local RefreshTokenTimeStamp = Facade.ConfigManager:GetNumber("RefreshTokenTimeStamp", 0)
  if os.time() - RefreshTokenTimeStamp >= 10 then
    return false
  end
  return true
end

-- Original source @LoginField.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetIsInCenterControlFlow]
LoginField.SetIsInCenterControlFlow = function(self, bIsInCenterControlFlow)
  self._bIsInCenterControlFlow = bIsInCenterControlFlow
end

-- Original source @LoginField.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetIsInCenterControlFlow]
LoginField.GetIsInCenterControlFlow = function(self)
  return self._bIsInCenterControlFlow
end

-- Original source @LoginField.lua, lines 315-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GenerateCenterControlFlowRetCode]
LoginField.GenerateCenterControlFlowRetCode = function(self, retCode)
  if self._bIsInCenterControlFlow then
    return string.format("20-%s", retCode)
  else
    return retCode
  end
end

-- Original source @LoginField.lua, lines 323-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:SetRandomKey]
LoginField.SetRandomKey = function(self, key)
  self._randomKey = key
end

-- Original source @LoginField.lua, lines 327-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginField][string:GetRandomKey]
LoginField.GetRandomKey = function(self)
  return self._randomKey
end

return LoginField
