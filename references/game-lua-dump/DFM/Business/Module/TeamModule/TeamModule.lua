-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TeamModule.TeamModule
-- Debug sources: @TeamModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeamModule = {}

-- Original source @TeamModule.lua, lines 44-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:Ctor]
TeamModule.Ctor = function(self)
  self.bIsBattleField = false
  self:AddLuaEvent(Server.TeamServer.Events.evtReceiveTeamInvite, self._OnReceiveTeamInvite, self)
  if IsConsole() then
    self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.OnJoinTeamWithPlatformSession, self)
  else
    self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.OnJoinTeam, self)
  end
  self:AddLuaEvent(Server.TeamServer.Events.evtFaceCheck, self.OnFaceCheck, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtSecurityCheck, self.OnSecurityCheck, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptchaCheck, self.OnCaptchaCheck, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinPlatformTeamSession, self.JoinPlatformTeamSession, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtUpdatePlatformTeamSession, self.UpdatePlatformTeamSession, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtSendTeamSessionInviteToUser, self.SendTeamSessionInviteToUser, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCreatePlatformTeamSession, self.CreatePlatformTeamSession, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtDestroyPlatformTeamSession, self.DestroyPlatformTeamSession, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCanTeamWithPlayerViaCrossPlayPermission, self.CanTeamWithPlayerViaCrossPlayPermission, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCanSendTeamMatchWitchCurrentTeamMembers, self.CanSendTeamMatchWitchCurrentTeamMembers, self)
  if IsConsole() and DFMOnlineSessionManager then
    self:AddLuaEvent(BattlefieldEntryConfig.evtBattlefieldEntryModesChanged, self._OnBattlefieldModesChanged, self)
    self:AddLuaEvent(Server.GameModeServer.Events.evtMatchModeUpdated, self._OnMatchModeUpdated, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self.DestroyPlatformTeamSession, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self.DestroyPlatformTeamSession, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtTeamCreated, self.OnGameTeamCreated, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtAcceptInvitationFromTeamSessionComplete, self.OnAcceptInvitationFromTeamSession, self)
    if IsXboxSeries() then
      self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self.UpdatePlatformTeamSession, self)
      self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self.UpdatePlatformTeamSession, self)
      self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self.UpdatePlatformTeamSession, self)
    elseif IsPS5Family() then
      self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self.UpdatePlatformTeamSessionLeader, self)
      self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self.UpdatePlatformTeamSessionMaxMember, self)
      self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self.UpdatePlatformTeamSessionMaxMember, self)
      DFMOnlineSessionManager.OnSessionMemberChangedCompleteDelegate:Add(self.OnPlatformSessionMemberChanged, self)
      DFMOnlineSessionManager.OnSessionLeaderChangedCompleteDelegate:Add(self.UpdatePlatformTeamSession, self)
    end
    DFMOnlineSessionManager.OnAcceptInvitationFromTeamSessionCompleteDelegate:Add(self.OnAcceptInvitationFromTeamSession, self)
    DFMOnlineSessionManager.OnAcceptInvitationSessionCompleteDelegate:Add(self.OnAcceptInvitationSession, self)
  end
  self:AddLuaEvent(Server.TeamServer.Events.evtOnCSTeamIDIPInviteNtf, self.OnCSTeamIDIPInviteNtf, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamRollNotRegister, self.OnTeamRollNotRegister, self)
end

-- Original source @TeamModule.lua, lines 100-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnAcceptInvitationSession]
TeamModule.OnAcceptInvitationSession = function(self, customJoinInfo, bWasSuccessful)
  if IsConsole() then
    local outBytes = UDFMOnlineSessionManager.DecompressCustomInfoBinaryToBytes(customJoinInfo)
    if not outBytes or (outBytes.Num and outBytes:Num() or #outBytes) <= 0 then
      logerror("TeamModule:OnAcceptInvitationSession DecompressCustomInfoBinaryToBytes failed")
      return
    end
    local reqBuffer = StringUtil.ByteArrayToString(outBytes)
    local decoder = PbDecoder(reqBuffer)
    local decodedReq = LogAnalysisTool.DeserializeCSPlatformSessionConnectionNtf(decoder)
    logerror("TeamModule:OnAcceptInvitationSession decodedReq, teamId", decodedReq.TeamID, "RoomID", decodedReq.RoomID)
    Server.TeamServer.Events.evtAcceptInvitationFromTeamSessionComplete:Invoke(customJoinInfo, bWasSuccessful)
  end
end

-- Original source @TeamModule.lua, lines 123-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnInitModule]
TeamModule.OnInitModule = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(TeamLogic.OnRelayConnected)
  if USteamService and VersionUtil.IsGameChannelSteam() then
    self:AddLuaEvent(Module.Login.Config.Events.evtOnLoginSuccess, self.SetSteamConnectRichPresence, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtTeamCreated, self.SetSteamConnectRichPresence, self)
    self:AddLuaEvent(Module.Team.Config.evtIsInTeamChanged, self.SetSteamConnectRichPresence, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.SetSteamConnectRichPresence, self)
    Server.TeamServer.Events.evtYouAreKicked:AddListener(self.SetSteamConnectRichPresence)
    Server.TeamServer.Events.evtYouLeaveTeam:AddListener(self.SetSteamConnectRichPresence)
    self:AddLuaEvent(Server.TeamServer.Events.evtReceiveTeamInvite, self.SetSteamGroupSizeRichPresence, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self.SetSteamGroupSizeRichPresence, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self.SetSteamGroupSizeRichPresence, self)
  end
end

-- Original source @TeamModule.lua, lines 145-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnJoinTeamWithPlatformSession]
TeamModule.OnJoinTeamWithPlatformSession = function(self)
  if not IsConsole() then
    return
  end
  self:JoinPlatformTeamSession()
  self:OnJoinTeam()
end

-- Original source @TeamModule.lua, lines 154-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnJoinTeam]
TeamModule.OnJoinTeam = function(self)
  loginfo("TeamModule:OnJoinTeam")
  local ESwitchMode = Module.GameMode.Config.ESwitchMode
  local curTeamMatchMode = Server.TeamServer:GetTeamMatchMode().game_mode
  if MapGameFlowType2MatchGameMode[Facade.GameFlowManager:GetCurrentGameFlow()] ~= curTeamMatchMode then
    local IsModeUnlocked = Module.GameMode:IsModeUnlocked(MapMatchGameMode2EArmedForceMode[curTeamMatchMode])
    local curDownloadSystem
    if MapMatchGameMode2EArmedForceMode[curTeamMatchMode] == EArmedForceMode.MP then
      curDownloadSystem = EDownloadSystem.MPModule
    elseif MapMatchGameMode2EArmedForceMode[curTeamMatchMode] == EArmedForceMode.SOL then
      curDownloadSystem = EDownloadSystem.SOLModule
    end
    logerror("TeamModule:OnJoinTeam curDownloadSystem", curDownloadSystem)
    if curDownloadSystem then
      local modeModuelName = LiteDownloadManager:GetSystemDownloadModuleName(curDownloadSystem)
      local modeOnlyState = LiteDownloadManager:GetModuleStateByModuleName(modeModuelName)
      logerror("TeamModule:OnJoinTeam modeOnlyState", modeOnlyState, modeModuelName)
      if modeOnlyState ~= 1 then
        Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.NoResTips)
        return
      end
    end
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.ModeHall and IsModeUnlocked then
      if curTeamMatchMode == MatchGameMode.WorldGameMode then
        Module.IrisSafeHouse:SetForceEnter3DSafeHouse(false)
        Module.IrisSafeHouse:EnterSafeHouseFlow()
      elseif curTeamMatchMode == MatchGameMode.TDMGameMode then
        Module.IrisSafeHouse:EnterBattlefield()
      elseif curTeamMatchMode == MatchGameMode.BlackHawkDown then
        Module.IrisSafeHouse:EnterBHDHallFlow()
      end
    elseif IsModeUnlocked then
      if curTeamMatchMode == MatchGameMode.WorldGameMode then
        Module.GameMode:TrySwitchMode(ESwitchMode.SOL, true)
      elseif curTeamMatchMode == MatchGameMode.TDMGameMode then
        Module.GameMode:TrySwitchMode(ESwitchMode.MP, true)
      elseif curTeamMatchMode == MatchGameMode.BlackHawkDown then
        Module.GameMode:TrySwitchMode(ESwitchMode.BHD, true)
      end
    else
      Server.TeamServer:ExitTeam()
    end
  end
  logerror("TeamModule:OnJoinTeam Server.TeamServer:GetTeamNum()", Server.TeamServer:GetTeamNum())
  if IsPS5Family() and 1 < Server.TeamServer:GetTeamNum() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local identityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    identityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, true)
  end
  Module.GCloudSDK:OnCreateOrJoinTeam()
end

-- Original source @TeamModule.lua, lines 219-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnLoadModule]
TeamModule.OnLoadModule = function(self)
end

-- Original source @TeamModule.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:IsInBattleField]
TeamModule.IsInBattleField = function(self)
  return self.bIsBattleField
end

-- Original source @TeamModule.lua, lines 226-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnGameFlowChangeEnter]
TeamModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby then
    self.bIsBattleField = true
  else
    self.bIsBattleField = false
  end
  if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:SetSteamConnectRichPresence()
    if self.Field.GameTeamInviteViewModel then
      self.Field.GameTeamInviteViewModel:ExitGameStage()
    end
  end
  local enterLobbyOrSafeHouse = gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType)
  if IsXboxSeries() and enterLobbyOrSafeHouse then
    local function fOnCSCoPlayerListRes(res)
      local playerList = res.player_list or {}
      
      local recentPlayerListFromXbox = {}
      local recentPlayerXUIDList = {}
      for _, player in pairs(playerList) do
        local playerId = player.player_id
        local playerPlat = player.plat
        if playerId ~= Server.AccountServer:GetPlayerId() and not Module.Friend:CheckIsBlack(playerId) and playerPlat == PlatIDType.Plat_XBox then
          table.insert(recentPlayerListFromXbox, playerId)
        end
      end
      local xboxUserNum = #recentPlayerListFromXbox
      if 0 < xboxUserNum then
        for _, xboxUser in pairs(recentPlayerListFromXbox) do
          local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
            queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
            
            xboxUserNum = xboxUserNum - 1
            if queryRes.bHasUID then
              table.insert(recentPlayerXUIDList, queryRes.UID)
            end
            if xboxUserNum <= 0 and 0 < #recentPlayerXUIDList then
              DFMPlatformFriendManager:AddRecentPlayers(recentPlayerXUIDList)
            end
          end
          
          Server.SocialServer:ReqQueryUID(ULuautils.GetUInt64String(xboxUser), OnReqQueryRes)
        end
      end
    end
    
    Server.SocialServer:ReqCoPlayerList(fOnCSCoPlayerListRes)
  end
  if IsConsole() then
    if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
      TeamLogic:ActivateFakeSession()
    else
      TeamLogic:DeactivateFakeSession()
    end
  end
  if gameFlowType == EGameFlowStageType.Game and self.Field.GameTeamInviteViewModel then
    self.Field.GameTeamInviteViewModel:EnterameStage()
  end
end

-- Original source @TeamModule.lua, lines 295-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:CheckShouldExitTeamFlow]
TeamModule.CheckShouldExitTeamFlow = function(self, gameFlowType)
  local matchMode = setdefault(Server.TeamServer:GetTeamMatchMode(), {})
  local execpted = gameFlowType == EGameFlowStageType.Lobby and MatchGameMode.TDMGameMode or MatchGameMode.WorldGameMode
  loginfo("[darc] execpted: ", execpted, matchMode.game_mode)
  if matchMode.game_mode ~= execpted and Server.AccountServer:IsInTeam() then
    Server.TeamServer:ExitTeam()
    Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
    Server.GameModeServer:SetMatchModes({})
  end
end

-- Original source @TeamModule.lua, lines 306-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnGameFlowChangeLeave]
TeamModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
  end
end

-- Original source @TeamModule.lua, lines 316-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:ConvenientAgreeInvite]
TeamModule.ConvenientAgreeInvite = function(self)
  if self.Field.GameTeamInviteViewModel then
    self.Field.GameTeamInviteViewModel:ConvenientAgreeInvite()
  end
end

-- Original source @TeamModule.lua, lines 322-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:ConvenientRejectInvite]
TeamModule.ConvenientRejectInvite = function(self)
  if self.Field.GameTeamInviteViewModel then
    self.Field.GameTeamInviteViewModel:ConvenientRejectInvite()
  end
end

-- Original source @TeamModule.lua, lines 328-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:ShouldResInvitation]
TeamModule.ShouldResInvitation = function(self)
  if self.Field.GameTeamInviteViewModel then
    return self.Field.GameTeamInviteViewModel:HaveOldestPendingReq()
  end
  return false
end

-- Original source @TeamModule.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:ShowMainPanel]
TeamModule.ShowMainPanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.TeamSystemMain)
end

-- Original source @TeamModule.lua, lines 340-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OpenInvitePanel]
TeamModule.OpenInvitePanel = function(self)
  return Module.Social:OpenInvitePanel()
end

-- Original source @TeamModule.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:CloseInvitePanel]
TeamModule.CloseInvitePanel = function(self)
  return TeamLogic.CloseInvitePanelProcess()
end

-- Original source @TeamModule.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:GetTeammateNameByUin]
TeamModule.GetTeammateNameByUin = function(self, playerUin)
  return TeamLogic.GetTeammateNameByUinProcess(playerUin)
end

-- Original source @TeamModule.lua, lines 353-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:_OnReceiveTeamInvite]
TeamModule.OnReceiveTeamInvite = function(self, info, fConfirmFunction, fRefuseFunction)
  local hasProcessedTeamInvite = false

  local function handleReceiveTeamInvite()
    if hasProcessedTeamInvite == true then
      return
    end
    hasProcessedTeamInvite = true
    local nick = ""
    local inviteType = "TeamInvite"
    if info.apply_player then
      nick = info.apply_player.nick_name
      inviteType = info.inviteType
    else
      nick = info.InviterNick
    end
    if WidgetUtil.IsGamepad() == true then
      logerror("Module.Team.Config.evtTeamForceCloseChat:Invoke")
      Module.Team.Config.evtTeamForceCloseChat:Invoke()
    end
    local btnList = {
      HeadButtonType.PlayerInformat,
      HeadButtonType.AddFriend,
      HeadButtonType.AddBlack
    }
    local isFriend = Server.FriendServer:CheckIsFriend(info.InviterID)
    if isFriend then
      table.removebyvalue(btnList, HeadButtonType.AddFriend)
    end
    Module.Social:ShowInviteMainWindow(Module.Team.Config.Loc.InviteFromNearby, nick, info, inviteType, fConfirmFunction, fRefuseFunction, Module.Team.Config.Loc.RejectInvite, Module.Team.Config.Loc.AcceptInvite, info.source, btnList)
  end

  if IsConsole() == false then
    handleReceiveTeamInvite()
  else
    local specialChannel = info.SpecialChannel
    if specialChannel == 1 then
      fConfirmFunction()
      return
    end
    if info.apply_player then
      Server.PlatformPrivilegeServer:CheckUserCommunicationPermissions(EPlatformUserPermissionType.CommunicateUsingText, false, info.apply_player.player_id, function(isAllowed)
        if isAllowed then
          handleReceiveTeamInvite()
        end
      end)
    else
      handleReceiveTeamInvite()
    end
  end
end

-- Original source @TeamModule.lua, lines 415-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:GetInviteTime]
TeamModule.GetInviteTime = function(self)
  return self.Field:GetInviteTime()
end

-- Original source @TeamModule.lua, lines 422-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:GetMatchTeammateState]
TeamModule.GetMatchTeammateState = function(self)
  if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
    return Server.TeamServer:GetAutoMatchTeamMates()
  else
    return self.Field:GetMatchTeammateState()
  end
end

-- Original source @TeamModule.lua, lines 432-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:SetUserMatchTeammateState]
TeamModule.SetUserMatchTeammateState = function(self, s)
  self.Field:SetMatchTeammateState(s)
end

-- Original source @TeamModule.lua, lines 437-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnDestroyModule]
TeamModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(TeamLogic.OnRelayConnected)
end

-- Original source @TeamModule.lua, lines 442-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:EnterBattlefield]
TeamModule.EnterBattlefield = function(self)
  TeamLogic.EnterBattlefield()
end

-- Original source @TeamModule.lua, lines 446-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:EnterSafeHouse]
TeamModule.EnterSafeHouse = function(self)
  loginfo("[TeamModule] EnterSafeHouse")
  TeamLogic.EnterSafeHouse()
end

-- Original source @TeamModule.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:EnterLobbyBHD]
TeamModule.EnterLobbyBHD = function(self)
  TeamLogic.EnterLobbyBHD()
end

-- Original source @TeamModule.lua, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:EnableFakeSession]
TeamModule.EnableFakeSession = function(self, enable)
  TeamLogic._consoleEnableFakeSession = enable
end

-- Original source @TeamModule.lua, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:FindSeat]
TeamModule.FindSeat = function(self, teammateID)
  return self.Field:FindSeat(teammateID)
end

-- Original source @TeamModule.lua, lines 463-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:GetTeamInfoBySeat]
TeamModule.GetTeamInfoBySeat = function(self, slot)
  return self.Field:GetTeamInfoBySeat(slot)
end

-- Original source @TeamModule.lua, lines 467-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:CreateTeam]
TeamModule.CreateTeam = function(self, createType, fCallbackIns)
  createType = createType or 1
  if TeamLogic.IsInMp() then
    local modeList = Module.BattlefieldEntry:GetSelectedModeList()
    local groupId = Module.BattlefieldEntry:GetGroupId()
    Server.TeamServer:CreateTeamWithModeList(modeList, groupId, nil, createType, fCallbackIns)
  else
    Server.TeamServer:CreateTeam({
      Server.GameModeServer:GetMatchMode()
    }, false, createType, fCallbackIns)
  end
end

-- Original source @TeamModule.lua, lines 478-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:JoinTeamFromMiniProgram]
TeamModule.JoinTeamFromMiniProgram = function(self, Url)
  local lastUrl = ""
  if VersionUtil.IsGameChannelSteam() and USteamService then
    local bGetCommandline = true
    bGetCommandline, lastUrl = USteamService:GetLaunchCommandLine(lastUrl)
  else
    lastUrl = Url or Module.DeepLink:GetLastDeepLinkUrl()
  end
  if lastUrl and lastUrl ~= "" then
    lastUrl = tostring(lastUrl)
    logerror("[v_dzhanshen] TeamModule:JoinTeamFromMiniProgram lastUrl=" .. tostring(lastUrl))
    local teamId
    teamId = self:ContinuousDecodeFromParams(tostring(lastUrl))
    if not teamId then
      local CommandLine = ""
      local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
      local Json = JsonFactory.createJson()
      local data = Json.decode(lastUrl)
      if data and table.istable(data) and data.game_data then
        CommandLine = data.game_data
        local result, resultValue = self:TryGetTeamIDFromUrlStr(CommandLine)
        if result then
          CommandLine = resultValue
        end
      end
      if tonumber(CommandLine) ~= nil then
        teamId = tonumber(CommandLine)
      end
    end
    if teamId and teamId ~= 0 then
      logerror("[v_dzhanshen] TeamModule:JoinTeamFromMiniProgram game_data teamId=" .. teamId)
      if Server.TeamServer:IsInTeam() and tostring(Server.TeamServer:GetTeamID()) ~= tostring(teamId) then
        local function fExitCallback()
          Server.TeamServer:ApplyJoinFromMiniProgram(teamId)
        end
        
        Server.TeamServer:ExitTeam(fExitCallback)
      else
        Server.TeamServer:ApplyJoinFromMiniProgram(teamId)
      end
      return true
    elseif VersionUtil.IsGameChannelSteam() then
      Module.Social:OnSteamGameJoinReceived(lastUrl)
    elseif teamId and teamId == 0 then
      logerror("[v_dzhanshen] TeamModule:JoinTeamFromMiniProgram teamId is nil")
      Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotJoinTeamByInvite)
    else
      logerror("[v_dzhanshen] TeamModule:JoinTeamFromMiniProgram teamId配置为空")
    end
  else
    logerror("[v_dzhanshen] TeamModule:JoinTeamFromMiniProgram lastUrl is nil")
  end
  return false
end

-- Original source @TeamModule.lua, lines 544-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnCreateTeam]
TeamModule.OnCreateTeam = function(self)
  Module.GCloudSDK:OnCreateOrJoinTeam()
end

-- Original source @TeamModule.lua, lines 551-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnAcceptInvitationFromTeamSession]
TeamModule.OnAcceptInvitationFromTeamSession = function(self, customJoinInfo, bWasSuccessful)
  if IsConsole() then
    TeamLogic.OnAcceptInvitationFromTeamSession(customJoinInfo, bWasSuccessful)
  end
end

-- Original source @TeamModule.lua, lines 558-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:CreatePlatformTeamSession]
TeamModule.CreatePlatformTeamSession = function(self)
  if IsConsole() then
    TeamLogic:CreatePlatformTeamSession()
  end
  Module.GCloudSDK:OnCreateOrJoinTeam()
end

-- Original source @TeamModule.lua, lines 567-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnGameTeamCreated]
TeamModule.OnGameTeamCreated = function(self)
  loginfo("TeamModule.OnGameTeamCreated")
  if IsXboxSeries() then
    self:CreatePlatformTeamSession()
  end
  logerror("TeamModule:OnGameTeamCreated Server.TeamServer:GetTeamNum()", Server.TeamServer:GetTeamNum(), "isinteam", Server.TeamServer:IsInTeam())
  if IsPS5Family() and Server.TeamServer:GetTeamNum() > 1 then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local identityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    identityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, true)
  end
end

-- Original source @TeamModule.lua, lines 582-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:_OnBattlefieldModesChanged]
TeamModule.OnBattlefieldModesChanged = function(self, modeList)
  loginfo("TeamModule:_OnBattlefieldModesChanged")
  if 0 < #modeList then
    loginfo("TeamModule:_OnBattlefieldModesChanged.RefreshFakeSession")
    TeamLogic:RefreshFakeSession()
  end
end

-- Original source @TeamModule.lua, lines 591-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:_OnMatchModeUpdated]
TeamModule.OnMatchModeUpdated = function(self, modeInfo)
  loginfo("TeamModule:_OnMatchModeUpdated")
  if modeInfo.map_id ~= 0 and modeInfo.game_mode == MatchGameMode.WorldGameMode then
    loginfo("TeamModule:_OnMatchModeUpdated.RefreshFakeSession")
    TeamLogic:RefreshFakeSession()
  end
end

-- Original source @TeamModule.lua, lines 601-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:JoinPlatformTeamSession]
TeamModule.JoinPlatformTeamSession = function(self)
  if IsConsole() then
    TeamLogic:JoinPlatformTeamSession()
  end
end

-- Original source @TeamModule.lua, lines 608-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:DestroyPlatformTeamSession]
TeamModule.DestroyPlatformTeamSession = function(self)
  if IsConsole() then
    TeamLogic:DestroyPlatformTeamSession()
  end
end

-- Original source @TeamModule.lua, lines 615-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:UpdatePlatformTeamSession]
TeamModule.UpdatePlatformTeamSession = function(self)
  if IsConsole() then
    TeamLogic.UpdatePlatformTeamSession()
  end
end

-- Original source @TeamModule.lua, lines 623-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:UpdatePlatformTeamSessionLeader]
TeamModule.UpdatePlatformTeamSessionLeader = function(self)
  if IsPS5Family() then
    TeamLogic.UpdatePlatformTeamSessionLeader()
  end
end

-- Original source @TeamModule.lua, lines 630-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:UpdatePlatformTeamSessionMaxMember]
TeamModule.UpdatePlatformTeamSessionMaxMember = function(self)
  if IsPS5Family() then
    TeamLogic.UpdatePlatformTeamSessionMaxMember()
    logerror("TeamModule:UpdatePlatformTeamSessionMaxMember Server.TeamServer:GetTeamNum()", Server.TeamServer:GetTeamNum())
    if Server.TeamServer:GetTeamNum() <= 1 then
      local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
      local identityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
      identityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, false)
    end
  end
end

-- Original source @TeamModule.lua, lines 644-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnPlatformSessionMemberChanged]
TeamModule.OnPlatformSessionMemberChanged = function(self, bJoined)
  if IsPS5Family() then
    TeamLogic.UpdatePlatformTeamSessionLeader()
  end
end

-- Original source @TeamModule.lua, lines 651-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnPlatformSessionLeadChanged]
TeamModule.OnPlatformSessionLeadChanged = function(self)
  if IsPS5Family() and DFMOnlineSessionManager and DFMOnlineSessionManager:IsTeamSessionLeader() then
    TeamLogic.UpdatePlatformTeamSession()
  end
end

-- Original source @TeamModule.lua, lines 662-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:SendTeamSessionInviteToUser]
TeamModule.SendTeamSessionInviteToUser = function(self, openId)
  if IsConsole() then
    TeamLogic.SendTeamSessionInviteToUser(openId)
  end
end

-- Original source @TeamModule.lua, lines 669-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:GetSessionID]
TeamModule.GetSessionID = function(self)
  return TeamLogic.GetSessionID()
end

-- Original source @TeamModule.lua, lines 674-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:GetNewMaxSessionMemebers]
TeamModule.GetNewMaxSessionMemebers = function(self)
  return TeamLogic.GetNewMaxSessionMemebers()
end

-- Original source @TeamModule.lua, lines 679-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:AddPlayerToSessionAccess]
TeamModule.AddPlayerToSessionAccess = function(self, playerId)
  return TeamLogic.AddPlayerToSessionAccess(playerId)
end

-- Original source @TeamModule.lua, lines 684-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:RemovePlayerToSessionAccess]
TeamModule.RemovePlayerToSessionAccess = function(self, playerId)
  return TeamLogic.RemovePlayerToSessionAccess(playerId)
end

-- Original source @TeamModule.lua, lines 690-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:CanTeamWithPlayerViaCrossPlayPermission]
TeamModule.CanTeamWithPlayerViaCrossPlayPermission = function(self, openId, fCallback)
  fCallback(true)
end

-- Original source @TeamModule.lua, lines 698-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:CanSendTeamMatchWitchCurrentTeamMembers]
TeamModule.CanSendTeamMatchWitchCurrentTeamMembers = function(self, fCallback)
  TeamLogic.CanSendTeamMatchWitchCurrentTeamMembers(fCallback)
end

-- Original source @TeamModule.lua, lines 706-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:SetSteamRichPresence]
TeamModule.SetSteamRichPresence = function(self, richKey, richValue)
  if USteamService then
    USteamService:SetRichPresence(richKey, richValue)
  end
end

-- Original source @TeamModule.lua, lines 713-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:SetSteamStatusRichPresence]
TeamModule.SetSteamStatusRichPresence = function(self)
  if USteamService then
    Server.AccountServer:GetPlayerId()
    USteamService:SetRichPresence("status", "")
  end
end

-- Original source @TeamModule.lua, lines 721-726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:SetSteamGroupSizeRichPresence]
TeamModule.SetSteamGroupSizeRichPresence = function(self)
  if USteamService then
    local MemberNum = Server.TeamServer:GetTeamMatesNum()
    USteamService:SetRichPresence("steam_player_group_size", tostring(MemberNum))
  end
end

-- Original source @TeamModule.lua, lines 729-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:SetSteamGroupRichPresence]
TeamModule.SetSteamGroupRichPresence = function(self)
  if USteamService then
    local TeamID = Server.TeamServer:GetTeamID()
    local MemberNum = Server.TeamServer:GetTeamMatesNum()
    USteamService:SetRichPresence("steam_player_group", tostring(TeamID))
    USteamService:SetRichPresence("steam_player_group_size", tostring(MemberNum))
  end
end

-- Original source @TeamModule.lua, lines 739-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:ClearSteamGroupRichPresence]
TeamModule.ClearSteamGroupRichPresence = function(self)
  if USteamService then
    USteamService:SetRichPresence("steam_player_group", "")
    USteamService:SetRichPresence("steam_player_group_size", "")
  end
end

-- Original source @TeamModule.lua, lines 747-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:SetSteamConnectRichPresence]
TeamModule.SetSteamConnectRichPresence = function(self)
  if USteamService then
    local TeamID = Server.TeamServer:GetTeamID()
    local PlayerID = Server.AccountServer:GetPlayerId()
    local PlayerName = Server.SDKInfoServer:GetUserName()
    local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    local Mode = "Other"
    if currentGameFlow == EGameFlowStageType.Lobby then
      Mode = "MP"
    elseif Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow) then
      Mode = "SOL"
    elseif currentGameFlow == EGameFlowStageType.LobbyBHD then
      Mode = "BHD"
    end
    if TeamID ~= 0 then
      Module.Team:SetSteamGroupRichPresence()
    else
      Module.Team:ClearSteamGroupRichPresence()
    end
    local ConnectString = "TeamID=" .. tostring(TeamID) .. ", PlayerId=" .. tostring(PlayerID) .. ", Mode=" .. tostring(Mode) .. ", PlayerName=" .. tostring(PlayerName)
    USteamService:SetRichPresence("connect", ConnectString)
    loginfo("[kirkxia]SteamConnectRichText:", ConnectString)
    Module.Social:SetSteamDisplayRichPresence()
  end
end

-- Original source @TeamModule.lua, lines 782-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnFaceCheck]
TeamModule.OnFaceCheck = function(self, url)
  logerror("[TeamModule] OnFaceCheck:", url)
  Module.GCloudSDK:ShowFaceWindow(url)
end

-- Original source @TeamModule.lua, lines 787-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnSecurityCheck]
TeamModule.OnSecurityCheck = function(self, url)
  logerror("[TeamModule] OnSecurityCheck:", url)
  Module.Safe:ShowAccountProtectionWindow(url)
end

-- Original source @TeamModule.lua, lines 792-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnCaptchaCheck]
TeamModule.OnCaptchaCheck = function(self)
  Module.CAPTCHA:ShowCAPTCHA(1)
end

-- Original source @TeamModule.lua, lines 796-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:HandleAutomationMatch]
TeamModule.HandleAutomationMatch = function(self, match_mode_id)
  loginfo("[TeamModule] HandleAutomationMatch match_mode_id:", match_mode_id)
  if match_mode_id then
    local matchModeDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
    local matchModeInfo = {}
    if matchModeDataConfig and matchModeDataConfig[match_mode_id] then
      local matchModeRow = matchModeDataConfig[match_mode_id]
      local groupIds = Server.GameModeServer:GetTDMGroupIdsByMatchId(match_mode_id)
      if matchModeRow then
        matchModeInfo.team_mode = matchModeRow.TeamMode
        matchModeInfo.map_id = matchModeRow.MapID
        matchModeInfo.game_rule = matchModeRow.GameRule
        matchModeInfo.raid_id = matchModeRow.RaidID
        matchModeInfo.sub_mode = matchModeRow.MatchSubMode
        matchModeInfo.match_mode_id = matchModeRow.MatchModeID
        matchModeInfo.game_mode = matchModeRow.GameMode
        matchModeInfo.add_member_type = 1
        matchModeInfo.equip_price = 0
        matchModeInfo.spawn_point = 0
        if groupIds and 0 < #groupIds then
          logerror("[TeamModule] HandleAutomationMatch groupIdsp[0]", groupIds[1])
          Server.TeamServer:SendPersonMatchingWithParams({matchModeInfo}, false, 0, groupIds[1])
        else
          logerror("[TeamModule] HandleAutomationMatch groupIdsp[0] e ", 0)
          Server.TeamServer:SendPersonMatchingWithParams({matchModeInfo}, false, 0, 0)
        end
      else
        logerror("[TeamModule] HandleAutomationMatch match_mode_id is not in MatchModeDataConfig, mode_info is nil")
      end
    else
      logerror("[TeamModule] HandleAutomationMatch match_mode_id is not in MatchModeDataConfig")
    end
  else
    logerror("[TeamModule] HandleAutomationMatch match_mode_id is nil")
  end
end

-- Original source @TeamModule.lua, lines 834-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:HandleAutomationMatchByRoom]
TeamModule.HandleAutomationMatchByRoom = function(self, match_mode_id)
  logerror("[TeamModule] HandleAutomationMatchByRoom match_mode_id:", match_mode_id)
  local roomName = "auto_match_test"
  local bIsPublic = true
  local pwd = "123456"
  local bAllowEdit = true
  local matchModeInfo = {}
  if match_mode_id then
    local matchModeDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
    logerror("[TeamModule] HandleAutomationMatchByRoom matchModeDataConfig:", matchModeDataConfig)
    if matchModeDataConfig and matchModeDataConfig[match_mode_id] then
      local matchModeRow = matchModeDataConfig[match_mode_id]
      local groupIds = Server.GameModeServer:GetTDMGroupIdsByMatchId(match_mode_id)
      if matchModeRow then
        matchModeInfo.team_mode = matchModeRow.TeamMode
        matchModeInfo.map_id = matchModeRow.MapID
        matchModeInfo.game_rule = matchModeRow.GameRule
        matchModeInfo.raid_id = matchModeRow.RaidID
        matchModeInfo.sub_mode = matchModeRow.MatchSubMode
        matchModeInfo.match_mode_id = matchModeRow.MatchModeID
        matchModeInfo.game_mode = matchModeRow.GameMode
        matchModeInfo.add_member_type = 1
        matchModeInfo.equip_price = 0
        matchModeInfo.spawn_point = 0
      end
    else
      logerror("[TeamModule] HandleAutomationMatchByRoom match_mode_id is not in MatchModeDataConfig")
    end
  end
  logerror("[TeamModule] HandleAutomationMatchByRoom matchModeInfo:", matchModeInfo)
  Server.RoomServer:ReqCreateRoom(roomName, bIsPublic, pwd, bAllowEdit, matchModeInfo, nil, nil, nil, function(res)
    logerror("[TeamModule] HandleAutomationMatchByRoom res.result: ", res.result)
    if res.result == 0 then
      Server.MatchServer:DoRoomBeginMatch()
    end
  end)
end

-- Original source @TeamModule.lua, lines 875-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnCSTeamIDIPInviteNtf]
TeamModule.OnCSTeamIDIPInviteNtf = function(self, ntf)
  TeamLogic.OnCSTeamIDIPInviteNtf(ntf)
end

-- Original source @TeamModule.lua, lines 880-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:OnTeamRollNotRegister]
TeamModule.OnTeamRollNotRegister = function(self, matchModeID, callBack)
  TeamLogic.OnTeamRollNotRegister(matchModeID, callBack)
end

-- Original source @TeamModule.lua, lines 884-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:ContinuousUrlDecode]
TeamModule.ContinuousUrlDecode = function(self, originUrl, maxAttempts)
  maxAttempts = setdefault(maxAttempts, 3)
  if type(originUrl) ~= "string" or originUrl == "" then
    return originUrl
  end
  local curUrl = originUrl
  local preUrl = ""
  for _ = 1, maxAttempts do
    preUrl = curUrl
    curUrl = string.urldecode(preUrl)
    if curUrl == preUrl then
      break
    end
  end
  return curUrl
end

-- Original source @TeamModule.lua, lines 908-922.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:TryGetTeamIDFromUrlStr]
TeamModule.TryGetTeamIDFromUrlStr = function(self, urlStr)
  if type(urlStr) == "string" and string.find(urlStr, "TeamID", 1, true) then
    local afterDecodeValue = self:ContinuousUrlDecode(urlStr)
    if type(afterDecodeValue) == "string" then
      local teamIdStr = afterDecodeValue:match("[?&]TeamID=(%d+)") or afterDecodeValue:match("^TeamID=(%d+)$")
      if teamIdStr then
        return true, tonumber(teamIdStr)
      end
    end
  end
  return false, nil
end

-- Original source @TeamModule.lua, lines 924-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamModule][string:ContinuousDecodeFromParams]
TeamModule.ContinuousDecodeFromParams = function(self, lastUrlStr)
  local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
  local Json = JsonFactory.createJson()
  local outer = Json.decode(lastUrlStr)
  if type(outer) ~= "table" then
    return nil
  end
  if type(outer.params) ~= "string" or outer.params == "" then
    return nil
  end
  local params = Json.decode(outer.params)
  if type(params) ~= "table" then
    return nil
  end
  for _, v in pairs(params) do
    local result, resultValue = self:TryGetTeamIDFromUrlStr(v)
    if result then
      return resultValue
    end
  end
  return nil
end

return TeamModule
