-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.LoginLogic
-- Debug sources: @LoginLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LoginLogic = {}

-- Original source @LoginLogic.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:_OnBaseRet].<upvalue:log>
LoginLogic.OnBaseRet = function(...)
  loginfo("[LoginLogic]", ...)
end

-- Original source @LoginLogic.lua, lines 52-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:RemoveListens]
LoginLogic.RemoveListens = function()
end

-- Original source @LoginLogic.lua, lines 182-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:_OnBaseRet]
LoginLogic.OnBaseRet__L182_188 = function(ret)
  log("LoginModule:_OnBaseRet", ret.methodNameID, ret.retCode)
  logtable(ret, true)
  Module.Login:BackToLogin()
  if ret.methodNameID == Module.Login.Config.MethodName.kMethodNameLogout then
  end
end

-- Original source @LoginLogic.lua, lines 190-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:ResetPlayerState]
LoginLogic.ResetPlayerState = function()
  log("LoginLogic.ResetPlayerState")
  Server.AccountServer:ResetPlayerStateCode()
end

-- Original source @LoginLogic.lua, lines 195-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:CallGameLoginFunc]
LoginLogic.CallGameLoginFunc = function(funcName, params, bServerSide)
  log("LoginModule:_CallGameLoginFunc")
  if UGameLoginIns then
    local func = UGameLoginIns[funcName]
    if func then
      func(UGameLoginIns, params, bServerSide)
    else
      log(funcName, "找不到方法")
    end
  else
    log("LoginModule:Login Error NoUGameLoginIns")
  end
end

-- Original source @LoginLogic.lua, lines 221-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:CallGameLogoutFunc]
LoginLogic.CallGameLogoutFunc = function(funcName, params)
  log("LoginModule:CallGameLogoutFunc")
  if UGameLoginIns then
    local func = UGameLoginIns[funcName]
    if func then
      func(UGameLoginIns, params)
    else
      log(funcName, "找不到方法")
    end
  else
    log("LoginModule:Logout Error NoUGameLoginIns")
  end
end

-- Original source @LoginLogic.lua, lines 240-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:CallGameToolsFunc]
LoginLogic.CallGameToolsFunc = function(funcName, ...)
  log("LoginLogic.CallGameToolsFunc")
  if UGameLoginIns then
    local func = UGameLoginIns[funcName]
    if func then
      func(UGameLoginIns, ...)
    else
      log(funcName, "找不到方法")
    end
  else
    log("LoginModule:Logout Error NoUGameLoginIns")
  end
end

-- Original source @LoginLogic.lua, lines 254-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:_InvokeStartLogin]
LoginLogic.InvokeStartLogin = function()
  log("LoginLogic._InvokeStartLogin")
  LoginConfig.Events.evtOnLoginStartLoginReq:Invoke()
end

-- Original source @LoginLogic.lua, lines 258-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:_InvokeLoginFailed]
LoginLogic.InvokeLoginFailed = function()
  log("LoginLogic._InvokeLoginFailed")
  LoginConfig.flowEvtLoginFailed:Invoke()
  LoginConfig.Events.evtOnLoginFailed:Invoke()
end

-- Original source @LoginLogic.lua, lines 291-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:QrLogin]
LoginLogic.QrLogin = function()
  if UGameLoginIns then
    UGameLoginIns:DebugLogin()
  end
end

-- Original source @LoginLogic.lua, lines 298-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:IsQQInstalled]
LoginLogic.IsQQInstalled = function()
  log("LoginLogic.IsQQInstalled")
  if UGameLoginIns then
    return UGameLoginIns:IsQQInstalled()
  end
  return false
end

-- Original source @LoginLogic.lua, lines 306-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:IsWechatInstalled]
LoginLogic.IsWechatInstalled = function()
  log("LoginLogic.IsWechatInstalled")
  if UGameLoginIns then
    return UGameLoginIns:IsWechatInstalled()
  end
  return false
end

-- Original source @LoginLogic.lua, lines 314-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:INTLWeChatLogin]
LoginLogic.INTLWeChatLogin = function(QRCodeBackName, QRCodeLabel, bShowQRCode)
  QRCodeBackName = QRCodeBackName or ""
  QRCodeLabel = QRCodeLabel or ""
  bShowQRCode = bShowQRCode or false
  if UGameLoginIns then
    LoginLogic.ShowINTLPanel(Module.Login.Config.EINTLPanelType.NativeLogin)
    UGameLoginIns:INTLWeChatLogin(QRCodeBackName, QRCodeLabel, bShowQRCode)
  end
end

-- Original source @LoginLogic.lua, lines 325-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:CheckMatchId]
LoginLogic.CheckMatchId = function(matchId)
  local poolTable = Facade.TableManager:GetTable("MatchCommonConfig")
  local mapInfo = poolTable[tostring(matchId)]
  if mapInfo then
    return true
  end
  return false
end

-- Original source @LoginLogic.lua, lines 334-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:DefaultMatchId]
LoginLogic.DefaultMatchId = function()
  local poolTable = Facade.TableManager:GetTable("MatchCommonConfig")
  for key, value in pairs(poolTable) do
    if key then
      return value.MatchId
    end
  end
  return 0
end

-- Original source @LoginLogic.lua, lines 344-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:GetServerGroup]
LoginLogic.GetServerGroup = function()
  local groupName = Module.Login.Field:GetCurrentServerGroup()
  if groupName == nil then
    local serverAddr = Server.SDKInfoServer:GetServerAddr()
    if serverAddr then
      groupName = serverAddr.groupName
    end
  end
  return groupName
end

-- Original source @LoginLogic.lua, lines 355-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:SaveServerGroup]
LoginLogic.SaveServerGroup = function(groupName)
  Module.Login.Field:SetCurrentServerGroup(groupName)
  LoginConfig.Events.evtServerGroupSelect:Invoke(groupName)
end

-- Original source @LoginLogic.lua, lines 368-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:TestAutomationLogin]
LoginLogic.TestAutomationLogin = function(bAutoMatch, ip, port, matchGameMode, param, defaultPlayerId)
  logerror("TestAutomationLogin【param】:", bAutoMatch, ip, port, matchGameMode, param[1], param[2], defaultPlayerId)
  if Module.Login.Field then
    Module.Login.Field:SetTestAutoLoginMatch(bAutoMatch)
    Module.Login.Field:SetTestAutoLoginMatchGameMode(matchGameMode)
    Module.Login.Field:SetTestAutoLoginParam(param)
    local defaultId = setdefault(defaultPlayerId, "111111111")
    defaultId = tostring(defaultId)
    local serverKey = "customize"
    Server.SDKInfoServer:SetSelectAddrKey(serverKey, string.format("%s:%s", ip, port))
    Server.SDKInfoServer:SetChannel(EChannelType.kChannelNone)
    Server.SDKInfoServer:SetUserName(defaultId)
    Server.SDKInfoServer:SetOpenId(defaultId)
    if IsHD() or _WITH_EDITOR == 1 then
      local UGameNetBar = import("DFMGameNetBar")
      local UGameNetBarIns = UGameNetBar.Get(GetGameInstance())
      local UAppSetting = import("AppSetting")
      local AppSetting = UAppSetting.Get()
      if IsBuildRegionCN() then
        UGameNetBarIns:ReqNetBarLevel(0, 10180, 0, 0, false)
      elseif Server.SDKInfoServer:IsRegionKorea() then
        UGameNetBarIns:ReqNetBarLevel(0, 20010, 0, 0, true)
      end
    end
    Server.SDKInfoServer:TrySDKConnect()
  else
    logerror("TestAutomationLogin Module.Login.Field is nil, Not Init！！！")
  end
end

-- Original source @LoginLogic.lua, lines 399-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:SetCurrentCulture]
LoginLogic.SetCurrentCulture = function(culture)
  return LocalizeTool.SetCurrentCulture(culture)
end

-- Original source @LoginLogic.lua, lines 408-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:GetCurrentCulture]
LoginLogic.GetCurrentCulture = function()
  return LocalizeTool.GetCurrentCulture()
end

-- Original source @LoginLogic.lua, lines 419-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:FriendSendMessage]
LoginLogic.FriendSendMessage = function(channel, type, user, title, desc, link, thumbPath, extraJson)
  UGameFriend.SendMessage(channel, type, user, title, desc, link, thumbPath, extraJson)
end

-- Original source @LoginLogic.lua, lines 424-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:GameAutoLogin]
LoginLogic.GameAutoLogin = function()
  logerror("LoginInterface:GameAutoLogin")
  local lastChannelId = Server.SDKInfoServer:GetLastConnectChannelID()
  if (PLATFORM_ANDROID or PLATFORM_IOS or PLATFORM_OPENHARMONY) and lastChannelId == 0 then
    logerror("LoginInterface:GameAutoLogin lastChannelId is 0, return")
    LoginLogic.CheckFileSystemAndComfirmFix()
    return
  end
  if IsBuildRegionGlobal() then
    loginfo("LoginInterface:GameAutoLogin IsBuildRegionGlobal")
    if IsWeGameEnabled() then
      this.InitWeGameLoginState()
      local UDFMGameLogin = import("DFMGameLogin")
      local loginIns = UDFMGameLogin.Get(GetGameInstance())
      if loginIns then
        loginIns:RegisterWeGameCallBacks()
      end
      WeGameManager:TryAutoLogin()
      return
    end
    if IsPS5Family() or IsXboxSeries() then
      Module.Login:ShowINTLPanel(Module.Login.Config.EINTLPanelType.Login)
    else
      if PLATFORM_IOS and Facade.ConfigManager:GetBoolean("GameCenterAuth", true) then
        logerror("LoginInterface:GameAutoLogin GameCenterAuth")
        UE.INTLSDKAPI.LoginChannelOnly(EChannelType.kChannelGameCenter, "", "")
      end
      if VersionUtil.IsShipping() then
        logerror("LoginInterface:GameAutoLogin IsShipping so autologin")
        Module.Login:ShowINTLPanel(Module.Login.Config.EINTLPanelType.AutoLogin)
      else
        Module.Login:ShowINTLPanel(Module.Login.Config.EINTLPanelType.AutoLogin)
        logerror("LoginInterface:GameAutoLogin Is not Shipping, only show login panel")
      end
    end
    return
  elseif IsBuildRegionGA() then
    loginfo("LoginInterface:GameAutoLogin IsBuildRegionGA")
    if IsWeGameEnabled() then
      this.InitWeGameLoginState()
      local UDFMGameLogin = import("DFMGameLogin")
      local loginIns = UDFMGameLogin.Get(GetGameInstance())
      if loginIns then
        loginIns:RegisterWeGameCallBacks()
      end
      WeGameManager:TryAutoLogin()
      return
    end
  else
    loginfo("LoginInterface:GameAutoLogin IsBuildRegionCN")
    if IsWeGameEnabled() then
      this.InitWeGameLoginState()
      local UDFMGameLogin = import("DFMGameLogin")
      local loginIns = UDFMGameLogin.Get(GetGameInstance())
      if loginIns then
        loginIns:RegisterWeGameCallBacks()
      end
      LoginLogic._SetInstallChannel()
      WeGameManager:TryAutoLogin()
      return
    end
  end
  local lastSubChannelId = Server.SDKInfoServer:GetLastSubChannelID()
  if lastChannelId ~= 0 then
    Server.SDKInfoServer:SetLoginSubChannelID(lastSubChannelId)
  end
  log("AutoLogin channelId, lastSubChannelId", lastChannelId, lastSubChannelId)
  if not VersionUtil.IsTestClientType() and Module.Login.Field:GetAutoLogin() and Module.Login.Field:GetIsFirstEnterLogin() then
    Module.Login:AutoLogin(lastChannelId)
    Module.Login.Field:AlreadyEnteredLogin()
    Module.Login.Field:SetLoginState(true)
  end
end

-- Original source @LoginLogic.lua, lines 522-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:InitWeGameLoginState]
LoginLogic.InitWeGameLoginState = function()
  local hotUpdateVersion = tostring(UGameVersionUtils.GetVersion()) .. "." .. tostring(LuaSubsystem:GetMoLiVersion())
  local versionApp = UGameVersionUtils.GetAppProductVersion()
  local versionRes = UGameVersionUtils.GetResVersion()
  Module.GCloudSDK:SetHotfixData("CodeHotUpdateVersion", hotUpdateVersion)
  Module.GCloudSDK:SetHotfixData("ResHotUpdateVersion", versionRes)
  Facade.ProtoManager:SetReconnectState(false)
  Facade.ProtoManager:SetQuickReconnectState(false)
  Module.GCloudSDK:InitMapleServerUrl()
  this.ConfigureWeGameServerInfo()
end

-- Original source @LoginLogic.lua, lines 547-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:ConfigureWeGameServerInfo]
LoginLogic.ConfigureWeGameServerInfo = function()
  local info = FWeGameConnectSvrInfo()
  info = WeGameManager:GetServerInfo()
  logwarning("WeGame TryAutoLogin With ZoneID:", info.ZoneID, " ZoneName_en:", info.ZoneName_en, " ZoneName_zh:", info.ZoneName_zh, " Addr:", info.Address)
  if info.ZoneID ~= -1 then
    local hasKey, selectedServerAddr = Server.SDKInfoServer:GetServerAddrByKey(info.ZoneName_en)
    if hasKey then
      Server.SDKInfoServer:SetSelectAddrKey(info.ZoneName_en, info.Address)
    else
      logerror("Current zoneid dont exist in serverAddr,use address from wegame console.")
      Server.SDKInfoServer:SetSelectAddrKey("customize", info.Address)
    end
  else
    logwarning("WeGame Get ServerInfo Failed,set addr by channel")
    logerror("gamechannel:", VersionUtil.GetGameChannel())
    local addrKey = "zone_36"
    if IsBuildRegionGlobal() then
      addrKey = "zone_66"
    elseif IsBuildRegionGA() then
      addrKey = "zone_501"
    end
    if VersionUtil.IsGameChannelSteam() then
      local branchName = ""
      local isBetaBranch, branchName = DFSteamServiceAgent:GetCurrentBetaName(branchName)
      logerror("Steam isBetaBranch ", isBetaBranch)
      if isBetaBranch then
        addrKey = branchName
      end
      if addrKey == "zone_206" or addrKey == "zone_327" then
        addrKey = "zone_206"
        if IsBuildRegionGlobal() then
          addrKey = "zone_327"
        end
      end
      this.MakeSteamCNRealNameAuthToken()
      logerror("Steam branchName:", branchName)
    elseif (VersionUtil.IsGameChannelEpic() or VersionUtil.IsGameChannelOfficial() or VersionUtil.IsGameChannelWeGame() or VersionUtil.IsGameChannelGoogle()) and (IsBuildRegionGlobal() or IsBuildRegionGA()) then
      local branchID = WeGameManager:GetCurrentBranchName()
      logerror("WeGameGL branchName:", branchID)
      local serverkey = this.GetServerKeyByBranchID(branchID)
      if serverkey ~= nil and string.len(serverkey) > 0 then
        addrKey = serverkey
      end
    end
    if not VersionUtil.IsRelease() then
      local command = string.lower(UKismetSystemLibrary.GetCommandLine())
      local pos = string.find(command, "-zone")
      if pos ~= nil then
        local zone_command = string.sub(command, pos, #command)
        local CMDs = StringUtil.StringSplit(zone_command, " ")
        if 1 < #CMDs then
          addrKey = CMDs[2]
          logerror("Force Set AddrServer")
        end
      else
        local cpos = string.find(command, "-customzone")
        if cpos ~= nil then
          local zone_command = string.sub(command, cpos, #command)
          local CMDs = StringUtil.StringSplit(zone_command, " ")
          if 1 < #CMDs then
            local url = CMDs[2]
            url = string.gsub(url, "_", ".")
            Server.SDKInfoServer:SetSelectAddrKey("customize", url)
            logerror("Force Set AddrServer:", url)
            return
          end
        end
      end
    end
    logerror("WeGame Global final zoneid:", addrKey)
    Server.SDKInfoServer:SetSelectAddrKey(addrKey)
  end
end

-- Original source @LoginLogic.lua, lines 626-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:IsInReview]
LoginLogic.IsInReview = function()
  local command = string.lower(UKismetSystemLibrary.GetCommandLine())
  if string.find(command, "-review") ~= nil then
    logerror("Steam is in review ")
    return true
  end
  return false
end

-- Original source @LoginLogic.lua, lines 635-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:IsReturnFromBHD]
LoginLogic.IsReturnFromBHD = function()
  local command = string.lower(UKismetSystemLibrary.GetCommandLine())
  return string.find(command, "-returnfrombhd") ~= nil
end

-- Original source @LoginLogic.lua, lines 641-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:SetLIUIRoot]
LoginLogic.SetLIUIRoot = function(uiRoot)
  if UGameLoginIns then
    UGameLoginIns:SetLIUIRoot(uiRoot)
  end
end

-- Original source @LoginLogic.lua, lines 647-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:GetServerKeyByBranchID]
LoginLogic.GetServerKeyByBranchID = function(branchID)
  if string.len(branchID) > 0 then
    local serverAddrs = Server.SDKInfoServer:GetServerAddrList()
    for key, value in pairs(serverAddrs) do
      if value then
        local bCurRowIsShippingCfg = VersionUtil.IsBuildConfigShipping(value.TargetBuildConfiguration)
        loginfo("value.TargetBuildConfiguration:", value.TargetBuildConfiguration)
        loginfo("bCurRowIsShippingCfg:", bCurRowIsShippingCfg)
        loginfo("VersionUtil.IsShipping():", VersionUtil.IsShipping())
        loginfo("value.BranchID:", value.BranchID)
        if VersionUtil.IsShipping() == bCurRowIsShippingCfg then
          local branchIDs = string.split(value.BranchID, "|")
          if 0 < #branchIDs then
            logerror("size of branchIDs:", #branchIDs)
            for _, IDValue in pairs(branchIDs) do
              logerror("IDValue", IDValue)
              if IDValue == branchID then
                return value.KeyName
              end
            end
          end
        end
      end
    end
  end
  return nil
end

-- Original source @LoginLogic.lua, lines 675-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:ReportToWeGame]
LoginLogic.ReportToWeGame = function(Action, Status)
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    local prefix = "sail_"
    if IsBuildRegionCN() then
      prefix = "rail_"
    end
    local curRegionAction = prefix .. tostring(Action)
    local ExtStr = string.format("{\"gopenid\":\"%s\"}", Server.SDKInfoServer:GetOpenIdStr())
    WeGameManager:ReportToWeGame(curRegionAction, Status, ExtStr)
  end
end

-- Original source @LoginLogic.lua, lines 688-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:DeleteAccount]
LoginLogic.DeleteAccount = function()
  local webBrowserData = {useSDKWebBrowser = true}
  if IsBuildRegionCN() then
    local url = "https://gacc-account-web-test.odp.qq.com/writeoff.html"
    if VersionUtil.IsShipping() then
      url = "https://gacc-account-web.odp.qq.com/writeoff.html"
    end
    local ADTAG = "client"
    local msdkVersion = "V5"
    local idType = "gopenid"
    local itopencodeparam = ""
    local os = ""
    if PLATFORM_ANDROID then
      os = "1"
    elseif PLATFORM_OPENHARMONY then
      os = "1"
    elseif PLATFORM_IOS then
      os = "2"
    elseif PLATFORM_WINDOWS then
      os = "5"
    end
    local gameid = UAppSetting.Get().SdkGameId
    local channelid = Server.SDKInfoServer:GetChannel()
    local outerIp = "127.0.0.1"
    local webview = "msdk"
    local extraParam = "?ADTAG=client&os={0}&gameid={1}&channelid={2}&outerIp={3}&webview={4}&msdkVersion={5}&idType={6}"
    extraParam = StringUtil.SequentialFormat(extraParam, os, gameid, channelid, outerIp, webview, msdkVersion, idType)
    local full_url = url .. extraParam
    loginfo("LoginLogic.DeleteAccount url:", full_url)
    if not IsHD() then
      Module.GCloudSDK:OpenUrl(full_url, 2, nil, nil, nil, nil, webBrowserData)
    else
      local extraJson = "{\"webview_window_scale\":0.8}"
      Module.GCloudSDK:OpenUrl(url, 2, false, true, extraJson, nil, webBrowserData)
    end
  elseif IsBuildRegionGlobal() then
    local url = "https://test-common-web.intlgame.com/account-deletion/index.html"
    if VersionUtil.IsShipping() then
      url = "https://common-web.intlgame.com/account-deletion/index.html"
    end
    local intl_url = "https://test.intlgame.com"
    if VersionUtil.IsShipping() then
      intl_url = "https://sg.intlgame.com"
    end
    local pageIndex = 0
    local intl_cluster = StringUtil.Base64Encode(intl_url)
    local user_name = string.urlencode(Server.SDKInfoServer:GetUserName())
    local area_id = Server.SDKInfoServer:GetZoneId()
    local zone_id = "0"
    local lang_type = LocalizeTool.GetCurrentCulture()
    local extraParam = "?pageIndex={0}&intl_cluster={1}&user_name={2}&area_id={3}&zone_id={4}&lang_type={5}"
    extraParam = StringUtil.SequentialFormat(extraParam, pageIndex, intl_cluster, user_name, area_id, zone_id, lang_type)
    local full_url = url .. extraParam
    loginfo("LoginLogic.DeleteAccount url:", full_url)
    Module.GCloudSDK:OpenUrl(full_url, nil, nil, nil, nil, nil, webBrowserData)
    if not IsHD() then
    end
  elseif IsBuildRegionGA() then
    local url = "https://delacc.garena.tw/deltaforce"
    Module.GCloudSDK:OpenUrl(url, nil, false, false, "", true, {
      useSDKWebBrowser = true,
      additionalParams = "access_token#area_id"
    })
  end
end

-- Original source @LoginLogic.lua, lines 802-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:ShowINTLPanel]
LoginLogic.ShowINTLPanel = function(intlPanelType)
  if IsBuildRegionGlobal() then
    local function OnCreateCallback(uiIns)
      Module.Login.Field:SetINTLPanel(uiIns)
    end
    
    local panel = Module.Login.Field:GetINTLPanel()
    if panel and panel:IsInViewport() then
      panel:OnInitExtraData(intlPanelType, true)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.LoginInterfaceINTL, OnCreateCallback, nil, intlPanelType, false)
    end
  end
end

-- Original source @LoginLogic.lua, lines 816-828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:NativeLoginINTL]
LoginLogic.NativeLoginINTL = function(channel)
  if IsWeGameEnabled() then
    LoginLogic.InitWeGameLoginState()
  end
  if not channel or channel == EChannelType.kChannelNone then
    Facade.UIManager:AsyncShowUI(UIName2ID.MoreChiocesPopView)
  elseif not channel or channel == EChannelType.kChannelLevelInfinite then
    LoginLogic.ShowINTLPanel(Module.Login.Config.EINTLPanelType.Login)
  else
    LoginLogic.ShowINTLPanel(Module.Login.Config.EINTLPanelType.NativeLogin)
    UE.INTLSDKAPI.LoginForLI(channel, "", "")
  end
end

-- Original source @LoginLogic.lua, lines 830-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:CloseINTLPanel]
LoginLogic.CloseINTLPanel = function()
  local panel = Module.Login.Field:GetINTLPanel()
  if panel then
    Facade.UIManager:CloseUI(panel)
    Module.Login.Field:SetINTLPanel(nil)
  end
end

-- Original source @LoginLogic.lua, lines 838-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:_SetInstallChannel]
LoginLogic.SetInstallChannel = function()
  if IsHD() and UGameLoginIns then
    local channelId = tostring(Server.SDKInfoServer:GetConfigChannelIdNumber())
    loginfo("LoginLogic._SetInstallChannel channelId:", channelId)
    UGameLoginIns:SetInstallChannel(channelId)
  end
end

-- Original source @LoginLogic.lua, lines 848-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:BindFirstLoginReward]
LoginLogic.BindFirstLoginReward = function()
  if IsBuildRegionGlobal() and UGameLoginIns then
    local areaIdStr = tostring(Server.SDKInfoServer:GetZoneId())
    local jsonStr = string.format("{\"area_id\":%s,\"role_id\":\"%s\",\"plat_id\":%d,\"zone_id\":0}", areaIdStr, Server.SDKInfoServer:GetOpenIdStr(), Server.AccountServer:GetPlatIdType())
    UGameLoginIns:SetRewardExtraJson(jsonStr)
    UGameLoginIns:SendBindReward("110001", jsonStr)
  end
end

-- Original source @LoginLogic.lua, lines 859-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:_IsFileSystemError]
LoginLogic.IsFileSystemError = function(bCancleCheck)
  if PLATFORM_ANDROID and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Login then
    local GConfig = FConfigCacheIni.GetGlobalConfig()
    local GameIni = FConfigCacheIni.LoadGlobalIni("Game")
    local bFileSystemCheckOpen = FConfigCacheIni.GetString(GConfig, "LuaFrontEnd", "bFileSystemCheckOpen", GameIni)
    logerror(" xhz >>>>>>>>> LoginLogic.IsFileSystemError >>>>>>>>> GameIni:", GameIni, "bFileSystemCheckOpen:", bFileSystemCheckOpen)
    if bFileSystemCheckOpen == "False" then
      return false
    end
    local ULuaExtension = import("LuaExtension")
    if bCancleCheck then
      local persisPath = FPaths.ProjectPersistentDownloadDir()
      local cachePath = persisPath .. "/../" .. UGameVersionUtils.GetVersion()
      if ULuaExtension.Ext_DirectoryExists(cachePath) then
        logerror(" xhz >>>>>>>>> LoginLogic.IsFileSystemError >>>>>>>>> retry cache file:", cachePath)
        return false
      end
    end
    local URuntimeFilesDownloaderLibrary = import("RuntimeFilesDownloaderLibrary")
    local savedPath = URuntimeFilesDownloaderLibrary.Convert2PublicSavedPath()
    local cdnPath = savedPath .. "Cdn"
    local bFileExists = ULuaExtension.Ext_DirectoryExists(cdnPath)
    if not bFileExists then
      ULuaExtension.Ext_MakeDirectory(cdnPath)
      bFileExists = ULuaExtension.Ext_DirectoryExists(cdnPath)
      logerror(" xhz >>>>>>>>> LoginLogic.IsFileSystemError >>>>>>>>> makecdndir:", cdnPath, ", bFileExists:", bFileExists)
      return not bFileExists
    else
      logerror(" xhz >>>>>>>>> LoginLogic.IsFileSystemError >>>>>>>>> cdnPath:", cdnPath, ", bFileExists:", bFileExists)
      return false
    end
  end
  return false
end

-- Original source @LoginLogic.lua, lines 894-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:_TryFileSystemFix]
LoginLogic.TryFileSystemFix = function(bManualFix)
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
    logerror(" xhz >>>>>>>>> LoginLogic.TryFileSystemFix >>>>>>>>> filesPath:", path, ", newFilesPath:", newFilesName, ", bRenamed:", bRenamed, ", Err:", renameErr)
    if not bRenamed then
      local bRemoved, removeErr = os.remove(path)
      fixFunc = "os.remove"
      logerror(" xhz >>>>>>>>> LoginLogic.TryFileSystemFix >>>>>>>>> remove path, bRemoved:", bRemoved, ", Err:", removeErr)
      if not bRemoved then
        ULuaExtension.DeleteMoLiDirectoryRecursivelyByPath(path)
        fixFunc = "DeleteMoLiDirectoryRecursivelyByPath"
        bFileExists = ULuaExtension.Ext_DirectoryExists(path)
        logerror(" xhz >>>>>>>>> LoginLogic.TryFileSystemFix >>>>>>>>> DeleteMoLiDirectoryRecursivelyByPath, bFileExists:", bFileExists)
        if bFileExists then
          ULuaExtension.Ext_DeleteDirectory(path, true, true)
          fixFunc = "Ext_DeleteDirectory"
          bFileExists = ULuaExtension.Ext_DirectoryExists(path)
          logerror(" xhz >>>>>>>>> LoginLogic.TryFileSystemFix >>>>>>>>> Ext_DirectoryExists, bFileExists:", bFileExists)
          if bFileExists then
            fixFunc = "noFix"
            bFixed = false
          end
        end
      end
    end
    logerror(" xhz >>>>>>>>> LoginLogic.TryFileSystemFix >>>>>>>>> bFilesFixed:", bFixed, ", fixFunc:", fixFunc, ", bManualFix:", bManualFix)
    local traceStr = "bManualFixed:" .. tostring(bFixed) .. ",idx:" .. idx
    if bManualFix then
      if bFixed then
        Module.CommonTips:ShowSimpleTip(Module.Login.Config.Loc.FileSystemFixed)
      end
    else
      traceStr = "bComfirmFixed:" .. tostring(bFixed) .. ",idx:" .. idx
    end
    local UDFMCrashSight = import("DFMCrashSight")
    UDFMCrashSight.ReportException(6, "LuaSourceFix", fixFunc, traceStr, "{\"tracelyl\":\"errorlyl\"}", false)
    return bFixed
  end
  return true
end

-- Original source @LoginLogic.lua, lines 960-1001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:CheckFileSystemAndComfirmFix]
LoginLogic.CheckFileSystemAndComfirmFix = function()
  if LoginLogic._IsFileSystemError(true) then
    function CancleFileSystemCheck()
      local ULuaExtension = import("LuaExtension")
      
      local persisPath = FPaths.ProjectPersistentDownloadDir()
      local cachePath = persisPath .. "/../" .. UGameVersionUtils.GetVersion()
      logerror(" xhz >>>>>>>>> LoginLogic.CheckFileSystemAndComfirmFix >>>>>>>>> CancleFileSystemCheck, cachePath:", cachePath)
      ULuaExtension.Ext_MakeDirectory(cachePath)
    end
    
    Module.CommonTips:ShowConfirmWindowWithNotice(Module.Login.Config.Loc.FileSystemErrTips, nil, function()
      local retryCount = 1
      
      function TryFixFileSystem()
        local bFix = LoginLogic._TryFileSystemFix(false)
        if bFix then
          Module.CommonTips:ShowConfirmWindowWithNotice(Module.Login.Config.Loc.FileSystemFixSucc, nil, function()
            local EQuitPreference = import("EQuitPreference")
            UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
          end, nil, "-1", Module.Login.Config.Loc.FileSystemFixRebootBtn)
        elseif retryCount < 3 then
          Module.CommonTips:ShowConfirmWindowWithNotice(Module.Login.Config.Loc.FileSystemFixFailed, Module.Login.Config.Loc.FileSystemFixFailedNoticeText, function()
            retryCount = retryCount + 1
            TryFixFileSystem()
          end, function()
            CancleFileSystemCheck()
          end, Module.Login.Config.Loc.FileSystemFixCancleBtn, Module.Login.Config.Loc.FileSystemFixRetryBtn)
        else
          Module.CommonTips:ShowConfirmWindowWithNotice(Module.Login.Config.Loc.FileSystemRetryFixFailed, nil, function()
            CancleFileSystemCheck()
          end, nil, "-1", Module.Login.Config.Loc.FileSystemRetryFixComfirmBtn)
        end
      end
      
      TryFixFileSystem()
    end, nil, "-1", Module.Login.Config.Loc.FileSystemFixBtnText)
  end
end

-- Original source @LoginLogic.lua, lines 1003-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:CheckFileSystemAndAutoFix]
LoginLogic.CheckFileSystemAndAutoFix = function()
  if LoginLogic._IsFileSystemError(false) then
    LoginLogic._TryFileSystemFix(true)
  end
end

-- Original source @LoginLogic.lua, lines 1009-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:MakeSteamCNRealNameAuthToken]
LoginLogic.MakeSteamCNRealNameAuthToken = function()
  Server.SDKInfoServer:SetSteamCNRealNameAuth("")
  if VersionUtil.IsGameChannelSteam() and IsBuildRegionCN() then
    local url = Module.GCloudSDK:GetEncodeUrl("http://www.qq.com")
    local params = string.split(url, "&")
    local authToken = ""
    local neededParams = {
      "channelid",
      "gameid",
      "os",
      "ts",
      "version",
      "sig",
      "itopencodeparam"
    }
    if 0 < #params then
      for _, paramstr in pairs(params) do
        for _, neededParam in pairs(neededParams) do
          if string.find(paramstr, neededParam .. "=") then
            authToken = authToken .. "&" .. paramstr
          end
        end
      end
    end
    loginfo("LoginLogic.MakeSteamCNRealNameAuthToken authToken:" .. authToken)
    if string.len(authToken) > 2048 then
      authToken = ""
    end
    Server.SDKInfoServer:SetSteamCNRealNameAuth(authToken)
  end
end

-- Original source @LoginLogic.lua, lines 1036-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:HandleProtoError]
LoginLogic.HandleProtoError = function(errcode, msgName)
  if errcode == Err.PayTokenIsInvalid then
    logerror("LoginModule:HandleProtoError", errcode, msgName)
    Module.Login:RefreshToken()
  end
end

-- Original source @LoginLogic.lua, lines 1043-1051.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.LoginLogic][string:BuildRandomKey]
LoginLogic.BuildRandomKey = function()
  local chars = "0123456789abcdef"
  local result = {}
  for i = 1, 32 do
    local idx = math.random(1, 16)
    result[i] = chars:sub(idx, idx)
  end
  return table.concat(result)
end

return LoginLogic
