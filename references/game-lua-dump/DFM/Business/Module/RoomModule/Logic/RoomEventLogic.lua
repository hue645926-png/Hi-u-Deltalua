-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoomModule.Logic.RoomEventLogic
-- Debug sources: @RoomEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoomEventLogic = {}

-- Original source @RoomEventLogic.lua, lines 9-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:AddListener]
RoomEventLogic.AddListener = function()
  Server.RoomServer.Events.evtCreateRoom:AddListener(RoomEventLogic._OnReGenerateTeamName)
  Server.RoomServer.Events.evtRoomInfoChanged:AddListener(RoomEventLogic.OnRoomInfoChanged)
  Server.RoomServer.Events.evtRoomSettingChanged:AddListener(RoomEventLogic._OnRoomSettingChanged)
  Server.RoomServer.Events.evtOnRoomInvited:AddListener(RoomEventLogic._OnRoomInvited)
  Server.RoomServer.Events.evtOnApplyLeader:AddListener(RoomEventLogic._OnApplyLeader)
  Server.RoomServer.Events.evtJoinRoom:AddListener(RoomEventLogic._OnJoinRoom)
  Server.RoomServer.Events.evtLeaveRoom:AddListener(RoomEventLogic._OnLeaveRoom)
  Server.RoomServer.Events.evtKickedOutRoom:AddListener(RoomEventLogic._OnLeaveRoom)
  Server.RoomServer.Events.evtInvitedIntoRoom:AddListener(RoomEventLogic._OnInvitedIntoRoom)
  Server.MatchServer.Events.flowEvtRoomStartMatchFail:AddListener(RoomEventLogic._OnRoomMatchFailed)
  Server.MatchServer.Events.flowEvtRoomStartMatchSuccess:AddListener(RoomEventLogic._OnRoomMatchSucceed)
  Server.RoomServer.Events.evtRoomTipsNotify:AddListener(RoomEventLogic._OnRoomTipsNotify)
  if Module.LitePackage and Module.LitePackage.Config and Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult then
    Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:AddListener(RoomEventLogic._OnMapDownloadResult)
  end
  if IsHD() and Module.ExpansionPackCoordinator and Module.ExpansionPackCoordinator.Config and Module.ExpansionPackCoordinator.Config.Events and Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged then
    Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:AddListener(RoomEventLogic._OnMapDownloadResult)
  end
  if Module.SandBoxMap and Module.SandBoxMap.Config and Module.SandBoxMap.Config.evtMapDownloadState then
    Module.SandBoxMap.Config.evtMapDownloadState:AddListener(RoomEventLogic._OnSandBoxMapDownloadStateChanged)
  end
end

-- Original source @RoomEventLogic.lua, lines 42-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:RemoveListener]
RoomEventLogic.RemoveListener = function()
  Server.RoomServer.Events.evtCreateRoom:RemoveListener(RoomEventLogic._OnReGenerateTeamName)
  Server.RoomServer.Events.evtRoomInfoChanged:RemoveListener(RoomEventLogic.OnRoomInfoChanged)
  Server.RoomServer.Events.evtRoomSettingChanged:RemoveListener(RoomEventLogic._OnRoomSettingChanged)
  Server.RoomServer.Events.evtOnRoomInvited:RemoveListener(RoomEventLogic._OnRoomInvited)
  Server.RoomServer.Events.evtOnApplyLeader:RemoveListener(RoomEventLogic._OnApplyLeader)
  Server.RoomServer.Events.evtJoinRoom:RemoveListener(RoomEventLogic._OnJoinRoom)
  Server.RoomServer.Events.evtLeaveRoom:RemoveListener(RoomEventLogic._OnLeaveRoom)
  Server.RoomServer.Events.evtKickedOutRoom:RemoveListener(RoomEventLogic._OnLeaveRoom)
  Server.RoomServer.Events.evtInvitedIntoRoom:RemoveListener(RoomEventLogic._OnInvitedIntoRoom)
  Server.MatchServer.Events.flowEvtRoomStartMatchFail:RemoveListener(RoomEventLogic._OnRoomMatchFailed)
  Server.MatchServer.Events.flowEvtRoomStartMatchSuccess:RemoveListener(RoomEventLogic._OnRoomMatchSucceed)
  Server.RoomServer.Events.evtRoomTipsNotify:RemoveListener(RoomEventLogic._OnRoomTipsNotify)
  if Module.LitePackage and Module.LitePackage.Config and Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult then
    Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:RemoveListener(RoomEventLogic._OnMapDownloadResult)
  end
  if IsHD() and Module.ExpansionPackCoordinator and Module.ExpansionPackCoordinator.Config and Module.ExpansionPackCoordinator.Config.Events and Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged then
    Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:RemoveListener(RoomEventLogic._OnMapDownloadResult)
  end
  if Module.SandBoxMap and Module.SandBoxMap.Config and Module.SandBoxMap.Config.evtMapDownloadState then
    Module.SandBoxMap.Config.evtMapDownloadState:RemoveListener(RoomEventLogic._OnSandBoxMapDownloadStateChanged)
  end
end

-- Original source @RoomEventLogic.lua, lines 73-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:OnRoomInfoChanged]
RoomEventLogic.OnRoomInfoChanged = function(type)
  if type then
    if type == ERoomChangeType.TeamNameChanged then
      RoomEventLogic._OnReGenerateTeamName()
    elseif type == ERoomChangeType.BaseInfoChanged then
      local roomInfo = Server.RoomServer:GetRoomInfo()
      if not roomInfo or not RoomLogic.CheckIsMapsDownload({
        roomInfo.mode.map_id
      }) then
        local memberInfo = Server.RoomServer:GetMemberInfoByPlayerId(Server.AccountServer:GetPlayerId())
        loginfo("RoomEventLogic.OnRoomInfoChanged 未下载地图", roomInfo and roomInfo.mode.map_id, memberInfo and memberInfo.State)
        if memberInfo and memberInfo.State == RoomMemberState.RMReady then
          Server.RoomServer:ReqChangeReadyState(false)
        end
      end
    end
  end
end

-- Original source @RoomEventLogic.lua, lines 90-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnMapDownloadResult]
RoomEventLogic.OnMapDownloadResult = function(moduleName)
  local roomInfo = Server.RoomServer:GetRoomInfo()
  if roomInfo and roomInfo.mode and roomInfo.mode.map_id then
    local mapId = roomInfo.mode.map_id
    local myModuleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(mapId)
    if moduleName == myModuleName and Module.ExpansionPackCoordinator:IsDownloadedByModuleName(myModuleName) then
      local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
      if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
        Server.RoomServer:ReqChangeReadyState(true)
      end
    end
  end
  RoomEventLogic._ReportLatestPackQuestDebounced()
end

-- Original source @RoomEventLogic.lua, lines 107-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnSandBoxMapDownloadStateChanged]
RoomEventLogic.OnSandBoxMapDownloadStateChanged = function(state)
  if not (Module.SandBoxMap and Module.SandBoxMap.Config) or not Module.SandBoxMap.Config.EDownloadState then
    return
  end
  if state ~= Module.SandBoxMap.Config.EDownloadState.Finished then
    return
  end
  RoomEventLogic._ReportLatestPackQuestDebounced()
end

-- Original source @RoomEventLogic.lua, lines 118-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_ReportLatestPackQuestDebounced]
RoomEventLogic.ReportLatestPackQuestDebounced = function()
  if not Server.RoomServer:GetIsInRoom() then
    return
  end
  if RoomEventLogic._packQuestUpdateTimer then
    return
  end
  RoomEventLogic._packQuestUpdateTimer = Timer.DelayCall(0.2, function()
    RoomEventLogic._packQuestUpdateTimer = nil
    if Server.RoomServer and Server.RoomServer.ReqUpdatePackQuest then
      Server.RoomServer:ReqUpdatePackQuest()
    end
  end)
end

-- Original source @RoomEventLogic.lua, lines 134-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnRoomTipsNotify]
RoomEventLogic.OnRoomTipsNotify = function(tipType)
  if RoomTipsType and tipType == RoomTipsType.RMapNoDownload then
    RoomLogic.ShowMapNotDownloadTips()
  end
end

-- Original source @RoomEventLogic.lua, lines 140-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnReGenerateTeamName]
RoomEventLogic.OnReGenerateTeamName = function()
  local teamMap = {}
  local gameMode = Server.RoomServer:GetCurMatchGameMode()
  if gameMode == MatchGameMode.WorldGameMode then
    teamMap[1] = Server.RoomServer:GetCurTeamMap()
  elseif gameMode == MatchGameMode.TDMGameMode then
    teamMap = Server.RoomServer:GetCurTeamMap()
  end
  local editTeamInfoList = {}
  local teamTitleTxt = Module.Room.Config.Loc.RoomTeamTitleTxt
  if teamMap then
    for _, teamList in ipairs(teamMap) do
      local teamInfoList = {}
      for _, memberInfoList in pairs(teamList) do
        if memberInfoList and 0 < #memberInfoList then
          table.insert(teamInfoList, {
            TeamID = memberInfoList[1].TeamID,
            TeamName = memberInfoList[1].TeamName
          })
        end
      end
      if 0 < #teamInfoList then
        for idx, teamInfo in ipairs(teamInfoList) do
          local targetTeamName = tostring(StringUtil.Key2StrFormat(teamTitleTxt, {
            teamId = string.char(tonumber(idx) + 64)
          }))
          if teamInfo.TeamName == nil or teamInfo.TeamName == "" or teamInfo.TeamName ~= targetTeamName then
            teamInfo.TeamName = tostring(StringUtil.Key2StrFormat(teamTitleTxt, {
              teamId = string.char(tonumber(idx) + 64)
            }))
            table.insert(editTeamInfoList, teamInfo)
          end
        end
      end
    end
  end
  if editTeamInfoList and 0 < #editTeamInfoList then
    Server.RoomServer:ReqBatchEditTeamName(editTeamInfoList)
  end
end

-- Original source @RoomEventLogic.lua, lines 179-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnRoomSettingChanged]
RoomEventLogic.OnRoomSettingChanged = function()
  if not RoomLogic.IsCurPlayerOwner() then
    Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.RoomOwnerEditTips)
  end
end

-- Original source @RoomEventLogic.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnJoinRoom]
RoomEventLogic.OnJoinRoom = function()
  loginfo("RoomEventLogic._OnJoinRoom")
end

-- Original source @RoomEventLogic.lua, lines 189-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnInvitedIntoRoom]
RoomEventLogic.OnInvitedIntoRoom = function(roomId)
  loginfo("RoomEventLogic._OnInvitedIntoRoom")
  if not Server.AccountServer:IsInRoom() then
    return
  end
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and Server.RoomServer:GetRoomMode().game_mode == MatchGameMode.WorldGameMode then
    Module.Team:EnterSafeHouse()
  elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) and Server.RoomServer:GetRoomMode().game_mode == MatchGameMode.TDMGameMode then
    Module.Team:EnterBattlefield()
  elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.LobbyBHD and Server.RoomServer:GetRoomMode().game_mode == MatchGameMode.BlackHawkDown then
    self.Config.flowEvtToEnterLobbyBHD:Invoke("", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
  elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.ModeHall then
    if Server.RoomServer:GetRoomMode().game_mode == MatchGameMode.WorldGameMode then
      Module.IrisSafeHouse:EnterSafeHouseFlow(true)
    elseif Server.RoomServer:GetRoomMode().game_mode == MatchGameMode.TDMGameMode then
      Module.IrisSafeHouse:EnterBattlefield()
    else
      logerror("RoomEventLogic:_OnJoinTeam, game_mode not valid!!!", Server.RoomServer:GetRoomMode().game_mode)
    end
  else
    Module.Room:EnterRoom(nil, true)
  end
end

-- Original source @RoomEventLogic.lua, lines 222-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnRoomInvited]
RoomEventLogic.OnRoomInvited = function(ntf)
  loginfo("RoomLogic._OnRoomInvited", "收到邀请")
  local roomId = ntf.RoomID
  local inviterName = ntf.Inviter.nick_name
  local inviterId = ntf.Inviter.player_id
  local source = ntf.Source
  if not Server.MatchServer:GetIsIdle() then
    Server.MatchServer:LogMatchState()
    loginfo("匹配中或者开赛中收到邀请，开赛时应该做局内收到邀请处理")
    return
  end
  if inviterId == Server.AccountServer:GetPlayerId() then
    loginfo("error 自己邀请自己需要查一下")
    return
  end
  if Server.RoomServer:GetRoomId() == roomId then
    loginfo("error 自己所在的房间邀请自己")
    return
  end

  local function fConfirmFunction()
    loginfo("RoomServer:ConfirmFunction")
    if Server.AccountServer:IsInTeam() then
      Server.TeamServer:ExitTeam()
    end
    if Server.MatchServer:GetIsMatching() then
      Server.MatchServer:EndMatching()
    end
    Server.RoomServer:AgreeResponseInvite(roomId, inviterId, RoomEventLogic.ResponseInviteTRes)
  end

  local function fRefuseFunction(refuseMsg)
    loginfo("RoomServer:RefuseFunction")
    Server.RoomServer:RefuseResponseInvite(roomId, inviterId, nil, refuseMsg)
  end

  ntf.inviteType = "RoomInvite"
  Module.Social:ShowInviteMainWindow(Module.Room.Config.Loc.RoomInvitation, inviterName, ntf, "RoomInvite", fConfirmFunction, fRefuseFunction, Module.Room.Config.Loc.Refuse, Module.Room.Config.Loc.Agree, source)
end

-- Original source @RoomEventLogic.lua, lines 279-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:ResponseInviteTRes]
RoomEventLogic.ResponseInviteTRes = function(res)
  if res.result == 0 then
    if Server.AccountServer:IsInRoom() then
      UIManager:PopStackUI()
    end
    local roomInfo = res.Info
    Server.RoomServer:SetRoomInfo(roomInfo)
    Server.RoomServer.Events.evtInvitedIntoRoom:Invoke(Server.RoomServer:GetRoomId())
  end
end

-- Original source @RoomEventLogic.lua, lines 291-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnApplyLeader]
RoomEventLogic.OnApplyLeader = function(ntf)
  local playerId = ntf.ApplyPlayerID
  local roomId = ntf.RoomID
  if not Server.MatchServer:GetIsIdle() then
    return
  end

  local function fOnCSRoomApplyLeaderResponseTRes(res)
    loginfo("fOnCSRoomApplyLeaderResponseTRes", res.result)
    if res.result == Err.RoomCallStateFailed then
    end
  end

  local function fConfirmFunction()
    loginfo("RoomServer:ConfirmFunction")
    Server.RoomServer:ResponseApplyLeader(Server.RoomServer:GetRoomId(), true, playerId, fOnCSRoomApplyLeaderResponseTRes)
  end

  local function fRefuseFunction()
    loginfo("RoomServer:RefuseFunction")
    Server.RoomServer:ResponseApplyLeader(Server.RoomServer:GetRoomId(), false, playerId, fOnCSRoomApplyLeaderResponseTRes)
  end

  local playerInfo = Server.RoomServer:GetPlayerSimpleInfo(playerId)
  local inviterName = playerInfo and playerInfo.nick_name or ""
  local inviterInfo = {
    roomId = roomId,
    inviterName = inviterName,
    inviterId = playerId,
    ntf = ntf
  }
  Module.Social:ShowInviteMainWindow(Module.Room.Config.Loc.ApplyRoomOwnerConfirmWindowTitle, string.format(Module.Room.Config.Loc.ApplyRoomOwnerConfirmWindowContent, inviterInfo.inviterName), inviterInfo, "RoomServer_OnCSRoomApplyLeaderNtf", CreateCallBack(fConfirmFunction, Server.RoomServer, "Agree"), CreateCallBack(fRefuseFunction, Server.RoomServer, "Refuse"), Module.Room.Config.Loc.Refuse, Module.Room.Config.Loc.Agree)
end

-- Original source @RoomEventLogic.lua, lines 342-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnLeaveRoom]
RoomEventLogic.OnLeaveRoom = function()
  loginfo("_OnLeaveRoom")
  Server.RoomServer:ResetRoomInfo()
  RoomViewLogic.CloseRoomMainPanel()
  Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
end

-- Original source @RoomEventLogic.lua, lines 355-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnRoomMatchFailed]
RoomEventLogic.OnRoomMatchFailed = function(errCode)
  if errCode and errCode == Err.MatchGateRankedMatchNotUnlock then
    local matchMode = Server.GameModeServer:GetMatchMode()
    local matchModeId = matchMode.match_mode_id
    local mapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeId, false)
    local equipLevels = Server.GameModeServer:GetEquipLevelByMatchMode(matchMode)
    local level1 = equipLevels[1] or 0
    local level2 = equipLevels[2] or 0
    local level3 = equipLevels[3] or 0
    local tipText = StringUtil.SequentialFormat(Config.Loc.EquipLevelLimitText, mapName, level1, level2, level3)
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(tipText)
  end
end

-- Original source @RoomEventLogic.lua, lines 371-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomEventLogic][string:_OnRoomMatchSucceed]
RoomEventLogic.OnRoomMatchSucceed = function()
  if LiteDownloadManager then
    LiteDownloadManager:MountMapPaks()
  end
end

return RoomEventLogic
