-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SocialModule.SocialModule
-- Debug sources: @SocialModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SocialModule = {}

-- Original source @SocialModule.lua, lines 22-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:Ctor]
SocialModule.Ctor = function(self)
  self._canShowInvite = false
  self._teamListHandle = nil
  self._steamInviteMode = ""
  self._steamCommmandLine = ""
  self._steamCapitalID = nil
  local EColor = {
    Online = Facade.ColorManager:GetSlateColor("LightPositive"),
    Offline = Facade.ColorManager:GetSlateColor("Basic_White(80%)"),
    Ingame = Facade.ColorManager:GetSlateColor("Highlight01")
  }
  self.EPlayerState2WidgetState = {
    [GlobalPlayerStateEnums.EPlayerState_InMatch] = {
      EColor.Ingame,
      SocialConfig.Loc.PlayerState_InMatch
    },
    [GlobalPlayerStateEnums.EPlayerState_InTeam] = {
      EColor.Online,
      SocialConfig.Loc.PlayerState_InTeam
    },
    [GlobalPlayerStateEnums.EPlayerState_InRoom] = {
      EColor.Ingame,
      SocialConfig.Loc.PlayerState_InRoom
    },
    [GlobalPlayerStateEnums.EPlayerState_Online] = {
      EColor.Online,
      SocialConfig.Loc.PlayerState_Online
    },
    [GlobalPlayerStateEnums.EPlayerState_Matching] = {
      EColor.Ingame,
      SocialConfig.Loc.PlayerState_Matching
    },
    [GlobalPlayerStateEnums.EPlayerState_Offline] = {
      EColor.Offline,
      SocialConfig.Loc.PlayerState_Offline
    },
    [GlobalPlayerStateEnums.EPlayerState_Face2FaceTeamRoom] = {
      EColor.Ingame,
      SocialConfig.Loc.PlayerState_Face2FaceTeamRoom
    },
    [GlobalPlayerStateEnums.EPlayerState_PickHeroStage] = {
      EColor.Ingame,
      SocialConfig.Loc.PlayerState_PickHero
    },
    [GlobalPlayerStateEnums.EPlayerState_WaitDS] = {
      EColor.Ingame,
      SocialConfig.Loc.PlayerState_WaitDS
    }
  }
  local EIconColor = {
    Online = Facade.ColorManager:GetLinerColor("LightPositive"),
    Offline = Facade.ColorManager:GetLinerColor("Basic_White(80%)"),
    InGame = Facade.ColorManager:GetLinerColor("Highlight01")
  }
  self.EPlayerState2IconColor = {
    [GlobalPlayerStateEnums.EPlayerState_InMatch] = EIconColor.InGame,
    [GlobalPlayerStateEnums.EPlayerState_InTeam] = EIconColor.Online,
    [GlobalPlayerStateEnums.EPlayerState_InRoom] = EIconColor.InGame,
    [GlobalPlayerStateEnums.EPlayerState_Online] = EIconColor.Online,
    [GlobalPlayerStateEnums.EPlayerState_Matching] = EIconColor.InGame,
    [GlobalPlayerStateEnums.EPlayerState_Offline] = EIconColor.Offline,
    [GlobalPlayerStateEnums.EPlayerState_Face2FaceTeamRoom] = EIconColor.InGame,
    [GlobalPlayerStateEnums.EPlayerState_PickHeroStage] = EIconColor.InGame,
    [GlobalPlayerStateEnums.EPlayerState_WaitDS] = EIconColor.InGame
  }
end

-- Original source @SocialModule.lua, lines 62-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnInitModule]
SocialModule.OnInitModule = function(self)
  self._profileHelper = ProfileHelper:NewIns()
  if USteamService and VersionUtil.IsGameChannelSteam() then
    USteamService.OnGameJoinReceived:Add(CreateCPlusCallBack(self.OnSteamGameJoinReceived, self))
    Facade.ProtoManager:AddNtfListener("CSTeamResponseInviteNtf", self.OnSteamInviteChangeCaptial, self)
    self:AddLuaEvent(Module.Login.Config.Events.evtOnLoginSuccess, SocialLogic.AddSteamStatusListeners, self)
    self:AddLuaEvent(Server.FrontEndChatServer.Events.evtRemoveCurAppointPlayer, self.OnRemoveCurAppointPlayer, self)
  end
  self:AddLuaEvent(Server.TeamServer.Events.evtProcessPlatformSession, self.ProcessPlatformSession, self)
  SocialLogic.AddListeners()
end

-- Original source @SocialModule.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnRemoveCurAppointPlayer]
SocialModule.OnRemoveCurAppointPlayer = function(self, playerId)
  Module.Social.Field:RemoveAppointPlayer(playerId)
end

-- Original source @SocialModule.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetPlayerStateColor]
SocialModule.GetPlayerStateColor = function(self, state)
  return self.EPlayerState2WidgetState[state][1]
end

-- Original source @SocialModule.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetPlayerStateTxt]
SocialModule.GetPlayerStateTxt = function(self, state)
  return self.EPlayerState2WidgetState[state][2]
end

-- Original source @SocialModule.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetPlayerStateIconColor]
SocialModule.GetPlayerStateIconColor = function(self, state)
  return self.EPlayerState2IconColor[state]
end

-- Original source @SocialModule.lua, lines 93-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnLoadModule]
SocialModule.OnLoadModule = function(self)
end

-- Original source @SocialModule.lua, lines 96-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnDestroyModule]
SocialModule.OnDestroyModule = function(self)
  self._profileHelper:Release()
  self:RemoveAllLuaEvent()
  SocialLogic.RemoveListeners()
  if USteamService then
    USteamService.OnGameJoinReceived:Clear()
  end
end

-- Original source @SocialModule.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:SetTeamListHandle]
SocialModule.SetTeamListHandle = function(self, handle)
  self._teamListHandle = handle
end

-- Original source @SocialModule.lua, lines 109-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:CloseTeamPanel]
SocialModule.CloseTeamPanel = function(self)
  if self._teamListHandle then
    Facade.UIManager:CloseUIByHandle(self._teamListHandle)
    self._teamListHandle = nil
  end
end

-- Original source @SocialModule.lua, lines 116-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnGameFlowChangeEnter]
SocialModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.LobbyBHD or gameFlowType == EGameFlowStageType.ModeHall then
    self._canShowInvite = true
  else
    self._canShowInvite = false
  end
  if gameFlowType == EGameFlowStageType.Lobby then
    self.bIsBattleField = true
  else
    self.bIsBattleField = false
  end
  if gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToLobbyBHD or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    self:SetSteamQuitGame()
  end
  if USteamService and VersionUtil.IsGameChannelSteam() then
    if self._steamInviteMode == "MP" and gameFlowType == EGameFlowStageType.Lobby then
      loginfo("SocialModule.OnGameFlowChangeEnterLobby: AddSteamLuaEvent")
      local BattlefieldEntryConfig = require("DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig")
      self:AddLuaEvent(BattlefieldEntryConfig.evtBattlefieldEntryMapChanged, self.OnSteamProcessInvite_MP, self)
    elseif self._steamInviteMode == "SOL" and Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
      Timer.DelayCall(0.5, function()
        Module.Social:OnSteamProcessInvite()
      end)
    elseif self._steamInviteMode == "BHD" and gameFlowType == EGameFlowStageType.LobbyBHD then
      Timer.DelayCall(0.5, function()
        Module.Social:OnSteamProcessInvite()
      end)
    end
  end
end

-- Original source @SocialModule.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:IsInBattleField]
SocialModule.IsInBattleField = function(self)
  return self.bIsBattleField
end

-- Original source @SocialModule.lua, lines 164-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:SetProfileFromUrl]
SocialModule.SetProfileFromUrl = function(self, ProfileUrl, ProfileCallback, isCachaData, isEmptyReturn, bConvertTex)
  loginfo("SocialModule:SetProfileFromUrl", ProfileUrl)
  isCachaData = setdefault(isCachaData, false)
  isEmptyReturn = setdefault(isCachaData, false)
  bConvertTex = setdefault(bConvertTex, false)
  if self._profileHelper then
    self._profileHelper:FetchAndSetProfile(ProfileUrl, ProfileCallback, isCachaData, isEmptyReturn, bConvertTex)
  end
end

-- Original source @SocialModule.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:SetGenderIcon]
SocialModule.SetGenderIcon = function(self, img, gender)
  SocialLogic.SetGenderIcon(img, gender)
end

-- Original source @SocialModule.lua, lines 182-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OpenInvitePanel]
SocialModule.OpenInvitePanel = function(self, fCallback, panelSource)
  loginfo("SocialModule:OpenInvitePanel")
  SocialLogic.OpenInvitePanel(fCallback)
  Module.Social.Field:SetPanelSource(panelSource)
end

-- Original source @SocialModule.lua, lines 189-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:TeamInvite]
SocialModule.TeamInvite = function(self, friendInfo, playerSource, bNeedUpdateState, lastRoomId)
  bNeedUpdateState = setdefault(bNeedUpdateState, true)
  friendInfo.player_id = tonumber(friendInfo.player_id)
  loginfo("SocialModule:TeamInvite")

  local function fCallBack(newStateList)
    for _, playerInfo in pairs(newStateList) do
      local id = playerInfo.player_id
      if id == friendInfo.player_id then
        local inTeam = playerInfo.state & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0
        friendInfo.team_id = inTeam and playerInfo.team_id or 0
        friendInfo.member_num = inTeam and playerInfo.member_num or 0
        friendInfo.state = playerInfo.state
        friendInfo.mode_info = playerInfo.mode_info
        logerror("azhengzheng:get latest friend info")
      end
    end
    if Module.Friend:CheckIsBlack(friendInfo.player_id) then
      if self:IsInvite(friendInfo) then
        Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.CannotInviteBlack)
      else
        Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.CannotApplyBlack)
      end
      return
    end
    playerSource = setdefault(playerSource, TeamInviteSource.FromFriend)
    local fCallbackIns = CreateCallBack(function(self, res)
      Module.Social.Field:ClearInviteCDByPlayerID(friendInfo.player_id)
      if res.result == 0 then
        if self:GetOnlinePlayerStateFromStateCode(friendInfo.state) == GlobalPlayerStateEnums.EPlayerState_InMatch then
          Module.Social.Field:AddCoolDownPlayerList(friendInfo.player_id, Module.Social.Config.DEFAULT_APPOINT_COLD_TIME)
        else
          Module.Social.Field:AddCoolDownPlayerList(friendInfo.player_id)
        end
        Module.Friend.Config.Events.evtFriendSuccessfullySentAnInvitationToFriends:Invoke(friendInfo.player_id)
      end
    end, self)
    local customSuccessPrompt
    local state = self:GetOnlinePlayerStateFromStateCode(friendInfo.state)
    if state == GlobalPlayerStateEnums.EPlayerState_InMatch then
      customSuccessPrompt = Module.Friend.Config.FriendSuccessfullySentFriendInvitation
    end
    logerror("azhengzheng:game mode:" .. (friendInfo and friendInfo.mode_info and friendInfo.mode_info.game_mode or "error"))
    SocialLogic.PrcessTeamInvite(friendInfo.team_id, friendInfo.player_id, friendInfo.nick_name, friendInfo.member_num, playerSource, lastRoomId, fCallbackIns, friendInfo and friendInfo.mode_info and friendInfo.mode_info.game_mode, customSuccessPrompt)
  end

  if bNeedUpdateState then
    Server.SocialServer:ReqPlayerState({
      friendInfo.player_id
    }, fCallBack)
  else
    fCallBack({})
  end
end

-- Original source @SocialModule.lua, lines 268-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:RoomInvite]
SocialModule.RoomInvite = function(self, playerId, playerSource, bNeedUpdateState, fCallback)
  bNeedUpdateState = setdefault(bNeedUpdateState, true)
  playerSource = setdefault(playerSource, TeamInviteSource.FromFriend)

  local function fOnFetchPlayerState(newStateList)
    if Module.Friend:CheckIsBlack(playerId) then
      Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.CannotInviteBlack)
      return
    end
    
    local function fOnInviteCallback(res)
      Module.Social.Field:ClearInviteCDByPlayerID(playerId)
      if res.result == 0 then
        Module.Social.Field:AddCoolDownPlayerList(playerId)
        Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.SucceedRoomInvite)
        Module.Social.Config.Events.evtOnPlayerIdCoolDownTimeRefresh:Invoke(playerId)
      end
      if fCallback then
        fCallback(res)
      end
    end
    
    Server.RoomServer:ReqInvite(playerId, TeamInviteSource.FromFriend, fOnInviteCallback)
  end

  if bNeedUpdateState then
    Server.SocialServer:ReqPlayerState({playerId}, fOnFetchPlayerState)
  else
    fOnFetchPlayerState({})
  end
  loginfo("SocialModule:RoomInvite playerid = ", playerId)
end

-- Original source @SocialModule.lua, lines 299-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:ProcessPlatformSession]
SocialModule.ProcessPlatformSession = function(self, platformSessionRestriction, fCallback)
  local UDFMOnlineSessionManager = import("DFMOnlineSessionManager")
  local DFMOnlineSessionManager = UDFMOnlineSessionManager.Get(GetWorld())
  if DFMOnlineSessionManager:IsInTeamSession() == false then
    if fCallback then
      DFMOnlineSessionManager.OnCreateTeamSessionCompleteDelegate:Add(fCallback)
    end
    Module.Team:CreatePlatformTeamSession(platformSessionRestriction)
  elseif DFMOnlineSessionManager:IsTeamSessionCreating() then
    if fCallback then
      DFMOnlineSessionManager.OnCreateTeamSessionCompleteDelegate:Add(fCallback)
    end
  elseif fCallback then
    fCallback(true)
  end
end

-- Original source @SocialModule.lua, lines 322-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:TeamInviteForPlatformFriend]
SocialModule.TeamInviteForPlatformFriend = function(self, platformUserId)
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  local UDFMOnlineSessionManager = import("DFMOnlineSessionManager")
  local DFMOnlineSessionManager = UDFMOnlineSessionManager.Get(GetWorld())

  local function SendPlatformInvite()
    if DFMOnlineSessionManager:IsInTeamSession() == false then
      DFMOnlineSessionManager.OnCreateTeamSessionCompleteDelegate:Add(function(res)
        DFMOnlineSessionManager:SendTeamSessionInviteToUser(platformUserId)
        Module.CommonTips:ShowSimpleTip(ServerTipCode.TeamSendInviteSuccess)
      end)
      Module.Team:CreatePlatformTeamSession()
    elseif DFMOnlineSessionManager:IsTeamSessionCreating() then
      DFMOnlineSessionManager.OnCreateTeamSessionCompleteDelegate:Add(function(res)
        DFMOnlineSessionManager:SendTeamSessionInviteToUser(platformUserId)
        Module.CommonTips:ShowSimpleTip(ServerTipCode.TeamSendInviteSuccess)
      end)
    else
      DFMOnlineSessionManager:SendTeamSessionInviteToUser(platformUserId)
      Module.CommonTips:ShowSimpleTip(ServerTipCode.TeamSendInviteSuccess)
    end
  end

  local bIsInTeam = Server.TeamServer:IsInTeam()
  if bIsInTeam then
    SendPlatformInvite()
  else
    local bNotarget = Module.Social.Field:GetPanelSource() ~= Module.Social.Config.EPanelSource.PreParation
    if Module.Team:IsInBattleField() then
      local modeList = Module.BattlefieldEntry:GetSelectedModeList()
      local groupId = Module.BattlefieldEntry:GetGroupId()
      Server.TeamServer:CreateTeamWithModeList(modeList, groupId, nil, 1, SendPlatformInvite())
    else
      Server.TeamServer:CreateTeam(Server.GameModeServer:GetMatchModes(), bNotarget, 1, SendPlatformInvite())
    end
  end
end

-- Original source @SocialModule.lua, lines 370-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:AsyncGetPS5OnlineIdByUID]
SocialModule.AsyncGetPS5OnlineIdByUID = function(self, uid, fCallback, caller)
  return SocialLogic.AsyncGetPS5OnlineIdByUID(uid, fCallback, caller)
end

-- Original source @SocialModule.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetPS5OnlineIdByUID]
SocialModule.GetPS5OnlineIdByUID = function(self, uid)
  return SocialLogic.GetPS5OnlineIdByUID(uid)
end

-- Original source @SocialModule.lua, lines 380-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:IsInvite]
SocialModule.IsInvite = function(self, friendInfo)
  if Server.TeamServer:IsInTeam() then
    local myMode = Server.TeamServer:GetTeamMatchMode()
    if myMode and myMode.game_mode and myMode.game_mode == MatchGameMode.BlackHawkDown then
      return true
    end
  end
  local friendMode = friendInfo.mode_info
  if friendMode and friendMode.game_mode == MatchGameMode.BlackHawkDown then
    if friendInfo.state & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0 then
      return false
    else
      return true
    end
  end
  if friendInfo.state & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0 and friendInfo.member_num > 1 and Server.TeamServer:GetTeamMatesNum() < 2 and Module.Recruit:IsRecruiting() == false then
    return false
  else
    return true
  end
end

-- Original source @SocialModule.lua, lines 404-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetOnlinePlayerStateFromStateCode]
SocialModule.GetOnlinePlayerStateFromStateCode = function(self, stateCode)
  return SocialLogic.GetOnlinePlayerStateFromStateCode(stateCode)
end

-- Original source @SocialModule.lua, lines 412-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetPlayerSimpleState]
SocialModule.GetPlayerSimpleState = function(self, stateCode, friendInvisibleLoginSwitch)
  return SocialLogic.GetPlayerSimpleState(stateCode, friendInvisibleLoginSwitch)
end

-- Original source @SocialModule.lua, lines 416-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetProfileHelper]
SocialModule.GetProfileHelper = function(self)
  return self.Field:GetProfileHelper()
end

-- Original source @SocialModule.lua, lines 430-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:ShowInviteMainWindow]
SocialModule.ShowInviteMainWindow = function(self, title, content, inviteInfo, inviteType, confirmHandle, cancelHandle, cancelText, confirmText, source, btnList)
  loginfo("SocialModule:ShowInviteMainWindow")
  if Module.Guide:IsForcedGuideActive() then
    loginfo("guiding, skip")
    return
  end
  if not Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Social.Field:IsIngorePlayer(inviteInfo.InviterID) then
    return
  end
  local playerInfo = {}
  local matchMode
  local playerGameMode = MatchGameMode.InvalidGameMode
  local invitePopType = SocialConfig.EInvitePopType.Invite
  if inviteType == "TeamApply" then
    playerInfo = inviteInfo.apply_player
    local matchmodes = Server.TeamServer:GetTeamMatchModes()
    if matchmodes and next(matchmodes) then
      matchMode = matchmodes[1]
      playerGameMode = matchmodes[1].game_mode
    else
      playerGameMode = 0
    end
    invitePopType = SocialConfig.EInvitePopType.Apply
  elseif inviteType == "RoomInvite" then
    playerInfo = inviteInfo.Inviter
    playerGameMode = 0
  else
    playerInfo = inviteInfo.Inviter
    matchMode = inviteInfo.Modes[1]
    playerGameMode = inviteInfo.Modes[1].game_mode
  end
  local params = {
    title = title,
    content = content,
    inviteInfo = inviteInfo,
    inviteType = inviteType,
    confirmHandle = confirmHandle,
    cancelHandle = cancelHandle,
    cancelText = cancelText,
    confirmText = confirmText,
    source = source or TeamInviteSource.FromNeighbor,
    playerInfo = playerInfo,
    playerGameMode = playerGameMode,
    btnList = btnList,
    invitePopType = invitePopType,
    inviteTime = os.time(),
    matchMode = matchMode
  }
  if not self._canShowInvite then
    local _inviteType = 1
    local teamID = inviteInfo.TeamID
    if _inviteType == "RoomInvite" then
      _inviteType = 0
      teamID = inviteInfo.RoomID
    elseif _inviteType == "TeamApply" then
      _inviteType = 2
      teamID = Server.TeamServer:GetTeamID()
    end
    local clientSaveInviteInfo = {
      invite_type = _inviteType,
      team_id = teamID,
      mode = inviteInfo.Mode,
      modes = inviteInfo.Modes,
      invite_time = inviteInfo.inviteTime,
      inviter = playerInfo,
      state = GlobalPlayerStateEnums.EPlayerState_Online,
      flag = 1
    }
    if inviteType == "RoomInvite" or inviteType == "TeamInvite" or inviteType == "TeamApply" then
    end
    return
  end
  local invitePanel = Module.Social.Field:GetInvitePopViewuiIns()
  if invitePanel then
    invitePanel:AddNewInvite(params)
  else
    local function onLoadMainPanelUIFin(uiIns)
      uiIns:AddNewInvite(params)
      
      Module.Social.Field:SetInvitePopViewuiIns(uiIns)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.InvitePopView, onLoadMainPanelUIFin)
  end
end

-- Original source @SocialModule.lua, lines 534-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:ShowRecommendAddFriendPop]
SocialModule.ShowRecommendAddFriendPop = function(self, playerInfoList, remainTime, confirmHandle, cancelHandle, confirmText, cancelText, btnList)
  loginfo("SocialModule:ShowSettlementAddFriendPop")
  if Module.Guide:IsGuiding() then
    loginfo("guiding, skip")
    return
  end
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return
  end
  local params = {
    confirmHandle = confirmHandle,
    cancelHandle = cancelHandle,
    cancelText = cancelText or SocialConfig.Loc.Ignore,
    confirmText = confirmText or SocialConfig.Loc.AddAll,
    playerInfoList = playerInfoList,
    btnList = btnList or {
      HeadButtonType.PlayerInformat,
      HeadButtonType.AddFriend,
      HeadButtonType.AddBlack
    },
    invitePopType = SocialConfig.EInvitePopType.RecommendAddFriend,
    remainTime = remainTime or Module.Social.Config.DEFAULT_NTF_REMAIN_COLD_TIME
  }
  local invitePanel = Module.Social.Field:GetInvitePopViewuiIns()
  if invitePanel then
    invitePanel:AddNewInvite(params)
  else
    local function onLoadMainPanelUIFin(uiIns)
      uiIns:AddNewInvite(params)
      
      Module.Social.Field:SetInvitePopViewuiIns(uiIns)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.InvitePopView, onLoadMainPanelUIFin)
  end
end

-- Original source @SocialModule.lua, lines 576-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetMapNameByMatchModeID]
SocialModule.GetMapNameByMatchModeID = function(self, id)
  if id == 0 then
    return Module.Social.Config.Loc.NoTarget
  end
  local matchId = tostring(id)
  if matchModeConfig[matchId] then
    return matchModeConfig[matchId].MapName
  end
  return "需要配表：" .. tostring(matchId)
end

-- Original source @SocialModule.lua, lines 587-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetMapNameByMapId]
SocialModule.GetMapNameByMapId = function(self, id)
  if id == 0 then
    return Module.Social.Config.Loc.NoTarget
  end
  for key, info in pairs(matchModeConfig) do
    if info.MapID == id then
      return info.MapName
    end
  end
  return "需要配表：" .. tostring(id)
end

-- Original source @SocialModule.lua, lines 601-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetMapNameByMatchModes]
SocialModule.GetMapNameByMatchModes = function(self, matchModes)
  if table.isempty(matchModes) then
    logwarning("SocialModule:GetMapNameByMatchModes matchModes is empty")
    return ""
  end
  local mapName = ""
  if 0 < #matchModes or matchModes[1].game_mode == MatchGameMode.WorldGameMode then
    mapName = Module.Social:GetMapNameByMatchModeID(matchModes[1].match_mode_id)
  else
    mapName = SocialLogic.GetMapNameByModes(matchModes)
  end
  return mapName
end

-- Original source @SocialModule.lua, lines 616-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:SetLabelRedDot]
SocialModule.SetLabelRedDot = function(self, num, dotWidget, showNum)
  showNum = setdefault(showNum, true)
  dotWidget:Visible()
  if not showNum then
    if num <= 0 then
      dotWidget:Collapsed()
      return
    end
    dotWidget:BpSetReddotType(1)
    return
  else
    dotWidget:BpSetReddotType(3)
  end
  if num <= 0 then
    dotWidget:Collapsed()
  elseif 99 <= num then
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText("99")
  else
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText(num)
  end
end

-- Original source @SocialModule.lua, lines 641-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetModeNameList]
SocialModule.GetModeNameList = function(self)
  return SocialLogic.GetModeNameList()
end

-- Original source @SocialModule.lua, lines 645-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:ShowDownloadedTips]
SocialModule.ShowDownloadedTips = function(self, nickName, packName)
  SocialLogic.ShowDownloadedTips(nickName, packName)
end

-- Original source @SocialModule.lua, lines 649-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:ShowNotDownloadTips]
SocialModule.ShowNotDownloadTips = function(self, mapId, groupId, bFromRoom)
  SocialLogic.ShowNotDownloadTips(mapId, groupId, bFromRoom)
end

-- Original source @SocialModule.lua, lines 654-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnSteamGameJoinReceived]
SocialModule.OnSteamGameJoinReceived = function(self, CommandLine)
  if USteamService and VersionUtil.IsGameChannelSteam() then
    self._steamCommmandLine = tostring(CommandLine)
    loginfo("SocialModule.OnSteamGameJoinReceived, CommandLine: ", self._steamCommmandLine)
    local Mode = self._steamCommmandLine:match("Mode=([^,]+)")
    local currentMode = SocialLogic.GetCurrentMode()
    if currentMode == "Other" then
      if Mode == "MP" then
        Server.TeamServer.Events.evtOnSteamAutoLogin:Invoke(1)
      elseif Mode == "SOL" then
        Server.TeamServer.Events.evtOnSteamAutoLogin:Invoke(2)
      elseif Mode == "BHD" then
        Server.TeamServer.Events.evtOnSteamAutoLogin:Invoke(3)
      end
      self._steamInviteMode = Mode
    elseif currentMode ~= Mode then
      if Mode == "MP" then
        Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.MP)
      elseif Mode == "SOL" then
        Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.SOL)
      elseif Mode == "BHD" then
        Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.BHD)
      end
      self._steamInviteMode = Mode
    elseif currentMode == Mode then
      Module.Social:OnSteamProcessInvite()
    end
  end
end

-- Original source @SocialModule.lua, lines 690-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnSteamProcessInvite_MP]
SocialModule.OnSteamProcessInvite_MP = function(self, mapInfo)
  if next(mapInfo) then
    self:OnSteamProcessInvite()
    local BattlefieldEntryConfig = require("DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig")
    self:RemoveLuaEvent(BattlefieldEntryConfig.evtBattlefieldEntryMapChanged, self)
  end
end

-- Original source @SocialModule.lua, lines 698-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnSteamProcessInvite]
SocialModule.OnSteamProcessInvite = function(self)
  if USteamService and VersionUtil.IsGameChannelSteam() then
    local CommandString = self._steamCommmandLine
    local playerID = CommandString:match("PlayerId=(-?%d+)")
    playerID = tonumber(playerID)
    self._steamCapitalID = playerID
    loginfo("SocialModule.OnSteamGameJoinReceived, PlayerID: ", playerID)
    local playerName = ""
    local targetStr = "PlayerName="
    local startPos = CommandString:find(targetStr)
    if startPos then
      playerName = CommandString:sub(startPos + #targetStr)
      loginfo("SocialModule.OnSteamGameJoinReceived, PlayerName: ", playerName)
    end
    local index = CommandString:find("?")
    if index then
      local steamname = Module.Login.Config.LoginLoc[EChannelType.kChannelSteam]
      local friendname = Module.Mail.Config.Loc.mailMainTabTxt[3]
      playerName = steamname .. friendname
      loginfo("SocialModule.OnSteamGameJoinReceived, PlayerName Contains ?, Changed to SteamFriend")
    end
    if playerID and playerID ~= 0 then
      local friendinfo = {}
      friendinfo.player_id = playerID
      friendinfo.nick_name = playerName
      Module.Social:TeamInvite(friendinfo, TeamInviteSource.FromFriend, true)
      self._steamCommmandLine = ""
      self._steamInviteMode = ""
    end
  end
end

-- Original source @SocialModule.lua, lines 739-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:OnSteamInviteChangeCaptial]
SocialModule.OnSteamInviteChangeCaptial = function(self, ntf)
  if USteamService and VersionUtil.IsGameChannelSteam() and ntf.Invitee.player_id == self._steamCapitalID then
    local myTeamNum = Server.TeamServer:GetTeamMatesNum()
    loginfo("SocialModule.OnSteamInviteChangeCaptial: myTeamNum：", myTeamNum)
    if ntf.IsAgree then
      if myTeamNum <= 2 then
        Server.TeamServer:ChangeCaptial(self._steamCapitalID)
        loginfo("SocialModule.OnSteamInviteChangeCaptial: ChangeCaptial")
      end
    elseif myTeamNum <= 1 then
      Server.TeamServer:ExitTeam()
      loginfo("SocialModule.OnSteamInviteChangeCaptial: ExitTeam")
    end
    self._steamCapitalID = nil
  end
end

-- Original source @SocialModule.lua, lines 767-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:SetSteamDisplayRichPresence]
SocialModule.SetSteamDisplayRichPresence = function(self)
  return SocialLogic.SetSteamDisplayRichPresence()
end

-- Original source @SocialModule.lua, lines 772-774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:SetSteamQuitGame]
SocialModule.SetSteamQuitGame = function(self)
  return SocialLogic.SetSteamDisplayQuitGame()
end

-- Original source @SocialModule.lua, lines 776-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:ShowTeamPanel_Gamepad]
SocialModule.ShowTeamPanel_Gamepad = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.TeamMainPanel_Gamepad, nil, nil)
end

-- Original source @SocialModule.lua, lines 781-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:GetCoolDownPlayerTime]
SocialModule.GetCoolDownPlayerTime = function(self, playerID)
  return Module.Social.Field:GetCoolDownPlayerTime(playerID)
end

-- Original source @SocialModule.lua, lines 786-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialModule][string:EnableWaterfallScollOptimize]
SocialModule.EnableWaterfallScollOptimize = function(self)
  local resultValue = false
  if IsConsole() then
    resultValue = true
  elseif not IsHD() then
    local PerfGearPipeline = import("PerfGearPipeline")
    local PerfGearPipelineInst = PerfGearPipeline.Get()
    if PerfGearPipelineInst:GetDeviceLevel() <= 1 then
      resultValue = true
    end
  end
  return resultValue
end

return SocialModule
