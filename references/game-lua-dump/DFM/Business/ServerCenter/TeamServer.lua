-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.TeamServer
-- Debug sources: @TeamServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeamServer = {}

-- Original source @TeamServer.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamApplyJoinNtf].<upvalue:log>
TeamServer.OnCSTeamApplyJoinNtf = function(...)
  print("", "[TeamServer]", ...)
end

-- Original source @TeamServer.lua, lines 44-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamMemberChangeNtf].<upvalue:changeTypetoString>
TeamServer.OnCSTeamMemberChangeNtf = function(changeType)
  for k, v in pairs(TeamChangeType) do
    if v == changeType then
      return k
    end
  end
  return "others"
end

-- Original source @TeamServer.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamId]
TeamServer.GetTeamId = function(self)
  return self.teamInfos.TeamID
end

-- Original source @TeamServer.lua, lines 57-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:Ctor]
TeamServer.Ctor = function(self)
  self.Loc = {
    TeammateCantStart = NSLOCTEXT("ServerTipCode", "Lua_TeammateCantStart", "%s未准备，无法开始游戏"),
    TeammateValueLack = NSLOCTEXT("ServerTipCode", "Lua_TeammateValueLack", "%s的配装价值不满足地图要求"),
    TeammateNotAllowedProp = NSLOCTEXT("ServerTipCode", "Lua_TeammateNotAllowedProp", "%s携带了不可入局道具"),
    TeammatePackQuestMiss = NSLOCTEXT("ServerTipCode", "Lua_TeammatePackQuestMiss", "队伍中没有可用地图"),
    SeparateSymbol = NSLOCTEXT("ServerTipCode", "Lua_SeparateSymbol", "、")
  }
  self.bIsInvited = false
  self.matchingCountTime = 0
  self.matchingInterval = 1
  self.RefuseMsg = ""
  self.bIsAutoMatchTeamMates = true
  self.UseSeamlessTravel = false
  self._invitePlayerID = {}
  self._bEnableRankMatch = true
  self._bEnableMPRankMatch = true
  self._bEnableSOLRankMatch = true
  self._inviterPlayerInfo = {}
  self._inviteePlayerInfo = {}
  self:ResetTeamInfos()
  self:InitHandlers()
  self:InitEvents()
end

-- Original source @TeamServer.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnInitServer]
TeamServer.OnInitServer = function(self)
  self:AddListeners()
end

-- Original source @TeamServer.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnDestroyServer]
TeamServer.OnDestroyServer = function(self)
  self:RmListeners()
  Timer.CancelDelay(self._isSendingPersonMatchingDelayHandle)
  Timer.CancelDelay(self._isSendingTeamMatchingDelayHandle)
  Timer.CancelDelay(self._isSendingCancelMatchingDelayHandle)
end

-- Original source @TeamServer.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnGameFlowChangeEnter]
TeamServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  self.EnterFlowType = gameFlowType
end

-- Original source @TeamServer.lua, lines 100-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:AddListeners]
TeamServer.AddListeners = function(self)
  local function AddNtfListener(...)
    Facade.ProtoManager:AddNtfListener(...)
  end

  AddNtfListener("CSTeamPrepareEventNtf", self.OnCSTeamPrepareEventNtf, self)
  AddNtfListener("CSTeamPrepareNtf", self.OnCSTeamPrepareNtf, self)
  AddNtfListener("CSTeamToInviteeNtf", self.OnCSTeamToInviteeNtf, self)
  AddNtfListener("CSTeamCreateForLeaderAndJoinNtf", self.OnCSTeamCreateForLeaderAndJoinNtf, self)
  AddNtfListener("CSTeamResponseInviteNtf", self.OnCSTeamResponseInviteNtf, self)
  AddNtfListener("CSRoomMatchTimeoutNtf", self.OnCSRoomMatchTimeoutNtf, self)
  AddNtfListener("CSTeamApplyLeaderNtf", self.OnCSTeamApplyLeaderNtf, self)
  AddNtfListener("CSTeamApplyLeaderResponseNtf", self.OnCSTeamApplyLeaderResponseNtf, self)
  AddNtfListener("CSMatchWaitDSNtf", self.OnCSMatchWaitDSNtf, self)
  AddNtfListener("CSMatchCheckReadyNtf", self.OnCSMatchCheckReadyNtf, self)
  AddNtfListener("CSMatchUnreadyNtf", self.OnCSMatchUnreadyNtf, self)
  AddNtfListener("CSTeamBaseInfoChangeNtf", self.OnCSTeamBaseInfoChangeNtf, self)
  AddNtfListener("CSTeamMemberChangeNtf", self.OnCSTeamMemberChangeNtf, self)
  AddNtfListener("CSTeamMemberBatchChangeNtf", self.OnCSTeamMemberBatchChangeNtf, self)
  AddNtfListener("CSTeamApplyJoinNtf", self.OnCSTeamApplyJoinNtf, self)
  AddNtfListener("CSTeamResponseJoinNtf", self.OnCSTeamResponseJoinNtf, self)
  AddNtfListener("CSTeamUnreadyNtf", self.OnCSTeamUnreadyNtf, self)
  AddNtfListener("CSRoomMatchStartFailNtf", self.OnCSRoomMatchStartFailNtf, self)
  AddNtfListener("CSMPCheckPresetFailedNtf", self.OnCSMPCheckPresetFailedNtf, self)
  Server.MatchServer.Events.evtStartMatching:AddListener(self._SetIsMatching, self, true)
  Server.MatchServer.Events.evtEndMatching:AddListener(self._SetIsMatching, self, false)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected, self)
  self:AddLuaEvent(LuaGlobalEvents.evtOnReConnectedLoginSuccess, self._OnRelayConnected, self)
  self:AddLuaEvent(self.Events.evtYouAreKicked, self._OnLeaveTeam, self)
  self:AddLuaEvent(self.Events.evtYouLeaveTeam, self._OnLeaveTeam, self)
  Facade.ProtoManager:AddNtfListener("CSPlayerJoinSafehouseNtf", self._OnPlayerJoinSafehouseNtf, self)
  self:AddLuaEvent(self.Events.evtTeamCreated, self.TryEnterSafeHouseDS, self)
  self:AddLuaEvent(self.Events.evtJoinTeam, self.TryEnterSafeHouseDS, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._ShowModuleNtf, self)
  AddNtfListener("CSDepositChangeNtf", self._OnCSDepositChangeNtf, self)
  if IsConsole() then
    self:AddLuaEvent(self.Events.evtJoinTeam, self._OnJoinTeam, self)
  end
  AddNtfListener("CSTeamIDIPInviteNtf", self._OnCSTeamIDIPInviteNtf, self)
  AddNtfListener("CSRollTeamChangeNtf", self._OnRollTeamChange, self)
  AddNtfListener("CSTeamBroadcastNtf", self._OnTeamBroadcast, self)
end

-- Original source @TeamServer.lua, lines 155-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnJoinTeam]
TeamServer.OnJoinTeam = function(self)
  if IsConsole() then
    self.Events.evtJoinPlatformTeamSession:Invoke()
  end
end

-- Original source @TeamServer.lua, lines 164-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnLeaveTeam]
TeamServer.OnLeaveTeam = function(self, zero, oldTeamId)
  Server.MatchServer:LeaveSafeHouseDS(zero, oldTeamId)
  self._bSendEnableRankMatch = nil
  if IsPS5Family() then
    if Server.AccountServer:IsPlayerInGame() or Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
      return
    end
    local identityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    identityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, false)
  end
end

-- Original source @TeamServer.lua, lines 178-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnPlayerJoinSafehouseNtf]
TeamServer.OnPlayerJoinSafehouseNtf = function(self, ntf)
  Server.MatchServer:EnterSafeHouseDS(ntf)
  local updateTeamInfoFunc

  function updateTeamInfoFunc()
    local teamInfo = self:GetTeamInfos()
    log("TeamServer:_OnPlayerJoinSafehouseNtf ", tostring(teamInfo.TeamID), "|", tostring(teamInfo.DSRoomID), "|", tostring(teamInfo.Token), "|", tostring(teamInfo.DSTextualIP), "|", tostring(teamInfo.DSPort), "|")
    if teamInfo.TeamID ~= 0 and teamInfo.DSRoomID ~= 0 and (string.isempty(teamInfo.Token) or string.isempty(teamInfo.DSTextualIP) or teamInfo.DSPort == 0) then
      Timer.DelayCall(2, function()
        self:UpdateTeamInfos(teamInfo.TeamID, updateTeamInfoFunc)
      end)
    end
    self:TryEnterSafeHouseDS()
  end

  self:UpdateTeamInfos(ntf.sys_team_id, updateTeamInfoFunc)
end

-- Original source @TeamServer.lua, lines 204-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:TryEnterSafeHouseDS]
TeamServer.TryEnterSafeHouseDS = function(self)
  do return end
  local teamInfo = self:GetTeamInfos()
  if teamInfo.TeamID ~= 0 and teamInfo.DSRoomID and #teamInfo.Token ~= 0 and string.isempty(teamInfo.DSTextualIP) == false and teamInfo.DSPort ~= 0 then
    local ntf = {}
    ntf.ds_textual_ip = teamInfo.DSTextualIP
    ntf.ds_port = teamInfo.DSPort
    ntf.map_id = 100
    ntf.ds_token = teamInfo.Token
    ntf.ds_room_id = teamInfo.DSRoomID
    ntf.ds_domain = teamInfo.DSDomain
    ntf.sys_team_id = teamInfo.TeamID
    Server.MatchServer:EnterSafeHouseDS(ntf)
  else
    log("TeamServer:TryEnterSafeHouseDS ", tostring(teamInfo.TeamID), "|", tostring(teamInfo.DSRoomID), "|", tostring(teamInfo.Token), "|", tostring(teamInfo.DSTextualIP), "|", tostring(teamInfo.DSPort), "|")
  end
end

-- Original source @TeamServer.lua, lines 236-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CheckPlayerJoinSafehouseNtfValid]
TeamServer.CheckPlayerJoinSafehouseNtfValid = function(self, ntf)
  if ntf.sys_team_id == 0 or ntf.ds_room_id == 0 or string.isempty(ntf.ds_token) or string.isempty(ntf.ds_textual_ip) or ntf.ds_port == 0 then
    logerror("TeamServer:CheckPlayerJoinSafehouseNtfValid, ntf not valid!!!", "teamId", ntf.sys_team_id, "dsRoomId", ntf.ds_room_id, "token", ntf.ds_token, "ip", ntf.ds_textual_ip, "port", ntf.ds_port)
    return false
  end
  return true
end

-- Original source @TeamServer.lua, lines 244-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:RmListeners]
TeamServer.RmListeners = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  Server.MatchServer.Events.evtStartMatching:RemoveListener(self._SetIsMatching, self)
  Server.MatchServer.Events.evtEndMatching:RemoveListener(self._SetIsMatching, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  self:RemoveAllLuaEvent()
end

-- Original source @TeamServer.lua, lines 252-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:InitHandlers]
TeamServer.InitHandlers = function(self)
  self.baseInfoChangedHandlers = {}
  self.baseInfoChangedHandlers[TeamChangeType.TeamMatchIDChange] = self.HandleCSTeamChangeMatchIDNtf
  self.baseInfoChangedHandlers[TeamChangeType.TeamStateChange] = self.HandleCSTeamInfoChangeNtf
  self.baseInfoChangedHandlers[TeamChangeType.TeamAllChange] = self.HandleCSTeamUpdateAllInfo
  self.baseInfoChangedHandlers[TeamChangeType.TeamFace2FaceCreate] = self.HandleCSFace2FaceCreate
  self.baseInfoChangedHandlers[TeamChangeType.TeamLeader] = self.HandleCSTeamChangeLeaderNtf
  self.baseInfoChangedHandlers[TeamChangeType.QuickJoinChange] = self.HandleCSTeamChangeQuickJoinNtf
  self.baseInfoChangedHandlers[TeamChangeType.CrossPlayPlayStateChange] = self.HandleCSCrossPlayPlayStateChange
  self.memberChangedHandlers = {}
  self.memberChangedHandlers[TeamChangeType.MemberJoin] = self.HandleCSTeamJoinBCNtf
  self.memberChangedHandlers[TeamChangeType.MemberLeave] = self.HandleCSTeamExitBCNtf
  self.memberChangedHandlers[TeamChangeType.MemberKick] = self.HandleCSTeamKickMemBCNtf
  self.memberChangedHandlers[TeamChangeType.SequenceNotSameMemberKick] = self.HandleCSTeamKickMemBCNtf
  self.memberChangedHandlers[TeamChangeType.MemberState] = self.HandleTeamMemberStateChange
  self.memberChangedHandlers[TeamChangeType.MemberEquipPosition] = self.HandleCSTeamEquipPositionChangeNtf
  self.memberChangedHandlers[TeamChangeType.MemberLevel] = self.HandleCSTeamMemberLevelNtf
  self.memberChangedHandlers[TeamChangeType.MemberPackUpdate] = self.HandleCSTeamMemberPackUpdateNtf
  self.memberChangedHandlers[TeamChangeType.MemberPackDownloadFinish] = self.HandleCSTeamMemberPackDownloadFinishNtf
  self.memberChangedHandlers[TeamChangeType.TeamDismiss] = self.HandleCSTeamDismissNtf
  self.baseInfoChangedHandlers[TeamChangeType.TeamChangeIsRankedMatch] = self.HandleCSTeamChangeRankMatchNtf
end

-- Original source @TeamServer.lua, lines 278-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:InitEvents]
TeamServer.InitEvents = function(self)
  self.Events = {
    evtTeamInfosUpdated = LuaEvent:NewIns("TeamServer.evtTeamInfosUpdated"),
    evtMatchingStateChanged = LuaEvent:NewIns("TeamServer.evtMatchingStateChanged"),
    evtTeammateJoined = LuaEvent:NewIns("TeamServer.evtTeammateJoined"),
    evtTeammateLeft = LuaEvent:NewIns("TeamServer.evtTeammateLeft"),
    evtYouAreKicked = LuaEvent:NewIns("TeamServer.evtYouAreKicked"),
    evtYouLeaveTeam = LuaEvent:NewIns("TeamServer.evtYouLeaveTeam"),
    evtCaptialChanged = LuaEvent:NewIns("TeamServer.evtCaptialChanged"),
    evtReadyStateChanged = LuaEvent:NewIns("TeamServer.evtReadyStateChanged"),
    evtAutoMatchChanged = LuaEvent:NewIns("TeamServer.evtAutoMatchChanged"),
    evtTeammateStateChanged = LuaEvent:NewIns("TeamServer.evtTeammateStateChanged"),
    evtTeammateLevelChanged = LuaEvent:NewIns("TeamServer.evtTeammateLevelChanged"),
    evtTeammatePackUpdateChanged = LuaEvent:NewIns("TeamServer.evtTeammatePackUpdateChanged"),
    evtMatchGatePunishFailed = LuaEvent:NewIns("TeamServer.evtMatchGatePunishFailed"),
    evtMatchGatePackQuestMiss = LuaEvent:NewIns("TeamServer.evtMatchGatePackQuestMiss"),
    evtMatchGateBanTooManyMaps = LuaEvent:NewIns("TeamServer.evtMatchGateBanTooManyMaps"),
    evtMPCheckPresetFailed = LuaEvent:NewIns("TeamServer.evtMPCheckPresetFailed"),
    evtTeamCreated = LuaEvent:NewIns("TeamServer.evtTeamCreated"),
    evtJoinTeam = LuaEvent:NewIns("TeamServer.evtJoinTeam"),
    evtOnTeamRecruitmentStateChanged = LuaEvent:NewIns("evtOnTeamRecruitmentStateChanged"),
    evtRefreshMatchRemainTime = LuaEvent:NewIns("TeamServer.evtRefreshMatchRemainTime"),
    evtTeammateDisplayChanged = LuaEvent:NewIns("TeamServer.evtTeammateDisplayChanged"),
    evtTeammateEquipChange = LuaEvent:NewIns("TeamServer.evtTeammateEquipChange"),
    evtReceiveTeamInvite = LuaEvent:NewIns("evtReceiveTeamInvite"),
    evtReceiveTeamPrepare = LuaEvent:NewIns("evtReceiveTeamPrepare"),
    evtTeamFace2FaceCreate = LuaEvent:NewIns("evtTeamFace2FaceCreate"),
    evtTeamRecievePlayerRes = LuaEvent:NewIns("evtTeamRecievePlayerRes"),
    evtTeamModesChanged = LuaEvent:NewIns("evtTeamModesChanged"),
    evtMatchAllocTriggerReconnect = LuaEvent:NewIns("evtMatchAllocTriggerReconnect"),
    evtRankMatchChanged = LuaEvent:NewIns("evtRankMatchChanged"),
    evtMatchFailedTip = LuaEvent:NewIns("evtMatchFailedTip"),
    evtMatchRankUnlockNtf = LuaEvent:NewIns("evtMatchRankUnlockNtf"),
    evtReportMatchFailedLog = LuaEvent:NewIns("evtReportMatchFailedLog"),
    evtLaunchUE5 = LuaEvent:NewIns("evtLaunchUE5"),
    evtQuickJoinModeChange = LuaEvent:NewIns("TeamServer.evtQuickJoinModeChange"),
    evtOnSteamAutoLogin = LuaEvent:NewIns("evtOnSteamAutoLogin"),
    evtEndMatchReturnSOLMoney = LuaEvent:NewIns("evtEndMatchReturnSOLMoney"),
    evtFaceCheck = LuaEvent:NewIns("evtFaceCheck"),
    evtSecurityCheck = LuaEvent:NewIns("evtSecurityCheck"),
    evtCaptchaCheck = LuaEvent:NewIns("evtCaptchaCheck"),
    evtJoinPlatformTeamSession = LuaEvent:NewIns("evtJoinPlatformTeamSession"),
    evtUpdatePlatformTeamSession = LuaEvent:NewIns("evtUpdatePlatformTeamSession"),
    evtSendTeamSessionInviteToUser = LuaEvent:NewIns("evtSendTeamSessionInviteToUser"),
    evtCreatePlatformTeamSession = LuaEvent:NewIns("evtCreatePlatformTeamSession"),
    evtDestroyPlatformTeamSession = LuaEvent:NewIns("evtDestroyPlatformTeamSession"),
    evtCanTeamWithPlayerViaCrossPlayPermission = LuaEvent:NewIns("evtCanTeamWithPlayerViaCrossPlayPermission"),
    evtCanSendTeamMatchWitchCurrentTeamMembers = LuaEvent:NewIns("evtCanSendTeamMatchWitchCurrentTeamMembers"),
    evtProcessPlatformSession = LuaEvent:NewIns("evtProcessPlatformSession"),
    evtSendSecondLanguage = LuaEvent:NewIns("evtSendSecondLanguage"),
    evtAlreadyEnterMatch = LuaEvent:NewIns("evtAlreadyEnterMatch"),
    evtWhenGamingReceiveTeamInvite = LuaEvent:NewIns("evtWhenGamingReceiveTeamInvite"),
    evtTeammateExitTeam = LuaEvent:NewIns("evtTeammateExitTeam"),
    evtTeamIDChanged = LuaEvent:NewIns("evtTeamIDChanged"),
    evtAcceptInvitationFromTeamSessionComplete = LuaEvent:NewIns("evtAcceptInvitationFromTeamSessionComplete"),
    evtOnCSTeamIDIPInviteNtf = LuaEvent:NewIns("evtOnCSTeamIDIPInviteNtf"),
    evtSOLChallengeRegisterSuccess = LuaEvent:NewIns("evtSOLChallengeRegisterSuccess"),
    evtTeamRollNotRegister = LuaEvent:NewIns("evtTeamRollNotRegister"),
    evtTeamPlayAnimShow = LuaEvent:NewIns("evtTeamPlayAnimShow")
  }
end

-- Original source @TeamServer.lua, lines 378-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ResetTeamInfos]
TeamServer.ResetTeamInfos = function(self)
  self.teamInfos = {
    TeamID = 0,
    CapitalID = 0,
    MatchID = 0,
    Modes = {},
    AddMemberType = nil,
    TeamState = 0,
    Members = {},
    Slots = {},
    Session = "",
    cross_play_state = 0
  }
end

-- Original source @TeamServer.lua, lines 397-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsReady]
TeamServer.IsReady = function(self, teammateID)
  teammateID = teammateID or self:GetMyID()
  local readyState = self:GetReadyState(teammateID)
  return readyState & TeamMemberState.MemReady == TeamMemberState.MemReady
end

-- Original source @TeamServer.lua, lines 403-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsInMatch]
TeamServer.IsInMatch = function(self, teammateID)
  teammateID = teammateID or self:GetMyID()
  local readyState = self:GetReadyState(teammateID)
  return readyState & TeamMemberState.MemInMatch == TeamMemberState.MemInMatch
end

-- Original source @TeamServer.lua, lines 409-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:FindMember]
TeamServer.FindMember = function(self, targetPlayerID)
  local teamMates = self.teamInfos.Members
  for _, V in pairs(teamMates) do
    if tostring(V.PlayerID) == tostring(targetPlayerID) then
      return V
    end
  end
  return nil
end

-- Original source @TeamServer.lua, lines 417-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsInTeam]
TeamServer.IsInTeam = function(self)
  return Server.AccountServer:IsInTeam() and self:GetTeamID() ~= 0
end

-- Original source @TeamServer.lua, lines 421-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsCaptial]
TeamServer.IsCaptial = function(self, teammateID)
  teammateID = teammateID or self:GetMyID()
  return self:IsInTeam() and self:GetCapitalID() == teammateID
end

-- Original source @TeamServer.lua, lines 426-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsMember]
TeamServer.IsMember = function(self)
  return self:IsInTeam() and not self:IsCaptial()
end

-- Original source @TeamServer.lua, lines 430-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HasOtherMembers]
TeamServer.HasOtherMembers = function(self)
  return self:GetTeamMatesNum() > 1
end

-- Original source @TeamServer.lua, lines 434-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsMe]
TeamServer.IsMe = function(self, playerID)
  return Server.AccountServer:GetPlayerId() == playerID
end

-- Original source @TeamServer.lua, lines 438-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsAllTeamMatesReady]
TeamServer.IsAllTeamMatesReady = function(self)
  local members = self.teamInfos.Members
  for _, v in pairs(members) do
    if not self:IsMe(v.PlayerID) and not self:IsCaptial(v.PlayerID) and v.State & TeamMemberState.MemReady == 0 then
      return false
    end
  end
  return true
end

-- Original source @TeamServer.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsMatching]
TeamServer.IsMatching = function(self)
  return self.teamInfos.TeamState == TeamState.TeamAllocMatch
end

-- Original source @TeamServer.lua, lines 458-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetCrossplayState]
TeamServer.GetCrossplayState = function(self)
  return self.teamInfos.cross_play_state
end

-- Original source @TeamServer.lua, lines 462-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetTeamID]
TeamServer.SetTeamID = function(self, teamID)
  self.teamInfos.TeamID = teamID
  logerror("[v_dzhanshen] TeamID=" .. tostring(teamID))
  self.Events.evtTeamIDChanged:Invoke()
end

-- Original source @TeamServer.lua, lines 468-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetSessionId]
TeamServer.SetSessionId = function(self, sessionId)
  self.teamInfos.Session = sessionId
end

-- Original source @TeamServer.lua, lines 472-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetCrossplayState]
TeamServer.SetCrossplayState = function(self, crossplayState)
  self.teamInfos.cross_play_state = crossplayState
end

-- Original source @TeamServer.lua, lines 476-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetCapitalID]
TeamServer.GetCapitalID = function(self)
  return self.teamInfos.CapitalID
end

-- Original source @TeamServer.lua, lines 480-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetCapitalID]
TeamServer.SetCapitalID = function(self, capitalID)
  self.teamInfos.CapitalID = capitalID
end

-- Original source @TeamServer.lua, lines 484-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetTeamState]
TeamServer.SetTeamState = function(self, newTeamState)
  self.teamInfos.TeamState = newTeamState
end

-- Original source @TeamServer.lua, lines 488-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamState]
TeamServer.GetTeamState = function(self)
  return self.teamInfos.TeamState
end

-- Original source @TeamServer.lua, lines 493-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamInfoByServerSeat]
TeamServer.GetTeamInfoByServerSeat = function(self, index)
  for _, info in pairs(self.teamInfos.Members) do
    if info.Seat + 1 == index then
      return info
    end
  end
  return nil
end

-- Original source @TeamServer.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetTeamMatchID]
TeamServer.SetTeamMatchID = function(self, newMatchID)
  self.teamInfos.MatchID = newMatchID
end

-- Original source @TeamServer.lua, lines 506-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetTeamMatchMode]
TeamServer.SetTeamMatchMode = function(self, newModes, addMemberType, spawnPoint, groupId, bShouldShowTip)
  local newMode1 = newModes and newModes[1]
  logerror("TeamServer:SetTeamMatchMode", groupId, newMode1 and newMode1.game_mode, newMode1 and newMode1.match_mode_id, newMode1 and newMode1.map_id)
  bShouldShowTip = setdefault(bShouldShowTip, true)
  local newMode = self:_FetchLegacyMode(newModes)
  self.teamInfos.Mode = newMode
  self.teamInfos.Modes = newModes
  self.teamInfos.AddMemberType = addMemberType
  self.teamInfos.spawn_point = spawnPoint
  self.teamInfos.GroupID = groupId
  if newModes ~= nil then
    Server.GameModeServer:SetMatchMode(newMode, bShouldShowTip)
    Server.GameModeServer:SetMatchModes(newModes)
    self.Events.evtTeamModesChanged:Invoke(newModes, groupId)
  end
end

-- Original source @TeamServer.lua, lines 527-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamMatchModes]
TeamServer.GetTeamMatchModes = function(self)
  return self.teamInfos.Modes
end

-- Original source @TeamServer.lua, lines 531-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamMatchMode]
TeamServer.GetTeamMatchMode = function(self)
  if self.teamInfos.Modes then
    return self.teamInfos.Modes[1] or self.teamInfos.Mode
  else
    return self.teamInfos.Mode
  end
end

-- Original source @TeamServer.lua, lines 539-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamMatchID]
TeamServer.GetTeamMatchID = function(self)
  return self.teamInfos.MatchID
end

-- Original source @TeamServer.lua, lines 543-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetMembers]
TeamServer.GetMembers = function(self)
  return self.teamInfos.Members
end

-- Original source @TeamServer.lua, lines 547-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamNum]
TeamServer.GetTeamNum = function(self)
  local n = #table.keys(self.teamInfos.Members)
  log("TeamServer:GetTeamNum", n)
  return n
end

-- Original source @TeamServer.lua, lines 554-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetAllMemberID]
TeamServer.GetAllMemberID = function(self)
  local members = self:GetMembers()
  local memberID = {}
  for _, V in pairs(members) do
    table.insert(memberID, V.PlayerID)
  end
  return memberID
end

-- Original source @TeamServer.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamMatesNum]
TeamServer.GetTeamMatesNum = function(self)
  return table.nums(self.teamInfos.Members)
end

-- Original source @TeamServer.lua, lines 567-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetAutoMatchTeamMates]
TeamServer.SetAutoMatchTeamMates = function(self, bIsAutoMatch)
  loginfo("[TeamServer] SetAutoMatchTeamMates", bIsAutoMatch)
  self.bIsAutoMatchTeamMates = bIsAutoMatch
  self.Events.evtAutoMatchChanged:Invoke(bIsAutoMatch)
end

-- Original source @TeamServer.lua, lines 573-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetAutoMatchTeamMates]
TeamServer.GetAutoMatchTeamMates = function(self)
  return self.bIsAutoMatchTeamMates
end

-- Original source @TeamServer.lua, lines 577-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetMyInfo]
TeamServer.GetMyInfo = function(self)
  local myPlayerID = Server.AccountServer:GetPlayerId()
  local myInfo = self:FindMember(myPlayerID) or {}
  return myInfo
end

-- Original source @TeamServer.lua, lines 583-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetMyID]
TeamServer.GetMyID = function(self)
  local myInfo = self:GetMyInfo()
  return myInfo.PlayerID
end

-- Original source @TeamServer.lua, lines 588-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamInfos]
TeamServer.GetTeamInfos = function(self)
  return self.teamInfos
end

-- Original source @TeamServer.lua, lines 592-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetIsBeInvited]
TeamServer.SetIsBeInvited = function(self, bIsInvited)
  self.bIsInvited = bIsInvited
end

-- Original source @TeamServer.lua, lines 596-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetIsBeInvited]
TeamServer.GetIsBeInvited = function(self)
  return self.bIsInvited
end

-- Original source @TeamServer.lua, lines 600-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetReadyState]
TeamServer.GetReadyState = function(self, teammateID)
  teammateID = teammateID or self:GetMyID()
  local member = self:FindMember(teammateID)
  return member and member.State or TeamMemberState.MemUnReady
end

-- Original source @TeamServer.lua, lines 606-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetReadyState]
TeamServer.SetReadyState = function(self, newState)
  local myPlayerID = Server.AccountServer:GetPlayerId()
  self.teamInfos.Members[myPlayerID].State = newState
end

-- Original source @TeamServer.lua, lines 611-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetHero]
TeamServer.SetHero = function(self, teammateID, heroID)
  local teammateInfo = self:FindMember(teammateID)
  if teammateInfo then
    teammateInfo.HeroID = heroID or ""
    teammateInfo.HeroName = HeroHelperTool.GetHeroName(heroID) or ""
  end
end

-- Original source @TeamServer.lua, lines 619-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_SetIsMatching]
TeamServer.SetIsMatching = function(self, bMatchingState)
  if bMatchingState then
    self:SetTeamState(TeamState.TeamAllocMatch)
  else
    self:SetTeamState(TeamState.TeamIdle)
  end
end

-- Original source @TeamServer.lua, lines 630-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_FetchLegacyModeID]
TeamServer.FetchLegacyModeID = function(self, modes)
  local mode = self:_FetchLegacyMode(modes)
  if mode ~= nil then
    return mode.match_mode_id
  else
    return 0
  end
end

-- Original source @TeamServer.lua, lines 642-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_FetchLegacyMode]
TeamServer.FetchLegacyMode = function(self, modes)
  modes = setdefault(modes, {})
  local _, mode = next(modes)
  return setdefault(mode, {})
end

-- Original source @TeamServer.lua, lines 650-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamChangeMatchIDNtf]
TeamServer.HandleCSTeamChangeMatchIDNtf = function(self, ntf)
  local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(ntf.Modes)
  loginfo("TeamServer:HandleCSTeamChangeMatchIDNtf", ntf.GroupID, gameMode, matchIdStr)
  local matchId = self:_FetchLegacyModeID(ntf.Modes)
  GameModeSvr:SetMatchID(matchId)
  self:SetTeamMatchID(matchId)
  local matchMode = {}
  deepcopy(matchMode, ntf.Modes[1])
  matchMode.add_member_type = ntf.AddMemberType
  matchMode.spawn_point = ntf.spawn_point
  self:SetTeamMatchMode(ntf.Modes, ntf.AddMemberType, ntf.spawn_point, ntf.GroupID)
  GameModeSvr:SetMatchMode(matchMode)
  GameModeSvr:SetMatchModes(ntf.Modes)
  local modes = {}
  deepcopy(modes, ntf.Modes)
  self.Events.evtTeamModesChanged:Invoke(modes, ntf.GroupID, true)
  self:SetAutoMatchTeamMates(ntf.IsAddMember)
  self:UpdateTeamSeat()
end

-- Original source @TeamServer.lua, lines 675-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamChangeRankMatchNtf]
TeamServer.HandleCSTeamChangeRankMatchNtf = function(self, ntf)
  if self:GetTeamMatchMode() and self:GetTeamMatchMode().game_mode == MatchGameMode.TDMGameMode then
    loginfo(string.format("[HallPrepareRegion] TeamServer HandleCSTeamChangeRankMatchNtf EnableMPRankMatch:%s", tostring(ntf.IsRankedMatch)))
    self:EnableMPRankMatch(ntf.IsRankedMatch)
  else
    loginfo(string.format("[HallPrepareRegion] TeamServer HandleCSTeamChangeRankMatchNtf EnableSOLRankMatch:%s", tostring(ntf.IsRankedMatch)))
    self:EnableSOLRankMatch(ntf.IsRankedMatch)
  end
  if self:IsMember() then
    loginfo(string.format("[HallPrepareRegion] TeamServer HandleCSTeamChangeRankMatchNtf player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(self._bEnableRankMatch)))
    self.Events.evtRankMatchChanged:Invoke(self._bEnableRankMatch)
  end
end

-- Original source @TeamServer.lua, lines 689-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:UpdateTeamSeat]
TeamServer.UpdateTeamSeat = function(self)
  local function onCSTeamInfoTRes(res)
    if not res or res.result ~= 0 then
      return
    end
    for _, memberInfo in pairs(self.teamInfos.Members) do
      self.Events.evtTeammateDisplayChanged:Invoke(memberInfo, EDisplayChangeType.Distroy)
    end
    self:SetMembers(res.Info.Members)
    self.Events.evtTeamInfosUpdated:Invoke(self:GetTeamID())
  end

  local req = pb.CSTeamInfoTReq:New()
  req.TeamID = self:GetTeamID()
  req:Request(onCSTeamInfoTRes)
  if req.TeamID == 0 then
    logerror("TeamServer:UpdateTeamSeat teamId is 0", debug.traceback())
  end
end

-- Original source @TeamServer.lua, lines 711-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ShowCrossPlatfromTipsByCode]
TeamServer.ShowCrossPlatfromTipsByCode = function(self, code, codeType)
  loginfo("TeamServer:ShowCrossPlatfromTipsByCode", code, codeType)
  local tips
  if codeType == "TeamCrossPlayPlayState" then
    if code == TeamCrossPlayPlayState.TeamCrossPlayPlayStateOnlyPS or code == TeamCrossPlayPlayState.TeamCrossPlayPlayStateOnlyXBox or code == TeamCrossPlayPlayState.TeamCrossPlayPlayStateConsole then
      tips = ServerTipCode.TeamCrossPlatformInputGamepad
    elseif code == TeamCrossPlayPlayState.TeamCrossPlayPlayStateCrossPC then
      tips = ServerTipCode.TeamCrossPlatformInputKeyboardGamepad
    end
  elseif code == MatchClientGroup.ClientGroup_PS or code == MatchClientGroup.ClientGroup_Xbox or code == MatchClientGroup.ClientGroup_Console then
    tips = ServerTipCode.TeamCrossPlatformInputGamepad
  elseif code == MatchClientGroup.ClientGroup_PC then
    tips = ServerTipCode.TeamCrossPlatformInputKeyboardGamepad
  end
  if tips then
    LuaGlobalEvents.evtServerShowTip:Invoke(tips)
  end
end

-- Original source @TeamServer.lua, lines 732-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamInfoChangeNtf]
TeamServer.HandleCSTeamInfoChangeNtf = function(self, ntf)
  local currTeamState = ntf.State
  loginfo("TeamServer:HandleCSTeamInfoChangeNtf, TeamState Changed to", currTeamState)
  if currTeamState == TeamState.TeamIdle then
    self:HandleTeamIdle(ntf)
  elseif currTeamState == TeamState.TeamAllocMatch then
    self:HandleTeamAllocMatch(ntf)
  elseif currTeamState == TeamState.TeamInMatch then
    self:HandleTeamInMatch(ntf)
  end
end

-- Original source @TeamServer.lua, lines 744-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleTeamIdle]
TeamServer.HandleTeamIdle = function(self, _)
  Server.MatchServer:EndMatching()
  self:SetTeamState(TeamState.TeamIdle)
  if not self:IsCaptial() then
    DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.MatchRes, EReportStatusCode.Failed, -1, "")
  end
end

-- Original source @TeamServer.lua, lines 754-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleTeamAllocMatch]
TeamServer.HandleTeamAllocMatch = function(self, ntf)
  if IsConsole() then
    self:ShowCrossPlatfromTipsByCode(self:GetCrossplayState(), "TeamCrossPlayPlayState")
  end
  if not self:IsCaptial() then
    Server.MatchServer:SetMatchTimeInfo(ntf)
    Server.MatchServer:StartMatching()
    self:SetTeamState(TeamState.TeamAllocMatch)
    DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.MatchRes, EReportStatusCode.Success, 0, "", true)
  end
end

-- Original source @TeamServer.lua, lines 767-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleTeamInMatch]
TeamServer.HandleTeamInMatch = function(self, _)
  self:SetTeamState(TeamState.TeamInMatch)
end

-- Original source @TeamServer.lua, lines 771-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSFace2FaceCreate]
TeamServer.HandleCSFace2FaceCreate = function(self, ntf)
  logwarning("TeamServer:HandleCSFace2FaceCreate")
  self:SetTeamID(ntf.TeamID)

  local function fOnTeamInfosUpdated()
    self.Events.evtTeamFace2FaceCreate:Invoke()
  end

  self:UpdateTeamInfos(ntf.TeamID, fOnTeamInfosUpdated)
end

-- Original source @TeamServer.lua, lines 782-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamUpdateAllInfo]
TeamServer.HandleCSTeamUpdateAllInfo = function(self, ntf)
  self:UpdateTeamInfos(ntf.TeamID)
end

-- Original source @TeamServer.lua, lines 786-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamChangeLeaderNtf]
TeamServer.HandleCSTeamChangeLeaderNtf = function(self, ntf)
  loginfo("TeamServer:HandleCSTeamChangeLeaderNtf", ntf.LeaderID)
  self:UpdateCaptial(ntf.LeaderID)
  local newCaptialInfo = self:FindMember(ntf.LeaderID)
  if newCaptialInfo then
    local newCaptialNick = newCaptialInfo.PlayerName
    local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
    if bFrontEnd then
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamSwitchCaptain, newCaptialNick))
    end
  end
  self:ReReqMapInfoThenBroadcast()
end

-- Original source @TeamServer.lua, lines 801-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamChangeQuickJoinNtf]
TeamServer.HandleCSTeamChangeQuickJoinNtf = function(self, ntf)
  self:SetBHDOpenQuickJoinMode(ntf.IsOpenQuickJoin)
end

-- Original source @TeamServer.lua, lines 805-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSCrossPlayPlayStateChange]
TeamServer.HandleCSCrossPlayPlayStateChange = function(self, ntf)
  loginfo("TeamServer:HandleCSCrossPlayPlayStateChange", ntf.cross_play_state)
  self:SetCrossplayState(ntf.cross_play_state)
end

-- Original source @TeamServer.lua, lines 811-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnRelayConnected]
TeamServer.OnRelayConnected = function(self)
  local function onCSStateBatchGetInfoReq(res)
    if res.result == 0 and not table.isempty(res.player_info) then
      local playerState = table.first(res.player_info)
      
      local teamId = playerState.team_id
      if self:GetTeamId() == 0 then
        return
      end
      if playerState.state & GlobalPlayerStateEnums.EPlayerState_InTeam == 0 then
        local teamId = self:GetTeamID()
        self:ClearTeamInfos()
        self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId)
      else
        self:UpdateTeamInfos(teamId)
      end
    end
  end

  local req = pb.CSStateBatchGetInfoReq:New()
  req.player_id = {
    Server.AccountServer:GetPlayerId()
  }
  req:Request(onCSStateBatchGetInfoReq)
end

-- Original source @TeamServer.lua, lines 836-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamJoinBCNtf]
TeamServer.HandleCSTeamJoinBCNtf = function(self, ntf)
  logwarning("TeamServer:HandleCSTeamJoinBCNtf", "Player", ntf.Member.PlayerID, "Player", ntf.Member.Nick)
  if not self:IsMe(ntf.Member.PlayerID) then
    local memberPbInfo = ntf.Member
    local newMember = self:BuildTeamMemberInfo(memberPbInfo)
    self:AddMember(newMember.PlayerID, newMember)
    self.Events.evtTeammateJoined:Invoke(newMember.PlayerID)
    if Facade.GameFlowManager:CheckIsInFrontEnd() then
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamMemJoin, newMember.PlayerName))
    end
  else
    self:ReqUpdatePackQuest(ntf.TeamID)
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamSelfJoin)
    self:ReReqMapInfoThenBroadcast()
  end
  if IsPS5Family() and self:IsInTeam() and self:GetTeamNum() > 1 then
    local identityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    identityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, true)
  end
end

-- Original source @TeamServer.lua, lines 861-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReReqMapInfoThenBroadcast]
TeamServer.ReReqMapInfoThenBroadcast = function(self)
  loginfo("TeamServer:ReReqMapInfoThenBroadcast")
  local fReqMapInfoCallback = CreateCallBack(function(self)
    self.Events.evtTeamModesChanged:Invoke(self.teamInfos and self.teamInfos.Modes, self.teamInfos and self.teamInfos.GroupID)
  end, self)
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    Server.GameModeServer:RequestTDMMapBoard(fReqMapInfoCallback)
  end
end

-- Original source @TeamServer.lua, lines 871-923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamExitBCNtf]
TeamServer.HandleCSTeamExitBCNtf = function(self, ntf)
  loginfo("TeamServer:HandleCSTeamExitBCNtf")
  local teamId = self:GetTeamID()
  if teamId ~= ntf.TeamID then
    return
  end
  if not self:IsMe(ntf.Member.PlayerID) then
    local memberPbInfo = ntf.Member
    local xxitMemberID = memberPbInfo.PlayerID
    local xxitMemberInfo = self:FindMember(xxitMemberID)
    local xxitMemberNick = xxitMemberInfo and xxitMemberInfo.PlayerName or ""
    local newCaptialID = ntf.LeaderID
    local bCaptialChanged = newCaptialID ~= self:GetCapitalID()
    if bCaptialChanged then
      self:UpdateCaptial(newCaptialID)
    end
    local seat = self:FindSeat(xxitMemberID)
    self:RemoveMember(xxitMemberID)
    self.Events.evtTeammateLeft:Invoke(xxitMemberID, xxitMemberNick, teamId, seat)
    if self:GetTeamMatesNum() > 1 then
      if not bCaptialChanged then
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamMemExit, xxitMemberNick))
        self.Events.evtTeammateExitTeam:Invoke(xxitMemberID)
      else
        local newCaptialNick = Server.SDKInfoServer:GetUserName()
        if newCaptialID ~= Server.AccountServer:GetPlayerId() then
          local newCaptialInfo = self:FindMember(newCaptialID)
          newCaptialNick = newCaptialInfo.PlayerName
        end
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamChangeCaptain, xxitMemberNick, newCaptialNick))
      end
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamMemExit, xxitMemberNick))
      self.Events.evtTeammateExitTeam:Invoke(xxitMemberID)
    end
  else
    if self:IsInTeam() then
      self:ClearTeamInfos()
      self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId, true)
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamSelfExit)
    end
    self:ReReqMapInfoThenBroadcast()
  end
end

-- Original source @TeamServer.lua, lines 925-938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamDismissNtf]
TeamServer.HandleCSTeamDismissNtf = function(self, ntf)
  loginfo("TeamServer:HandleCSTeamDismissNtf(ntf)")
  if Server.MatchServer:GetIsWaitForGotoGame() then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamCantExitOnMatchSuccess)
    return
  end
  local teamId = self:GetTeamID()
  self:ClearTeamInfos(true)
  self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId)
  LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamOwnerDismiss)
  if Server.MatchServer:GetIsMatching() then
    Server.MatchServer:EndMatching()
  end
end

-- Original source @TeamServer.lua, lines 940-964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamKickMemBCNtf]
TeamServer.HandleCSTeamKickMemBCNtf = function(self, ntf)
  loginfo("TeamServer:HandleCSTeamKickMemBCNtf")
  local memberPbInfo = ntf.Member
  local kickedMemberID = memberPbInfo.PlayerID
  if kickedMemberID == Server.AccountServer:GetPlayerId() then
    local teamId = self:GetTeamID()
    self:ClearTeamInfos(true)
    self.Events.evtYouAreKicked:Invoke(self:GetTeamID(), teamId)
    if ntf.Type == TeamChangeType.MemberKick then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RemoveFromTeam)
    elseif ntf.Type == TeamChangeType.SequenceNotSameMemberKick then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SOLChallengeKickedOutTip)
    end
    self:ReReqMapInfoThenBroadcast()
  else
    local exitPlayer = self:FindMember(kickedMemberID)
    local seat = self:FindSeat(kickedMemberID)
    self:RemoveMember(kickedMemberID)
    local teamId = self:GetTeamID()
    self.Events.evtTeammateLeft:Invoke(kickedMemberID, exitPlayer.PlayerName, teamId, seat)
    LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamMateIsKicked, exitPlayer.PlayerName))
  end
end

-- Original source @TeamServer.lua, lines 966-976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleTeamMemberStateChange]
TeamServer.HandleTeamMemberStateChange = function(self, ntf)
  logwarning("TeamServer:HandleTeamMemberStateChange", "playerId", ntf.Member.PlayerID, "state", ntf.Member.State)
  local memberPbInfo = ntf.Member
  local memberID = memberPbInfo.PlayerID
  local newMemberState = ntf.Member.State
  local memberInfo = self:FindMember(memberID)
  if memberInfo then
    self:SetState(memberID, newMemberState)
    self.Events.evtTeammateStateChanged:Invoke(memberID)
  end
end

-- Original source @TeamServer.lua, lines 978-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamMemberLevelNtf]
TeamServer.HandleCSTeamMemberLevelNtf = function(self, ntf)
  logwarning("TeamServer:HandleCSTeamMemberLevelNtf")
  local memberPbInfo = ntf.Member
  local memberID = memberPbInfo.PlayerID
  local memberInfo = self:FindMember(memberID)
  if memberInfo then
    memberInfo.Level = memberPbInfo.Info.level
    memberInfo.SeasonLevel = memberPbInfo.Info.season_lvl
    self.Events.evtTeammateLevelChanged:Invoke(memberID)
  end
end

-- Original source @TeamServer.lua, lines 990-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamMemberPackUpdateNtf]
TeamServer.HandleCSTeamMemberPackUpdateNtf = function(self, ntf)
  loginfo("TeamServer:HandleCSTeamMemberPackUpdateNtf", ntf.Member.PlayerID, ntf.Member.Nick)
  logtable(ntf.Member.PackQuestID, true)
  local foundMember = self:FindMember(ntf.Member.PlayerID)
  if foundMember then
    foundMember.PackQuestID = ntf.Member.PackQuestID
  else
    logerror("TeamServer:HandleCSTeamMemberPackUpdateNtf member not found!!!")
  end
end

-- Original source @TeamServer.lua, lines 1002-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamMemberPackDownloadFinishNtf]
TeamServer.HandleCSTeamMemberPackDownloadFinishNtf = function(self, ntf)
  loginfo("TeamServer:HandleCSTeamMemberPackDownloadFinishNtf", ntf.Member.PlayerID, ntf.Member.Nick)
  logtable(ntf.Member.PackQuestID, true)
  local foundMember = self:FindMember(ntf.Member.PlayerID)
  if foundMember then
    local litePackageTable = Facade.TableManager:GetTable("LitePackageDownload")
    local packId = ntf.Member.PackQuestID[1]
    if litePackageTable[packId] and litePackageTable[packId].MapOrModeDownload == 1 and not self:IsMe(ntf.Member.PlayerID) then
      self.Events.evtTeammatePackUpdateChanged:Invoke(ntf.Member.Nick, litePackageTable[packId].QuestName)
    end
  else
    logerror("TeamServer:HandleCSTeamMemberPackDownloadFinishNtf member not found!!!")
  end
end

-- Original source @TeamServer.lua, lines 1020-1035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HandleCSTeamEquipPositionChangeNtf]
TeamServer.HandleCSTeamEquipPositionChangeNtf = function(self, ntf)
  loginfo("TeamServer:HandleCSTeamEquipPositionChangeNtf", ntf.Member.PlayerID, ntf.Member.Nick, ntf.Member.EquipPrice)
  local memberPbInfo = ntf.Member
  local memberId = memberPbInfo.PlayerID
  if self:FindMember(memberId) then
    local oldMemberInfo = self:FindMember(memberId)
    memberPbInfo.PackQuestID = oldMemberInfo.PackQuestID
    local memberInfo = self:BuildTeamMemberInfo(memberPbInfo)
    self:UpdateMember(memberId, memberInfo)
  end
end

-- Original source @TeamServer.lua, lines 1041-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ChangeCaptial]
TeamServer.ChangeCaptial = function(self, newCaptialID)
  if not newCaptialID or not self:IsInTeam() then
    return
  end
  local req = pb.CSTeamChangeLeaderTReq:New()
  req.TeamID = self:GetTeamID()
  req.NewLeaderID = newCaptialID
  req:Request()
end

-- Original source @TeamServer.lua, lines 1052-1064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SyncMatchID]
TeamServer.SyncMatchID = function(self)
  if not self:IsCaptial() then
    return
  end
  local teamId = self:GetTeamID()
  local matchID = GameModeSvr:GetMatchID()
  local mode = GameModeSvr:GetMatchMode()
  mode = mode or GameModeSvr:GetUnknownGameMode()
  local bAutoMatchTeamMates = self:GetAutoMatchTeamMates()
  self:AsyncChangeTeamMatchMode(teamId, {mode}, bAutoMatchTeamMates)
end

-- Original source @TeamServer.lua, lines 1067-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqChangeMatchId]
TeamServer.ReqChangeMatchId = function(self, teamId, matchId, mode, bIsAddMember, fCallback)
  loginfo("TeamServer:ReqChangeMatchId ", matchId, mode and mode.game_mode, mode and mode.match_mode_id, mode and mode.map_id)

  local function fCSTeamChangeMatchIDTRes(res)
    if res.result == 0 then
    elseif res.result == Err.TeamMemberSCAVInvalid then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamScavInCD)
    elseif res.result == Err.TeamFull then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamCantSwitchMap)
    elseif res.result == Err.TeamMatchIDInvalid then
      local tip = string.format(ServerTipCode.TeamMatchIDIllegal, tostring(matchId))
      LuaGlobalEvents.evtServerShowTip:Invoke(tip)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSTeamChangeMatchIDTReq:New()
  req.TeamID = teamId
  req.MatchID = matchId
  req.IsAddMember = bIsAddMember
  req.Mode = mode
  req.AddMemberType = mode.add_member_type
  req.spawn_point = mode.spawn_point
  req:Request(fCSTeamChangeMatchIDTRes)
end

-- Original source @TeamServer.lua, lines 1097-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:AsyncChangeTeamMatchMode]
TeamServer.AsyncChangeTeamMatchMode = function(self, teamId, modes, bIsAddMember, groupId, fCallback)
  local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(modes)
  loginfo("TeamServer:AsyncChangeTeamMatchMode", groupId, gameMode, matchIdStr)
  teamId = setdefault(teamId, 0)
  modes = setdefault(modes, {})
  bIsAddMember = setdefault(bIsAddMember, false)
  local mode = self:_FetchLegacyMode(modes)
  local req = pb.CSTeamChangeMatchIDTReq:New()
  req.TeamID = teamId
  req.Modes = modes
  req.IsAddMember = bIsAddMember
  req.Mode = mode
  req.AddMemberType = mode.add_member_type
  req.spawn_point = mode.spawn_point
  req.GroupId = groupId
  return Promise:NewIns(function(fReslove, fReject)
    req:Request(function(res)
      if res.result == 0 then
        fReslove(res)
        if fCallback then
          fCallback()
        end
        return
      end
      if res.result == Err.TeamMemberSCAVInvalid then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamScavInCD)
      elseif res.result == Err.TeamFull then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamCantSwitchMap)
      elseif res.result == Err.TeamMatchIDInvalid then
        local tip = string.format(ServerTipCode.TeamMatchIDIllegal, tostring(matchId))
        LuaGlobalEvents.evtServerShowTip:Invoke(tip)
      end
      if fCallback then
        fCallback()
      end
      fReject(res)
    end, {bEnableHighFrequency = true})
  end):Then(function()
  end)
end

-- Original source @TeamServer.lua, lines 1145-1163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendTeamChangeModesRequest]
TeamServer.SendTeamChangeModesRequest = function(self, newModes, groupId, bIsAddMember, fSuccess, ...)
  local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(newModes)
  loginfo("TeamServer:SendTeamChangeModesRequest", groupId, bIsAddMember, gameMode, matchIdStr)
  local params = (...)
  local req = pb.CSTeamChangeMatchIDTReq:New()
  req.TeamID = self:GetTeamID()
  req.Modes = setdefault(newModes, {})
  req.GroupID = setdefault(groupId, 1)
  req.IsAddMember = bIsAddMember
  req:Request(function(res)
    logerror("TeamServer:SendTeamChangeModesRequest", "res", res.result, "groupId", groupId)
    if res.result == 0 and fSuccess then
      fSuccess(res, params)
    else
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 1165-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:FetchGameModeAndMatchIdStrFromModes]
TeamServer.FetchGameModeAndMatchIdStrFromModes = function(self, matchModes)
  local matchMode = matchModes and matchModes[1]
  local gameMode = matchMode and matchMode.game_mode
  local matchIdStr = ""
  for k, v in pairs(matchModes or {}) do
    local connectStr = k == 1 and "" or ","
    matchIdStr = string.format("%s%s%d", matchIdStr, connectStr, v.match_mode_id)
  end
  return gameMode, matchIdStr
end

-- Original source @TeamServer.lua, lines 1178-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CheckCanStartMatch]
TeamServer.CheckCanStartMatch = function(self)
  return not Server.MatchServer:GetIsMatching() and self:IsCaptial() and self:IsAllTeamMatesReady()
end

-- Original source @TeamServer.lua, lines 1183-1234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ExitTeam]
TeamServer.ExitTeam = function(self, fCallBack)
  logwarning("TeamServer:ExitTeam")
  if Server.MatchServer:GetIsWaitForGotoGame() then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamCantExitOnMatchSuccess)
    return
  end
  if IsPS5Family() then
    local otherPS5PlayersNum = 0
    local ps5Plat = self:GetMyInfo().PlayerSimpleInfo.plat
    local otherTeamMembers = self:GetOtherMembers()
    for _, memberInfo in pairs(otherTeamMembers) do
      if memberInfo.PlayerSimpleInfo.plat == ps5Plat then
        otherPS5PlayersNum = otherPS5PlayersNum + 1
      end
    end
    if otherPS5PlayersNum == 0 then
      self:ReqUpdatePlatformSessionID(self:GetTeamID(), "")
    end
  end
  self.isExitting = true
  local teamNum = self:GetTeamNum()
  local req = pb.CSTeamExitTReq:New()
  req.TeamID = self:GetTeamID()
  req:Request(function(res)
    loginfo("TeamServer:ExitTeam res", res.result)
    if res.result == 0 then
      local teamId = self:GetTeamID()
      self:ClearTeamInfos(true)
      self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId)
      if 1 < teamNum then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamSelfExit)
      end
      if Server.MatchServer:GetIsMatching() then
        Server.MatchServer:EndMatching()
        self.Events.evtEndMatchReturnSOLMoney:Invoke()
      end
      if fCallBack then
        fCallBack()
      end
      self:ReReqMapInfoThenBroadcast()
    else
      Server.AccountServer:GetStateInfo()
      self:UpdateTeamInfos()
    end
    self.isExitting = false
  end)
  if req.TeamID == 0 then
    logerror("TeamServer:ExitTeam teamId is 0", debug.traceback())
  end
end

-- Original source @TeamServer.lua, lines 1236-1299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CreateTeam]
TeamServer.CreateTeam = function(self, matchModes, bNotarget, createType, fCallback, failTip, ...)
  matchModes = setdefault(matchModes, {})
  bNotarget = setdefault(bNotarget, true)
  local params = (...)
  local req = pb.CSTeamCreateReq:New()
  req.IsRankedMatch = self._bEnableRankMatch
  local modes = matchModes
  if table.isempty(modes) then
    modes = Server.GameModeServer:GetTeamMatchModes()
  end
  req.Modes = modes
  req.IsAddMember = self.bIsAutoMatchTeamMates
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req.CreateType = createType or 99
  logwarning("TeamServer:CreateTeam 上报的QuestID个数", #req.PackQuestID, self._bEnableRankMatch, matchModes and #matchModes)
  req:Request(function(res)
    if res.result ~= 0 then
      if failTip then
        LuaGlobalEvents.evtServerShowTip:Invoke(failTip)
      elseif res.result == Err.TeamMemberSCAVInvalid then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamScavInCD)
      end
      if IsPS5Family() then
        self.Events.evtDestroyPlatformTeamSession:Invoke()
      end
      return
    end
    local newTeamInfo = res.Info
    local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(newTeamInfo and newTeamInfo.Modes)
    loginfo("TeamServer:CreateTeam res", res.result, newTeamInfo and newTeamInfo.GroupID, gameMode, matchIdStr)
    self:SetTeamInfos(newTeamInfo)
    self:SendChangeEquipNtf()
    if IsPS5Family() then
      self.Events.evtUpdatePlatformTeamSession:Invoke()
      local sessionId = self:GetSessionID()
      Server.TeamServer:ReqUpdatePlatformSessionID(newTeamInfo.TeamID, sessionId)
    end
    self.Events.evtTeamCreated:Invoke(self:GetTeamID())
    if fCallback then
      fCallback(params)
    end
  end)
end

-- Original source @TeamServer.lua, lines 1303-1353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CreateTeamWithModeList]
TeamServer.CreateTeamWithModeList = function(self, modeList, groupId, addMemberType, createType, fCallback, failTip, ...)
  local params = (...)
  local req = pb.CSTeamCreateReq:New()
  req.IsRankedMatch = self._bEnableRankMatch
  req.Modes = setdefault(modeList, {})
  req.GroupID = groupId
  req.AddMemberType = setdefault(addMemberType, nil)
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req.CreateType = createType or 99
  logwarning("TeamServer:CreateTeamWithModeList 上报的QuestID个数", #req.PackQuestID, self._bEnableRankMatch, modeList and #modeList)
  req:Request(function(res)
    if res.result ~= 0 then
      if failTip then
        LuaGlobalEvents.evtServerShowTip:Invoke(failTip)
      end
      if IsPS5Family() then
        self.Events.evtDestroyPlatformTeamSession:Invoke()
      end
      return
    end
    local newTeamInfo = res.Info
    local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(newTeamInfo and newTeamInfo.Modes)
    loginfo("TeamServer:CreateTeamWithModeList res", res.result, newTeamInfo and newTeamInfo.GroupID, gameMode, matchIdStr)
    self:SetTeamInfos(newTeamInfo)
    self:SendChangeEquipNtf()
    if IsPS5Family() then
      self.Events.evtUpdatePlatformTeamSession:Invoke()
      local sessionId = self:GetSessionID()
      Server.TeamServer:ReqUpdatePlatformSessionID(newTeamInfo.TeamID, sessionId)
    end
    self.Events.evtTeamCreated:Invoke(self:GetTeamID())
    if fCallback then
      fCallback(params)
    end
  end)
end

-- Original source @TeamServer.lua, lines 1356-1368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:FaceToFaceCreateTeam]
TeamServer.FaceToFaceCreateTeam = function(self, key, fCallback)
  local function onCSFaceToFaceCreateTeamTRes(res)
    if res.result == 0 and fCallback then
      fCallback()
      
      self.Events.evtTeamCreated:Invoke(self:GetTeamID())
    end
  end

  local req = pb.CSFaceToFaceCreateTeamTReq:New()
  req.key = tonumber(key)
  req.is_add_member = Server.TeamServer.bIsAutoMatchTeamMates
  req:Request(onCSFaceToFaceCreateTeamTRes)
end

-- Original source @TeamServer.lua, lines 1371-1446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqInvite]
TeamServer.ReqInvite = function(self, matchId, targetPlayerID, playerNick, teamInviteSource, lastRoomId, matchModeInfo, fCallback, customSuccessPrompt)
  logerror("TeamServer:ReqInvite000000000000000", matchId, targetPlayerID)

  local function onCSTeamInviteTRes(res)
    if res ~= nil then
      if res.result == 0 then
        if IsPS5Family() or IsXboxSeries() then
          local UDFMOnlineSessionManager = import("DFMOnlineSessionManager")
          local DFMOnlineSessionManager = UDFMOnlineSessionManager.Get(GetWorld())
          if DFMOnlineSessionManager:IsInTeamSession() == false then
            DFMOnlineSessionManager.OnCreateTeamSessionCompleteDelegate:Add(function(res)
              self.Events.evtSendTeamSessionInviteToUser:Invoke(targetPlayerID)
            end)
            self.Events.evtCreatePlatformTeamSession:Invoke()
          elseif DFMOnlineSessionManager:IsTeamSessionCreating() then
            DFMOnlineSessionManager.OnCreateTeamSessionCompleteDelegate:Add(function(res)
              self.Events.evtSendTeamSessionInviteToUser:Invoke(targetPlayerID)
            end)
          else
            self.Events.evtSendTeamSessionInviteToUser:Invoke(targetPlayerID)
          end
        end
        Server.AccountServer:RecordInvitePlayerColdTab(targetPlayerID)
        LuaGlobalEvents.evtServerShowTip:Invoke(customSuccessPrompt or ServerTipCode.TeamSendInviteSuccess)
        if isvalid(self._delayTimerHandle) then
          if isvalid(self._delayTimerHandle[targetPlayerID]) then
            self._delayTimerHandle[targetPlayerID]:Stop()
            self._delayTimerHandle[targetPlayerID]:Release()
            self._delayTimerHandle[targetPlayerID] = nil
          end
        else
          self._delayTimerHandle = {}
        end
        self._invitePlayerID[targetPlayerID] = true
        self._delayTimerHandle[targetPlayerID] = Timer:NewIns(16)
        self._delayTimerHandle[targetPlayerID]:AddListener(function()
          if self._invitePlayerID[targetPlayerID] then
            self._invitePlayerID[targetPlayerID] = nil
          end
        end, self)
        self._delayTimerHandle[targetPlayerID]:Start()
        self._inviteePlayerInfo[targetPlayerID] = {
          playerId = targetPlayerID,
          playerSource = teamInviteSource,
          roomId = lastRoomId
        }
      elseif res.result == Err.TeamPlatGroupNotMatch then
      end
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSTeamInviteTReq:New()
  req.TeamID = self:GetTeamID()
  req.MatchID = matchId
  req.InviteeID = targetPlayerID
  req.source = teamInviteSource
  req.Mode = matchModeInfo
  if teamInviteSource == TeamInviteSource.FromWorldChat then
    req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
  end
  req:Request(onCSTeamInviteTRes, {bEnableHighFrequency = true})
  if req.TeamID == 0 then
    logerror("TeamServer:ReqInvite teamId is 0", debug.traceback())
  end
end

-- Original source @TeamServer.lua, lines 1450-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ApplyJoin]
TeamServer.ApplyJoin = function(self, team_id, targetPlayerID, playerNick, teamInviteSource, fCallback, customSuccessPrompt)
  logerror("TeamServer:ApplyJoin000000000000000", team_id, targetPlayerID)

  local function onCSTeamApplyJoinTRes(res)
    if res and res.result == 0 then
      Server.AccountServer:RecordInvitePlayerColdTab(targetPlayerID)
      LuaGlobalEvents.evtServerShowTip:Invoke(customSuccessPrompt or ServerTipCode.TeamSendApplySuccess)
      if isvalid(self._delayTimerHandle) then
        if isvalid(self._delayTimerHandle[team_id]) then
          self._delayTimerHandle[team_id]:Stop()
          self._delayTimerHandle[team_id]:Release()
          self._delayTimerHandle[team_id] = nil
        end
      else
        self._delayTimerHandle = {}
      end
      self._invitePlayerID[team_id] = true
      self._delayTimerHandle[team_id] = Timer:NewIns(16)
      self._delayTimerHandle[team_id]:AddListener(function()
        if self._invitePlayerID[team_id] then
          self._invitePlayerID[team_id] = nil
        end
      end, self)
      self._delayTimerHandle[team_id]:Start()
    elseif res and res.result == Err.TeamRollNotRegister then
      self.Events.evtTeamRollNotRegister:Invoke()
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSTeamApplyJoinTReq:New()
  req.team_id = team_id
  req.source = teamInviteSource
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req.target_player_id = targetPlayerID
  req.apply_player_game_mode = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and 2 or 1
  if teamInviteSource == TeamInviteSource.FromWorldChat then
    req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
  end
  logwarning("TeamServer:ApplyJoin 上报的QuestID个数", #req.PackQuestID)
  req:Request(onCSTeamApplyJoinTRes)
end

-- Original source @TeamServer.lua, lines 1499-1582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ApplyJoinByPlatformInvite]
TeamServer.ApplyJoinByPlatformInvite = function(self, team_id, targetPlayerID, playerNick, fakeSession, decodedReq, teamInviteSource, fCallback)
  if IsConsole() == false then
    return
  end

  local function onCSTeamCreateForLeaderAndJoinRes(res)
    self:CreateTeamForLeaderAndJoin(res.Info)
    if fCallback then
      fCallback(res)
    end
  end

  local function onCSTeamApplyJoinByPlayformRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  local function onCheckCrossPlayPrivilegeCompleted(res)
    if res then
      if fakeSession == 1 then
        local modes, groupID, bEnableRankMatch, bIsAutoMatchTeamMates, packQuestID, registerToken
        modes = decodedReq.Modes or {}
        groupID = decodedReq.GroupID or 1
        bEnableRankMatch = decodedReq.IsRankedMatch
        bIsAutoMatchTeamMates = decodedReq.AddMemberType
        packQuestID = decodedReq.PackQuestID or {}
        registerToken = decodedReq.create_token
        loginfo("TeamServer:ApplyJoinByPlatformInvite fake session using decoded data, modes count:", #modes)
        local req = pb.CSTeamCreateForLeaderAndJoinReq:New()
        req.team_id = team_id
        req.source = teamInviteSource
        req.Modes = modes
        req.GroupID = groupID
        req.IsRankedMatch = bEnableRankMatch
        req.AddMemberType = bIsAutoMatchTeamMates
        req.PackQuestID = packQuestID
        req.MemberPackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
        req.create_token = registerToken
        req.CreateType = 1
        req.TargetLeaderID = targetPlayerID
        req.TargetMemberID = Server.AccountServer:GetPlayerId()
        req.apply_player_game_mode = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and 2 or 1
        if teamInviteSource == TeamInviteSource.FromWorldChat then
          req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
        end
        req.SpecialChannel = 1
        req:Request(onCSTeamCreateForLeaderAndJoinRes)
        loginfo("TeamServer:ApplyJoinByPlatformInvite onCSTeamCreateForLeaderAndJoinRes")
        return
      end
      local req = pb.CSTeamApplyJoinTReq:New()
      req.team_id = team_id
      req.source = teamInviteSource
      req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
      req.target_player_id = targetPlayerID
      req.apply_player_game_mode = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and 2 or 1
      if teamInviteSource == TeamInviteSource.FromWorldChat then
        req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
      end
      req.SpecialChannel = 1
      logwarning("TeamServer:ApplyJoinByPlatformInvite 上报的QuestID个数", #req.PackQuestID)
      req:Request(onCSTeamApplyJoinByPlayformRes)
    else
      loginfo("TeamServer:ApplyJoinByPlatformInvite CannotTeamUpDueToCrossNetworkPrivilegeMismatch")
      if IsPS5Family() and not self:IsInTeam() then
        self.Events.evtDestroyPlatformTeamSession:Invoke()
      end
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.CannotTeamUpDueToNetworkMismatch)
    end
  end

  self.Events.evtCanTeamWithPlayerViaCrossPlayPermission:Invoke(targetPlayerID, onCheckCrossPlayPrivilegeCompleted)
end

-- Original source @TeamServer.lua, lines 1585-1619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ApplyJoinFromRecruitment]
TeamServer.ApplyJoinFromRecruitment = function(self, team_id, fCallback)
  loginfo("TeamServer:ApplyJoinFromRecruitment", team_id)

  local function onCSTeamApplyJoinFromRecruitmentTRes(res)
    local matchSummary = self:FetchMatchSummaryFromTeamInfo(res.Info)
    loginfo("TeamServer:ApplyJoinFromRecruitment onCSTeamApplyJoinFromRecruitmentTRes", res.result, matchSummary.groupId, matchSummary.gameMode, matchSummary.matchModeId, matchSummary.mapId)
    if res and res.result == 0 then
      if Server.AccountServer:IsInRoom() then
        Server.RoomServer.Events.evtLeaveRoom:Invoke(Server.RoomServer:GetRoomId())
      end
      if self:IsInTeam() then
        local teamId = self:GetTeamID()
        self:ClearTeamInfos()
        self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId, true)
      end
      if Server.MatchServer:GetIsMatching() then
        self:SendCancelMatching()
      end
      self:SetTeamInfos(res.Info)
      self.Events.evtJoinTeam:Invoke(res.Info.TeamID)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSTeamJoinFromRecruitmentTReq:New()
  req.team_id = team_id
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  logwarning("TeamServer:ApplyJoinFromRecruitment 上报的QuestID个数", #req.PackQuestID)
  req:Request(onCSTeamApplyJoinFromRecruitmentTRes)
end

-- Original source @TeamServer.lua, lines 1623-1659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ApplyJoinFromMiniProgram]
TeamServer.ApplyJoinFromMiniProgram = function(self, team_id, fCallback)
  loginfo("TeamServer:ApplyJoinFromMiniProgram", team_id)

  local function onCSTeamJoinFromMiniProgramTRes(res)
    local matchSummary = self:FetchMatchSummaryFromTeamInfo(res.Info)
    loginfo("TeamServer:ApplyJoinFromMiniProgram onCSTeamJoinFromMiniProgramTRes", res.result, matchSummary.groupId, matchSummary.gameMode, matchSummary.matchModeId, matchSummary.mapId)
    if res and res.result == 0 then
      if Server.AccountServer:IsInRoom() then
        Server.RoomServer.Events.evtLeaveRoom:Invoke(Server.RoomServer:GetRoomId())
      end
      if self:IsInTeam() then
        local teamId = self:GetTeamID()
        self:ClearTeamInfos()
        self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId, true)
      end
      if Server.MatchServer:GetIsMatching() then
        self:SendCancelMatching()
      end
      self:SetTeamInfos(res.Info)
      self.Events.evtJoinTeam:Invoke(res.Info.TeamID)
    elseif res and res.result == Err.TeamRollNotRegister then
      self.Events.evtTeamRollNotRegister:Invoke()
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSTeamJoinFromMiniProgramTReq:New()
  req.team_id = team_id
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  logwarning("TeamServer:ApplyJoinFromMiniProgram 上报的QuestID个数", #req.PackQuestID)
  req:Request(onCSTeamJoinFromMiniProgramTRes)
end

-- Original source @TeamServer.lua, lines 1665-1672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:PinTeamStates]
TeamServer.PinTeamStates = function(self, bIsSet, state)
  log("TeamServer:PinTeamStates", bIsSet, state)
  local req = pb.CSTeamChangeStateTReq:New()
  req.TeamID = self:GetTeamID()
  req.Set = setdefault(bIsSet, false)
  req.State = setdefault(state, nil)
  req:Request(LogUtil.LogTable)
end

-- Original source @TeamServer.lua, lines 1675-1717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamApplyJoinNtf]
TeamServer.OnCSTeamApplyJoinNtf__L1675_1717 = function(self, ntf)
  log("TeamServer:OnCSTeamApplyJoinNtf")
  local applyerInfo = ntf.apply_player
  local applyerName = applyerInfo.nick_name
  local teamID = self:GetTeamID()
  local playerID = applyerInfo.player_id

  local function handleTeamApplyJoinNtf()
    local function fConfirmFunction()
      self:Response2ApplyJoinReq(teamID, playerID, ntf.source, ntf.apply_player_game_mode, true)
    end
    
    local function fRefuseFunction(refuseMsg)
      self:Response2ApplyJoinReq(teamID, playerID, ntf.source, ntf.apply_player_game_mode, false, refuseMsg)
    end
    
    if Facade.GameFlowManager:CheckIsInFrontEnd() then
      ntf.inviteType = "TeamApply"
      self.Events.evtReceiveTeamInvite:Invoke(ntf, fConfirmFunction, fRefuseFunction)
    elseif self.EnterFlowType == EGameFlowStageType.Game then
      ntf.inviteType = "TeamApply"
      self.Events.evtWhenGamingReceiveTeamInvite:Invoke(ntf, fConfirmFunction, fRefuseFunction)
    end
  end

  if not IsConsole() then
    handleTeamApplyJoinNtf()
  else
    if ntf.SpecialChannel ~= 1 and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      logerror("TeamServer:OnCSTeamApplyJoinNtf no communication privilege", ntf.SpecialChannel, Server.PlatformPrivilegeServer.hasCommunicationPrivilege)
      return
    end
    Server.PlatformPrivilegeServer:CheckUserCommunicationPermissions(EPlatformUserPermissionType.CommunicateUsingText, false, playerID, function(isAllowed)
      if isAllowed or applyerInfo.plat == Server.AccountServer:GetPlatIdType() and ntf.SpecialChannel == 1 then
        handleTeamApplyJoinNtf()
      end
    end)
  end
end

-- Original source @TeamServer.lua, lines 1720-1751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamResponseJoinNtf]
TeamServer.OnCSTeamResponseJoinNtf = function(self, ntf)
  self._invitePlayerID[ntf.team_id] = nil
  self.Events.evtTeamRecievePlayerRes:Invoke(ntf.team_id)
  if ntf.agree then
    local matchSummary = self:FetchMatchSummaryFromTeamInfo(ntf.info)
    logwarning("TeamServer:OnCSTeamResponseJoinNtf", ntf.result, matchSummary.groupId, matchSummary.gameMode, matchSummary.matchModeId, matchSummary.mapId)
    if ntf.result == 0 then
      for k, v in pairs(ntf.info.Members) do
        if v.PlayerID == Server.AccountServer:GetPlayerId() then
          local downloadedQuestIds = Server.LitePackServer:GetAllDownloadedQuestIDs()
          local isEqual = self:Compare2Table(downloadedQuestIds, v.PackQuestID)
          if not isEqual then
            logwarning("TeamServer:OnCSTeamResponseJoinNtf packQuestId not equal!")
            Server.TeamServer:ReqUpdatePackQuest(ntf.team_id)
          end
        end
      end
      
      local function f()
        self:SetReadyState(TeamMemberState.MemUnReady)
      end
      
      if Server.MatchServer:GetIsMatching() then
        self:SendCancelMatching()
      end
      self:SetTeamInfos(ntf.info, f)
      self.Events.evtJoinTeam:Invoke(ntf.team_id)
    end
  else
    local playerName = ntf.leader.nick_name
    LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamApplyRefuse, playerName))
  end
end

-- Original source @TeamServer.lua, lines 1754-1771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:Compare2Table]
TeamServer.Compare2Table = function(self, table1, table2)
  if table1 == nil then
    return table2 == nil
  elseif table2 == nil then
    return table1 == nil
  end
  for k, v in pairs(table1) do
    if not table.contains(table2, v) then
      return false
    end
  end
  for k, v in pairs(table2) do
    if not table.contains(table1, v) then
      return false
    end
  end
  return true
end

-- Original source @TeamServer.lua, lines 1774-1787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:Response2ApplyJoinReq]
TeamServer.Response2ApplyJoinReq = function(self, teamId, applyId, source, gameMode, bAgree, msg)
  log("TeamServer:Response2ApplyJoinReq", "teamId", teamId, "applyId", applyId, "bAgree", bAgree)
  local req = pb.CSTeamResponseJoinTReq:New()
  req.team_id = teamId
  req.agree = bAgree
  req.refuse_message = msg or ""
  req.apply_player_id = applyId
  req.source = source
  req.apply_player_game_mode = gameMode
  if source == TeamInviteSource.FromWorldChat then
    req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
  end
  req:Request()
end

-- Original source @TeamServer.lua, lines 1791-1821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamUnreadyNtf]
TeamServer.OnCSTeamUnreadyNtf = function(self, ntf)
  logwarning("TeamServer:OnCSTeamUnreadyNtf", ntf.result)

  local function fGetUnreadyTips(ntf)
    local tip = ""
    for index, teammateId in ipairs(ntf.unready_member_array) do
      if self.teamInfos.Members[teammateId] then
        if 1 < index then
          tip = tip .. self.Loc.SeparateSymbol
        end
        tip = tip .. self.teamInfos.Members[teammateId].PlayerName
      end
    end
    if ntf.result == TeamUnReadyType.MemberUnReady then
      tip = string.format(self.Loc.TeammateCantStart, tip)
    elseif ntf.result == TeamUnReadyType.MemberEquipNotEnough then
      tip = string.format(self.Loc.TeammateValueLack, tip)
      Server.ShopServer:ForceUpdateDynamicGuidePrice()
    elseif ntf.result == TeamUnReadyType.MemberPropNotAllowedIntoDS then
      tip = string.format(self.Loc.TeammateNotAllowedProp, tip)
    elseif ntf.result == TeamUnReadyType.MemberPackQuestMiss then
      tip = ""
      self.Events.evtMatchGatePackQuestMiss:Invoke()
    end
    return tip
  end

  local tip = fGetUnreadyTips(ntf)
  LuaGlobalEvents.evtServerShowTip:Invoke(tip)
end

-- Original source @TeamServer.lua, lines 1823-1826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSRoomMatchStartFailNtf]
TeamServer.OnCSRoomMatchStartFailNtf = function(self, ntf)
  logwarning("TeamServer:OnCSRoomMatchStartFailNtf")
  self.Events.evtMatchGatePunishFailed:Invoke(ntf)
end

-- Original source @TeamServer.lua, lines 1828-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSMPCheckPresetFailedNtf]
TeamServer.OnCSMPCheckPresetFailedNtf = function(self, ntf)
  logwarning("TeamServer:OnCSMPCheckPresetFailedNtf")
  self.Events.evtMPCheckPresetFailed:Invoke(ntf)
end

-- Original source @TeamServer.lua, lines 1834-1838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnBatchChangeTeammateState]
TeamServer.OnBatchChangeTeammateState = function(self, ntf)
  if ntf.TeamID ~= self:GetTeamID() then
    logwarning("[darc]", ntf.LeaderID)
  end
end

-- Original source @TeamServer.lua, lines 1840-1856.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:KickMem]
TeamServer.KickMem = function(self, targetPlayerID)
  if Server.MatchServer:GetIsMatching() or Server.MatchServer:GetIsWaitForGotoGame() then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.TeamMatchingRefuseLeave)
    return
  end

  local function fCSTeamKickTRes(res)
    if res.result == Err.TeamPlayerNotExist then
      self:UpdateTeamInfos()
    end
  end

  local req = pb.CSTeamKickTReq:New()
  req.TeamID = self:GetTeamID()
  req.KickPlayerID = targetPlayerID
  req:Request(fCSTeamKickTRes)
end

-- Original source @TeamServer.lua, lines 1858-1920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:UpdateTeamInfos]
TeamServer.UpdateTeamInfos = function(self, targetTeamID, fCallback, bShowErrTip)
  logwarning("TeamServer:UpdateTeamInfos Req")
  local req = pb.CSTeamInfoTReq:New()
  req.TeamID = targetTeamID or self:GetTeamID()
  req:Request(function(res)
    if res.result ~= 0 then
      if res.result == -1 then
        return self:UpdateTeamInfos(targetTeamID, fCallback)
      else
        self:ClearTeamInfos(true)
        return
      end
    end
    local matchSummary = self:FetchMatchSummaryFromTeamInfo(res.Info)
    logwarning("TeamServer:UpdateTeamInfos CSTeamInfoTRes", "result", res.result, matchSummary.groupId, matchSummary.gameMode, matchSummary.matchModeId, matchSummary.mapId)
    self:SetTeamInfos(res.Info, fCallback)
    if IsXboxSeries() then
      local UDFMOnlineSessionManager = import("DFMOnlineSessionManager")
      local DFMOnlineSessionManager = UDFMOnlineSessionManager.Get(GetWorld())
      if DFMOnlineSessionManager:IsInTeamSession() == false and Server.TeamServer:IsInTeam() == true then
        self.Events.evtCreatePlatformTeamSession:Invoke()
      end
    elseif IsPS5Family() then
      local UDFMOnlineSessionManager = import("DFMOnlineSessionManager")
      local DFMOnlineSessionManager = UDFMOnlineSessionManager.Get(GetWorld())
      if DFMOnlineSessionManager:IsInTeamSession() == false and Server.TeamServer:IsInTeam() == true and DFMOnlineSessionManager:IsTeamSessionIdle() == true then
        local sessionId = res.Info.Session
        local restriction = EPlatformSessionRestriction.Public
        if DFMOnlineSessionManager then
          if sessionId and sessionId ~= "" then
            local function callback(bSuccessful)
              if not bSuccessful then
                loginfo("TeamServer:UpdateTeamInfo, DFMOnlineSessionManager:JoinTeamSession: Failed!")
              end
            end
            
            DFMOnlineSessionManager.OnJoinTeamSessionCompleteDelegate:Add(callback)
            local maxPlayersNum = 0
            local customSessionInfo = ""
            DFMOnlineSessionManager:JoinTeamSession(restriction, maxPlayersNum, sessionId, customSessionInfo)
          else
            local function callback(bSuccessful)
              if bSuccessful then
                local newSessionId = self:GetSessionID()
                
                self:ReqUpdatePlatformSessionID(res.Info.TeamID, newSessionId)
              else
                loginfo("TeamServer:UpdateTeamInfo, DFMOnlineSessionManager:JoinTeamSession: Failed!")
              end
            end
            
            self.Events.evtProcessPlatformSession:Invoke(restriction, callback)
          end
        end
      end
    end
  end, {
    bShowErrTip = bShowErrTip == nil and bShowErrTip or true
  })
  if req.TeamID == 0 then
    logerror("TeamServer:UpdateTeamInfos teamId is 0", debug.traceback())
  end
end

-- Original source @TeamServer.lua, lines 1923-1938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqUpdatePlatformSessionID]
TeamServer.ReqUpdatePlatformSessionID = function(self, teamId, sessionId)
  loginfo("TeamServer:ReqUpdatePlatformSessionID", "teamId", teamId, "sessionId", sessionId)

  local function fCSTeamSessionUpdateTRes(res)
    if res.result ~= 0 then
      loginfo("TeamServer:ReqUpdatePlatformSessionID failed", "result", res.result, "sessionId", sessionId)
    else
      loginfo("TeamServer:ReqUpdatePlatformSessionID success", "teamId", teamId, "sessionId", sessionId)
    end
  end

  local req = pb.CSTeamSessionUpdateTReq:New()
  req.team_id = teamId
  req.session = sessionId
  req:Request(fCSTeamSessionUpdateTRes, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 1941-1950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqUpdatePackQuest]
TeamServer.ReqUpdatePackQuest = function(self, teamId, updateType, packIds)
  loginfo("TeamServer:ReqUpdatePackQuest", "teamId", teamId, "updateType", updateType)
  if packIds then
    logtable(packIds, true)
  end
  local req = pb.CSTeamUpdatePackQuestTReq:New()
  req.team_id = teamId or Server.TeamServer:GetTeamID()
  req.PackQuestID = packIds or Server.LitePackServer:GetAllDownloadedQuestIDs()
  req.update_pack_quest_type = updateType or TeamUpdatePackQuestType.TeamUpdatePackQuestJoinTeam
  logwarning("TeamServer:ReqUpdatePackQuest 上报的QuestID个数", #req.PackQuestID)
  req:Request(nil, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 1952-1963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CancelTeamMatching]
TeamServer.CancelTeamMatching = function(self)
  loginfo("TeamServer:CancelTeamMatching")
  local req = pb.CSTeamCancelMatchTReq:New()
  req.TeamID = self:GetTeamID()
  req:Request(function(res)
    if res.result ~= 0 then
      return
    end
    Server.MatchServer:EndMatching()
  end)
end

-- Original source @TeamServer.lua, lines 1965-1976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CancelPersonMatching]
TeamServer.CancelPersonMatching = function(self)
  loginfo("TeamServer:CancelPersonMatching")
  local req = pb.CSRoomMatchQuitAllocReq:New()
  req.is_timeout = false
  req:Request(function(res)
    if res.result ~= 0 then
      return
    end
    Server.MatchServer:EndMatching()
  end)
end

-- Original source @TeamServer.lua, lines 1978-1979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendPersonMatching]
TeamServer.SendPersonMatching = function(self)
end

-- Original source @TeamServer.lua, lines 1985-2126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendPersonMatchingWithParams]
TeamServer.SendPersonMatchingWithParams = function(self, mode_infos, isAddMember, spawnPoint, groupId)
  local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(mode_infos)
  logwarning("TeamServer:SendPersonMatchingWithParams", self._bEnableRankMatch, groupId, gameMode, matchIdStr)
  if self._isSendingPersonMatching or self._isSendingCancelMatching then
    logerror("TeamServer:SendPersonMatchingWithParams, please wait req response!!!", "isSendingPersonMatching", self._isSendingPersonMatching, "isSendingCancelMatching", self._isSendingCancelMatching)
    return
  end
  self.Events.evtSendSecondLanguage:Invoke()
  self._isSendingPersonMatching = true
  self._isSendingPersonMatchingDelayHandle = Timer.DelayCall(3, function()
    self._isSendingPersonMatching = nil
  end)
  if mode_infos == nil or #mode_infos == 0 then
    log("传入的地图列表不应为空")
    return
  end
  local whiteListErrorShow = {
    Err.TeamEquipNotEnough,
    Err.DepositPropNotAllowedIntoDS,
    Err.TeamMemberNotReady
  }
  local modeInfo = mode_infos[1]
  local addMemberType = modeInfo.add_member_type
  if addMemberType == MapBoardAddMemberType.MustAddMember then
    logerror("TeamServer:SendPersonMatchingWithParams, isAddMember true by must", isAddMember, self:GetAutoMatchTeamMates())
    isAddMember = true
  elseif addMemberType == MapBoardAddMemberType.MustNotAddMember then
    logerror("TeamServer:SendPersonMatchingWithParams, isAddMember false by must not", isAddMember, self:GetAutoMatchTeamMates())
    isAddMember = false
  end
  logerror("TeamServer:SendPersonMatchingWithParams, isAddMember", isAddMember, self:GetAutoMatchTeamMates())
  if IsMobile() then
    local bPakMaybeNeedFix = Module.LitePackage:GetCantReportReason()
    if bPakMaybeNeedFix then
      Module.CommonTips:ShowSimpleTip(Module.LitePackage.Config.Loc.LITE_PAK_CHECK_PAK_DAMAGE)
      logwarning("TeamServer:SendPersonMatchingWithParams bPakMaybeNeedFix == true")
    end
  end
  local req = pb.CSRoomMatchStartAllocReq:New()
  req.mode_infos = mode_infos
  req.is_add_member = isAddMember
  req.group_id = groupId
  req.is_ranked_match = self._bEnableRankMatch
  req.pack_quest_id = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req:Request(function(res)
    Timer.CancelDelay(self._isSendingPersonMatchingDelayHandle)
    self._isSendingPersonMatching = nil
    if res.result == 0 then
      logwarning("TeamServer:SendPersonMatchingWithParams_Success", res.client_group)
      if res.client_group then
        Server.MatchServer:SetClientGroup(res.client_group)
      else
        Server.MatchServer:SetClientGroup(0)
      end
      Server.MatchServer:SetMatchTimeInfo(res)
      Server.MatchServer:StartMatching()
      if IsConsole() then
        self:ShowCrossPlatfromTipsByCode(res.client_group, "MatchClientGroup")
      end
      local myInfo = self:GetMyInfo()
      self.Events.evtReadyStateChanged:Invoke(myInfo.PlayerID)
      DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.MatchRes, EReportStatusCode.Success, res.result, "")
    else
      logerror("TeamServer:SendPersonMatchingWithParams_Failed", "result", res.result)
      if not res.result then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.NetInvalidOutTime, 3)
      elseif res.result == -1 then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReqTimeOut .. res.result, 3)
      elseif res.result == Err.StateInMatch then
        self:ForceTriggerReconnect()
      elseif res.result == Err.MatchGateCheckEquipPriceFailed then
        self:ForceTriggerReconnect()
        Server.ShopServer:ForceUpdateDynamicGuidePrice()
      elseif res.result == Err.MatchGatePunishFailed and res.ntf then
        logwarning("TeamServer:SendPersonMatchingWithParams MatchGatePunishFailed", res.result)
        self.Events.evtMatchGatePunishFailed:Invoke(res.ntf)
      elseif res.result == Err.MatchGateRankedMatchNotUnlock then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.RankLevelLimit)
      elseif res.result == Err.MatchGateAddMemberNotMeetCondition then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.CantAddMember)
      elseif res.result == Err.MatchGateEquip15CollectionUpLimit then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.CantTakeHeavyValueProps)
      elseif res.result == Err.MatchGateRankedMatchStopped then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.SeasonStopped)
      elseif res.result == Err.MatchGateCommanderMatchStopped then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.SeasonStopped)
      elseif res.result == Err.MatchGateCheckTickPriceFailed then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.MoneyNotEnough)
      elseif res.result == Err.DepositEntryPropLevelLimit then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.EquipLevelLimit)
      elseif res.result == Err.DepositEntryPropNightVisionLimit or res.result == Err.DepositEntryPropThermalImagingLimit then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.TakeNotAllowNightEquip)
      elseif res.result == Err.MatchGateForbidRankByReputation then
        self:TriggerReputationErrorTipsIfNeed(res.result, {}, true)
      elseif res.result == Err.MatchGateForbidTeamByReputation then
        self:TriggerReputationErrorTipsIfNeed(res.result, {}, true)
      elseif res.result == Err.MatchGatePackQuestMiss then
        self.Events.evtMatchGatePackQuestMiss:Invoke()
      elseif res.result == Err.MatchGateBanTooManyMaps then
        self.Events.evtMatchGateBanTooManyMaps:Invoke()
      elseif res.result == Err.MatchGateFaceVerifyRequired then
        self.Events.evtFaceCheck:Invoke(res.face_verify_url)
      elseif res.result == Err.MatchGateSecurityVerificationRequired then
        self.Events.evtSecurityCheck:Invoke(res.security_verify_url)
      elseif res.result == Err.MatchGateCaptchaVerificationRequired then
        self.Events.evtCaptchaCheck:Invoke()
      elseif res.result == Err.MatchRepeatedAlloc or res.result == Err.StateInAllocMatch then
        self.Events.evtAlreadyEnterMatch:Invoke()
        self:SendCancelMatching(nil, true)
      elseif res.result == Err.RollsvrRegisterNoFindRegister then
        if Server.LobbySOLChallengeServer:GetHasRegistered() then
          Server.LobbySOLChallengeServer:FetchChallengeConfig()
          local newMatchMode = Server.GameModeServer:GetUnknownGameMode()
          Server.GameModeServer:SetMatchMode(newMatchMode)
          Server.GameModeServer:SetMatchModes({newMatchMode})
        end
      elseif res.result == Err.TeamPeakMatchUnsettledOverLimit then
        self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.PeakRankNotSettleLimit)
      end
      DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.MatchRes, EReportStatusCode.Failed, res.result, "")
      self.Events.evtReportMatchFailedLog:Invoke(res.result)
    end
  end, {
    bBuildEmptyRecv = true,
    iDefaultSendNum = 1,
    bNeedResendAfterReconnected = false,
    bShowErrTip = true,
    whiteListErrorShow = whiteListErrorShow,
    bEnableHighFrequency = true
  })
  DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.Start, EReportStatusCode.Success, 0, "")
end

-- Original source @TeamServer.lua, lines 2129-2304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendTeamMatching]
TeamServer.SendTeamMatching = function(self, bIsForceStartMatch)
  local teamInfo = self:GetTeamInfos()
  local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(teamInfo and teamInfo.Modes)
  logwarning("TeamServer:SendTeamMatching", self._bEnableRankMatch, teamInfo and teamInfo.GroupID, gameMode, matchIdStr)
  if (self._isSendingTeamMatching or self._isSendingCancelMatching) and not bIsForceStartMatch then
    logerror("TeamServer:SendTeamMatching, please wait req response!!!", "isSendingTeamMatching", self._isSendingTeamMatching, "isSendingCancelMatching", self._isSendingCancelMatching)
    return
  end
  self.Events.evtSendSecondLanguage:Invoke()
  self._isSendingTeamMatching = true
  self._isSendingTeamMatchingDelayHandle = Timer.DelayCall(3, function()
    self._isSendingTeamMatching = nil
  end)
  if not self:IsCaptial() then
    logerror("TeamServer:SendTeamMatching, not captial!!!")
    local fOnGetStateInfo = CreateCallBack(function(self, res)
      if res.result == 0 and not Server.AccountServer:IsInTeam() then
        self:ClearTeamInfos()
      end
    end, self)
    Server.AccountServer:GetStateInfo(fOnGetStateInfo)
    return
  end
  bIsForceStartMatch = bIsForceStartMatch or false
  local whiteListErrorShow = {
    Err.TeamEquipNotEnough,
    Err.DepositPropNotAllowedIntoDS,
    Err.TeamMemberNotReady
  }
  local matchMode = GameModeSvr:GetMatchMode()
  local worldEntCfg = GameModeSvr:GetWorldEntranceCfgByGameMode()
  local isAddMember = self:GetAutoMatchTeamMates()
  local modeInfo = matchMode
  local addMemberType = modeInfo.add_member_type
  if addMemberType == MapBoardAddMemberType.MustAddMember then
    logerror("TeamServer:SendTeamMatching, isAddMember true by must", isAddMember)
    isAddMember = true
  elseif addMemberType == MapBoardAddMemberType.MustNotAddMember then
    logerror("TeamServer:SendTeamMatching, isAddMember false by must not", isAddMember)
    isAddMember = false
  end
  logerror("TeamServer:SendTeamMatching, isAddMember", isAddMember, self:GetAutoMatchTeamMates())

  local function handleSendTeamMatching()
    local req = pb.CSTeamStartMatchTReq:New()
    req.TeamID = self:GetTeamID()
    req.IsAddMember = isAddMember
    req.Raid_ID = matchMode.raid_id
    req.rule = matchMode.game_rule
    req.spawn_point = worldEntCfg and worldEntCfg.StartSpotGroup or 0
    req.IsRankedMatch = self._bEnableRankMatch
    req.IsForceStartMatch = bIsForceStartMatch
    req:Request(function(res)
      Timer.CancelDelay(self._isSendingTeamMatchingDelayHandle)
      self._isSendingTeamMatching = nil
      if res.result == 0 then
        logwarning("TeamServer:SendTeamMatching Success")
        Server.MatchServer:SetMatchTimeInfo(res)
        Server.MatchServer:StartMatching()
        local myInfo = self:GetMyInfo()
        self.Events.evtReadyStateChanged:Invoke(myInfo.PlayerID)
        return
      else
        logerror("TeamServer:SendTeamMatching Failed", res.result)
        if not res.result then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.NetInvalidOutTime, 3)
        elseif res.result == -1 then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ReqTimeOut .. res.result, 3)
        elseif res.result == Err.StateInMatch then
          self:ForceTriggerReconnect()
        elseif res.result == Err.MatchGateCheckEquipPriceFailed then
          self:ForceTriggerReconnect()
        elseif res.result == Err.TeamStateInvalid then
          self:ForceTriggerReconnect()
        elseif res.result == Err.MatchGateRankedMatchNotUnlock then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.RankLevelLimit, res.CheckFailedPlayerIds)
        elseif res.result == Err.MatchGateAddMemberNotMeetCondition then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.CantAddMember, res.CheckFailedPlayerIds)
        elseif res.result == Err.MatchGateEquip15CollectionUpLimit then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.CantTakeHeavyValueProps, res.CheckFailedPlayerIds)
        elseif res.result == Err.MatchGateCheckPlayerAreaNotEqual then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.PlayerAreaLimit, res.CheckFailedPlayerIds)
        elseif res.result == Err.MatchGateRankedMatchStopped then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.SeasonStopped)
        elseif res.result == Err.MatchGateCommanderMatchStopped then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.SeasonStopped)
        elseif res.result == Err.MatchGateCheckTickPriceFailed then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.MoneyNotEnough, res.CheckFailedPlayerIds)
        elseif res.result == Err.DepositEntryPropLevelLimit then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.EquipLevelLimit, res.CheckFailedPlayerIds)
        elseif res.result == Err.DepositEntryPropNightVisionLimit or res.result == Err.DepositEntryPropThermalImagingLimit then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.TakeNotAllowNightEquip, res.CheckFailedPlayerIds)
        elseif res.result == Err.MatchGateForbidRankByReputation then
          self:TriggerReputationErrorTipsIfNeed(res.result, res.CheckReputationFailedPlayerIds)
        elseif res.result == Err.MatchGateForbidTeamByReputation then
          self:TriggerReputationErrorTipsIfNeed(res.result, res.CheckReputationFailedPlayerIds)
        elseif res.result == Err.MatchGatePackQuestMiss then
          self.Events.evtMatchGatePackQuestMiss:Invoke()
        elseif res.result == Err.MatchGateBanTooManyMaps then
          self.Events.evtMatchGateBanTooManyMaps:Invoke()
        elseif res.result == Err.MatchGateFaceVerifyRequired then
          self.Events.evtFaceCheck:Invoke(res.face_verify_url)
        elseif res.result == Err.TeamNeedFaceVerify then
          self.Events.evtFaceCheck:Invoke(res.face_verify_url)
        elseif res.result == Err.TeamNeedSecurityVerification then
          self.Events.evtSecurityCheck:Invoke(res.security_verify_url)
        elseif res.result == Err.MatchGateSecurityVerificationRequired then
          self.Events.evtSecurityCheck:Invoke(res.security_verify_url)
        elseif res.result == Err.MatchGateCaptchaVerificationRequired then
          self.Events.evtCaptchaCheck:Invoke()
        elseif res.result == Err.TeamNeedCaptchaVerify then
          self.Events.evtCaptchaCheck:Invoke()
        elseif res.result == Err.MatchRepeatedAlloc or res.result == Err.StateInAllocMatch then
          self.Events.evtAlreadyEnterMatch:Invoke()
          self:SendCancelMatching(nil, true)
        elseif res.result == Err.RollsvrRegisterNoFindRegister then
          if Server.LobbySOLChallengeServer:GetHasRegistered() then
            Server.LobbySOLChallengeServer:FetchChallengeConfig()
            if not self:IsMember() then
              if self:IsCaptial() then
                self:AsyncChangeTeamMatchMode(self:GetTeamID(), {
                  Server.GameModeServer:GetUnknownGameMode()
                }, self:GetAutoMatchTeamMates())
              else
                local newMatchMode = Server.GameModeServer:GetUnknownGameMode()
                Server.GameModeServer:SetMatchMode(newMatchMode)
                Server.GameModeServer:SetMatchModes({newMatchMode})
              end
            end
          end
        elseif res.result == Err.TeamPeakMatchUnsettledOverLimit then
          self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.PeakRankNotSettleLimit)
        end
        if res.result == Err.TeamPlayerNotExist or res.result == Err.TeamNotExist then
          self:ClearTeamInfos()
          if not self:IsInTeam() then
            self:CreateTeam()
          end
        end
        if res.result == Err.MatchGatePunishFailed and res.ntf then
          logwarning("TeamServer:SendTeamMatching MatchGatePunishFailed", res.result)
          self.Events.evtMatchGatePunishFailed:Invoke(res.ntf)
        end
        DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.MatchRes, EReportStatusCode.Failed, res.result, "")
        self.Events.evtReportMatchFailedLog:Invoke(res.result)
      end
    end, {
      bBuildEmptyRecv = true,
      iDefaultSendNum = 1,
      bNeedResendAfterReconnected = false,
      maxWaitTime = 3,
      bShowLoading = true,
      bShowErrTip = true,
      whiteListErrorShow = whiteListErrorShow,
      bEnableHighFrequency = true
    })
    DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.Start, EReportStatusCode.Success, 0, "")
  end

  if IsHD() then
    self.Events.evtCanSendTeamMatchWitchCurrentTeamMembers:Invoke(function(res)
      if res then
        handleSendTeamMatching()
      end
    end)
  else
    handleSendTeamMatching()
  end
end

-- Original source @TeamServer.lua, lines 2306-2309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsSendingMatching]
TeamServer.IsSendingMatching = function(self)
  loginfo("TeamServer:IsSendingMatching")
  return self._isSendingPersonMatching or self._isSendingTeamMatching
end

-- Original source @TeamServer.lua, lines 2311-2376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:TriggerReputationErrorTipsIfNeed]
TeamServer.TriggerReputationErrorTipsIfNeed = function(self, resResult, resFailedPlayerIds, isSingle)
  isSingle = setdefault(isSingle, false)
  local targetLoc = ServerTipCode.CanNotParticipateRank
  if resResult == Err.MatchGateForbidTeamByReputation then
    targetLoc = ServerTipCode.CanNotParticipateTeamGame
  end
  local targetDisplayText = ""
  if isSingle then
    targetDisplayText = StringUtil.Key2StrFormat(targetLoc, {
      firstName = "",
      secondName = "",
      thirdName = "",
      suffixSpace = ""
    })
    LuaGlobalEvents.evtServerShowTip:Invoke(targetDisplayText)
    return
  end
  logerror("TriggerReputationErrorTipsIfNeed", resResult)
  local playerNum = #resFailedPlayerIds
  if playerNum <= 0 then
    return
  end
  local firstPlayerName = ""
  local secondPlayerName = ""
  local thirdPlayerName = ""
  if playerNum == 1 then
    local playerId = resFailedPlayerIds[1]
    local detailName = self.teamInfos.Members[playerId].PlayerName or ""
    firstPlayerName = detailName or ""
  else
    firstPlayerName = self.teamInfos.Members[resFailedPlayerIds[1]].PlayerName or ""
    secondPlayerName = self.teamInfos.Members[resFailedPlayerIds[2]].PlayerName or ""
    thirdPlayerName = self.teamInfos.Members[resFailedPlayerIds[3]].PlayerName or ""
    if firstPlayerName and secondPlayerName then
      firstPlayerName = firstPlayerName .. "、"
    end
    if secondPlayerName and thirdPlayerName then
      secondPlayerName = secondPlayerName .. "、"
    end
  end
  targetDisplayText = StringUtil.Key2StrFormat(targetLoc, {
    firstName = firstPlayerName,
    secondName = secondPlayerName,
    thirdName = thirdPlayerName,
    suffixSpace = "  "
  })
  LuaGlobalEvents.evtServerShowTip:Invoke(targetDisplayText)
end

-- Original source @TeamServer.lua, lines 2378-2403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendMatchReady]
TeamServer.SendMatchReady = function(self, bIsReady, fCallback)
  if not self:IsInTeam() or self:IsCaptial() then
    return
  end
  local req = pb.CSTeamSetReadyTReq:New()
  req.TeamID = self:GetTeamID()
  req.Ready = bIsReady
  req:Request(function(res)
    if res.result == 0 then
      if fCallback then
        fCallback()
      end
    elseif res.result == Err.TeamNeedFaceVerify then
      self.Events.evtFaceCheck:Invoke(res.face_verify_url)
    elseif res.result == Err.TeamNeedSecurityVerification then
      self.Events.evtSecurityCheck:Invoke(res.security_verify_url)
    elseif res.result == Err.TeamNeedCaptchaVerify then
      self.Events.evtCaptchaCheck:Invoke()
    elseif res.result == Err.TeamPeakMatchUnsettledOverLimit then
      self.Events.evtMatchFailedTip:Invoke(EMatchFailedReason.PeakRankNotSettleLimit)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 2405-2459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendCancelMatching]
TeamServer.SendCancelMatching = function(self, fCallback, needErrorLog)
  loginfo("TeamServer:SendCancelMatching")
  if needErrorLog then
    logerror("TeamServer:SendCancelMatching")
  end
  if self._isSendingPersonMatching or self._isSendingTeamMatching or self._isSendingCancelMatching then
    logerror("TeamServer:SendCancelMatching, please wait req response!!!", "isSendingPersonMatching", self._isSendingPersonMatching, "isSendingTeamMatching", self._isSendingTeamMatching, "isSendingCancelMatching", self._isSendingCancelMatching)
    return
  end
  self._isSendingCancelMatching = true
  self._isSendingCancelMatchingDelayHandle = Timer.DelayCall(2, function()
    self._isSendingCancelMatching = nil
  end)

  local function fCancalMatching(res)
    logwarning("TeamServer:SendCancelMatching CSRoomMatchQuitAllocRes", "result", res.result)
    if needErrorLog then
      logerror("TeamServer:SendCancelMatching CSRoomMatchQuitAllocRes", "result", res.result)
    end
    Timer.CancelDelay(self._isSendingCancelMatchingDelayHandle)
    self._isSendingCancelMatching = nil
    if res.result == 0 then
      DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.MatchRes, EReportStatusCode.Failed, -1, "")
      Server.MatchServer:EndMatching()
      if fCallback then
        fCallback(res.result)
      end
    elseif res.result == Err.MatchCannotFindPlayer then
      self:CheckStateToEndMatching(needErrorLog)
    elseif res.result == Err.MatchCannotFindTeam then
      self:CheckStateToEndMatching(needErrorLog)
    elseif res.result == Err.StateNotMatching then
      Server.MatchServer:EndMatching()
    elseif res.result == Err.StateInMatch then
      self:ForceTriggerReconnect()
      Server.MatchServer:EndMatching()
    end
  end

  if not self:IsInTeam() then
    local req = pb.CSRoomMatchQuitAllocReq:New()
    req.is_timeout = false
    req.match_module = 2
    req:Request(fCancalMatching, {
      bBuildEmptyRecv = true,
      iDefaultSendNum = 1,
      bNeedResendAfterReconnected = false,
      bShowErrTip = true,
      bEnableHighFrequency = true
    })
  elseif self:IsCaptial() then
    local req = pb.CSTeamCancelMatchTReq:New()
    req.TeamID = self:GetTeamId()
    req:Request(fCancalMatching, {
      bBuildEmptyRecv = true,
      iDefaultSendNum = 1,
      bNeedResendAfterReconnected = false,
      bShowErrTip = true,
      bEnableHighFrequency = true
    })
  end
end

-- Original source @TeamServer.lua, lines 2461-2475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CheckStateToEndMatching]
TeamServer.CheckStateToEndMatching = function(self, needErrorLog)
  loginfo("TeamServer:CheckStateToEndMatching")
  if needErrorLog then
    logerror("TeamServer:CheckStateToEndMatching")
  end

  local function fCallback()
    if needErrorLog then
      logerror("TeamServer:CheckStateToEndMatching fCallback", Server.AccountServer:IsPlayerInMatching(), Server.AccountServer:GetPlayerState())
    end
    if not Server.AccountServer:IsPlayerInMatching() then
      Server.MatchServer:EndMatching()
    end
  end

  Server.AccountServer:GetStateInfo(fCallback)
end

-- Original source @TeamServer.lua, lines 2477-2497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_CheckedNotify]
TeamServer.CheckedNotify = function(self, dataChange)
  if not self:IsInTeam() then
    return
  end
  local bNeedsNotify = false

  local function NeedsNotify(SlotType)
    return SlotType >= ESlotType.MainWeaponLeft and SlotType <= ESlotType.MeleeWeapon or SlotType > ESlotType.EquipmentStart and SlotType < ESlotType.EquipmentEnd
  end

  for _, Prop in pairs(dataChange.prop_changes) do
    if NeedsNotify(Prop.src.pos) or NeedsNotify(Prop.dest.pos) then
      bNeedsNotify = true
      break
    end
  end
  if bNeedsNotify then
    self:SendChangeEquipNtf()
  end
end

-- Original source @TeamServer.lua, lines 2499-2508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendChangeEquipNtf]
TeamServer.SendChangeEquipNtf = function(self)
  if self:IsInTeam() then
    local ntf = pb.CSTeamEquipPositionChangeTNtf:New()
    ntf.TeamID = self:GetTeamID()
    ntf:SendNtf({bEnableHighFrequency = true})
    if ntf.TeamID == 0 then
      logerror("TeamServer:SendChangeEquipNtf teamId is 0", debug.traceback())
    end
  end
end

-- Original source @TeamServer.lua, lines 2510-2515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendTeamNotifyPrepareTReq]
TeamServer.SendTeamNotifyPrepareTReq = function(self, playerID)
  local req = pb.CSTeamNotifyPrepareTReq:New()
  req.TeamID = self:GetTeamID()
  req.MemberID = playerID
  req:Request()
end

-- Original source @TeamServer.lua, lines 2517-2523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendTeamNotifyPrepareTReqToAll]
TeamServer.SendTeamNotifyPrepareTReqToAll = function(self)
  for playerID, _ in pairs(self.teamInfos.Members) do
    if playerID ~= self:GetMyID() then
      self:SendTeamNotifyPrepareTReq(playerID)
    end
  end
end

-- Original source @TeamServer.lua, lines 2525-2531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendTeamPrepare_Refuse]
TeamServer.SendTeamPrepare_Refuse = function(self, callback)
  local req = pb.CSTeamPrepareTReq:New()
  req.TeamID = self:GetTeamID()
  req.Prepare = true
  req.Refuse = true
  req:Request(callback)
end

-- Original source @TeamServer.lua, lines 2533-2548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendTeamPrepare_Prepare]
TeamServer.SendTeamPrepare_Prepare = function(self, bIsPrepare, callback)
  if Server.MatchServer:GetIsMatching() then
    return
  end
  local req = pb.CSTeamPrepareTReq:New()
  req.TeamID = self:GetTeamID()
  req.Prepare = bIsPrepare
  req.Refuse = false
  req:Request(callback, {bShowErrTip = false})
  if bIsPrepare == false and self:IsInTeam() and not self:IsCaptial() then
    self:SendMatchReady(false)
  end
end

-- Original source @TeamServer.lua, lines 2556-2557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSMatchCheckReadyNtf]
TeamServer.OnCSMatchCheckReadyNtf = function(self, ntf)
end

-- Original source @TeamServer.lua, lines 2559-2617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamToInviteeNtf]
TeamServer.OnCSTeamToInviteeNtf = function(self, ntf)
  log("TeamServer:OnCSTeamToInviteeNtf")
  local inviterID = ntf.InviterID
  local teamID = ntf.TeamID
  local inviterName = ntf.InviterNick

  local function handleTeamToInviteeNtf()
    self._inviterPlayerInfo[inviterID] = {
      playerId = ntf.InviterID,
      playerSource = ntf.source,
      roomId = ntf.RoomID
    }
    
    local function fConfirmFunction(_teamID, _inviterID, source)
      self:Response2InviteReq(_teamID, _inviterID, true, "", source)
      LogAnalysisTool.DoSendTeamInviteAndApplyJoinResLog(source)
    end
    
    local function fRefuseFunction(_teamID, _inviterID, refuseMsg, source)
      self:Response2InviteReq(_teamID, _inviterID, false, refuseMsg, source)
      LogAnalysisTool.DoSendTeamInviteAndApplyJoinResLog(source)
    end
    
    if inviterID == Server.AccountServer:GetPlayerId() or teamID == self:GetTeamID() then
      return
    end
    log("TeamServer:OnCSTeamToInviteeNtf TeamServer bFrontEnd", Facade.GameFlowManager:CheckIsInFrontEnd())
    if self.EnterFlowType == EGameFlowStageType.Game then
      ntf.inviteType = "TeamInvite"
      self.Events.evtWhenGamingReceiveTeamInvite:Invoke(ntf, fConfirmFunction, fRefuseFunction)
    elseif not Facade.GameFlowManager:CheckIsInFrontEnd() then
      self.Events.evtReceiveTeamInvite:Invoke(ntf)
    else
      ntf.inviteType = "TeamInvite"
      self.Events.evtReceiveTeamInvite:Invoke(ntf, fConfirmFunction, fRefuseFunction)
    end
  end

  if not IsConsole() then
    handleTeamToInviteeNtf()
  else
    local inviterInfo = ntf.Inviter
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false or Server.PlatformPrivilegeServer.hasPlayOnlinePrivilege == false then
      logerror("TeamServer:OnCSTeamToInviteeNtf no communication privilege or play online privilege", inviterInfo.plat, Server.PlatformPrivilegeServer.hasCommunicationPrivilege, Server.PlatformPrivilegeServer.hasPlayOnlinePrivilege)
      return
    end
    Server.PlatformPrivilegeServer:CheckUserCommunicationPermissions(EPlatformUserPermissionType.CommunicateUsingText, false, inviterID, function(isAllowed)
      if isAllowed then
        handleTeamToInviteeNtf()
      else
        logerror("TeamServer:OnCSTeamToInviteeNtf inviter not allowed to invite", inviterID)
      end
    end)
  end
end

-- Original source @TeamServer.lua, lines 2620-2628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamCreateForLeaderAndJoinNtf]
TeamServer.OnCSTeamCreateForLeaderAndJoinNtf = function(self, ntf)
  log("TeamServer:OnCSTeamCreateForLeaderAndJoinNtf")
  if not IsConsole() then
    return
  end
  local teamInfo = ntf.Info
  self:CreateTeamForLeaderAndJoin(teamInfo)
end

-- Original source @TeamServer.lua, lines 2631-2713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CreateTeamForLeaderAndJoin]
TeamServer.CreateTeamForLeaderAndJoin = function(self, newTeamInfo)
  if not IsConsole() then
    return
  end
  log("TeamServer:CreateTeamForLeaderAndJoin from TeamInfo Id " .. newTeamInfo.TeamID .. " Leader Id " .. newTeamInfo.LeaderID)

  local function InviteeJoinTeam()
    local matchSummary = self:FetchMatchSummaryFromTeamInfo(newTeamInfo)
    loginfo("TeamServer:CreateTeamForLeaderAndJoin InviteeJoinTeam", matchSummary.groupId, matchSummary.gameMode, matchSummary.matchModeId, matchSummary.mapId)
    if Server.AccountServer:IsInRoom() then
      Server.RoomServer.Events.evtLeaveRoom:Invoke(Server.RoomServer:GetRoomId())
    end
    if self:IsInTeam() then
      local teamId = self:GetTeamID()
      self:ClearTeamInfos()
      self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId, true)
    end
    if Server.MatchServer:GetIsMatching() then
      Server.MatchServer:EndMatching()
    end
    Module.Team:EnableFakeSession(false)
    self:SetTeamInfos(newTeamInfo)
    self.Events.evtJoinTeam:Invoke(self:GetTeamID())
  end

  local function InviterCreateTeam()
    local gameMode, matchIdStr = self:FetchGameModeAndMatchIdStrFromModes(newTeamInfo and newTeamInfo.Modes)
    loginfo("TeamServer:CreateTeamForLeaderAndJoin InviterCreateTeam", newTeamInfo and newTeamInfo.GroupId, gameMode, matchIdStr)
    Module.Team:EnableFakeSession(false)
    self:SetTeamInfos(newTeamInfo)
    self:SendChangeEquipNtf()
    if IsPS5Family() then
      self.Events.evtUpdatePlatformTeamSession:Invoke()
      local sessionId = self:GetSessionID()
      Server.TeamServer:ReqUpdatePlatformSessionID(newTeamInfo.TeamID, sessionId)
    end
    self.Events.evtTeamCreated:Invoke(self:GetTeamID())
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    local curClientMatchGameMode
    if curGameFlow == EGameFlowStageType.Lobby then
      curClientMatchGameMode = MatchGameMode.TDMGameMode
    elseif curGameFlow == EGameFlowStageType.SafeHouse then
      curClientMatchGameMode = MatchGameMode.WorldGameMode
    elseif curGameFlow == EGameFlowStageType.LobbyBHD then
      curClientMatchGameMode = MatchGameMode.BlackHawkDown
    end
    if curClientMatchGameMode and gameMode and curClientMatchGameMode ~= gameMode then
      logwarning("TeamServer:CreateTeamForLeaderAndJoin InviterCreateTeam mode mismatch! client:", curClientMatchGameMode, "team:", gameMode, ", exiting team")
      self:ExitTeam()
      return
    end
    for _, memberInfo in pairs(newTeamInfo.Members) do
      local newMember = self:BuildTeamMemberInfo(memberInfo)
      self.Events.evtTeammateJoined:Invoke(newMember.PlayerID)
      if Facade.GameFlowManager:CheckIsInFrontEnd() and not self:IsMe(newMember.PlayerID) then
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamMemJoin, newMember.PlayerName))
      end
    end
  end

  if newTeamInfo.LeaderID == Server.AccountServer:GetPlayerId() then
    InviterCreateTeam()
  else
    InviteeJoinTeam()
  end
end

-- Original source @TeamServer.lua, lines 2715-2801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:Response2InviteReq]
TeamServer.Response2InviteReq = function(self, teamId, inviterId, bAgree, msg, source)
  loginfo("TeamServer:Response2InviteReq", teamId, inviterId, bAgree, msg, source)

  local function f()
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    end
  end

  local function OnCSTeamResponseInviteTRes(res)
    local matchSummary = self:FetchMatchSummaryFromTeamInfo(res.Info)
    loginfo("TeamServer:Response2InviteReq, OnCSTeamResponseInviteTRes", res.result, matchSummary.groupId, matchSummary.gameMode, matchSummary.matchModeId, matchSummary.mapId)
    local result = res.result
    if bAgree and result == 0 then
      local gameFlowTable = {
        EGameFlowStageType.SafeHouse,
        EGameFlowStageType.Lobby,
        EGameFlowStageType.LobbyBHD,
        EGameFlowStageType.ModeHall,
        EGameFlowStageType.Game,
        EGameFlowStageType.LobbySOLChallenge
      }
      local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
      if not table.contains(gameFlowTable, curGameFlow) then
        return
      end
      if Server.AccountServer:IsInRoom() then
        Server.RoomServer.Events.evtLeaveRoom:Invoke(Server.RoomServer:GetRoomId())
      end
      if self:IsInTeam() then
        local teamId = self:GetTeamID()
        self:ClearTeamInfos()
        self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId, true)
      end
      if Server.MatchServer:GetIsMatching() then
        self:SendCancelMatching()
      end
      self:SetTeamInfos(res.Info, f)
      self.Events.evtJoinTeam:Invoke(self:GetTeamID())
    elseif result == Err.TeamAlreadyInTeam then
      self:UpdateTeamInfos(teamId)
    elseif result == Err.TeamRollNotRegister then
      self.Events.evtTeamRollNotRegister:Invoke(nil, function()
        self:Response2InviteReq(teamId, inviterId, bAgree, msg, source)
      end)
    elseif IsPS5Family() then
      self.Events.evtDestroyPlatformTeamSession:Invoke()
    end
  end

  local req = pb.CSTeamResponseInviteTReq:New()
  req.TeamID = teamId
  req.InviterID = inviterId
  req.IsAgree = bAgree
  req.RefuseMessage = msg or ""
  req.source = source or 0
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req.InviteeGameMode = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and 2 or 1
  if source == TeamInviteSource.FromWorldChat then
    req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
  end
  if self._inviterPlayerInfo[inviterId] then
    req.RoomID = self._inviterPlayerInfo[inviterId].roomId
    self._inviterPlayerInfo[inviterId] = nil
  end
  logwarning("TeamServer:Response2InviteReq 上报的QuestID个数", #req.PackQuestID)
  req:Request(OnCSTeamResponseInviteTRes, {bNeedResendAfterReconnected = true})
end

-- Original source @TeamServer.lua, lines 2803-2814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:FetchMatchSummaryFromTeamInfo]
TeamServer.FetchMatchSummaryFromTeamInfo = function(self, teamInfo)
  local groupId = teamInfo and teamInfo.GroupID
  local matchModes = teamInfo and teamInfo.Modes
  local matchMode1 = matchModes and matchModes[1]
  local mapInfo = {
    groupId = groupId,
    gameMode = matchMode1 and matchMode1.game_mode,
    matchModeId = matchMode1 and matchMode1.match_mode_id,
    mapId = matchMode1 and matchMode1.map_id
  }
  return mapInfo
end

-- Original source @TeamServer.lua, lines 2816-2830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamPrepareNtf]
TeamServer.OnCSTeamPrepareNtf = function(self, ntf)
  local teamMates = self.teamInfos.Members
  for _, memberInfo in pairs(teamMates) do
    if not self:IsCaptial(memberInfo.PlayerID) and not self:HasState(memberInfo.State, TeamMemberState.MemPrepare) then
      self:AddWaitPrepareState(memberInfo.PlayerID)
      self.Events.evtTeammateStateChanged:Invoke(memberInfo.PlayerID)
    end
  end
  if not self:IsCaptial() and ntf.Prepare then
    self.Events.evtReceiveTeamPrepare:Invoke()
  end
end

-- Original source @TeamServer.lua, lines 2832-2855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamPrepareEventNtf]
TeamServer.OnCSTeamPrepareEventNtf = function(self, ntf)
  if ntf.event == TeamEvent.TeamNotifyPrepare then
    local memberInfo = self:FindMember(ntf.MemberID)
    if memberInfo then
      if not self:HasState(memberInfo.State, TeamMemberState.MemPrepare) then
        self:AddWaitPrepareState(memberInfo.PlayerID)
        self.Events.evtTeammateStateChanged:Invoke(memberInfo.PlayerID)
      end
      if self:GetMyID() == ntf.MemberID then
        self.Events.evtReceiveTeamPrepare:Invoke(self:IsCaptial(memberInfo.PlayerID) and memberInfo.PlayerName or nil)
      end
    end
  elseif ntf.event == TeamEvent.TeamRefusePrepare then
    local memberInfo = self:FindMember(ntf.MemberID)
    if memberInfo then
      self:RemoveWaitPrepareState(ntf.MemberID)
      self.Events.evtTeammateStateChanged:Invoke(ntf.MemberID)
      if self:GetMyID() ~= ntf.MemberID then
        LuaGlobalEvents.evtServerShowTip:Invoke(memberInfo.PlayerName .. ServerTipCode.RefuseJoinPrepare)
      end
    end
  end
end

-- Original source @TeamServer.lua, lines 2857-2863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:AddTeammateState]
TeamServer.AddTeammateState = function(self, memberID, teamstate)
  local memberInfo = self:FindMember(memberID)
  if memberInfo then
    memberInfo.State = memberInfo.State | teamstate
    self.Events.evtTeammateStateChanged:Invoke(memberInfo.PlayerID)
  end
end

-- Original source @TeamServer.lua, lines 2865-2892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamResponseInviteNtf]
TeamServer.OnCSTeamResponseInviteNtf = function(self, ntf)
  log("TeamServer:OnCSTeamResponseInviteNtf")
  local inviteID = ntf.Invitee.player_id
  if isvalid(self._delayTimerHandle) and isvalid(self._delayTimerHandle[inviteID]) then
    self._delayTimerHandle[inviteID]:Stop()
    self._delayTimerHandle[inviteID]:Release()
    self._delayTimerHandle[inviteID] = nil
  end
  if self._invitePlayerID[inviteID] then
    self._invitePlayerID[inviteID] = nil
    self.Events.evtTeamRecievePlayerRes:Invoke(inviteID)
  end
  local playerInfo = self._inviteePlayerInfo[inviteID]
  if playerInfo then
    if ntf.IsAgree then
      LogAnalysisTool.DoSendLobbyTeamJoinLog(Server.AccountServer:GetPlayerId(), playerInfo.playerSource, playerInfo.roomId)
    end
    self._inviteePlayerInfo[inviteID] = nil
  end
  if ntf.IsAgree then
    return
  end
  local playerName = ntf.InviteeNick
  LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.TeamRefuse, playerName))
end

-- Original source @TeamServer.lua, lines 2894-2902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamBaseInfoChangeNtf]
TeamServer.OnCSTeamBaseInfoChangeNtf = function(self, ntf)
  local typeString = changeTypetoString(ntf.Type)
  logwarning("TeamServer:OnCSTeamBaseInfoChangeNtf", "type", typeString)
  local changeType = ntf.Type
  if self.baseInfoChangedHandlers[changeType] then
    self.baseInfoChangedHandlers[changeType](self, ntf)
  end
end

-- Original source @TeamServer.lua, lines 2904-2916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamMemberChangeNtf]
TeamServer.OnCSTeamMemberChangeNtf__L2904_2916 = function(self, ntf)
  local typeString = changeTypetoString(ntf.Type)
  logwarning("TeamServer:OnCSTeamMemberChangeNtf", "type", typeString, "Player", ntf.Member.PlayerID)
  local changeType = ntf.Type
  if self.memberChangedHandlers[changeType] then
    self.memberChangedHandlers[changeType](self, ntf)
  end
end

-- Original source @TeamServer.lua, lines 2919-2940.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamMemberBatchChangeNtf]
TeamServer.OnCSTeamMemberBatchChangeNtf = function(self, ntf)
  local typeString = changeTypetoString(ntf.Type)
  logwarning("TeamServer:OnCSTeamMemberBatchChangeNtf", "type", typeString)
  if ntf.TeamID == self:GetTeamID() then
    local newMemberInfos = ntf.MemberInfos
    local changeType = ntf.Type
    logwarning("[darc]", "TeamServer:OnCSTeamMemberBatchChangeNtf", changeType)
    if self.memberChangedHandlers[changeType] then
      local fHandler = self.memberChangedHandlers[changeType]
      for _, member in ipairs(newMemberInfos) do
        local customNtf = {
          Member = member,
          LeaderID = ntf.LeaderID,
          TeamID = ntf.TeamID,
          Type = ntf.Type
        }
        fHandler(self, customNtf)
      end
    end
  end
end

-- Original source @TeamServer.lua, lines 2942-2945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSMatchWaitDSNtf]
TeamServer.OnCSMatchWaitDSNtf = function(self, _)
end

-- Original source @TeamServer.lua, lines 2947-2949.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamApplyLeaderNtf]
TeamServer.OnCSTeamApplyLeaderNtf = function(self)
  self.Events.evtCaptialChanged:Invoke()
end

-- Original source @TeamServer.lua, lines 2951-2957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSTeamApplyLeaderResponseNtf]
TeamServer.OnCSTeamApplyLeaderResponseNtf = function(self, ntf)
  local agreeYouToBeCaptial = ntf.IsAgree
  if agreeYouToBeCaptial then
    self:SetCapitalID(Server.AccountServer:GetPlayerId())
    self.Events.evtCaptialChanged:Invoke()
  end
end

-- Original source @TeamServer.lua, lines 2959-2966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSRoomMatchTimeoutNtf]
TeamServer.OnCSRoomMatchTimeoutNtf = function(self, ntf)
  logwarning("TeamServer:CSRoomMatchTimeoutNtf", ntf.result)
  Facade.ProtoManager:ManuelHandleErrCode(ntf)
  Server.MatchServer:EndMatching()
  self.Events.evtEndMatchReturnSOLMoney:Invoke()
  DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Match, EMatchFlow.MatchIng, EReportStatusCode.Failed, ntf.result, "")
end

-- Original source @TeamServer.lua, lines 2968-2970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:OnCSDepositChangeNtf]
TeamServer.OnCSDepositChangeNtf = function(self, ntf)
  self:_CheckedNotify(ntf.deposit_change)
end

-- Original source @TeamServer.lua, lines 2973-2988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnCSDepositChangeNtf]
TeamServer.OnCSDepositChangeNtf__L2973_2988 = function(self, ntf)
  if ntf.deposit_change.reason == ePropChangeReason.DepositCancelMatchReturnFee then
    if #ntf.deposit_change.currency_changes > 0 then
      self.Events.evtEndMatchReturnSOLMoney:Invoke()
    end
    if 0 < #ntf.deposit_change.prop_changes then
      if ntf.deposit_change.prop_changes[1].change_type == PropChangeType.Add then
        self.Events.evtEndMatchReturnSOLMoney:Invoke(false)
      elseif ntf.deposit_change.prop_changes[1].change_type == PropChangeType.ConflictToMail then
        self.Events.evtEndMatchReturnSOLMoney:Invoke()
      end
    end
  end
end

-- Original source @TeamServer.lua, lines 2990-2992.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CheckedDepositData]
TeamServer.CheckedDepositData = function(self, data)
  self:_CheckedNotify(data)
end

-- Original source @TeamServer.lua, lines 2998-3026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:AddMember]
TeamServer.AddMember = function(self, newPlayerID, newPlayerInfo)
  if not self:FindMember(newPlayerID) then
    local myPlayerID = Server.AccountServer:GetPlayerId()
    self.teamInfos.Members[newPlayerID] = newPlayerInfo
    if myPlayerID ~= newPlayerID then
      if not next(self.teamInfos.Slots) then
        table.insert(self.teamInfos.Slots, myPlayerID)
      end
      if not self:FindSeat(newPlayerID) then
        local isAdd = false
        for k, v in ipairs(self.teamInfos.Slots) do
          if v == 0 then
            isAdd = true
            self.teamInfos.Slots[k] = newPlayerID
            break
          end
        end
        if not isAdd then
          table.insert(self.teamInfos.Slots, newPlayerID)
        end
      end
      self.Events.evtTeammateDisplayChanged:Invoke(newPlayerInfo, EDisplayChangeType.Spawn)
    else
      self.teamInfos.Slots[1] = newPlayerID
    end
  else
    logerror("Try to Add a existed member ", newPlayerID)
  end
end

-- Original source @TeamServer.lua, lines 3028-3050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:compareTables]
TeamServer.compareTables = function(self, A, B)
  local addedFields = {}
  local removedFields = {}
  for key, value in pairs(B) do
    if A[key] == nil then
      table.insert(addedFields, value)
    end
    if A[key] ~= nil and B[key] ~= nil then
      table.insert(addedFields, value)
    end
  end
  for key, value in pairs(A) do
    if B[key] == nil then
      table.insert(removedFields, value)
    end
  end
  return addedFields, removedFields
end

-- Original source @TeamServer.lua, lines 3052-3073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:UpdateMember]
TeamServer.UpdateMember = function(self, newPlayerID, newPlayerInfo)
  loginfo("TeamServer:UpdateMember", newPlayerID)
  if self:FindMember(newPlayerID) then
    local reName = false
    if self.teamInfos.Members[newPlayerID].PlayerName ~= newPlayerInfo.PlayerName then
      reName = true
    end
    local oldHeroID = self:GetPlayerHeroID(self.teamInfos.Members[newPlayerID])
    local newHeroID = self:GetPlayerHeroID(newPlayerInfo)
    local oldFashionID = self:GetPlayerFashionID(self.teamInfos.Members[newPlayerID])
    local newFashionID = self:GetPlayerFashionID(newPlayerInfo)
    local addEquips, removeEquips = self:compareTables(self.teamInfos.Members[newPlayerID].Equips, newPlayerInfo.Equips)
    self.teamInfos.Members[newPlayerID] = newPlayerInfo
    local myPlayerID = Server.AccountServer:GetPlayerId()
    self.Events.evtTeammateEquipChange:Invoke(newPlayerInfo, addEquips, removeEquips, oldHeroID ~= newHeroID or oldFashionID ~= newFashionID, reName)
  else
    logerror("Try to Update a nonexistent member ", newPlayerID)
  end
end

-- Original source @TeamServer.lua, lines 3076-3081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetPlayerHeroID]
TeamServer.GetPlayerHeroID = function(self, memberInfo)
  if memberInfo then
    return memberInfo.HeroID
  end
  return 0
end

-- Original source @TeamServer.lua, lines 3083-3092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetPlayerFashionID]
TeamServer.GetPlayerFashionID = function(self, memberInfo)
  if memberInfo then
    for k, v in pairs(memberInfo.fashion) do
      if v.slot == eHeroFashionPosition.FashionSuit then
        return v.id
      end
    end
  end
  return 0
end

-- Original source @TeamServer.lua, lines 3094-3110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:RemoveMember]
TeamServer.RemoveMember = function(self, targetPlayerID)
  loginfo("TeamServer:RemoveMember", targetPlayerID)
  if self:FindMember(targetPlayerID) then
    local myPlayerID = Server.AccountServer:GetPlayerId()
    if myPlayerID ~= targetPlayerID then
      local memberInfo = self.teamInfos.Members[targetPlayerID]
      self.teamInfos.Members[targetPlayerID] = nil
      local seat = self:FindSeat(targetPlayerID)
      self.teamInfos.Slots[seat] = 0
      self.Events.evtTeammateDisplayChanged:Invoke(memberInfo, EDisplayChangeType.Distroy)
    else
      self:ClearTeamInfos(true)
    end
  else
    logerror("Try to Remove a nonexistent member ", targetPlayerID)
  end
end

-- Original source @TeamServer.lua, lines 3120-3157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:BuildTeamMemberInfo]
TeamServer.BuildTeamMemberInfo = function(self, memberPbInfo)
  local memberEquips = {}
  for _, equipProp in pairs(memberPbInfo.Props) do
    for _, prop in pairs(equipProp.load_props) do
      local Item = ItemBase:New(prop.id, prop.num, prop.gid)
      Item:SetRawPropInfo(prop)
      memberEquips[equipProp.position] = Item
    end
  end
  local newMember = {}
  newMember.PlayerID = memberPbInfo.PlayerID
  newMember.State = memberPbInfo.State
  newMember.PlayerSimpleInfo = memberPbInfo.Info
  newMember.PlayerName = memberPbInfo.Info and memberPbInfo.Info.nick_name or ""
  newMember.HeroID = self:_ExtractMemeberHeroId(memberPbInfo.Props) or 0
  newMember.HeroName = HeroHelperTool.GetHeroName(newMember.HeroID) or ""
  newMember.Seat = memberPbInfo.Seat
  newMember.JoinTimestamp = memberPbInfo.JoinTimestamp
  newMember.EquipPrice = memberPbInfo.EquipPrice
  newMember.PackQuestID = memberPbInfo.PackQuestID
  newMember.fashion = memberPbInfo.fashion
  newMember.accessories = memberPbInfo.accessorise
  newMember.Equips = memberEquips
  newMember.PicUrl = memberPbInfo.Info.pic_url
  newMember.Level = memberPbInfo.Info.level
  newMember.SeasonLevel = memberPbInfo.Info.season_lvl
  return newMember
end

-- Original source @TeamServer.lua, lines 3181-3186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetTeamDSInfo]
TeamServer.SetTeamDSInfo = function(self, ip, port, roomId, token)
  self.teamInfos.DSTextualIP = ip
  self.teamInfos.DSPort = port
  self.teamInfos.DSRoomID = roomId
  self.teamInfos.Token = token
end

-- Original source @TeamServer.lua, lines 3188-3241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetTeamInfos]
TeamServer.SetTeamInfos = function(self, newTeamInfos, fCallback)
  if not newTeamInfos then
    self:ClearTeamInfos()
    return
  end
  local info = "dstextualip " .. tostring(newTeamInfos.DSTextualIP) .. ","
  info = info .. "port " .. tostring(newTeamInfos.DSPort) .. ","
  info = info .. "roomId " .. tostring(newTeamInfos.DSRoomID) .. ","
  info = info .. "Token " .. tostring(newTeamInfos.Token) .. ","
  self:ResetTeamInfos()
  self:SetTeamID(newTeamInfos.TeamID)
  self:SetSessionId(newTeamInfos.Session)
  self:SetCrossplayState(newTeamInfos.cross_play_state)
  self:SetCapitalID(newTeamInfos.LeaderID)
  local matchId = self:_FetchLegacyModeID(newTeamInfos.Modes)
  self:SetTeamMatchID(matchId)
  self:SetMembers(newTeamInfos.Members)
  Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_InTeam)
  self:SetTeamMatchMode(newTeamInfos.Modes, newTeamInfos.AddMemberType, newTeamInfos.spawn_point, newTeamInfos.GroupID)
  self:SetTeamState(newTeamInfos.State)
  self:SetAutoMatchTeamMates(newTeamInfos.IsAddMember)
  self:SetTeamDSInfo(newTeamInfos.DSTextualIP, newTeamInfos.DSPort, newTeamInfos.DSRoomID, newTeamInfos.Token)
  self:SetBHDOpenQuickJoinMode(newTeamInfos.IsOpenQuickJoin)
  GameModeSvr:SetMatchID(matchId or 0)
  local oldRankState
  if self.teamInfos.Mode and self.teamInfos.Mode.game_mode == MatchGameMode.TDMGameMode then
    loginfo(string.format("[HallPrepareRegion] TeamServer SetTeamInfos EnableMPRankMatch:%s", tostring(newTeamInfos.IsRankedMatch)))
    oldRankState = self:GetEnableMPRankMatch()
    self:EnableMPRankMatch(newTeamInfos.IsRankedMatch)
  else
    loginfo(string.format("[HallPrepareRegion] TeamServer SetTeamInfos EnableSOLRankMatch :%s", tostring(newTeamInfos.IsRankedMatch)))
    oldRankState = self:GetEnableSOLRankMatch()
    self:EnableSOLRankMatch(newTeamInfos.IsRankedMatch)
  end
  if self:IsMember() then
    loginfo(string.format("[HallPrepareRegion] TeamServer SetTeamInfos player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(self._bEnableRankMatch)))
    self.Events.evtRankMatchChanged:Invoke(self._bEnableRankMatch, oldRankState)
  end
  local matchMode = {}
  deepcopy(matchMode, newTeamInfos.Modes[1] or {})
  matchMode.add_member_type = newTeamInfos.AddMemberType
  matchMode.spawn_point = newTeamInfos.spawn_point
  GameModeSvr:SetMatchMode(matchMode)
  GameModeSvr:SetMatchModes(newTeamInfos.Modes)
  self:SendChangeEquipNtf()
  self.Events.evtTeamInfosUpdated:Invoke(newTeamInfos.TeamID)
  if newTeamInfos.RecruitmentState and newTeamInfos.Filter then
    self.Events.evtOnTeamRecruitmentStateChanged:Invoke(newTeamInfos.RecruitmentState, newTeamInfos.Filter)
  end
  if fCallback then
    fCallback()
  end
end

-- Original source @TeamServer.lua, lines 3243-3264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ClearTeamInfos]
TeamServer.ClearTeamInfos = function(self, keepMatchModes)
  loginfo("TeamServer:ClearTeamInfos", keepMatchModes)
  local teamMemberInfos = self.teamInfos.Members
  local myPlayerID = Server.AccountServer:GetPlayerId()
  for _, memberInfo in pairs(teamMemberInfos) do
    if myPlayerID ~= memberInfo.Id then
      self.Events.evtTeammateDisplayChanged:Invoke(memberInfo, EDisplayChangeType.Distroy)
    end
  end
  local teamNum = self:GetTeamNum()
  self:ResetTeamInfos()
  if not keepMatchModes then
    Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode(), nil, 1 < teamNum)
    Server.GameModeServer:SetMatchModes({})
  end
  self:SetBHDOpenQuickJoinMode(false)
  self.InTeamWidgetTab = {}
  Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
  self.Events.evtOnTeamRecruitmentStateChanged:Invoke(TeamRecruitmentState.TeamRecruitmentStateEnd, nil)
end

-- Original source @TeamServer.lua, lines 3266-3281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:TeamSeatSortFunc]
TeamServer.TeamSeatSortFunc = function(a, b)
  if Server.AccountServer:GetPlayerId() == a.PlayerID then
    return true
  elseif Server.AccountServer:GetPlayerId() == b.PlayerID then
    return false
  end
  if Server.TeamServer:GetCapitalID() == a.PlayerID then
    return true
  elseif Server.TeamServer:GetCapitalID() == b.PlayerID then
    return false
  end
  return a.Seat < b.Seat
end

-- Original source @TeamServer.lua, lines 3283-3298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetMembers]
TeamServer.SetMembers = function(self, members)
  self.teamInfos.Members = {}
  table.sort(members, function(A, B)
    if A.PlayerID == self:GetCapitalID() then
      return true
    elseif B.PlayerID == self:GetCapitalID() then
      return false
    end
    return A.Seat < B.Seat
  end)
  for _, v in ipairs(members) do
    local newMember = self:BuildTeamMemberInfo(v)
    self:AddMember(v.PlayerID, newMember)
  end
end

-- Original source @TeamServer.lua, lines 3310-3318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetMemberById]
TeamServer.GetMemberById = function(self, memberId)
  memberId = tonumber(memberId or "")
  for _, memberInfo in pairs(self.teamInfos.Members) do
    if memberInfo.PlayerID == memberId then
      return memberInfo
    end
  end
  return nil
end

-- Original source @TeamServer.lua, lines 3322-3329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetMemberByIdStr]
TeamServer.GetMemberByIdStr = function(self, memberId)
  for _, memberInfo in pairs(self.teamInfos.Members) do
    if Luautils.GetOverInt64String(memberInfo.PlayerID) == memberId then
      return memberInfo
    end
  end
  return nil
end

-- Original source @TeamServer.lua, lines 3331-3340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetOtherMembers]
TeamServer.GetOtherMembers = function(self)
  local otherMembers = {}
  local myID = self:GetMyID()
  for _, memberInfo in pairs(self.teamInfos.Members) do
    if memberInfo.PlayerID ~= myID then
      table.insert(otherMembers, memberInfo)
    end
  end
  return otherMembers
end

-- Original source @TeamServer.lua, lines 3342-3350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_ExtractMemeberHeroId]
TeamServer.ExtractMemeberHeroId = function(self, props)
  for _, prop in pairs(props) do
    local loadProps = prop.load_props
    for _, loadProp in pairs(loadProps) do
      local heroId = tostring(loadProp.id)
      if HeroHelperTool.IsHeroId(heroId) then
        return heroId
      end
    end
  end
end

-- Original source @TeamServer.lua, lines 3352-3355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:UpdateCaptial]
TeamServer.UpdateCaptial = function(self, newCaptialID)
  self:SetCapitalID(newCaptialID)
  self.Events.evtCaptialChanged:Invoke()
end

-- Original source @TeamServer.lua, lines 3358-3411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:TeamToInviteByMsgCenter]
TeamServer.TeamToInviteByMsgCenter = function(self, inviterID, teamID)
  log("TeamServer:TeamToInviteByMsgCenter")
  if Server.TeamServer:GetTeamNum() > 1 then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AlreadyInTeam)
    return
  end

  local function onCSTeamResponseInviteTRes(res)
    local matchSummary = self:FetchMatchSummaryFromTeamInfo(res.Info)
    loginfo("TeamServer:TeamToInviteByMsgCenter onCSTeamResponseInviteTRes", res.result, matchSummary.groupId, matchSummary.gameMode, matchSummary.matchModeId, matchSummary.mapId)
    local result = res.result
    if result and result == 0 then
      if Server.AccountServer:IsInRoom() then
        Server.RoomServer.Events.evtLeaveRoom:Invoke(Server.RoomServer:GetRoomId())
      end
      if self:IsInTeam() then
        local teamId = self:GetTeamID()
        self:ClearTeamInfos()
        self.Events.evtYouLeaveTeam:Invoke(self:GetTeamID(), teamId, true)
      end
      if Server.MatchServer:GetIsMatching() then
        Server.MatchServer:EndMatching()
      end
      self:SetTeamInfos(res.Info)
      self.Events.evtJoinTeam:Invoke(self:GetTeamID())
    elseif result == Err.TeamAlreadyInTeam then
      self:UpdateTeamInfos(teamID)
    elseif result == Err.TeamRollNotRegister then
      self.Events.evtTeamRollNotRegister:Invoke()
    end
  end

  local req = pb.CSTeamResponseInviteTReq:New()
  req.TeamID = teamID
  req.InviterID = inviterID
  req.IsAgree = true
  req.RefuseMessage = ""
  req.PackQuestID = Server.LitePackServer:GetAllDownloadedQuestIDs()
  req.InviteeGameMode = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and 2 or 1
  if self._inviterPlayerInfo[inviterID] then
    req.RoomID = self._inviterPlayerInfo[inviterID].roomId
    self._inviterPlayerInfo[inviterID] = nil
  end
  logwarning("TeamServer:TeamToInviteByMsgCenter 上报的QuestID个数", #req.PackQuestID)
  req:Request(onCSTeamResponseInviteTRes)
end

-- Original source @TeamServer.lua, lines 3414-3430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:TeamJoinByMsgCenter]
TeamServer.TeamJoinByMsgCenter = function(self, apply_player_id, teamID, source, gameMode)
  log("TeamServer:TeamJoinByMsgCenter")
  local req = pb.CSTeamResponseJoinTReq:New()
  req.team_id = teamID
  req.apply_player_id = apply_player_id
  req.agree = true
  req.refuse_message = ""
  req.source = source
  req.apply_player_game_mode = gameMode
  if source == TeamInviteSource.FromWorldChat then
    req.chat_room_id = Server.FrontEndChatServer:GetRoomId()
  end
  req:Request()
  if req.team_id == 0 then
    logerror("TeamServer:TeamJoinByMsgCenter teamId is 0", debug.traceback())
  end
end

-- Original source @TeamServer.lua, lines 3432-3446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:DoSendEquipingStateNtf]
TeamServer.DoSendEquipingStateNtf = function(self, IsIntoEquiping)
  if Server.MatchServer:GetIsMatching() then
    return
  end
  if self:IsInTeam() and self:HasOtherMembers() then
    local ntf = pb.CSTeamIntoEquipTNtf:New()
    ntf.TeamID = self:GetTeamID()
    ntf.IsIntoState = IsIntoEquiping or false
  end
  if not (IsIntoEquiping == true and self:IsInTeam()) or not self:IsCaptial() then
  end
end

-- Original source @TeamServer.lua, lines 3448-3455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:AddWaitPrepareState]
TeamServer.AddWaitPrepareState = function(self, playerId)
  self:AddState(playerId, TeamMemberState.MemWaitPrepare)
  local memberInfo = self:FindMember(playerId)
  if not memberInfo then
    return
  end
  memberInfo.startWaitPrepareStateTime = TimeUtil.GetCurrentTime()
end

-- Original source @TeamServer.lua, lines 3457-3464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:RemoveWaitPrepareState]
TeamServer.RemoveWaitPrepareState = function(self, playerId)
  self:RemoveState(playerId, TeamMemberState.MemWaitPrepare)
  local memberInfo = self:FindMember(playerId)
  if not memberInfo then
    return
  end
  memberInfo.startWaitPrepareStateTime = 0
end

-- Original source @TeamServer.lua, lines 3467-3483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetState]
TeamServer.SetState = function(self, playerId, states)
  local memberInfo = self:FindMember(playerId)
  if not memberInfo then
    return
  end
  if self:HasState(states, TeamMemberState.MemPrepare) then
    memberInfo.State = states
  else
    local hasWaitPrepare = self:HasState(states, TeamMemberState.MemWaitPrepare)
    memberInfo.State = states
    if hasWaitPrepare then
      self:AddState(playerId, TeamMemberState.MemWaitPrepare)
    end
  end
  self.Events.evtReadyStateChanged:Invoke(playerId)
end

-- Original source @TeamServer.lua, lines 3485-3492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:AddState]
TeamServer.AddState = function(self, playerId, state)
  local memberInfo = self:FindMember(playerId)
  if memberInfo and not self:HasState(memberInfo.State, state) then
    memberInfo.State = memberInfo.State | state
    return true
  end
  return false
end

-- Original source @TeamServer.lua, lines 3494-3499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:RemoveState]
TeamServer.RemoveState = function(self, playerId, state)
  local memberInfo = self:FindMember(playerId)
  if memberInfo and self:HasState(memberInfo.State, state) then
    memberInfo.State = memberInfo.State - state
  end
end

-- Original source @TeamServer.lua, lines 3501-3503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:HasState]
TeamServer.HasState = function(self, states, state)
  return states & state == state
end

-- Original source @TeamServer.lua, lines 3505-3513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:EnableSOLRankMatch]
TeamServer.EnableSOLRankMatch = function(self, bEnable)
  self._bEnableRankMatch = bEnable
  self._bEnableSOLRankMatch = bEnable
  if not self:IsMember() then
    local tipsRecordServer = Server.TipsRecordServer
    tipsRecordServer:SetBoolean(tipsRecordServer.keys.CloseSOLRankMatch, not bEnable)
  end
  loginfo("TeamServer:EnableSOLRankMatch:" .. tostring(bEnable))
end

-- Original source @TeamServer.lua, lines 3515-3523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:EnableMPRankMatch]
TeamServer.EnableMPRankMatch = function(self, bEnable)
  self._bEnableRankMatch = bEnable
  self._bEnableMPRankMatch = bEnable
  if not self:IsMember() then
    local tipsRecordServer = Server.TipsRecordServer
    tipsRecordServer:SetBoolean(tipsRecordServer.keys.CloseMPScoreMatch, not bEnable)
  end
  loginfo("TeamServer:EnableMPRankMatch:" .. tostring(bEnable))
end

-- Original source @TeamServer.lua, lines 3525-3533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetEnableMPRankMatch]
TeamServer.GetEnableMPRankMatch = function(self)
  if not self:IsMember() then
    local tipsRecordServer = Server.TipsRecordServer
    self._bEnableMPRankMatch = not tipsRecordServer:GetBoolean(tipsRecordServer.keys.CloseMPScoreMatch)
    self._bEnableRankMatch = self._bEnableMPRankMatch
  end
  loginfo("TeamServer:Get EnableMPRankMatch:" .. tostring(self._bEnableMPRankMatch))
  return self._bEnableMPRankMatch
end

-- Original source @TeamServer.lua, lines 3535-3543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetEnableSOLRankMatch]
TeamServer.GetEnableSOLRankMatch = function(self)
  if not self:IsMember() then
    local tipsRecordServer = Server.TipsRecordServer
    self._bEnableSOLRankMatch = not tipsRecordServer:GetBoolean(tipsRecordServer.keys.CloseSOLRankMatch)
    self._bEnableRankMatch = self._bEnableSOLRankMatch
  end
  loginfo("TeamServer:Get EnableSOLRankMatch:" .. tostring(self._bEnableSOLRankMatch))
  return self._bEnableSOLRankMatch
end

-- Original source @TeamServer.lua, lines 3545-3563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SendEnableRankMatch]
TeamServer.SendEnableRankMatch = function(self)
  if self._bSendEnableRankMatch == self._bEnableRankMatch then
    loginfo("TeamServer:SendEnableRankMatch already send same state!")
    return
  end
  loginfo("TeamServer:SendEnableRankMatch", self._bEnableRankMatch)
  local req = pb.CSTeamChangeIsRankTReq:New()
  req.TeamId = self:GetTeamID()
  req.isRankedMatch = self._bEnableRankMatch

  local function fSendCallback(res)
    if res.result == 0 then
      loginfo("TeamServer:SendEnableRankMatch return success!")
    else
      loginfo("TeamServer:SendEnableRankMatch return failed!")
    end
  end

  req:Request(fSendCallback, {bEnableHighFrequency = true})
  self._bSendEnableRankMatch = self._bEnableRankMatch
end

-- Original source @TeamServer.lua, lines 3565-3572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsInTeamAndMultiPerson]
TeamServer.IsInTeamAndMultiPerson = function(self)
  if self:IsInTeam() and self:GetTeamNum() > 1 then
    return true
  end
  return false
end

-- Original source @TeamServer.lua, lines 3574-3595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_ShowModuleNtf]
TeamServer.ShowModuleNtf = function(self, moduleId, bIsUnlock, bNeedPop)
  if moduleId == SwitchModuleID.ModuleRankSOL and bIsUnlock then
    loginfo("[TeamServer] unlock sol rankMatch!")
    if not self:IsMember() then
      self:EnableSOLRankMatch(true)
    end
    if self:IsCaptial() then
      self:SendEnableRankMatch()
    end
    self.Events.evtMatchRankUnlockNtf:Invoke()
  end
  if moduleId == SwitchModuleID.ModuleScoreMP and bIsUnlock then
    loginfo("[TeamServer] unlock mp scoreMatch!")
    if not self:IsMember() then
      self:EnableMPRankMatch(true)
    end
    if self:IsCaptial() then
      self:SendEnableRankMatch()
    end
    self.Events.evtMatchRankUnlockNtf:Invoke()
  end
end

-- Original source @TeamServer.lua, lines 3597-3603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:FindSeat]
TeamServer.FindSeat = function(self, playerId)
  for k, v in pairs(self.teamInfos.Slots) do
    if v == playerId then
      return k
    end
  end
end

-- Original source @TeamServer.lua, lines 3605-3607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetPlayerIdBySeat]
TeamServer.GetPlayerIdBySeat = function(self, slot)
  return self.teamInfos.Slots[slot]
end

-- Original source @TeamServer.lua, lines 3612-3638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqBHDTeamBeginMatch]
TeamServer.ReqBHDTeamBeginMatch = function(self, fCallback)
  loginfo("TeamServer:ReqBHDTeamBeginMatch(fCallback)")
  local teamId = self:GetTeamId()
  if teamId == 0 then
    logerror("TeamServer:ReqBHDTeamBeginMatch 当前没有队伍teamid = 0")
    return
  end

  local function fBhdTeamBeginMatchTRes(res)
    if res.result == 0 then
      Server.MatchServer:StartMatching()
    else
      logerror("TeamServer:ReqBHDTeamBeginMatch(fCallback) BHD开赛失败")
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSBhdTeamBeginMatchTReq:New()
  req.team_id = self:GetTeamId()
  if DFHD_LUA == 1 then
    req.client_version = BHDHelperTool.GetLocalBHDClientVersion()
  else
    req.client_version = ""
  end
  loginfo("【BHDHelper】Start Match")
  req:Request(fBhdTeamBeginMatchTRes)
end

-- Original source @TeamServer.lua, lines 3641-3654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqBHDTeamDissmiss]
TeamServer.ReqBHDTeamDissmiss = function(self, fCallback)
  loginfo("TeamServer:ReqBHDTeamDissmiss(fCallback)")
  local teamId = self:GetTeamId()
  if teamId == 0 then
    logerror("TeamServer:ReqBHDTeamBeginMatch 当前没有队伍teamid = 0")
    return
  end

  local function fBhdTeamDismissTRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSTeamDismissTReq:New()
  req.team_id = self:GetTeamId()
  req:Request(fBhdTeamDismissTRes)
end

-- Original source @TeamServer.lua, lines 3657-3673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqSetIsOpenQuickJoinMode]
TeamServer.ReqSetIsOpenQuickJoinMode = function(self, isOpen, fCallback)
  loginfo("TeamServer:ReqSetIsOpenQuickJoinMode isOpen = ", isOpen)
  if not self:IsCaptial() then
    loginfo("TeamServer:ReqSetIsOpenQuickJoinMode 只有队长可以修改BHD房间是否公开")
    return
  end

  local function fCSTeamChangeIsOpenQuickJoinTRes(res)
    self:SetBHDOpenQuickJoinMode(isOpen)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSTeamChangeIsOpenQuickJoinTReq:New()
  req.TeamId = self:GetTeamId()
  req.isOpenQuickJoin = isOpen
  req:Request(fCSTeamChangeIsOpenQuickJoinTRes, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 3675-3684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:SetBHDOpenQuickJoinMode]
TeamServer.SetBHDOpenQuickJoinMode = function(self, isOpen)
  loginfo("TeamServer:SetBHDOpenQuickJoinMode isOpen = ", isOpen)
  isOpen = setdefault(isOpen, true)
  local matchMode = self:GetTeamMatchMode()
  if matchMode and matchMode.game_mode ~= MatchGameMode.BlackHawkDown then
    return
  end
  if isOpen ~= self.isOpenQuickJoinMode then
    self.isOpenQuickJoinMode = isOpen
    self.Events.evtQuickJoinModeChange:Invoke()
  end
end

-- Original source @TeamServer.lua, lines 3686-3688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetOpenQuickJoinMode]
TeamServer.GetOpenQuickJoinMode = function(self)
  return self.isOpenQuickJoinMode
end

-- Original source @TeamServer.lua, lines 3690-3692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:CheckIsInBHDMode]
TeamServer.CheckIsInBHDMode = function(self)
  return self:IsInTeam() and self:GetTeamMatchMode() and self:GetTeamMatchMode().game_mode == MatchGameMode.BlackHawkDown
end

-- Original source @TeamServer.lua, lines 3694-3703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetIsAllMembersPurchasedBHD]
TeamServer.GetIsAllMembersPurchasedBHD = function(self)
  local members = self:GetMembers()
  if not members or not next(members) then
    return true
  end
  for _, member in pairs(members) do
    if member.PlayerSimpleInfo and not member.PlayerSimpleInfo.bhd_is_purchased then
      return false
    end
  end
  return true
end

-- Original source @TeamServer.lua, lines 3708-3710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ForceTriggerReconnect]
TeamServer.ForceTriggerReconnect = function(self)
  self.Events.evtMatchAllocTriggerReconnect:Invoke(true)
end

-- Original source @TeamServer.lua, lines 3712-3716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetSessionID]
TeamServer.GetSessionID = function(self)
  loginfo("TeamServer:GetSessionID")
  local dfmOnlineSessionManager = UDFMOnlineSessionManager.Get(GetWorld())
  return dfmOnlineSessionManager and dfmOnlineSessionManager:GetSessionID() or ""
end

-- Original source @TeamServer.lua, lines 3719-3721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnCSTeamIDIPInviteNtf]
TeamServer.OnCSTeamIDIPInviteNtf = function(self, ntf)
  self.Events.evtOnCSTeamIDIPInviteNtf:Invoke(ntf)
end

-- Original source @TeamServer.lua, lines 3724-3738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IDIPTeamInviteReq]
TeamServer.IDIPTeamInviteReq = function(self, matchID, inviteeID, mode)
  local req = pb.CSTeamInviteTReq:New()
  if self.teamInfos.TeamID == 0 then
    logerror("azhengzheng:Team ID is 0")
    return
  end
  req.TeamID = self.teamInfos.TeamID
  req.MatchID = matchID
  req.InviteeID = inviteeID
  req.source = TeamInviteSource.FromAll
  req.Mode = mode
  req:Request(nil, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 3741-3759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetHeroPickInfoOfBossMode]
TeamServer.GetHeroPickInfoOfBossMode = function(self)
  local members = self:GetMembers()
  local bHasBoss, bossIsMy = false, false
  local myPlayerID = Server.AccountServer:GetPlayerId()
  for _, member in pairs(members) do
    local heroDataRow = HeroDataTable[tostring(member.HeroID)]
    if heroDataRow and heroDataRow.IsBoss then
      bHasBoss = true
      if member.PlayerID == myPlayerID then
        bossIsMy = true
      end
    end
  end
  return bHasBoss, bossIsMy
end

-- Original source @TeamServer.lua, lines 3762-3793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:ReqRollTeamLeaderRegisterChall]
TeamServer.ReqRollTeamLeaderRegisterChall = function(self)
  local members = self:GetMembers()
  local isLevelEnough, isRankEnough = true, true
  local limitLevel, limitRank = Server.LobbySOLChallengeServer:GetLimitLevel(), Server.LobbySOLChallengeServer:GetLimitRank()
  for _, member in pairs(members) do
    if limitLevel > member.PlayerSimpleInfo.season_lvl then
      isLevelEnough = false
    end
    if limitRank > member.PlayerSimpleInfo.sol_rank_score then
      isRankEnough = false
    end
  end
  if not isLevelEnough then
    GlobalEvents.evtServerShowTip:Invoke(not isRankEnough and ServerTipCode.SOLChallengeRegisterErrorTip3 or ServerTipCode.SOLChallengeRegisterErrorTip2)
    return
  end
  if not isRankEnough then
    GlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SOLChallengeRegisterErrorTip1)
    return
  end
  local req = pb.CSRollLeaderRegisterChallReq:New()
  req.playerid_list = self:GetAllMemberID()
  req:Request(function(res)
    loginfo("CSRollTeamLeaderRegisterChallReq => res")
    logtable(res, true)
  end, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 3796-3801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnRollTeamChange]
TeamServer.OnRollTeamChange = function(self, ntf)
  if ntf.Type == RollTeamChangeType.RTC_Type_MemberRegister then
    self.Events.evtSOLChallengeRegisterSuccess:Invoke()
  end
end

-- Original source @TeamServer.lua, lines 3804-3810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:TeamInGameExcludePlayer]
TeamServer.TeamInGameExcludePlayer = function(self)
  if self:IsTeamInGame() and not Server.AccountServer:IsPlayerInGame() then
    loginfo("TeamServer:TeamInGameExcludePlayer", true)
    return true
  end
  return false
end

-- Original source @TeamServer.lua, lines 3813-3825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:IsTeamInGame]
TeamServer.IsTeamInGame = function(self)
  if not self:IsInTeam() then
    return false
  end
  local memInfos = self:GetMembers()
  for _, memInfo in pairs(memInfos) do
    if memInfo.State & GlobalPlayerStateEnums.EPlayerState_InMatch ~= 0 then
      loginfo("TeamServer:IsTeamInGame", true)
      return true
    end
  end
  return false
end

-- Original source @TeamServer.lua, lines 3828-3842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:PlayAnimShowReq]
TeamServer.PlayAnimShowReq = function(self, animShowID, callback)
  if not self:IsInTeam() then
    if callback then
      callback(-1)
    end
    return
  end
  local req = pb.CSTeamBroadcastTReq:New()
  req.team_id = self:GetTeamID()
  req.broadcast_type = TeamBroadcastType.TBTAnimShow
  req.anim_show_id = animShowID
  req:Request(function(res)
    if callback then
      callback(res.result)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @TeamServer.lua, lines 3844-3860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:_OnTeamBroadcast]
TeamServer.OnTeamBroadcast = function(self, ntf)
  if ntf.team_id ~= self:GetTeamID() then
    logerror("azhengzheng:ntf.team_id = " .. ntf.team_id .. ", self:GetTeamID() = " .. self:GetTeamID())
    return
  end
  if ntf.broadcast_type == TeamBroadcastType.TBTAnimShow then
    if ntf.player_id == Server.AccountServer:GetPlayerId() then
      logerror("azhengzheng:ntf.player_id = " .. ntf.player_id .. ", Server.AccountServer:GetPlayerId() = " .. Server.AccountServer:GetPlayerId())
      return
    end
    self.Events.evtTeamPlayAnimShow:Invoke(ntf.player_id, ntf.anim_show_id)
    return
  end
end

-- Original source @TeamServer.lua, lines 3863-3880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TeamServer][string:GetTeamMaxPeakScore]
TeamServer.GetTeamMaxPeakScore = function(self)
  local members = self:GetMembers()
  if not members then
    return 0
  end
  local maxScore = 0
  for _, memberInfo in pairs(members) do
    local simpleInfo = memberInfo and memberInfo.PlayerSimpleInfo
    if simpleInfo and simpleInfo.peak_rank_attended then
      local score = tonumber(simpleInfo.peak_rank_score) or 0
      if maxScore < score then
        maxScore = score
      end
    end
  end
  return maxScore
end

return TeamServer
