-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.LoginInteractLogic
-- Debug sources: @LoginInteractLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginInteractLogic = {}

-- Original source @LoginInteractLogic.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:HandleDiffAccount].<upvalue:log>
LoginInteractLogic.HandleDiffAccount = function(...)
  loginfo("[LoginInteractLogic]", ...)
end

-- Original source @LoginInteractLogic.lua, lines 47-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:BindCallbacks]
LoginInteractLogic.BindCallbacks = function()
  log("BindCallbacks")
  if UGameLoginIns then
    UGameLoginIns.OnLoginRetDelegate:Clear()
    UGameLoginIns.OnLoginRetDelegate:Add(this._OnGetThirdPartInfoRet)
    UGameLoginIns.OnLoginRetDelegate:Add(this._OnGameCenterAuth)
    UGameLoginIns.OnBaseRetDelegate:Clear()
    UGameLoginIns.OnBaseRetDelegate:Add(this._OnLogoutRet)
    UGameLoginIns.INTLComplianceResultDelegate:Clear()
    UGameLoginIns.INTLComplianceResultDelegate:Add(this._OnINTLComplianceRet)
  end
  Facade.ProtoManager.Events.evtOnConnectSuccess:AddListener(this._OnConnectSuccess)
  Facade.ProtoManager.Events.evtOnConnectFail:AddListener(this._OnConnectFail)
  Module.Login.Config.Events.evtOnRegisterSuccess:AddListener(this._OnRegisterSuccess)
  Module.Login.Config.Events.evtOnRegisterFail:AddListener(this._OnRegisterFail)
  Facade.ProtoManager.Events.evtOnTmpRelayConnected:AddListener(this._OnReconnectLoginOperate)
  Facade.ProtoManager.Events.evtOnCancelReconnect:AddListener(this._OnCancelReconnect)
  Module.Login.Config.Events.evtOnLoginFailed:AddListener(this._OnLoginFailed)
  Module.Login.Config.Events.evtOnRefreshToken:AddListener(this._OnRefreshToken)
  Facade.ProtoManager:AddNtfListener("CSGatewayKickPlayerNtf", this._OnCSGatewayKickPlayerNtf)
  Server.AccountServer.Events.evtOnGetPunishNtf:AddListener(this._OnGetPunishedNtf)
  Facade.ProtoManager.Events.evtOnNetBarResultNtf:AddListener(this._OnNetBarResultNtf)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:AddListener(this._OnGCloudSDKWebBrowserCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:AddListener(this._OnWebViewClose)
  Facade.UIManager.Events.evtOnCultureChanged:AddListener(this._OnCultureChanged)
end

-- Original source @LoginInteractLogic.lua, lines 78-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:UnbindCallbacks]
LoginInteractLogic.UnbindCallbacks = function()
  log("UnbindCallbacks")
  if UGameLoginIns then
    UGameLoginIns.OnLoginRetDelegate:Clear()
    UGameLoginIns.OnBaseRetDelegate:Clear()
    UGameLoginIns.INTLComplianceResultDelegate:Clear()
  end
  Facade.ProtoManager.Events.evtOnTmpRelayConnected:RemoveListener(this._OnReconnectLoginOperate)
  Facade.ProtoManager.Events.evtOnCancelReconnect:RemoveListener(this._OnCancelReconnect)
  Facade.ProtoManager.Events.evtOnConnectSuccess:RemoveListener(this._OnConnectSuccess)
  Facade.ProtoManager.Events.evtOnConnectFail:RemoveListener(this._OnConnectFail)
  Module.Login.Config.Events.evtOnRegisterSuccess:RemoveListener(this._OnRegisterSuccess)
  Module.Login.Config.Events.evtOnRegisterFail:RemoveListener(this._OnRegisterFail)
  Module.Login.Config.Events.evtOnLoginFailed:RemoveListener(this._OnLoginFailed)
  Facade.ProtoManager:RemoveNtfListener("CSGatewayKickPlayerNtf", this._OnCSGatewayKickPlayerNtf)
  Server.AccountServer.Events.evtOnGetPunishNtf:RemoveListener(this._OnGetPunishedNtf)
  Facade.ProtoManager.Events.evtOnNetBarResultNtf:RemoveListener(this._OnNetBarResultNtf)
  Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback:RemoveListener(this._OnGCloudSDKWebBrowserCallback)
  Facade.UIManager.Events.evtOnCultureChanged:RemoveListener(this._OnCultureChanged)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:RemoveListener(this._OnWebViewClose)
end

-- Original source @LoginInteractLogic.lua, lines 103-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:GetThirdPartInfo]
LoginInteractLogic.GetThirdPartInfo = function(channel, bIsQRCode)
  logerror("[LoginInteractLogic][GetThirdPartInfo] channel, bIsQRCode:", channel, bIsQRCode)
  Module.Login.Config.Events.evtOnLoginStartGetThirdPartInfo:Invoke()
  if bIsQRCode then
    Module.Login:SDKQRCodeLogin(channel)
  else
    Module.Login:SDKLogin(channel)
  end
end

-- Original source @LoginInteractLogic.lua, lines 359-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_CheckRegionBrazilGlobalMinor]
LoginInteractLogic.CheckRegionBrazilGlobalMinor = function()
  logerror("[_CheckRegionBrazilGlobalMinor]...")
  if IsBuildRegionGlobal() and Server.SDKInfoServer:GetRegionCode() == "BR" and Server.SDKInfoServer:GetPlayerAdultState() ~= 1 then
    logerror("[_CheckRegionBrazilGlobalMinor] is BrazilGlobalMinor")
    return true
  end
  logerror("[_CheckRegionBrazilGlobalMinor] is not BrazilGlobalMinor")
  return false
end

-- Original source @LoginInteractLogic.lua, lines 392-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnCSGatewayKickPlayerNtf]
LoginInteractLogic.OnCSGatewayKickPlayerNtf = function(ntf)
  logerror("this:_OnCSGatewayKickPlayerNtf", ntf.reason)
  Module.Login.Config.Events.evtOnGatewayKickPlayer:Invoke()
  Module.Tss:Logout()
  Module.Login.Field:SetIsKickOut(true)
  if ntf.reason == 2 or ntf.reason == 4 or ntf.reason == 6 or ntf.reason == 7 then
    Facade.ProtoManager:SetEnableReconnect(false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    if Server.AccountServer:IsPlayerInGame() == true then
      local reconnectSubSystem = UE.SeamlessReconnectSubSystem.Get(GetWorld())
      if reconnectSubSystem then
        reconnectSubSystem:StopListenNetDisconnect()
        reconnectSubSystem:NetDisconnectTest()
      end
    end
  end
  local showTxt = ""
  local openIdStr = Module.RoleInfo:GOpenIdEncryption(Server.AccountServer:GetPlayerIdStr())
  loginfo(ntf.custom_reason, type(ntf.custom_reason), tostring(ntf.custom_reason == ""))
  if ntf.custom_reason and ntf.custom_reason ~= "" then
    showTxt = ntf.custom_reason
    if openIdStr ~= "" then
      showTxt = showTxt .. "\n" .. "UID:" .. openIdStr
    end
  elseif ntf.cross_platform == true then
    if Server.AccountServer:IsPlayerInGame() then
      showTxt = Module.Login.Config.Loc.LoginCrossPlatform
    else
      showTxt = Module.Login.Config.Loc.LoginCrossPlatformLobby
    end
  else
    local kickPlayerReasonData = Facade.TableManager:GetTable("KickPlayerReason")
    ensure(kickPlayerReasonData, "Invalid KickPlayerReason Table")
    loginfo("reason = ", tostring(ntf.reason))
    local findedMsgData = table.find(kickPlayerReasonData, function(v, k)
      return k == tostring(ntf.reason)
    end)
    if findedMsgData then
      if openIdStr ~= "" then
        showTxt = findedMsgData.Message .. "\n" .. "UID:" .. openIdStr
      else
        showTxt = findedMsgData.Message
      end
      loginfo("Message = ", findedMsgData.Message)
    else
      logerror("Get Invalid Data! reason = ", tostring(ntf.reason))
      showTxt = string.format(Module.Login.Config.Loc.UnConfigText, ntf.reason)
    end
  end
  if ntf and ntf.reason == 4 and IsHD() then
    logerror("this:_OnCSGatewayKickPlayerNtf Kill ue5 now")
    Module.LobbyBHD:KillUE5(EDFKillBHDReason.GateKickPlayer)
  end
  Facade.ProtoManager:TryDisConnectServer(true)
  Facade.ProtoManager:StopHeartbeatTimer()
  local confirmText = Module.Login.Config.Loc.BackToLogin
  if IsHD() and IsWeGameEnabled() then
    confirmText = Module.Login.Config.Loc.ExitClient
  end
  if ntf.reason == 6 then
    Module.Login:SaveAccountLimitStatus(true, showTxt)
    Module.Safe:ShowAccountLimitWindow(showTxt, confirmText, Module.Login.Config.Loc.CustomerHelp)
  else
    Module.Safe:ShowKickOutWindow(showTxt, confirmText)
  end
end

-- Original source @LoginInteractLogic.lua, lines 468-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnGetPunishedNtf]
LoginInteractLogic.OnGetPunishedNtf = function(msg, ntf)
  logwarning("[PunishNtf]", "当前账号触发处罚", tostring(ntf.reason), ntf.custom_reason)
  if not msg then
    Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.PunishDataInvalid)
    return
  end
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(msg, nil, Module.Login.Config.Loc.ConfirmBtnText)
end

-- Original source @LoginInteractLogic.lua, lines 482-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnNetBarResultNtf]
LoginInteractLogic.OnNetBarResultNtf = function(bIsNetBarMachine, tokenBuff, tokenLen, ip, macSize, macs)
  logerror("[NetBarNtf] bIsNetbarMachine:{0}  token:{1}  ip = {2}", bIsNetBarMachine, tokenBuff, ip)
  Server.SDKInfoServer:SetNetBarInfo(bIsNetBarMachine, tokenBuff, tokenLen, ip, macSize, macs)
  if (IsHD() or _WITH_EDITOR == 1) and Server.SDKInfoServer:GetConnectedIP() ~= "" then
    logerror("[NetBarNtf] request login")
    this._LoginReqOperate(ELoginReqType.ConnectSuccess)
  else
    logerror("[NetBarNtf] check connectIp:", Server.SDKInfoServer:GetConnectedIP())
  end
end

-- Original source @LoginInteractLogic.lua, lines 495-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_ReturnToLoginScene]
LoginInteractLogic.ReturnToLoginScene = function(ret)
  if IsHD() and IsWeGameEnabled() then
    loginfo("[ReturnLogin] PC 返回登录转为退出游戏")
    if ret == true and WeGameManager ~= nil then
      WeGameManager:NotifyLauncherExit()
    end
    local UKismetSystemLibrary = import("KismetSystemLibrary")
    local EQuitPreference = import("EQuitPreference")
    UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
    return
  end
  if PLATFORM_OPENHARMONY then
    Module.LitePackage:ReleasePufferDownloader()
    loginfo("[ReturnLogin] Module.LitePackage:ReleasePufferDownloader()")
  end
  Module.Login:BackToLogin()
end

-- Original source @LoginInteractLogic.lua, lines 521-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OpenCustomerService]
LoginInteractLogic.OpenCustomerService = function(ret)
  logerror("[OpenCustomerService] ret:", ret)
  if IsBuildRegionCN() then
    if IsHD() and IsWeGameEnabled() then
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_PC)
    else
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_Mobile)
    end
  elseif IsBuildRegionGlobal() then
    logerror("[OpenCustomerService] IsBuildRegionGlobal:")
    if IsHD() and IsWeGameEnabled() then
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_Global_PC)
    else
      logerror("[OpenCustomerService] IsBuildRegionGlobal Mobile")
      Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.SafePage_Global_Mobile)
    end
  end
end

-- Original source @LoginInteractLogic.lua, lines 610-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:HandleDiffAccount]
LoginInteractLogic.HandleDiffAccount__L610_619 = function()
  log("HandleDiffAccount")
  if UGameLoginIns then
    local bNeedHandleDiffAccount = UGameLoginIns:GetDiffAccountFlag()
    if bNeedHandleDiffAccount then
      Module.Login:SwitchUser(true)
      UGameLoginIns:SetDiffAccountFlag(false)
    end
  end
end

-- Original source @LoginInteractLogic.lua, lines 621-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_DirectLoginFlow]
LoginInteractLogic.DirectLoginFlow = function(openId)
  if IsConsole() then
    this._LoginReqOperate(ELoginReqType.ConnectSuccess)
  elseif IsHD() or _WITH_EDITOR == 1 then
    logerror("[NetBar] 已获得第三方Token, 检测网吧特权信息")
    local UGameNetBar = import("DFMGameNetBar")
    local UGameNetBarIns = UGameNetBar.Get(GetGameInstance())
    local UAppSetting = import("AppSetting")
    local AppSetting = UAppSetting.Get()
    local bIsOversea = IsBuildRegionCN()
    if IsBuildRegionCN() then
      UGameNetBarIns:ReqNetBarLevel(0, 10180, 0, 0, false)
    elseif Server.SDKInfoServer:IsRegionKorea() then
      UGameNetBarIns:ReqNetBarLevel(0, 20010, 0, 0, true)
    end
  end
  Facade.ProtoManager:BindLoginConnectDelegate()
  this._SaveLoginInfo(openId, openId, nil, 0)
  if openId and openId ~= "" then
    this._ConnectMSDK()
    return
  end
end

-- Original source @LoginInteractLogic.lua, lines 653-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_SaveLoginInfo]
LoginInteractLogic.SaveLoginInfo = function(openId, userName, headIconUrl, channelId)
  log("error check this._SaveLoginInfo", openId, type(openId))
  Server.SDKInfoServer:SetOpenId(openId)
  Server.SDKInfoServer:SetUserName(userName)
  Server.SDKInfoServer:SetPictureUrl(headIconUrl)
  Server.AccountServer:SetPlayerId(openId)
  Server.SDKInfoServer:SetChannel(channelId)
end

-- Original source @LoginInteractLogic.lua, lines 663-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_GetConnectMSDKInfo]
LoginInteractLogic.GetConnectMSDKInfo = function()
  return Server.SDKInfoServer:MakeConnectInfo()
end

-- Original source @LoginInteractLogic.lua, lines 668-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_ConnectMSDK]
LoginInteractLogic.ConnectMSDK = function()
  Module.Login.Config.Events.evtOnLoginStartConnect:Invoke()
  if Facade.ProtoManager:GetDNSResolvedAsync() == false then
    logerror("[ConnectMSDK] async login")
    Server.SDKInfoServer:MakeConnectInfoAsync()
  else
    logerror("[ConnectMSDK] sync login")
    local connectMSDKInfo = this._GetConnectMSDKInfo()
    Facade.ProtoManager:TryConnectServer(connectMSDKInfo)
  end
end

-- Original source @LoginInteractLogic.lua, lines 682-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnConnectSuccess]
LoginInteractLogic.OnConnectSuccess = function(connectInfo)
  Server.SDKInfoServer:SetConnectInfo(connectInfo)
  logerror("[OnConnectSuccess] ...")
  if connectInfo then
    local serverinfo = string.format("[ServerInfo]|name=%s&server=%s", Server.SDKInfoServer:GetServerName(), connectInfo.Url)
    logerror(serverinfo)
  end
  Server.SDKInfoServer:SetLastConnectChannelID(Server.SDKInfoServer:GetChannel())
  Server.SDKInfoServer:SetLastSubChannelID(Server.SDKInfoServer:GetLoginSubChannelID())
  if (IsHD() or _WITH_EDITOR == 1) and Server.SDKInfoServer:GetNetBarInfo() == nil then
    logerror("[OnConnectSuccess] wait netbar result...")
    return
  end
  this._LoginReqOperate(ELoginReqType.ConnectSuccess)
  if IsConsole() then
    Module.Login.Field:SetConnectSucceed(true)
  end
  if UGameLoginIns and not IsConsole() then
    UGameLoginIns:ComplianceQueryUserInfo()
    if IsHD() and IsWeGameEnabled() and IsBuildRegionGlobal() then
      UE.LevelInfiniteAPI.AutoLogin()
    end
  end
end

-- Original source @LoginInteractLogic.lua, lines 716-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnConnectFail]
LoginInteractLogic.OnConnectFail = function(connectInfo)
  local errorCode = connectInfo.ErrorCode
  logerror("OnConnected Failed errorCode: ", errorCode)
  if connectInfo then
    local serverinfo = string.format("[ServerInfo]|name=%s&server=%s&errorcode=%d", Server.SDKInfoServer:GetServerName(), connectInfo.Url, errorCode)
    logerror(serverinfo)
  end
  local openid = Server.SDKInfoServer:GetOpenIdStr()
  GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.Login_LoginEnd, openid, false, errorCode)
  Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  Facade.ProtoManager:GetErrHandler():HandleMSDKError(errorCode)
  if IsConsole() then
    Module.Login.Field:SetConnectSucceed(false)
  end
end

-- Original source @LoginInteractLogic.lua, lines 738-754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_LoginReqOperate]
LoginInteractLogic.LoginReqOperate = function(loginType)
  if loginType == ELoginReqType.ConnectSuccess then
    Module.Login.Config.Events.evtOnLoginStartLoginReq:Invoke()
  elseif loginType == ELoginReqType.RegisterSuccess then
    Module.Login.Config.Events.evtOnLoginStartLoginReq:Invoke()
  end
  Facade.ProtoManager:SetReconnectState(false)
  Facade.ProtoManager:SetQuickReconnectState(false)
  Server.AccountServer:AccountLoginReq(this._OnLoginReqRet)

  local function fOnGetStateInfo()
    if not Server.AccountServer:IsPlayerInMatching() and Server.MatchServer:GetIsMatching() then
      Server.MatchServer:EndMatching()
    end
  end

  Server.AccountServer:GetStateInfo(fOnGetStateInfo)
end

-- Original source @LoginInteractLogic.lua, lines 757-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnReconnectLoginOperate]
LoginInteractLogic.OnReconnectLoginOperate = function(connectInfo)
  if connectInfo then
    logerror("[OnReconnectLoginOperate] connecturl:", connectInfo.Url)
    Server.SDKInfoServer:SetConnectInfo(connectInfo)
  end
  Facade.ProtoManager:SetReconnectState(true)
  Facade.ProtoManager:SetQuickReconnectState(false)
  Server.AccountServer:AccountLoginReq(this._FetchNeccesaryData)
end

-- Original source @LoginInteractLogic.lua, lines 769-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_FetchNeccesaryData]
LoginInteractLogic.FetchNeccesaryData = function(res)
  log("获取断线后所有数据", res.result)
  Facade.ProtoManager:SetProtoConnectionState(true)
  if res.result == 0 then
    Facade.ProtoManager:GetOnConfigData(2)
    local curFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if curFlow == EGameFlowStageType.Login then
      this._OnLoginReqRet(res)
    end
    LuaGlobalEvents.evtOnReConnectedLoginSuccess:Invoke()
  elseif res.result and res.result == Err.AccountPlayerNotRegistered then
    local LimitTimeBeginTimeStamp = res.register_unlimited_start_time
    if LimitTimeBeginTimeStamp and 0 < LimitTimeBeginTimeStamp then
      local LimitTimeEndTimeStamp = res.register_unlimited_end_time
      local showText = LoginConfig.GetRegisterErrNoOpeningTimeTips(LimitTimeBeginTimeStamp, LimitTimeEndTimeStamp)
      this._ShowLimitConfirmWindow(showText)
    else
      LoginRegisterLogic._StartCreatePlayer()
    end
  elseif res.result and res.result == Err.AccountNotInWhiteList then
    local errorCode = string.format(Module.Login.Config.Loc.LoginFailedMobile, Module.Login.Config.Loc.AccountNotInWhiteList)
    if IsHD() and IsWeGameEnabled() then
      errorCode = string.format(Module.Login.Config.Loc.LoginFailed, Module.Login.Config.Loc.AccountNotInWhiteList)
    end
    if (IsBuildRegionGlobal() or IsBuildRegionGA()) and not VersionUtil.IsShipping() then
      logerror("_OnLoginReqRet copy openId:", Server.SDKInfoServer:GetOpenIdStr())
      ULuautils.ClipboardCopy(Server.SDKInfoServer:GetOpenIdStr())
      errorCode = string.format(Module.Login.Config.Loc.LoginFailed, Module.Login.Config.Loc.AccountNotInWhiteListGloablDev)
    end
    this._ShowLimitConfirmWindow(errorCode)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountKickConnInRoom then
    logerror("_FetchNeccesaryData res.result = Err.AccountKickConnInRoom ")
    this._ShowLoginConfirmWindow()
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountNeedUpdateClientVersion then
    local errorCode = Module.Login.Config.Loc.AccountNeedUpdateClientVersion
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountForbiddenLowVersionLogin then
    local errorCode = Module.Login.Config.Loc.AccountForbiddenLowVersionLogin
    this._ShowLimitConfirmWindow(errorCode, true)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountVerWhiteListFailed then
    local errorCode = Module.Login.Config.Loc.AccountVerWhiteListFailed
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountLimitLogin then
    this._OnAccountLimitLogin(res)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountCnSteamForbidOverseaUser then
    local errorCode = Module.Login.Config.Loc.AccountCnSteamForbidOverseaUser
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountInvalidClientVersion then
    local errorCode = Module.Login.Config.Loc.AccountInvalidClientVersion
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountMsdkCheckDenyLogoin then
    if res.msdk_check_login_result and res.msdk_check_login_result.errcode == 8246100 then
      local errorCode = Module.Login.Config.Loc.WeGameMSDKError
      this._ShowLimitConfirmWindow(errorCode, false)
    elseif res.msdk_check_login_result.err_message then
      this._ShowLimitConfirmWindow(res.msdk_check_login_result.err_message, false)
    end
  elseif res.result and res.result == Err.AccountNotInMACWhiteList then
    local errorCode = Module.Login.Config.Loc.AccountNotInMACWhiteList
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountNotInIPWhiteList then
    local errorCode = Module.Login.Config.Loc.AccountNotInWhiteList
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountLoginCountryLimit then
    if IsBuildRegionGA() or IsBuildRegionGlobal() then
      local confirmDesc = Module.Login.Config.Loc.OpenUrl
      local errorCode = Module.CommonTips:GetErrCode2String(res.result)
      
      local function callback()
        if IsHD() and IsWeGameEnabled() then
          Module.GCloudSDK:LaunchURL(Module.Login.Config.CountryLimitUrl)
        else
          Module.GCloudSDK:OpenUrl(Module.Login.Config.CountryLimitUrl, 3, false, false, "", true)
        end
      end
      
      this._ShowLimitConfirmWindow(errorCode, true, callback, confirmDesc)
      Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    else
      Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    end
  elseif res.result and res.result == Err.AccountLoginServiceClosed then
    local errorCode = string.format(Module.Login.Config.Loc.LoginFailedMobile, Module.Login.Config.Loc.AccountLoginServiceClosed)
    if BUILD_REGION_CN_EXPER then
      errorCode = string.format(Module.Login.Config.Loc.LoginFailedMobile, Module.Login.Config.Loc.AccountLoginServiceClosed_Exper)
    end
    if IsHD() and IsWeGameEnabled() then
      errorCode = string.format(Module.Login.Config.Loc.LoginFailed, Module.Login.Config.Loc.AccountLoginServiceClosed)
    end
    this._ShowLimitConfirmWindow(errorCode)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  else
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  end
end

-- Original source @LoginInteractLogic.lua, lines 887-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnCancelReconnect]
LoginInteractLogic.OnCancelReconnect = function(self)
  Module.Login:BackToLogin()
end

-- Original source @LoginInteractLogic.lua, lines 891-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_ShowLoginConfirmWindow]
LoginInteractLogic.ShowLoginConfirmWindow = function()
  local function fOnCancelLogin()
    Facade.ProtoManager:TryDisConnectServer(true)
    
    loginfo("cancel login")
    if IsHD() and IsWeGameEnabled() then
      local UKismetSystemLibrary = import("KismetSystemLibrary")
      local EQuitPreference = import("EQuitPreference")
      UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
      return
    else
      local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
      if gameflow ~= EGameFlowStageType.Login then
        Module.Login:BackToLogin()
      end
    end
  end

  local function fOnConfirmLogin()
    loginfo("confirm login")
    local extParam = {force_kick_old_conn = true, bEnableHighFrequency = true}
    Server.AccountServer:AccountLoginReq(this._OnLoginReqRet, extParam)
    Module.Login.Config.Events.evtOnLoginStartConnect:Invoke()
  end

  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameflow == EGameFlowStageType.Login then
    Module.CommonTips:ShowConfirmWindow(Module.Login.Config.Loc.LoginConfirmContent, fOnConfirmLogin, fOnCancelLogin, Module.Login.Config.Loc.CancelLogin, Module.Login.Config.Loc.LoginAndNotReconnect)
  else
    Module.CommonTips:ShowConfirmWindow(Module.Login.Config.Loc.ReconnectConfirmContent, fOnConfirmLogin, fOnCancelLogin, Module.Login.Config.Loc.CancelReconnect, Module.Login.Config.Loc.ConfirmReconnect)
  end
end

-- Original source @LoginInteractLogic.lua, lines 937-962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_ShowLimitConfirmWindow]
LoginInteractLogic.ShowLimitConfirmWindow = function(showText, needExit, callback, comfirmDesc)
  logerror("LoginInteractLogic _ShowLimitConfirmWindow hotfix")
  Facade.UIManager:CloseAllPopUI()

  local function fOnLoginFailed()
    if callback then
      callback()
    end
    if IsHD() and IsWeGameEnabled() or needExit then
      local UKismetSystemLibrary = import("KismetSystemLibrary")
      local EQuitPreference = import("EQuitPreference")
      UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
      return
    end
  end

  local confirmText = comfirmDesc or Module.Login.Config.Loc.ConfirmBtnText
  if IsHD() and IsWeGameEnabled() or needExit then
    confirmText = comfirmDesc or Module.Login.Config.Loc.ExitClient
  end
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(showText, fOnLoginFailed, confirmText)
end

-- Original source @LoginInteractLogic.lua, lines 966-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnLoginReqRet]
LoginInteractLogic.OnLoginReqRet = function(res)
  logerror("Account Login Res xxxxx ", res.result)
  local openid = Server.SDKInfoServer:GetOpenIdStr()
  if res.result and res.result == 0 then
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.Login_LoginEnd, openid, true, "")
  elseif res.result then
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.Login_LoginEnd, openid, false, res.result)
  else
    GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.Login_LoginEnd, openid, false, "-999")
  end
  if res.result and res.result == 0 then
    local serverKey = Server.SDKInfoServer:GetSelectAddrKey()
    if CloseModuleType and serverKey == "zone_219" then
      CloseModuleType.bIsCloseGM = true
      loginfo("Account Login CloseModuleType disable GM for server ", serverKey)
    end
    this._LoginSuccess(res)
    Module.Login:ResetLoginFailedInfo()
    Module.Login.Field:SetLoginState(false)
    Module.Login.SaveAccountLimitStatus(false, nil)
  elseif IsConsole() and res.result and res.result == -1 then
    local function ConfirmFunc()
      LoginLogic.GameAutoLogin()
    end
    
    Module.GCloudSDK:ShowCommonTip(NSLOCTEXT("LoginModule", "Console_Lua_Proto_ConnectNotLink", "与三角洲行动网络断开，是否尝试再次连接"), NSLOCTEXT("LoginModule", "Lua_Proto_ConfirmReconnect", "确认重连"), nil, true, ConfirmFunc, nil, true)
  elseif res.result and res.result == Err.AccountPlayerNotRegistered then
    local LimitTimeBeginTimeStamp = res.register_unlimited_start_time
    if LimitTimeBeginTimeStamp and 0 < LimitTimeBeginTimeStamp then
      local LimitTimeEndTimeStamp = res.register_unlimited_end_time
      local showText = LoginConfig.GetRegisterErrNoOpeningTimeTips(LimitTimeBeginTimeStamp, LimitTimeEndTimeStamp)
      this._ShowLimitConfirmWindow(showText)
    else
      LoginRegisterLogic._StartCreatePlayer()
    end
  elseif res.result and res.result == Err.AccountLimitLogin then
    this._OnAccountLimitLogin(res)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountLoginServiceClosed then
    local errorCode = string.format(Module.Login.Config.Loc.LoginFailedMobile, Module.Login.Config.Loc.AccountLoginServiceClosed)
    if BUILD_REGION_CN_EXPER then
      errorCode = string.format(Module.Login.Config.Loc.LoginFailedMobile, Module.Login.Config.Loc.AccountLoginServiceClosed_Exper)
    end
    if IsHD() and IsWeGameEnabled() then
      errorCode = string.format(Module.Login.Config.Loc.LoginFailed, Module.Login.Config.Loc.AccountLoginServiceClosed)
    end
    this._ShowLimitConfirmWindow(errorCode)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountNotInWhiteList then
    local errorCode = string.format(Module.Login.Config.Loc.LoginFailedMobile, Module.Login.Config.Loc.AccountNotInWhiteList)
    if IsHD() and IsWeGameEnabled() then
      errorCode = string.format(Module.Login.Config.Loc.LoginFailed, Module.Login.Config.Loc.AccountNotInWhiteList)
    end
    if (IsBuildRegionGlobal() or IsBuildRegionGA()) and not VersionUtil.IsShipping() then
      logerror("_OnLoginReqRet copy openId:", Server.SDKInfoServer:GetOpenIdStr())
      ULuautils.ClipboardCopy(Server.SDKInfoServer:GetOpenIdStr())
      errorCode = string.format(Module.Login.Config.Loc.LoginFailed, Module.Login.Config.Loc.AccountNotInWhiteListGloablDev)
    end
    this._ShowLimitConfirmWindow(errorCode)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountKickConnInRoom then
    this._ShowLoginConfirmWindow()
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountNeedUpdateClientVersion then
    local errorCode = Module.Login.Config.Loc.AccountNeedUpdateClientVersion
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountForbiddenLowVersionLogin then
    local errorCode = Module.Login.Config.Loc.AccountForbiddenLowVersionLogin
    this._ShowLimitConfirmWindow(errorCode, true)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountVerWhiteListFailed then
    local errorCode = Module.Login.Config.Loc.AccountVerWhiteListFailed
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountCnSteamForbidOverseaUser then
    local errorCode = Module.Login.Config.Loc.AccountCnSteamForbidOverseaUser
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountInvalidClientVersion then
    local errorCode = Module.Login.Config.Loc.AccountInvalidClientVersion
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountMsdkCheckDenyLogin then
    if res.msdk_check_login_result and res.msdk_check_login_result.errcode == 8246100 then
      local errorCode = Module.Login.Config.Loc.WeGameMSDKError
      this._ShowLimitConfirmWindow(errorCode, false)
    elseif res.msdk_check_login_result.err_message then
      this._ShowLimitConfirmWindow(res.msdk_check_login_result.err_message, false)
    end
  elseif res.result and res.result == Err.AccountLoginCountryLimit then
    if IsBuildRegionGA() or IsBuildRegionGlobal() then
      local confirmDesc = Module.Login.Config.Loc.OpenUrl
      local errorCode = Module.CommonTips:GetErrCode2String(res.result)
      
      local function callback()
        if IsHD() and IsWeGameEnabled() then
          Module.GCloudSDK:LaunchURL(Module.Login.Config.CountryLimitUrl)
        else
          Module.GCloudSDK:OpenUrl(Module.Login.Config.CountryLimitUrl, 3, false, false, "", true)
        end
      end
      
      this._ShowLimitConfirmWindow(errorCode, true, callback, confirmDesc)
      Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    else
      Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    end
  elseif res.result and res.result == Err.AccountNotInMACWhiteList then
    local errorCode = Module.Login.Config.Loc.AccountNotInMACWhiteList
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  elseif res.result and res.result == Err.AccountNotInIPWhiteList then
    local errorCode = Module.Login.Config.Loc.AccountNotInWhiteList
    this._ShowLimitConfirmWindow(errorCode, false)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  else
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
  end
end

-- Original source @LoginInteractLogic.lua, lines 1102-1151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnAccountLimitLogin]
LoginInteractLogic.OnAccountLimitLogin = function(res)
  logwarning("当前账号已被封禁！")
  local buildLoginLimitNtfData = {
    custom_reason = res.custom_login_limit_reason,
    reason = res.login_limit_reason,
    over_time = res.login_limit_time,
    punish_start_time = res.login_limit_start_time
  }
  local limitMsg = Server.AccountServer:SerializePunishNtfMessage(buildLoginLimitNtfData)
  if limitMsg then
    local resultMsg = limitMsg .. "\n" .. "UID:" .. Module.Login:GOpenIdEncryption(Server.AccountServer:GetPlayerIdStr())
    local confirmText = Module.Login.Config.Loc.BackToLogin
    if IsHD() and IsWeGameEnabled() then
      confirmText = Module.Login.Config.Loc.ExitClient
    end
    Module.Login:SaveAccountLimitStatus(true, resultMsg)
    Module.Safe:ShowAccountLimitWindow(resultMsg, confirmText, Module.Login.Config.Loc.CustomerHelp)
    return
  end
  local limitMessage = ""
  if res.custom_login_limit_reason and res.custom_login_limit_reason ~= "" then
    limitMessage = res.custom_login_limit_reason
  elseif res.login_limit_reason and res.login_limit_time then
    local accountPunishData = Facade.TableManager:GetTable("AccountPunishReason")
    local findedMsgData = table.find(accountPunishData, function(v, k)
      return k == tostring(res.login_limit_reason)
    end)
    if findedMsgData then
      limitMessage = findedMsgData.Message
    else
      limitMessage = string.format(Module.Login.Config.Loc.UnConfigText, res.login_limit_reason)
    end
    loginfo("LimitMessage = ", limitMessage, "limit reason = ", res.login_limit_reason)
  else
    logerror("账号封禁回包异常")
    Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.AccountLimitDataInvalid)
    Module.Login.Config.Events.evtOnLoginFailed:Invoke()
    return
  end
  local limitTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(res.login_limit_time)
  local param = {Message = limitMessage, LimitTime = limitTime}
  local showText = StringUtil.Key2StrFormat(LoginConfig.Loc.AccountLimitText, param)
  this._ShowLimitConfirmWindow(showText)
end

-- Original source @LoginInteractLogic.lua, lines 1154-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnRegisterSuccess]
LoginInteractLogic.OnRegisterSuccess = function()
  Module.GCloudSDK:LuaReportLoginEvent({
    Login = "RegisterSuccess"
  })
  LoginLogic.ReportToWeGame("register_character", "success")
  Module.GCloudSDK:OnRegisterSucceedReport()
end

-- Original source @LoginInteractLogic.lua, lines 1162-1173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnRegisterFail]
LoginInteractLogic.OnRegisterFail = function(res)
  Module.GCloudSDK:LuaReportLoginEvent({
    Login = "RegisterFail"
  })
  LoginLogic.ReportToWeGame("register_character", "failure")
  local retCode = res and res.result or -1
  if retCode == Err.AccountRegisterTimeLimit then
    local LimitTimeBeginTimeStamp = res.unlimited_start_time
    local LimitTimeEndTimeStamp = res.unlimited_end_time
    local showText = LoginConfig.GetRegisterErrNoOpeningTimeTips(LimitTimeBeginTimeStamp, LimitTimeEndTimeStamp)
    this._ShowLimitConfirmWindow(showText)
  end
end

-- Original source @LoginInteractLogic.lua, lines 1175-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnTeamInfoUpdated]
LoginInteractLogic.OnTeamInfoUpdated = function()
  loginfo("LoginInteractLogic._OnTeamInfoUpdated")
  if Server.TeamServer:IsInTeam() then
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    local bEnableLoading = false
    if curGameFlow == EGameFlowStageType.LobbyBHD then
      bEnableLoading = true
    end
    Server.TeamServer:ReqUpdatePackQuest()
    Facade.UIManager:CommitTransition(true)
    Facade.UIManager:SetIsJumpRollbackTransition(true)
    local teamGameMode = Server.TeamServer:GetTeamMatchMode().game_mode
    local curDownloadSystem
    if teamGameMode == MatchGameMode.TDMGameMode then
      curDownloadSystem = EDownloadSystem.MPModule
    elseif teamGameMode == MatchGameMode.WorldGameMode then
      curDownloadSystem = EDownloadSystem.SOLModule
    end
    logerror("LoginInteractLogic:_OnTeamInfoUpdated curDownloadSystem", curDownloadSystem)
    if curDownloadSystem then
      local modeModuelName = LiteDownloadManager:GetSystemDownloadModuleName(curDownloadSystem)
      local modeOnlyState = LiteDownloadManager:GetModuleStateByModuleName(modeModuelName)
      logerror("TeamModule:OnJoinTeam modeOnlyState", modeOnlyState, modeModuelName)
      if modeOnlyState ~= 1 then
        Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.NoResTips)
        return
      end
    end
    if teamGameMode == MatchGameMode.TDMGameMode then
      Module.Hall:SetEnabledHallModule(false)
      Module.BattlefieldEntry:SetEnableNewHallModule(true)
      if bEnableLoading then
        Module.IrisSafeHouse.Config.flowEvtToEnterLobby:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
      else
        Module.IrisSafeHouse.Config.flowEvtToEnterLobby:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_BattlefieldHall)
      end
    elseif teamGameMode == MatchGameMode.BlackHawkDown then
      Module.IrisSafeHouse.Config.flowEvtToEnterLobbyBHD:Invoke("", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
    elseif bEnableLoading then
      Module.IrisSafeHouse.Config.flowEvtToEnterSafeHouse:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
    else
      Module.IrisSafeHouse.Config.flowEvtToEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
    end
  end
  Module.Team:JoinTeamFromMiniProgram()
  Server.TeamServer.Events.evtTeamInfosUpdated:RemoveListener(this._OnTeamInfoUpdated)
end

-- Original source @LoginInteractLogic.lua, lines 1232-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_LoginSuccess]
LoginInteractLogic.LoginSuccess = function(res)
  Module.Login.Field:SetCurGuideStage(res.guide_stage_id)
  Module.Login.Field:SetAutoLogin(true, true)
  Module.Login.Field:SetLogoutRet(false)
  Server.GuideServer:SetStageFromLogin(res.guide_stage_id)
  if not IsBuildRegionCN() then
    this._SetFirstLoginRegionCode(res)
    this._SetCurrentLoginRegionCode(res)
  end
  Server.SDKInfoServer:SetGVoiceURL(res.gvoice_url)
  Server.AccountServer:SetPlayerRegisterState(res.is_register)
  if IsHD() then
    loginfo("[_LoginSuccess] UHighlightMomentMgr._LoginSuccess")
    local highLightMomentMgr = UHighlightMomentMgr.Get(GetWorld())
    if isvalid(highLightMomentMgr) then
      highLightMomentMgr:SetupLoginSuccess(Server.SDKInfoServer:GetZoneId())
    end
  end
  if IsBuildRegionGA() and (Server.SDKInfoServer:IsRegionVietnam() or Server.SDKInfoServer:IsRegionBrazilGA()) then
    local loginChannel = Server.SDKInfoServer:GetChannel()
    if loginChannel ~= EChannelType.kChannelGuest then
      GarenaProtocolLogic.StartAgeAuth()
      return
    end
  end
  if UGameLoginIns and not IsConsole() then
    UGameLoginIns:ComplianceQueryUserInfo()
  end
  this.ProcessLoginConnect()
end

-- Original source @LoginInteractLogic.lua, lines 1277-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:ProcessLoginConnect]
LoginInteractLogic.ProcessLoginConnect = function()
  logwarning("[OnLoginSuccess]ProcessLoginConnect()")
  Module.GCloudSDK:LuaReportLoginEvent({
    Login = "LoginSuccess"
  })
  Module.GCloudSDK:OnLoginSucceedReport()
  Module.GCloudSDK:LuaReportDeviceFreeSpace()
  LoginLogic.ReportToWeGame("player_login", "success")
  LoginUtil.InitHearbeatConnect()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.Login then
    if DFMGameLoadingManager then
      if DFMGameLoadingManager:EnableNewDFLoading() then
        GPGameLoadingDelegates.OnGPLoadingViewVisible:Add(this._OnGPLoadingViewVisible, this)
        this._ProcessGameFlow()
      else
        DFMGameLoadingManager.OnLoadingViewVisible:Add(this._OnLoadingViewVisible, this)
        local EGPLoadingDestination = import("EGPLoadingDestination")
        LuaGlobalEvents.evtStartPreshowLoadingView:Invoke(EGPLoadingDestination.EGPLD_MainHall)
      end
    end
  else
    this._OnLoadingViewVisible()
  end
end

-- Original source @LoginInteractLogic.lua, lines 1304-1315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnGPLoadingViewVisible]
LoginInteractLogic.OnGPLoadingViewVisible = function()
  logwarning("[OnLoginSuccess][_OnGPLoadingViewVisible]Close Launch Bg!")
  Module.GCloudSDK:CloseLoadingBackground()
  GPGameLoadingDelegates.OnGPLoadingViewVisible:Remove(this._OnGPLoadingViewVisible, this)
  if DFMGameLoadingManager and DFMGameLoadingManager:IsEnablePostProcessLogin2FrontEnd() then
    GPGameLoadingDelegates.OnEnterTargetLevel:Add(this._OnLoginSuccessInvokeBusinessTravel, this)
  else
    this._OnLoginSuccessInvokeBusinessTravel()
  end
end

-- Original source @LoginInteractLogic.lua, lines 1317-1335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnLoadingViewVisible]
LoginInteractLogic.OnLoadingViewVisible = function()
  logwarning("[OnLoginSuccess]Close Launch Bg!")
  Module.GCloudSDK:CloseLoadingBackground()
  if DFMGameLoadingManager then
    DFMGameLoadingManager.OnLoadingViewVisible:Remove(this._OnLoadingViewVisible, this)
  end
  if DFMGameLoadingManager and DFMGameLoadingManager:IsEnablePostProcessLogin2FrontEnd() then
    DFMGameLoadingManager.OnEnterTargetLevel:Add(this._OnLoginSuccessInvokeBusinessTravel, this)
    this._ProcessGameFlow()
  else
    this._OnLoginSuccessInvokeBusinessTravel()
  end
end

-- Original source @LoginInteractLogic.lua, lines 1337-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_ProcessGameFlow]
LoginInteractLogic.ProcessGameFlow = function()
  logwarning("[OnLoginSuccess] _ProcessGameFlow")
  if IsConsole() and LoginLogic.IsReturnFromBHD() and Module.Login.Field:GetIsFirstEnterLogin() then
    Module.Login.Field:AlreadyEnteredLogin()
    Module.Login.Config.flowEvtLoginSuccess:Invoke("LobbyBHD", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
  else
    Module.Login.Config.flowEvtLoginSuccess:Invoke("ModeHall", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
  end
end

-- Original source @LoginInteractLogic.lua, lines 1348-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_SetFirstLoginRegionCode]
LoginInteractLogic.SetFirstLoginRegionCode = function(res)
  local R13NRegionCode = Facade.TableManager:GetTable("R13NRegionCode")
  local INTLRegion = Server.SDKInfoServer:GetRegionNumericCode()
  if not R13NRegionCode or table.nums(R13NRegionCode) == 0 then
    R13NRegionCode = {}
  end
  logwarning("[OnLoginSuccess] _SetFirstLoginRegionCode INTLRegion ", INTLRegion)
  for _, value in pairs(R13NRegionCode) do
    if INTLRegion == value.RegionCode then
      logwarning("[OnLoginSuccess] _SetFirstLoginRegionCode returning for INTLRegion ", INTLRegion)
      return
    end
  end
  Server.SDKInfoServer:SetFirstLoginRegion(res.country_belonging)
end

-- Original source @LoginInteractLogic.lua, lines 1364-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_SetCurrentLoginRegionCode]
LoginInteractLogic.SetCurrentLoginRegionCode = function(res)
  Server.SDKInfoServer:SetCurrentLoginRegion(res.country_code)
end

-- Original source @LoginInteractLogic.lua, lines 1369-1405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnLoginSuccessInvokeBusinessTravel]
LoginInteractLogic.OnLoginSuccessInvokeBusinessTravel = function()
  logwarning("LoginInteractLogic._OnLoginSuccessInvokeBusinessTravel")
  local bEnablePostProcessGame2FrontEnd = false
  if isvalid(DFMGameLoadingManager) and DFMGameLoadingManager:IsEnablePostProcessLogin2FrontEnd() then
    bEnablePostProcessGame2FrontEnd = true
    if DFMGameLoadingManager:EnableNewDFLoading() then
      GPGameLoadingDelegates.OnEnterTargetLevel:Remove(this._OnLoginSuccessInvokeBusinessTravel, this)
    else
      DFMGameLoadingManager.OnEnterTargetLevel:Remove(this._OnLoginSuccessInvokeBusinessTravel, this)
    end
  end
  GFLogin_InitLobbyBusiness()
  Module.Login.Config.Events.evtOnLoginSuccess:Invoke()
  Module.Hall:SetEnabledHallModule(false)
  Module.BattlefieldEntry:SetEnableNewHallModule(true)
  Module.NetworkBusiness:InitXunYou()
  if bEnablePostProcessGame2FrontEnd == false then
    if IsConsole() and LoginLogic.IsReturnFromBHD() and Module.Login.Field:GetIsFirstEnterLogin() then
      Module.Login.Field:AlreadyEnteredLogin()
      Module.Login.Config.flowEvtLoginSuccess:Invoke("LobbyBHD", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
    else
      Module.Login.Config.flowEvtLoginSuccess:Invoke("ModeHall", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
    end
  end
  FS_ModeHallFetchServerBusiness()
  if bEnablePostProcessGame2FrontEnd == true then
    Facade.GameFlowManager:ProcessLogin2FrontEndManually()
  end
end

-- Original source @LoginInteractLogic.lua, lines 1407-1413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnLoginFailed]
LoginInteractLogic.OnLoginFailed = function()
  Module.Login:UpdateLoginFailedInfo()
  Facade.ProtoManager:SetReconnectState(false)
  Facade.ProtoManager:SetQuickReconnectState(false)
  LoginLogic.ReportToWeGame("player_login", "failure")
  LoginLogic.CheckFileSystemAndComfirmFix()
end

-- Original source @LoginInteractLogic.lua, lines 1415-1418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnRefreshToken]
LoginInteractLogic.OnRefreshToken = function()
  logwarning("_OnRefreshToken!")
  Module.Login:RefreshToken()
end

-- Original source @LoginInteractLogic.lua, lines 1421-1531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:HopeVerifyCertification]
LoginInteractLogic.HopeVerifyCertification = function(access_token, channelId)
  if channelId == EChannelType.kChannelWechat then
    this._LoginReqOperate(ELoginReqType.ConnectSuccess)
    return
  end
  if access_token == nil or access_token == "" then
    this._LoginReqOperate(ELoginReqType.ConnectSuccess)
    return
  end

  local function GetSubStringBetween(String, PatternStrA, PatternStrB)
    local a, b = string.find(String, PatternStrA)
    local c, d = string.find(String, PatternStrB)
    local result = ""
    if b ~= nil and c ~= nil then
      result = string.sub(String, b + 1, c - 1)
    end
    return result
  end

  local url = "https://graph.qq.com/oauth2.0/me"
  local finalURL = url .. "?access_token=" .. access_token
  Facade.ResourceManager:HttpLoadResource(nil, finalURL, function(resList)
    local Content = resList[finalURL]
    local openID = GetSubStringBetween(Content, "openid\":\"", "\"}")
    loginfo("[TestHopeVerify]OpenID:" .. openID)
    local QQAppClientID
    local UAppSetting = import("AppSetting")
    local AppSetting = UAppSetting.Get()
    if AppSetting then
      QQAppClientID = UAppSetting.Get().QQAppId
    end
    local req = pb.CSHopeVerifyCertificationReq:New()
    req.client_info = LogAnalysisTool.GetClientInfoLog()
    req.auth_info = pb.AuthInfo:New()
    req.auth_info.auth_user_type = 2
    req.auth_info.auth_appid = QQAppClientID
    req.auth_info.auth_user_id = openID
    req.auth_info.auth_key = access_token
    loginfo(string.format("[TestHopeVerify][req.auth_info],auth_appid:%s,auth_user_type:%d,auth_user_id:%s,auth_key:%s", req.auth_info.auth_appid, req.auth_info.auth_user_type, req.auth_info.auth_user_id, req.auth_info.auth_key))
    
    local function fOnHopeVerifyCertificationRes(res)
      loginfo(string.format("[TestHopeVerify]fOnHopeVerifyCertificationRes result:%d", res.result))
      if res.instructions ~= nil and #res.instructions ~= 0 then
        for _, instruction in pairs(res.instructions) do
          if instruction == nil then
            return
          end
          if instruction.type == 0 then
            loginfo("[TestHopeVerify]instruction.type == 0, go to login ")
            this._LoginReqOperate(ELoginReqType.ConnectSuccess)
            return
          elseif instruction.type == 1 then
            loginfo("[TestHopeVerify]instruction.type == 1, go to login")
            this._LoginReqOperate(ELoginReqType.ConnectSuccess)
            return
          elseif instruction.type == 2 then
            loginfo("[TestHopeVerify]instruction.type == 2 , showPop, stop login")
            Facade.ProtoManager:TryDisConnectServer()
            Module.Login.Config.Events.evtOnLoginFailed:Invoke()
            Module.GCloudSDK:CreateHopeMainPanel(instruction.msg, instruction.title)
          elseif instruction.type == 3 then
            loginfo("[TestHopeVerify]instruction.type == 3, stop login")
            Facade.ProtoManager:TryDisConnectServer()
            Module.Login.Config.Events.evtOnLoginFailed:Invoke()
            LoginConfig.Events.evtShowUrl:Invoke(instruction.url, true)
          end
        end
      else
        loginfo("[TestHopeVerify]res.instructions == nil and #res.instructions == 0, account may not in hope server whitelist, Go to login")
        this._LoginReqOperate(ELoginReqType.ConnectSuccess)
      end
    end
    
    loginfo("req.Request(fOnHopeVerifyCertificationRes);")
    req:Request(fOnHopeVerifyCertificationRes)
  end, nil, nil, EHttpContentType.String)
end

-- Original source @LoginInteractLogic.lua, lines 1539-1588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnGCloudSDKWebBrowserCallback]
LoginInteractLogic.OnGCloudSDKWebBrowserCallback = function(type, jsonData)
  if type == 100 then
    local status = Module.Login:GetAccountLimitStatus()
    logerror("LoginInteractLogic._OnGCloudSDKWebBrowserCallback reshow account limit window, status:", status.bIsLimit, status.showText)
    if status and status.bIsLimit and status.showText then
      local confirmText = Module.Login.Config.Loc.BackToLogin
      if IsHD() and IsWeGameEnabled() then
        confirmText = Module.Login.Config.Loc.ExitClient
      end
      Module.Safe:ShowAccountLimitWindow(status.showText, confirmText, Module.Login.Config.Loc.CustomerHelp)
      return
    end
  end
  if string.isempty(jsonData) then
    logerror("LoginInteractLogic._OnGCloudSDKWebBrowserCallback jsonData is nil")
    return
  end
  loginfo("LoginInteractLogic._OnGCloudSDKWebBrowserCallback jsonData:", jsonData)
  local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
  local Json = JsonFactory.createJson()
  local json = Json.decode(jsonData)
  local bDeleteAccountSuc = false
  if json then
    local ret_type = json.type or ""
    loginfo("LoginInteractLogic._OnGCloudSDKWebBrowserCallback ret_type:", ret_type)
    if IsBuildRegionCN() then
      if ret_type == "gacc:write_off_success" then
        bDeleteAccountSuc = true
      elseif ret_type == "gacc:write_off_fail" then
        Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.DeleteAccountFail)
      end
    elseif ret_type == "request_delete_account_success" then
      bDeleteAccountSuc = true
    elseif ret_type == "request_delete_account_fail" then
      Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.DeleteAccountFail)
    end
  end
  if bDeleteAccountSuc then
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.Login.Config.Loc.DeleteAccountFinish, SafeCallBack(this._ReturnToLoginScene, nil, true), Module.Login.Config.Loc.ConfirmBtnText)
  end
end

-- Original source @LoginInteractLogic.lua, lines 1590-1600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnWebViewClose]
LoginInteractLogic.OnWebViewClose = function()
  logerror("LoginInteractLogic._OnGCloudSDKWebBrowserCallback jsonData is nil")
  local status = Module.Login:GetAccountLimitStatus()
  logerror("LoginInteractLogic._OnGCloudSDKWebBrowserCallback reshow account limit window, status:", status.bIsLimit, status.showText)
  if status and status.bIsLimit and status.showText then
    if IsHD() and IsWeGameEnabled() then
      confirmText = Module.Login.Config.Loc.ExitClient
    end
    Module.Safe:ShowAccountLimitWindow(status.showText, confirmText, Module.Login.Config.Loc.CustomerHelp)
  end
end

-- Original source @LoginInteractLogic.lua, lines 1602-1606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginInteractLogic][string:_OnCultureChanged]
LoginInteractLogic.OnCultureChanged = function()
  if UGameLoginIns then
    UGameLoginIns:OnCultureChanged()
  end
end

return LoginInteractLogic
