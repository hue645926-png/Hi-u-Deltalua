-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TeamModule.TeamLogic
-- Debug sources: @TeamLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeamLogic = {}

-- Original source @TeamLogic.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:OpenInvitePanelProcess]
TeamLogic.OpenInvitePanelProcess = function()
  local function fOnLoadfFin(uiIns)
    Module.Team.Field:SetInvitePanel(uiIns)
  end

  Module.Social:OpenInvitePanel(fOnLoadfFin)
end

-- Original source @TeamLogic.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:CloseInvitePanelProcess]
TeamLogic.CloseInvitePanelProcess = function()
  if Module.Team.Field:GetInvitePanel() then
    Facade.UIManager:CloseUI(Module.Team.Field:GetInvitePanel())
    Module.Team.Field:SetInvitePanel(nil)
  end
end

-- Original source @TeamLogic.lua, lines 39-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:GetTeammateNameByUinProcess]
TeamLogic.GetTeammateNameByUinProcess = function(playerUin)
  local str = Module.Team.Config.Loc.TeamMateDefaultName
  local pc = Facade.GameFlowManager:GetPlayerController()
  if not pc then
    return str
  end
  local playerState = pc.PlayerState
  if not playerState then
    return str
  end
  playerMemberList = ULuaExtension.Ext_ATeamInfo_GatherAllMembers(playerState, playerMemberList)
  for _, memberInfo in pairs(playerMemberList) do
    if memberInfo.PlayerUin == playerUin and memberInfo.PS then
      str = memberInfo.PS:GetPlayerName()
      return str
    end
  end
  return str
end

-- Original source @TeamLogic.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:CanSendInviteToPrepare]
TeamLogic.CanSendInviteToPrepare = function()
  return TimeUtil.GetCurrentTime() - Module.Team.Field.inviteTime > Module.Team.Config.teamInviteToPrepareCD
end

-- Original source @TeamLogic.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:SendInviteToPrepare]
TeamLogic.SendInviteToPrepare = function()
  Module.Team.Field:SetInviteTime()
  Server.TeamServer:SendTeamNotifyPrepareTReqToAll()
end

-- Original source @TeamLogic.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:OnRelayConnected]
TeamLogic.OnRelayConnected = function(resultInfo)
  loginfo("TeamLogic.OnRelayConnected")
end

-- Original source @TeamLogic.lua, lines 77-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:EnterBattlefield]
TeamLogic.EnterBattlefield = function()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckIsInFrontEnd(curGameFlow) then
    logwarning("TeamLogic.EnterBattlefield InGame Return!")
    return
  end
  if curGameFlow == EGameFlowStageType.LobbyBHD then
    Module.Team.Config.flowEvtEnterBattleField:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
  else
    Module.Team.Config.flowEvtEnterBattleField:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_BattlefieldHall)
  end
end

-- Original source @TeamLogic.lua, lines 91-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:EnterSafeHouse]
TeamLogic.EnterSafeHouse = function()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckIsInFrontEnd(curGameFlow) then
    logwarning("TeamLogic.EnterBattlefield InGame Return!")
    return
  end
  if curGameFlow == EGameFlowStageType.LobbyBHD then
    Module.Team.Config.flowEvtEnterSafeHouse:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
  else
    Module.Team.Config.flowEvtEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
  end
end

-- Original source @TeamLogic.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:EnterLobbyBHD]
TeamLogic.EnterLobbyBHD = function()
  Module.Team.Config.flowEvtToEnterLobbyBHD:Invoke("", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
end

-- Original source @TeamLogic.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:IsInMp]
TeamLogic.IsInMp = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
end

-- Original source @TeamLogic.lua, lines 119-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:OnAcceptInvitationFromTeamSession]
TeamLogic.OnAcceptInvitationFromTeamSession = function(customJoinInfo, bWasSuccessful)
  loginfo("TeamLogic.OnAcceptInvitationFromTeamSession")
  if bWasSuccessful == false then
    return
  end
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local isplayerinGame = Server.AccountServer:IsPlayerInGame()
  local ismatching = Server.MatchServer:GetIsMatching()
  local iswaitForgotoGame = Server.MatchServer:GetIsWaitForGotoGame()
  local ispickherostage = Server.AccountServer:IsInPickHeroStage()
  local iswaitDS = Server.AccountServer:GetPlayerState() & GlobalPlayerStateEnums.EPlayerState_WaitDS ~= 0
  logerror("Server.AccountServer:GetPlayerState()", Server.AccountServer:GetPlayerState())
  logerror("TeamLogic.OnAcceptInvitationFromTeamSession isplayerinGame", isplayerinGame, "ismatching", ismatching, "iswaitForgotoGame", iswaitForgotoGame, "ispickherostage", ispickherostage, "iswaitDS", iswaitDS, "currentGameFlow", currentGameFlow)
  if isplayerinGame or ismatching or iswaitForgotoGame or ispickherostage or iswaitDS or currentGameFlow == EGameFlowStageType.GameSettlement or currentGameFlow == EGameFlowStageType.LobbyToGame then
    if IsPS5Family() or IsXboxSeries() then
      if Server.AccountServer:IsPlayerInGame() or currentGameFlow == EGameFlowStageType.GameSettlement then
        Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptInSession, 5)
      else
        Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptWhenMatchingTip)
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptWhenMatchingTip)
    end
    return
  end
  loginfo("TeamLogic.OnAcceptInvitationFromTeamSession customJoinInfo", customJoinInfo)
  local outBytes = UDFMOnlineSessionManager.DecompressCustomInfoBinaryToBytes(customJoinInfo)
  if not outBytes or 0 >= (outBytes.Num and outBytes:Num() or #outBytes) then
    logerror("TeamLogic.OnAcceptInvitationFromTeamSession DecompressCustomInfoBinary failed")
    return
  end
  local reqBuffer = StringUtil.ByteArrayToString(outBytes)
  local decoder = PbDecoder(reqBuffer)
  local decodedReq = LogAnalysisTool.DeserializeCSPlatformSessionConnectionNtf(decoder)
  local teamId = decodedReq.TeamID
  local localTeamId = Server.TeamServer:GetTeamID()
  logerror("TeamLogic.OnAcceptInvitationFromTeamSession localTeamId", localTeamId, "teamId", teamId)
  if localTeamId ~= 0 and localTeamId == teamId then
    logerror("TeamLogic.OnAcceptInvitationFromTeamSession localTeamId is equal to teamId, skip")
    Module.CommonTips:ShowSimpleTip(ServerTipCode.AlreadyInTeam)
    return
  end
  local inviterId = 0
  local fakeSession = decodedReq.IsFakeSession and 1 or 0
  if decodedReq.IsFakeSession then
    inviterId = decodedReq.InviterId
    local inviterCapitalId = Server.TeamServer:GetCapitalID()
    loginfo("TeamLogic.OnAcceptInvitationFromTeamSession decoded request from buffer, inviterCapitalId", inviterCapitalId, "inviterId", inviterId)
    if inviterCapitalId ~= 0 and inviterCapitalId == inviterId then
      logerror("TeamLogic.OnAcceptInvitationFromTeamSession inviterCapitalId is equal to inviterId, skip")
      Module.CommonTips:ShowSimpleTip(ServerTipCode.AlreadyInTeam)
      return
    end
  else
    loginfo("TeamLogic.OnAcceptInvitationFromTeamSession skip decode request")
    inviterId = decodedReq.InviterId
  end
  local inviterName = decodedReq.PlayerName
  if not Server.GuideServer:IsNewPlayerMatchFinished() then
    loginfo("TeamLogic.OnAcceptInvitationFromTeamSession player has not finished SOL tutorial, reject invite")
    Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptDuringSolTutorial)
    if inviterId ~= 0 then
      Server.TeamServer:Response2InviteReq(ULuautils.GetUInt64StrToInt64(teamId), inviterId, false, "", 0)
    end
    return
  end

  local function CheckInviterStateAndApplyJoin()
    local batchGetInfoReq = pb.CSStateBatchGetInfoReq:New()
    batchGetInfoReq.player_id = {inviterId}
    batchGetInfoReq:Request(function(res)
      if res.result == 0 and res.player_info and 0 < #res.player_info then
        local inviterInfo = res.player_info[1]
        local inviterState = inviterInfo.state
        local inviterTeamId = inviterInfo.team_id
        loginfo("TeamLogic.OnAcceptInvitationFromTeamSession inviter state:", inviterState, "inviter team_id:", inviterTeamId, "expected teamId:", teamId)
        if fakeSession ~= 1 then
          local expectedTeamId = ULuautils.GetUInt64StrToInt64(teamId)
          if inviterTeamId == nil or inviterTeamId == 0 or inviterTeamId ~= expectedTeamId then
            logwarning("TeamLogic.OnAcceptInvitationFromTeamSession inviter is no longer in the expected team, team may have been dismissed")
            LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamOwnerDismiss)
            return
          end
        end
        if inviterState & GlobalPlayerStateEnums.EPlayerState_InMatch ~= 0 then
          loginfo("TeamLogic.OnAcceptInvitationFromTeamSession inviter is in game")
          Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptInSession)
          return
        end
        if inviterState & GlobalPlayerStateEnums.EPlayerState_Matching ~= 0 then
          loginfo("TeamLogic.OnAcceptInvitationFromTeamSession inviter is matching")
          Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptWhenMatchingTip)
          return
        end
        if inviterState & GlobalPlayerStateEnums.EPlayerState_PickHeroStage ~= 0 then
          loginfo("TeamLogic.OnAcceptInvitationFromTeamSession inviter is in pick hero stage")
          Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptWhenMatchingTip)
          return
        end
        if inviterState & GlobalPlayerStateEnums.EPlayerState_WaitDS ~= 0 then
          loginfo("TeamLogic.OnAcceptInvitationFromTeamSession inviter is waiting DS")
          Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CannotAcceptWhenMatchingTip)
          return
        end
      end
      loginfo("ApplyJoinByPlatformInvite teamId", teamId, "inviterId", inviterId, "inviterName", inviterName, "fakeSession", fakeSession)
      isInviteFromPlatform = true
      Server.TeamServer:ApplyJoinByPlatformInvite(ULuautils.GetUInt64StrToInt64(teamId), inviterId, inviterName, fakeSession, decodedReq, TeamInviteSource.FromAll)
    end, {bEnableHighFrequency = true})
  end

  CheckInviterStateAndApplyJoin()
end

-- Original source @TeamLogic.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:OnJoinTeamSessionComplete]
TeamLogic.OnJoinTeamSessionComplete = function(bWasSuccessful)
  return
end

-- Original source @TeamLogic.lua, lines 273-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:ActivateFakeSession]
TeamLogic.ActivateFakeSession = function(self)
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow) and currentGameFlow ~= EGameFlowStageType.Lobby then
    return false
  end
  logerror("TeamLogic:ActivateFakeSession Server.TeamServer:GetTeamID()", Server.TeamServer:GetTeamID(), "Server.TeamServer:GetTeamNum()", Server.TeamServer:GetTeamNum())
  if Server.TeamServer:GetTeamID() ~= 0 or Server.TeamServer:GetTeamNum() > 1 then
    loginfo("TeamLogic: New session is already created, ActivateFakeSession will be skipped.")
    return false
  end
  loginfo("TeamLogic.ActivateFakeSession", currentGameFlow)
  if self._consoleEnableFakeSession ~= true and DFMOnlineSessionManager then
    local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo(true)
    if customSessionInfo ~= nil then
      loginfo("TeamLogic.ActivateFakeSession.CreateTeamSession")
      self._consoleEnableFakeSession = true
      local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
      DFMOnlineSessionManager:CreateTeamSession(EPlatformSessionRestriction.Public, maxPlayersNum, ULuautils.GetUInt64String(0), customSessionInfo)
      return true
    end
  end
  return false
end

-- Original source @TeamLogic.lua, lines 306-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:RefreshFakeSession]
TeamLogic.RefreshFakeSession = function(self)
  loginfo("TeamLogic.RefreshFakeSession")
  if self._consoleEnableFakeSession ~= true then
    loginfo("TeamLogic.RefreshFakeSession.ActivateFakeSession")
    self:ActivateFakeSession()
    return
  end
  if Server.TeamServer:GetTeamID() ~= 0 or Server.TeamServer:GetTeamNum() > 1 then
    loginfo("TeamLogic: New session is already created, RefreshFakeSession will be skipped.")
    return
  end
  if DFMOnlineSessionManager then
    local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo(true)
    if customSessionInfo ~= nil then
      loginfo("TeamLogic.RefreshFakeSession.CreateTeamSession")
      local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
      DFMOnlineSessionManager:CreateTeamSession(EPlatformSessionRestriction.Public, maxPlayersNum, ULuautils.GetUInt64String(0), customSessionInfo)
    end
  end
end

-- Original source @TeamLogic.lua, lines 331-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:DeactivateFakeSession]
TeamLogic.DeactivateFakeSession = function(self)
  loginfo("TeamLogic.DeactivateFakeSession")
  if self._consoleEnableFakeSession == true then
    self._consoleEnableFakeSession = false
    if Server.TeamServer:GetTeamID() ~= 0 or Server.TeamServer:GetTeamNum() > 1 then
      loginfo("TeamLogic: New session is already created, destroy will be skipped.")
      return
    end
    loginfo("TeamLogic.DestroyTeamSession.DestroyTeamSession")
    if DFMOnlineSessionManager then
      DFMOnlineSessionManager:DestroyTeamSession()
    end
  end
end

-- Original source @TeamLogic.lua, lines 349-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:CreatePlatformTeamSessionInfo]
TeamLogic.CreatePlatformTeamSessionInfo = function(enableFakeSession, excludeRequestData)
  loginfo("TeamLogic.CreatePlatformTeamSessionInfo")
  local req = pb.CSPlatformSessionConnectionNtf:New()
  local teamInfos = Server.TeamServer:GetTeamInfos()
  local playerName = Server.RoleInfoServer.nickName or ""
  local members = {}
  for _, memberInfo in pairs(teamInfos.Members) do
    members[memberInfo.PlayerName] = memberInfo.PlayerID
    if memberInfo.PlayerID == Server.AccountServer:GetPlayerId() then
      playerName = memberInfo.PlayerName
    end
  end
  local fakeSession = 0
  if enableFakeSession == true then
    loginfo("TeamLogic.CreatePlatformTeamFakeSession")
    fakeSession = 1
  end
  if IsXboxSeries() then
    req.TeamID = teamInfos.TeamID
    req.PlayerName = playerName
    req.CapitalID = teamInfos.CapitalID
    local membersArr = {}
    for name, pid in pairs(members) do
      table.insert(membersArr, {key = name, value = pid})
    end
  elseif IsPS5Family() then
    req.TeamID = ULuautils.GetUInt64String(teamInfos.TeamID)
    req.PlayerName = playerName
  end
  if Module.Team:IsInBattleField() then
    local matchModes = Module.BattlefieldEntry:GetSelectedModeList()
    local groupId = Module.BattlefieldEntry:GetGroupId()
    req.GroupID = setdefault(groupId, 1)
    req.Modes = setdefault(matchModes, {})
    if enableFakeSession == true and #req.Modes == 0 then
      logwarning("TeamLogic.CreatePlatformTeamSessionInfo CSTeamCreateForLeaderAndJoinReq Battlefield match modes is empty")
      return nil
    end
  else
    local matchMode = Server.GameModeServer:GetMatchMode()
    local matchModes = {matchMode}
    req.Modes = setdefault(matchModes, {})
  end
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req.IsRankedMatch = Server.TeamServer._bEnableRankMatch
  req.AddMemberType = Server.TeamServer.bIsAutoMatchTeamMates and 1 or 0
  req.create_token = Server.RoleInfoServer:GetRegisterTime()
  req.InviterId = Server.AccountServer:GetPlayerId()
  req.IsFakeSession = 0 < fakeSession
  if excludeRequestData == true then
    req.InviterId = Server.AccountServer:GetPlayerId()
    req.Modes = {}
  end
  local encoder = PbEncoder()
  LogAnalysisTool.SerializeCSPlatformSessionConnectionNtf(req, encoder)
  local reqBuffer = encoder:encode()
  if DFMOnlineSessionManager then
    local bytes = StringUtil.ToByteArray(reqBuffer)
    local compressedStr = UDFMOnlineSessionManager.CompressCustomInfoBinary(bytes)
    loginfo("TeamLogic.CreatePlatformTeamSessionInfo compressedStr:", compressedStr)
    return compressedStr
  end
  return reqBuffer
end

-- Original source @TeamLogic.lua, lines 446-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:CreatePlatformTeamSession]
TeamLogic.CreatePlatformTeamSession = function(self, platformSessionRestriction)
  self._consoleEnableFakeSession = false
  local restriction = platformSessionRestriction or EPlatformSessionRestriction.Public
  loginfo("TeamLogic.CreatePlatformTeamSession")
  if IsXboxSeries() then
    if DFMOnlineSessionManager and Server.TeamServer:IsInTeam() then
      local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo()
      local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
      DFMOnlineSessionManager:CreateTeamSession(restriction, maxPlayersNum, ULuautils.GetUInt64String(Server.TeamServer:GetTeamInfos().TeamID), customSessionInfo)
    end
  elseif IsPS5Family() and DFMOnlineSessionManager then
    local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo()
    local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
    DFMOnlineSessionManager:CreateTeamSession(restriction, maxPlayersNum, ULuautils.GetUInt64String(Server.TeamServer:GetTeamInfos().TeamID), customSessionInfo)
  end
end

-- Original source @TeamLogic.lua, lines 469-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:JoinPlatformTeamSession]
TeamLogic.JoinPlatformTeamSession = function(self)
  loginfo("TeamLogic.JoinPlatformTeamSession")
  self._consoleEnableFakeSession = false
  if DFMOnlineSessionManager then
    local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo(false, true)
    local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
    if IsXboxSeries() then
      DFMOnlineSessionManager:JoinTeamSession(EPlatformSessionRestriction.Public, maxPlayersNum, ULuautils.GetUInt64String(Server.TeamServer:GetTeamInfos().TeamID), customSessionInfo)
    end
    if IsPS5Family() then
      if isInviteFromPlatform == true then
        DFMOnlineSessionManager:JoinTeamSession(EPlatformSessionRestriction.Public, maxPlayersNum, ULuautils.GetUInt64String(Server.TeamServer:GetTeamInfos().TeamID), customSessionInfo)
      else
        local teamInfo = Server.TeamServer:GetTeamInfos()
        local sessionId = teamInfo.Session
        local restriction = EPlatformSessionRestriction.Public
        loginfo("TeamLogic.JoinPlatformTeamSession sessionId", sessionId)
        if sessionId and sessionId ~= "" then
          DFMOnlineSessionManager:JoinTeamSession(restriction, maxPlayersNum, sessionId, customSessionInfo)
        else
          Module.Social:ProcessPlatformSession(restriction)
        end
      end
      isInviteFromPlatform = false
    end
  end
end

-- Original source @TeamLogic.lua, lines 501-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:DestroyPlatformTeamSession]
TeamLogic.DestroyPlatformTeamSession = function(self)
  loginfo("TeamLogic.DestroyPlatformTeamSession")
  if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
    return
  end
  loginfo("TeamLogic.DestroyPlatformTeamSession.TryActivateFakeSession")
  if TeamLogic:ActivateFakeSession() == true then
    return
  end
  if DFMOnlineSessionManager then
    DFMOnlineSessionManager:DestroyTeamSession()
  end
end

-- Original source @TeamLogic.lua, lines 520-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:UpdatePlatformTeamSession]
TeamLogic.UpdatePlatformTeamSession = function()
  loginfo("TeamLogic.UpdatePlatformTeamSession")
  if DFMOnlineSessionManager and Server.TeamServer:IsInTeam() then
    local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo()
    local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
    DFMOnlineSessionManager:UpdateTeamSession(EPlatformSessionRestriction.Public, maxPlayersNum, ULuautils.GetUInt64String(Server.TeamServer:GetTeamInfos().TeamID), customSessionInfo, EPlatformSessionUpdateType.Default)
  end
end

-- Original source @TeamLogic.lua, lines 530-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:UpdatePlatformTeamSessionLeader]
TeamLogic.UpdatePlatformTeamSessionLeader = function()
  loginfo("TeamLogic.UpdatePlatformTeamSessionLeader")
  if DFMOnlineSessionManager and Server.TeamServer:IsInTeam() then
    local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
      local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo()
      
      local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
      queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
      if queryRes.bHasUID then
        DFMOnlineSessionManager:UpdateTeamSession(EPlatformSessionRestriction.Public, maxPlayersNum, ULuautils.GetUInt64String(queryRes.UID), customSessionInfo, EPlatformSessionUpdateType.Leader)
      end
    end
    
    local openId = Server.TeamServer:GetTeamInfos().CapitalID
    Server.SocialServer:ReqQueryUID(ULuautils.GetUInt64String(openId), OnReqQueryRes)
  end
end

-- Original source @TeamLogic.lua, lines 547-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:UpdatePlatformTeamSessionMaxMember]
TeamLogic.UpdatePlatformTeamSessionMaxMember = function()
  loginfo("TeamLogic.UpdatePlatformTeamSessionMaxMember")
  if DFMOnlineSessionManager and Server.TeamServer:IsInTeam() then
    local customSessionInfo = TeamLogic.CreatePlatformTeamSessionInfo()
    local maxPlayersNum = TeamLogic.GetNewMaxSessionMemebers()
    DFMOnlineSessionManager:UpdateTeamSession(EPlatformSessionRestriction.Public, maxPlayersNum, ULuautils.GetUInt64String(Server.TeamServer:GetTeamInfos().TeamID), customSessionInfo, EPlatformSessionUpdateType.MaxMember)
  end
end

-- Original source @TeamLogic.lua, lines 559-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:SendTeamSessionInviteToUser]
TeamLogic.SendTeamSessionInviteToUser = function(openId)
  loginfo("TeamLogic.SendTeamSessionInviteToUser")
  if DFMOnlineSessionManager then
    local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
      queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
      
      if queryRes.bHasUID then
        DFMOnlineSessionManager:SendTeamSessionInviteToUser(queryRes.UID)
      end
    end
    
    Server.SocialServer:ReqQueryUID(ULuautils.GetUInt64String(openId), OnReqQueryRes)
  end
end

-- Original source @TeamLogic.lua, lines 573-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:GetSessionID]
TeamLogic.GetSessionID = function()
  loginfo("TeamLogic.GetSessionID")
  local sessionId = ""
  if DFMOnlineSessionManager then
    sessionId = DFMOnlineSessionManager:GetSessionID()
  end
  return sessionId
end

-- Original source @TeamLogic.lua, lines 582-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:GetNewMaxSessionMemebers]
TeamLogic.GetNewMaxSessionMemebers = function()
  loginfo("TeamLogic.GetNewMaxSessionMemebers")
  local maxPlayersNum = Module.Team:IsInBattleField() and 4 or 3
  if IsPS5Family() and Server.AccountServer:IsInTeam() then
    local myInfo = Server.TeamServer:GetMyInfo()
    if myInfo and myInfo.PlayerSimpleInfo then
      local currentPlat = myInfo.PlayerSimpleInfo.plat
      local teamMembers = Server.TeamServer:GetMembers()
      for _, memberInfo in pairs(teamMembers) do
        if memberInfo.PlayerSimpleInfo and memberInfo.PlayerSimpleInfo.plat ~= currentPlat then
          maxPlayersNum = maxPlayersNum - 1
        end
      end
    end
  end
  return maxPlayersNum
end

-- Original source @TeamLogic.lua, lines 600-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:AddPlayerToSessionAccess]
TeamLogic.AddPlayerToSessionAccess = function(playerId)
  loginfo("TeamLogic.AddPlayerToSessionAccess")
  if DFMOnlineSessionManager then
    local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
      queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
      
      if queryRes.bHasUID then
        DFMOnlineSessionManager:AddTeamSessionAccess(queryRes.UID)
      end
    end
    
    Server.SocialServer:ReqQueryUID(ULuautils.GetUInt64String(playerId), OnReqQueryRes)
  end
end

-- Original source @TeamLogic.lua, lines 613-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:RemovePlayerToSessionAccess]
TeamLogic.RemovePlayerToSessionAccess = function(playerId)
  loginfo("TeamLogic.RemovePlayerToSessionAccess")
  if DFMOnlineSessionManager then
    local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
      queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
      
      if queryRes.bHasUID then
        DFMOnlineSessionManager:RemoveTeamSessionAccess(queryRes.UID)
      end
    end
    
    Server.SocialServer:ReqQueryUID(ULuautils.GetUInt64String(playerId), OnReqQueryRes)
  end
end

-- Original source @TeamLogic.lua, lines 628-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:CanTeamWithPlayerViaCrossPlayPermission]
TeamLogic.CanTeamWithPlayerViaCrossPlayPermission = function(targetPlayerId, fCallback)
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.player_id = targetPlayerId
  req.client_flag = 0
  req:Request(function(res)
    if res.result == 0 then
      local targetPlayerPlatId = res.plat_id
      if targetPlayerPlatId == PlatIDType.Plat_PC then
        if Server.AccountServer:GetPlatIdType() == PlatIDType.Plat_PC then
          fCallback(true)
        else
          fCallback(Server.RoleInfoServer:IsCrossPlayWithPC())
        end
        return
      elseif Server.AccountServer:GetPlatIdType() == PlatIDType.Plat_PC then
        fCallback(res.cross_plat_play_type == EPlatformCrossPlayType.Enabled_WithPC)
        return
      end
      if res.plat_id ~= Server.AccountServer:GetPlatIdType() then
        if Server.RoleInfoServer:IsCrossPlayDisabled() or res.cross_plat_play_type == EPlatformCrossPlayType.Disabled then
          fCallback(false)
        else
          fCallback(true)
        end
      else
        fCallback(true)
      end
    else
      fCallback(true)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @TeamLogic.lua, lines 667-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:CanSendTeamMatchWitchCurrentTeamMembers]
TeamLogic.CanSendTeamMatchWitchCurrentTeamMembers = function(fCallback)
  if not Server.TeamServer:IsInTeam() or not Server.TeamServer:HasOtherMembers() then
    fCallback(true)
    return
  end
  local checkMemberNum = Server.TeamServer:GetTeamNum() - 1
  local canSendTeamMatch = true
  local inconsistentMembers = {}
  for _, memberInfo in pairs(Server.TeamServer:GetMembers()) do
    local memberOpenId = memberInfo.PlayerSimpleInfo.player_id
    if memberOpenId and memberOpenId ~= Server.AccountServer:GetPlayerId() then
      TeamLogic.CanTeamWithPlayerViaCrossPlayPermission(memberOpenId, function(res)
        checkMemberNum = checkMemberNum - 1
        if not res then
          canSendTeamMatch = false
          table.insert(inconsistentMembers, memberOpenId)
          loginfo("TeamLogic.CanSendTeamMatchWitchCurrentTeamMembers can not team with:", memberOpenId)
        end
        if checkMemberNum <= 0 then
          if not canSendTeamMatch then
            local tips = ""
            for k, v in pairs(inconsistentMembers) do
              local inconsistentMember = Server.TeamServer:FindMember(v)
              if inconsistentMember then
                tips = tips .. inconsistentMember.PlayerName
                if k ~= #inconsistentMembers then
                  tips = tips .. ","
                end
              end
            end
            Module.CommonTips:ShowSimpleTip(string.format(Module.Match.Config.Loc.CrossPlayRestrictionPreventMatch, tips))
          end
          fCallback(canSendTeamMatch)
        end
      end)
    end
  end
end

-- Original source @TeamLogic.lua, lines 710-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:OnCSTeamIDIPInviteNtf]
TeamLogic.OnCSTeamIDIPInviteNtf = function(ntf)
  local matchModes, matchID, mode
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    matchModes = Module.BattlefieldEntry:GetSelectedModeList()
    mode = matchModes and matchModes[1]
    matchID = mode and mode.match_mode_id
  else
    matchModes = Server.GameModeServer:GetMatchModes()
    matchID = Server.GameModeServer:GetMatchId()
    mode = Server.GameModeServer:GetMatchMode()
  end

  local function onTeamReady()
    Server.TeamServer:IDIPTeamInviteReq(matchID, ntf.invitee_id, mode)
  end

  local teamID = Server.TeamServer:GetTeamID()
  if teamID == 0 then
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      Server.TeamServer:CreateTeamWithModeList(matchModes, Module.BattlefieldEntry:GetGroupId(), nil, 1, onTeamReady)
    else
      Server.TeamServer:CreateTeam(matchModes, nil, nil, onTeamReady)
    end
  else
    onTeamReady()
  end
end

-- Original source @TeamLogic.lua, lines 741-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamLogic][string:OnTeamRollNotRegister]
TeamLogic.OnTeamRollNotRegister = function(matchModeID, callBack)
  if Server.LobbySOLChallengeServer:IsRegistering() then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.SOLChallengeRegistering)
    return
  end
  local ticketItemId = Server.LobbySOLChallengeServer:GetTicketItemId()
  local collectionItem = Server.CollectionServer:GetCollectionItemById(ticketItemId)
  local mapName = matchModeID and Module.GameMode:GetShortMapNameByMatchModeId(matchModeID) or Module.Team.Config.Loc.LobbySOLChallenge
  Module.CommonTips:ShowConfirmWindow(StringUtil.Key2StrFormat(Module.Team.Config.Loc.TeamRollNotRegisterTip, {
    mapName = mapName,
    itemName = ItemConfigTool.GetItemName(ticketItemId),
    itemNum = 1
  }), function()
    if collectionItem and collectionItem.num and collectionItem.num > 0 then
      Server.LobbySOLChallengeServer:SendRegisterReq(callBack)
    else
      local ticketPriceInfo = Server.LobbySOLChallengeServer:GetTicketPriceInfo()
      if not ticketPriceInfo then
        logerror("TeamLogic.OnTeamRollNotRegister:ticketPriceInfo is nil")
        return
      end
      local sandBoxMapPurchasePopWindowHandler
      sandBoxMapPurchasePopWindowHandler = Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapPurchasePopWindow, nil, nil, ticketPriceInfo, function(currencyID)
        Server.LobbySOLChallengeServer:SendPurchaseTicketItemReq(function()
          if sandBoxMapPurchasePopWindowHandler then
            Facade.UIManager:CloseUIByHandle(sandBoxMapPurchasePopWindowHandler)
            sandBoxMapPurchasePopWindowHandler = nil
          end
          Server.LobbySOLChallengeServer:SendRegisterReq(callBack)
        end, currencyID)
      end)
    end
  end)
end

return TeamLogic
