-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LoginInteractLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginInteractLogic = {}

-- Original source @LoginInteractLogic.lua, lines 113-124.
-- First live path: PRIMARY.debug.registry[number:1044]
LoginInteractLogic.LoginInteractLogic = function(ret)
  logerror("[_OnGameCenterAuth]...")
  local tab = LoginUtil.ParseLoginRet(ret)
  if tab.methodID == 170 then
    if tab.retCode == 0 then
      Facade.ConfigManager:SetBoolean("GameCenterAuth", true)
    else
      Facade.ConfigManager:SetBoolean("GameCenterAuth", false)
    end
  end
end

-- Original source @LoginInteractLogic.lua, lines 127-357.
-- First live path: PRIMARY.debug.registry[number:948]
LoginInteractLogic.LoginInteractLogic__L127_357 = function(ret)
  logerror("[OnGetThirdPartInfoRet]...")
  local tab = LoginUtil.ParseLoginRet(ret)
  if IsBuildRegionGlobal() and tab.retCode == 15 then
    Module.CommonTips:ShowSimpleTip(Module.GCloudSDK.Config.Loc.WeChatNotInstalled)
    return
  end
  local loginMethodIdGlobal = {13100, 13101}
  if IsHD() and IsBuildRegionGlobal() and IsWeGameEnabled() and tab.methodID == 13101 then
    logerror("[OnGetThirdPartInfoRet] IsHD() and IsBuildRegionGlobal() and IsWeGameEnabled() and tab.methodID == 13101")
    return
  end
  if not (not IsBuildRegionGlobal() or table.contains(loginMethodIdGlobal, tab.methodID)) or IsBuildRegionGA() and tab.methodID ~= 13100 and tab.methodID ~= 102 and tab.methodID ~= 13101 and tab.methodID ~= 101 then
    logerror("[OnGetThirdPartInfoRet] filter unnecessary methodId:", tab.methodID)
    return
  end
  if IsBuildRegionGA() and Facade.ModuleManager:IsModuleValid("AccountBind") and Module.AccountBind.Field._bIsBinding then
    return
  end
  if IsHD() and IsWeGameEnabled() and Module.Login:CheckLockNow() then
    logerror("login channel _OnGetThirdPartInfoRet LockNow")
    local tips = Module.Login.Field:GetForBidLoginTips()
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(tips, SafeCallBack(this._ReturnToLoginScene, nil, false), Module.Login.Config.Loc.ExitClient, nil, true)
  end
  if Module.Login.Field:GetRefreshTokenFlag() == true then
    logerror("[OnGetThirdPartInfoRet] refresh pay token now")
    if tab.token and tab.token ~= "" then
      logerror("[OnGetThirdPartInfoRet] set token:", tab.token)
      Server.SDKInfoServer:SetToken(tab.token)
    else
      logerror("[OnGetThirdPartInfoRet] token is empty")
    end
    Server.PayServer:ReqAccountUpdatePayToken()
    Module.Login.Field:SetRefreshTokenFlag(false)
    return
  end
  if IsBuildRegionGA() and PLATFORM_ANDROID then
    Module.Login.Config.Events.evtOnRefreshLoginPanel:Invoke(0)
    if tab.retCode == 9999 and tab.thirdCode == 3007 then
      logerror("DFMGameSDK_UDFMGameLogin_OnINTLAuthResult AccessToken time out")
      Module.Login:Logout()
      return
    end
  end
  if tab.wg_login_info then
    Server.SDKInfoServer:SetWeLoginInfo(tab.wg_login_info)
  else
    logerror("[OnGetThirdPartInfoRet] no welogininfo")
  end
  if IsBuildRegionCN() and tab.retCode == 20 then
    logerror("[OnGetThirdPartInfoRet] user entered center control flow")
    Module.Login.Field:SetIsInCenterControlFlow(true)
  end
  if tab.retCode == 2 then
    Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.CancelAuth)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.Login_LoginEnd, tab.openId, false, Module.Login.Field:GenerateCenterControlFlowRetCode(tab.retCode))
    Module.Login.Field:SetIsInCenterControlFlow(false)
    return
  end
  if tab.channelId == 0 then
    local curFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if curFlow == EGameFlowStageType.Login then
      Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.ThirdPartyLoginFailed)
    end
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.Login_LoginEnd, tab.openId, false, Module.Login.Field:GenerateCenterControlFlowRetCode(tab.retCode))
    Module.Login.Field:SetIsInCenterControlFlow(false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    return
  end
  Server.SDKInfoServer:SetLoginRelatedInfo(tab)
  if IsConsole() then
    loginfo("_OnGetThirdPartInfoRet: xsx跳过网吧检测")
  elseif IsHD() or _WITH_EDITOR == 1 then
    logerror("[OnGetThirdPartInfoRet] request netbar priv now...")
    local UGameNetBar = import("DFMGameNetBar")
    local UGameNetBarIns = UGameNetBar.Get(GetGameInstance())
    local UAppSetting = import("AppSetting")
    local AppSetting = UAppSetting.Get()
    local bIsOversea = IsBuildRegionCN()
    if IsBuildRegionCN() then
      UGameNetBarIns:ReqNetBarLevel(tab.openId, 10180, 0, tab.token, false)
    elseif Server.SDKInfoServer:IsRegionKorea() then
      UGameNetBarIns:ReqNetBarLevel(tab.openId, 20010, 0, tab.token, true)
    end
  end
  if DFHD_LUA == 1 then
    Server.SDKInfoServer:SetToken(tab.token)
  end
  if IsHD() then
    logerror("[OnGetThirdPartInfoRet] UHighlightMomentMgr.SetupLoginInfo")
    UHighlightMomentMgr.SetupLoginInfo(tab.openId)
  end
  if IsConsole() and (tab.retCode == 4 or tab.retCode == 9999 or tab.retCode == 5) then
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.Login_LoginEnd, tab.openId, false, Module.Login.Field:GenerateCenterControlFlowRetCode(tab.retCode))
    Module.Login.Field:SetIsInCenterControlFlow(false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    return
  end
  if IsPS5Family() or IsXboxSeries() then
    if tab.bindList then
      local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
      local Json = JsonFactory.createJson()
      local bindList = Json.decode(tab.bindList)
      if bindList then
        local bindInfoContainsEmail = false
        for _, bindInfo in pairs(bindList) do
          if bindInfo ~= nil and bindInfo.channel_info ~= nil and bindInfo.channel_info.email ~= nil then
            bindInfoContainsEmail = true
          end
        end
        if bindInfoContainsEmail then
          Module.Login.Field:SetHasBoundLiPass(true)
        end
      end
    end
    if IsPS5Family() and RefreshTokenTimerHandle == nil then
      RefreshTokenTimerHandle = Timer:NewIns(RefreshTokenIntervalInSeconds, 0)
      RefreshTokenTimerHandle:AddListener(function()
        loginfo("Refresh PS5 token")
        local permissions = "psn:s2s openid id_token:psn.basic_claims"
        UE.LevelInfiniteAPI.LoginChannelWithLIPass(EChannelType.kChannelPS5, permissions, "{}")
        Module.Login.Field:SetRefreshTokenFlag(true)
      end)
      RefreshTokenTimerHandle:Start()
    end
  end
  if IsConsole() then
    local UGPUINavigationManager = import("GPUINavigationManager")
    local UDFNavigationSelectorBase = import("DFNavigationSelectorBase")
    WidgetUtil.SetFreeAnalogCursorIsBlockedByKey("INTL", false)
    UDFNavigationSelectorBase.SetHighlight_DirectlyOrNavigation(false)
  end
  if this._CheckRegionBrazilGlobalMinor() then
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    this._ShowLimitConfirmWindow(Module.Login.Config.RawString.MinorLimitGlobal, false)
    return
  end
  local firstLogin = tab.firstLogin
  local realNameAuth = tab.realNameAuth
  local openId = tab.openId
  logerror("[OnGetThirdPartInfoRet] realNameAuth = {1}, firstLogin = {2}, openId = {3}, retCode = {4} channelId = {5}", realNameAuth, firstLogin, openId, tab.retCode, tab.channelId)
  if PLATFORM_WINDOWS and (IsBuildRegionGlobal() or IsBuildRegionGA()) and IsWeGameEnabled() then
    realNameAuth = false
  end
  if PLATFORM_WINDOWS then
    if not realNameAuth and openId and openId ~= "" then
      logerror("[OnGetThirdPartInfoRet] ConnectMSDK...")
      this._ConnectMSDK()
      return
    end
  elseif tab.retCode == 0 and openId and openId ~= "" then
    logerror("[OnGetThirdPartInfoRet] ConnectMSDK...")
    this._ConnectMSDK()
    return
  end
  if not firstLogin then
    Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.FailGetThirdPartAccountInfoTip)
  end
  Module.Login.Config.Events.evtOnLoginFailed:Invoke()
end

-- Original source @LoginInteractLogic.lua, lines 372-382.
-- First live path: PRIMARY.debug.registry[number:1048]
LoginInteractLogic.LoginInteractLogic__L372_382 = function(ret)
  logerror("[_OnINTLComplianceRet]...")
  if ret then
    if IsMobile() then
      Server.SDKInfoServer:SetRegionCode(ret.region)
      Server.SDKInfoServer:SetPlayerAdultState(ret.adultStatus)
    end
    Server.SDKInfoServer:SetINTLComplianceInfo(ret)
  end
end

-- Original source @LoginInteractLogic.lua, lines 540-608.
-- First live path: PRIMARY.debug.registry[number:1046]
LoginInteractLogic.LoginInteractLogic__L540_608 = function(ret)
  logerror("OnLogoutRet")
  logtable(ret, true)
  local tab = LoginUtil.ParseBaseRet(ret)
  if tab and tab.extraJson then
    local extraJson = string.gsub(tab.extraJson, "\\(.)", "%1")
    if string.find(extraJson, "skipUpdate") then
      logerror("OnLogoutRet Luanch form dflauncher, ignore")
      return
    else
      Server.SDKInfoServer:SetLaunchForm(extraJson)
      logerror("OnLogoutRet Luanch do not form dflauncher")
    end
  end
  Module.Login.Field:SetLogoutRet(true)
  Server.SDKInfoServer:SetConnectInfo(nil)
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if tab.retCode == 1012 then
    Server.SDKInfoServer:SetLastConnectChannelID(0)
    Server.SDKInfoServer:SetLastSubChannelID(0)
    if gameflow == EGameFlowStageType.Login then
      local channelId = Server.SDKInfoServer:GetLaunchChannelId()
      logerror("OnLogoutRet 1012 channelId = ", channelId)
      this.GetThirdPartInfo(channelId)
    else
      Module.Login.Field:SetDirectLogin(true)
      Module.Login:BackToLogin()
      logerror("OnLogoutRet 1012 not login scene do not deal")
    end
  elseif tab.retCode == 1013 then
    Server.SDKInfoServer:SetLastConnectChannelID(0)
    Server.SDKInfoServer:SetLastSubChannelID(0)
    if gameflow == EGameFlowStageType.Login then
      logerror("OnLogoutRet 1013 login scene")
      this.HandleDiffAccount()
    else
      logerror("OnLogoutRet 1013 not login scene")
      Module.Login:BackToLogin()
    end
  elseif tab.retCode == 0 then
    local channelId = Server.SDKInfoServer:GetLaunchChannelId()
    local lastId = Server.SDKInfoServer:GetLastConnectChannelID()
    logerror("OnLogoutRet 0 lastId and channelId is ", lastId, channelId)
    logerror("CurGameFlow is ", gameflow)
    if gameflow == EGameFlowStageType.Login then
      if channelId == 0 and lastId ~= 0 then
        Module.Login:AutoLogin(lastId)
      elseif lastId == channelId and lastId ~= 0 then
        Module.Login:AutoLogin(lastId)
      else
        this.GetThirdPartInfo(channelId)
      end
    elseif channelId ~= 0 then
      Server.AccountServer:ReportAccountLaunchId(channelId)
    end
  end
end

-- Original source @LoginInteractLogic.lua, lines 1534-1537.
-- First live path: PRIMARY._G[string:ForceEnableIntro]
LoginInteractLogic.ForceEnableIntro = function()
  FlagForceEnableIntro = true
  loginfo("ForceEnableIntro: ", FlagForceEnableIntro)
end

return LoginInteractLogic
