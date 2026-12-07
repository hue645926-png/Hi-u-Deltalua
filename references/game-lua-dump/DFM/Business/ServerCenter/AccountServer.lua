-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.AccountServer
-- Debug sources: @AccountServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AccountServer = {}

-- Original source @AccountServer.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsPlayerInMatching].<upvalue:log>
AccountServer.IsPlayerInMatching = function(...)
  loginfo("[AccountServer]", ...)
end

-- Original source @AccountServer.lua, lines 18-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:Ctor]
AccountServer.Ctor = function(self)
  self.Events = {
    evtPlayerIdChanged = LuaEvent:NewIns("AccountServer.evtPlayerIdChanged"),
    evtKeyNode = LuaEvent:NewIns("AccountServer.evtKeyNode"),
    evtOnGetPunishNtf = LuaEvent:NewIns("AccountServer.evtOnGetPunishNtf"),
    evtPlayerHeadIconChange = LuaEvent:NewIns("AccountServer.evtPlayerHeadIconChange"),
    evtOnGetLightFeatureRes = LuaEvent:NewIns("AccountServer.evtOnGetLightFeatureRes"),
    evtOnAccountLoginSuccess = LuaEvent:NewIns("AccountServer.evtOnAccountLoginSuccess"),
    evtOnGVoicePunish = LuaEvent:NewIns("AccountServer.evtOnGVoicePunish"),
    evtPlayerStateCodeChanged = LuaEvent:NewIns("AccountServer.evtPlayerStateCodeChanged"),
    evtCheckParentControl = LuaEvent:NewIns("AccountServer.evtCheckParentControl")
  }
  self.inviteTab = {}
  self.DEFAULT_COLD_TIME = 15
  self.profilePicUrl = ""
  self.cacheClientInfo = {}
  self:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
  Facade.ConfigManager:SetBoolean("EnableFakePlatIdType", true)
end

-- Original source @AccountServer.lua, lines 40-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetProfilePicUrl]
AccountServer.SetProfilePicUrl = function(self, url)
  local playerInfo = Server.SDKInfoServer:GetGamePlayerInfo()
  if playerInfo and url then
    playerInfo:SetPicUrl(url)
  else
    logerror("[AccountServer][SetProfilePicUrl] url or playerInfo is nil ")
  end
end

-- Original source @AccountServer.lua, lines 49-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetProfilePicUrl]
AccountServer.GetProfilePicUrl = function(self)
  local playerInfo = Server.SDKInfoServer:GetGamePlayerInfo()
  if playerInfo and url then
    return playerInfo:GetPicUrl(url)
  else
    logerror("[AccountServer][GetProfilePicUrl] url or playerInfo is nil ")
    return ""
  end
end

-- Original source @AccountServer.lua, lines 59-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:OnInitServer]
AccountServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSGMNotifyNtf", self.OnCSGMNotifyNtf, self)
  self:SetPlayerId(Server.SDKInfoServer:GetOpenId())
  Facade.ProtoManager:AddNtfListener("CSPunishNtf", self.OnCSPunishNtf, self)
  Facade.ProtoManager:AddNtfListener("CSAccountRealTimeVoiceNtf", self.OnAccountRealTimeVoiceNtf, self)
end

-- Original source @AccountServer.lua, lines 66-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:RecordInvitePlayerColdTab]
AccountServer.RecordInvitePlayerColdTab = function(self, playerId)
  loginfo("[AccountServer][RecordInvitePlayerColdTab] playerId:", playerId)
  local info = {
    playerId = playerId,
    coldTime = self.DEFAULT_COLD_TIME
  }
  self.inviteTab = self.inviteTab or {}
  self.inviteTab[playerId] = info
end

-- Original source @AccountServer.lua, lines 73-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetRandomName]
AccountServer.GetRandomName = function(self, fCallBack)
  logerror("[AccountServer][GetRandomName]...")

  local function RecvRandomName(res)
    if fCallBack then
      fCallBack(res)
    end
  end

  local req = pb.CSAccountRandNickReq:New()
  req.language = LocalizeTool.GetCurrentCulture()
  req:Request(RecvRandomName, {maxWaitTime = 10, bEnableHighFrequency = true})
end

-- Original source @AccountServer.lua, lines 86-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqCreatePlayer]
AccountServer.ReqCreatePlayer = function(self, playerName, fCallBack)
  logerror("[AccountServer][ReqCreatePlayer] playerName:", playerName)

  local function CreatePlayerRes(res)
    if fCallBack then
      fCallBack(res)
    end
  end

  local channelId = EChannelType.kChannelNone
  local req = pb.CSAccountRegisterReq:New()
  req.game_nick = playerName
  req.client_info = self.cacheClientInfo
  req.build_version = VersionUtil.GetVersionFull()
  req.res_version = VersionUtil.GetResVersion()
  req.channel_id = Server.SDKInfoServer:GetChannel()
  req.regist_channel = Server.SDKInfoServer:GetConfigChannelId()
  req.core_user_id = Server.SDKInfoServer:GetCoreUserId()
  if LoginUtil.IsSimulatorInWhiteList() == true then
    req.is_gamematrix = true
  end
  req:Request(CreatePlayerRes, {
    bShowLoading = true,
    whiteListErrorShow = {
      Err.AccountRegisterTimeLimit
    }
  })
end

-- Original source @AccountServer.lua, lines 108-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetStateInfo]
AccountServer.GetStateInfo = function(self, fCallBack, param)
  logwarning("[AccountServer][GetStateInfo]...")

  local function OnCSStateGetInfoRes(res)
    logwarning("[AccountServer][GetStateInfo] result:", res.result)
    logtable(res, true)
    self:_ParsePlayerStateCode(res)
    if fCallBack then
      fCallBack(res)
    end
  end

  local req = pb.CSStateGetInfoReq:New()
  local bHighFrequency = true
  local bResendAfterReconnected = false
  if param then
    if param.bHighFrequency then
      bHighFrequency = param.bHighFrequency
    end
    if param.bNeedResendAfterReconnected then
      logerror("[AccountServer][GetStateInfo] bNeedResendAfterReconnected")
      bResendAfterReconnected = param.bNeedResendAfterReconnected
    end
  end
  req:Request(OnCSStateGetInfoRes, {
    bBuildEmptyRecv = false,
    bEnableHighFrequency = bHighFrequency,
    bNeedResendAfterReconnected = bResendAfterReconnected
  })
end

-- Original source @AccountServer.lua, lines 136-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SaveData]
AccountServer.SaveData = function(self, openId, areaId)
  logwarning("[AccountServer][GetStateInfo] openId and areId:", openId, areaId)
  Facade.ConfigManager:SetString("lastOpenId", openId)
  Facade.ConfigManager:SetString("lastUserAreaId", areaId)
end

-- Original source @AccountServer.lua, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:OnCSGMNotifyNtf]
AccountServer.OnCSGMNotifyNtf = function(self, ntf)
  logwarning("[AccountServer][OnCSGMNotifyNtf]...")
  self.CheckAIRatingContent = ntf.content
end

-- Original source @AccountServer.lua, lines 148-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:OnCSPunishNtf]
AccountServer.OnCSPunishNtf = function(self, ntf)
  logwarning("[AccountServer][OnCSPunishNtf]...")
  local msg = self:SerializePunishNtfMessage(ntf)
  self.Events.evtOnGetPunishNtf:Invoke(msg, ntf)
end

-- Original source @AccountServer.lua, lines 155-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SerializePunishNtfMessage]
AccountServer.SerializePunishNtfMessage = function(self, ntf)
  local limitMessage
  if ntf.custom_reason and ntf.custom_reason ~= "" then
    limitMessage = ntf.custom_reason
  elseif ntf.reason then
    local accountPunishData = Facade.TableManager:GetTable("AccountPunishReason")
    local findedMsgData = table.find(accountPunishData, function(v, k)
      return k == tostring(ntf.reason)
    end)
    if findedMsgData then
      limitMessage = findedMsgData.Message
    else
      limitMessage = string.format(ServerTipCode.PunishDataNoConfig, ntf.reason)
    end
  else
    logerror("接收到异常封禁数据包")
    logtable(ntf)
    return limitMessage
  end
  local limitOverTime, limitOverTimeStr
  if ntf.over_time then
    limitOverTime = ntf.over_time
    limitOverTimeStr = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(ntf.over_time)
  end
  local limitStartTime, limitStartTimeStr
  if ntf.punish_start_time then
    limitStartTime = ntf.punish_start_time
    limitStartTimeStr = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(ntf.punish_start_time)
  end
  local limitLength
  if limitStartTime and limitOverTime then
    limitLength = TimeUtil.TransSeconds2Str(limitOverTime - limitStartTime)
  end
  limitMessage = StringUtil.Key2StrFormat(limitMessage, {
    FREETIME = limitOverTimeStr,
    STARTTIME = limitStartTimeStr,
    BANTIME = limitLength
  })
  return limitMessage
end

-- Original source @AccountServer.lua, lines 198-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:AccountLoginReq]
AccountServer.AccountLoginReq = function(self, fCallBack, extParam)
  logerror("[AccountServer][AccountLoginReq]...")

  local function OnCSAccountLoginRes(res)
    self.Events.evtKeyNode:Invoke("PointReport", {
      Login = string.format("LoginState_%d", res.result or -999)
    })
    local code = LoginUtil.GetLoginCodeStr(res.result)
    logkey(code)
    local downloadUrl = ""
    if res.result == 0 then
      local playerId = res.player_id
      local nickName = res.game_nick
      local playerAbilityScore = res.capability
      local picUrl = res.pic_url
      local areaId = res.area_id
      local zoneId = res.zone_id
      Server.SDKInfoServer:SetZoneId(zoneId)
      Server.RankingListServer:SetAreaAcode(tostring(res.area_code))
      Server.GuideServer:SetStageFromLogin(res.guide_stage_id)
      Server.AccountServer:SetPlayerRegisterState(res.is_register)
      Server.PayServer:SetOfferId(res.offer_id)
      local logininfo = LoginUtil.GetLoginTraceStr(zoneId, playerId)
      logkey(logininfo)
      Facade.ProtoManager:SetCanSendProto(true)
      Server.PropertyServer:SetAbilityScore(playerAbilityScore)
      self:SetProfilePicUrl(picUrl or "")
      self:SaveData(Server.SDKInfoServer:GetOpenIdStr(), areaId)
      self:SetPlayerId(playerId)
      Server.PayServer:SetRegistrationRegion(res.country_belonging)
      Server.SDKInfoServer:SetLoginRegionCode(res.country_code)
      Server.SDKInfoServer:SetLaunchForm(0)
      Server.SDKInfoServer:SetUserName(nickName)
      local key = Server.SDKInfoServer:GetSelectAddrKey()
      Server.SDKInfoServer:SaveServerAddr(key)
      if IsConsole() then
        Server.SDKInfoServer:SetAreaId(areaId)
      end
      downloadUrl = res.download_url
      if downloadUrl and downloadUrl ~= "" then
        local systemUtil = require("DFM.YxFramework.Managers.UI.Util.UISystemUtil")
        systemUtil.OpenWeb(downloadUrl)
      end
      local lightFeatureRes = {
        name = res.tss_feature_name,
        data = res.tss_feature_data,
        crc = res.tss_feature_data_crc
      }
      if res.ace_ticket then
        self:SetACETicket(res.ace_ticket)
      end
      self:SetAqNotify(res.has_aq_notifys)
      self.Events.evtOnGetLightFeatureRes:Invoke(lightFeatureRes)
      self.Events.evtOnAccountLoginSuccess:Invoke(lightFeatureRes)
      if PLATFORM_IOS then
        local data = {}
        LogAnalysisTool.O2ASAReportedData(data)
      end
      if IsBuildRegionGlobal() then
        self.Events.evtCheckParentControl:Invoke(0.1, true)
      end
      if IsBuildRegionGlobal() then
        local LoginAgreementStatus = pb.LoginAgreementStatus:New()
        LoginAgreementStatus.LoginAgreementStatus = self._isShowPrivacyPanel and 0 or 1
        LogAnalysisTool.AddTglog(LoginAgreementStatus)
      end
    end
    if res and res.exp_tag_id then
      self:SetExpTagId(res.exp_tag_id)
    end
    if fCallBack and downloadUrl == "" then
      fCallBack(res)
    end
  end

  if not self.cacheClientInfo or #self.cacheClientInfo == 0 then
    self.cacheClientInfo = LogAnalysisTool.GetClientInfoLog()
    self.cacheClientInfo.match_client_type = self:GetClientType()
  end
  local ClientInfo = self.cacheClientInfo
  local ChannelId = Server.SDKInfoServer:GetChannel()
  local Language = LocalizeTool.GetCurrentCulture()
  self.Events.evtKeyNode:Invoke("PointReport", {
    Login = "TryLoginReq"
  })
  local req = pb.CSAccountLoginReq:New()
  req.game_nick = string.sub(Server.SDKInfoServer:GetOpenId(), 1, 13)
  req.pic_url = Server.SDKInfoServer:GetPictureUrl()
  req.plat_id = self:GetPlatIdType()
  req.channel_id = ChannelId
  req.language = Language
  req.build_version = VersionUtil.GetVersionFull()
  req.res_version = VersionUtil.GetResVersion()
  req.lua_version = VersionUtil.GetLuaVersion()
  req.is_simulator = false
  req.is_gamepad = false
  req.server_url = Server.SDKInfoServer:GetConnectedUrl()
  req.login_channel = Server.SDKInfoServer:GetConfigChannelId()
  req.recall_inviter = 0
  req.is_reconnect = Facade.ProtoManager:GetReconnectState()
  req.quick_reconnect = Facade.ProtoManager:GetQuickReconnectState()
  req.reconnect_reason = 0
  req.match_client_type = self:GetClientType()
  req.client_info = ClientInfo
  req.token = Server.PayServer:GetPayToken()
  req.core_user_id = Server.SDKInfoServer:GetCoreUserId()
  req.force_kick_old_conn = extParam and extParam.force_kick_old_conn or false
  req.extra_login_method = ExtraLoginMethod.by_no_care
  if VersionUtil.IsGameChannelSteam() then
    req.extra_login_method = ExtraLoginMethod.by_steam
  elseif VersionUtil.IsGameChannelEpic() then
    req.extra_login_method = ExtraLoginMethod.by_epic
  end
  req.launcher_channel = VersionUtil.GetLauncherChannel()
  req.wglogin_info = Server.SDKInfoServer:GetWeLoginInfo()
  req.ga_access_token = Server.SDKInfoServer:GetAccessToken()
  if LoginUtil.IsSimulatorInWhiteList() == true then
    req.is_gamematrix = true
  end
  local bEnableHighFrequency = false
  if extParam then
    bEnableHighFrequency = extParam.bEnableHighFrequency or false
  end
  if IsHD() or _WITH_EDITOR == 1 then
    local netbarInfo = Server.SDKInfoServer:GetNetBarInfo()
    if netbarInfo and netbarInfo.bIsNetBarMachine then
      req.netbar_token = Server.SDKInfoServer:GetNetBarToken()
      req.macs = Server.SDKInfoServer:GetNetBarMacs()
    end
  end
  if IsBuildRegionGlobal() or IsBuildRegionGA() then
    req.intl_info = req.intl_info or pb.ClientIntlInfo:New()
    req.intl_info.channel_id = Server.SDKInfoServer:GetLoginSubChannelID()
    req.intl_info.sdk_version = UE.INTLSDKAPI.GetSDKVersion()
    req.intl_info.token = Server.SDKInfoServer:GetToken()
    req.intl_info.intl_country_belonging = tonumber(Server.SDKInfoServer:GetRegionNumericCode())
  end
  if DFHD_LUA == 1 then
    if PLATFORM_WINDOWS and IsWeGameEnabled() then
      req.bhd_build_version = VersionUtil.GetBHDVersion()
    else
      req.bhd_build_version = BHDHelperTool.GetLocalBHDClientVersion()
    end
  else
    req.bhd_build_version = 0
  end
  if Server.PayServer:IsGoogleEnable() then
    req.gwallet_info = req.gwallet_info or pb.ClientGwalletInfo:New()
    Server.PayServer:FillClientGwalletInfo(req.gwallet_info)
  end
  if IsBuildRegionGlobal() then
    req.appchannel = Server.SDKInfoServer:GetStoreChannel()
  end
  if VersionUtil.IsGameChannelSteam() and IsBuildRegionCN() then
    req.face_verify_token = Server.SDKInfoServer:GetSteamCNRealNameAuth()
  end
  req.mac_address_list = {
    Server.SDKInfoServer:GetXID()
  }
  req.client_nonce = Module.Login.Field:GetRandomKey()
  req.adult_type = Server.SDKInfoServer:GetPlayerAdultState()
  logtable(req, true)
  req:Request(OnCSAccountLoginRes, {
    whiteListErrorShow = {
      Err.AccountPlayerNotRegistered
    },
    bEnableHighFrequency = bEnableHighFrequency
  })
end

-- Original source @AccountServer.lua, lines 398-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:OnDestroyServer]
AccountServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self:RemoveAllLuaEvent()
end

-- Original source @AccountServer.lua, lines 403-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetPlayerId]
AccountServer.GetPlayerId = function(self)
  local playerId = Server.SDKInfoServer:GetOpenId()
  return playerId or 0
end

-- Original source @AccountServer.lua, lines 408-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetPlayerIdStr]
AccountServer.GetPlayerIdStr = function(self)
  local playerId = Server.SDKInfoServer:GetOpenIdStr()
  return playerId or ""
end

-- Original source @AccountServer.lua, lines 415-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetPlayerId]
AccountServer.SetPlayerId = function(self, playerId)
  logerror("[AccountServer][SetPlayerId] playerId:", tostring(playerId))
  Server.SDKInfoServer:SetOpenId(playerId)
  Facade.ConfigManager:InitPlayer(self:GetPlayerIdStr())
  Facade.SaveGameManager:InitSaveGame(self:GetPlayerId())
  self.Events.evtPlayerIdChanged:Invoke()
end

-- Original source @AccountServer.lua, lines 423-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetPlayerRegisterState]
AccountServer.SetPlayerRegisterState = function(self, state)
  local playerInfo = Server.SDKInfoServer:GetGamePlayerInfo()
  if state == nil then
    return
  end
  if playerInfo then
    self.registerState = state
    playerInfo:SetRegisterState(state)
  else
    logerror("[AccountServer][SetPlayerRegisterState] playerInfo is nil")
  end
end

-- Original source @AccountServer.lua, lines 436-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetPlayerRegisterState]
AccountServer.GetPlayerRegisterState = function(self)
  local playerInfo = Server.SDKInfoServer:GetGamePlayerInfo()
  if playerInfo then
    return playerInfo:IsRegisterState()
  end
end

-- Original source @AccountServer.lua, lines 443-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:_GetPlayerStateCode]
AccountServer.GetPlayerStateCode = function(self)
  if not self._playerStateCode then
    logerror("[AccountServer][GetPlayerStateCode] error")
    self._playerStateCode = 1
  end
  return self._playerStateCode
end

-- Original source @AccountServer.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetPlayerState]
AccountServer.GetPlayerState = function(self)
  return self:_GetPlayerStateCode()
end

-- Original source @AccountServer.lua, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ResetPlayerStateCode]
AccountServer.ResetPlayerStateCode = function(self)
  self:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
end

-- Original source @AccountServer.lua, lines 459-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetPlayerStateCode]
AccountServer.SetPlayerStateCode = function(self, enumPlayerState)
  logwarning("[AccountServer][SetPlayerState] enumPlayerState:", enumPlayerState)
  self._playerStateCode = self._playerStateCode or 1
  if enumPlayerState == GlobalPlayerStateEnums.EPlayerState_Offline then
    self._playerStateCode = GlobalPlayerStateEnums.EPlayerState_Offline
  elseif enumPlayerState == GlobalPlayerStateEnums.EPlayerState_Online then
    self._playerStateCode = GlobalPlayerStateEnums.EPlayerState_Online
  elseif enumPlayerState == GlobalPlayerStateEnums.EPlayerState_InTeam then
    self._playerStateCode = self._playerStateCode & 1023 - GlobalPlayerStateEnums.EPlayerState_InRoom
    self._playerStateCode = self._playerStateCode | GlobalPlayerStateEnums.EPlayerState_InTeam
  elseif enumPlayerState == GlobalPlayerStateEnums.EPlayerState_InRoom then
    self._playerStateCode = self._playerStateCode & 1023 - GlobalPlayerStateEnums.EPlayerState_InTeam
    self._playerStateCode = self._playerStateCode | GlobalPlayerStateEnums.EPlayerState_InRoom
  elseif enumPlayerState == GlobalPlayerStateEnums.EPlayerState_InMatch then
    self._playerStateCode = self._playerStateCode & 1023 - GlobalPlayerStateEnums.EPlayerState_Matching
    self._playerStateCode = self._playerStateCode | GlobalPlayerStateEnums.EPlayerState_InMatch
  elseif enumPlayerState == GlobalPlayerStateEnums.EPlayerState_Matching then
    self._playerStateCode = self._playerStateCode & 1023 - GlobalPlayerStateEnums.EPlayerState_InMatch
    self._playerStateCode = self._playerStateCode | GlobalPlayerStateEnums.EPlayerState_Matching
  else
    self._playerStateCode = enumPlayerState
  end
  self.Events.evtPlayerStateCodeChanged:Invoke(self._playerStateCode)
end

-- Original source @AccountServer.lua, lines 484-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsInRoom]
AccountServer.IsInRoom = function(self)
  log("[AccountServer][IsInRoom]", self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_InRoom, self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_InRoom ~= 0)
  return self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_InRoom ~= 0
end

-- Original source @AccountServer.lua, lines 492-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsInTeam]
AccountServer.IsInTeam = function(self)
  return self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0
end

-- Original source @AccountServer.lua, lines 496-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsInIdle]
AccountServer.IsInIdle = function(self)
  log("[AccountServer][IsInIdle]", self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_Online, self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_Online ~= 0)
  return self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_Online ~= 0
end

-- Original source @AccountServer.lua, lines 505-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsPlayerInMatching]
AccountServer.IsPlayerInMatching__L505_512 = function(self)
  log("[AccountServer][IsPlayerInMatching]", self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_Matching, self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_Matching ~= 0)
  return self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_Matching ~= 0
end

-- Original source @AccountServer.lua, lines 514-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsPlayerInGame]
AccountServer.IsPlayerInGame = function(self)
  log("[AccountServer][IsPlayerInGame]", self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_InMatch, self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_InMatch ~= 0)
  return self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_InMatch ~= 0
end

-- Original source @AccountServer.lua, lines 523-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsInPickHeroStage]
AccountServer.IsInPickHeroStage = function(self)
  log("[AccountServer][IsInPickHeroStage]", self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_PickHeroStage, self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_PickHeroStage ~= 0)
  return self:_GetPlayerStateCode() & GlobalPlayerStateEnums.EPlayerState_PickHeroStage ~= 0
end

-- Original source @AccountServer.lua, lines 532-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:_ParsePlayerStateCode]
AccountServer.ParsePlayerStateCode = function(self, res)
  loginfo("AccountServer:_ParsePlayerStateCode", res.State)
  if not res.State then
    logerror("[AccountServer][ParsePlayerStateCode] error")
    self:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
    return
  end
  local localStateCode = res.State
  self._playerStateCode = localStateCode
  if self:IsInTeam() then
    Server.TeamServer:UpdateTeamInfos(res.TeamID)
  elseif self:IsInRoom() then
    Server.RoomServer:ReqRoomInfo(res.RoomID)
  end
  if self:IsPlayerInGame() or self:IsInPickHeroStage() then
    Server.MatchServer:SetMatchModeInfo(res.mode)
  end
end

-- Original source @AccountServer.lua, lines 553-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetPlatIdType]
AccountServer.GetPlatIdType = function(self)
  local isPC = DFHD_LUA == 1
  local isMobile = IsMobile()
  local isSimulator = false
  local isGamePad = false
  if isMobile then
    local UGameTss = import("DFMGameTss")
    local gameTssIns = UGameTss.Get(GetGameInstance())
    if gameTssIns then
      local emulatorName = gameTssIns:GetEmulatorName()
      loginfo(StringUtil.SequentialFormat("[AccountServer] GetClientType emulatorName:{0}", tostring(emulatorName)))
      if not string.isempty(emulatorName) then
        isSimulator = true
      end
    end
  end
  local platId = PlatIDType.Plat_Invalid
  if isPC then
    platId = PlatIDType.Plat_PC
  elseif isMobile then
    if isSimulator and LoginUtil.IsSimulatorInWhiteList() then
      platId = PlatIDType.Plat_Android
    elseif isGamePad then
      platId = PlatIDType.Plat_Invalid
    elseif PLATFORM_IOS then
      platId = PlatIDType.Plat_IOS
    elseif PLATFORM_OPENHARMONY then
      platId = PlatIDType.Plat_Harmony
    else
      platId = PlatIDType.Plat_Android
    end
  elseif _WITH_EDITOR == 1 then
    platId = PlatIDType.Plat_Invalid
  elseif PLATFORM_WINDOWS then
    platId = PlatIDType.Plat_Windows
  end
  if IsXboxSeries() then
    platId = PlatIDType.Plat_XBox
  elseif PLATFORM_PS4 == 1 or IsPS5Family() then
    platId = PlatIDType.Plat_Playstation
  end
  logerror(StringUtil.SequentialFormat("[AccountServer][GetPlatIdType] isPC:{0} isMobile:{1} isSimulator:{2} isGamePad:{3} client_type:{4}", tostring(isPC), tostring(isMobile), tostring(isSimulator), tostring(isGamePad), tostring(platId)))
  return platId
end

-- Original source @AccountServer.lua, lines 606-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetClientType]
AccountServer.GetClientType = function(self)
  local isPC = DFHD_LUA == 1
  local isMobile = IsMobile()
  local isSimulator = false
  local isGamePad = false
  if isMobile then
    local UGameTss = import("DFMGameTss")
    local gameTssIns = UGameTss.Get(GetGameInstance())
    if gameTssIns then
      local emulatorName = gameTssIns:GetEmulatorName()
      loginfo(StringUtil.SequentialFormat("[AccountServer][GetClientType] emulatorName:{0}", tostring(emulatorName)))
      if not string.isempty(emulatorName) then
        isSimulator = true
      end
    end
  end
  local clientType = MatchClientType.Client_Invalid
  if isPC then
    if _WITH_EDITOR == 1 then
      clientType = MatchClientType.Client_PC_Editor
    else
      clientType = MatchClientType.Client_PC
    end
  elseif isMobile then
    if isSimulator then
      clientType = MatchClientType.Client_Simulator
    elseif isGamePad then
      clientType = MatchClientType.Client_Controller
    elseif PLATFORM_IOS then
      clientType = MatchClientType.Client_IOS
    else
      clientType = MatchClientType.Client_Android
    end
  elseif _WITH_EDITOR == 1 then
    clientType = MatchClientType.Client_Editor
  elseif PLATFORM_WINDOWS then
    clientType = MatchClientType.Client_Windows
  end
  loginfo(StringUtil.SequentialFormat("[AccountServer][GetClientType] isPC:{0} isMobile:{1} isSimulator:{2} isGamePad:{3} client_type:{4}", tostring(isPC), tostring(isMobile), tostring(isSimulator), tostring(isGamePad), tostring(clientType)))
  return clientType
end

-- Original source @AccountServer.lua, lines 652-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:UpdatePlayerHeadIcon]
AccountServer.UpdatePlayerHeadIcon = function(self, avatarId)
  local req = pb.CSAccountUpdateAvatarReq:New()
  req.avatar_id = avatarId
  req:Request(function(res)
    if res.result == 0 then
      if avatarId ~= 0 then
        Server.RoleInfoServer:SetPicUrl(tostring(avatarId))
        self.Events.evtPlayerHeadIconChange:Invoke(avatarId)
      else
        Server.RoleInfoServer:SetPicUrl(tostring(Server.SDKInfoServer:GetPictureUrl()))
        self.Events.evtPlayerHeadIconChange:Invoke(tostring(Server.SDKInfoServer:GetPictureUrl()))
      end
    end
  end)
end

-- Original source @AccountServer.lua, lines 671-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqAccountAllowRealTimeVoice]
AccountServer.ReqAccountAllowRealTimeVoice = function(self)
  loginfo("[AccountServer][ReqAccountAllowRealTimeVoice]")
  local req = pb.CSAccountAllowRealTimeVoiceReq:New()
  req:Request(function(res)
    if res.result == 0 and res.punish_info ~= nil then
      self.Events.evtOnGVoicePunish:Invoke(res.punish_info)
    end
  end)
end

-- Original source @AccountServer.lua, lines 683-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqAccountUnicodeConf]
AccountServer.ReqAccountUnicodeConf = function(self, fCallBack)
  logerror("[AccountServer][ReqAccountUnicodeConf]")
  local req = pb.CSAccountGetUnicodeConfReq:New()
  req:Request(fCallBack)
end

-- Original source @AccountServer.lua, lines 689-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:OnAccountRealTimeVoiceNtf]
AccountServer.OnAccountRealTimeVoiceNtf = function(self, ntf)
  if ntf ~= nil and ntf.punish_info ~= nil then
    self.Events.evtOnGVoicePunish:Invoke(ntf.punish_info)
  end
end

-- Original source @AccountServer.lua, lines 695-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqGetPlayerProfile]
AccountServer.ReqGetPlayerProfile = function(self, playerId, fCallback)
  loginfo("[AccountServer][ReqAccountGetPlayerProfile] playerId: ", playerId)

  local function fGetPlayerProfileRes(res)
    loginfo("[AccountServer][ReqAccountGetPlayerProfile] fGetPlayerProfileRes:", res.result)
    if res.result == 0 and fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.player_id = playerId or self:GetPlayerId()
  req:Request(fGetPlayerProfileRes)
end

-- Original source @AccountServer.lua, lines 710-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReportAccountLaunchId]
AccountServer.ReportAccountLaunchId = function(self, game_center_type)
  logerror("[AccountServer][ReportAccountLaunchId] game_center_type: ", game_center_type)
  local req = pb.CSClientGameCenterSelectedNtf:New()
  req.game_center_type = game_center_type
  req:SendNtf()
end

-- Original source @AccountServer.lua, lines 717-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetIsShowPrivacyPanel]
AccountServer.SetIsShowPrivacyPanel = function(self, isShowPrivacyPanel)
  loginfo("AccountServer:SetIsShowPrivacyPanel", isShowPrivacyPanel)
  self._isShowPrivacyPanel = isShowPrivacyPanel
end

-- Original source @AccountServer.lua, lines 722-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsOpenFakePlat]
AccountServer.IsOpenFakePlat = function(self)
  local enableFakePlatIdType = Facade.ConfigManager:GetBoolean("EnableFakePlatIdType", false)
  return enableFakePlatIdType and (IsXboxSeries() or IsPS5Family()) and not self:IsCrossPlat()
end

-- Original source @AccountServer.lua, lines 728-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsCrossPlat]
AccountServer.IsCrossPlat = function(self)
  return not Server.RoleInfoServer:IsCrossPlayDisabled()
end

-- Original source @AccountServer.lua, lines 734-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:IsSamePlatPlayer]
AccountServer.IsSamePlatPlayer = function(self, curPlatID)
  return self:GetPlatIdType() == curPlatID
end

-- Original source @AccountServer.lua, lines 738-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:CheckExpTagIdValid]
AccountServer.CheckExpTagIdValid = function(self, exp_tag_id)
  if self._exp_tag_ids and #self._exp_tag_ids > 0 then
    if table.contains(self._exp_tag_ids, exp_tag_id) then
      return true
    else
      logerror("[AccountServer][CheckExpTagIdValid] exp_tag_id not in exp_tag_ids", exp_tag_id)
      return false
    end
  end
end

-- Original source @AccountServer.lua, lines 752-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:OnCSSocialAccountFlowReq]
AccountServer.OnCSSocialAccountFlowReq = function(self, social_id, result)
  local SocialAccountsFlow = pb.SocialAccountsFlow:New()
  if SocialAccountsFlow then
    SocialAccountsFlow.SocialID = social_id
    SocialAccountsFlow.Result = result
    LogAnalysisTool.AddTglog(SocialAccountsFlow)
  end
end

-- Original source @AccountServer.lua, lines 762-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetExpTagId]
AccountServer.SetExpTagId = function(self, exp_tag_ids)
  self._exp_tag_ids = exp_tag_ids or {}
end

-- Original source @AccountServer.lua, lines 766-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetACETicket]
AccountServer.SetACETicket = function(self, ace_ticket)
  self._ace_ticket = ace_ticket
end

-- Original source @AccountServer.lua, lines 770-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetACETicket]
AccountServer.GetACETicket = function(self)
  return self._ace_ticket
end

-- Original source @AccountServer.lua, lines 774-777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetAqNotify]
AccountServer.SetAqNotify = function(self, bNeedNotify)
  logerror("[AccountServer][SetAqNotify] start", bNeedNotify)
  self._bNeedNotify = bNeedNotify
end

-- Original source @AccountServer.lua, lines 779-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetAqNotify]
AccountServer.GetAqNotify = function(self)
  return self._bNeedNotify
end

-- Original source @AccountServer.lua, lines 783-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:FetchAqNotify]
AccountServer.FetchAqNotify = function(self, callback)
  logerror("[AccountServer][FetchAqNotify] start")
  local req = pb.CSAccountGetAqNotfyReq:New()
  req:Request(callback)
end

-- Original source @AccountServer.lua, lines 795-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdGetStatus]
AccountServer.ReqSecondPwdGetStatus = function(self, fCallBack)
  local req = pb.CSSecondPwdGetStatusReq:New()
  req:Request(function(res)
    if fCallBack then
      fCallBack(res)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @AccountServer.lua, lines 805-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdEnable]
AccountServer.ReqSecondPwdEnable = function(self, passwordHash, timestamp, nonce, sign, fCallBack)
  local req = pb.CSSecondPwdEnableReq:New()
  req.password_hash = passwordHash
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req:Request(function(res)
    if fCallBack then
      fCallBack(res)
    end
  end)
end

-- Original source @AccountServer.lua, lines 819-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdDisable]
AccountServer.ReqSecondPwdDisable = function(self, passwordHash, timestamp, nonce, sign, fCallBack)
  local req = pb.CSSecondPwdDisableReq:New()
  req.password_hash = passwordHash
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req:Request(function(res)
    if fCallBack then
      fCallBack(res)
    end
  end)
end

-- Original source @AccountServer.lua, lines 833-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdModify]
AccountServer.ReqSecondPwdModify = function(self, oldPasswordHash, newPasswordHash, timestamp, nonce, sign, fCallBack)
  local req = pb.CSSecondPwdModifyReq:New()
  req.old_password_hash = oldPasswordHash
  req.new_password_hash = newPasswordHash
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req:Request(function(res)
    if fCallBack then
      fCallBack(res)
    end
  end)
end

-- Original source @AccountServer.lua, lines 848-855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdVerify]
AccountServer.ReqSecondPwdVerify = function(self, passwordHash, timestamp, nonce, sign, fCallBack)
  local req = pb.CSSecondPwdVerifyReq:New()
  req.password_hash = passwordHash
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req:Request(fCallBack)
end

-- Original source @AccountServer.lua, lines 858-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdCheck]
AccountServer.ReqSecondPwdCheck = function(self, passwordHash, timestamp, nonce, sign, source, fCallBack)
  local req = pb.CSSecondPwdCheckReq:New()
  req.password_hash = passwordHash
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req.source = source or 0
  req:Request(fCallBack)
end

-- Original source @AccountServer.lua, lines 869-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdSceneModify]
AccountServer.ReqSecondPwdSceneModify = function(self, passwordHash, sceneProtect, no_pwd_limit_enabled, no_pwd_limit_amount, timestamp, nonce, sign, fCallBack)
  local req = pb.CSSecondPwdSceneModifyReq:New()
  req.password_hash = passwordHash
  req.scene_protect = sceneProtect
  req.no_pwd_limit_enabled = no_pwd_limit_enabled
  req.no_pwd_limit_amount = no_pwd_limit_amount
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req:Request(function(res)
    if fCallBack then
      fCallBack(res)
    end
  end)
end

-- Original source @AccountServer.lua, lines 886-897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdForceClose]
AccountServer.ReqSecondPwdForceClose = function(self, isCancel, timestamp, nonce, sign, fCallBack)
  local req = pb.CSSecondPwdForceCloseReq:New()
  req.is_cancel = isCancel
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req:Request(function(res)
    if fCallBack then
      fCallBack(res)
    end
  end)
end

-- Original source @AccountServer.lua, lines 900-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:ReqSecondPwdNoPwdLimitSet]
AccountServer.ReqSecondPwdNoPwdLimitSet = function(self, passwordHash, enabled, threshold, timestamp, nonce, sign, fCallBack)
  local req = pb.CSSecondPwdNoPwdLimitSetReq:New()
  req.password_hash = passwordHash
  req.enabled = enabled
  req.threshold = threshold
  req.timestamp = timestamp
  req.nonce = nonce
  req.sign = sign
  req:Request(function(res)
    if fCallBack then
      fCallBack(res)
    end
  end)
end

-- Original source @AccountServer.lua, lines 915-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetSalt]
AccountServer.GetSalt = function(self)
  return self._salt
end

-- Original source @AccountServer.lua, lines 919-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetSalt]
AccountServer.SetSalt = function(self, salt)
  self._salt = salt
end

-- Original source @AccountServer.lua, lines 923-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetSecondPwdSecretKey]
AccountServer.GetSecondPwdSecretKey = function(self)
  return self._pwdKey
end

-- Original source @AccountServer.lua, lines 927-929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetSecondPwdSecretKey]
AccountServer.SetSecondPwdSecretKey = function(self, key)
  self._pwdKey = key
end

-- Original source @AccountServer.lua, lines 931-933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:SetSecondPwdInfo]
AccountServer.SetSecondPwdInfo = function(self, info)
  self._secondPwdInfo = info
end

-- Original source @AccountServer.lua, lines 935-937.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AccountServer][string:GetSecondPwdInfo]
AccountServer.GetSecondPwdInfo = function(self)
  return self._secondPwdInfo
end

return AccountServer
