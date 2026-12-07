-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField
-- Debug sources: =?, @BattlefieldEntryField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldEntryField = {}

-- Original source @BattlefieldEntryField.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetModeList].<upvalue:log>
BattlefieldEntryField.GetModeList = function(...)
  loginfo(...)
end

-- Original source @BattlefieldEntryField.lua, lines 18-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:Ctor]
BattlefieldEntryField.Ctor = function(self)
  self._groupId = Server.GameModeServer.EnumGroupID.OFFDEF
  self._groupType = -1
  self._mapList = {}
  self._members = {}
  self._bHasResetMap = false
  self._heroId2NamePosition = {}
  self._prepareState = -1
  self._matchId = 0
  self._matchTipsHD = nil
  self:_InitLuaEvents()
  self._bOpeningMainPanelByGameFlowChange = false
end

-- Original source =?, lines 45-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:ResetToDefaultMaps]
BattlefieldEntryField.ResetToDefaultMaps = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1._osEntryReq
  if L1_1 then
    L2_1 = ResolveMpHotBoardGroup
    L3_1 = L1_1.jumpId
    L4_1 = L1_1.matchModeId
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = _UPVALUE1_.Server
    L3_1 = L3_1.GameModeServer
    if L2_1 and L3_1 then
      L4_1 = L3_1.GetIsModeOpen
      if L4_1 then
        L5_1 = L3_1
        L4_1 = L3_1.GetIsModeOpen
        L6_1 = L2_1
        L4_1 = L4_1(L5_1, L6_1)
        if L4_1 then
          L4_1 = _UPVALUE1_.Module
          L4_1 = L4_1.BattlefieldEntry
          L5_1 = L4_1
          L4_1 = L4_1.GetValidMapsByGroupId
          L6_1 = L2_1
          L4_1 = L4_1(L5_1, L6_1)
          if not L4_1 then
            L4_1 = {}
          end
          L5_1 = #L4_1
          if 0 < L5_1 then
            A0_1._osEntryReq = nil
            L5_1 = _UPVALUE2_
            L6_1 = "[IrisSafeHouseModule_OS] reset honor entryReq board="
            L7_1 = L2_1
            L5_1(L6_1, L7_1)
            L5_1 = _UPVALUE1_.Module
            L5_1 = L5_1.BattlefieldEntry
            L5_1 = L5_1.Config
            L5_1 = L5_1.evtBattlefieldEntryMapChanged
            L6_1 = L5_1
            L5_1 = L5_1.Invoke
            L7_1 = L4_1
            L5_1(L6_1, L7_1)
            return
          end
        end
      end
    end
  end
  L2_1 = _UPVALUE3_
  L3_1 = A0_1
  return L2_1(L3_1)
end

-- Original source @BattlefieldEntryField.lua, lines 45-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_InitLuaEvents]
BattlefieldEntryField.InitLuaEvents = function(self)
  self:AddLuaEvent(Config.evtBattlefieldEntryMapChanged, self._OnMapChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamCreated, self._OnTeamCreated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtReadyStateChanged, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateStateChanged, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateDisplayChanged, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateEquipChange, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamModesChanged, self._OnTeamModesChanged, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtEndMatching, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtTdmPlayerArmedForceChanged, self._OnPlayerArmedForceChanged, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtOnTDMMapBoardInfoUpdated, self._OnTDMMapBoardInfoUpdated, self)
  self:AddLuaEvent(Server.TipsRecordServer.events.evtTipsRecordFetchDataFinished, self._OnTipsRecordFetchDataFinished, self)
end

-- Original source @BattlefieldEntryField.lua, lines 69-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_LoadNamePosition]
BattlefieldEntryField.LoadNamePosition = function(self)
  local namePositionDb = setdefault(Facade.TableManager:GetTable("NamePosition"), {})
  local tmpTable = {}
  for _, v in pairs(namePositionDb) do
    tmpTable[tonumber(v.HeroID)] = {
      v.XOffset,
      v.YOffset,
      v.ZOffset
    }
  end
  self._heroId2NamePosition = tmpTable
end

-- Original source @BattlefieldEntryField.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:UpdateMembersFromServer]
BattlefieldEntryField.UpdateMembersFromServer = function(self)
  self:SetMembers(Server.TeamServer:GetMembers())
end

-- Original source @BattlefieldEntryField.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetMembers]
BattlefieldEntryField.GetMembers = function(self)
  return self._members
end

-- Original source @BattlefieldEntryField.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetMembers]
BattlefieldEntryField.SetMembers = function(self, members)
  self._members = members
end

-- Original source @BattlefieldEntryField.lua, lines 90-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetMember]
BattlefieldEntryField.GetMember = function(self, playerId)
  for _, value in ipairs(self._members) do
    if value.PlayerID == playerId then
      return value
    end
  end
  return nil
end

-- Original source @BattlefieldEntryField.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetGroupId]
BattlefieldEntryField.GetGroupId = function(self)
  return self._groupId
end

-- Original source @BattlefieldEntryField.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetGroupId]
BattlefieldEntryField.SetGroupId = function(self, groupId)
  self._groupId = groupId
end

-- Original source @BattlefieldEntryField.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetGroupType]
BattlefieldEntryField.GetGroupType = function(self)
  return self._groupType
end

-- Original source @BattlefieldEntryField.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetGroupType]
BattlefieldEntryField.SetGroupType = function(self, groupType)
  self._groupType = groupType
end

-- Original source @BattlefieldEntryField.lua, lines 117-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetModeList]
BattlefieldEntryField.GetModeList__L117_129 = function(self)
  local mapList = self:GetMapList()
  if #mapList == 0 then
    log("BattlefieldEntryField:GetModeList empty maplist")
    return {}
  end
  local modeList = {}
  for key, value in pairs(mapList) do
    table.insert(modeList, value.mode)
  end
  return modeList
end

-- Original source @BattlefieldEntryField.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetMapList]
BattlefieldEntryField.GetMapList = function(self)
  return self._mapList
end

-- Original source @BattlefieldEntryField.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetMapList]
BattlefieldEntryField.SetMapList = function(self, mapList)
  self._mapList = mapList
end

-- Original source @BattlefieldEntryField.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:ClearLoadoutInfo]
BattlefieldEntryField.ClearLoadoutInfo = function(self)
  self.armedForceInfoList = {}
end

-- Original source @BattlefieldEntryField.lua, lines 144-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:UpdateLoadoutInfo]
BattlefieldEntryField.UpdateLoadoutInfo = function(self, armedForceShowInfo)
  for i, v in ipairs(self.armedForceInfoList) do
    if v.player_id == armedForceShowInfo.player_id then
      self.armedForceInfoList[i] = armedForceShowInfo
    end
  end
end

-- Original source @BattlefieldEntryField.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetLoadoutInfo]
BattlefieldEntryField.GetLoadoutInfo = function(self, playerId)
  for i, v in ipairs(self.armedForceInfoList) do
    if v.player_id == playerId then
      return v
    end
  end
end

-- Original source @BattlefieldEntryField.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:UpdateLoadoutInfoArray]
BattlefieldEntryField.UpdateLoadoutInfoArray = function(self, armedForceInfoList)
  self.armedForceInfoList = armedForceInfoList
end

-- Original source @BattlefieldEntryField.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetLoadoutInfoArray]
BattlefieldEntryField.GetLoadoutInfoArray = function(self)
  return self.armedForceInfoList
end

-- Original source @BattlefieldEntryField.lua, lines 170-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetHasResetMap]
BattlefieldEntryField.GetHasResetMap = function(self)
  logwarning("BattlefieldEntryField:GetHasResetMap", self._bHasResetMap)
  return self._bHasResetMap
end

-- Original source @BattlefieldEntryField.lua, lines 177-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:FromHeroID2NameOffset]
BattlefieldEntryField.FromHeroID2NameOffset = function(self, heroId)
  if not self._heroId2NamePosition then
    self:_LoadNamePosition()
  end
  return self._heroId2NamePosition[heroId]
end

-- Original source @BattlefieldEntryField.lua, lines 189-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:ResetToDefaultMaps].<upvalue:(*no name)>
BattlefieldEntryField.ResetToDefaultMaps__L189_228 = function(self)
  local validGroups = Server.GameModeServer:GetAvailableTDMGroup()
  local savedGroup = Facade.ConfigManager:GetUserInt(modeSaveKey)
  logwarning("BattlefieldEntryField:ResetToDefaultMaps", savedGroup)
  if savedGroup then
    if Server.GameModeServer:GetIsModeOpen(savedGroup) then
      Config.evtBattlefieldEntryMapChanged:Invoke(Module.BattlefieldEntry:GetValidMapsByGroupId(savedGroup))
    else
      local groupId
      for k, v in pairs(validGroups) do
        if Server.GameModeServer:GetIsModeOpen(v) then
          groupId = v
          break
        end
      end
      if groupId then
        Config.evtBattlefieldEntryMapChanged:Invoke(Module.BattlefieldEntry:GetValidMapsByGroupId(groupId))
      else
        Config.evtBattlefieldEntryMapChanged:Invoke({})
        logerror("BattlefieldEntryField:ResetToDefaultMaps no open group")
      end
    end
  else
    local groupId
    for k, v in pairs(validGroups) do
      if Server.GameModeServer:GetIsModeOpen(v) then
        groupId = v
        break
      end
    end
    if groupId then
      Config.evtBattlefieldEntryMapChanged:Invoke(Module.BattlefieldEntry:GetValidMapsByGroupId(groupId))
    else
      Config.evtBattlefieldEntryMapChanged:Invoke({})
      logerror("BattlefieldEntryField:ResetToDefaultMaps no open group")
    end
  end
end

-- Original source @BattlefieldEntryField.lua, lines 237-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_OnTeamCreated]
BattlefieldEntryField.OnTeamCreated = function(self)
  loginfo("BattlefieldEntryField:_OnTeamCreated")
  if Module.BattlefieldEntry:IsInMPLobby() then
    self:_OnMapChanged(self:GetMapList())
    self:_OnTeamInfoUpdated()
  end
end

-- Original source @BattlefieldEntryField.lua, lines 249-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_OnTeamInfoUpdated]
BattlefieldEntryField.OnTeamInfoUpdated = function(self)
  loginfo("BattlefieldEntryField:_OnTeamInfoUpdated")
  self:UpdateMembersFromServer()
  Config.evtBattlefieldEntryTeamMemberUpdated:Invoke()
end

-- Original source @BattlefieldEntryField.lua, lines 258-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_OnMapChanged]
BattlefieldEntryField.OnMapChanged = function(self, mapInfo, bShouldSendReq)
  loginfo("BattlefieldEntryField:_OnMapChanged")
  for k, v in pairs(mapInfo or {}) do
    loginfo(v.group_id, v.match_id, v.mode and v.mode.map_id)
  end
  bShouldSendReq = setdefault(bShouldSendReq, true)
  if #mapInfo ~= 0 then
    self:SetMapList(mapInfo)
    self:SetGroupId(mapInfo[1].group_id)
    self:SetGroupType(mapInfo[1].group_type)
    Module.BattlefieldEntry.Config.evtBattlefieldEntryModesChanged:Invoke(self:GetModeList())
  else
    self:SetMapList({})
    self:SetGroupId(0)
    self:SetGroupType(-1)
    logerror("BattlefieldEntryField:_OnMapChanged #mapInfo == 0!!!")
    Module.BattlefieldEntry.Config.evtBattlefieldEntryModesChanged:Invoke({})
  end
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    Server.GameModeServer:SetMatchModes(self:GetModeList())
  end
  if Server.TeamServer:IsInTeam() and Server.TeamServer:IsCaptial() and bShouldSendReq then
    logwarning("SendTeamChangeModesRequest")
    local modeList = self:GetModeList()
    local groupId = self:GetGroupId()
    Server.TeamServer:SendTeamChangeModesRequest(modeList, groupId, true, function()
      print("[darc]", "Team Maps Changed")
    end)
  end
  self:_SaveMaps()
end

-- Original source @BattlefieldEntryField.lua, lines 292-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_OnTeamModesChanged]
BattlefieldEntryField.OnTeamModesChanged = function(self, modes, groupId)
  loginfo("BattlefieldEntryField:_OnTeamModesChanged", groupId)
  logtable(modes, true)
  if modes[1] and modes[1].game_mode == MatchGameMode.TDMGameMode then
    local mapList = {}
    local matchIdList = {}
    for k, v in pairs(modes or {}) do
      table.insert(mapList, Server.GameModeServer:GetTDMMapInfo(v.match_mode_id, groupId))
      table.insert(matchIdList, v.match_mode_id)
    end
    Module.BattlefieldEntry:SetCatchedMatchIdListAndGroupId(matchIdList, groupId)
    Config.evtBattlefieldEntryMapChanged:Invoke(mapList, false)
  end
end

-- Original source @BattlefieldEntryField.lua, lines 308-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_SaveMaps]
BattlefieldEntryField.SaveMaps = function(self)
  loginfo("BattlefieldEntryField:_SaveMaps", self:GetGroupId())
  Facade.ConfigManager:SetUserInt(modeSaveKey, self:GetGroupId())
end

-- Original source @BattlefieldEntryField.lua, lines 314-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_OnPlayerArmedForceChanged]
BattlefieldEntryField.OnPlayerArmedForceChanged = function(self, armedForceShowInfo)
  loginfo("BattlefieldEntryField:_OnPlayerArmedForceChanged")
  self:UpdateLoadoutInfo(armedForceShowInfo)
end

-- Original source @BattlefieldEntryField.lua, lines 319-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_OnTDMMapBoardInfoUpdated]
BattlefieldEntryField.OnTDMMapBoardInfoUpdated = function(self)
  loginfo("BattlefieldEntryField:_OnTDMMapBoardInfoUpdated")
  self:RefreshTDMMapReddotRecorder()
  self:RefreshTDMMapSelectRecorder()
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    self:ResetToDefaultMaps()
  end
end

-- Original source @BattlefieldEntryField.lua, lines 328-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:_OnTipsRecordFetchDataFinished]
BattlefieldEntryField.OnTipsRecordFetchDataFinished = function(self)
  loginfo("BattlefieldEntryField:_OnTipsRecordFetchDataFinished")
  self._isTipsRecordFetchDataFinished = true
end

-- Original source @BattlefieldEntryField.lua, lines 336-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:RefreshTDMMapReddotRecorder]
BattlefieldEntryField.RefreshTDMMapReddotRecorder = function(self)
  loginfo("BattlefieldEntryField:RefreshTDMMapReddotRecorder")
  if not self._isTipsRecordFetchDataFinished then
    logwarning("BattlefieldEntryField:RefreshTDMMapReddotRecorder, tipsRecorServer not fetch data finished!")
    return
  end
  local reddotRecorder = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.TDMMapReddotRecorder) or {}
  local newReddotRecorder = {}
  for _, groupId in pairs(Server.GameModeServer:GetAvailableTDMGroup() or {}) do
    local modeData = Module.BattlefieldEntry:GetModeDataByGroupId(groupId)
    local groupIdLabelIdStr = string.format("%d_%s", groupId, tostring(modeData and modeData.ModeLabel))
    newReddotRecorder[groupIdLabelIdStr] = reddotRecorder[groupIdLabelIdStr] == "1" and reddotRecorder[groupIdLabelIdStr] or nil
    for _, mapInfo in pairs(Server.GameModeServer:GetTDMMapInGroup(groupId) or {}) do
      local mapData = Module.BattlefieldEntry:GetMapDataByMatchId(mapInfo.match_id, groupId)
      local groupIdMatchIdLabelIdStr = string.format("%d_%d_%s", groupId, mapInfo.match_id, tostring(mapData and mapData.MapLabel))
      newReddotRecorder[groupIdMatchIdLabelIdStr] = reddotRecorder[groupIdMatchIdLabelIdStr] == "1" and reddotRecorder[groupIdMatchIdLabelIdStr] or nil
    end
  end
  Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.TDMMapReddotRecorder, newReddotRecorder)
end

-- Original source @BattlefieldEntryField.lua, lines 360-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:RefreshTDMMapSelectRecorder]
BattlefieldEntryField.RefreshTDMMapSelectRecorder = function(self, tdmMapInfo)
  loginfo("BattlefieldEntryField:RefreshTDMMapSelectRecorder")
  if not self._isTipsRecordFetchDataFinished then
    logwarning("BattlefieldEntryField:RefreshTDMMapSelectRecorder, tipsRecorServer not fetch data finished!")
    return
  end
  local tdmMapSelectRecorder = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorder)
  if tdmMapSelectRecorder and table.nums(tdmMapSelectRecorder) > 0 then
    Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorder, {})
    local tdmMapSelectRecorderNew = {}
    for k, v in pairs(tdmMapSelectRecorder) do
      if k ~= "timeStamp" then
        local matchIdList = Module.BattlefieldEntry:ParseStrByChar(v, "_", true)
        local bannedMatchIdList = Module.BattlefieldEntry:GenType4BannedMatchIdListByGivenList(matchIdList, tonumber(k))
        tdmMapSelectRecorderNew[k] = Module.BattlefieldEntry:CombStrByChar(bannedMatchIdList, "_")
      else
        tdmMapSelectRecorderNew[k] = v
      end
    end
    tdmMapSelectRecorder = tdmMapSelectRecorderNew
  else
    tdmMapSelectRecorder = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorderNew)
  end
  tdmMapSelectRecorder = tdmMapSelectRecorder or {}
  local timeStamp = tdmMapSelectRecorder and tdmMapSelectRecorder.timeStamp
  local mapBanDurationStr = Module.BattlefieldEntry:GetTDMMapConstantStrValueByKey("MPMapBanDuration")
  local banDuration = mapBanDurationStr and mapBanDurationStr ~= "" and tonumber(mapBanDurationStr) or 90
  if timeStamp and Facade.ClockManager:GetLocalTimestamp() - timeStamp > banDuration * 24 * 3600 then
    tdmMapSelectRecorder = {}
  end
  local newTDMMapSelectRecorder = {}
  for _, groupId in pairs(Server.GameModeServer:GetAvailableTDMGroup() or {}) do
    if tdmMapSelectRecorder[tostring(groupId)] then
      local recordList = Module.BattlefieldEntry:ParseStrByChar(tdmMapSelectRecorder[tostring(groupId)], "_", true)
      local newRecordList = {}
      for _, mapInfo in pairs(Server.GameModeServer:GetTDMMapInGroup(groupId) or {}) do
        if table.contains(recordList, mapInfo.match_id) then
          table.insert(newRecordList, mapInfo.match_id)
        end
      end
      local newRecordStr = Module.BattlefieldEntry:CombStrByChar(newRecordList, "_")
      newTDMMapSelectRecorder[tostring(groupId)] = newRecordStr
    end
  end
  newTDMMapSelectRecorder.timeStamp = Facade.ClockManager:GetLocalTimestamp()
  Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorderNew, newTDMMapSelectRecorder)
end

-- Original source @BattlefieldEntryField.lua, lines 413-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetMatchTipsHD]
BattlefieldEntryField.SetMatchTipsHD = function(self, uiIns)
  loginfo("BattlefieldEntryField:SetMatchTipsHD", uiIns)
  if uiIns then
    self._matchTipsHD = makeweak(uiIns)
  else
    self._matchTipsHD = nil
  end
end

-- Original source @BattlefieldEntryField.lua, lines 422-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetMatchTipsHD]
BattlefieldEntryField.GetMatchTipsHD = function(self)
  loginfo("BattlefieldEntryField:GetMatchTipsHD", self._matchTipsHD)
  if self._matchTipsHD then
    return getfromweak(self._matchTipsHD)
  end
  return nil
end

-- Original source @BattlefieldEntryField.lua, lines 433-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:OnDeclareField]
BattlefieldEntryField.OnDeclareField = function(self)
  self:_OnTeamInfoUpdated()
end

-- Original source @BattlefieldEntryField.lua, lines 441-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:OnClearField]
BattlefieldEntryField.OnClearField = function(self)
  self:ClearLoadoutInfo()
  self._bIsPlayingIntro = nil
end

-- Original source @BattlefieldEntryField.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:OnDestroyField]
BattlefieldEntryField.OnDestroyField = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @BattlefieldEntryField.lua, lines 456-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetPrepareState]
BattlefieldEntryField.SetPrepareState = function(self, newState)
  self._prepareState = newState
end

-- Original source @BattlefieldEntryField.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetPrepareState]
BattlefieldEntryField.GetPrepareState = function(self)
  return self._prepareState
end

-- Original source @BattlefieldEntryField.lua, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetMatchId]
BattlefieldEntryField.GetMatchId = function(self)
  return self._matchId
end

-- Original source @BattlefieldEntryField.lua, lines 468-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetMatchId]
BattlefieldEntryField.SetMatchId = function(self, matchId)
  self._matchId = matchId
end

-- Original source @BattlefieldEntryField.lua, lines 472-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetSortedTDMMapConfig]
BattlefieldEntryField.GetSortedTDMMapConfig = function(self)
  return self._sortedTDMMapConfig
end

-- Original source @BattlefieldEntryField.lua, lines 476-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetSortedTDMMapConfig]
BattlefieldEntryField.SetSortedTDMMapConfig = function(self, sortedTDMMapConfig)
  self._sortedTDMMapConfig = sortedTDMMapConfig
end

-- Original source @BattlefieldEntryField.lua, lines 480-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetTDMMatchIDGroupId2ConfigRowMap]
BattlefieldEntryField.GetTDMMatchIDGroupId2ConfigRowMap = function(self)
  if not self._tdmMatchIDGroupId2ConfigRowMap then
    self._tdmMatchIDGroupId2ConfigRowMap = {}
    for k, v in pairs(Module.BattlefieldEntry.Config.TDMMapBoardConfig or {}) do
      local matchIdGroupIdStr = string.format("%d_%d", v.MatchModeID, v.GroupID)
      self._tdmMatchIDGroupId2ConfigRowMap[matchIdGroupIdStr] = v
    end
  end
  return self._tdmMatchIDGroupId2ConfigRowMap
end

-- Original source @BattlefieldEntryField.lua, lines 491-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetTDMGroupId2ConfigRowsMap]
BattlefieldEntryField.GetTDMGroupId2ConfigRowsMap = function(self)
  if not self._tdmGroupId2ConfigRowsMap then
    self._tdmGroupId2ConfigRowsMap = {}
    for k, v in pairs(Module.BattlefieldEntry.Config.TDMMapBoardConfig or {}) do
      local groupIdStr = string.format("%d", v.GroupID)
      self._tdmGroupId2ConfigRowsMap[groupIdStr] = self._tdmGroupId2ConfigRowsMap[groupIdStr] or {}
      table.insert(self._tdmGroupId2ConfigRowsMap[groupIdStr], v)
    end
  end
  return self._tdmGroupId2ConfigRowsMap
end

-- Original source @BattlefieldEntryField.lua, lines 503-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetCatchedMatchIdListByGroupId]
BattlefieldEntryField.GetCatchedMatchIdListByGroupId = function(self, groupId)
  loginfo("BattlefieldEntryField:GetCatchedMatchIdListByGroupId", groupId)
  if Server.GameModeServer:GetTDMGroupMapSelectType(groupId) == 4 then
    local tdmMapSelectRecorder = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorder)
    if tdmMapSelectRecorder and table.nums(tdmMapSelectRecorder) > 0 then
      Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorder, {})
      local tdmMapSelectRecorderNew = {}
      for k, v in pairs(tdmMapSelectRecorder) do
        if k ~= "timeStamp" then
          local matchIdList = Module.BattlefieldEntry:ParseStrByChar(v, "_", true)
          local bannedMatchIdList = Module.BattlefieldEntry:GenType4BannedMatchIdListByGivenList(matchIdList, tonumber(k))
          tdmMapSelectRecorderNew[k] = Module.BattlefieldEntry:CombStrByChar(bannedMatchIdList, "_")
        else
          tdmMapSelectRecorderNew[k] = v
        end
      end
      tdmMapSelectRecorder = tdmMapSelectRecorderNew
      Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorderNew, tdmMapSelectRecorder)
    else
      tdmMapSelectRecorder = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorderNew)
    end
    tdmMapSelectRecorder = tdmMapSelectRecorder or {}
    local matchIdListStr = tdmMapSelectRecorder and tdmMapSelectRecorder[tostring(groupId)]
    local matchIdList = Module.BattlefieldEntry:ParseStrByChar(matchIdListStr, "_", true)
    return matchIdList
  else
    return self._catchedMatchIdList and self._catchedMatchIdList[groupId]
  end
end

-- Original source @BattlefieldEntryField.lua, lines 534-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetCatchedMatchIdListAndGroupId]
BattlefieldEntryField.SetCatchedMatchIdListAndGroupId = function(self, matchIdList, groupId)
  loginfo("BattlefieldEntryField:SetCatchedMatchIdListAndGroupId", groupId)
  if matchIdList then
    logtable(matchIdList, true)
  end
  self._catchedMatchIdList = self._catchedMatchIdList or {}
  self._catchedMatchIdList[groupId] = matchIdList
  if Server.GameModeServer:GetTDMGroupMapSelectType(groupId) == 4 then
    matchIdList = Module.BattlefieldEntry:GenType4BannedMatchIdListByGivenList(matchIdList, groupId)
    local matchIdListStr = Module.BattlefieldEntry:CombStrByChar(matchIdList, "_")
    local tdmMapSelectRecorder = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorderNew)
    tdmMapSelectRecorder = tdmMapSelectRecorder or {}
    tdmMapSelectRecorder[tostring(groupId)] = matchIdListStr
    tdmMapSelectRecorder.timeStamp = tdmMapSelectRecorder.timeStamp or Facade.ClockManager:GetLocalTimestamp()
    Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.TDMMapSelectRecorderNew, tdmMapSelectRecorder)
  end
end

-- Original source @BattlefieldEntryField.lua, lines 552-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetIsPlayingIntro]
BattlefieldEntryField.SetIsPlayingIntro = function(self, bIsPlaying)
  loginfo("BattlefieldEntryField:SetIsPlayingIntro", bIsPlaying)
  self._bIsPlayingIntro = bIsPlaying or false
end

-- Original source @BattlefieldEntryField.lua, lines 557-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetIsPlayingIntro]
BattlefieldEntryField.GetIsPlayingIntro = function(self)
  return self._bIsPlayingIntro or false
end

-- Original source @BattlefieldEntryField.lua, lines 561-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:SetMapListBeforeEnterGame]
BattlefieldEntryField.SetMapListBeforeEnterGame = function(self, mapList)
  local mapInfo = mapList and mapList[1]
  local mapListStr = mapInfo and mapInfo.group_id or ""
  for k, v in pairs(mapList or {}) do
    mapListStr = mapListStr .. "," .. v.match_id
  end
  logerror("BattlefieldEntryField:SetMapListBeforeEnterGame", mapListStr)
  self._mapListBeforeEnterGame = mapList
end

-- Original source @BattlefieldEntryField.lua, lines 571-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryField][string:GetMapListBeforeEnterGame]
BattlefieldEntryField.GetMapListBeforeEnterGame = function(self)
  return self._mapListBeforeEnterGame
end

return BattlefieldEntryField
