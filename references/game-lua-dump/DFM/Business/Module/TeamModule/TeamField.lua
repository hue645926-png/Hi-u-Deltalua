-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TeamModule.TeamField
-- Debug sources: @TeamField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeamField = {}

-- Original source @TeamField.lua, lines 11-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:Ctor]
TeamField.Ctor = function(self)
  self.invitePanel = nil
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamCreated, self.OnTeamCreated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamFace2FaceCreate, self.OnTeamFace2FaceCreate, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self.OnTeammateJoined, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.OnJoinTeam, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self.OnTeammateLeft, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self.OnYouAreKicked, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self.OnYouLeaveTeam, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self.OnCaptialChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateStateChanged, self.OnTeammateStateChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated, self.OnTeamInfosUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLevelChanged, self.OnTeammateLevelChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtMatchGatePackQuestMiss, self.OnMatchGatePackQuestMiss, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtReportMatchFailedLog, self.OnReportMatchFailedLog, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtMPCheckPresetFailed, self.OnMPCheckPresetFailed, self)
  self.teamSeats = nil
  self.inviteTime = 0
  self.micPanelState = false
  self.speakerPanelState = false
  self.bMatchTeammateState = false
  self:InitData()
  self.GameTeamInviteViewModel = GameTeamInviteViewModel:NewIns()
end

-- Original source @TeamField.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:ResetInviteTime]
TeamField.ResetInviteTime = function(self)
  self:SetInviteTime(0)
end

-- Original source @TeamField.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:SetInviteTime]
TeamField.SetInviteTime = function(self, inviteTime)
  self.inviteTime = inviteTime or TimeUtil.GetCurrentTime()
  Module.Team.Config.evtSetInviteTime:Invoke(self.inviteTime)
end

-- Original source @TeamField.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:GetInviteTime]
TeamField.GetInviteTime = function(self)
  return self.inviteTime
end

-- Original source @TeamField.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnDestroyField]
TeamField.OnDestroyField = function(self)
  self:RemoveAllLuaEvent()
  self.teamSeats = nil
  self:ReleaseGameInvite(true)
end

-- Original source @TeamField.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:GetTeamInfoBySeat]
TeamField.GetTeamInfoBySeat = function(self, seat)
  return self.teamSeats and self.teamSeats[seat]
end

-- Original source @TeamField.lua, lines 79-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnTeamCreated]
TeamField.OnTeamCreated = function(self)
  if Module.ArmedForce:HasOutfitFlowFlag() then
    Server.TeamServer:PinTeamStates(true, TeamMemberState.MemPrepareComplete)
  end
  self.teamSeats = {}
  for _, v in pairs(Server.TeamServer:GetMembers() or {}) do
    table.insert(self.teamSeats, v)
  end
  table.sort(self.teamSeats, Server.TeamServer.TeamSeatSortFunc)
  for seatIndex = 1, 4 do
    Module.Team.Config.evtSeatInfoChanged:Invoke(seatIndex, self.teamSeats[seatIndex])
  end
  self:ResetInviteTime()
end

-- Original source @TeamField.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnTeamFace2FaceCreate]
TeamField.OnTeamFace2FaceCreate = function(self)
  Module.Team.Config.evtIsInTeamChanged:Invoke(true)
end

-- Original source @TeamField.lua, lines 104-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnTeammateJoined]
TeamField.OnTeammateJoined = function(self, teammateID)
  if not teammateID or not self.teamSeats then
    return
  end
  local teammateInfo = Server.TeamServer:FindMember(teammateID)
  self:_AddTeammate(teammateInfo)
  if Server.TeamServer:GetTeamNum() == 2 then
    Module.Team.Config.evtIsInTeamChanged:Invoke(true)
  end
end

-- Original source @TeamField.lua, lines 119-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:_AddTeammate]
TeamField.AddTeammate = function(self, teammateInfo)
  if self.teamSeats[teammateInfo.Seat + 1] then
    self.teamSeats[teammateInfo.Seat + 1] = teammateInfo
    Module.Team.Config.evtSeatInfoChanged:Invoke(teammateInfo.Seat + 1, teammateInfo)
  else
    table.insert(self.teamSeats, teammateInfo)
    Module.Team.Config.evtSeatInfoChanged:Invoke(#self.teamSeats, teammateInfo)
  end
end

-- Original source @TeamField.lua, lines 130-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnTeammateLeft]
TeamField.OnTeammateLeft = function(self, teammateID)
  if not teammateID then
    return
  end
  self:_RemoveTeammate(teammateID)
  if Server.TeamServer:GetTeamNum() == 1 then
    Module.Team.Config.evtIsInTeamChanged:Invoke(false)
  end
end

-- Original source @TeamField.lua, lines 140-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:_RemoveTeammate]
TeamField.RemoveTeammate = function(self, teammateID)
  local seatIndex = self:FindSeat(teammateID)
  if 0 < seatIndex then
    self.teamSeats[seatIndex]._isDestory = true
    for seatIndex, teammateInfo in ipairs(self.teamSeats) do
      Module.Team.Config.evtSeatInfoChanged:Invoke(seatIndex, teammateInfo)
    end
  end
end

-- Original source @TeamField.lua, lines 150-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:FindSeat]
TeamField.FindSeat = function(self, teammateID)
  if self.teamSeats then
    for seatIndex, teammateInfo in ipairs(self.teamSeats) do
      if teammateInfo.PlayerID == teammateID then
        return seatIndex
      end
    end
  end
  return -1
end

-- Original source @TeamField.lua, lines 161-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnYouAreKicked]
TeamField.OnYouAreKicked = function(self)
  Module.Team.Config.evtIsInTeamChanged:Invoke(false)
  self.teamSeats = nil
  self:ResetInviteTime()
end

-- Original source @TeamField.lua, lines 167-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnYouLeaveTeam]
TeamField.OnYouLeaveTeam = function(self)
  Module.Team.Config.evtIsInTeamChanged:Invoke(false)
  self.teamSeats = nil
end

-- Original source @TeamField.lua, lines 172-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnCaptialChanged]
TeamField.OnCaptialChanged = function(self)
  if Server.TeamServer:GetCapitalID() == Server.AccountServer:GetPlayerId() and (not Server.GameModeServer:GetMatchModeID() or Server.GameModeServer:GetMatchModeID() == 0) then
    Module.ArmedForce:ClearOutfitFlowFlag()
  end
  if self.teamSeats then
    for seatIndex, teammateInfo in ipairs(self.teamSeats) do
      Module.Team.Config.evtSeatInfoChanged:Invoke(seatIndex, teammateInfo)
    end
  end
end

-- Original source @TeamField.lua, lines 198-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnTeammateLevelChanged]
TeamField.OnTeammateLevelChanged = function(self, teammateID)
  if not self.teamSeats then
    return
  end
  local seatIndex = self:FindSeat(teammateID)
  if seatIndex < 1 then
    return
  end
  local teammateInfo = Server.TeamServer:FindMember(teammateID)
  self.teamSeats[seatIndex] = teammateInfo
  Module.Team.Config.evtSeatInfoChanged:Invoke(seatIndex, teammateInfo)
end

-- Original source @TeamField.lua, lines 211-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnTeamInfosUpdated]
TeamField.OnTeamInfosUpdated = function(self)
  if not self.teamSeats then
    self.teamSeats = {}
    for _, v in pairs(Server.TeamServer:GetMembers() or {}) do
      table.insert(self.teamSeats, v)
    end
    table.sort(self.teamSeats, Server.TeamServer.TeamSeatSortFunc)
    for seatIndex = 1, 4 do
      Module.Team.Config.evtSeatInfoChanged:Invoke(seatIndex, self.teamSeats[seatIndex])
    end
  else
    local curCount = #self.teamSeats
    for seatIndex = curCount, 1, -1 do
      table.remove(self.teamSeats, seatIndex)
      Module.Team.Config.evtSeatInfoChanged:Invoke(seatIndex, nil)
    end
    for _, v in pairs(Server.TeamServer:GetMembers() or {}) do
      table.insert(self.teamSeats, v)
    end
    table.sort(self.teamSeats, Server.TeamServer.TeamSeatSortFunc)
    for seatIndex, teammateInfo in ipairs(self.teamSeats) do
      Module.Team.Config.evtSeatInfoChanged:Invoke(seatIndex, teammateInfo)
    end
  end
end

-- Original source @TeamField.lua, lines 244-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:InitData]
TeamField.InitData = function(self)
  if Server.AccountServer:IsInTeam() then
    self.teamSeats = {}
    for _, v in pairs(Server.TeamServer:GetMembers() or {}) do
      table.insert(self.teamSeats, v)
    end
    table.sort(self.teamSeats, Server.TeamServer.TeamSeatSortFunc)
  end
  self.bMatchTeammateState = Facade.ConfigManager:GetUserBoolean("IsMatchTeammate", true)
end

-- Original source @TeamField.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:SetInvitePanel]
TeamField.SetInvitePanel = function(self, invitePanel)
  self.invitePanel = invitePanel
end

-- Original source @TeamField.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:GetInvitePanel]
TeamField.GetInvitePanel = function(self)
  return self.invitePanel
end

-- Original source @TeamField.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:GetMicPanelState]
TeamField.GetMicPanelState = function(self)
  return self.micPanelState
end

-- Original source @TeamField.lua, lines 271-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:SetMicPanelState]
TeamField.SetMicPanelState = function(self, status)
  self.micPanelState = status
  Module.Team.Config.evtMicPanelStateChanged:Invoke()
end

-- Original source @TeamField.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:GetSpeakerPanelState]
TeamField.GetSpeakerPanelState = function(self)
  return self.speakerPanelState
end

-- Original source @TeamField.lua, lines 281-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:SetSpeakerPanelState]
TeamField.SetSpeakerPanelState = function(self, status)
  self.speakerPanelState = status
  Module.Team.Config.evtSpeakerPanelStateChanged:Invoke()
end

-- Original source @TeamField.lua, lines 287-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:SetMatchTeammateState]
TeamField.SetMatchTeammateState = function(self, s)
  self.bMatchTeammateState = s
  Facade.ConfigManager:SetUserBoolean("IsMatchTeammate", s)
end

-- Original source @TeamField.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:GetMatchTeammateState]
TeamField.GetMatchTeammateState = function(self)
  return self.bMatchTeammateState
end

-- Original source @TeamField.lua, lines 297-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnMatchGatePackQuestMiss]
TeamField.OnMatchGatePackQuestMiss = function(self)
  loginfo("TeamField:OnMatchGatePackQuestMiss")
  Module.LitePackage:ResetAllDownloadedQuestIDs()
  local bPakMaybeNeedFix = Module.LitePackage:GetCantReportReason()
  if bPakMaybeNeedFix then
    Module.CommonTips:ShowSimpleTip(Module.LitePackage.Config.Loc.LITE_PAK_CHECK_PAK_DAMAGE)
  end
  if Server.TeamServer:IsInTeam() then
    Server.TeamServer:ReqUpdatePackQuest()
  end
end

-- Original source @TeamField.lua, lines 309-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnReportMatchFailedLog]
TeamField.OnReportMatchFailedLog = function(self, errorCode)
  local matchModes
  local groupId = 0
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    matchModes = Server.GameModeServer:GetMatchModes()
  else
    matchModes = Module.BattlefieldEntry:GetSelectedModeList()
    groupId = Module.BattlefieldEntry:GetGroupId()
  end
  local gameMode = matchModes and matchModes[1] and matchModes[1].game_mode
  local matchIdStr = ""
  for k, v in pairs(matchModes or {}) do
    local connectStr = matchIdStr == "" and "" or ","
    matchIdStr = matchIdStr .. connectStr .. v.match_mode_id
  end
  local packIds = Server.LitePackServer:GetAllDownloadedQuestIDs()
  local packIdStr = ""
  for k, v in pairs(packIds or {}) do
    local connectStr = packIdStr == "" and "" or ","
    packIdStr = packIdStr .. connectStr .. v
  end
  local downloadedMapIdStr = ""
  local allMatchModes = {}
  if gameMode == MatchGameMode.WorldGameMode then
    allMatchModes = Module.SandBoxMap:GetCurrentValidMatchModes()
  else
    openedMaps = Server.GameModeServer:GetOpenedMapInGroup(groupId)
    for k, v in pairs(openedMaps or {}) do
      table.insert(allMatchModes, v.mode)
    end
  end
  for k, v in pairs(allMatchModes or {}) do
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(v.map_id)
    if Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName) then
      local connectStr = downloadedMapIdStr == "" and "" or ","
      local mapId = v.map_id or "?"
      downloadedMapIdStr = downloadedMapIdStr .. connectStr .. mapId
    end
  end
  local logContentStr = string.format("packIds:%s,downloadedMapIds:%s", packIdStr, downloadedMapIdStr)
  local reportData = {
    ErrCode = errorCode or 0,
    GameMode = gameMode or 0,
    MatchGrupId = groupId or 0,
    MatchModeIds = matchIdStr,
    LogContent = logContentStr
  }
  LogAnalysisTool.DoSendMatchFailedLog(reportData)
end

-- Original source @TeamField.lua, lines 362-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:OnMPCheckPresetFailed]
TeamField.OnMPCheckPresetFailed = function(self, ntf)
  if Server.ArmedForceServer:GetCurArmedForceMode() ~= EArmedForceMode.MP then
    logerror("TeamField:OnMPCheckPresetFailed, curArmedForceMode is not mp!!!", Server.ArmedForceServer:GetCurArmedForceMode())
    return
  end
  local playerId = Server.AccountServer:GetPlayerId()
  local detailStr = ""
  local isIncludeMe = false
  local myWeapons
  for k, v in pairs(ntf.player_info_list or {}) do
    local connectStr = detailStr == "" and "" or ","
    detailStr = detailStr .. connectStr .. v.player_id
    for i, j in pairs(v.expired_props or {}) do
      local item = ItemBase:New(j.id, 1)
      detailStr = detailStr .. "," .. item.name
    end
    if v.player_id == playerId then
      isIncludeMe = true
      myWeapons = v.expired_props
    end
  end
  logerror("TeamField:OnMPCheckPresetFailed", detailStr)
  if isIncludeMe then
    local weaponNameStr = ""
    local weaponIdStr = ""
    for k, v in pairs(myWeapons or {}) do
      local item = ItemBase:New(v.id, 1)
      local connectStr = weaponNameStr == "" and "" or Module.Team.Config.Loc.Comma
      weaponNameStr = string.format("%s%s%s", weaponNameStr, connectStr, item.name)
      connectStr = weaponIdStr == "" and "" or ","
      weaponIdStr = weaponIdStr .. connectStr .. v.id .. "," .. v.gid
    end
    
    local function fConfirm()
      local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
      logerror("TeamField:OnMPCheckPresetFailed, confirm reset", slotGroupId, weaponIdStr)
      for k, v in pairs(myWeapons or {}) do
        Module.Gunsmith:ResetWeaponPart(v.id, v.gid, slotGroupId)
      end
    end
    
    local titleStr = StringUtil.Key2StrFormat(Module.Team.Config.Loc.AdapterExpired, {weaponNames = weaponNameStr})
    local confirmStr = Module.Team.Config.Loc.Reset
    local cancelStr = Module.Team.Config.Loc.NotReset
    Module.CommonTips:ShowConfirmWindow(titleStr, fConfirm, nil, cancelStr, confirmStr)
  else
    Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.TeammateAdapterExpired)
  end
end

-- Original source @TeamField.lua, lines 411-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TeamModule.TeamField][string:ReleaseGameInvite]
TeamField.ReleaseGameInvite = function(self, forceDestroy)
  forceDestroy = setdefault(forceDestroy, false)
  if forceDestroy then
    self.GameTeamInviteViewModel:Release()
    self.GameTeamInviteViewModel = nil
    return
  end
end

return TeamField
