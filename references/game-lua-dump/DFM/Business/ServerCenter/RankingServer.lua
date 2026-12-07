-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RankingServer
-- Debug sources: @RankingServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingServer = {}

-- Original source @RankingServer.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:Ctor]
RankingServer.Ctor = function(self)
  loginfo("RankingServer:Ctor")
  self:InitData()
end

-- Original source @RankingServer.lua, lines 15-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:OnInitServer]
RankingServer.OnInitServer = function(self)
  loginfo("RankingServer:OnInitServer")
  Facade.ProtoManager:AddNtfListener("CSSeasonRankScoreChangedNtf", self._OnSeasonRankScoreChangedNtf, self)
end

-- Original source @RankingServer.lua, lines 22-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:InitData]
RankingServer.InitData = function(self)
  loginfo("RankingServer:InitData")
  self.Events = {
    evtSeasonRankInfoUpdated = LuaEvent:NewIns("evtSeasonRankInfoUpdated"),
    evtRankingReddotInfoUpdate = LuaEvent:NewIns("evtRankingReddotInfoUpdate"),
    evtNewSeasonComing = LuaEvent:NewIns("evtNewSeasonComing"),
    evtSeasonMallPropsUpdated = LuaEvent:NewIns("evtSeasonMallPropsUpdated"),
    evtSeasonMallCurrencyUpdated = LuaEvent:NewIns("evtSeasonMallCurrencyUpdated")
  }
  self.seasonRankInfo = {}
  self.seasonRankList = {}
end

-- Original source @RankingServer.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:FetchServerData]
RankingServer.FetchServerData = function(self)
  loginfo("RankingServer:FetchServerData")
  self:ReqGetPeakReceiveSKURecords()
  self:ReqGetPeakAccumulateSKURecords()
end

-- Original source @RankingServer.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:OnLoadingLogin2Frontend]
RankingServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("RankingServer:OnLoadingLogin2Frontend", gameFlowType)
  self:FetchServerData()
end

-- Original source @RankingServer.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:OnLoadingGame2Frontend]
RankingServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("RankingServer:OnLoadingGame2Frontend", gameFlowType)
  self:FetchServerData()
end

-- Original source @RankingServer.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:OnDestroyServer]
RankingServer.OnDestroyServer = function(self)
  loginfo("RankingServer:OnDestroyServer")
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @RankingServer.lua, lines 60-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:_OnSeasonRankScoreChangedNtf]
RankingServer.OnSeasonRankScoreChangedNtf = function(self, ntf)
  loginfo("RankingServer:_OnSeasonRankScoreChangedNtf")
  logtable(ntf, true)
  if ntf.mode == 1 or ntf.mode == 5 then
    self:ReqSeasonRankInfo()
  end
end

-- Original source @RankingServer.lua, lines 69-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqSeasonRankInfo]
RankingServer.ReqSeasonRankInfo = function(self, serial, fCallback)
  loginfo("RankingServer:ReqSeasonRankInfo", serial)
  if self._isInPreReqNewSeasonTime then
    logerror("RankingServer:ReqSeasonRankInfo, now in pre req new season time!!!")
    return
  end
  serial = serial or 0

  local function fSeasonGetInfoRes(res)
    loginfo("RankingServer:ReqSeasonRankInfo fSeasonGetInfoRes", res.result)
    if res.result == 0 then
      self.seasonRankInfo.CurSerial = res.cur_serial
      self.seasonRankInfo.BeginSerial = res.begin_serial
      self.seasonRankInfo.PrevAttendedSerial = res.prev_serial
      self.seasonRankInfo.StartTime = res.start_time
      self.seasonRankInfo.EndTime = res.end_time
      self.seasonRankInfo.UIStartTime = res.UIStartTime
      self.seasonRankInfo.UIEndTime = res.UIEndTime
      self.seasonRankInfo.NextSerialStartTime = res.next_serial_start_time
      self.seasonRankInfo.LastSeasonRewards = self:FetchSimplePropInfoFromList(res.awards)
      self.seasonRankInfo[serial] = {}
      self.seasonRankInfo[serial].RankSummary = {}
      self.seasonRankInfo[serial].RankSummary.HasAttended = res.season_info.rank_summary.has_attended
      self.seasonRankInfo[serial].RankSummary.Score = res.season_info.rank_summary.score
      self.seasonRankInfo[serial].RankSummary.ScoreMax = res.season_info.rank_summary.score_max
      self.seasonRankInfo[serial].RankSummary.LevelsRewarded = res.season_info.rank_summary.levels_rewarded
      self.seasonRankInfo[serial].RankSummary.RankEvents = res.season_info.rank_summary.rank_events
      self.seasonRankInfo[serial].RankSummary.MajorSummaries = res.season_info.rank_summary.major_summaries
      local levelMinor, levelMajor = self:CalSeasonLevelByScore(self.seasonRankInfo[serial].RankSummary.Score, self.seasonRankInfo[serial].RankSummary.HasAttended)
      local levelMinorMax, levelMajorMax = self:CalSeasonLevelByScore(self.seasonRankInfo[serial].RankSummary.ScoreMax, self.seasonRankInfo[serial].RankSummary.HasAttended)
      self.seasonRankInfo[serial].RankSummary.LevelMinor = levelMinor
      self.seasonRankInfo[serial].RankSummary.LevelMajor = levelMajor
      self.seasonRankInfo[serial].RankSummary.LevelMinorMax = levelMinorMax
      self.seasonRankInfo[serial].RankSummary.LevelMajorMax = levelMajorMax
      self.seasonRankInfo[serial].PeakSummary = {}
      self.seasonRankInfo[serial].PeakSummary.HasAttended = res.season_info.peak_rank.has_attended
      self.seasonRankInfo[serial].PeakSummary.Score = res.season_info.peak_rank.score
      self.seasonRankInfo[serial].PeakSummary.ScoreMax = res.season_info.peak_rank.score_max
      self.seasonRankInfo[serial].PeakSummary.LevelsRewarded = res.season_info.peak_rank.levels_rewarded
      self.seasonRankInfo[serial].PeakSummary.MajorSummaries = res.season_info.peak_rank.major_summaries
      self.seasonRankInfo[serial].PeakSummary.ClaimableSku = res.season_info.peak_rank.claimable_sku
      self.seasonRankInfo[serial].PeakSummary.SkuSlots = res.season_info.peak_rank.sku_slots
      local peakLevelMinor, peakLevelMajor = self:CalPeakSeasonLevelByScore(self.seasonRankInfo[serial].PeakSummary.Score, self.seasonRankInfo[serial].PeakSummary.HasAttended)
      local peakLevelMinorMax, peakLevelMajorMax = self:CalPeakSeasonLevelByScore(self.seasonRankInfo[serial].PeakSummary.ScoreMax, self.seasonRankInfo[serial].PeakSummary.HasAttended)
      self.seasonRankInfo[serial].PeakSummary.LevelMinor = peakLevelMinor
      self.seasonRankInfo[serial].PeakSummary.LevelMajor = peakLevelMajor
      self.seasonRankInfo[serial].PeakSummary.LevelMinorMax = peakLevelMinorMax
      self.seasonRankInfo[serial].PeakSummary.LevelMajorMax = peakLevelMajorMax
      if serial == 0 or serial == self.seasonRankInfo.CurSerial then
        self.seasonRankInfo[serial].RankSummary.LevelsNotRewarded = self:CalNotReceivedLevels(levelMajorMax, self.seasonRankInfo[serial].RankSummary.LevelsRewarded, self.seasonRankInfo[serial].RankSummary.MajorSummaries, self.seasonRankInfo.CurSerial, self.seasonRankInfo[serial].RankSummary.HasAttended)
        self.seasonRankInfo[serial].PeakSummary.LevelsNotRewarded = self:CalPeakNotReceivedLevels(levelMajorMax, self.seasonRankInfo[serial].PeakSummary.LevelsRewarded, self.seasonRankInfo[serial].PeakSummary.MajorSummaries, self.seasonRankInfo.CurSerial, self.seasonRankInfo[serial].PeakSummary.HasAttended)
        self.seasonRankInfo[self.seasonRankInfo.CurSerial] = self.seasonRankInfo[serial]
        self.seasonRankInfo[0] = self.seasonRankInfo[serial]
      end
      local simpleSeasonInfo = self:GenSimpleSeasonInfo(self.seasonRankInfo)
      logtable(simpleSeasonInfo, true)
      if fCallback then
        fCallback()
      end
      self.Events.evtSeasonRankInfoUpdated:Invoke()
    end
  end

  local req = pb.CSSeasonGetInfoReq:New()
  req.serial = serial
  req.mode = MatchGameType.SOLGameType
  req:Request(fSeasonGetInfoRes, {bEnableHighFrequency = true})
end

-- Original source @RankingServer.lua, lines 141-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqSeasonRankAward]
RankingServer.ReqSeasonRankAward = function(self, levels, fCallback)
  loginfo("RankingServer:ReqSeasonRankAward")
  logtable(levels, true)

  local function fSeasonRankRecvAwardRes(res)
    loginfo("RankingServer:ReqSeasonRankAward fSeasonRankRecvAwardRes", res.result)
    if res.result == 0 and fCallback then
      fCallback()
    end
  end

  local req = pb.CSSeasonRankRecvAwardReq:New()
  req.levels = levels
  req.mode = 1
  req:Request(fSeasonRankRecvAwardRes)
end

-- Original source @RankingServer.lua, lines 160-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqPeakSeasonRankAward]
RankingServer.ReqPeakSeasonRankAward = function(self, levels, fCallback)
  loginfo("RankingServer:ReqPeakSeasonRankAward")
  logtable(levels, true)

  local function fSeasonRankRecvAwardRes(res)
    loginfo("RankingServer:ReqPeakSeasonRankAward fSeasonRankRecvAwardRes", res.result)
    if res.result == 0 and fCallback then
      fCallback()
    end
  end

  local req = pb.CSSeasonRankRecvAwardReq:New()
  req.levels = levels
  req.mode = 3
  req:Request(fSeasonRankRecvAwardRes)
end

-- Original source @RankingServer.lua, lines 182-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqReceivePeakSKU]
RankingServer.ReqReceivePeakSKU = function(self, itemId, fCallback)
  loginfo("RankingServer:ReqReceivePeakSKU", itemId)

  local function fReceivePeakSKURes(res)
    loginfo("RankingServer:ReqReceivePeakSKU fReceivePeakSKURes", res.result)
    if res.result == 0 then
      self:ReqSeasonRankInfo()
      self:ReqGetPeakReceiveSKURecords()
      if fCallback then
        fCallback(res)
      end
    end
  end

  local req = pb.CSSeasonReceivePeakSKUReq:New()
  req.item_id = itemId
  req:Request(fReceivePeakSKURes)
end

-- Original source @RankingServer.lua, lines 201-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqGetPeakReceiveSKURecords]
RankingServer.ReqGetPeakReceiveSKURecords = function(self, fCallback, pageNo, recordsList)
  pageNo = pageNo or 1
  loginfo("RankingServer:ReqGetPeakReceiveSKURecords", pageNo)

  local function fGetRecordsRes(res)
    loginfo("RankingServer:ReqGetPeakReceiveSKURecords fGetRecordsRes", res.result, "page", pageNo, "total", res.total)
    if res.result == 0 then
      recordsList = recordsList or {}
      for k, v in pairs(res.records or {}) do
        table.insert(recordsList, v)
      end
      local totalPages = math.ceil(res.total / 50)
      if totalPages > pageNo then
        self:ReqGetPeakReceiveSKURecords(fCallback, pageNo + 1, recordsList)
      else
        self.peakReceiveSKURecords = recordsList
        if fCallback then
          fCallback(recordsList)
        end
      end
    end
  end

  local req = pb.CSSeasonGetPeakReceiveSKURecordsReq:New()
  req.page = pageNo
  req.page_size = 50
  req:Request(fGetRecordsRes, {bEnableHighFrequency = true})
end

-- Original source @RankingServer.lua, lines 230-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqGetPeakAccumulateSKURecords]
RankingServer.ReqGetPeakAccumulateSKURecords = function(self, fCallback, pageNo, recordsList)
  pageNo = pageNo or 1
  loginfo("RankingServer:ReqGetPeakAccumulateSKURecords", pageNo)

  local function fGetRecordsRes(res)
    loginfo("RankingServer:ReqGetPeakAccumulateSKURecords fGetRecordsRes", res.result, "page", pageNo, "total", res.total)
    if res.result == 0 then
      recordsList = recordsList or {}
      for k, v in pairs(res.records or {}) do
        table.insert(recordsList, v)
      end
      local totalPages = math.ceil(res.total / 50)
      if totalPages > pageNo then
        self:ReqGetPeakAccumulateSKURecords(fCallback, pageNo + 1, recordsList)
      else
        self.peakAccumulateSKURecords = recordsList
        if fCallback then
          fCallback(recordsList)
        end
      end
    end
  end

  local req = pb.CSSeasonGetPeakAccumulateSKURecordsReq:New()
  req.page = pageNo
  req.page_size = 50
  req:Request(fGetRecordsRes, {bEnableHighFrequency = true})
end

-- Original source @RankingServer.lua, lines 258-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqSeasonRankList]
RankingServer.ReqSeasonRankList = function(self, listType, fCallback, pageNo, rankList)
  loginfo("RankingServer:ReqSeasonRankList", listType)
end

-- Original source @RankingServer.lua, lines 300-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqGetMallProps]
RankingServer.ReqGetMallProps = function(self, fCallback, pagNo, mallPropList)
  loginfo("RankingServer:ReqGetMallProps", pagNo)
  if self._isInPreReqNewSeasonTime then
    logerror("RankingServer:ReqGetMallProps, now in pre req new season time!!!")
    return
  end
  pagNo = pagNo or 1
  local whiteListErrorShow = {
    Err.SeasonMallNotEnabled
  }

  local function fSeasonGetMallPropsRes(res)
    loginfo("RankingServer:ReqGetMallProps, fSeasonGetMallPropsRes", "pagNo", pagNo, "result", res.result)
    if res.result == 0 then
      self.mallPropList = mallPropList or {}
      self.mallPropList.CoinNum = res.coins
      self.mallPropList.DayList = self.mallPropList.DayList or {}
      self.mallPropList.WeekList = self.mallPropList.WeekList or {}
      self.mallPropList.SeasonList = self.mallPropList.SeasonList or {}
      for k, v in pairs(res.props or {}) do
        if v.refresh_interval == 1 then
          table.insert(self.mallPropList.DayList, v)
        elseif v.refresh_interval == 2 then
          table.insert(self.mallPropList.WeekList, v)
        elseif v.refresh_interval == 3 then
          table.insert(self.mallPropList.SeasonList, v)
        end
      end
      if pagNo < res.total_pages then
        self:ReqGetMallProps(pagNo + 1, self.mallPropList)
      else
        table.sort(self.mallPropList.DayList, function(a, b)
          return a.weight < b.weight
        end)
        table.sort(self.mallPropList.WeekList, function(a, b)
          return a.weight < b.weight
        end)
        table.sort(self.mallPropList.SeasonList, function(a, b)
          return a.weight < b.weight
        end)
        if self.mallPropList.DayList[1] then
          self.mallPropList.DayList[1].isFirst = true
        end
        if self.mallPropList.WeekList[1] then
          self.mallPropList.WeekList[1].isFirst = true
        end
        if self.mallPropList.SeasonList[1] then
          self.mallPropList.SeasonList[1].isFirst = true
        end
        logtable(self.mallPropList, true)
        if fCallback then
          fCallback()
        end
        self.Events.evtSeasonMallPropsUpdated:Invoke()
        self.Events.evtSeasonMallCurrencyUpdated:Invoke()
      end
    end
  end

  local req = pb.CSSeasonGetMallPropsReq:New()
  req.mode = 1
  req.page_no = pagNo
  req.page_sz = 50
  req:Request(fSeasonGetMallPropsRes, {bEnableHighFrequency = true, whiteListErrorShow = whiteListErrorShow})
end

-- Original source @RankingServer.lua, lines 361-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:ReqBuyMallProp]
RankingServer.ReqBuyMallProp = function(self, id, num, fCallback)
  loginfo("RankingServer:ReqBuyMallProp", id, num)

  local function fBuyMallPropRes(res)
    loginfo("RankingServer:ReqBuyMallProp, fBuyMallPropRes", res.result)
    if res.result == 0 then
      self.mallPropList.CoinNum = res.left_coins
      local propData = self:GetMallPropDataById(id)
      if propData then
        propData.bought_num = res.bought_times
      end
      self.Events.evtSeasonMallCurrencyUpdated:Invoke()
      if fCallback then
        fCallback()
      end
    end
  end

  local req = pb.CSSeasonBuyMallPropsReq:New()
  req.mode = 1
  req.id = id
  req.num = num
  req:Request(fBuyMallPropRes)
end

-- Original source @RankingServer.lua, lines 384-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:BroadcastUpdateReddot]
RankingServer.BroadcastUpdateReddot = function(self)
  loginfo("RankingServer:BroadcastUpdateReddot")
  self.Events.evtRankingReddotInfoUpdate:Invoke()
end

-- Original source @RankingServer.lua, lines 389-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:BroadcastNewSeasonComing]
RankingServer.BroadcastNewSeasonComing = function(self)
  loginfo("RankingServer:BroadcastNewSeasonComing")
  self.Events.evtNewSeasonComing:Invoke()
end

-- Original source @RankingServer.lua, lines 394-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:SetIsInPreReqNewSeasonTime]
RankingServer.SetIsInPreReqNewSeasonTime = function(self, isInPreReqNewSeasonTime)
  logerror("RankingServer:SetIsInPreReqNewSeasonTime", isInPreReqNewSeasonTime)
  self._isInPreReqNewSeasonTime = isInPreReqNewSeasonTime
end

-- Original source @RankingServer.lua, lines 399-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetIsInPreReqNewSeasonTime]
RankingServer.GetIsInPreReqNewSeasonTime = function(self)
  return self._isInPreReqNewSeasonTime
end

-- Original source @RankingServer.lua, lines 403-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:CalSeasonLevelByScore]
RankingServer.CalSeasonLevelByScore = function(self, score, hasAttended)
  score = score or 0
  local RankingMinorRanksTable = Facade.TableManager:GetTable("RankingMinorRanks")
  if table.nums(RankingMinorRanksTable) == 0 then
    logerror("RankingServer:CalSeasonLevelByScore empty table!!!")
    return 0, 0
  end
  if not hasAttended then
    return 0, 0
  end
  for k, v in pairs(RankingMinorRanksTable) do
    if score >= v.MinScore and (score <= v.MaxScore or v.StarsDivided == -1) then
      return v.MinorRankID, v.MajorRankEnlisted
    end
  end
  local minRankData = RankingMinorRanksTable[1]
  return minRankData.MinorRankID, minRankData.MajorRankEnlisted
end

-- Original source @RankingServer.lua, lines 423-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:CalPeakSeasonLevelByScore]
RankingServer.CalPeakSeasonLevelByScore = function(self, score, hasAttended)
  score = score or 0
  if not hasAttended then
    return 0, 0
  end
  local PeakMinorRanksTable = Facade.TableManager:GetTable("PeakMinorRanks")
  local minorList = table.tolist(PeakMinorRanksTable or {})
  table.sort(minorList, function(a, b)
    return a.MinScore < b.MinScore
  end)
  for k, v in pairs(minorList) do
    if score >= v.MinScore and (score <= v.MaxScore or v.StarsDivided == -1) then
      return v.MinorRankID, v.MajorRankID
    end
  end
  logerror("RankingServer:CalPeakSeasonLevelByScore, score not found!!!", score, table.nums(minorList))
  local minRankData = PeakMinorRanksTable[1] or {}
  return minRankData.MinorRankID or 0, minRankData.MajorRankID or 0
end

-- Original source @RankingServer.lua, lines 446-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:CalNotReceivedLevels]
RankingServer.CalNotReceivedLevels = function(self, maxMajorLevel, rewardedLevels, majorSummaries, curSerial, hasAttended)
  logtable(rewardedLevels, true)
  logtable(majorSummaries, true)
  if not hasAttended then
    return {}
  end
  local RankingRankRewardsTable = Facade.TableManager:GetTable("RankingRankRewards")
  local RankingSeasonInfoTable = Facade.TableManager:GetTable("RankingSeasonInfo")
  local notReceivedLevels = {}
  for k, v in pairs(RankingRankRewardsTable or {}) do
    local seasonConfigRow = RankingSeasonInfoTable and RankingSeasonInfoTable[v.SeasonNo]
    if seasonConfigRow and seasonConfigRow.Index == curSerial and maxMajorLevel >= v.ConnectedMajorRank and not table.contains(rewardedLevels, v.ConnectedMajorRank) then
      local gameCount = 0
      for i, j in pairs(majorSummaries or {}) do
        if j.majorid >= v.ConnectedMajorRank then
          gameCount = gameCount + j.total_game_cnt
        end
      end
      if gameCount >= v.GamesRequired then
        table.insert(notReceivedLevels, v.ConnectedMajorRank)
      end
    end
  end
  table.sort(notReceivedLevels, function(a, b)
    return a < b
  end)
  return notReceivedLevels
end

-- Original source @RankingServer.lua, lines 474-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:CalPeakNotReceivedLevels]
RankingServer.CalPeakNotReceivedLevels = function(self, maxMajorLevel, rewardedLevels, majorSummaries, curSerial, hasAttended)
  if not hasAttended then
    return {}
  end
  local PeakRankRewardsTable = Facade.TableManager:GetTable("PeakRankRewards")
  local RankingSeasonInfoTable = Facade.TableManager:GetTable("RankingSeasonInfo")
  local curSeasonRewards = {}
  for k, v in pairs(PeakRankRewardsTable or {}) do
    local seasonConfigRow = RankingSeasonInfoTable and RankingSeasonInfoTable[v.SeasonID]
    if seasonConfigRow and seasonConfigRow.Index == curSerial then
      table.insert(curSeasonRewards, v)
    end
  end
  local notReceivedLevels = {}
  for k, v in pairs(curSeasonRewards or {}) do
    if maxMajorLevel >= v.MajorRankID and not table.contains(rewardedLevels, v.MajorRankID) then
      local gameCount = 0
      for i, j in pairs(majorSummaries or {}) do
        if j.majorid >= v.MajorRankID then
          gameCount = gameCount + j.total_game_cnt
        end
      end
      if gameCount >= v.GamesRequired then
        table.insert(notReceivedLevels, v.MajorRankID)
      end
    end
  end
  table.sort(notReceivedLevels, function(a, b)
    return a < b
  end)
  return notReceivedLevels
end

-- Original source @RankingServer.lua, lines 506-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GenSimpleSeasonInfo]
RankingServer.GenSimpleSeasonInfo = function(self, seasonRankInfo)
  local simpleSeasonInfo = {}
  simpleSeasonInfo.CurSerial = seasonRankInfo.CurSerial
  simpleSeasonInfo.BeginSerial = seasonRankInfo.BeginSerial
  simpleSeasonInfo.PrevAttendedSerial = seasonRankInfo.PrevAttendedSerial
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
      simpleSeasonInfo[i].RankSummary.ScoreMax = seasonRankInfo[i].RankSummary.ScoreMax
      simpleSeasonInfo[i].RankSummary.LevelMinor = seasonRankInfo[i].RankSummary.LevelMinor
      simpleSeasonInfo[i].RankSummary.LevelMajor = seasonRankInfo[i].RankSummary.LevelMajor
      simpleSeasonInfo[i].RankSummary.LevelMinorMax = seasonRankInfo[i].RankSummary.LevelMinorMax
      simpleSeasonInfo[i].RankSummary.LevelMajorMax = seasonRankInfo[i].RankSummary.LevelMajorMax
      simpleSeasonInfo[i].RankSummary.LevelsRewarded = seasonRankInfo[i].RankSummary.LevelsRewarded
      simpleSeasonInfo[i].RankSummary.LevelsNotRewarded = seasonRankInfo[i].RankSummary.LevelsNotRewarded
    end
    if seasonRankInfo[i] and seasonRankInfo[i].PeakSummary then
      simpleSeasonInfo[i] = simpleSeasonInfo[i] or {}
      simpleSeasonInfo[i].PeakSummary = {}
      simpleSeasonInfo[i].PeakSummary.HasAttended = seasonRankInfo[i].PeakSummary.HasAttended
      simpleSeasonInfo[i].PeakSummary.Score = seasonRankInfo[i].PeakSummary.Score
      simpleSeasonInfo[i].PeakSummary.ScoreMax = seasonRankInfo[i].PeakSummary.ScoreMax
      simpleSeasonInfo[i].PeakSummary.LevelMinor = seasonRankInfo[i].PeakSummary.LevelMinor
      simpleSeasonInfo[i].PeakSummary.LevelMajor = seasonRankInfo[i].PeakSummary.LevelMajor
      simpleSeasonInfo[i].PeakSummary.LevelMinorMax = seasonRankInfo[i].PeakSummary.LevelMinorMax
      simpleSeasonInfo[i].PeakSummary.LevelMajorMax = seasonRankInfo[i].PeakSummary.LevelMajorMax
      simpleSeasonInfo[i].PeakSummary.LevelsRewarded = seasonRankInfo[i].PeakSummary.LevelsRewarded
      simpleSeasonInfo[i].PeakSummary.LevelsNotRewarded = seasonRankInfo[i].PeakSummary.LevelsNotRewarded
      simpleSeasonInfo[i].PeakSummary.MajorSummaries = seasonRankInfo[i].PeakSummary.MajorSummaries
      simpleSeasonInfo[i].PeakSummary.ClaimableSku = seasonRankInfo[i].PeakSummary.ClaimableSku
      simpleSeasonInfo[i].PeakSummary.SkuSlots = seasonRankInfo[i].PeakSummary.SkuSlots
    end
  end
  return simpleSeasonInfo
end

-- Original source @RankingServer.lua, lines 550-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:FetchSimplePropInfoFromList]
RankingServer.FetchSimplePropInfoFromList = function(self, propInfoList)
  local simplePropInfoList = {}
  for k, v in pairs(propInfoList or {}) do
    table.insert(simplePropInfoList, {
      id = v.id,
      num = v.num
    })
  end
  return simplePropInfoList
end

-- Original source @RankingServer.lua, lines 559-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetSeasonRankInfo]
RankingServer.GetSeasonRankInfo = function(self, serial)
  serial = serial or 0
  return self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary
end

-- Original source @RankingServer.lua, lines 564-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetCurSerial]
RankingServer.GetCurSerial = function(self)
  return self.seasonRankInfo.CurSerial
end

-- Original source @RankingServer.lua, lines 568-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetBeginSerial]
RankingServer.GetBeginSerial = function(self)
  return self.seasonRankInfo.BeginSerial
end

-- Original source @RankingServer.lua, lines 572-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPrevAttendedSerial]
RankingServer.GetPrevAttendedSerial = function(self)
  return self.seasonRankInfo.PrevAttendedSerial
end

-- Original source @RankingServer.lua, lines 576-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetSeasonStartTime]
RankingServer.GetSeasonStartTime = function(self)
  return self.seasonRankInfo.StartTime or 0
end

-- Original source @RankingServer.lua, lines 580-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetSeasonEndTime]
RankingServer.GetSeasonEndTime = function(self)
  return self.seasonRankInfo.EndTime or 0
end

-- Original source @RankingServer.lua, lines 584-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetNextSerialStartTime]
RankingServer.GetNextSerialStartTime = function(self)
  return self.seasonRankInfo.NextSerialStartTime or 0
end

-- Original source @RankingServer.lua, lines 588-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetUIStartTime]
RankingServer.GetUIStartTime = function(self)
  return self.seasonRankInfo.UIStartTime or 0
end

-- Original source @RankingServer.lua, lines 592-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetUIEndTime]
RankingServer.GetUIEndTime = function(self)
  return self.seasonRankInfo.UIEndTime or 0
end

-- Original source @RankingServer.lua, lines 596-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetLastSeasonRewards]
RankingServer.GetLastSeasonRewards = function(self)
  return self.seasonRankInfo.LastSeasonRewards or {}
end

-- Original source @RankingServer.lua, lines 600-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetHasAttended]
RankingServer.GetHasAttended = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.HasAttended
  else
    return false
  end
end

-- Original source @RankingServer.lua, lines 610-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMinorLevel]
RankingServer.GetMinorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMinor
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 620-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMaxMinorLevel]
RankingServer.GetMaxMinorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMinorMax
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 630-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMajorLevel]
RankingServer.GetMajorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMajor
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 640-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMaxMajorLevel]
RankingServer.GetMaxMajorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.LevelMajorMax
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 650-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetRankScore]
RankingServer.GetRankScore = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.Score
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 660-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMaxRankScore]
RankingServer.GetMaxRankScore = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.ScoreMax
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 671-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetSeasonRankList]
RankingServer.GetSeasonRankList = function(self, listType)
  listType = listType or SeasonRankList.SOL_Friends
  return self.seasonRankList[listType] or {}
end

-- Original source @RankingServer.lua, lines 676-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetIsRankListPunished]
RankingServer.GetIsRankListPunished = function(self)
  return self.seasonRankList.Punished
end

-- Original source @RankingServer.lua, lines 680-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetRankListPunishInfo]
RankingServer.GetRankListPunishInfo = function(self)
  return self.seasonRankList.PunishInfo
end

-- Original source @RankingServer.lua, lines 684-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMallPropList]
RankingServer.GetMallPropList = function(self)
  return self.mallPropList
end

-- Original source @RankingServer.lua, lines 688-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMallPropCoins]
RankingServer.GetMallPropCoins = function(self)
  return self.mallPropList and self.mallPropList.CoinNum or 0
end

-- Original source @RankingServer.lua, lines 692-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMallPropDataById]
RankingServer.GetMallPropDataById = function(self, id)
  local allPropList = {}
  table.append(allPropList, self.mallPropList.DayList or {})
  table.append(allPropList, self.mallPropList.WeekList or {})
  table.append(allPropList, self.mallPropList.SeasonList or {})
  for k, v in pairs(allPropList) do
    if v.id == id then
      return v
    end
  end
end

-- Original source @RankingServer.lua, lines 705-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetNotReceivedLevels]
RankingServer.GetNotReceivedLevels = function(self)
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].RankSummary and self.seasonRankInfo[0].RankSummary.LevelsNotRewarded then
    return self.seasonRankInfo[0].RankSummary.LevelsNotRewarded
  else
    return {}
  end
end

-- Original source @RankingServer.lua, lines 713-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetReceivedLevels]
RankingServer.GetReceivedLevels = function(self)
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].RankSummary and self.seasonRankInfo[0].RankSummary.LevelsRewarded then
    return self.seasonRankInfo[0].RankSummary.LevelsRewarded
  else
    return {}
  end
end

-- Original source @RankingServer.lua, lines 721-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetRankEvents]
RankingServer.GetRankEvents = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].RankSummary then
    return self.seasonRankInfo[serial].RankSummary.RankEvents
  else
    return nil
  end
end

-- Original source @RankingServer.lua, lines 731-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetMajorSummaries]
RankingServer.GetMajorSummaries = function(self, serial, majorLevel)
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

-- Original source @RankingServer.lua, lines 755-758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakSeasonRankInfo]
RankingServer.GetPeakSeasonRankInfo = function(self, serial)
  serial = serial or 0
  return self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary
end

-- Original source @RankingServer.lua, lines 760-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakHasAttended]
RankingServer.GetPeakHasAttended = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
    return self.seasonRankInfo[serial].PeakSummary.HasAttended
  else
    return false
  end
end

-- Original source @RankingServer.lua, lines 769-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakMinorLevel]
RankingServer.GetPeakMinorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
    return self.seasonRankInfo[serial].PeakSummary.LevelMinor
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 778-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakMaxMinorLevel]
RankingServer.GetPeakMaxMinorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
    return self.seasonRankInfo[serial].PeakSummary.LevelMinorMax
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 787-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakMajorLevel]
RankingServer.GetPeakMajorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
    return self.seasonRankInfo[serial].PeakSummary.LevelMajor
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 796-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakMaxMajorLevel]
RankingServer.GetPeakMaxMajorLevel = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
    return self.seasonRankInfo[serial].PeakSummary.LevelMajorMax
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 805-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakRankScore]
RankingServer.GetPeakRankScore = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
    return self.seasonRankInfo[serial].PeakSummary.Score
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 814-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakMaxRankScore]
RankingServer.GetPeakMaxRankScore = function(self, serial)
  serial = serial or 0
  if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
    return self.seasonRankInfo[serial].PeakSummary.ScoreMax
  else
    return 0
  end
end

-- Original source @RankingServer.lua, lines 823-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakNotReceivedLevels]
RankingServer.GetPeakNotReceivedLevels = function(self)
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].PeakSummary and self.seasonRankInfo[0].PeakSummary.LevelsNotRewarded then
    return self.seasonRankInfo[0].PeakSummary.LevelsNotRewarded
  else
    return {}
  end
end

-- Original source @RankingServer.lua, lines 831-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakReceivedLevels]
RankingServer.GetPeakReceivedLevels = function(self)
  if self.seasonRankInfo[0] and self.seasonRankInfo[0].PeakSummary and self.seasonRankInfo[0].PeakSummary.LevelsRewarded then
    return self.seasonRankInfo[0].PeakSummary.LevelsRewarded
  else
    return {}
  end
end

-- Original source @RankingServer.lua, lines 839-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakMajorSummaries]
RankingServer.GetPeakMajorSummaries = function(self, serial, majorLevel)
  serial = serial or 0
  if not majorLevel then
    if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
      return self.seasonRankInfo[serial].PeakSummary.MajorSummaries
    else
      return nil
    end
  else
    local majorSummaries
    if self.seasonRankInfo[serial] and self.seasonRankInfo[serial].PeakSummary then
      majorSummaries = self.seasonRankInfo[serial].PeakSummary.MajorSummaries
    end
    for k, v in pairs(majorSummaries or {}) do
      if v.majorid == majorLevel then
        return v
      end
    end
    return nil
  end
end

-- Original source @RankingServer.lua, lines 863-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakReceiveSKURecords]
RankingServer.GetPeakReceiveSKURecords = function(self)
  return self.peakReceiveSKURecords
end

-- Original source @RankingServer.lua, lines 867-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:GetPeakAccumulateSKURecords]
RankingServer.GetPeakAccumulateSKURecords = function(self)
  return self.peakAccumulateSKURecords
end

-- Original source @RankingServer.lua, lines 871-880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingServer][string:IsPeakSwitcherUnlock]
RankingServer.IsPeakSwitcherUnlock = function(self)
  local peakSwitcherConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSystemPeakRank)
  if peakSwitcherConfig then
    local now = Facade.ClockManager:GetLocalTimestamp()
    if peakSwitcherConfig.bIsUnlocked and now > peakSwitcherConfig.unlock_timestamp and now < peakSwitcherConfig.lock_timestamp then
      return true
    end
  end
  return false
end

return RankingServer
