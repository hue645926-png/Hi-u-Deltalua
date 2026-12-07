-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.TournamentServer
-- Debug sources: @TournamentServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentServer = {}

-- Original source @TournamentServer.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:Ctor]
TournamentServer.Ctor = function(self)
  loginfo("TournamentServer:Ctor")
  self:InitData()
end

-- Original source @TournamentServer.lua, lines 15-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:OnInitServer]
TournamentServer.OnInitServer = function(self)
  loginfo("TournamentServer:OnInitServer")
  Facade.ProtoManager:AddNtfListener("CSSeasonRankScoreChangedNtf", self._OnSeasonRankScoreChangedNtf, self)
end

-- Original source @TournamentServer.lua, lines 22-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:InitData]
TournamentServer.InitData = function(self)
  loginfo("TournamentServer:InitData")
  self.Events = {
    evtTournamentInfoUpdated = LuaEvent:NewIns("evtTournamentInfoUpdated"),
    evtCommanderAbilitiesPercentageUpdated = LuaEvent:NewIns("evtCommanderAbilitiesPercentageUpdated"),
    evtTournamentReddotInfoUpdate = LuaEvent:NewIns("evtTournamentReddotInfoUpdate"),
    evtNewSeasonComing = LuaEvent:NewIns("evtNewSeasonComing")
  }
  self.seasonRankInfo = {}
  self.seasonRankList = {}
end

-- Original source @TournamentServer.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:FetchServerData]
TournamentServer.FetchServerData = function(self)
  loginfo("TournamentServer:FetchServerData")
end

-- Original source @TournamentServer.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:OnLoadingLogin2Frontend]
TournamentServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("TournamentServer:OnLoadingLogin2Frontend", gameFlowType)
  if rawget(Server, "RoleInfoServer") and rawget(Server, "AccountServer") then
    Server.RoleInfoServer:FetchMPSeasonDetailData(Server.AccountServer:GetPlayerId(), 0, false, true, false, CreateCallBack(self.CacheCareerMaxScore, self))
  end
end

-- Original source @TournamentServer.lua, lines 53-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:OnLoadingGame2Frontend]
TournamentServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("TournamentServer:OnLoadingGame2Frontend", gameFlowType)
  if rawget(Server, "RoleInfoServer") and rawget(Server, "AccountServer") then
    Server.RoleInfoServer:FetchMPSeasonDetailData(Server.AccountServer:GetPlayerId(), 0, false, true, false, CreateCallBack(self.CacheCareerMaxScore, self))
  end
end

-- Original source @TournamentServer.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:OnDestroyServer]
TournamentServer.OnDestroyServer = function(self)
  loginfo("TournamentServer:OnDestroyServer")
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @TournamentServer.lua, lines 67-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:CacheCareerMaxScore]
TournamentServer.CacheCareerMaxScore = function(self, mpData)
  loginfo("TournamentServer:CacheCareerMaxScore", mpData.rank_score_max, mpData.commander_score_max)
  self.commanderScoreMax = mpData.commander_score_max
  self.rankScoreMax = mpData.rank_score_max
end

-- Original source @TournamentServer.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetTournamentCareerMaxScore]
TournamentServer.GetTournamentCareerMaxScore = function(self)
  return self.rankScoreMax
end

-- Original source @TournamentServer.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderCareerMaxScore]
TournamentServer.GetCommanderCareerMaxScore = function(self)
  return self.commanderScoreMax
end

-- Original source @TournamentServer.lua, lines 81-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:_OnSeasonRankScoreChangedNtf]
TournamentServer.OnSeasonRankScoreChangedNtf = function(self, ntf)
  loginfo("TournamentServer:_OnSeasonRankScoreChangedNtf")
  logtable(ntf, true)
  if ntf.mode == 2 or ntf.mode == 3 then
    self:ReqSeasonRankInfo()
  end
end

-- Original source @TournamentServer.lua, lines 90-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:ReqSeasonRankInfo]
TournamentServer.ReqSeasonRankInfo = function(self, serial, fCallback)
  loginfo("TournamentServer:ReqSeasonRankInfo", serial)
  if self._isInPreReqNewSeasonTime then
    logerror("TournamentServer:ReqSeasonRankInfo, now in pre req new season time!!!")
    return
  end
  serial = serial or 0

  local function fSeasonGetInfoRes(res)
    loginfo("TournamentServer:ReqSeasonRankInfo fSeasonGetInfoRes", res.result)
    if res.result == 0 then
      self.seasonRankInfo.CurSerial = res.cur_serial
      self.seasonRankInfo.BeginSerial = res.begin_serial
      self.seasonRankInfo.PrevAttendedSerial = res.prev_serial
      self.seasonRankInfo.CommanderPrevAttendedSerial = res.prev_commander_serial
      self.seasonRankInfo.StartTime = res.start_time
      self.seasonRankInfo.EndTime = res.end_time
      self.seasonRankInfo.UIStartTime = res.UIStartTime
      self.seasonRankInfo.UIEndTime = res.UIEndTime
      self.seasonRankInfo.NextSerialStartTime = res.next_serial_start_time
      self.seasonRankInfo.LastSeasonRewards = self:FetchSimplePropInfoFromList(res.mp_awards)
      self.seasonRankInfo[serial] = {}
      self.seasonRankInfo[serial].RankSummary = {}
      self.seasonRankInfo[serial].RankSummary.HasAttended = res.season_info.mp_rank_summary.has_attended
      self.seasonRankInfo[serial].RankSummary.Score = res.season_info.mp_rank_summary.score
      self.seasonRankInfo[serial].RankSummary.ScoreMax = res.season_info.mp_rank_summary.score_max
      self.seasonRankInfo[serial].RankSummary.ScoreShoot = res.season_info.mp_rank_summary.score_shoot
      self.seasonRankInfo[serial].RankSummary.ScoreTactics = res.season_info.mp_rank_summary.score_tactics
      self.seasonRankInfo[serial].RankSummary.ScoreVehicle = res.season_info.mp_rank_summary.score_vehicle
      self.seasonRankInfo[serial].RankSummary.LevelsRewarded = res.season_info.mp_rank_summary.levels_rewarded
      self.seasonRankInfo[serial].RankSummary.RankEvents = res.season_info.mp_rank_summary.rank_events
      self.seasonRankInfo[serial].RankSummary.MajorSummaries = res.season_info.mp_rank_summary.major_summaries
      local levelMinor, levelMajor = self:CalSeasonLevelByScore(self.seasonRankInfo[serial].RankSummary.Score, serial == 0 and self.seasonRankInfo.CurSerial or serial, self.seasonRankInfo[serial].RankSummary.HasAttended)
      local levelMinorMax, levelMajorMax = self:CalSeasonLevelByScore(self.seasonRankInfo[serial].RankSummary.ScoreMax, serial == 0 and self.seasonRankInfo.CurSerial or serial, self.seasonRankInfo[serial].RankSummary.HasAttended)
      self.seasonRankInfo[serial].RankSummary.LevelMinor = levelMinor
      self.seasonRankInfo[serial].RankSummary.LevelMajor = levelMajor
      self.seasonRankInfo[serial].RankSummary.LevelMinorMax = levelMinorMax
      self.seasonRankInfo[serial].RankSummary.LevelMajorMax = levelMajorMax
      self.seasonRankInfo.CommanderLastSeasonRewards = self:FetchSimplePropInfoFromList(res.mp_commander_awards)
      self.seasonRankInfo[serial].CommanderRankSummary = {}
      self.seasonRankInfo[serial].CommanderRankSummary.HasAttended = res.season_info.commander_summary.has_attended
      self.seasonRankInfo[serial].CommanderRankSummary.Score = res.season_info.commander_summary.score
      self.seasonRankInfo[serial].CommanderRankSummary.ScoreMax = res.season_info.commander_summary.score_max
      self.seasonRankInfo[serial].CommanderRankSummary.LevelsRewarded = res.season_info.commander_summary.levels_rewarded
      self.seasonRankInfo[serial].CommanderRankSummary.RankEvents = res.season_info.commander_summary.rank_events
      self.seasonRankInfo[serial].CommanderRankSummary.MajorSummaries = res.season_info.commander_summary.major_summaries
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData = {}
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalFight = res.season_info.commander_summary.info.total_fight
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalFightAsCommander = res.season_info.commander_summary.info.total_fight_as_commander
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalWinAsCommander = res.season_info.commander_summary.info.total_win_as_commander
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalKill = res.season_info.commander_summary.info.total_kill
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalGameTime = res.season_info.commander_summary.info.total_game_time
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalVehicleKill = res.season_info.commander_summary.info.total_vehicle_kill
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalVehicleUseTime = res.season_info.commander_summary.info.total_vehicle_use_time
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalHelp = res.season_info.commander_summary.info.total_help
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.AckedTimesAsCommander = res.season_info.commander_summary.acked_times_as_commander
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalInfantryKill = res.season_info.commander_summary.info.total_infantry_kill_count
      self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.TotalInfantryTime = res.season_info.commander_summary.info.total_infantry_play_time
      self.seasonRankInfo[serial].CommanderRankSummary.Tile2CountMap = self:TransCommanderTitleListToMap(res.season_info.commander_summary.titles, self.seasonRankInfo[serial].CommanderRankSummary.AbilityData.AckedTimesAsCommander)
      local commanderLevelMinor, commanderLevelMajor = self:CalCommanderSeasonLevelByScore(self.seasonRankInfo[serial].CommanderRankSummary.Score, serial == 0 and self.seasonRankInfo.CurSerial or serial, self.seasonRankInfo[serial].CommanderRankSummary.HasAttended)
      local commanderLevelMinorMax, commanderLevelMajorMax = self:CalCommanderSeasonLevelByScore(self.seasonRankInfo[serial].CommanderRankSummary.ScoreMax, serial == 0 and self.seasonRankInfo.CurSerial or serial, self.seasonRankInfo[serial].CommanderRankSummary.HasAttended)
      self.seasonRankInfo[serial].CommanderRankSummary.LevelMinor = commanderLevelMinor
      self.seasonRankInfo[serial].CommanderRankSummary.LevelMajor = commanderLevelMajor
      self.seasonRankInfo[serial].CommanderRankSummary.LevelMinorMax = commanderLevelMinorMax
      self.seasonRankInfo[serial].CommanderRankSummary.LevelMajorMax = commanderLevelMajorMax
      if serial == 0 or serial == self.seasonRankInfo.CurSerial then
        self.seasonRankInfo[serial].RankSummary.LevelsNotRewarded = self:CalNotReceivedLevels(levelMajorMax, self.seasonRankInfo[serial].RankSummary.LevelsRewarded, self.seasonRankInfo[serial].RankSummary.MajorSummaries, self.seasonRankInfo.CurSerial, self.seasonRankInfo[serial].RankSummary.HasAttended)
        self.seasonRankInfo[serial].CommanderRankSummary.LevelsNotRewarded = self:CalCommanderNotReceivedLevels(commanderLevelMajorMax, self.seasonRankInfo[serial].CommanderRankSummary.LevelsRewarded, self.seasonRankInfo[serial].CommanderRankSummary.MajorSummaries, self.seasonRankInfo.CurSerial, self.seasonRankInfo[serial].CommanderRankSummary.HasAttended)
        self.seasonRankInfo[self.seasonRankInfo.CurSerial] = self.seasonRankInfo[serial]
        self.seasonRankInfo[0] = self.seasonRankInfo[serial]
      end
      local simpleSeasonInfo = self:GenSimpleSeasonInfo(self.seasonRankInfo)
      if self.seasonRankInfo.PrevAttendedSerial ~= 0 and not self.seasonRankInfo[self.seasonRankInfo.PrevAttendedSerial] then
        self:ReqSeasonRankInfo(self.seasonRankInfo.PrevAttendedSerial)
      end
      logtable(simpleSeasonInfo, true)
      if fCallback then
        fCallback()
      end
      self.Events.evtTournamentInfoUpdated:Invoke()
      self:UpdateFirstVictoryUniteRed()
    end
  end

  local req = pb.CSSeasonGetInfoReq:New()
  req.serial = serial
  req.mode = MatchGameType.MPGameType
  req:Request(fSeasonGetInfoRes, {bEnableHighFrequency = true})
end

-- Original source @TournamentServer.lua, lines 183-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:ReqGetCommanderAbilitiesPercentage]
TournamentServer.ReqGetCommanderAbilitiesPercentage = function(self)
  loginfo("TournamentServer:ReqGetCommanderAbilitiesPercentage")

  local function fGetPlayerRankPercentageRes(res)
    loginfo("TournamentServer:ReqGetCommanderAbilitiesPercentage fGetPlayerRankPercentageRes", res.result)
    if res.result == 0 then
      self.CommanderAbilitiesPercentageMap = {}
      for k, v in pairs(res.list) do
        self.CommanderAbilitiesPercentageMap[v.rank_data_type] = v.percentage
      end
      logtable(self.CommanderAbilitiesPercentageMap, true)
      self.CommanderAbilitiesPercentageMap = self.gmAbilityPercentInfo or self.CommanderAbilitiesPercentageMap
      self.Events.evtCommanderAbilitiesPercentageUpdated:Invoke()
    end
  end

  local rankDataType = {
    RankDataType.TDM_VICTORY_UNIT_COMMAND_SCORE,
    RankDataType.TDM_VICTORY_UNIT_INFANTRY_KILL_SCORE,
    RankDataType.TDM_VICTORY_UNIT_VEHICLE_KILL_SCORE,
    RankDataType.TDM_VICTORY_UNIT_INFANTRY_RESCUE_SCORE
  }
  local req = pb.CSRankGetPlayerRankPercentageReq:New()
  req.rank_data_type = rankDataType
  req:Request(fGetPlayerRankPercentageRes)
end

-- Original source @TournamentServer.lua, lines 210-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:UpdateFirstVictoryUniteRed]
TournamentServer.UpdateFirstVictoryUniteRed = function(self)
  local TipsRecordServer = Server.TipsRecordServer
  local key = TipsRecordServer.keys.FirstVictoryUniteRed
  if TipsRecordServer:GetNumber(key) ~= 1 and self:GetCommanderHasAttended() then
    Server.RoleInfoServer.Events.evtSocialAvatarChange:Invoke()
  end
end

-- Original source @TournamentServer.lua, lines 220-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:ReqSeasonRankAward]
TournamentServer.ReqSeasonRankAward = function(self, levels, fCallback)
  loginfo("TournamentServer:ReqSeasonRankAward")
  logtable(levels, true)

  local function fSeasonRankRecvAwardRes(res)
    loginfo("TournamentServer:ReqSeasonRankAward fSeasonRankRecvAwardRes", res.result)
    if res.result == 0 and fCallback then
      fCallback()
    end
  end

  local req = pb.CSSeasonRankRecvAwardReq:New()
  req.levels = levels
  req.mode = 2
  req:Request(fSeasonRankRecvAwardRes)
end

-- Original source @TournamentServer.lua, lines 240-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:ReqCommanderSeasonRankAward]
TournamentServer.ReqCommanderSeasonRankAward = function(self, levels, fCallback)
  loginfo("TournamentServer:ReqCommanderSeasonRankAward")
  logtable(levels, true)

  local function fSeasonRankRecvAwardRes(res)
    loginfo("TournamentServer:ReqCommanderSeasonRankAward fSeasonRankRecvAwardRes", res.result)
    if res.result == 0 and fCallback then
      fCallback()
    end
  end

  local req = pb.CSSeasonCommanderRecvAwardReq:New()
  req.levels = levels
  req:Request(fSeasonRankRecvAwardRes)
end

-- Original source @TournamentServer.lua, lines 259-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:ReqSeasonRankList]
TournamentServer.ReqSeasonRankList = function(self, listType, fCallback, pageNo, rankList)
  loginfo("TournamentServer:ReqSeasonRankList", listType)
end

-- Original source @TournamentServer.lua, lines 300-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:BroadcastUpdateReddot]
TournamentServer.BroadcastUpdateReddot = function(self)
  loginfo("TournamentServer:BroadcastUpdateReddot")
  self.Events.evtTournamentReddotInfoUpdate:Invoke()
end

-- Original source @TournamentServer.lua, lines 305-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:BroadcastNewSeasonComing]
TournamentServer.BroadcastNewSeasonComing = function(self)
  loginfo("TournamentServer:BroadcastNewSeasonComing")
  self.Events.evtNewSeasonComing:Invoke()
end

-- Original source @TournamentServer.lua, lines 310-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:SetIsInPreReqNewSeasonTime]
TournamentServer.SetIsInPreReqNewSeasonTime = function(self, isInPreReqNewSeasonTime)
  logerror("TournamentServer:SetIsInPreReqNewSeasonTime", isInPreReqNewSeasonTime)
  self._isInPreReqNewSeasonTime = isInPreReqNewSeasonTime
end

-- Original source @TournamentServer.lua, lines 315-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetIsInPreReqNewSeasonTime]
TournamentServer.GetIsInPreReqNewSeasonTime = function(self)
  loginfo("TournamentServer:GetIsInPreReqNewSeasonTime")
  return self._isInPreReqNewSeasonTime
end

-- Original source @TournamentServer.lua, lines 320-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:CalSeasonLevelByScore]
TournamentServer.CalSeasonLevelByScore = function(self, score, curSerial, hasAttended)
  loginfo("TournamentServer:CalSeasonLevelByScore", "score", score, "curSerial", curSerial, "hasAttended", hasAttended)
  score = score or 0
  local TournamentTierTable = Facade.TableManager:GetTable("TournamentTier")
  if not TournamentTierTable or table.nums(TournamentTierTable) == 0 then
    logerror("TournamentServer:CalSeasonLevelByScore empty table!!!")
    return 0, 0
  end
  if not hasAttended then
    return 0, 0
  end
  local newTournamentTierTable = {}
  for k, v in pairs(TournamentTierTable) do
    if table.contains(v.SeasonID or {}, curSerial) then
      table.insert(newTournamentTierTable, v)
    end
  end
  table.sort(newTournamentTierTable, function(a, b)
    return a.MinPoint < b.MinPoint
  end)
  local rankData
  for k, v in pairs(newTournamentTierTable) do
    if score >= v.MinPoint then
      rankData = v
    else
      break
    end
  end
  if rankData then
    return rankData.ID, rankData.TierTypeID
  else
    local minRankData = newTournamentTierTable[1]
    local minorLevel = minRankData and minRankData.ID or 0
    local majorLevel = minRankData and minRankData.TierTypeID or 0
    return minorLevel, majorLevel
  end
end

-- Original source @TournamentServer.lua, lines 358-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:CalNotReceivedLevels]
TournamentServer.CalNotReceivedLevels = function(self, maxMajorLevel, rewardedLevels, majorSummaries, curSerial, hasAttended)
  loginfo("TournamentServer:CalNotReceivedLevels", "maxMajorLevel", maxMajorLevel, "curSerial", curSerial, "hasAttended", hasAttended)
  logtable(rewardedLevels, true)
  local TournamentRewardsTable = Facade.TableManager:GetTable("TournamentRewards")
  if table.nums(TournamentRewardsTable) == 0 then
    logerror("TournamentServer:CalNotReceivedLevels empty table!!!")
    return {}
  end
  if not hasAttended then
    return {}
  end
  local notReceivedLevels = {}
  for k, v in pairs(TournamentRewardsTable) do
    if v.SeasonID == curSerial and maxMajorLevel >= v.TierID and not table.contains(rewardedLevels, v.TierID) then
      local gameCount = 0
      for i, j in pairs(majorSummaries or {}) do
        if j.majorid >= v.TierID then
          gameCount = gameCount + j.total_game_cnt
        end
      end
      if gameCount >= v.RewardConditionPar then
        table.insert(notReceivedLevels, v.TierID)
      end
    end
  end
  table.sort(notReceivedLevels, function(a, b)
    return a < b
  end)
  return notReceivedLevels
end

-- Original source @TournamentServer.lua, lines 389-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:CalCommanderSeasonLevelByScore]
TournamentServer.CalCommanderSeasonLevelByScore = function(self, score, curSerial, hasAttended)
  loginfo("TournamentServer:CalCommanderSeasonLevelByScore", "score", score, "curSerial", curSerial, "hasAttended", hasAttended)
  score = score or 0
  local TournamentTierTable = Facade.TableManager:GetTable("CommanderTier")
  if not TournamentTierTable or table.nums(TournamentTierTable) == 0 then
    logerror("TournamentServer:CalCommanderSeasonLevelByScore empty table!!!")
    return 0, 0
  end
  if not hasAttended then
    return 0, 0
  end
  local newTournamentTierTable = {}
  for k, v in pairs(TournamentTierTable) do
    if table.contains(v.SeasonID or {}, curSerial) then
      table.insert(newTournamentTierTable, v)
    end
  end
  table.sort(newTournamentTierTable, function(a, b)
    return a.MinPoint < b.MinPoint
  end)
  local rankData
  for k, v in pairs(newTournamentTierTable) do
    if score >= v.MinPoint then
      rankData = v
    else
      break
    end
  end
  if rankData then
    return rankData.ID, rankData.TierTypeID
  else
    local minRankData = newTournamentTierTable[1]
    local minorLevel = minRankData and minRankData.ID or 0
    local majorLevel = minRankData and minRankData.TierTypeID or 0
    return minorLevel, majorLevel
  end
end

-- Original source @TournamentServer.lua, lines 427-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:CalCommanderNotReceivedLevels]
TournamentServer.CalCommanderNotReceivedLevels = function(self, maxMajorLevel, rewardedLevels, majorSummaries, curSerial, hasAttended)
  loginfo("TournamentServer:CalCommanderNotReceivedLevels", "maxMajorLevel", maxMajorLevel, "curSerial", curSerial, "hasAttended", hasAttended)
  logtable(rewardedLevels, true)
  local TournamentRewardsTable = Facade.TableManager:GetTable("CommanderRewards")
  if table.nums(TournamentRewardsTable) == 0 then
    logerror("TournamentServer:CalCommanderNotReceivedLevels empty table!!!")
    return {}
  end
  if not hasAttended then
    return {}
  end
  local notReceivedLevels = {}
  for k, v in pairs(TournamentRewardsTable) do
    if v.SeasonID == curSerial and maxMajorLevel >= v.TierID and not table.contains(rewardedLevels, v.TierID) then
      local gameCount = 0
      for i, j in pairs(majorSummaries or {}) do
        if j.majorid >= v.TierID then
          gameCount = gameCount + j.total_game_cnt
        end
      end
      if gameCount >= v.RewardConditionPar then
        table.insert(notReceivedLevels, v.TierID)
      end
    end
  end
  table.sort(notReceivedLevels, function(a, b)
    return a < b
  end)
  return notReceivedLevels
end

-- Original source @TournamentServer.lua, lines 458-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:TransCommanderTitleListToMap]
TournamentServer.TransCommanderTitleListToMap = function(self, titleList, ackedTimesAsCommander)
  loginfo("TournamentServer:TransCommanderTitleListToMap", ackedTimesAsCommander)
  local commanderTitle2Count = {}
  for k, v in pairs(titleList or {}) do
    commanderTitle2Count[v.id] = v.times
  end
  commanderTitle2Count[EOutStandingContributionType.EOutStandingContributionType_Commander] = ackedTimesAsCommander or 0
  return commanderTitle2Count
end

-- Original source @TournamentServer.lua, lines 468-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GenSimpleSeasonInfo]
TournamentServer.GenSimpleSeasonInfo = function(self, seasonRankInfo)
  loginfo("TournamentServer:GenSimpleSeasonInfo")
  local simpleSeasonInfo = {}
  simpleSeasonInfo.CurSerial = seasonRankInfo.CurSerial
  simpleSeasonInfo.BeginSerial = seasonRankInfo.BeginSerial
  simpleSeasonInfo.PrevAttendedSerial = seasonRankInfo.PrevAttendedSerial
  simpleSeasonInfo.CommanderPrevAttendedSerial = seasonRankInfo.CommanderPrevAttendedSerial
  simpleSeasonInfo.StartTime = seasonRankInfo.StartTime
  simpleSeasonInfo.EndTime = seasonRankInfo.EndTime
  simpleSeasonInfo.UIStartTime = seasonRankInfo.UIStartTime
  simpleSeasonInfo.UIEndTime = seasonRankInfo.UIEndTime
  simpleSeasonInfo.NextSerialStartTime = seasonRankInfo.NextSerialStartTime
  for i = 1, seasonRankInfo.CurSerial do
    if seasonRankInfo[i] and seasonRankInfo[i].RankSummary then
      simpleSeasonInfo[i] = {}
      simpleSeasonInfo[i].RankSummary = {}
      simpleSeasonInfo[i].RankSummary.HasAttended = seasonRankInfo[i].RankSummary.HasAttended
      simpleSeasonInfo[i].RankSummary.Score = seasonRankInfo[i].RankSummary.Score
      simpleSeasonInfo[i].CommanderRankSummary = {}
      simpleSeasonInfo[i].CommanderRankSummary.HasAttended = seasonRankInfo[i].CommanderRankSummary.HasAttended
      simpleSeasonInfo[i].CommanderRankSummary.Score = seasonRankInfo[i].CommanderRankSummary.Score
    end
  end
  return simpleSeasonInfo
end

-- Original source @TournamentServer.lua, lines 496-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:FetchSimplePropInfoFromList]
TournamentServer.FetchSimplePropInfoFromList = function(self, propInfoList)
  loginfo("TournamentServer:FetchSimplePropInfoFromList")
  local simplePropInfoList = {}
  for k, v in pairs(propInfoList or {}) do
    table.insert(simplePropInfoList, {
      id = v.id,
      num = v.num
    })
  end
  return simplePropInfoList
end

-- Original source @TournamentServer.lua, lines 506-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetSeasonRankInfo]
TournamentServer.GetSeasonRankInfo = function(self, serial)
  loginfo("TournamentServer:GetSeasonRankInfo", serial)
  serial = serial or 0
  return self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary
end

-- Original source @TournamentServer.lua, lines 512-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderSeasonRankInfo]
TournamentServer.GetCommanderSeasonRankInfo = function(self, serial)
  loginfo("TournamentServer:GetCommanderSeasonRankInfo", serial)
  serial = serial or 0
  return self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary
end

-- Original source @TournamentServer.lua, lines 518-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCurSerial]
TournamentServer.GetCurSerial = function(self)
  loginfo("TournamentServer:GetCurSerial")
  return self.seasonRankInfo.CurSerial
end

-- Original source @TournamentServer.lua, lines 523-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetBeginSerial]
TournamentServer.GetBeginSerial = function(self)
  loginfo("TournamentServer:GetBeginSerial")
  return self.seasonRankInfo.BeginSerial
end

-- Original source @TournamentServer.lua, lines 528-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetPrevAttendedSerial]
TournamentServer.GetPrevAttendedSerial = function(self)
  loginfo("TournamentServer:GetPrevAttendedSerial")
  return self.seasonRankInfo.PrevAttendedSerial
end

-- Original source @TournamentServer.lua, lines 533-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderPrevAttendedSerial]
TournamentServer.GetCommanderPrevAttendedSerial = function(self)
  loginfo("TournamentServer:GetCommanderPrevAttendedSerial")
  return self.seasonRankInfo.CommanderPrevAttendedSerial
end

-- Original source @TournamentServer.lua, lines 538-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetSeasonStartTime]
TournamentServer.GetSeasonStartTime = function(self)
  loginfo("TournamentServer:GetSeasonStartTime")
  return self.seasonRankInfo.StartTime or 0
end

-- Original source @TournamentServer.lua, lines 543-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetSeasonEndTime]
TournamentServer.GetSeasonEndTime = function(self)
  loginfo("TournamentServer:GetSeasonEndTime")
  return self.seasonRankInfo.EndTime or 0
end

-- Original source @TournamentServer.lua, lines 548-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetNextSerialStartTime]
TournamentServer.GetNextSerialStartTime = function(self)
  loginfo("TournamentServer:GetNextSerialStartTime")
  return self.seasonRankInfo.NextSerialStartTime or 0
end

-- Original source @TournamentServer.lua, lines 553-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetUIStartTime]
TournamentServer.GetUIStartTime = function(self)
  loginfo("TournamentServer:GetUIStartTime")
  return self.seasonRankInfo.UIStartTime or 0
end

-- Original source @TournamentServer.lua, lines 558-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetUIEndTime]
TournamentServer.GetUIEndTime = function(self)
  loginfo("TournamentServer:GetUIEndTime")
  return self.seasonRankInfo.UIEndTime or 0
end

-- Original source @TournamentServer.lua, lines 563-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetLastSeasonRewards]
TournamentServer.GetLastSeasonRewards = function(self)
  loginfo("TournamentServer:GetLastSeasonRewards")
  return self.seasonRankInfo.LastSeasonRewards or {}
end

-- Original source @TournamentServer.lua, lines 568-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetHasAttended]
TournamentServer.GetHasAttended = function(self, serial)
  loginfo("TournamentServer:GetHasAttended", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.HasAttended
  else
    return false
  end
end

-- Original source @TournamentServer.lua, lines 578-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetMinorLevel]
TournamentServer.GetMinorLevel = function(self, serial)
  loginfo("TournamentServer:GetMinorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMinor
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 588-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetMaxMinorLevel]
TournamentServer.GetMaxMinorLevel = function(self, serial)
  loginfo("TournamentServer:GetMaxMinorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMinorMax
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 598-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetMajorLevel]
TournamentServer.GetMajorLevel = function(self, serial)
  loginfo("TournamentServer:GetMajorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMajor
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 608-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetMaxMajorLevel]
TournamentServer.GetMaxMajorLevel = function(self, serial)
  loginfo("TournamentServer:GetMaxMajorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMajorMax
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 618-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetRankScore]
TournamentServer.GetRankScore = function(self, serial)
  loginfo("TournamentServer:GetRankScore", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.Score
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 628-636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetMaxRankScore]
TournamentServer.GetMaxRankScore = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.ScoreMax
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 639-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetSeasonRankList]
TournamentServer.GetSeasonRankList = function(self, listType)
  loginfo("TournamentServer:GetSeasonRankList", listType)
  listType = listType or SeasonRankList.SOL_Friends
  return self.seasonRankList[listType] or {}
end

-- Original source @TournamentServer.lua, lines 645-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetIsRankListPunished]
TournamentServer.GetIsRankListPunished = function(self)
  loginfo("TournamentServer:GetIsRankListPunished")
  return self.seasonRankList.Punished
end

-- Original source @TournamentServer.lua, lines 650-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetRankListPunishInfo]
TournamentServer.GetRankListPunishInfo = function(self)
  loginfo("TournamentServer:GetRankListPunishInfo")
  return self.seasonRankList.PunishInfo
end

-- Original source @TournamentServer.lua, lines 655-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetNotReceivedLevels]
TournamentServer.GetNotReceivedLevels = function(self)
  loginfo("TournamentServer:GetNotReceivedLevels")
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].RankSummary and self.seasonRankInfo[0].RankSummary.LevelsNotRewarded then
    return self.seasonRankInfo[0].RankSummary.LevelsNotRewarded
  else
    return {}
  end
end

-- Original source @TournamentServer.lua, lines 664-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetReceivedLevels]
TournamentServer.GetReceivedLevels = function(self)
  loginfo("TournamentServer:GetReceivedLevels")
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].RankSummary and self.seasonRankInfo[0].RankSummary.LevelsRewarded then
    return self.seasonRankInfo[0].RankSummary.LevelsRewarded
  else
    return {}
  end
end

-- Original source @TournamentServer.lua, lines 673-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetRankEvents]
TournamentServer.GetRankEvents = function(self, serial)
  loginfo("TournamentServer:GetRankEvents", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.RankEvents
  else
    return nil
  end
end

-- Original source @TournamentServer.lua, lines 684-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetMajorSummaries]
TournamentServer.GetMajorSummaries = function(self, serial, majorLevel)
  loginfo("TournamentServer:GetMajorSummaries", "serial", serial, "majorLevel", majorLevel)
  serial = serial or 0
  if not majorLevel then
    if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
      return self.seasonRankInfo[serial].RankSummary.MajorSummaries
    else
      return nil
    end
  else
    local majorSummaries
    if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
      majorSummaries = self.seasonRankInfo[serial].RankSummary.MajorSummaries
    end
    for k, v in pairs(majorSummaries or {}) do
      if v.majorid == majorLevel then
        return v
      end
    end
    return nil
  end
end

-- Original source @TournamentServer.lua, lines 709-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderLastSeasonRewards]
TournamentServer.GetCommanderLastSeasonRewards = function(self)
  loginfo("TournamentServer:GetCommanderLastSeasonRewards")
  return self.seasonRankInfo.CommanderLastSeasonRewards or {}
end

-- Original source @TournamentServer.lua, lines 714-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderHasAttended]
TournamentServer.GetCommanderHasAttended = function(self, serial)
  loginfo("TournamentServer:GetCommanderHasAttended", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.HasAttended
  else
    return false
  end
end

-- Original source @TournamentServer.lua, lines 724-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderMinorLevel]
TournamentServer.GetCommanderMinorLevel = function(self, serial)
  loginfo("TournamentServer:GetCommanderMinorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.LevelMinor
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 734-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderMaxMinorLevel]
TournamentServer.GetCommanderMaxMinorLevel = function(self, serial)
  loginfo("TournamentServer:GetCommanderMaxMinorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.LevelMinorMax
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 744-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderMajorLevel]
TournamentServer.GetCommanderMajorLevel = function(self, serial)
  loginfo("TournamentServer:GetCommanderMajorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.LevelMajor
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 754-762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderMaxMajorLevel]
TournamentServer.GetCommanderMaxMajorLevel = function(self, serial)
  loginfo("TournamentServer:GetCommanderMaxMajorLevel", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.LevelMajorMax
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 764-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderRankScore]
TournamentServer.GetCommanderRankScore = function(self, serial)
  loginfo("TournamentServer:GetCommanderRankScore", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.Score
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 774-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderMaxRankScore]
TournamentServer.GetCommanderMaxRankScore = function(self, serial)
  loginfo("TournamentServer:GetCommanderMaxRankScore", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.ScoreMax
  else
    return 0
  end
end

-- Original source @TournamentServer.lua, lines 785-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderNotReceivedLevels]
TournamentServer.GetCommanderNotReceivedLevels = function(self)
  loginfo("TournamentServer:GetCommanderNotReceivedLevels")
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].CommanderRankSummary and self.seasonRankInfo[0].CommanderRankSummary.LevelsNotRewarded then
    return self.seasonRankInfo[0].CommanderRankSummary.LevelsNotRewarded
  else
    return {}
  end
end

-- Original source @TournamentServer.lua, lines 794-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderReceivedLevels]
TournamentServer.GetCommanderReceivedLevels = function(self)
  loginfo("TournamentServer:GetCommanderReceivedLevels")
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].CommanderRankSummary and self.seasonRankInfo[0].CommanderRankSummary.LevelsRewarded then
    return self.seasonRankInfo[0].CommanderRankSummary.LevelsRewarded
  else
    return {}
  end
end

-- Original source @TournamentServer.lua, lines 803-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderRankEvents]
TournamentServer.GetCommanderRankEvents = function(self, serial)
  loginfo("TournamentServer:GetCommanderRankEvents", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.RankEvents
  else
    return nil
  end
end

-- Original source @TournamentServer.lua, lines 814-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderMajorSummaries]
TournamentServer.GetCommanderMajorSummaries = function(self, serial, majorLevel)
  loginfo("TournamentServer:GetCommanderMajorSummaries", "serial", serial, "majorLevel", majorLevel)
  serial = serial or 0
  if not majorLevel then
    if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
      return self.seasonRankInfo[serial].CommanderRankSummary.MajorSummaries
    else
      return nil
    end
  else
    local majorSummaries
    if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
      majorSummaries = self.seasonRankInfo[serial].CommanderRankSummary.MajorSummaries
    end
    for k, v in pairs(majorSummaries or {}) do
      if v.majorid == majorLevel then
        return v
      end
    end
    return nil
  end
end

-- Original source @TournamentServer.lua, lines 839-847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderTitleCountMap]
TournamentServer.GetCommanderTitleCountMap = function(self, serial)
  loginfo("TournamentServer:GetCommanderTitleCountMap", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.Tile2CountMap
  else
    return nil
  end
end

-- Original source @TournamentServer.lua, lines 849-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderAbilityData]
TournamentServer.GetCommanderAbilityData = function(self, serial)
  loginfo("TournamentServer:GetCommanderAbilityData", serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].CommanderRankSummary then
    return self.seasonRankInfo[serial].CommanderRankSummary.AbilityData
  else
    return nil
  end
end

-- Original source @TournamentServer.lua, lines 859-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:GetCommanderAbilitiesPercentageMap]
TournamentServer.GetCommanderAbilitiesPercentageMap = function(self)
  loginfo("TournamentServer:GetCommanderAbilitiesPercentageMap")
  return self.CommanderAbilitiesPercentageMap
end

-- Original source @TournamentServer.lua, lines 864-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TournamentServer][string:SetGMAbilityPercentInfo]
TournamentServer.SetGMAbilityPercentInfo = function(self, gmAbilityPercentStr)
  loginfo("TournamentServer:SetGMAbilityPercentInfo", gmAbilityPercentStr)
  if gmAbilityPercentStr == nil then
    self.gmAbilityPercentInfo = nil
  else
    local abilityOrder = {
      RankDataType.TDM_VICTORY_UNIT_COMMAND_SCORE,
      RankDataType.TDM_VICTORY_UNIT_VEHICLE_KILL_SCORE,
      RankDataType.TDM_VICTORY_UNIT_INFANTRY_KILL_SCORE,
      RankDataType.TDM_VICTORY_UNIT_INFANTRY_RESCUE_SCORE
    }
    self.gmAbilityPercentInfo = {}
    local percentList = string.split(gmAbilityPercentStr, ",")
    local percentList1 = {}
    for k, v in pairs(percentList) do
      table.insert(percentList1, tonumber(v))
    end
    for k, v in pairs(abilityOrder) do
      self.gmAbilityPercentInfo[v] = percentList1[k] or 1
    end
  end
end

return TournamentServer
