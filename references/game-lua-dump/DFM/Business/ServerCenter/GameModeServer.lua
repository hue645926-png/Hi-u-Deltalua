-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.GameModeServer
-- Debug sources: @GameModeServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameModeServer = {}

-- Original source @GameModeServer.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:LoadGameModeInfos].<upvalue:log>
GameModeServer.LoadGameModeInfos = function(...)
  print("", "[GameModeServer]", ...)
end

-- Original source @GameModeServer.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:LoadGameModeInfos].<upvalue:printtable>
GameModeServer.LoadGameModeInfos__L18_21 = function(t, prefix)
  log(prefix)
  logtable(t)
end

-- Original source @GameModeServer.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:Ctor]
GameModeServer.Ctor = function(self)
  logwarning("GameModeServer:Ctor")
  self:InitEvent()
  self:InitData()
end

-- Original source @GameModeServer.lua, lines 39-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:OnInitServer]
GameModeServer.OnInitServer = function(self)
  self:LoadPresetData()
  self:LoadGameModeInfos()
  self:LoadRoomAvailableMatchIds()
  self:InitEntranceInfo()
end

-- Original source @GameModeServer.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:OnDestroyServer]
GameModeServer.OnDestroyServer = function(self)
  logwarning("GameModeServer:OnDestroyServer")
end

-- Original source @GameModeServer.lua, lines 50-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:InitEvent]
GameModeServer.InitEvent = function(self)
  self.Events = {
    evtMainModeUpdated = LuaEvent:NewIns("GameModeServer.evtMainModeUpdated"),
    evtSubModeUpdated = LuaEvent:NewIns("GameModeServer.evtSubModeUpdated"),
    evtPlayerNumModeUpdated = LuaEvent:NewIns("GameModeServer.evtPlayerNumModeUpdated"),
    evtMapIDUpdated = LuaEvent:NewIns("GameModeServer.evtMapIDUpdated"),
    evtMatchIDUpdated = LuaEvent:NewIns("GameModeServer.evtMatchIDUpdated"),
    evtMatchModeUpdated = LuaEvent:NewIns("GameModeServer.evtMatchModeUpdated"),
    evtOnMapBoardInfoUpdated = LuaEvent:NewIns("GameModeServer.evtOnMapBoardInfoUpdated"),
    evtOnCalling = LuaEvent:NewIns("GameModeServer.evtOnCalling"),
    evtOnBTFCalling = LuaEvent:NewIns("GameModeServer.evtOnBTFCalling"),
    evtOnChangeMultiPersonState = LuaEvent:NewIns("GameModeServer.evtOnChangeMultiPersonState"),
    evtOnRankEnableRes = LuaEvent:NewIns("GameModeServer.evtOnRankEnableRes"),
    evtTDMMapReddotUpdate = LuaEvent:NewIns("GameModeServer.evtTDMMapReddotUpdate"),
    evtOnTDMMapBoardInfoUpdated = LuaEvent:NewIns("GameModeServer.evtOnTDMMapBoardInfoUpdated"),
    evtBossModeChanged = LuaEvent:NewIns("GameModeServer.evtBossModeChanged")
  }
end

-- Original source @GameModeServer.lua, lines 71-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:InitData]
GameModeServer.InitData = function(self)
  local matchModeConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  self._unKnownGameMode = {
    match_mode_id = 0,
    game_mode = matchModeConfig["0"].GameMode,
    game_rule = matchModeConfig["0"].GameRule,
    sub_mode = matchModeConfig["0"].MatchSubMode,
    team_mode = matchModeConfig["0"].TeamMode,
    raid_id = matchModeConfig["0"].RaidID,
    map_id = matchModeConfig["0"].MapID,
    spawn_point = 0,
    add_member_type = MapBoardAddMemberType.AutoAddMember,
    equip_price = 0,
    equip_price_max = 0,
    reborn_boss_type = MatchRebornBossType.RebornBossTypeNone
  }
  self:ResetMatchMode()
  self._matchModeInfos = {}
  self._nightMatchModeInfos = {}
  self._floodMatchModeInfos = {}
  self._poisonMatchModeInfos = {}
  self._bossMatchModeInfos = {}
  self._peakRankMatchModeInfos = {}
  self._entranceDifficulty = {}
  self._gameModeElements = {
    MainMode = 1,
    SubMode = 1,
    PlayerNumMode = 2,
    MapID = 22,
    LevelName = "None"
  }
  self._matchID = "0"
  self._matchModes = {}
  self._presetMainModes = {
    EGameMainMode.SOL,
    EGameMainMode.PVE,
    EGameMainMode.BigWorld,
    EGameMainMode.TDM
  }
  self._presetSubModes = {
    EGameSubMode.SOL_PMC,
    EGameSubMode.SOL_SCAV,
    EGameSubMode.SOL_SOL,
    EGameSubMode.PVE_Easy,
    EGameSubMode.PVE_Normal,
    EGameSubMode.PVE_Diffcult,
    EGameSubMode.PVE_RealWar,
    EGameSubMode.BW_LEVEL1,
    EGameSubMode.BW_LEVEL2,
    EGameSubMode.BW_LEVEL3,
    EGameSubMode.BW_LEVEL4,
    EGameSubMode.TDM_LEVEL1,
    EGameSubMode.TDM_LEVEL2,
    EGameSubMode.TDM_LEVEL3,
    EGameSubMode.TDM_LEVEL4,
    EGameSubMode.TDM_LEVEL5
  }
  self._presetPlayerNumModes = {
    EGamePlayerNumMode.Single,
    EGamePlayerNumMode.Double,
    EGamePlayerNumMode.Triple,
    EGamePlayerNumMode.Quadruple,
    EGamePlayerNumMode.Tweenty
  }
  self._presetMapInfos = {}
  self._presetMatchIDs = {}
  self._gameModeInfos = {}
  self._roomMatchIdAvailableTree = {}
  self._roomMatchId2InfoTable = {}
  self.unPlayedConversation = {}
  self.coolingTime = -1
  self.callingCD = -1
  self.callingStartTime = 0
  self.noConverStartTime = 0
  self._TDMMapInfo = {}
  self._RaidRewardInfo = {}
  self._raidFinishInfos = {}
  self._raidRewardInfos = {}
  self._arenaModeInfos = {}
  self._arenaGameRuleInfos = {}
  self.fetchMapBoardDataSucceed = false
  self._bMultiPerson = true
  self._bNeedPlayChangeModeAnim = false
  self._bossType = -1
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.OnSeasonLevelChanged, self)
end

-- Original source @GameModeServer.lua, lines 173-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:InitEntranceInfo]
GameModeServer.InitEntranceInfo = function(self)
  self._worldEntInfos = {}
  if worldEntCfgDataTable then
    for _, v in pairs(worldEntCfgDataTable) do
      local mapID = tonumber(v.MapID)
      if self:IsValidMapID(mapID) then
        self._worldEntInfos[mapID] = {
          MapID = mapID,
          EntranceIdx = tonumber(v.EntranceIdx),
          EntranceMainName = v.EntranceMainName,
          EntranceSubName = v.EntranceSubName,
          EntranceOrientation = v.EntranceOrientation,
          EntranceDesc = v.EntranceDesc,
          EntranceThumbnail = v.EntranceThumbnail,
          IsDefault = false
        }
      elseif mapID == -1 then
        self._defaultWorldEntInfo = {
          MapID = -1,
          EntranceIdx = -1,
          EntranceMainName = v.EntranceMainName,
          EntranceSubName = v.EntranceSubName,
          EntranceOrientation = v.EntranceOrientation,
          EntranceDesc = v.EntranceDesc,
          EntranceThumbnail = v.EntranceThumbnail,
          IsDefault = true
        }
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 207-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:LoadPresetData]
GameModeServer.LoadPresetData = function(self)
  loginfo("GameModeServer:LoadPresetData")
  local mapConfigDB = Facade.TableManager:GetTable("MapConfig")
  for _, v in pairs(mapConfigDB) do
    local mapID = tonumber(v.MapID)
    local mapName = v.DisplayName
    local levelName = v.LevelName
    local mapDesc = v.MapDesc
    self._presetMapInfos[mapID] = {
      MapID = mapID,
      MapName = mapName,
      LevelName = levelName,
      MapDesc = mapDesc
    }
  end
end

-- Original source @GameModeServer.lua, lines 226-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ClearPresetData]
GameModeServer.ClearPresetData = function(self)
  loginfo("GameModeServer:ClearPresetData")
  self._presetMapInfos = {}
end

-- Original source @GameModeServer.lua, lines 231-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckUnknowMode]
GameModeServer.CheckUnknowMode = function(self, gameMode)
  local bIsUnknow = self:CheckSameMatchMode(gameMode, self._unKnownGameMode)
  loginfo("GameModeServer:CheckUnknowMode", bIsUnknow)
  return bIsUnknow
end

-- Original source @GameModeServer.lua, lines 237-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckSameMatchMode]
GameModeServer.CheckSameMatchMode = function(self, A, B)
  return A.match_mode_id == B.match_mode_id and A.reborn_boss_type == B.reborn_boss_type
end

-- Original source @GameModeServer.lua, lines 242-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:LoadRoomAvailableMatchIds]
GameModeServer.LoadRoomAvailableMatchIds = function(self)
  log("GameModeServer:LoadRoomAvailableMatchIds")
  local tab = Facade.TableManager:GetTable("MatchCommonConfig")
  for i, struct in pairs(tab) do
    local typeId = tonumber(struct.SubTypeId)
    local modeId = tonumber(struct.ModeId)
    local mapId = tonumber(struct.MapId)
    local matchNumId = tonumber(struct.SubModeId)
    local maxPlayerNum = tonumber(struct.MaxPlayerNum)
    log("GameModeServer:LoadRoomAvailableMatchIds", typeId, modeId, matchNumId, mapId)
    local matchId = string.format("%d%02d%02d%03d", typeId, modeId, matchNumId, mapId)
    local info = {
      typeId = typeId,
      modeId = modeId,
      matchNumId = matchNumId,
      mapId = mapId,
      maxPlayerNum = maxPlayerNum,
      matchId = matchId
    }
    if not self._roomMatchIdAvailableTree[typeId] then
      self._roomMatchIdAvailableTree[typeId] = {
        [modeId] = {
          [mapId] = {matchId}
        }
      }
    elseif not self._roomMatchIdAvailableTree[typeId][modeId] then
      self._roomMatchIdAvailableTree[typeId][modeId] = {
        [mapId] = {matchId}
      }
    elseif not self._roomMatchIdAvailableTree[typeId][modeId][mapId] then
      self._roomMatchIdAvailableTree[typeId][modeId][mapId] = {matchId}
    else
      table.insert(self._roomMatchIdAvailableTree[typeId][modeId][mapId], matchId)
      table.sort(self._roomMatchIdAvailableTree[typeId][modeId][mapId])
    end
    self._roomMatchId2InfoTable[matchId] = info
  end
end

-- Original source @GameModeServer.lua, lines 277-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetRoomMatchIdAvailableTree]
GameModeServer.GetRoomMatchIdAvailableTree = function(self)
  log("GameModeServer:GetRoomMatchIdAvailableTree")
  return self._roomMatchIdAvailableTree
end

-- Original source @GameModeServer.lua, lines 282-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetRoomMatchIdInfo]
GameModeServer.GetRoomMatchIdInfo = function(self, matchId)
  log("GameModeServer:GetRoomMatchIdInfo")
  return self._roomMatchId2InfoTable[matchId]
end

-- Original source @GameModeServer.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModes]
GameModeServer.GetMatchModes = function(self)
  return self._matchModes
end

-- Original source @GameModeServer.lua, lines 291-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeWithDefaultGameMode]
GameModeServer.GetMatchModeWithDefaultGameMode = function(self)
  local matchModes = self:GetMatchModes()
  local matchMode = matchModes and matchModes[1]
  local matchModeId = matchMode and matchMode.match_mode_id
  if not matchModeId or matchModeId == 0 then
    local defaultMatchMode = {}
    deepcopy(defaultMatchMode, self:GetUnknownGameMode())
    defaultMatchMode.game_mode = Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) and 1 or 2
    return defaultMatchMode
  end
  matchModeCopy = {}
  deepcopy(matchModeCopy, matchMode)
  return matchModeCopy
end

-- Original source @GameModeServer.lua, lines 306-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMatchModes]
GameModeServer.SetMatchModes = function(self, modes)
  local function fFetchGameModeAndMatchIdStrFromModes(matchModes)
    local matchMode = matchModes and matchModes[1]
    
    local gameMode = matchMode and matchMode.game_mode
    local matchIdStr = ""
    for k, v in pairs(matchModes or {}) do
      local connectStr = k == 1 and "" or ","
      matchIdStr = string.format("%s%s%d", matchIdStr, connectStr, v.match_mode_id)
    end
    return gameMode, matchIdStr
  end

  local gameMode, matchIdStr = fFetchGameModeAndMatchIdStrFromModes(modes)
  logerror("GameModeServer:SetMatchModes", gameMode, matchIdStr)
  modes = setdefault(modes, {})
  self._matchModes = modes
end

-- Original source @GameModeServer.lua, lines 324-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:LoadGameModeInfos]
GameModeServer.LoadGameModeInfos__L324_360 = function(self)
  local gameModeCfg = Facade.TableManager:GetTable("GameModeConfig")
  if gameModeCfg then
    printtable(gameModeCfg)
    for _, v in pairs(gameModeCfg) do
      local mainModeType = v.MainModeType
      local mainModeName = v.MainModeName
      local mainModeDesc = v.MainModeDesc
      local subModes = v.SubModes
      log("xxxxxxxxxxxddd", mainModeType, self:IsValidMainMode(mainModeType))
      if self:IsValidMainMode(mainModeType) then
        self._gameModeInfos[mainModeType] = {
          MainModeType = mainModeType,
          MainModeName = mainModeName,
          MainModeDesc = mainModeDesc,
          SubModes = {}
        }
        printtable(subModes)
        for _, V2 in pairs(subModes) do
          local subModeType = V2.SubModeType
          local subModeName = V2.SubModeName
          local subModeDesc = V2.SubModeDesc
          if self:IsValidSubMode(subModeType) then
            self._gameModeInfos[mainModeType].SubModes[subModeType] = {
              SubModeType = subModeType,
              SubModeName = subModeName,
              SubModeDesc = subModeDesc
            }
          end
        end
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 362-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMainMode]
GameModeServer.SetMainMode = function(self, newMainMode)
  loginfo("GameModeServer:SetMainMode", newMainMode)
  newMainMode = tonumber(newMainMode)
  if self:_CheckGameModeElement(EGameModeElemType.MainModeType, newMainMode) and self._gameModeElements.MainMode ~= newMainMode then
    self._gameModeElements.MainMode = newMainMode
    self.Events.evtMainModeUpdated:Invoke(newMainMode)
    self:UpdateMatchID(EGameModeElemType.MainModeType, newMainMode)
  end
end

-- Original source @GameModeServer.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMainMode]
GameModeServer.GetMainMode = function(self)
  return self._gameModeElements.MainMode
end

-- Original source @GameModeServer.lua, lines 378-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMainModeFromMatchId]
GameModeServer.GetMainModeFromMatchId = function(self, matchId)
  log("GameModeServer:GetMainModeFromMatchId")
  return string.sub(matchId, 1, 1)
end

-- Original source @GameModeServer.lua, lines 383-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetSubMode]
GameModeServer.SetSubMode = function(self, newSubMode)
  loginfo("GameModeServer:SetSubMode", newSubMode)
  newSubMode = tonumber(newSubMode)
  if self:_CheckGameModeElement(EGameModeElemType.SubModeType, newSubMode) and self._gameModeElements.SubMode ~= newSubMode then
    self._gameModeElements.SubMode = newSubMode
    self.Events.evtSubModeUpdated:Invoke(newSubMode)
    self:UpdateMatchID(EGameModeElemType.SubModeType, newSubMode)
  end
end

-- Original source @GameModeServer.lua, lines 395-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetSubMode]
GameModeServer.GetSubMode = function(self)
  return self._gameModeElements.SubMode
end

-- Original source @GameModeServer.lua, lines 399-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetSubModeFromMatchId]
GameModeServer.GetSubModeFromMatchId = function(self, matchId)
  log("GameModeServer:GetSubModeFromMatchId")
  return string.sub(matchId, 2, 3)
end

-- Original source @GameModeServer.lua, lines 404-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetPlayerNumMode]
GameModeServer.SetPlayerNumMode = function(self, newPlayerNumMode)
  loginfo("GameModeServer:SetPlayerNumMode", newPlayerNumMode)
  if self:_CheckGameModeElement(EGameModeElemType.PlayerNumModeType, newPlayerNumMode) and self._gameModeElements.PlayerNumMode ~= newPlayerNumMode then
    self._gameModeElements.PlayerNumMode = newPlayerNumMode
    self.Events.evtPlayerNumModeUpdated:Invoke(newPlayerNumMode)
    self:UpdateMatchID(EGameModeElemType.PlayerNumModeType, newPlayerNumMode)
  end
end

-- Original source @GameModeServer.lua, lines 415-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ConvertPlayerNumToMode]
GameModeServer.ConvertPlayerNumToMode = function(self, playerNum)
  playerNum = setdefault(playerNum, 1)
  local minPlayerNum = 1
  local maxPlayerNum = 20
  if playerNum >= minPlayerNum and playerNum <= maxPlayerNum then
    for _, v in pairs(self._presetPlayerNumModes) do
      if v == playerNum then
        self:SetPlayerNumMode(playerNum)
        return playerNum
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 429-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ConvertPlayerModeToNum]
GameModeServer.ConvertPlayerModeToNum = function(self, playerNumMode)
  if playerNumMode == EDSMatchSubMode.kDSMatchSubModeSolo then
    return 1
  end
  if playerNumMode == EDSMatchSubMode.kDSMatchSubModeDouble then
    return 2
  end
  if playerNumMode == EDSMatchSubMode.kDSMatchSubModeThreeMember then
    return 3
  end
  if playerNumMode == EDSMatchSubMode.kDSMatchSubModeFourMember then
    return 4
  end
  if playerNumMode == EDSMatchSubMode.kDSMatchSubModeTwentyMember then
    return 20
  end
end

-- Original source @GameModeServer.lua, lines 447-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMaxPlayerNum]
GameModeServer.GetMaxPlayerNum = function(self)
  return self:ConvertPlayerModeToNum(self:GetPlayerNumMode())
end

-- Original source @GameModeServer.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPlayerNumMode]
GameModeServer.GetPlayerNumMode = function(self)
  return self._matchModeInfo.team_mode
end

-- Original source @GameModeServer.lua, lines 455-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPlayerModeFromMatchId]
GameModeServer.GetPlayerModeFromMatchId = function(self, matchId)
  log("GameModeServer:GetPlayerModeFromMatchId")
  return string.sub(matchId, 4, 5)
end

-- Original source @GameModeServer.lua, lines 460-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMapID]
GameModeServer.SetMapID = function(self, newMapID)
  loginfo("GameModeServer:SetMapID", newMapID)
  if self:_CheckGameModeElement(EGameModeElemType.MapIDType, newMapID) and self._gameModeElements.MapID ~= newMapID then
    self._gameModeElements.MapID = newMapID
    self._gameModeElements.LevelName = self._presetMapInfos[newMapID].LevelName
    loginfo("GameModeServer:SetMapID", newMapID)
    self.Events.evtMapIDUpdated:Invoke(newMapID)
    self:UpdateMatchID(EGameModeElemType.MapIDType, newMapID)
  end
end

-- Original source @GameModeServer.lua, lines 473-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMapIDByEntranceId]
GameModeServer.CheckMapIDByEntranceId = function(self, entranceId, targetMapId, bIsBoss)
  bIsBoss = setdefault(bIsBoss, false)
  if bIsBoss then
    local match = self._bossMatchModeInfos[entranceId]
    if match then
      for key, targetMode in pairs(match) do
        for _, value in pairs(targetMode) do
          if tonumber(value.mode.map_id) == targetMapId then
            return true
          end
        end
      end
    end
  else
    local match = self._matchModeInfos[entranceId]
    if match then
      for key, targetMode in pairs(match) do
        for _, value in pairs(targetMode) do
          if tonumber(value.mode.map_id) == targetMapId then
            return true
          end
        end
      end
    end
    match = self._nightMatchModeInfos[entranceId]
    if match then
      for key, targetMode in pairs(match) do
        for _, value in pairs(targetMode) do
          if tonumber(value.mode.map_id) == targetMapId then
            return true
          end
        end
      end
    end
    match = self._floodMatchModeInfos[entranceId]
    if match then
      for key, targetMode in pairs(match) do
        for _, value in pairs(targetMode) do
          if tonumber(value.mode.map_id) == targetMapId then
            return true
          end
        end
      end
    end
    match = self._poisonMatchModeInfos[entranceId]
    if match then
      for key, targetMode in pairs(match) do
        for _, value in pairs(targetMode) do
          if tonumber(value.mode.map_id) == targetMapId then
            return true
          end
        end
      end
    end
    match = self._arenaModeInfos[entranceId]
    if match then
      for key, targetMode in pairs(match) do
        if tonumber(targetMode.mode.map_id) == targetMapId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 539-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMapID]
GameModeServer.GetMapID = function(self)
  local matchModes = self:GetMatchModes()
  local matchMode = matchModes and matchModes[1]
  return matchMode and matchMode.map_id or 0
end

-- Original source @GameModeServer.lua, lines 545-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMatchID]
GameModeServer.SetMatchID = function(self, matchId)
  loginfo("GameModeServer:SetMatchID, Set New MatchID", self._matchID, matchId)
  if matchId and string.sub(matchId, 1, 1) == "2" then
    logwarning("GameModeServer:SetMatchID, matchId is TDM matchId!")
    matchId = 0
  end
  self:SetMainMode(tonumber(string.sub(matchId, 1, 1)))
  self:SetSubMode(tonumber(string.sub(matchId, 2, 3)))
  self:SetPlayerNumMode(tonumber(string.sub(matchId, 4, 5)))
  self:SetMapID(tonumber(string.sub(matchId, 6, 8)))
end

-- Original source @GameModeServer.lua, lines 559-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetLevelName]
GameModeServer.GetLevelName = function(self, mapId)
  mapId = mapId or self:GetMapID()
  return self._presetMapInfos[mapId] and self._presetMapInfos[mapId].LevelName or "NONE"
end

-- Original source @GameModeServer.lua, lines 564-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMatchId]
GameModeServer.SetMatchId__L564_567 = function(self, matchId)
  log("GameModeServer:SetMatchId", matchId)
  self:SetMatchID(matchId)
end

-- Original source @GameModeServer.lua, lines 569-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchID]
GameModeServer.GetMatchID = function(self)
  return self._matchID
end

-- Original source @GameModeServer.lua, lines 573-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchId]
GameModeServer.GetMatchId__L573_575 = function(self)
  return self:GetMatchID()
end

-- Original source @GameModeServer.lua, lines 577-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:UpdateMatchID]
GameModeServer.UpdateMatchID = function(self, updatedPart, newPartValue)
  loginfo("MatchID Updated", updatedPart, newPartValue)
  self._matchID = self:_GameModeToMatchID()
  self.Events.evtMatchIDUpdated:Invoke(self._matchID, updatedPart, newPartValue)
end

-- Original source @GameModeServer.lua, lines 583-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_GameModeToMatchID]
GameModeServer.GameModeToMatchID = function(self)
  local newMapID = self:_GenMatchIDFromElements()
  return newMapID
end

-- Original source @GameModeServer.lua, lines 588-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_CheckGameModeElement]
GameModeServer.CheckGameModeElement = function(self, gameModeElemType, gameModeElemValue)
  local checkMsg = ""
  local checkResult = true
  if gameModeElemType == EGameModeElemType.MainModeType then
    if not self:IsValidMainMode(gameModeElemValue) then
      checkMsg = "非法的游戏主模式 : " .. tostring(gameModeElemValue)
      checkResult = false
    end
  elseif gameModeElemType == EGameModeElemType.SubModeType then
    if not self:IsValidSubMode(gameModeElemValue) then
      checkMsg = "非法的游戏子模式 : " .. tostring(gameModeElemValue)
      checkResult = false
    end
  elseif gameModeElemType == EGameModeElemType.PlayerNumModeType then
    if not self:IsValidPlayerNumMode(gameModeElemValue) then
      checkMsg = "非法的游戏匹配人数模式 : " .. tostring(gameModeElemValue)
      checkResult = false
    end
  elseif gameModeElemType == EGameModeElemType.MapIDType and not self:IsValidMapID(gameModeElemValue) then
    checkMsg = "非法的游戏地图模式 : " .. tostring(gameModeElemValue)
    checkResult = false
  end
  return checkResult
end

-- Original source @GameModeServer.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsValidMainMode]
GameModeServer.IsValidMainMode = function(self, mainMode)
  return table.contains(self._presetMainModes, mainMode)
end

-- Original source @GameModeServer.lua, lines 619-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsValidSubMode]
GameModeServer.IsValidSubMode = function(self, subMode)
  return table.contains(self._presetSubModes, subMode)
end

-- Original source @GameModeServer.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsValidPlayerNumMode]
GameModeServer.IsValidPlayerNumMode = function(self, playerNumMode)
  return table.contains(self._presetPlayerNumModes, playerNumMode)
end

-- Original source @GameModeServer.lua, lines 627-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsValidMapID]
GameModeServer.IsValidMapID = function(self, mapID)
  mapID = tonumber(mapID)
  for _, v in pairs(self._presetMapInfos) do
    if v.MapID == mapID then
      return true
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 637-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:MatchElementsToMatchID]
GameModeServer.MatchElementsToMatchID = function(self, main, sub, playerNum, mapId)
  local newMapID = string.format("%d%02d%02d%s", main, sub, playerNum, self:MapIDAsMatchIDPart(mapId))
  return newMapID
end

-- Original source @GameModeServer.lua, lines 649-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_GenMatchIDFromElements]
GameModeServer.GenMatchIDFromElements = function(self)
  local newMapID = string.format("%d%02d%02d%s", self._gameModeElements.MainMode, self._gameModeElements.SubMode, self._gameModeElements.PlayerNumMode, self:MapIDAsMatchIDPart(self._gameModeElements.MapID))
  loginfo("GameModeServer:newMapID", newMapID)
  return newMapID
end

-- Original source @GameModeServer.lua, lines 662-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_MainModeElemToEnum]
GameModeServer.MainModeElemToEnum = function(self)
  local mainModeEnumStart = EGameMainMode.SOL
  local mainModeEnumEnd = EGameMainMode.TDM
  local mainMode = self._gameModeElements.MainMode
  if mainModeEnumStart <= mainMode and mainModeEnumEnd >= mainMode then
    return mainMode
  end
  return EGameMainMode.Unknown
end

-- Original source @GameModeServer.lua, lines 672-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_SubModeElemToEnum]
GameModeServer.SubModeElemToEnum = function(self)
  local subMode = self._gameModeElements.SubMode
  if self:IsSOL() then
    local subModeEnumStart = EGameSubMode.SOL_PMC
    local subModeEnumEnd = EGameSubMode.SOL_SOL
    if subMode >= subModeEnumStart and subMode <= subModeEnumEnd then
      return subMode
    end
  elseif self:IsPVE() then
    local subModeEnumStart = EGameSubMode.PVE_Easy
    local subModeEnumEnd = EGameSubMode.PVE_RealWar
    local enumOffset = EGameSubMode.PVE_Easy - 1
    subMode = subMode + enumOffset
    if subModeEnumStart <= subMode and subModeEnumEnd >= subMode then
      return subMode
    end
  elseif self:IsBigWorld() then
    local subModeEnumStart = EGameSubMode.BW_LEVEL1
    local subModeEnumEnd = EGameSubMode.BW_LEVEL4
    local enumOffset = EGameSubMode.BW_LEVEL1 - 1
    subMode = subMode + enumOffset
    if subModeEnumStart <= subMode and subModeEnumEnd >= subMode then
      return subMode
    end
  elseif self:IsTDM() then
    local subModeEnumStart = EGameSubMode.TDM_LEVEL1
    local subModeEnumEnd = EGameSubMode.TDM_LEVEL5
    local enumOffset = EGameSubMode.TDM_LEVEL1 - 1
    subMode = subMode + enumOffset
    if subModeEnumStart <= subMode and subModeEnumEnd >= subMode then
      return subMode
    end
  end
  return EGameSubMode.Unknown
end

-- Original source @GameModeServer.lua, lines 708-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:MainModeElemToEnum]
GameModeServer.MainModeElemToEnum__L708_716 = function(self, mainModeId)
  log("GameModeServer:MainModeElemToEnum")
  local mainModeEnumStart = EGameMainMode.SOL
  local mainModeEnumEnd = EGameMainMode.TDM
  if mainModeId >= mainModeEnumStart and mainModeId <= mainModeEnumEnd then
    return mainModeId
  end
  return EGameMainMode.Unknown
end

-- Original source @GameModeServer.lua, lines 718-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SubModeElemToEnum]
GameModeServer.SubModeElemToEnum__L718_753 = function(self, mainModeId, subModeId)
  log("GameModeServer:SubModeElemToEnum", mainModeId, subModeId)
  local mainMode = self:MainModeElemToEnum(mainModeId)
  if mainMode == EGameMainMode.SOL then
    local subModeEnumStart = EGameSubMode.SOL_PMC
    local subModeEnumEnd = EGameSubMode.SOL_SOL
    if subModeId >= subModeEnumStart and subModeId <= subModeEnumEnd then
      return subModeId
    end
  elseif mainMode == EGameMainMode.PVE then
    local subModeEnumStart = EGameSubMode.PVE_Easy
    local subModeEnumEnd = EGameSubMode.PVE_RealWar
    local enumOffset = EGameSubMode.PVE_Easy - 1
    subModeId = subModeId + enumOffset
    if subModeEnumStart <= subModeId and subModeEnumEnd >= subModeId then
      return subModeId
    end
  elseif mainMode == EGameMainMode.BigWorld then
    local subModeEnumStart = EGameSubMode.BW_LEVEL1
    local subModeEnumEnd = EGameSubMode.BW_LEVEL4
    local enumOffset = EGameSubMode.BW_LEVEL1 - 1
    subModeId = subModeId + enumOffset
    if subModeEnumStart <= subModeId and subModeEnumEnd >= subModeId then
      return subModeId
    end
  elseif mainMode == EGameMainMode.TDM then
    local subModeEnumStart = EGameSubMode.TDM_LEVEL1
    local subModeEnumEnd = EGameSubMode.TDM_LEVEL5
    local enumOffset = EGameSubMode.TDM_LEVEL1 - 1
    subModeId = subModeId + enumOffset
    if subModeEnumStart <= subModeId and subModeEnumEnd >= subModeId then
      return subModeId
    end
  end
  return EGameSubMode.Unknown
end

-- Original source @GameModeServer.lua, lines 755-763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_PlayerNumModeElemToEnum]
GameModeServer.PlayerNumModeElemToEnum = function(self)
  local playerNumModeEnumStart = EGamePlayerNumMode.Single
  local playerNumModeEnumEnd = EGamePlayerNumMode.Tweenty
  local playerNumMode = self._gameModeElements.PlayerNumMode
  if playerNumModeEnumStart <= playerNumMode and playerNumModeEnumEnd >= playerNumMode then
    return playerNumMode
  end
  return EGamePlayerNumMode.Unknown
end

-- Original source @GameModeServer.lua, lines 765-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:MainModeIs]
GameModeServer.MainModeIs = function(self, mainModeValue)
  return self:_MainModeElemToEnum() == mainModeValue
end

-- Original source @GameModeServer.lua, lines 769-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SubModeIs]
GameModeServer.SubModeIs = function(self, subModeValue)
  return self:_SubModeElemToEnum() == subModeValue
end

-- Original source @GameModeServer.lua, lines 773-775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:PlayerNumModeIs]
GameModeServer.PlayerNumModeIs = function(self, playerNumModeValue)
  return self:_PlayerNumModeElemToEnum() == playerNumModeValue
end

-- Original source @GameModeServer.lua, lines 777-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsSOL]
GameModeServer.IsSOL = function(self, matchModeInfo)
  matchModeInfo = matchModeInfo or self._matchModeInfo
  return matchModeInfo.game_mode == MatchGameMode.WorldGameMode and matchModeInfo.game_rule == MatchGameRule.SOLGameRule
end

-- Original source @GameModeServer.lua, lines 783-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsMP]
GameModeServer.IsMP = function(self)
  return self._matchModeInfo.game_mode == MatchGameMode.TDMGameMode
end

-- Original source @GameModeServer.lua, lines 788-791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsBattleField]
GameModeServer.IsBattleField = function(self)
  return self._matchModeInfo.game_mode == MatchGameMode.TDMGameMode and self._matchModeInfo.game_rule == MatchGameRule.TDMClassGameRule
end

-- Original source @GameModeServer.lua, lines 793-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsBreakThrough]
GameModeServer.IsBreakThrough = function(self)
  return self._matchModeInfo.game_mode == MatchGameMode.TDMGameMode and self._matchModeInfo.game_rule == MatchGameRule.TDMODGameRule
end

-- Original source @GameModeServer.lua, lines 798-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsRaid]
GameModeServer.IsRaid = function(self)
  return self._matchModeInfo.game_rule == MatchGameRule.RaidGameRule
end

-- Original source @GameModeServer.lua, lines 802-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsArena]
GameModeServer.IsArena = function(self)
  return self._matchModeInfo.game_rule == MatchGameRule.ArenaGameRule
end

-- Original source @GameModeServer.lua, lines 806-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsSOLChallenge]
GameModeServer.IsSOLChallenge = function(self)
  return self._matchModeInfo.game_rule == MatchGameRule.SOLChallengeRule
end

-- Original source @GameModeServer.lua, lines 810-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsPeakRanks]
GameModeServer.IsPeakRanks = function(self)
  return self._matchModeInfo.game_rule == MatchGameRule.PeakRanksGameRule
end

-- Original source @GameModeServer.lua, lines 815-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SubIsPMC]
GameModeServer.SubIsPMC = function(self, matchModeInfo)
  matchModeInfo = matchModeInfo or self._matchModeInfo
  return self:IsSOL(matchModeInfo) and matchModeInfo.sub_mode == MatchSubMode.SOLPMC
end

-- Original source @GameModeServer.lua, lines 820-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SubIsSCAV]
GameModeServer.SubIsSCAV = function(self, matchModeInfo)
  matchModeInfo = matchModeInfo or self._matchModeInfo
  return self:IsSOL(matchModeInfo) and matchModeInfo.sub_mode == MatchSubMode.SOLSCAV
end

-- Original source @GameModeServer.lua, lines 826-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsPVE]
GameModeServer.IsPVE = function(self, matchModeInfo)
  matchModeInfo = matchModeInfo or self._matchModeInfo
  return matchModeInfo.game_mode == MatchGameMode.WorldGameMode and matchModeInfo.game_rule == MatchGameRule.PVERaidGameRule
end

-- Original source @GameModeServer.lua, lines 833-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsBigWorld]
GameModeServer.IsBigWorld = function(self)
  return self._matchModeInfo.game_mode == MatchGameMode.WorldGameMode and self._matchModeInfo.game_rule == MatchGameRule.DiscoveryGameRule
end

-- Original source @GameModeServer.lua, lines 838-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsTDM]
GameModeServer.IsTDM = function(self)
  return self:MainModeIs(EGameMainMode.TDM)
end

-- Original source @GameModeServer.lua, lines 842-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsPlayerNumSingle]
GameModeServer.IsPlayerNumSingle = function(self)
  return self._matchModeInfo.team_mode == MatchTeamMode.TeamModeSolo
end

-- Original source @GameModeServer.lua, lines 846-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsPlayerNumDouble]
GameModeServer.IsPlayerNumDouble = function(self)
  return self._matchModeInfo.team_mode == MatchTeamMode.TeamModeDouble
end

-- Original source @GameModeServer.lua, lines 850-852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsPlayerNumTriple]
GameModeServer.IsPlayerNumTriple = function(self)
  return self._matchModeInfo.team_mode == MatchTeamMode.TeamModeThreeMember
end

-- Original source @GameModeServer.lua, lines 854-856.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsPlayerNumQuadruple]
GameModeServer.IsPlayerNumQuadruple = function(self)
  return self._matchModeInfo.team_mode == MatchTeamMode.TeamModeFourMember
end

-- Original source @GameModeServer.lua, lines 858-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsPlayerNumTweenty]
GameModeServer.IsPlayerNumTweenty = function(self)
  return self._matchModeInfo.team_mode == MatchTeamMode.TeamModeTwentyMember
end

-- Original source @GameModeServer.lua, lines 862-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:MapIDAsMatchIDPart]
GameModeServer.MapIDAsMatchIDPart = function(self, mapID)
  mapID = tonumber(mapID)
  local mapIDStr = string.format("%03d", mapID)
  return mapIDStr
end

-- Original source @GameModeServer.lua, lines 868-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetGameModeInfo]
GameModeServer.GetGameModeInfo = function(self, mainMode, subMode)
  if not mainMode and not subMode then
    mainMode = self:GetMainMode()
    subMode = self:GetSubMode()
  end
  if self:IsValidMainMode(mainMode) then
    local mainModeInfo = self._gameModeInfos[mainMode]
    if not subMode then
      return mainModeInfo
    end
    if mainModeInfo ~= nil and self:IsValidSubMode(subMode) then
      return mainModeInfo.SubModes[subMode]
    end
  end
end

-- Original source @GameModeServer.lua, lines 886-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMapInfo]
GameModeServer.GetMapInfo = function(self, mapID)
  mapID = mapID or self:GetMapID()
  return self._presetMapInfos[mapID]
end

-- Original source @GameModeServer.lua, lines 894-897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetGameModeInfos]
GameModeServer.GetGameModeInfos = function(self)
  log("GameModeServer:GetGameModeInfos")
  return self._gameModeInfos
end

-- Original source @GameModeServer.lua, lines 899-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchMode]
GameModeServer.GetMatchMode = function(self)
  return self._matchModeInfo
end

-- Original source @GameModeServer.lua, lines 903-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:RefreshMatchMode]
GameModeServer.RefreshMatchMode = function(self)
  if self._matchModeInfo then
    if self._matchModeInfo.reborn_boss_type == MatchRebornBossType.RebornBossTypeNone then
      for _, modes in pairs(self._matchModeInfos) do
        for i, targetMode in pairs(modes) do
          for _, boardInfo in pairs(targetMode) do
            local matchInfo = boardInfo.mode
            if matchInfo and self._matchModeInfo.match_mode_id == matchInfo.match_mode_id and self._matchModeInfo.add_member_type ~= boardInfo.add_member_type then
              local oldMatchMode = {}
              deepcopy(oldMatchMode, self._matchModeInfo)
              self._matchModeInfo.add_member_type = boardInfo.add_member_type
              logwarning("[Gamemode ] refresh gamemode")
              self.Events.evtMatchModeUpdated:Invoke(self._matchModeInfo, oldMatchMode, false)
              return
            end
          end
        end
      end
      for _, modes in pairs(self._nightMatchModeInfos) do
        for i, targetMode in pairs(modes) do
          for _, boardInfo in pairs(targetMode) do
            local matchInfo = boardInfo.mode
            if matchInfo and self._matchModeInfo.match_mode_id == matchInfo.match_mode_id and self._matchModeInfo.add_member_type ~= boardInfo.add_member_type then
              local oldMatchMode = {}
              deepcopy(oldMatchMode, self._matchModeInfo)
              self._matchModeInfo.add_member_type = boardInfo.add_member_type
              logwarning("[Gamemode ] refresh gamemode")
              self.Events.evtMatchModeUpdated:Invoke(self._matchModeInfo, oldMatchMode, false)
              return
            end
          end
        end
      end
      for _, modes in pairs(self._floodMatchModeInfos) do
        for i, targetMode in pairs(modes) do
          for _, boardInfo in pairs(targetMode) do
            local matchInfo = boardInfo.mode
            if matchInfo and self._matchModeInfo.match_mode_id == matchInfo.match_mode_id and self._matchModeInfo.add_member_type ~= boardInfo.add_member_type then
              local oldMatchMode = {}
              deepcopy(oldMatchMode, self._matchModeInfo)
              self._matchModeInfo.add_member_type = boardInfo.add_member_type
              logwarning("[Gamemode ] refresh gamemode")
              self.Events.evtMatchModeUpdated:Invoke(self._matchModeInfo, oldMatchMode, false)
              return
            end
          end
        end
      end
      for _, modes in pairs(self._poisonMatchModeInfos) do
        for i, targetMode in pairs(modes) do
          for _, boardInfo in pairs(targetMode) do
            local matchInfo = boardInfo.mode
            if matchInfo and self._matchModeInfo.match_mode_id == matchInfo.match_mode_id and self._matchModeInfo.add_member_type ~= boardInfo.add_member_type then
              local oldMatchMode = {}
              deepcopy(oldMatchMode, self._matchModeInfo)
              self._matchModeInfo.add_member_type = boardInfo.add_member_type
              logwarning("[Gamemode ] refresh gamemode")
              self.Events.evtMatchModeUpdated:Invoke(self._matchModeInfo, oldMatchMode, false)
              return
            end
          end
        end
      end
    else
      for _, modes in pairs(self._bossMatchModeInfos) do
        for i, targetMode in pairs(modes) do
          for _, boardInfo in pairs(targetMode) do
            local matchInfo = boardInfo.mode
            if matchInfo and self._matchModeInfo.match_mode_id == matchInfo.match_mode_id and self._matchModeInfo.add_member_type ~= boardInfo.add_member_type then
              local oldMatchMode = {}
              deepcopy(oldMatchMode, self._matchModeInfo)
              self._matchModeInfo.add_member_type = boardInfo.add_member_type
              logwarning("[Gamemode ] refresh gamemode")
              self.Events.evtMatchModeUpdated:Invoke(self._matchModeInfo, oldMatchMode, false)
              return
            end
          end
        end
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 996-998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeID]
GameModeServer.GetMatchModeID = function(self)
  return self._matchModeInfo and self._matchModeInfo.match_mode_id or 0
end

-- Original source @GameModeServer.lua, lines 1000-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetWorldEntranceCfgByGameMode]
GameModeServer.GetWorldEntranceCfgByGameMode = function(self, matchMode)
  matchMode = matchMode or self._matchModeInfo
  for _, cfg in pairs(worldEntCfgDataTable) do
    if cfg.GameMode == matchMode.game_mode and cfg.GameRuleType == matchMode.game_rule and tonumber(cfg.MapID) == matchMode.map_id and cfg.RaidID == matchMode.raid_id then
      return cfg
    end
  end
  return nil
end

-- Original source @GameModeServer.lua, lines 1014-1027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetWorldEntranceInfoByMapID]
GameModeServer.GetWorldEntranceInfoByMapID = function(self, mapId)
  local mapID = tonumber(mapId)
  for _, v in pairs(self._worldEntInfos) do
    if self:CheckMapIDByEntranceId(v.EntranceIdx, mapID) then
      return v
    end
  end
  if mapID then
    logerror(string.format("非法的地图ID（%s）: 没有在MapConfig里找到这个地图ID", tostring(mapID)))
  else
    logerror("mapid is null")
  end
  return self._defaultWorldEntInfo
end

-- Original source @GameModeServer.lua, lines 1029-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTeamMatchMode]
GameModeServer.GetTeamMatchMode = function(self)
  local teamSvr = Server.TeamServer
  return teamSvr:IsInTeam() and teamSvr:GetTeamNum() >= 2 and teamSvr:GetTeamMatchMode() or self:GetUnknownGameMode()
end

-- Original source @GameModeServer.lua, lines 1034-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTeamMatchModes]
GameModeServer.GetTeamMatchModes = function(self)
  local teamSvr = Server.TeamServer
  local teamMatchModes = teamSvr:GetTeamMatchModes()
  if teamMatchModes == nil or #teamMatchModes == 0 then
    teamMatchModes = {
      self:GetUnknownGameMode()
    }
  end
  return teamSvr:IsInTeam() and teamSvr:GetTeamNum() >= 2 and teamMatchModes or {
    self:GetUnknownGameMode()
  }
end

-- Original source @GameModeServer.lua, lines 1043-1055.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetWorldEntranceCfgByTeamMatchMode]
GameModeServer.GetWorldEntranceCfgByTeamMatchMode = function(self)
  local teamMatchMode = self:GetTeamMatchMode()
  for _, cfg in pairs(worldEntCfgDataTable) do
    if cfg.GameMode == teamMatchMode.game_mode and cfg.GameRuleType == teamMatchMode.game_rule and tonumber(cfg.MapID) == teamMatchMode.map_id and cfg.RaidID == teamMatchMode.raid_id then
      return cfg
    end
  end
  return nil
end

-- Original source @GameModeServer.lua, lines 1057-1089.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMatchMode]
GameModeServer.SetMatchMode = function(self, matchModeInfo, bShouldShowTip, bNeedCheckSwitchGameFlow)
  logwarning("GameModeServer:SetMatchMode", matchModeInfo and matchModeInfo.match_mode_id)
  if matchModeInfo then
    logtable(matchModeInfo, true)
  end
  if matchModeInfo and matchModeInfo.match_mode_id and string.sub(matchModeInfo.match_mode_id, 1, 1) == "2" then
    logwarning("GameModeServer:SetMatchMode, matchMode is TDM Mode!")
    matchModeInfo = self:GetUnknownGameMode()
  end
  bShouldShowTip = setdefault(bShouldShowTip, true)
  bNeedCheckSwitchGameFlow = setdefault(bNeedCheckSwitchGameFlow, true)
  local oldMatchModeInfo = self._matchModeInfo
  if table.isempty(matchModeInfo) then
    logwarning("GameModeServer:SetMatchMode mode is empty!")
    matchModeInfo = self:GetUnknownGameMode()
  end
  self._matchModeInfo = matchModeInfo
  self.Events.evtMatchModeUpdated:Invoke(matchModeInfo, oldMatchModeInfo, bShouldShowTip, bNeedCheckSwitchGameFlow)
  local bIsBossNew = self:CheckMatchModeIsBossMode(matchModeInfo)
  local bIsBossOld = self:CheckMatchModeIsBossMode(oldMatchModeInfo)
  if bIsBossNew ~= bIsBossOld then
    if bIsBossNew then
      self.Events.evtBossModeChanged:Invoke(bIsBossNew, matchModeInfo.reborn_boss_type)
    else
      self.Events.evtBossModeChanged:Invoke(bIsBossNew, oldMatchModeInfo.reborn_boss_type)
    end
  end
  if not self:CheckMatchModeIsPeakRank(matchModeInfo) then
    Server.SettlementServer:TakePeakMatchPendingData("PlayerIgnoreClear")
  end
end

-- Original source @GameModeServer.lua, lines 1091-1093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMatchModeBySolCfg]
GameModeServer.SetMatchModeBySolCfg = function(self, worldEntranceId, subMode)
  return self:SetMatchModeByWorldEntrancCfg(worldEntranceId, subMode)
end

-- Original source @GameModeServer.lua, lines 1099-1106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMatchModeByWorldEntrancCfg]
GameModeServer.SetMatchModeByWorldEntrancCfg = function(self, worldEntranceId, subMode)
  local ret, matchModeInfo = self:GenMatchModeByWorldEntrancCfg(worldEntranceId, subMode)
  if ret == 0 then
    self:SetMatchMode(matchModeInfo)
    self:SetMatchModes({matchModeInfo})
  end
  return ret
end

-- Original source @GameModeServer.lua, lines 1108-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckWorldntranceValid]
GameModeServer.CheckWorldntranceValid = function(self, worldEntranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  local modeList = {}
  if bIsNight then
    modeList = self._nightMatchModeInfos
  elseif bIsFlood then
    modeList = self._floodMatchModeInfos
  elseif bIsPoison then
    modeList = self._poisonMatchModeInfos
  elseif bIsBoss then
    modeList = self._bossMatchModeInfos
  else
    modeList = self._matchModeInfos
  end
  if modeList[worldEntranceId] then
    for _, mode in pairs(modeList[worldEntranceId]) do
      if next(mode) then
        return true
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 1135-1178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetWorldntranceLockState]
GameModeServer.GetWorldntranceLockState = function(self, worldEntranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  local lockReason = MapBoardLockReason.MapClose
  local modeList = {}
  if bIsNight then
    modeList = self._nightMatchModeInfos
  elseif bIsFlood then
    modeList = self._floodMatchModeInfos
  elseif bIsPoison then
    modeList = self._poisonMatchModeInfos
  elseif bIsBoss then
    modeList = self._bossMatchModeInfos
  else
    modeList = self._matchModeInfos
  end
  if modeList and modeList[worldEntranceId] then
    local index = 0
    for subMode, targetmode in pairs(modeList[worldEntranceId]) do
      for _, mapBoardInfo in pairs(targetmode) do
        index = index + 1
        if mapBoardInfo.lock_reason == MapBoardLockReason.MapOpen then
          return MapBoardLockReason.MapOpen
        elseif index == 1 then
          lockReason = mapBoardInfo.lock_reason
        elseif mapBoardInfo.lock_reason ~= MapBoardLockReason.MapClose and mapBoardInfo.lock_reason ~= MapBoardLockReason.PreMapRequiredCompletion then
          if mapBoardInfo.lock_reason == MapBoardLockReason.MapLockByOpenTime then
            lockReason = MapBoardLockReason.MapLockByOpenTime
          elseif lockReason ~= MapBoardLockReason.MapLockByOpenTime then
            if mapBoardInfo.lock_reason == MapBoardLockReason.MapLockByLevel then
              lockReason = MapBoardLockReason.MapLockByLevel
            elseif lockReason ~= MapBoardLockReason.MapLockByLevel then
              lockReason = mapBoardInfo.lock_reason
            end
          end
        end
      end
    end
  end
  return lockReason
end

-- Original source @GameModeServer.lua, lines 1181-1220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetLowestSubModeByMapId]
GameModeServer.GetTargetLowestSubModeByMapId = function(self, mapId)
  local entranceInfo = {}

  local function fGetEntranInfo(modeList)
    local info = {}
    for k, v in pairs(modeList) do
      for i, targetMode in pairs(v) do
        for s, j in pairs(targetMode) do
          if mapId == j.mode.map_id then
            info = v
            break
          end
        end
      end
    end
    return info
  end

  entranceInfo = fGetEntranInfo(self._matchModeInfos)
  if table.isempty(entranceInfo) then
    entranceInfo = fGetEntranInfo(self._nightMatchModeInfos)
  elseif table.isempty(entranceInfo) then
    entranceInfo = fGetEntranInfo(self._floodMatchModeInfos)
  elseif table.isempty(entranceInfo) then
    entranceInfo = fGetEntranInfo(self._poisonMatchModeInfos)
  elseif table.isempty(entranceInfo) then
    entranceInfo = fGetEntranInfo(self._bossMatchModeInfos)
  end
  if table.isempty(entranceInfo) then
    return nil
  else
    local submode
    for k, v in pairs(entranceInfo) do
      if submode == nil then
        submode = k
      elseif k < submode then
        submode = k
      end
    end
    return submode
  end
end

-- Original source @GameModeServer.lua, lines 1225-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckWorldntranceHasHighValueMode]
GameModeServer.CheckWorldntranceHasHighValueMode = function(self, worldEntranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  if bIsNight then
    if self._nightMatchModeInfos and self._nightMatchModeInfos[worldEntranceId] and self._nightMatchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLNight] then
      return next(self._nightMatchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLNight]) ~= nil
    else
      return false
    end
  elseif bIsFlood then
    return false
  elseif bIsPoison then
    if self._poisonMatchModeInfos and self._poisonMatchModeInfos[worldEntranceId] and self._poisonMatchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLPMC] then
      return next(self._poisonMatchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLPMC]) ~= nil
    else
      return false
    end
  elseif bIsBoss then
    if self._bossMatchModeInfos and self._bossMatchModeInfos[worldEntranceId] and self._bossMatchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLPMC] then
      return next(self._bossMatchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLPMC]) ~= nil
    else
      return false
    end
  elseif self._matchModeInfos and self._matchModeInfos[worldEntranceId] and self._matchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLPMC] then
    return next(self._matchModeInfos[worldEntranceId][MatchSubMode.ExtremeHighYieldSOLPMC]) ~= nil
  else
    return false
  end
end

-- Original source @GameModeServer.lua, lines 1262-1303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckWorldntranceHasMiddleValueMode]
GameModeServer.CheckWorldntranceHasMiddleValueMode = function(self, worldEntranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  if bIsNight then
    if self._nightMatchModeInfos and self._nightMatchModeInfos[worldEntranceId] then
      if self._nightMatchModeInfos[worldEntranceId][MatchSubMode.VeryHighYieldSOLNight] then
        return next(self._nightMatchModeInfos[worldEntranceId][MatchSubMode.VeryHighYieldSOLNight]) ~= nil
      elseif self._nightMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLNight] then
        return next(self._nightMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLNight]) ~= nil
      end
    else
      return false
    end
  elseif bIsFlood then
    if self._floodMatchModeInfos and self._floodMatchModeInfos[worldEntranceId] and self._floodMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLFlood] then
      return next(self._floodMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLFlood]) ~= nil
    else
      return false
    end
  elseif bIsPoison then
    if self._poisonMatchModeInfos and self._poisonMatchModeInfos[worldEntranceId] and self._poisonMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLPMC] then
      return next(self._poisonMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLPMC]) ~= nil
    else
      return false
    end
  elseif bIsBoss then
    if self._bossMatchModeInfos and self._bossMatchModeInfos[worldEntranceId] and self._bossMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLPMC] then
      return next(self._bossMatchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLPMC]) ~= nil
    else
      return false
    end
  elseif self._matchModeInfos and self._matchModeInfos[worldEntranceId] and self._matchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLPMC] then
    return next(self._matchModeInfos[worldEntranceId][MatchSubMode.HighYieldSOLPMC]) ~= nil
  else
    return false
  end
  return false
end

-- Original source @GameModeServer.lua, lines 1308-1340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckWorldEntranceHasLowValueMode]
GameModeServer.CheckWorldEntranceHasLowValueMode = function(self, worldEntranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  if bIsNight then
    if self._nightMatchModeInfos and self._nightMatchModeInfos[worldEntranceId] and self._nightMatchModeInfos[worldEntranceId][MatchSubMode.SOLNight] then
      return next(self._nightMatchModeInfos[worldEntranceId][MatchSubMode.SOLNight]) ~= nil
    else
      return false
    end
  elseif bIsFlood then
    return false
  elseif bIsPoison then
    if self._poisonMatchModeInfos and self._poisonMatchModeInfos[worldEntranceId] and self._poisonMatchModeInfos[worldEntranceId][MatchSubMode.SOLPMC] then
      return next(self._poisonMatchModeInfos[worldEntranceId][MatchSubMode.SOLPMC]) ~= nil
    else
      return false
    end
  elseif bIsBoss then
    if self._bossMatchModeInfos and self._bossMatchModeInfos[worldEntranceId] and self._bossMatchModeInfos[worldEntranceId][MatchSubMode.SOLPMC] then
      return next(self._bossMatchModeInfos[worldEntranceId][MatchSubMode.SOLPMC]) ~= nil
    else
      return false
    end
  elseif self._matchModeInfos and self._matchModeInfos[worldEntranceId] and self._matchModeInfos[worldEntranceId][MatchSubMode.SOLPMC] then
    return next(self._matchModeInfos[worldEntranceId][MatchSubMode.SOLPMC]) ~= nil
  else
    return false
  end
end

-- Original source @GameModeServer.lua, lines 1343-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIsHighValueMapByMapID]
GameModeServer.CheckIsHighValueMapByMapID = function(self, mapId)
  for k, v in pairs(self._matchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.ExtremeHighYieldSOLPMC
        end
      end
    end
  end
  for k, v in pairs(self._nightMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.ExtremeHighYieldSOLNight
        end
      end
    end
  end
  for k, v in pairs(self._poisonMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.ExtremeHighYieldSOLPMC
        end
      end
    end
  end
  for k, v in pairs(self._bossMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.ExtremeHighYieldSOLPMC
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 1384-1431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIsMiddleValueMapByMapID]
GameModeServer.CheckIsMiddleValueMapByMapID = function(self, mapId)
  for k, v in pairs(self._matchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.HighYieldSOLPMC
        end
      end
    end
  end
  for k, v in pairs(self._nightMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.HighYieldSOLNight or i == MatchSubMode.VeryHighYieldSOLNight
        end
      end
    end
  end
  for k, v in pairs(self._floodMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.HighYieldSOLFlood
        end
      end
    end
  end
  for k, v in pairs(self._poisonMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.HighYieldSOLPMC
        end
      end
    end
  end
  for k, v in pairs(self._bossMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.HighYieldSOLPMC
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 1434-1472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIsLowValueMapByMapID]
GameModeServer.CheckIsLowValueMapByMapID = function(self, mapId)
  for k, v in pairs(self._matchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.SOLPMC
        end
      end
    end
  end
  for k, v in pairs(self._nightMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.SOLNight
        end
      end
    end
  end
  for k, v in pairs(self._poisonMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.SOLPMC
        end
      end
    end
  end
  for k, v in pairs(self._bossMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for _, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i == MatchSubMode.SOLPMC
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 1475-1478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIsSOLHighOrMidValue]
GameModeServer.CheckIsSOLHighOrMidValue = function(self)
  local matchMode = self:GetMatchMode()
  return self:CheckIsSOLHighValue() or self:CheckIsSOLMiddleValue()
end

-- Original source @GameModeServer.lua, lines 1481-1484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIsSOLHighValue]
GameModeServer.CheckIsSOLHighValue = function(self)
  local matchMode = self:GetMatchMode()
  return matchMode.sub_mode == MatchSubMode.ExtremeHighYieldSOLPMC or matchMode.sub_mode == MatchSubMode.ExtremeHighYieldSOLNight
end

-- Original source @GameModeServer.lua, lines 1487-1491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIsSOLMiddleValue]
GameModeServer.CheckIsSOLMiddleValue = function(self)
  local matchMode = self:GetMatchMode()
  return matchMode.sub_mode == MatchSubMode.HighYieldSOLPMC or matchMode.sub_mode == MatchSubMode.HighYieldSOLNight or matchMode.sub_mode == MatchSubMode.VeryHighYieldSOLNight or matchMode.sub_mode == MatchSubMode.HighYieldSOLFlood
end

-- Original source @GameModeServer.lua, lines 1494-1497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIsSOLLowValue]
GameModeServer.CheckIsSOLLowValue = function(self)
  local matchMode = self:GetMatchMode()
  return matchMode.sub_mode == MatchSubMode.SOLPMC or matchMode.sub_mode == MatchSubMode.SOLNight
end

-- Original source @GameModeServer.lua, lines 1499-1505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetEntranceDifficulty]
GameModeServer.GetEntranceDifficulty = function(self, worldEntranceId)
  if self._entranceDifficulty[worldEntranceId] then
    return table.keys(self._entranceDifficulty[worldEntranceId])
  else
    return {}
  end
end

-- Original source @GameModeServer.lua, lines 1507-1514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckIfEntranceDifficultyUnlocked]
GameModeServer.CheckIfEntranceDifficultyUnlocked = function(self, worldEntranceId, difficulty)
  if self._entranceDifficulty[worldEntranceId] and self._entranceDifficulty[worldEntranceId][difficulty] then
    return self._entranceDifficulty[worldEntranceId][difficulty].lock_reason == MapBoardLockReason.MapOpen and Server.RoleInfoServer.seasonLevel >= self._entranceDifficulty[worldEntranceId][difficulty].need_level
  else
    return false
  end
end

-- Original source @GameModeServer.lua, lines 1518-1571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetSelectedModeDifficulty]
GameModeServer.GetSelectedModeDifficulty = function(self)
  if not self._matchModeInfo or self._matchModeInfo.match_mode_id == 0 then
    return -1
  end
  if self._matchModeInfo.reborn_boss_type == MatchRebornBossType.RebornBossTypeNone then
    for _, point in pairs(self._matchModeInfos) do
      for _, subModes in pairs(point) do
        for _, mode in pairs(subModes) do
          if mode.mode.match_mode_id == self._matchModeInfo.match_mode_id then
            return mode.difficulty
          end
        end
      end
    end
    for _, point in pairs(self._nightMatchModeInfos) do
      for _, subModes in pairs(point) do
        for _, mode in pairs(subModes) do
          if mode.mode.match_mode_id == self._matchModeInfo.match_mode_id then
            return mode.difficulty
          end
        end
      end
    end
    for _, point in pairs(self._floodMatchModeInfos) do
      for _, subModes in pairs(point) do
        for _, mode in pairs(subModes) do
          if mode.mode.match_mode_id == self._matchModeInfo.match_mode_id then
            return mode.difficulty
          end
        end
      end
    end
    for _, point in pairs(self._poisonMatchModeInfos) do
      for _, subModes in pairs(point) do
        for _, mode in pairs(subModes) do
          if mode.mode.match_mode_id == self._matchModeInfo.match_mode_id then
            return mode.difficulty
          end
        end
      end
    end
  else
    for _, point in pairs(self._bossMatchModeInfos) do
      for _, subModes in pairs(point) do
        for _, mode in pairs(subModes) do
          if mode.mode.match_mode_id == self._matchModeInfo.match_mode_id then
            return mode.difficulty
          end
        end
      end
    end
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 1573-1576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckAutomationLogin]
GameModeServer.CheckAutomationLogin = function(self, worldEntranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison)
  local matchMode = self:GetMatchModeInfoByIDAndSubMode(worldEntranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison)
  return matchMode ~= nil
end

-- Original source @GameModeServer.lua, lines 1578-1588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetAutomationLoginForMP]
GameModeServer.GetAutomationLoginForMP = function(self, groupId, mapId)
  local maps = self:GetTDMMapInGroup(groupId)
  if maps then
    for index, mapInfo in ipairs(maps) do
      if mapInfo.mode.map_id == mapId then
        return mapInfo
      end
    end
  end
  return nil
end

-- Original source @GameModeServer.lua, lines 1591-1635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GenMatchModeByWorldEntrancCfg]
GameModeServer.GenMatchModeByWorldEntrancCfg = function(self, worldEntranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  subMode, multiType = self:SetDefaultSubModeAndMultiPersonState(worldEntranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local boardInfo = self:_GetMatchModeInfo(worldEntranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local matchInfo = boardInfo and boardInfo.mode
  if not matchInfo then
    logerror("GameModeServer:SetMatchModeBySolCfg exInfo invalid ", worldEntranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    return 1, nil
  end
  local worldEntranceCfg = worldEntCfgDataTable[tostring(worldEntranceId)]
  if not worldEntranceCfg then
    logerror("GameModeServer:SetMatchModeBySolCfg worldEntranceId invalid ", worldEntranceId)
    return 2, nil
  end
  local matchModeInfo = {}
  matchModeInfo.match_mode_id = matchInfo.match_mode_id
  matchModeInfo.game_mode = matchInfo.game_mode
  matchModeInfo.game_rule = matchInfo.game_rule
  matchModeInfo.sub_mode = matchInfo.sub_mode
  matchModeInfo.team_mode = matchInfo.team_mode
  matchModeInfo.raid_id = matchInfo.raid_id
  matchModeInfo.map_id = matchInfo.map_id
  matchModeInfo.spawn_point = worldEntranceCfg.StartSpotGroup
  matchModeInfo.add_member_type = boardInfo.add_member_type
  if bIsBoss then
    matchModeInfo.equip_price = boardInfo.enter_limit_info[self:GetBossType()] and boardInfo.enter_limit_info[self:GetBossType()].equip_price or 0
    matchModeInfo.equip_price_max = boardInfo.enter_limit_info[self:GetBossType()] and boardInfo.enter_limit_info[self:GetBossType()].equip_price_max or 0
  else
    matchModeInfo.equip_price = boardInfo.equip_price
    matchModeInfo.equip_price_max = boardInfo.equip_price_max
  end
  matchModeInfo.tod_info = boardInfo.tod_info
  if bIsBoss then
    matchModeInfo.reborn_boss_type = boardInfo.boss_mode_type
  else
    matchModeInfo.reborn_boss_type = MatchRebornBossType.RebornBossTypeNone
  end
  return 0, matchModeInfo
end

-- Original source @GameModeServer.lua, lines 1637-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GenMatchModeByMatchModeID]
GameModeServer.GenMatchModeByMatchModeID = function(self, matchModeID, bIsBoss)
  bIsBoss = setdefault(bIsBoss, false)
  local entranceInfo, entranceId = self:GetEntranceInfoByMatchModeId(matchModeID, bIsBoss)
  for k, targetMode in pairs(entranceInfo) do
    for _, boardInfo in pairs(targetMode) do
      if boardInfo.mode.match_mode_id == matchModeID then
        local worldEntranceCfg = worldEntCfgDataTable[tostring(entranceId)]
        if not worldEntranceCfg then
          logerror("GameModeServer:GenMatchModeByMatchModeID worldEntranceId invalid ", entranceId)
          return nil
        end
        local matchInfo = boardInfo.mode
        local matchModeInfo = {}
        matchModeInfo.match_mode_id = matchInfo.match_mode_id
        matchModeInfo.game_mode = matchInfo.game_mode
        matchModeInfo.game_rule = matchInfo.game_rule
        matchModeInfo.sub_mode = matchInfo.sub_mode
        matchModeInfo.team_mode = matchInfo.team_mode
        matchModeInfo.raid_id = matchInfo.raid_id
        matchModeInfo.map_id = matchInfo.map_id
        matchModeInfo.spawn_point = worldEntranceCfg.StartSpotGroup
        matchModeInfo.add_member_type = boardInfo.add_member_type
        if bIsBoss then
          matchModeInfo.equip_price = boardInfo.enter_limit_info[self:GetBossType()] and boardInfo.enter_limit_info[self:GetBossType()].equip_price or 0
          matchModeInfo.equip_price_max = boardInfo.enter_limit_info[self:GetBossType()] and boardInfo.enter_limit_info[self:GetBossType()].equip_price_max or 0
        else
          matchModeInfo.equip_price = boardInfo.equip_price
          matchModeInfo.equip_price_max = boardInfo.equip_price_max
        end
        matchModeInfo.tod_info = boardInfo.tod_info
        if bIsBoss then
          matchModeInfo.reborn_boss_type = boardInfo.boss_mode_type
        else
          matchModeInfo.reborn_boss_type = MatchRebornBossType.RebornBossTypeNone
        end
        return matchModeInfo
      end
    end
  end
  logerror("GameModeServer:GenMatchModeByMatchModeID matchModeID invalid ", matchModeID)
  return nil
end

-- Original source @GameModeServer.lua, lines 1682-1712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GenArenaMatchModesByWorldEntrancCfg]
GameModeServer.GenArenaMatchModesByWorldEntrancCfg = function(self, worldEntranceId)
  worldEntranceId = setdefault(worldEntranceId, 0)
  local arenaMatchModes = {}
  local worldEntranceCfg = worldEntCfgDataTable[tostring(worldEntranceId)]
  if self._arenaModeInfos[worldEntranceId] then
    for _, boardInfo in pairs(self._arenaModeInfos[worldEntranceId]) do
      local matchInfo = boardInfo.mode
      local matchModeInfo = {}
      matchModeInfo.match_mode_id = matchInfo.match_mode_id
      matchModeInfo.game_mode = matchInfo.game_mode
      matchModeInfo.game_rule = matchInfo.game_rule
      matchModeInfo.sub_mode = matchInfo.sub_mode
      matchModeInfo.team_mode = matchInfo.team_mode
      matchModeInfo.raid_id = matchInfo.raid_id
      matchModeInfo.map_id = matchInfo.map_id
      if worldEntranceCfg then
        matchModeInfo.spawn_point = worldEntranceCfg.StartSpotGroup
      end
      matchModeInfo.add_member_type = boardInfo.add_member_type
      matchModeInfo.equip_price = boardInfo.equip_price
      matchModeInfo.tod_info = boardInfo.tod_info
      matchModeInfo.reborn_boss_type = MatchRebornBossType.RebornBossTypeNone
      table.insert(arenaMatchModes, matchModeInfo)
    end
  end
  return 0, arenaMatchModes
end

-- Original source @GameModeServer.lua, lines 1715-1741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GenPeakRankMatchMode]
GameModeServer.GenPeakRankMatchMode = function(self)
  local worldEntranceId = next(self._peakRankMatchModeInfos)
  if not worldEntranceId then
    return -1, nil
  end
  for subMode, modeList in pairs(self._peakRankMatchModeInfos[worldEntranceId]) do
    for multiType, boardInfo in pairs(modeList) do
      local matchInfo = boardInfo.mode
      if matchInfo then
        local matchModeInfo = {}
        matchModeInfo.match_mode_id = matchInfo.match_mode_id
        matchModeInfo.game_mode = matchInfo.game_mode
        matchModeInfo.game_rule = matchInfo.game_rule
        matchModeInfo.sub_mode = matchInfo.sub_mode
        matchModeInfo.team_mode = matchInfo.team_mode
        matchModeInfo.raid_id = matchInfo.raid_id
        matchModeInfo.map_id = matchInfo.map_id
        matchModeInfo.add_member_type = boardInfo.add_member_type
        matchModeInfo.equip_price = boardInfo.equip_price
        matchModeInfo.tod_info = boardInfo.tod_info
        matchModeInfo.reborn_boss_type = MatchRebornBossType.RebornBossTypeNone
        return 0, matchModeInfo
      end
    end
  end
  return -1, nil
end

-- Original source @GameModeServer.lua, lines 1743-1745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetUnknownGameMode]
GameModeServer.GetUnknownGameMode = function(self)
  return self._unKnownGameMode
end

-- Original source @GameModeServer.lua, lines 1747-1754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ResetMatchMode]
GameModeServer.ResetMatchMode = function(self)
  local oldMatchModeInfo = self._matchModeInfo
  self._matchModeInfo = {}
  deepcopy(self._matchModeInfo, self._unKnownGameMode)
  self._matchModes = {
    self._matchModeInfo
  }
  self.Events.evtMatchModeUpdated:Invoke(self._matchModeInfo, oldMatchModeInfo, false)
end

-- Original source @GameModeServer.lua, lines 1757-1792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ParseMapBoardInfo]
GameModeServer.ParseMapBoardInfo = function(self, mapBoardInfos)
  self._mapBoardInfos = {}
  for _, v in pairs(mapBoardInfos or {}) do
    local mapId = v.map_id
    self._mapBoardInfos[mapId] = {
      MapId = mapId,
      MapMatchInfos = {}
    }
    for _, v2 in pairs(v.match_info_list or {}) do
      local matchType = v2.match_type
      local lockReason = v2.lock_reason
      local teamType = v2.team_type
      local addMemberType = v2.add_member_type
      local nextOpenTime = v2.next_open_time
      local nextCloseTime = v2.next_clost_time
      local modeType = v2.mode_type
      if self._mapBoardInfos[mapId].MapMatchInfos[matchType] == nil then
        self._mapBoardInfos[mapId].MapMatchInfos[matchType] = {}
      end
      self._mapBoardInfos[mapId].MapMatchInfos[matchType][modeType] = {
        MatchType = matchType,
        LockReason = lockReason,
        TeamType = teamType,
        MemberNumber = self:_TeamTypeToMemberNumber(teamType),
        AddMemberType = addMemberType,
        NextOpenTime = nextOpenTime or 0,
        NextCloseTime = nextCloseTime or 0,
        ModeType = modeType
      }
    end
  end
  print("GameModeServer:ParseMapBoardInfo")
end

-- Original source @GameModeServer.lua, lines 1794-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetPointUnlockLevel]
GameModeServer.GetTargetPointUnlockLevel = function(self, pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  if subMode then
    multiType = self:SetDefaultMultiPersonState(pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    local matchMode = self:_GetMatchModeInfo(pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    if matchMode then
      return matchMode.need_level
    end
  else
    local modeList = {}
    if bIsNight then
      modeList = self._nightMatchModeInfos
    elseif bIsFlood then
      modeList = self._floodMatchModeInfos
    elseif bIsPoison then
      modeList = self._poisonMatchModeInfos
    elseif bIsBoss then
      modeList = self._bossMatchModeInfos
    else
      modeList = self._matchModeInfos
    end
    local level = -1
    for _, targetMode in pairs(modeList[pointId]) do
      for _, item in pairs(targetMode) do
        if level == -1 and item.lock_reason == MapBoardLockReason.MapLockByLevel then
          level = item.need_level
        elseif level > item.need_level and item.lock_reason == MapBoardLockReason.MapLockByLevel then
          level = item.need_level
        end
      end
    end
    return level
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 1833-1870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetPointUnlockLevelWithoutLockReason]
GameModeServer.GetTargetPointUnlockLevelWithoutLockReason = function(self, pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  if subMode then
    multiType = self:SetDefaultMultiPersonState(pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    local matchMode = self:_GetMatchModeInfo(pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    if matchMode then
      return matchMode.need_level
    end
  else
    local modeList = {}
    if bIsNight then
      modeList = self._nightMatchModeInfos
    elseif bIsFlood then
      modeList = self._floodMatchModeInfos
    elseif bIsPoison then
      modeList = self._poisonMatchModeInfos
    elseif bIsBoss then
      modeList = self._bossMatchModeInfos
    else
      modeList = self._matchModeInfos
    end
    local level = -1
    for _, targetMode in pairs(modeList[pointId]) do
      for _, item in pairs(targetMode) do
        if level == -1 then
          level = item.need_level
        elseif level > item.need_level then
          level = item.need_level
        end
      end
    end
    return level
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 1872-1879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetUnlockLevelByMatchMode]
GameModeServer.GetUnlockLevelByMatchMode = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  local matchBoardMode = self:GetMatchModeByMatchModeId(matchMode.match_mode_id, self:CheckMatchModeIsBossMode(matchMode))
  if matchBoardMode then
    return matchBoardMode.need_level
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 1881-1887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetUnlockLevelByMapId]
GameModeServer.GetUnlockLevelByMapId = function(self, mapId, bIsBoss)
  local matchMode = self:GetMatchModeByMapId(mapId, bIsBoss)
  if matchMode then
    return matchMode.need_level
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 1889-1901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetCostMoneyByMatchMode]
GameModeServer.GetCostMoneyByMatchMode = function(self, matchMode, type)
  matchMode = matchMode or self:GetMatchMode()
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  local matchBoardMode = self:GetTargetModeByMatchModeId(matchMode.match_mode_id, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      return self:GetBossModeLimitInfo(matchMode, type).hafcoin_admission_tickets or 0
    else
      return matchBoardMode.hafcoin_admission_tickets or 0
    end
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 1904-1908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetBossType]
GameModeServer.SetBossType = function(self, type)
  self._bossType = type
  local tipsRecordServer = Server.TipsRecordServer
  tipsRecordServer:SetNumber(tipsRecordServer.keys.BossModeType, type)
end

-- Original source @GameModeServer.lua, lines 1911-1924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetBossType]
GameModeServer.GetBossType = function(self)
  if self._bossType == -1 then
    local tipsRecordServer = Server.TipsRecordServer
    self._bossType = tipsRecordServer:GetNumber(tipsRecordServer.keys.BossModeType)
    if self._bossType == 0 then
      if Server.RebornGrowthLineServer:IsPrerequestFinished() then
        self:SetBossType(1)
      else
        self:SetBossType(2)
      end
    end
  end
  return self._bossType
end

-- Original source @GameModeServer.lua, lines 1931-1935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetBossModeLimitInfo]
GameModeServer.GetBossModeLimitInfo = function(self, matchMode, type)
  matchMode = matchMode or self:GetMatchMode()
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  return self:GetBossModeLimitInfoById(matchMode.match_mode_id, bIsBoss, type)
end

-- Original source @GameModeServer.lua, lines 1937-1946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetBossModeLimitInfoById]
GameModeServer.GetBossModeLimitInfoById = function(self, matchModeId, bIsBoss, type)
  type = setdefault(type, self:GetBossType())
  local matchBoardMode = self:GetTargetModeByMatchModeId(matchModeId, bIsBoss)
  if matchBoardMode and bIsBoss then
    return matchBoardMode.enter_limit_info[type] or {}
  end
  return {}
end

-- Original source @GameModeServer.lua, lines 1948-1999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeByMatchModeId]
GameModeServer.GetMatchModeByMatchModeId = function(self, matchModeId, bIsBoss)
  bIsBoss = setdefault(bIsBoss, false)
  if not bIsBoss then
    for _, point in pairs(self._matchModeInfos) do
      for _, targetMode in pairs(point) do
        for _, mode in pairs(targetMode) do
          if mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
    for _, point in pairs(self._nightMatchModeInfos) do
      for _, targetMode in pairs(point) do
        for _, mode in pairs(targetMode) do
          if mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
    for _, point in pairs(self._floodMatchModeInfos) do
      for _, targetMode in pairs(point) do
        for _, mode in pairs(targetMode) do
          if mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
    for _, point in pairs(self._poisonMatchModeInfos) do
      for _, targetMode in pairs(point) do
        for _, mode in pairs(targetMode) do
          if mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
  else
    for _, point in pairs(self._bossMatchModeInfos) do
      for _, targetMode in pairs(point) do
        for _, mode in pairs(targetMode) do
          if mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
  end
  return nil
end

-- Original source @GameModeServer.lua, lines 2001-2052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeByMapId]
GameModeServer.GetMatchModeByMapId = function(self, mapId, bIsBoss)
  bIsBoss = setdefault(bIsBoss, false)
  if not bIsBoss then
    for pointId, pointMatchModeInfos in pairs(self._matchModeInfos) do
      for subMode, targetMode in pairs(pointMatchModeInfos) do
        for multiType, matchModeInfo in pairs(targetMode) do
          if matchModeInfo.mode.map_id == mapId then
            return matchModeInfo
          end
        end
      end
    end
    for pointId, pointMatchModeInfos in pairs(self._nightMatchModeInfos) do
      for subMode, targetMode in pairs(pointMatchModeInfos) do
        for multiType, matchModeInfo in pairs(targetMode) do
          if matchModeInfo.mode.map_id == mapId then
            return matchModeInfo
          end
        end
      end
    end
    for pointId, pointMatchModeInfos in pairs(self._floodMatchModeInfos) do
      for subMode, targetMode in pairs(pointMatchModeInfos) do
        for multiType, matchModeInfo in pairs(targetMode) do
          if matchModeInfo.mode.map_id == mapId then
            return matchModeInfo
          end
        end
      end
    end
    for pointId, pointMatchModeInfos in pairs(self._poisonMatchModeInfos) do
      for subMode, targetMode in pairs(pointMatchModeInfos) do
        for multiType, matchModeInfo in pairs(targetMode) do
          if matchModeInfo.mode.map_id == mapId then
            return matchModeInfo
          end
        end
      end
    end
  else
    for pointId, pointMatchModeInfos in pairs(self._bossMatchModeInfos) do
      for subMode, targetMode in pairs(pointMatchModeInfos) do
        for multiType, matchModeInfo in pairs(targetMode) do
          if matchModeInfo.mode.map_id == mapId then
            return matchModeInfo
          end
        end
      end
    end
  end
  return nil
end

-- Original source @GameModeServer.lua, lines 2054-2066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetSkuItemIdByMatchMode]
GameModeServer.GetSkuItemIdByMatchMode = function(self, matchMode, type)
  matchMode = matchMode or self:GetMatchMode()
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  local matchBoardMode = self:GetTargetModeByMatchModeId(matchMode.match_mode_id, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      return self:GetBossModeLimitInfo(matchMode, type).sku_ticket_id or 0
    else
      return matchBoardMode.sku_ticket_id
    end
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 2068-2082.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_GetEquipLevelByMatchModeId]
GameModeServer.GetEquipLevelByMatchModeId = function(self, matchModeId, bIsBoss, type)
  matchModeId = setdefault(matchModeId, self:GetMatchModeID())
  local matchBoardMode = self:GetMatchModeByMatchModeId(matchModeId, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      local limitInfo = self:GetBossModeLimitInfoById(matchModeId, bIsBoss, type)
      if not table.isempty(limitInfo) then
        return limitInfo.equip_limit_lv
      end
    else
      return matchBoardMode.equip_limit_lv
    end
  end
  return {
    0,
    0,
    0
  }
end

-- Original source @GameModeServer.lua, lines 2084-2092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetEquipLevelByMatchMode]
GameModeServer.GetEquipLevelByMatchMode = function(self, matchMode, type)
  matchMode = matchMode or self:GetMatchMode()
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  if matchMode.game_rule == MatchGameRule.SOLChallengeRule then
    return Server.LobbySOLChallengeServer:GetEquipLevelInfo(matchMode.match_mode_id)
  else
    return self:_GetEquipLevelByMatchModeId(matchMode.match_mode_id, bIsBoss, type)
  end
end

-- Original source @GameModeServer.lua, lines 2099-2146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetPointLockReason]
GameModeServer.GetTargetPointLockReason = function(self, pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  local lockReason = MapBoardLockReason.MapClose
  local matchModeInfos = {}
  if subMode then
    multiType = self:SetDefaultMultiPersonState(pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    local matchMode = self:_GetMatchModeInfo(pointId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    if matchMode then
      return matchMode.lock_reason
    end
  elseif bIsNight then
    matchModeInfos = self._nightMatchModeInfos
  elseif bIsFlood then
    matchModeInfos = self._floodMatchModeInfos
  elseif bIsPoison then
    matchModeInfos = self._poisonMatchModeInfos
  elseif bIsBoss then
    matchModeInfos = self._bossMatchModeInfos
  else
    matchModeInfos = self._matchModeInfos
  end
  if matchModeInfos[pointId] then
    local mode = -1
    for submode, targetMode in pairs(matchModeInfos[pointId]) do
      for _, mapBoardInfo in pairs(targetMode) do
        if mapBoardInfo.lock_reason == MapBoardLockReason.MapOpen then
          return MapBoardLockReason.MapOpen
        elseif mapBoardInfo.lock_reason ~= lockReason then
          if lockReason == MapBoardLockReason.MapClose then
            lockReason = mapBoardInfo.lock_reason
          elseif mapBoardInfo.lock_reason == MapBoardLockReason.MapLockByOpenTime then
            lockReason = MapBoardLockReason.MapLockByOpenTime
          elseif mapBoardInfo.lock_reason == MapBoardLockReason.MapLockByLevel and lockReason ~= MapBoardLockReason.MapLockByOpenTime then
            lockReason = MapBoardLockReason.MapLockByLevel
          end
        end
      end
    end
  end
  return lockReason
end

-- Original source @GameModeServer.lua, lines 2148-2155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetLockReasonByMapId]
GameModeServer.GetTargetLockReasonByMapId = function(self, mapId)
  local lockReason = MapBoardLockReason.MapClose
  local matchModeInfo = self:GetMatchModeByMapId(mapId)
  if matchModeInfo then
    lockReason = matchModeInfo.lock_reason
  end
  return lockReason
end

-- Original source @GameModeServer.lua, lines 2157-2164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetLockReasonByMatchModeId]
GameModeServer.GetTargetLockReasonByMatchModeId = function(self, matchModeId, bIsBoss)
  local lockReason = MapBoardLockReason.MapClose
  local matchModeInfo = self:GetMatchModeByMatchModeId(matchModeId, bIsBoss)
  if matchModeInfo then
    lockReason = matchModeInfo.lock_reason
  end
  return lockReason
end

-- Original source @GameModeServer.lua, lines 2166-2227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:OnSeasonLevelChanged]
GameModeServer.OnSeasonLevelChanged = function(self, newLevel, preLevel, bActivated)
  if bActivated then
    if newLevel == preLevel then
      return
    end
    for key, targetMode in pairs(self._matchModeInfos) do
      for _, value in pairs(targetMode) do
        for k, v in pairs(value) do
          if preLevel < v.need_level and newLevel >= v.need_level then
            self:SendPrepareMapBoard()
            return
          end
        end
      end
    end
    for key, targetMode in pairs(self._nightMatchModeInfos) do
      for _, value in pairs(targetMode) do
        for k, v in pairs(value) do
          if preLevel < v.need_level and newLevel >= v.need_level then
            self:SendPrepareMapBoard()
            return
          end
        end
      end
    end
    for key, targetMode in pairs(self._floodMatchModeInfos) do
      for _, value in pairs(targetMode) do
        for k, v in pairs(value) do
          if preLevel < v.need_level and newLevel >= v.need_level then
            self:SendPrepareMapBoard()
            return
          end
        end
      end
    end
    for key, targetMode in pairs(self._poisonMatchModeInfos) do
      for _, value in pairs(targetMode) do
        for k, v in pairs(value) do
          if preLevel < v.need_level and newLevel >= v.need_level then
            self:SendPrepareMapBoard()
            return
          end
        end
      end
    end
    for key, targetMode in pairs(self._bossMatchModeInfos) do
      for _, value in pairs(targetMode) do
        for k, v in pairs(value) do
          if preLevel < v.need_level and newLevel >= v.need_level then
            self:SendPrepareMapBoard()
            return
          end
        end
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 2230-2244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:RequestRaidRewardGetInfo]
GameModeServer.RequestRaidRewardGetInfo = function(self)
  local function fSendRaidRewardGetInfo(res)
    if res.result == 0 then
      self._RaidRewardInfo = {}
      
      for k, v in pairs(res.evaluated_prize_list) do
        self._RaidRewardInfo[v.raid_id] = v.evalated_level
      end
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(tostring(res.result))
    end
  end

  local req = pb.CSGetRaidEvaluatePrizeInfoReq:New()
  req:Request(fSendRaidRewardGetInfo)
end

-- Original source @GameModeServer.lua, lines 2246-2248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetRaidRewardGetInfo]
GameModeServer.GetRaidRewardGetInfo = function(self)
  return self._RaidRewardInfo
end

-- Original source @GameModeServer.lua, lines 2251-2253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMapBoardDataFetchResult]
GameModeServer.GetMapBoardDataFetchResult = function(self)
  return self.fetchMapBoardDataSucceed
end

-- Original source @GameModeServer.lua, lines 2256-2278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SendPrepareMapBoard]
GameModeServer.SendPrepareMapBoard = function(self)
  local function fOnPrepareMapBoard(res)
    if res.result == 0 then
      self:HandlePrepareMapBoardInfo(res.board_info_array)
      
      self:HandleRaidMapBoardInfo(res.raid_info_array)
      self:HandleRaidRewardInfo(res.raid_daily_reward_data or {})
      self:HandleArenaMapInfo(res.arena_map_data or {})
      self:HandleArenaGameRuleInfo(res.game_rule_open_info or {})
      self:HandleBossModeGameInfo(res.boss_mod_map_board_info or {})
      self:HandlePeakRankBoardInfo(res.peak_tournament_map_board_info or {})
      self:RefreshMatchMode()
      self.Events.evtOnMapBoardInfoUpdated:Invoke()
      self.fetchMapBoardDataSucceed = true
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(tostring(res.result))
      self.fetchMapBoardDataSucceed = false
    end
  end

  local req = pb.CSPrepareMapBoardReq:New()
  req:Request(fOnPrepareMapBoard)
end

-- Original source @GameModeServer.lua, lines 2281-2289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:FetchEntranceDifficulty]
GameModeServer.FetchEntranceDifficulty = function(self)
  local function fOnPrepareMapBoard(res)
    if res.result == 0 then
      self:HandlePrepareMapBoardInfo(res.board_info_array)
    end
  end

  local req = pb.CSPrepareMapBoardReq:New()
  req:Request(fOnPrepareMapBoard)
end

-- Original source @GameModeServer.lua, lines 2291-2311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandlePrepareMapBoardInfo]
GameModeServer.HandlePrepareMapBoardInfo = function(self, infoArray)
  self._matchModeInfos = {}
  self._nightMatchModeInfos = {}
  self._floodMatchModeInfos = {}
  self._poisonMatchModeInfos = {}
  self._entranceDifficulty = {}
  for _, gameModeInfo in pairs(infoArray) do
    if gameModeInfo.mode.sub_mode == MatchSubMode.SOLNight or gameModeInfo.mode.sub_mode == MatchSubMode.HighYieldSOLNight or gameModeInfo.mode.sub_mode == MatchSubMode.VeryHighYieldSOLNight or gameModeInfo.mode.sub_mode == MatchSubMode.ExtremeHighYieldSOLNight then
      self:HandleNightMapBoardInfo(gameModeInfo)
    elseif gameModeInfo.mode.sub_mode == MatchSubMode.HighYieldSOLFlood then
      self:HandleFloodMapBoardInfo(gameModeInfo)
    elseif gameModeInfo.sol_map_special_tag_type == 1 then
      self:HandlePoisonMapBoardInfo(gameModeInfo)
    else
      self:HandleMapBoardInfo(gameModeInfo)
    end
  end
end

-- Original source @GameModeServer.lua, lines 2313-2332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleMapBoardInfo]
GameModeServer.HandleMapBoardInfo = function(self, gameModeInfo)
  if not self._matchModeInfos[gameModeInfo.point_id] then
    self._matchModeInfos[gameModeInfo.point_id] = {}
  end
  if not self._matchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] then
    self._matchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] = {}
  end
  if gameModeInfo.match_mode_type == 0 then
    gameModeInfo.match_mode_type = 3
  end
  self._matchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode][gameModeInfo.match_mode_type] = gameModeInfo
  if gameModeInfo.match_mode_type == 3 and gameModeInfo.difficulty then
    if not self._entranceDifficulty[gameModeInfo.point_id] then
      self._entranceDifficulty[gameModeInfo.point_id] = {}
    end
    self._entranceDifficulty[gameModeInfo.point_id][gameModeInfo.difficulty] = gameModeInfo
  end
end

-- Original source @GameModeServer.lua, lines 2335-2346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleNightMapBoardInfo]
GameModeServer.HandleNightMapBoardInfo = function(self, gameModeInfo)
  if not self._nightMatchModeInfos[gameModeInfo.point_id] then
    self._nightMatchModeInfos[gameModeInfo.point_id] = {}
  end
  if not self._nightMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] then
    self._nightMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] = {}
  end
  if gameModeInfo.match_mode_type == 0 then
    gameModeInfo.match_mode_type = 3
  end
  self._nightMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode][gameModeInfo.match_mode_type] = gameModeInfo
end

-- Original source @GameModeServer.lua, lines 2349-2360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleFloodMapBoardInfo]
GameModeServer.HandleFloodMapBoardInfo = function(self, gameModeInfo)
  if not self._floodMatchModeInfos[gameModeInfo.point_id] then
    self._floodMatchModeInfos[gameModeInfo.point_id] = {}
  end
  if not self._floodMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] then
    self._floodMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] = {}
  end
  if gameModeInfo.match_mode_type == 0 then
    gameModeInfo.match_mode_type = 3
  end
  self._floodMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode][gameModeInfo.match_mode_type] = gameModeInfo
end

-- Original source @GameModeServer.lua, lines 2363-2374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandlePoisonMapBoardInfo]
GameModeServer.HandlePoisonMapBoardInfo = function(self, gameModeInfo)
  if not self._poisonMatchModeInfos[gameModeInfo.point_id] then
    self._poisonMatchModeInfos[gameModeInfo.point_id] = {}
  end
  if not self._poisonMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] then
    self._poisonMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] = {}
  end
  if gameModeInfo.match_mode_type == 0 then
    gameModeInfo.match_mode_type = 3
  end
  self._poisonMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode][gameModeInfo.match_mode_type] = gameModeInfo
end

-- Original source @GameModeServer.lua, lines 2377-2402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleBossModeGameInfo]
GameModeServer.HandleBossModeGameInfo = function(self, infoArray)
  self._bossMatchModeInfos = {}
  for _, gameModeInfo in pairs(infoArray) do
    if not self._bossMatchModeInfos[gameModeInfo.point_id] then
      self._bossMatchModeInfos[gameModeInfo.point_id] = {}
    end
    if not self._bossMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] then
      self._bossMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] = {}
    end
    if gameModeInfo.match_mode_type == 0 then
      gameModeInfo.match_mode_type = 3
    end
    local infoCount = 0
    for _, v in pairs(gameModeInfo.enter_limit_info) do
      infoCount = infoCount + 1
    end
    if 1 < infoCount then
      local function fSortBoss(a, b)
        return #a.hero_ids < #b.hero_ids
      end
      
      table.sort(gameModeInfo.enter_limit_info, fSortBoss)
    end
    self._bossMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode][gameModeInfo.match_mode_type] = gameModeInfo
  end
end

-- Original source @GameModeServer.lua, lines 2405-2426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandlePeakRankBoardInfo]
GameModeServer.HandlePeakRankBoardInfo = function(self, infoArray)
  self._peakRankMatchModeInfos = {}
  for _, gameModeInfo in pairs(infoArray) do
    self:HandleMapBoardInfo(gameModeInfo)
    if gameModeInfo.mode.sub_mode == MatchSubMode.SOLPeakRanks then
      if not self._peakRankMatchModeInfos[gameModeInfo.point_id] then
        self._peakRankMatchModeInfos[gameModeInfo.point_id] = {}
      end
      if not self._peakRankMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] then
        self._peakRankMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode] = {}
      end
      self._peakRankMatchModeInfos[gameModeInfo.point_id][gameModeInfo.mode.sub_mode][gameModeInfo.match_mode_type] = gameModeInfo
      if gameModeInfo.match_mode_type == 3 and gameModeInfo.difficulty then
        if not self._entranceDifficulty[gameModeInfo.point_id] then
          self._entranceDifficulty[gameModeInfo.point_id] = {}
        end
        self._entranceDifficulty[gameModeInfo.point_id][gameModeInfo.difficulty] = gameModeInfo
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 2429-2431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasAnyModeByEntranceId]
GameModeServer.CheckHasAnyModeByEntranceId = function(self, entranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  return self:GetEntranceInfoByEntranceId(entranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss) ~= nil
end

-- Original source @GameModeServer.lua, lines 2434-2448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasNormalSOLModeByEntranceId]
GameModeServer.CheckHasNormalSOLModeByEntranceId = function(self, entranceId)
  if self._matchModeInfos[entranceId] == nil then
    return false
  end
  for key, modes in pairs(self._matchModeInfos[entranceId]) do
    for _, mode in pairs(modes) do
      if mode.mode and mode.mode.game_rule == MatchGameRule.SOLGameRule then
        return true
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2451-2467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasRaidModeByEntranceId]
GameModeServer.CheckHasRaidModeByEntranceId = function(self, entranceId)
  if self._matchModeInfos[entranceId] == nil then
    return false
  end
  for key, modeList in pairs(self._matchModeInfos[entranceId]) do
    for submode, modes in pairs(modeList) do
      for _, mode in pairs(modes) do
        if mode.mode and (mode.mode.game_rule == MatchGameRule.RaidGameRule or mode.mode.game_rule == MatchGameRule.PVERaidGameRule) then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2470-2482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasNightMode]
GameModeServer.CheckHasNightMode = function(self)
  local bHas = next(self._nightMatchModeInfos) ~= nil
  if bHas then
    for pointId, entranceInfo in pairs(self._nightMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          return true, mode.mode_group
        end
      end
    end
  end
  return false, 2
end

-- Original source @GameModeServer.lua, lines 2485-2487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasNightModeByEntranceId]
GameModeServer.CheckHasNightModeByEntranceId = function(self, entranceId)
  return self._nightMatchModeInfos[entranceId] ~= nil
end

-- Original source @GameModeServer.lua, lines 2490-2502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMapIsNightMode]
GameModeServer.CheckMapIsNightMode = function(self, entranceId, targetMapId)
  local match = self._nightMatchModeInfos[entranceId]
  if match then
    for key, targetMode in pairs(match) do
      for _, value in pairs(targetMode) do
        if tonumber(value.mode.map_id) == targetMapId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2505-2517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasFloodMode]
GameModeServer.CheckHasFloodMode = function(self)
  local bHas = next(self._floodMatchModeInfos) ~= nil
  if bHas then
    for pointId, entranceInfo in pairs(self._floodMatchModeInfos) do
      for key, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          return true, mode.mode_group
        end
      end
    end
  end
  return false, 2
end

-- Original source @GameModeServer.lua, lines 2520-2522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasFloodModeByEntranceId]
GameModeServer.CheckHasFloodModeByEntranceId = function(self, entranceId)
  return self._floodMatchModeInfos[entranceId] ~= nil
end

-- Original source @GameModeServer.lua, lines 2525-2537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMapIsFloodMode]
GameModeServer.CheckMapIsFloodMode = function(self, entranceId, targetMapId)
  local match = self._floodMatchModeInfos[entranceId]
  if match then
    for key, targetMode in pairs(match) do
      for _, value in pairs(targetMode) do
        if tonumber(value.mode.map_id) == targetMapId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2540-2552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasPoisonMode]
GameModeServer.CheckHasPoisonMode = function(self)
  local bHas = next(self._poisonMatchModeInfos) ~= nil
  if bHas then
    for pointId, entranceInfo in pairs(self._poisonMatchModeInfos) do
      for key, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          return true, mode.mode_group
        end
      end
    end
  end
  return false, 2
end

-- Original source @GameModeServer.lua, lines 2555-2557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasPoisonModeByEntranceId]
GameModeServer.CheckHasPoisonModeByEntranceId = function(self, entranceId)
  return self._poisonMatchModeInfos[entranceId] ~= nil
end

-- Original source @GameModeServer.lua, lines 2560-2572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMapIsPoisonMode]
GameModeServer.CheckMapIsPoisonMode = function(self, entranceId, targetMapId)
  local match = self._poisonMatchModeInfos[entranceId]
  if match then
    for key, targetMode in pairs(match) do
      for _, value in pairs(targetMode) do
        if tonumber(value.mode.map_id) == targetMapId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2575-2587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasBossMode]
GameModeServer.CheckHasBossMode = function(self)
  local bHas = next(self._bossMatchModeInfos) ~= nil
  if bHas then
    for pointId, entranceInfo in pairs(self._bossMatchModeInfos) do
      for key, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          return true, mode.mode_group
        end
      end
    end
  end
  return false, 2
end

-- Original source @GameModeServer.lua, lines 2590-2592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasBossModeByEntranceId]
GameModeServer.CheckHasBossModeByEntranceId = function(self, entranceId)
  return self._bossMatchModeInfos[entranceId] ~= nil
end

-- Original source @GameModeServer.lua, lines 2595-2607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMapIsBossMode]
GameModeServer.CheckMapIsBossMode = function(self, entranceId, targetMapId)
  local match = self._bossMatchModeInfos[entranceId]
  if match then
    for key, targetMode in pairs(match) do
      for _, value in pairs(targetMode) do
        if tonumber(value.mode.map_id) == targetMapId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2610-2623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIdIsBossMode]
GameModeServer.CheckMatchModeIdIsBossMode = function(self, matchModeId)
  if self._bossMatchModeInfos then
    for key, match in pairs(self._bossMatchModeInfos) do
      for _, modeList in pairs(match) do
        for _, mode in pairs(modeList) do
          if tonumber(mode.mode.match_mode_id) == matchModeId then
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2626-2639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMapIdIsBossMode]
GameModeServer.CheckMapIdIsBossMode = function(self, mapId)
  if self._bossMatchModeInfos then
    for key, match in pairs(self._bossMatchModeInfos) do
      for _, modeList in pairs(match) do
        for _, mode in pairs(modeList) do
          if tonumber(mode.mode.map_id) == mapId then
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2642-2654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasPeakRankMode]
GameModeServer.CheckHasPeakRankMode = function(self)
  local bHas = next(self._peakRankMatchModeInfos) ~= nil
  if bHas then
    for pointId, entranceInfo in pairs(self._peakRankMatchModeInfos) do
      for key, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          return self:ChecPeakRankModeIsOnOpen(), mode.mode_group
        end
      end
    end
  end
  return false, 2
end

-- Original source @GameModeServer.lua, lines 2656-2668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ChecPeakRankModeIsOnOpen]
GameModeServer.ChecPeakRankModeIsOnOpen = function(self)
  local bHas = next(self._peakRankMatchModeInfos) ~= nil
  if bHas then
    for pointId, entranceInfo in pairs(self._peakRankMatchModeInfos) do
      for key, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          return mode.lock_reason ~= MapBoardLockReason.MapLockByOpenTime
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2671-2676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleRaidRewardInfo]
GameModeServer.HandleRaidRewardInfo = function(self, infoArray)
  self._raidRewardInfos = {}
  for _, rewardInfo in pairs(infoArray) do
    self._raidRewardInfos[rewardInfo.map_id] = rewardInfo
  end
end

-- Original source @GameModeServer.lua, lines 2679-2681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetRaidRewardInfo]
GameModeServer.GetRaidRewardInfo = function(self, mapId)
  return self._raidRewardInfos[mapId]
end

-- Original source @GameModeServer.lua, lines 2684-2689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleRaidMapBoardInfo]
GameModeServer.HandleRaidMapBoardInfo = function(self, infoArray)
  self._raidFinishInfos = {}
  for _, raidInfo in pairs(infoArray) do
    self._raidFinishInfos[raidInfo.match_mode_id] = raidInfo
  end
end

-- Original source @GameModeServer.lua, lines 2692-2694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetRaidMapBoardInfo]
GameModeServer.GetRaidMapBoardInfo = function(self, matchModeId)
  return self._raidFinishInfos[matchModeId]
end

-- Original source @GameModeServer.lua, lines 2697-2706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleArenaMapInfo]
GameModeServer.HandleArenaMapInfo = function(self, infoArray)
  self._arenaModeInfos = {}
  for _, gameModeInfo in pairs(infoArray) do
    if not self._arenaModeInfos[gameModeInfo.point_id] then
      self._arenaModeInfos[gameModeInfo.point_id] = {}
    end
    table.insert(self._arenaModeInfos[gameModeInfo.point_id], gameModeInfo)
  end
end

-- Original source @GameModeServer.lua, lines 2709-2711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaMapInfo]
GameModeServer.GetArenaMapInfo = function(self)
  return self._arenaModeInfos
end

-- Original source @GameModeServer.lua, lines 2714-2722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaPointIdByGameRule]
GameModeServer.GetArenaPointIdByGameRule = function(self, gameRule)
  for pointId, pointInfos in pairs(self._arenaModeInfos) do
    for _, mode in pairs(pointInfos) do
      if mode.mode.game_rule == gameRule then
        return pointId
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 2725-2731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaPointIds]
GameModeServer.GetArenaPointIds = function(self)
  local list = {}
  for key, value in pairs(self._arenaModeInfos) do
    table.insert(list, key)
  end
  return list
end

-- Original source @GameModeServer.lua, lines 2734-2739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HandleArenaGameRuleInfo]
GameModeServer.HandleArenaGameRuleInfo = function(self, infoArray)
  self._arenaGameRuleInfos = {}
  for _, gameModeInfo in pairs(infoArray) do
    self._arenaGameRuleInfos[gameModeInfo.game_rule] = gameModeInfo
  end
end

-- Original source @GameModeServer.lua, lines 2741-2747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaMapInfoCount]
GameModeServer.GetArenaMapInfoCount = function(self)
  local count = 0
  for _, v in pairs(self._arenaModeInfos) do
    count = count + 1
  end
  return count
end

-- Original source @GameModeServer.lua, lines 2749-2844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:NeedRefreshMapBoardInfo]
GameModeServer.NeedRefreshMapBoardInfo = function(self)
  local curServerTime = Facade.ClockManager:GetLocalTimestamp()
  for pointId, pointMatchModeInfos in pairs(self._matchModeInfos) do
    for subMode, targetMode in pairs(pointMatchModeInfos) do
      for multiType, matchModeInfo in pairs(targetMode) do
        local time = matchModeInfo.next_open_time
        if 0 < time and curServerTime > time then
          return true
        end
        time = matchModeInfo.next_close_time
        if 0 < time and curServerTime > time then
          return true
        end
      end
    end
  end
  for pointId, pointMatchModeInfos in pairs(self._nightMatchModeInfos) do
    for subMode, targetMode in pairs(pointMatchModeInfos) do
      for multiType, matchModeInfo in pairs(targetMode) do
        local time = matchModeInfo.next_open_time
        if 0 < time and curServerTime > time then
          return true
        end
        time = matchModeInfo.next_close_time
        if 0 < time and curServerTime > time then
          return true
        end
      end
    end
  end
  for pointId, pointMatchModeInfos in pairs(self._floodMatchModeInfos) do
    for subMode, targetMode in pairs(pointMatchModeInfos) do
      for multiType, matchModeInfo in pairs(targetMode) do
        local time = matchModeInfo.next_open_time
        if 0 < time and curServerTime > time then
          return true
        end
        time = matchModeInfo.next_close_time
        if 0 < time and curServerTime > time then
          return true
        end
      end
    end
  end
  for pointId, pointMatchModeInfos in pairs(self._poisonMatchModeInfos) do
    for subMode, targetMode in pairs(pointMatchModeInfos) do
      for multiType, matchModeInfo in pairs(targetMode) do
        local time = matchModeInfo.next_open_time
        if 0 < time and curServerTime > time then
          return true
        end
        time = matchModeInfo.next_close_time
        if 0 < time and curServerTime > time then
          return true
        end
      end
    end
  end
  for pointId, pointMatchModeInfos in pairs(self._bossMatchModeInfos) do
    for subMode, targetMode in pairs(pointMatchModeInfos) do
      for multiType, matchModeInfo in pairs(targetMode) do
        local time = matchModeInfo.next_open_time
        if 0 < time and curServerTime > time then
          return true
        end
        time = matchModeInfo.next_close_time
        if 0 < time and curServerTime > time then
          return true
        end
      end
    end
  end
  for pointId, pointMatchModeInfos in pairs(self._arenaModeInfos) do
    for _, matchModeInfo in pairs(pointMatchModeInfos) do
      local time = matchModeInfo.next_open_time
      if 0 < time and curServerTime > time then
        return true
      end
      time = matchModeInfo.next_close_time
      if 0 < time and curServerTime > time then
        return true
      end
    end
  end
  for gameRule, modeInfo in pairs(self._arenaGameRuleInfos) do
    local time = modeInfo.next_open_time
    if 0 < time and curServerTime > time then
      return true
    end
    time = modeInfo.next_close_time
    if 0 < time and curServerTime > time then
      return true
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 2847-2862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:_GetMatchModeInfo]
GameModeServer.GetMatchModeInfo = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local modeList = {}
  if bIsNight then
    modeList = self._nightMatchModeInfos
  elseif bIsFlood then
    modeList = self._floodMatchModeInfos
  elseif bIsPoison then
    modeList = self._poisonMatchModeInfos
  elseif bIsBoss then
    modeList = self._bossMatchModeInfos
  else
    modeList = self._matchModeInfos
  end
  local matchModeInfo = modeList[entranceId] and subMode and modeList[entranceId][subMode] and multiType and modeList[entranceId][subMode][multiType]
  return matchModeInfo
end

-- Original source @GameModeServer.lua, lines 2864-2872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetUnlockTimeInfo]
GameModeServer.GetUnlockTimeInfo = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local curServerTime = Facade.ClockManager:GetLocalTimestamp()
  local matchModeInfo = self:GetMatchModeInfoByIDAndSubMode(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local delta = 0
  if matchModeInfo then
    delta = matchModeInfo.next_open_time - curServerTime
  end
  return delta
end

-- Original source @GameModeServer.lua, lines 2874-2882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetCloseTimeInfo]
GameModeServer.GetCloseTimeInfo = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local curServerTime = Facade.ClockManager:GetLocalTimestamp()
  local matchModeInfo = self:GetMatchModeInfoByIDAndSubMode(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local delta = 0
  if matchModeInfo then
    delta = matchModeInfo.next_close_time - curServerTime
  end
  return delta
end

-- Original source @GameModeServer.lua, lines 2884-2892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckNeedUpdateCloseTime]
GameModeServer.CheckNeedUpdateCloseTime = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local curServerTime = Facade.ClockManager:GetLocalTimestamp()
  local matchModeInfo = self:GetMatchModeInfoByIDAndSubMode(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if matchModeInfo then
    return curServerTime <= matchModeInfo.next_close_time
  else
    return false
  end
end

-- Original source @GameModeServer.lua, lines 2894-2900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetModeTimeLockType]
GameModeServer.GetTargetModeTimeLockType = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local matchMode = self:GetMatchModeInfoByInnerLevel(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if matchMode then
    return matchMode.start_mode
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 2902-2932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetUnlockTimeStringByPointId]
GameModeServer.GetUnlockTimeStringByPointId = function(self, entranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  local nextOpenTime = 0
  local modeList = {}
  if bIsNight then
    modeList = self._nightMatchModeInfos
  elseif bIsFlood then
    modeList = self._floodMatchModeInfos
  elseif bIsPoison then
    modeList = self._poisonMatchModeInfos
  elseif bIsBoss then
    modeList = self._bossMatchModeInfos
  else
    modeList = self._matchModeInfos
  end
  for _, subModes in pairs(modeList[entranceId] or {}) do
    for _, mode in pairs(subModes) do
      if mode.next_open_time ~= 0 then
        if nextOpenTime == 0 then
          nextOpenTime = mode.next_open_time
        elseif nextOpenTime > mode.next_open_time then
          nextOpenTime = mode.next_open_time
        end
      end
    end
  end
  return TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(nextOpenTime)
end

-- Original source @GameModeServer.lua, lines 2934-2945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetUnlockTimeString]
GameModeServer.GetUnlockTimeString = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local matchMode = self:GetMatchModeInfoByInnerLevel(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if matchMode.next_open_time == 0 and matchMode.next_close_time == 0 then
    return "", ""
  elseif matchMode.next_open_time == 0 then
    return "", TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchMode.next_close_time)
  elseif matchMode.next_close_time == 0 then
    return TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchMode.next_open_time), ""
  else
    return TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchMode.next_open_time), TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchMode.next_close_time)
  end
end

-- Original source @GameModeServer.lua, lines 2948-2963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetLoopOpenTimeString]
GameModeServer.GetLoopOpenTimeString = function(self, entranceId, subMode, multiType, formatName, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  formatName = setdefault(formatName, "MMDDHHMM")
  local startTime = ""
  local endTime = ""
  local matchModeInfo = self:GetMatchModeInfoByInnerLevel(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not matchModeInfo then
    return startTime, endTime
  end
  if matchModeInfo.next_open_time > 0 then
    startTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchModeInfo.next_open_time, formatName)
  end
  if 0 < matchModeInfo.next_close_time then
    endTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchModeInfo.next_close_time, formatName)
  end
  return startTime, endTime
end

-- Original source @GameModeServer.lua, lines 2966-2981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetFullUnlockTimeString]
GameModeServer.GetFullUnlockTimeString = function(self, entranceId, subMode, multiType, formatName, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  formatName = setdefault(formatName, "YYMMDDHHMM")
  local startTime = ""
  local endTime = ""
  local matchModeInfo = self:GetMatchModeInfoByInnerLevel(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not matchModeInfo then
    return startTime, endTime
  end
  if matchModeInfo.start_time > 0 then
    startTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchModeInfo.start_time, formatName)
  end
  if 0 < matchModeInfo.end_time then
    endTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(matchModeInfo.end_time, formatName)
  end
  return startTime, endTime
end

-- Original source @GameModeServer.lua, lines 2984-3029.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetWeekdayUnlockTimeString]
GameModeServer.GetWeekdayUnlockTimeString = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local unlockTime = {}
  local startTime = ""
  local endTime = ""
  local matchModeInfo = self:GetMatchModeInfoByInnerLevel(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not matchModeInfo then
    return unlockTime, false
  end
  if not matchModeInfo.work_day_times or #matchModeInfo.work_day_times == 0 then
    return unlockTime, matchModeInfo.workday_close
  elseif #matchModeInfo.work_day_times == 1 then
    local data = matchModeInfo.work_day_times[1]
    startTime = self:GetHourAndMinuteByMinutes(data.open_time)
    endTime = self:GetHourAndMinuteByMinutes(data.close_time)
    local time = {}
    time.openTime = startTime
    time.closeTime = endTime
    time.bSuperDay = data.open_time > data.close_time
    table.insert(unlockTime, time)
  else
    if matchModeInfo.work_day_times[1].open_time > matchModeInfo.work_day_times[2].open_time then
      local data = matchModeInfo.work_day_times[1]
      matchModeInfo.work_day_times[1] = matchModeInfo.work_day_times[2]
      matchModeInfo.work_day_times[2] = data
    end
    for i = 1, 2 do
      local data = matchModeInfo.work_day_times[i]
      startTime = self:GetHourAndMinuteByMinutes(data.open_time)
      endTime = self:GetHourAndMinuteByMinutes(data.close_time)
      local time = {}
      time.openTime = startTime
      time.closeTime = endTime
      time.bSuperDay = data.open_time > data.close_time
      table.insert(unlockTime, time)
    end
    if unlockTime[1].closeTime == unlockTime[2].openTime then
      local time = {}
      time.openTime = unlockTime[1].openTime
      time.closeTime = unlockTime[2].closeTime
      time.bSuperDay = unlockTime[2].bSuperDay
      unlockTime = {}
      table.insert(unlockTime, time)
    end
  end
  return unlockTime, matchModeInfo.workday_close
end

-- Original source @GameModeServer.lua, lines 3032-3077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetWeekendUnlockTimeString]
GameModeServer.GetWeekendUnlockTimeString = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local unlockTime = {}
  local startTime = ""
  local endTime = ""
  local matchModeInfo = self:GetMatchModeInfoByInnerLevel(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not matchModeInfo then
    return unlockTime, false
  end
  if not matchModeInfo.weekend_day_times or #matchModeInfo.weekend_day_times == 0 then
    return unlockTime, matchModeInfo.weekend_close
  elseif #matchModeInfo.weekend_day_times == 1 then
    local data = matchModeInfo.weekend_day_times[1]
    startTime = self:GetHourAndMinuteByMinutes(data.open_time)
    endTime = self:GetHourAndMinuteByMinutes(data.close_time)
    local time = {}
    time.openTime = startTime
    time.closeTime = endTime
    time.bSuperDay = data.open_time > data.close_time
    table.insert(unlockTime, time)
  else
    if matchModeInfo.weekend_day_times[1].open_time > matchModeInfo.weekend_day_times[2].open_time then
      local data = matchModeInfo.weekend_day_times[1]
      matchModeInfo.weekend_day_times[1] = matchModeInfo.weekend_day_times[2]
      matchModeInfo.weekend_day_times[2] = data
    end
    for i = 1, 2 do
      local data = matchModeInfo.weekend_day_times[i]
      startTime = self:GetHourAndMinuteByMinutes(data.open_time)
      endTime = self:GetHourAndMinuteByMinutes(data.close_time)
      local time = {}
      time.openTime = startTime
      time.closeTime = endTime
      time.bSuperDay = data.open_time > data.close_time
      table.insert(unlockTime, time)
    end
    if unlockTime[1].closeTime == unlockTime[2].openTime then
      local time = {}
      time.openTime = unlockTime[1].openTime
      time.closeTime = unlockTime[2].closeTime
      time.bSuperDay = unlockTime[2].bSuperDay
      unlockTime = {}
      table.insert(unlockTime, time)
    end
  end
  return unlockTime, matchModeInfo.weekend_close
end

-- Original source @GameModeServer.lua, lines 3079-3085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetHourAndMinuteByMinutes]
GameModeServer.GetHourAndMinuteByMinutes = function(self, minutes)
  if UGameplayBlueprintHelper.IsRegionOverseas() then
    return TimeUtil.GetHourAndMinuteByMinutes(minutes, true)
  else
    return TimeUtil.GetHourAndMinuteByMinutes(minutes, false)
  end
end

-- Original source @GameModeServer.lua, lines 3088-3105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeInfoByInnerLevel]
GameModeServer.GetMatchModeInfoByInnerLevel = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not subMode and not multiType then
    subMode, multiType = self:SetDefaultSubModeAndMultiPersonState(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  end
  local matchModeInfo = self:_GetMatchModeInfo(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not matchModeInfo and self._matchModeInfos[entranceId] then
    for _, targetMode in pairs(self._matchModeInfos[entranceId]) do
      for _, mode in pairs(targetMode) do
        if matchModeInfo == nil then
          matchModeInfo = mode
        elseif matchModeInfo.need_level > mode.need_level then
          matchModeInfo = mode
        end
      end
    end
  end
  return matchModeInfo
end

-- Original source @GameModeServer.lua, lines 3107-3111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeInfoByIDAndSubMode]
GameModeServer.GetMatchModeInfoByIDAndSubMode = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  subMode, multiType = self:SetDefaultSubModeAndMultiPersonState(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local matchMode = self:_GetMatchModeInfo(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  return matchMode
end

-- Original source @GameModeServer.lua, lines 3115-3197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:RequestTDMMapBoard]
GameModeServer.RequestTDMMapBoard = function(self, fCallback)
  loginfo("GameModeServer:RequestTDMMapBoard")

  local function fOnTDMMapBoardResponse(resp)
    loginfo("GameModeServer:RequestTDMMapBoard CSPrepareTDMMapBoardRes", resp.result)
    if resp.result == 0 then
      self._TDMMapInfo = {}
      self._tdmGroupIdList = {}
      self._tdmCategoryIdList = {}
      self._tdmCategoryId2GroupIdMap = {}
      self.tournament_all_map_limit_score = resp.tournament_all_map_limit_score
      self.tournament_need_download_map_num = resp.tournament_need_download_map_num
      self.commander_require_conditions = resp.commander_require_condition_info.commander_require_conditions
      for _, mapInfo in ipairs(resp.board_info_array or {}) do
        self._TDMMapInfo[mapInfo.group_id] = setdefault(self._TDMMapInfo[mapInfo.group_id], {})
        table.insert(self._TDMMapInfo[mapInfo.group_id], mapInfo)
        if not table.contains(self._tdmGroupIdList, mapInfo.group_id) then
          table.insert(self._tdmGroupIdList, mapInfo.group_id)
        end
        if not table.contains(self._tdmCategoryIdList, mapInfo.map_category_id) then
          table.insert(self._tdmCategoryIdList, mapInfo.map_category_id)
        end
        if mapInfo.map_category_id then
          self._tdmCategoryId2GroupIdMap[mapInfo.map_category_id] = self._tdmCategoryId2GroupIdMap[mapInfo.map_category_id] or {}
          if not table.contains(self._tdmCategoryId2GroupIdMap[mapInfo.map_category_id], mapInfo.group_id) then
            table.insert(self._tdmCategoryId2GroupIdMap[mapInfo.map_category_id], mapInfo.group_id)
          end
        end
      end
      
      local function fSortIdByGroupType(idList, fGetGroupType)
        local idGroupTypeList = {}
        for k, v in pairs(idList or {}) do
          local groupType = fGetGroupType(v) or 0
          table.insert(idGroupTypeList, {id = v, groupType = groupType})
        end
        table.sort(idGroupTypeList, function(a, b)
          return a.groupType < b.groupType
        end)
        local newidList = {}
        for k, v in pairs(idGroupTypeList) do
          table.insert(newidList, v.id)
        end
        return newidList
      end
      
      self._tdmGroupIdList = fSortIdByGroupType(self._tdmGroupIdList, function(id)
        local mapInfos = self._TDMMapInfo[id]
        local mapInfo = mapInfos and mapInfos[1]
        return mapInfo and mapInfo.group_type
      end)
      self._tdmCategoryIdList = fSortIdByGroupType(self._tdmCategoryIdList, function(id)
        local groupIds = self._tdmCategoryId2GroupIdMap[id]
        local groupId = groupIds and groupIds[1]
        local mapInfos = groupId and self._TDMMapInfo[groupId]
        local mapInfo = mapInfos and mapInfos[1]
        return mapInfo and mapInfo.group_type
      end)
      local tdmCategoryId2GroupIdMap = {}
      for k, v in pairs(self._tdmCategoryId2GroupIdMap) do
        local sortedGroupIds = fSortIdByGroupType(v, function(id)
          local mapInfos = self._TDMMapInfo[id]
          local mapInfo = mapInfos and mapInfos[1]
          return mapInfo and mapInfo.group_type
        end)
        tdmCategoryId2GroupIdMap[k] = sortedGroupIds
      end
      self._tdmCategoryId2GroupIdMap = tdmCategoryId2GroupIdMap
      logerror("tournament_all_map_limit_score,num", self.tournament_all_map_limit_score, self.tournament_need_download_map_num)
      logtable(self.commander_require_conditions, true)
      self.Events.evtOnTDMMapBoardInfoUpdated:Invoke()
    end
    if fCallback then
      fCallback()
    end
  end

  local req = pb.CSPrepareTDMMapBoardReq:New()
  req:Request(fOnTDMMapBoardResponse, {bBuildEmptyRecv = true, maxWaitTime = 2})
end

-- Original source @GameModeServer.lua, lines 3199-3202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ClearTDMMapBoard]
GameModeServer.ClearTDMMapBoard = function(self)
  loginfo("GameModeServer:ClearTDMMapBoard")
  self._TDMMapInfo = {}
end

-- Original source @GameModeServer.lua, lines 3204-3206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:BroadcastUpdateTDMMapReddot]
GameModeServer.BroadcastUpdateTDMMapReddot = function(self)
  self.Events.evtTDMMapReddotUpdate:Invoke()
end

-- Original source @GameModeServer.lua, lines 3208-3216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetIsModeOpen]
GameModeServer.GetIsModeOpen = function(self, groupId)
  if self._TDMMapInfo[groupId] and #self._TDMMapInfo[groupId] > 0 then
    for k, v in pairs(self._TDMMapInfo[groupId]) do
      if self:GetIsMapOpenByMapInfo(v) then
        return true
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 3218-3221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetIsMapOpen]
GameModeServer.GetIsMapOpen = function(self, matchId, groupId)
  loginfo("GameModeServer:GetIsMapOpen", matchId, groupId)
  return self:GetIsMapOpenByMapInfo(self:GetTDMMapInfo(matchId, groupId))
end

-- Original source @GameModeServer.lua, lines 3223-3253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetIsMapOpenByMapInfo]
GameModeServer.GetIsMapOpenByMapInfo = function(self, mapInfo)
  if mapInfo.lock_reason == MapBoardLockReason.MapLockByOpenTime then
    return false
  elseif mapInfo.start_type ~= 0 and Facade.ClockManager:GetLocalTimestamp() >= mapInfo.cur_end_stamp then
    return false
  elseif rawget(Server, "RoleInfoServer") and Server.RoleInfoServer.accountLevel < mapInfo.mode_player_lv then
    return false
  elseif rawget(Server, "TournamentServer") and Server.TournamentServer:GetMaxRankScore() < mapInfo.mode_player_rank then
    return false
  else
    local matchModeConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
    local configRow = matchModeConfig and matchModeConfig[mapInfo.match_id]
    local gameRule = configRow and configRow.GameRule
    if gameRule == MatchGameRule.TDMCommanderGameRule then
      local commanderConditions = self:GetTDMCommanderConditionInfo()
      if #commanderConditions == 0 then
        return true
      else
        for k, v in pairs(commanderConditions) do
          if self:CheckCommanderCondition(v.condition, v.value) then
            return true
          end
        end
        return false
      end
    else
      return true
    end
  end
end

-- Original source @GameModeServer.lua, lines 3255-3259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:IsGroupEnableHalfJoin]
GameModeServer.IsGroupEnableHalfJoin = function(self, groupId)
  local groupMaps = self._TDMMapInfo[groupId]
  local groupMap = groupMaps and groupMaps[1]
  return groupMap and groupMap.enable_rotate_half_join
end

-- Original source @GameModeServer.lua, lines 3261-3269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetOpenedMapInGroup]
GameModeServer.GetOpenedMapInGroup = function(self, groupId)
  local openedMap = {}
  for k, v in pairs(self._TDMMapInfo[groupId] or {}) do
    if self:GetIsMapOpenByMapInfo(v) then
      table.insert(openedMap, v)
    end
  end
  return openedMap
end

-- Original source @GameModeServer.lua, lines 3271-3289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetNearestMapsInCloseGroup]
GameModeServer.GetNearestMapsInCloseGroup = function(self, groupId)
  loginfo("GameModeServer:GetNearestMapsInCloseGroup", groupId)
  local closeMaps = {}
  for k, v in pairs(self:GetTDMMapInGroup(groupId) or {}) do
    if not self:GetIsMapOpenByMapInfo(v) then
      table.insert(closeMaps, v)
    end
  end
  table.sort(closeMaps, function(a, b)
    return a.next_start_stamp < b.next_start_stamp
  end)
  local nearestOpenTime = closeMaps[1] and closeMaps[1].next_start_stamp
  local nearestMaps = {}
  for k, v in pairs(closeMaps) do
    if v.next_start_stamp == nearestOpenTime then
      table.insert(nearestMaps, v)
    end
  end
  return nearestMaps
end

-- Original source @GameModeServer.lua, lines 3291-3298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetModeOpenLevel]
GameModeServer.GetModeOpenLevel = function(self, groupId)
  loginfo("GameModeServer:GetModeOpenLevel", groupId)
  if self._TDMMapInfo[groupId] and self._TDMMapInfo[groupId][1] then
    return self._TDMMapInfo[groupId][1].mode_player_lv
  else
    return 0
  end
end

-- Original source @GameModeServer.lua, lines 3300-3307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetModeOpenScore]
GameModeServer.GetModeOpenScore = function(self, groupId)
  loginfo("GameModeServer:GetModeOpenScore", groupId)
  if self._TDMMapInfo[groupId] and self._TDMMapInfo[groupId][1] then
    return self._TDMMapInfo[groupId][1].mode_player_rank
  else
    return 0
  end
end

-- Original source @GameModeServer.lua, lines 3309-3312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMAllMapLimitScore]
GameModeServer.GetTDMAllMapLimitScore = function(self)
  loginfo("GameModeServer:GetTDMAllMapLimitScore")
  return self.tournament_all_map_limit_score or 0
end

-- Original source @GameModeServer.lua, lines 3314-3317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMAllMapLimitNum]
GameModeServer.GetTDMAllMapLimitNum = function(self)
  loginfo("GameModeServer:GetTDMAllMapLimitNum")
  return self.tournament_need_download_map_num or 0
end

-- Original source @GameModeServer.lua, lines 3319-3331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMCommanderConditionInfo]
GameModeServer.GetTDMCommanderConditionInfo = function(self)
  local conditionFixedTable = {}
  for k, v in pairs(self.commander_require_conditions or {}) do
    local pairIndex = math.ceil(k / 2)
    conditionFixedTable[pairIndex] = conditionFixedTable[pairIndex] or {}
    if k % 2 == 1 then
      conditionFixedTable[pairIndex].condition = v
    else
      conditionFixedTable[pairIndex].value = v
    end
  end
  return conditionFixedTable
end

-- Original source @GameModeServer.lua, lines 3334-3382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckCommanderCondition]
GameModeServer.CheckCommanderCondition = function(self, condition, value)
  if not rawget(Server, "TournamentServer") then
    logerror("GameModeServer.CheckCommanderCondition, TournamentServer not found!!!")
    return false
  end
  if not rawget(Server, "RoleInfoServer") then
    logerror("GameModeServer.CheckCommanderCondition, RoleInfoServer not found!!!")
    return false
  end
  if condition == 1 then
    local seasonInfo = Server.TournamentServer:GetSeasonRankInfo()
    if seasonInfo and seasonInfo.HasAttended and value <= seasonInfo.ScoreMax then
      return true
    else
      return false
    end
  elseif condition == 2 then
    local prevSerial = Server.TournamentServer:GetPrevAttendedSerial()
    if prevSerial ~= 0 then
      local seasonInfo = Server.TournamentServer:GetSeasonRankInfo(prevSerial)
      if seasonInfo and seasonInfo.HasAttended and value <= seasonInfo.ScoreMax then
        return true
      else
        return false
      end
    else
      return false
    end
  elseif condition == 3 then
    local accountLevel = Server.RoleInfoServer.accountLevel
    return accountLevel and value <= accountLevel
  elseif condition == 4 then
    local tournamentMaxScore = Server.TournamentServer:GetTournamentCareerMaxScore()
    return tournamentMaxScore and value <= tournamentMaxScore
  elseif condition == 5 then
    local commanderMaxScore = Server.TournamentServer:GetCommanderCareerMaxScore()
    return commanderMaxScore and value <= commanderMaxScore
  else
    logerror("GameModeServer.CheckCommanderCondition, unknown condition:", condition)
    return false
  end
end

-- Original source @GameModeServer.lua, lines 3387-3389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMMapInGroup]
GameModeServer.GetTDMMapInGroup = function(self, groupId)
  return setdefault(self._TDMMapInfo[groupId], {})
end

-- Original source @GameModeServer.lua, lines 3394-3409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMMapInfo]
GameModeServer.GetTDMMapInfo = function(self, matchId, groupId)
  for _, value in pairs(self._TDMMapInfo) do
    for _, info in ipairs(value) do
      if info.match_id == matchId then
        if groupId then
          if info.group_id == groupId then
            return info
          end
        else
          return info
        end
      end
    end
  end
  return nil
end

-- Original source @GameModeServer.lua, lines 3412-3425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMGroupIdsByMatchId]
GameModeServer.GetTDMGroupIdsByMatchId = function(self, matchId)
  loginfo("GameModeServer:GetTDMGroupIdsByMatchId", matchId)
  local groupIds = {}
  for _, mapInfos in pairs(self._TDMMapInfo or {}) do
    for _, mapInfo in pairs(mapInfos) do
      if mapInfo.match_id == matchId and not table.contains(groupIds, mapInfo.group_id) then
        table.insert(groupIds, mapInfo.group_id)
      end
    end
  end
  return groupIds
end

-- Original source @GameModeServer.lua, lines 3428-3434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMGroupMapSelectType]
GameModeServer.GetTDMGroupMapSelectType = function(self, groupId)
  loginfo("GameModeServer:GetTDMGroupMapSelectType", groupId)
  local groupMap = self:GetTDMMapInGroup(groupId)
  if groupMap and groupMap[1] then
    return groupMap[1].group_map_select_type
  end
end

-- Original source @GameModeServer.lua, lines 3436-3442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMGroupMapSelectParam]
GameModeServer.GetTDMGroupMapSelectParam = function(self, groupId)
  loginfo("GameModeServer:GetTDMGroupMapSelectParam", groupId)
  local groupMap = self:GetTDMMapInGroup(groupId)
  if groupMap and groupMap[1] then
    return groupMap[1].group_map_select_type_param
  end
end

-- Original source @GameModeServer.lua, lines 3447-3450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetAvailableTDMGroup]
GameModeServer.GetAvailableTDMGroup = function(self)
  loginfo("GameModeServer:GetAvailableTDMGroup")
  return self._tdmGroupIdList or {}
end

-- Original source @GameModeServer.lua, lines 3453-3456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTDMCategoryIdList]
GameModeServer.GetTDMCategoryIdList = function(self)
  loginfo("GameModeServer:GetTDMCategoryIdList")
  return self._tdmCategoryIdList or {}
end

-- Original source @GameModeServer.lua, lines 3458-3461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetGroupIdsByCategoryId]
GameModeServer.GetGroupIdsByCategoryId = function(self, categoryId)
  loginfo("GameModeServer:GetGroupIdsByCategoryId", categoryId)
  return self._tdmCategoryId2GroupIdMap and self._tdmCategoryId2GroupIdMap[categoryId] or {}
end

-- Original source @GameModeServer.lua, lines 3463-3468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckTDMGroup].<upvalue:inTable>
GameModeServer.CheckTDMGroup = function(tbl, item)
  for key, value in pairs(tbl) do
    if value == item then
      return true
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 3472-3474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckTDMGroup]
GameModeServer.CheckTDMGroup__L3472_3474 = function(self, groupId)
  return inTable(self:GetAvailableTDMGroup(), groupId)
end

-- Original source @GameModeServer.lua, lines 3494-3496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetBFModeConfig]
GameModeServer.GetBFModeConfig = function(self, modeId)
  return setdefault(self._BFModeConfig, {})[modeId]
end

-- Original source @GameModeServer.lua, lines 3500-3504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:FetchServerData]
GameModeServer.FetchServerData = function(self)
  self:SendPrepareMapBoard()
  self:RequestTDMMapBoard()
  self:LoadPresetData()
end

-- Original source @GameModeServer.lua, lines 3511-3522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMapEquipPrice]
GameModeServer.GetMapEquipPrice = function(self, matchMode, type)
  matchMode = matchMode or self:GetMatchMode()
  if matchMode then
    if matchMode.game_rule == MatchGameRule.SOLChallengeRule then
      return Server.LobbySOLChallengeServer:GetEquipValue(matchMode.match_mode_id)
    else
      return self:GetMapNeedValueByTeam(matchMode.match_mode_id, self:CheckMatchModeIsBossMode(matchMode), type)
    end
  else
    return 0, 0
  end
end

-- Original source @GameModeServer.lua, lines 3527-3529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMapNeedValue]
GameModeServer.GetMapNeedValue = function(self)
  return self:GetMapEquipPrice()
end

-- Original source @GameModeServer.lua, lines 3531-3547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMapNeedValueByTeam]
GameModeServer.GetMapNeedValueByTeam = function(self, matchModeId, bIsBoss, type)
  bIsBoss = setdefault(bIsBoss, self:CheckMatchModeIsBossMode())
  matchModeId = matchModeId or self:GetMatchModeID()
  local matchMode = self:GenMatchModeByMatchModeID(matchModeId, bIsBoss)
  local matchBoardMode = self:GetMatchModeByMatchModeId(matchModeId, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      local limitInfo = self:GetBossModeLimitInfo(matchMode, type)
      logerror(string.format("[GameModeServer] boss matchModeid:%s,equip_price:%s,equip_price_max:%s", matchModeId, limitInfo.equip_price, limitInfo.equip_price_max))
      return limitInfo.equip_price or 0, limitInfo.equip_price_max or 0
    else
      logerror(string.format("[GameModeServer] matchModeid:%s,equip_price:%s,equip_price_max:%s", matchModeId, matchBoardMode.equip_price, matchBoardMode.equip_price_max))
      return matchBoardMode.equip_price, matchBoardMode.equip_price_max
    end
  end
  return 0, 0
end

-- Original source @GameModeServer.lua, lines 3549-3556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetNeedLevelByMatchModeId]
GameModeServer.GetNeedLevelByMatchModeId = function(self, matchModeId, bIsBoss)
  matchModeId = tonumber(matchModeId)
  local matchBoardMode = self:GetMatchModeByMatchModeId(matchModeId, bIsBoss)
  if matchBoardMode then
    return matchBoardMode.need_level
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 3559-3575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetEntranceInfoByEntranceId]
GameModeServer.GetEntranceInfoByEntranceId = function(self, entranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  if bIsNight then
    return self._nightMatchModeInfos[entranceId]
  elseif bIsFlood then
    return self._floodMatchModeInfos[entranceId]
  elseif bIsPoison then
    return self._poisonMatchModeInfos[entranceId]
  elseif bIsBoss then
    return self._bossMatchModeInfos[entranceId]
  else
    return self._matchModeInfos[entranceId]
  end
end

-- Original source @GameModeServer.lua, lines 3578-3605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeIdByEntranceId]
GameModeServer.GetMatchModeIdByEntranceId = function(self, entranceId, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  local modeList = {}
  if bIsNight then
    modeList = self._nightMatchModeInfos
  elseif bIsFlood then
    modeList = self._floodMatchModeInfos
  elseif bIsPoison then
    modeList = self._poisonMatchModeInfos
  elseif bIsBoss then
    modeList = self._bossMatchModeInfos
  else
    modeList = self._matchModeInfos
  end
  if modeList[entranceId] then
    for submode, modes in pairs(modeList[entranceId]) do
      for _, mode in pairs(modes) do
        if mode.mode then
          return mode.mode.match_mode_id
        end
      end
    end
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 3608-3612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasModeByEntranceId]
GameModeServer.CheckHasModeByEntranceId = function(self, entranceId)
  local mode = self._matchModeInfos[entranceId] or self._nightMatchModeInfos[entranceId] or self._floodMatchModeInfos[entranceId] or self._poisonMatchModeInfos[entranceId] or self._bossMatchModeInfos[entranceId]
  return mode ~= nil
end

-- Original source @GameModeServer.lua, lines 3615-3665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetEntranceInfoByMatchModeId]
GameModeServer.GetEntranceInfoByMatchModeId = function(self, matchModeId, bIsBoss)
  if not bIsBoss then
    for k, v in pairs(self._matchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return v, k
          end
        end
      end
    end
    for k, v in pairs(self._nightMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return v, k
          end
        end
      end
    end
    for k, v in pairs(self._floodMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return v, k
          end
        end
      end
    end
    for k, v in pairs(self._poisonMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return v, k
          end
        end
      end
    end
  else
    for k, v in pairs(self._bossMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return v, k
          end
        end
      end
    end
  end
  return {}, -1
end

-- Original source @GameModeServer.lua, lines 3668-3717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetEntranceSingleInfoByMatchModeId]
GameModeServer.GetEntranceSingleInfoByMatchModeId = function(self, matchModeId, bIsBoss)
  if not bIsBoss then
    for k, v in pairs(self._matchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j
          end
        end
      end
    end
    for k, v in pairs(self._nightMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j
          end
        end
      end
    end
    for k, v in pairs(self._floodMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j
          end
        end
      end
    end
    for k, v in pairs(self._poisonMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j
          end
        end
      end
    end
  else
    for k, v in pairs(self._bossMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j
          end
        end
      end
    end
  end
end

-- Original source @GameModeServer.lua, lines 3720-3770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetEntranceIdByMatchModeId]
GameModeServer.GetEntranceIdByMatchModeId = function(self, matchModeId, bIsBoss)
  if not bIsBoss then
    for k, v in pairs(self._matchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return k
          end
        end
      end
    end
    for k, v in pairs(self._nightMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return k
          end
        end
      end
    end
    for k, v in pairs(self._floodMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return k
          end
        end
      end
    end
    for k, v in pairs(self._poisonMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return k
          end
        end
      end
    end
  else
    for k, v in pairs(self._bossMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for _, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return k
          end
        end
      end
    end
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 3773-3778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetNightEntranceId]
GameModeServer.GetNightEntranceId = function(self)
  for k, v in pairs(self._nightMatchModeInfos) do
    return k
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 3781-3786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetFloodEntranceId]
GameModeServer.GetFloodEntranceId = function(self)
  for k, v in pairs(self._floodMatchModeInfos) do
    return k
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 3789-3794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPoisonEntranceId]
GameModeServer.GetPoisonEntranceId = function(self)
  for k, v in pairs(self._poisonMatchModeInfos) do
    return k
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 3797-3802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetBossEntranceId]
GameModeServer.GetBossEntranceId = function(self)
  for k, v in pairs(self._bossMatchModeInfos) do
    return k
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 3804-3808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:MatchIDtoMapID]
GameModeServer.MatchIDtoMapID = function(self, matchId)
  local matchModeTable = Facade.TableManager:GetTable("MatchModeDataConfig")
  local matchModeInfo = matchModeTable[matchId] or {}
  return tonumber(matchModeInfo.MapID)
end

-- Original source @GameModeServer.lua, lines 3810-3819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:MapIDtoMatchIDs]
GameModeServer.MapIDtoMatchIDs = function(self, mapId)
  local matchModeTable = Facade.TableManager:GetTable("MatchModeDataConfig")
  local matchIdList = {}
  for k, v in pairs(matchModeTable) do
    if v.MapID == mapId then
      table.insert(matchIdList, tonumber(k))
    end
  end
  return matchIdList
end

-- Original source @GameModeServer.lua, lines 3821-3828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SaveSelectedMatchModes]
GameModeServer.SaveSelectedMatchModes = function(self)
  local matchModeList = self:GetMatchModes()
  if table.isempty(matchModeList) then
    matchModeList = {}
    table.insert(matchModeList, self:GetMatchMode())
  end
  self._savedSelectMatchModeList = matchModeList
end

-- Original source @GameModeServer.lua, lines 3830-3838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:ResetSelectedMatchModes]
GameModeServer.ResetSelectedMatchModes = function(self)
  logwarning("GameModeServer:ResetSelectedMatchModes")
  if table.isempty(self._savedSelectMatchModeList) then
    local matchMode = self:GetUnknownGameMode()
    self._savedSelectMatchModeList = {matchMode}
  end
  self:SetMatchMode(self._savedSelectMatchModeList[1])
  self:SetMatchModes(self._savedSelectMatchModeList)
end

-- Original source @GameModeServer.lua, lines 3840-3858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:OnGameFlowChangeLeave]
GameModeServer.OnGameFlowChangeLeave = function(self, gameFlowType)
  logwarning("GameModeServer:OnGameFlowChangeLeave", gameFlowType)
  self.LeaveFlowType = gameFlowType
  if self.LeaveFlowType == EGameFlowStageType.ModeHall then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSOLStop)
  elseif self.LeaveFlowType == EGameFlowStageType.Lobby then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPOutEvent)
  end
  if self.LeaveFlowType == EGameFlowStageType.Game and not Server.TeamServer:IsInTeam() then
    self:ResetSelectedMatchModes()
  end
end

-- Original source @GameModeServer.lua, lines 3860-3897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:OnGameFlowChangeEnter]
GameModeServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  logwarning("GameModeServer:OnGameFlowChangeEnter", gameFlowType)
  self.EnterFlowType = gameFlowType
  if self.EnterFlowType == EGameFlowStageType.Lobby then
    if self.IsGameModeAudioPlaying then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPInEvent)
    else
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPPlay)
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPInEvent)
      self.IsGameModeAudioPlaying = true
    end
  elseif self.EnterFlowType ~= EGameFlowStageType.ModeHallToLobby and self.EnterFlowType ~= EGameFlowStageType.LoginToModeHall and self.EnterFlowType ~= EGameFlowStageType.ModeHall then
    if self.IsGameModeAudioPlaying then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPStop)
      self.IsGameModeAudioPlaying = nil
      logwarning("MP音乐停止")
    end
  elseif gameFlowType == EGameFlowStageType.ModeHall then
    self:RequestTDMMapBoard()
  end
  if gameFlowType == EGameFlowStageType.Game then
    self:ClearPresetData()
    self:ClearTDMMapBoard()
    self:SaveSelectedMatchModes()
  end
end

-- Original source @GameModeServer.lua, lines 3899-3902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:OnLoadingLogin2Frontend]
GameModeServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("GameModeServer:OnLoadingLogin2Frontend")
  self:FetchServerData()
end

-- Original source @GameModeServer.lua, lines 3904-3907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:OnLoadingGame2Frontend]
GameModeServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("GameModeServer:OnLoadingGame2Frontend")
  self:FetchServerData()
end

-- Original source @GameModeServer.lua, lines 3909-3926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SendReqToServer]
GameModeServer.SendReqToServer = function(self, bNoConversation)
  local function answer(res)
    if res.result == 0 then
      if res.butterfly_easter_info and res.butterfly_easter_info.easter_voice_id ~= 0 then
        self.Events.evtOnBTFCalling:Invoke(res.butterfly_easter_info.easter_voice_id)
        
        return
      end
      self.Events.evtOnCalling:Invoke(res.case_type)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(tostring(res.result))
      self.fetchMapBoardDataSucceed = false
      self.callingCD = -1
    end
  end

  local req = pb.CSMapBoardEasterEggReq:New()
  req.with_random_conversation = not bNoConversation
  req:Request(answer)
end

-- Original source @GameModeServer.lua, lines 3928-3935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMapString]
GameModeServer.GetMapString = function(self, matchMode)
  local mapString = ""
  local maptable = Facade.TableManager:GetTable("MatchModeDataConfig")
  if maptable and matchMode and maptable[matchMode.match_mode_id] then
    mapString = tostring(maptable[matchMode.match_mode_id].MapName)
  end
  return mapString
end

-- Original source @GameModeServer.lua, lines 3938-3961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:FixSOLMatchModeInfo]
GameModeServer.FixSOLMatchModeInfo = function(self, entranceId, bMutilPerson)
  if Server.TeamServer:IsInTeamAndMultiPerson() then
    return
  end
  if not self._matchModeInfo then
    logwarning("[GameModeServer] MatchModeInfo is null,cant change multiPerson State!")
    return
  end
  loginfo(string.format("[GameModeServer] MatchModeId=%d,before change by multiperson", self._matchModeInfo.match_mode_id))
  local res = 0
  local matchModeInfo
  if bMutilPerson then
    res, matchModeInfo = self:GenMatchModeByWorldEntrancCfg(entranceId, self._matchModeInfo.sub_mode, 3)
  else
    res, matchModeInfo = self:GenMatchModeByWorldEntrancCfg(entranceId, self._matchModeInfo.sub_mode, 1)
  end
  if matchModeInfo then
    self:SetMatchMode(matchModeInfo)
    self:SetMatchModes({matchModeInfo})
  end
  loginfo(string.format("[GameModeServer] MatchModeId=%d,after change by multiperson:%s", self._matchModeInfo.match_mode_id, tostring(bMutilPerson)))
  self.Events.evtOnChangeMultiPersonState:Invoke(bMutilPerson)
end

-- Original source @GameModeServer.lua, lines 3964-3989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:FixSOLMatchModeInfoByExitTeam]
GameModeServer.FixSOLMatchModeInfoByExitTeam = function(self)
  if not self._matchModeInfo then
    logwarning("[GameModeServer] MatchModeInfo is null,cant change multiPerson State!")
    return
  end
  loginfo(string.format("[GameModeServer] ExitTeam:MatchModeId=%d,before change by multiperson", self._matchModeInfo.match_mode_id))
  local entranceInfo, pointId = self:GetEntranceInfoByMatchModeId(self._matchModeInfo.match_mode_id)
  if table.isempty(entranceInfo) then
    return
  end
  local subMode = entranceInfo[self._matchModeInfo.sub_mode]
  if not subMode then
    logwarning("[GameModeServer] ExitTeam:Get Submode failed!")
    return
  end
  local ret, matchModeInfo = self:GenMatchModeByWorldEntrancCfg(pointId, self._matchModeInfo.sub_mode, 1)
  local multiType = self:GetMultiPersonFromServer()
  if matchModeInfo and multiType == 1 then
    self:SetMatchMode(matchModeInfo)
    self:SetMatchModes({matchModeInfo})
    loginfo(string.format("[GameModeServer] ExitTeam:MatchModeId=%d,after change by multiperson", self._matchModeInfo.match_mode_id))
  else
    loginfo(string.format("[GameModeServer] ExitTeam:fix MatchModeId: %s no need fix!", self._matchModeInfo.match_mode_id))
  end
end

-- Original source @GameModeServer.lua, lines 3991-4051.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetModeByMatchModeId]
GameModeServer.GetTargetModeByMatchModeId = function(self, matchModeId, bIsBoss)
  if not matchModeId then
    return nil
  end
  if not bIsBoss then
    for _, ponitMode in pairs(self._matchModeInfos) do
      for _, targetMode in pairs(ponitMode) do
        for _, mode in pairs(targetMode) do
          if mode.mode and mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
    for _, ponitMode in pairs(self._nightMatchModeInfos) do
      for _, targetMode in pairs(ponitMode) do
        for _, mode in pairs(targetMode) do
          if mode.mode and mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
    for _, ponitMode in pairs(self._floodMatchModeInfos) do
      for _, targetMode in pairs(ponitMode) do
        for _, mode in pairs(targetMode) do
          if mode.mode and mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
    for _, ponitMode in pairs(self._poisonMatchModeInfos) do
      for _, targetMode in pairs(ponitMode) do
        for _, mode in pairs(targetMode) do
          if mode.mode and mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
    for _, ponitMode in pairs(self._arenaModeInfos) do
      for _, mode in pairs(ponitMode) do
        if mode.mode and mode.mode.match_mode_id == matchModeId then
          return mode
        end
      end
    end
  else
    for _, ponitMode in pairs(self._bossMatchModeInfos) do
      for _, targetMode in pairs(ponitMode) do
        for _, mode in pairs(targetMode) do
          if mode.mode and mode.mode.match_mode_id == matchModeId then
            return mode
          end
        end
      end
    end
  end
  return nil
end

-- Original source @GameModeServer.lua, lines 4054-4075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckTargetHasMultiPerson]
GameModeServer.CheckTargetHasMultiPerson = function(self, entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  local modeList = {}
  if bIsNight then
    modeList = self._nightMatchModeInfos
  elseif bIsFlood then
    modeList = self._floodMatchModeInfos
  elseif bIsPoison then
    modeList = self._poisonMatchModeInfos
  elseif bIsBoss then
    modeList = self._bossMatchModeInfos
  else
    modeList = self._matchModeInfos
  end
  if modeList and modeList[entranceId] and subMode and modeList[entranceId][subMode] then
    return modeList[entranceId][subMode][3] ~= nil
  end
  return true
end

-- Original source @GameModeServer.lua, lines 4078-4099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckTargetHasSinglePerson]
GameModeServer.CheckTargetHasSinglePerson = function(self, entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bIsNight = setdefault(bIsNight, false)
  bIsFlood = setdefault(bIsFlood, false)
  bIsPoison = setdefault(bIsPoison, false)
  bIsBoss = setdefault(bIsBoss, false)
  local modeList = {}
  if bIsNight then
    modeList = self._nightMatchModeInfos
  elseif bIsFlood then
    modeList = self._floodMatchModeInfos
  elseif bIsPoison then
    modeList = self._poisonMatchModeInfos
  elseif bIsBoss then
    modeList = self._bossMatchModeInfos
  else
    modeList = self._matchModeInfos
  end
  if modeList and modeList[entranceId] and subMode and modeList[entranceId][subMode] then
    return modeList[entranceId][subMode][1] ~= nil
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4102-4112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetTargetSubModeMultiPersonState]
GameModeServer.GetTargetSubModeMultiPersonState = function(self, entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local bSingle = self:CheckTargetHasSinglePerson(entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local bMulti = self:CheckTargetHasMultiPerson(entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if bSingle and bMulti then
    return 0
  elseif bSingle then
    return 1
  else
    return 3
  end
end

-- Original source @GameModeServer.lua, lines 4114-4136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetDefaultSubMode]
GameModeServer.SetDefaultSubMode = function(self, entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if not subMode then
    bIsNight = setdefault(bIsNight, false)
    bIsFlood = setdefault(bIsFlood, false)
    bIsPoison = setdefault(bIsPoison, false)
    bIsBoss = setdefault(bIsBoss, false)
    local modeList = {}
    if bIsNight then
      modeList = self._nightMatchModeInfos
    elseif bIsFlood then
      modeList = self._floodMatchModeInfos
    elseif bIsPoison then
      modeList = self._poisonMatchModeInfos
    elseif bIsBoss then
      modeList = self._bossMatchModeInfos
    else
      modeList = self._matchModeInfos
    end
    subMode = modeList[entranceId] and next(modeList[entranceId]) or MatchSubMode.InvalidSubMode
    subMode = subMode or MatchSubMode.InvalidSubMode
  end
  return subMode
end

-- Original source @GameModeServer.lua, lines 4138-4159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetDefaultMultiPersonState]
GameModeServer.SetDefaultMultiPersonState = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if multiType == nil then
    local allowState = self:GetTargetSubModeMultiPersonState(entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    if allowState == 0 then
      local tipRecordServer = Server.TipsRecordServer
      local state = tipRecordServer:GetNumber(tipRecordServer.keys.StrategicSelectionMultiPerson)
      if state == 0 then
        multiType = 3
      else
        multiType = state
      end
    elseif allowState == 1 then
      multiType = 1
    else
      multiType = 3
    end
  end
  if multiType == 0 then
    multiType = 3
  end
  return multiType
end

-- Original source @GameModeServer.lua, lines 4161-4165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetDefaultSubModeAndMultiPersonState]
GameModeServer.SetDefaultSubModeAndMultiPersonState = function(self, entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  subMode = self:SetDefaultSubMode(entranceId, subMode, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  multiType = self:SetDefaultMultiPersonState(entranceId, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  return subMode, multiType
end

-- Original source @GameModeServer.lua, lines 4167-4173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckShowMultiPersonBtn]
GameModeServer.CheckShowMultiPersonBtn = function(self, matchModeId, bIsBoss)
  local matchMode = self:GetTargetModeByMatchModeId(matchModeId, bIsBoss)
  if matchMode then
    return matchMode.single_availablity == 0
  end
  return true
end

-- Original source @GameModeServer.lua, lines 4175-4181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetMultiPerson]
GameModeServer.SetMultiPerson = function(self, bMultiPerson)
  self._bMultiPerson = bMultiPerson
  self:SaveMultiPersonToServer()
end

-- Original source @GameModeServer.lua, lines 4183-4185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMultiPerson]
GameModeServer.GetMultiPerson = function(self)
  return self._bMultiPerson
end

-- Original source @GameModeServer.lua, lines 4188-4191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMultiPersonFromServer]
GameModeServer.GetMultiPersonFromServer = function(self)
  local tipRecordServer = Server.TipsRecordServer
  return tipRecordServer:GetNumber(tipRecordServer.keys.StrategicSelectionMultiPerson)
end

-- Original source @GameModeServer.lua, lines 4193-4196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SaveMultiPersonToServer]
GameModeServer.SaveMultiPersonToServer = function(self)
  local tipRecordServer = Server.TipsRecordServer
  tipRecordServer:SetNumber(tipRecordServer.keys.StrategicSelectionMultiPerson, self._bMultiPerson and 3 or 1)
end

-- Original source @GameModeServer.lua, lines 4198-4209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetRaidSubModeByMapId]
GameModeServer.GetRaidSubModeByMapId = function(self, mapId)
  for k, v in pairs(self._matchModeInfos) do
    for i, targetMode in pairs(v) do
      for s, j in pairs(targetMode) do
        if j.mode.map_id == mapId then
          return i
        end
      end
    end
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 4212-4266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetWorldEntranceInfoByMapIDPrefix]
GameModeServer.GetWorldEntranceInfoByMapIDPrefix = function(self, mapIdPrefix)
  mapIdPrefix = tostring(mapIdPrefix) or ""
  local tmpMapIdPrefix = ""
  for k, v in pairs(self._matchModeInfos) do
    for i, targetMode in pairs(v) do
      for s, j in pairs(targetMode) do
        tmpMapIdPrefix = tostring(j.mode.map_id) or ""
        if string.sub(tostring(mapIdPrefix), 1, 2) == string.sub(tostring(tmpMapIdPrefix), 1, 2) then
          return self:GetWorldEntranceInfoByMapID(j.mode.map_id), j.mode.map_id
        end
      end
    end
  end
  for k, v in pairs(self._nightMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for s, j in pairs(targetMode) do
        tmpMapIdPrefix = tostring(j.mode.map_id) or ""
        if string.sub(tostring(mapIdPrefix), 1, 2) == string.sub(tostring(tmpMapIdPrefix), 1, 2) then
          return self:GetWorldEntranceInfoByMapID(j.mode.map_id), j.mode.map_id
        end
      end
    end
  end
  for k, v in pairs(self._floodMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for s, j in pairs(targetMode) do
        tmpMapIdPrefix = tostring(j.mode.map_id) or ""
        if string.sub(tostring(mapIdPrefix), 1, 2) == string.sub(tostring(tmpMapIdPrefix), 1, 2) then
          return self:GetWorldEntranceInfoByMapID(j.mode.map_id), j.mode.map_id
        end
      end
    end
  end
  for k, v in pairs(self._poisonMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for s, j in pairs(targetMode) do
        tmpMapIdPrefix = tostring(j.mode.map_id) or ""
        if string.sub(tostring(mapIdPrefix), 1, 2) == string.sub(tostring(tmpMapIdPrefix), 1, 2) then
          return self:GetWorldEntranceInfoByMapID(j.mode.map_id), j.mode.map_id
        end
      end
    end
  end
  for k, v in pairs(self._bossMatchModeInfos) do
    for i, targetMode in pairs(v) do
      for s, j in pairs(targetMode) do
        tmpMapIdPrefix = tostring(j.mode.map_id) or ""
        if string.sub(tostring(mapIdPrefix), 1, 2) == string.sub(tostring(tmpMapIdPrefix), 1, 2) then
          return self:GetWorldEntranceInfoByMapID(j.mode.map_id), j.mode.map_id
        end
      end
    end
  end
  return self._defaultWorldEntInfo, 0
end

-- Original source @GameModeServer.lua, lines 4271-4328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsLocked]
GameModeServer.CheckMatchModeIsLocked = function(self, matchModeId, bIsBoss)
  if not bIsBoss then
    for k, v in pairs(self._matchModeInfos) do
      for i, targetMode in pairs(v) do
        for s, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j.lock_reason ~= MapBoardLockReason.MapOpen
          end
        end
      end
    end
    for k, v in pairs(self._nightMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for s, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j.lock_reason ~= MapBoardLockReason.MapOpen
          end
        end
      end
    end
    for k, v in pairs(self._floodMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for s, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j.lock_reason ~= MapBoardLockReason.MapOpen
          end
        end
      end
    end
    for k, v in pairs(self._poisonMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for s, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j.lock_reason ~= MapBoardLockReason.MapOpen
          end
        end
      end
    end
    for id, v in pairs(self._arenaModeInfos) do
      for i, targetMode in pairs(v) do
        if targetMode.mode.match_mode_id == matchModeId then
          return targetMode.lock_reason ~= MapBoardLockReason.MapOpen
        end
      end
    end
  else
    for k, v in pairs(self._bossMatchModeInfos) do
      for i, targetMode in pairs(v) do
        for s, j in pairs(targetMode) do
          if j.mode.match_mode_id == matchModeId then
            return j.lock_reason ~= MapBoardLockReason.MapOpen
          end
        end
      end
    end
  end
  return true
end

-- Original source @GameModeServer.lua, lines 4331-4346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckNeedArmedForce]
GameModeServer.CheckNeedArmedForce = function(self)
  if not self:HasSelectMapOrMapIsValid() then
    return false
  end
  local matchMode = self:GetMatchMode()
  if matchMode.game_mode == MatchGameMode.TDMGameMode then
    return false
  elseif matchMode.game_mode == MatchGameMode.WorldGameMode then
    if matchMode.game_rule == MatchGameRule.ArenaGameRule then
      return false
    else
      return true
    end
  end
  return true
end

-- Original source @GameModeServer.lua, lines 4349-4355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:HasSelectMapOrMapIsValid]
GameModeServer.HasSelectMapOrMapIsValid = function(self)
  local matchMode = self:GetMatchMode()
  if not (matchMode and matchMode.match_mode_id) or matchMode.match_mode_id == 0 then
    return false
  end
  return true
end

-- Original source @GameModeServer.lua, lines 4357-4364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaUnlockLevel]
GameModeServer.GetArenaUnlockLevel = function(self, gameRule)
  for index, value in pairs(self._arenaGameRuleInfos) do
    if value.game_rule == gameRule then
      return value.need_level
    end
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 4366-4374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaLockReason]
GameModeServer.GetArenaLockReason = function(self, gameRule)
  local lockReason = GameRuleLockReason.GameRuleClose
  for index, value in pairs(self._arenaGameRuleInfos) do
    if value.game_rule == gameRule then
      lockReason = value.lock_reason
    end
  end
  return lockReason
end

-- Original source @GameModeServer.lua, lines 4376-4383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaLockTimeType]
GameModeServer.GetArenaLockTimeType = function(self, gameRule)
  for index, value in pairs(self._arenaGameRuleInfos) do
    if value.game_rule == gameRule then
      return value.control_type
    end
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 4385-4387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckArenaIsUnLock]
GameModeServer.CheckArenaIsUnLock = function(self, gameRule)
  return self:GetArenaLockReason(gameRule) == GameRuleLockReason.GameRuleOpen
end

-- Original source @GameModeServer.lua, lines 4389-4406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetArenaOpenTime]
GameModeServer.GetArenaOpenTime = function(self, gameRule)
  for index, value in pairs(self._arenaGameRuleInfos) do
    if value.game_rule == gameRule then
      if value.control_type == 0 then
        return 0, 0, 0
      elseif value.control_type == 1 then
        return value.control_type, TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(value.start_time, "MMDD"), TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(value.end_time, "MMDD")
      elseif self:CheckArenaIsUnLock(gameRule) then
        return value.control_type, TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(value.cur_open_time, "MMDDHHMM"), TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(value.cur_end_time, "MMDDHHMM")
      else
        return value.control_type, TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(value.next_open_time, "MMDDHHMM"), TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(value.next_close_time, "MMDDHHMM")
      end
    end
  end
  return 0, 0, 0
end

-- Original source @GameModeServer.lua, lines 4408-4410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:SetNeedPlayChangeModeAnim]
GameModeServer.SetNeedPlayChangeModeAnim = function(self, bNeedPlay)
  self._bNeedPlayChangeModeAnim = bNeedPlay
end

-- Original source @GameModeServer.lua, lines 4412-4414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetNeedPlayChangeModeAnim]
GameModeServer.GetNeedPlayChangeModeAnim = function(self)
  return self._bNeedPlayChangeModeAnim
end

-- Original source @GameModeServer.lua, lines 4416-4429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckCanRankMatch]
GameModeServer.CheckCanRankMatch = function(self, bShowWindow, bHighFrequency)
  bHighFrequency = setdefault(bHighFrequency, true)

  local function fOnPrepareMapBoard(res)
    if res.result == 0 then
      self.Events.evtOnRankEnableRes:Invoke(res.is_rank_enable, bShowWindow)
    else
      self.Events.evtOnRankEnableRes:Invoke(false, bShowWindow)
    end
  end

  local req = pb.CSMatchGateIsRankEnableReq:New()
  req.mode_info = self:GetMatchMode()
  req:Request(fOnPrepareMapBoard, {bEnableHighFrequency = bHighFrequency})
end

-- Original source @GameModeServer.lua, lines 4432-4447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckCurrentMatchModeIsArena]
GameModeServer.CheckCurrentMatchModeIsArena = function(self)
  if not self:HasSelectMapOrMapIsValid() then
    return false
  end
  local matchMode = self:GetMatchMode()
  if matchMode.game_mode == MatchGameMode.TDMGameMode then
    return false
  elseif matchMode.game_mode == MatchGameMode.WorldGameMode then
    if matchMode.game_rule == MatchGameRule.ArenaGameRule then
      return true
    else
      return false
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4449-4456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsBlackHawkDown]
GameModeServer.CheckMatchModeIsBlackHawkDown = function(self, matchMode)
  if matchMode and matchMode.game_mode and matchMode.game_mode == MatchGameMode.BlackHawkDown then
    return true
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4459-4476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasArena]
GameModeServer.CheckHasArena = function(self)
  local bHasArena = false
  for index, value in pairs(self._arenaGameRuleInfos) do
    if value.game_rule == MatchGameRule.ArenaGameRule then
      bHasArena = true
      break
    end
  end
  if bHasArena then
    local key = next(self._arenaModeInfos)
    if key then
      for _, mode in pairs(self._arenaModeInfos[key]) do
        return true, mode.mode_group
      end
    end
  end
  return false, 2
end

-- Original source @GameModeServer.lua, lines 4479-4484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckArenaIsOnOpen]
GameModeServer.CheckArenaIsOnOpen = function(self)
  if self:CheckHasArena() and self:CheckArenaIsUnLock(MatchGameRule.ArenaGameRule) then
    return true
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4487-4493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckArenaIsNotLockByTime]
GameModeServer.CheckArenaIsNotLockByTime = function(self)
  local bHasArena, modeGroup = self:CheckHasArena()
  if bHasArena and self:GetArenaLockReason(MatchGameRule.ArenaGameRule) ~= GameRuleLockReason.GameRuleByOpenTime then
    return true, modeGroup
  end
  return false, modeGroup
end

-- Original source @GameModeServer.lua, lines 4498-4505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsNightMode]
GameModeServer.CheckMatchModeIsNightMode = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  if matchMode then
    return matchMode.sub_mode == MatchSubMode.SOLNight or matchMode.sub_mode == MatchSubMode.HighYieldSOLNight or matchMode.sub_mode == MatchSubMode.VeryHighYieldSOLNight or matchMode.sub_mode == MatchSubMode.ExtremeHighYieldSOLNight
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4510-4516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsFloodMode]
GameModeServer.CheckMatchModeIsFloodMode = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  if matchMode then
    return matchMode.sub_mode == MatchSubMode.HighYieldSOLFlood
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4520-4531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIdIsPoisonMode]
GameModeServer.CheckMatchModeIdIsPoisonMode = function(self, matchModeId)
  for _, point in pairs(self._poisonMatchModeInfos) do
    for _, targetMode in pairs(point) do
      for _, mode in pairs(targetMode) do
        if mode.mode.match_mode_id == matchModeId then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4535-4547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsPoisonMode]
GameModeServer.CheckMatchModeIsPoisonMode = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  for _, point in pairs(self._poisonMatchModeInfos) do
    for _, targetMode in pairs(point) do
      for _, mode in pairs(targetMode) do
        if mode.mode.match_mode_id == matchMode.match_mode_id then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4552-4558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsBossMode]
GameModeServer.CheckMatchModeIsBossMode = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  if matchMode and matchMode.reborn_boss_type then
    return matchMode.reborn_boss_type ~= MatchRebornBossType.RebornBossTypeNone, matchMode.reborn_boss_type
  end
  return false, MatchRebornBossType.RebornBossTypeNone
end

-- Original source @GameModeServer.lua, lines 4562-4568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsRaidMode]
GameModeServer.CheckMatchModeIsRaidMode = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  if matchMode then
    return matchMode.sub_mode == MatchSubMode.RaidHard or matchMode.sub_mode == MatchSubMode.RaidNormal or matchMode.sub_mode == MatchSubMode.RaidSimple
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4570-4575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckSubModeIsRaidMode]
GameModeServer.CheckSubModeIsRaidMode = function(self, subMode)
  if subMode then
    return subMode == MatchSubMode.RaidHard or subMode == MatchSubMode.RaidNormal or subMode == MatchSubMode.RaidSimple
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4579-4591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsNormalSOLMode]
GameModeServer.CheckMatchModeIsNormalSOLMode = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  for _, point in pairs(self._matchModeInfos) do
    for _, targetMode in pairs(point) do
      for _, mode in pairs(targetMode) do
        if mode.mode.match_mode_id == matchMode.match_mode_id and not self:CheckSubModeIsRaidMode(matchMode.sub_mode) then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4594-4600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckGameModeIsLowNightMode]
GameModeServer.CheckGameModeIsLowNightMode = function(self, gameMode)
  gameMode = gameMode or self:GetMatchMode()
  if gameMode then
    return gameMode.sub_mode == MatchSubMode.SOLNight
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4603-4609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckGameModeIsMiddleNightMode]
GameModeServer.CheckGameModeIsMiddleNightMode = function(self, gameMode)
  gameMode = gameMode or self:GetMatchMode()
  if gameMode then
    return gameMode.sub_mode == MatchSubMode.HighYieldSOLNight or gameMode.sub_mode == MatchSubMode.VeryHighYieldSOLNight
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4612-4618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckGameModeIsHighNightMode]
GameModeServer.CheckGameModeIsHighNightMode = function(self, gameMode)
  gameMode = gameMode or self:GetMatchMode()
  if gameMode then
    return gameMode.sub_mode == MatchSubMode.ExtremeHighYieldSOLNight
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4623-4629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckGameModeNeedEquipNight]
GameModeServer.CheckGameModeNeedEquipNight = function(self, gameMode)
  gameMode = gameMode or self:GetMatchMode()
  if gameMode then
    return gameMode.sub_mode == MatchSubMode.HighYieldSOLNight or gameMode.sub_mode == MatchSubMode.VeryHighYieldSOLNight or gameMode.sub_mode == MatchSubMode.ExtremeHighYieldSOLNight
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4635-4648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetNotAllowNightEquip]
GameModeServer.GetNotAllowNightEquip = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  local matchBoardMode = self:GetTargetModeByMatchModeId(matchMode.match_mode_id, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      local limitInfo = self:GetBossModeLimitInfo(matchMode)
      return limitInfo.night_vision_limit or {}, limitInfo.thermal_imaging_limit or {}
    else
      return matchBoardMode.night_vision_limit, matchBoardMode.thermal_imaging_limit
    end
  end
  return {}, {}
end

-- Original source @GameModeServer.lua, lines 4655-4668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetModeEquipTicket]
GameModeServer.GetModeEquipTicket = function(self, matchModeId, bIsBoss)
  matchModeId = setdefault(matchModeId, self:GetMatchModeID())
  local matchBoardMode = self:GetTargetModeByMatchModeId(matchModeId, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      local limitInfo = self:GetBossModeLimitInfoById(matchModeId, bIsBoss)
      return limitInfo.common_equipment_preset or {}, limitInfo.unique_equipment_preset or {}
    else
      return matchBoardMode.common_equipment_preset or {}, matchBoardMode.unique_equipment_preset or {}
    end
  else
    return Server.LobbySOLChallengeServer:GetModeEquipTicket(matchModeId)
  end
end

-- Original source @GameModeServer.lua, lines 4674-4678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeEquipTicket]
GameModeServer.GetMatchModeEquipTicket = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  return self:GetModeEquipTicket(matchMode.match_mode_id, bIsBoss)
end

-- Original source @GameModeServer.lua, lines 4686-4705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetModeBanItemData]
GameModeServer.GetModeBanItemData = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  if matchMode.game_rule == MatchGameRule.SOLChallengeRule then
    return Server.LobbySOLChallengeServer:GetModeBanItemData(matchMode.match_mode_id)
  else
    local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
    local matchBoardMode = self:GetTargetModeByMatchModeId(matchMode.match_mode_id, bIsBoss)
    if matchBoardMode then
      if bIsBoss then
        local limitInfo = self:GetBossModeLimitInfo(matchMode)
        if not table.isempty(limitInfo) then
          return limitInfo.banned_item_type_string_list, limitInfo.banned_item_id_list, limitInfo.enter_map_item_limit, limitInfo.enter_item_group_limit
        end
      else
        return matchBoardMode.banned_item_type_string_list, matchBoardMode.banned_item_id_list, matchBoardMode.enter_map_item_limit, matchBoardMode.enter_item_group_limit
      end
    end
  end
  return {}, {}, {}, {}
end

-- Original source @GameModeServer.lua, lines 4710-4724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetSafeBoxBanItemData]
GameModeServer.GetSafeBoxBanItemData = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  local matchBoardMode = self:GetTargetModeByMatchModeId(matchMode.match_mode_id, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      local limitInfo = self:GetBossModeLimitInfo(matchMode)
      return limitInfo.safety_banned_item_id_list or {}
    else
      return matchBoardMode.safety_banned_item_id_list
    end
  else
    return {}
  end
end

-- Original source @GameModeServer.lua, lines 4731-4745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetHighValueBanItemData]
GameModeServer.GetHighValueBanItemData = function(self, matchMode)
  matchMode = setdefault(matchMode, self:GetMatchMode())
  local bIsBoss = self:CheckMatchModeIsBossMode(matchMode)
  local matchBoardMode = self:GetTargetModeByMatchModeId(matchMode.match_mode_id, bIsBoss)
  if matchBoardMode then
    if bIsBoss then
      local limitInfo = self:GetBossModeLimitInfo(matchMode)
      return limitInfo.enter_item_quality_limit or {}, limitInfo.enter_item_price_limit or {}, limitInfo.white_list_item_id_list or {}
    else
      return matchBoardMode.enter_item_quality_limit, matchBoardMode.enter_item_price_limit, matchBoardMode.white_list_item_id_list
    end
  else
    return {}, {}, {}
  end
end

-- Original source @GameModeServer.lua, lines 4748-4761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasRaidMode]
GameModeServer.CheckHasRaidMode = function(self)
  for entranceId, entranceInfo in pairs(self._matchModeInfos) do
    for _, subModeList in ipairs(entranceInfo) do
      for _, modeList in ipairs(subModeList) do
        for _, modet in ipairs(modeList) do
          if mode.mode.game_rule == MatchGameRule.RaidGameRule or mode.mode.game_rule == MatchGameRule.PVERaidGameRule then
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4764-4777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckHasSOLMode]
GameModeServer.CheckHasSOLMode = function(self)
  for entranceId, entranceInfo in pairs(self._matchModeInfos) do
    for _, subModeList in ipairs(entranceInfo) do
      for _, modeList in ipairs(subModeList) do
        for _, modet in ipairs(modeList) do
          if mode.mode.game_rule == MatchGameRule.SOLGameRule then
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4780-4793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckRaidIsAllClose]
GameModeServer.CheckRaidIsAllClose = function(self)
  for entranceId, entranceInfo in pairs(self._matchModeInfos) do
    for _, modeList in pairs(entranceInfo) do
      for _, mode in pairs(modeList) do
        if (mode.mode.game_rule == MatchGameRule.RaidGameRule or mode.mode.game_rule == MatchGameRule.PVERaidGameRule) and self:GetWorldntranceLockState(entranceId) ~= MapBoardLockReason.MapClose then
          return false, mode.mode_group
        end
      end
    end
  end
  return true, 2
end

-- Original source @GameModeServer.lua, lines 4796-4809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckSOLIsAllClose]
GameModeServer.CheckSOLIsAllClose = function(self)
  for entranceId, entranceInfo in pairs(self._matchModeInfos) do
    for _, modeList in pairs(entranceInfo) do
      for _, mode in pairs(modeList) do
        if mode.mode.game_rule == MatchGameRule.SOLGameRule and self:GetWorldntranceLockState(entranceId) ~= MapBoardLockReason.MapClose then
          return false, mode.mode_group
        end
      end
    end
  end
  return true, 2
end

-- Original source @GameModeServer.lua, lines 4812-4866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetCarryInLimitValue]
GameModeServer.GetCarryInLimitValue = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  if matchMode.reborn_boss_type == MatchRebornBossType.RebornBossTypeNone then
    for entranceId, entranceInfo in pairs(self._matchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.carry_in_limit
          end
        end
      end
    end
    for entranceId, entranceInfo in pairs(self._nightMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.carry_in_limit
          end
        end
      end
    end
    for entranceId, entranceInfo in pairs(self._floodMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.carry_in_limit
          end
        end
      end
    end
    for entranceId, entranceInfo in pairs(self._poisonMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.carry_in_limit
          end
        end
      end
    end
    if matchMode.game_rule == MatchGameRule.SOLChallengeRule then
      return Server.LobbySOLChallengeServer:GetCarryInLimitValue(matchMode.match_mode_id)
    end
  else
    for entranceId, entranceInfo in pairs(self._bossMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.enter_limit_info[self:GetBossType()] and mode.enter_limit_info[self:GetBossType()].carry_in_limit or 0
          end
        end
      end
    end
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 4869-4920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPlayerTotalCarryInLimitValue]
GameModeServer.GetPlayerTotalCarryInLimitValue = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  if matchMode.reborn_boss_type == MatchRebornBossType.RebornBossTypeNone then
    for entranceId, entranceInfo in pairs(self._matchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.value_limit
          end
        end
      end
    end
    for entranceId, entranceInfo in pairs(self._nightMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.value_limit
          end
        end
      end
    end
    for entranceId, entranceInfo in pairs(self._floodMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.value_limit
          end
        end
      end
    end
    for entranceId, entranceInfo in pairs(self._poisonMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.value_limit
          end
        end
      end
    end
  else
    for entranceId, entranceInfo in pairs(self._bossMatchModeInfos) do
      for _, modeList in pairs(entranceInfo) do
        for _, mode in pairs(modeList) do
          if mode.mode.match_mode_id == matchMode.match_mode_id then
            return mode.enter_limit_info[self:GetBossType()] and mode.enter_limit_info[self:GetBossType()].value_limit or 0
          end
        end
      end
    end
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 4923-4971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsPrison]
GameModeServer.CheckMatchModeIsPrison = function(self, matchModeId)
  matchModeId = matchModeId or self:GetMatchModeID()
  for entranceId, entranceInfo in pairs(self._matchModeInfos) do
    for _, modeList in pairs(entranceInfo) do
      for _, mode in pairs(modeList) do
        if mode.mode.match_mode_id == matchModeId then
          return entranceId == 14
        end
      end
    end
  end
  for entranceId, entranceInfo in pairs(self._nightMatchModeInfos) do
    for _, modeList in pairs(entranceInfo) do
      for _, mode in pairs(modeList) do
        if mode.mode.match_mode_id == matchModeId then
          return entranceId == 14
        end
      end
    end
  end
  for entranceId, entranceInfo in pairs(self._floodMatchModeInfos) do
    for _, modeList in pairs(entranceInfo) do
      for _, mode in pairs(modeList) do
        if mode.mode.match_mode_id == matchModeId then
          return entranceId == 14
        end
      end
    end
  end
  for entranceId, entranceInfo in pairs(self._poisonMatchModeInfos) do
    for _, modeList in pairs(entranceInfo) do
      for _, mode in pairs(modeList) do
        if mode.mode.match_mode_id == matchModeId then
          return entranceId == 14
        end
      end
    end
  end
  for entranceId, entranceInfo in pairs(self._bossMatchModeInfos) do
    for _, modeList in pairs(entranceInfo) do
      for _, mode in pairs(modeList) do
        if mode.mode.match_mode_id == matchModeId then
          return entranceId == 14
        end
      end
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4974-4983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckNightHasVeryHighMode]
GameModeServer.CheckNightHasVeryHighMode = function(self, entranceId)
  entranceId = setdefault(entranceId, 0)
  local entranceInfo = self._nightMatchModeInfos[entranceId]
  if entranceInfo then
    for i, targetMode in pairs(entranceInfo) do
      return i == MatchSubMode.VeryHighYieldSOLNight
    end
  end
  return false
end

-- Original source @GameModeServer.lua, lines 4985-4989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetMatchModeBossType]
GameModeServer.GetMatchModeBossType = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  matchMode = matchMode or {}
  return matchMode.reborn_boss_type or MatchRebornBossType.RebornBossTypeNone
end

-- Original source @GameModeServer.lua, lines 4992-4998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:FixMatchModeEquipPrice]
GameModeServer.FixMatchModeEquipPrice = function(self, matchMode, type)
  matchMode = matchMode or self:GetMatchMode()
  type = type or self:GetBossType()
  local equipPrice, equipPriceMax = Server.GameModeServer:GetMapEquipPrice(matchMode, type)
  matchMode.equip_price = equipPrice
  matchMode.equip_price_max = equipPriceMax
end

-- Original source @GameModeServer.lua, lines 5001-5007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsSOLChallenge]
GameModeServer.CheckMatchModeIsSOLChallenge = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  if matchMode then
    return matchMode.game_rule == MatchGameRule.SOLChallengeRule
  end
  return false
end

-- Original source @GameModeServer.lua, lines 5010-5016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckMatchModeIsPeakRank]
GameModeServer.CheckMatchModeIsPeakRank = function(self, matchMode)
  matchMode = matchMode or self:GetMatchMode()
  if matchMode then
    return matchMode.game_rule == MatchGameRule.PeakRanksGameRule
  end
  return false
end

-- Original source @GameModeServer.lua, lines 5018-5028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankUnlockLevel]
GameModeServer.GetPeakRankUnlockLevel = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      for multiType, boardInfo in pairs(modeList) do
        return boardInfo.need_level or 0
      end
    end
  end
  return -1
end

-- Original source @GameModeServer.lua, lines 5030-5040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankEquipValue]
GameModeServer.GetPeakRankEquipValue = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      for multiType, boardInfo in pairs(modeList) do
        return boardInfo.equip_price or 0
      end
    end
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 5042-5052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankCarryLimitValue]
GameModeServer.GetPeakRankCarryLimitValue = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      for multiType, boardInfo in pairs(modeList) do
        return boardInfo.carry_in_limit or 0
      end
    end
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 5054-5064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankTotalLimitValue]
GameModeServer.GetPeakRankTotalLimitValue = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      for multiType, boardInfo in pairs(modeList) do
        return boardInfo.value_limit or 0
      end
    end
  end
  return 0
end

-- Original source @GameModeServer.lua, lines 5066-5076.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankEquipLevel]
GameModeServer.GetPeakRankEquipLevel = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      for multiType, boardInfo in pairs(modeList) do
        return boardInfo.equip_limit_lv or {
          0,
          0,
          0
        }
      end
    end
  end
  return {
    0,
    0,
    0
  }
end

-- Original source @GameModeServer.lua, lines 5078-5088.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:CheckPeakRankIsUnlock]
GameModeServer.CheckPeakRankIsUnlock = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      for multiType, boardInfo in pairs(modeList) do
        return boardInfo.lock_reason == MapBoardLockReason.MapOpen, boardInfo.lock_reason
      end
    end
  end
  return false, MapBoardLockReason.MapClose
end

-- Original source @GameModeServer.lua, lines 5091-5101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankModeOpenTime]
GameModeServer.GetPeakRankModeOpenTime = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      for multiType, boardInfo in pairs(modeList) do
        return boardInfo.start_time, boardInfo.end_time
      end
    end
  end
  return 0, 0
end

-- Original source @GameModeServer.lua, lines 5104-5107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankPointId]
GameModeServer.GetPeakRankPointId = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  return pointId
end

-- Original source @GameModeServer.lua, lines 5110-5118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameModeServer][string:GetPeakRankSubMode]
GameModeServer.GetPeakRankSubMode = function(self)
  local pointId = next(self._peakRankMatchModeInfos)
  if pointId then
    for subMode, modeList in pairs(self._peakRankMatchModeInfos[pointId]) do
      return subMode
    end
  end
  return 0
end

return GameModeServer
