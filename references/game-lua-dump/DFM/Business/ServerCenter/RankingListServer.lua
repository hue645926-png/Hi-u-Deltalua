-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RankingListServer
-- Debug sources: @RankingListServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingListServer = {}

-- Original source @RankingListServer.lua, lines 13-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:Ctor]
RankingListServer.Ctor = function(self)
  self:OnInitData()
  self._localAdcode = 0
  self.Events = {
    evtGetRankListEnd = LuaEvent:NewIns("RankingListServer.evtGetRankListEnd"),
    evtGetRankMatchListEnd = LuaEvent:NewIns("RankingListServer.evtGetRankMatchListEnd"),
    evtRankingListRedDot = LuaEvent:NewIns("RankingListServer.evtRankingListRedDot"),
    evtRankListData = LuaEvent:NewIns("RankingListServer.evtRankListData")
  }
  self._rankingListSetting = URankingListSetting:Get(GetWorld())
  self._bIsShowRedDot = self._rankingListSetting.bIsShowRedPoint
  self._bIsStopPeriod = false
  self._selfDayInterval = 7
  self._bIsHistoryProcess = false
  self._server_time = os.time()
end

-- Original source @RankingListServer.lua, lines 31-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:OnInitData]
RankingListServer.OnInitData = function(self)
  self._RankListTbl = {
    [RankDataType.SOL_SCORE] = {},
    [RankDataType.SOL_BRINGOUT_VALUE] = {},
    [RankDataType.SOL_KILL] = {},
    [RankDataType.TDM_SCORE] = {},
    [RankDataType.TDM_KILL] = {},
    [RankDataType.TDM_CAPTURE_ZONE_POINT] = {},
    [RankDataType.TDM_RESCUE_POINT] = {},
    [RankDataType.TDM_VICTORY_UNIT_SCORE] = {},
    [RankDataType.SOL_PEAK_SCORE] = {}
  }
  self._selfRankScore = {}
  self._selfRankData = {}
  self._selfDeltaData = {}
  self._selfHistoryData = {}
  self._seasonTimeTbl = {}
  self._RankListTimerTbl = {
    [RankDataType.SOL_SCORE] = {},
    [RankDataType.SOL_BRINGOUT_VALUE] = {},
    [RankDataType.SOL_KILL] = {},
    [RankDataType.TDM_SCORE] = {},
    [RankDataType.TDM_KILL] = {},
    [RankDataType.TDM_CAPTURE_ZONE_POINT] = {},
    [RankDataType.TDM_RESCUE_POINT] = {},
    [RankDataType.TDM_VICTORY_UNIT_SCORE] = {},
    [RankDataType.SOL_PEAK_SCORE] = {}
  }
  for key, value in pairs(self._RankListTimerTbl) do
    self._RankListTbl[key][1] = {}
    self._RankListTbl[key][2] = {}
    self._RankListTimerTbl[key][1] = {}
    self._RankListTimerTbl[key][2] = {}
    self._RankListTimerTbl[key][1].CanReFresh = true
    self._RankListTimerTbl[key][2].CanReFresh = true
  end
end

-- Original source @RankingListServer.lua, lines 81-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:OnUnInstallData]
RankingListServer.OnUnInstallData = function(self)
  self._selfRankScore = {}
  self._selfRankData = {}
  self._RankListTbl = {}
  self._RankListTimerTbl = {}
  self._selfHistoryData = {}
  self._seasonTimeTbl = {}
  self._mondayTimeTbl = {}
end

-- Original source @RankingListServer.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:OnInitServer]
RankingListServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSSeasonRankScoreChangedNtf", self._OnSeasonRankScoreChangedNtf, self)
end

-- Original source @RankingListServer.lua, lines 95-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:OnDestroyServer]
RankingListServer.OnDestroyServer = function(self)
end

-- Original source @RankingListServer.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:OnLoadingLogin2Frontend]
RankingListServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @RankingListServer.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:OnLoadingGame2Frontend]
RankingListServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:OnInitData()
end

-- Original source @RankingListServer.lua, lines 110-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:OnGameFlowChangeEnter]
RankingListServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.LobbyBHD then
    self:GetSelfRankScore()
    self:GetRankArea()
    self:GetSeasonInfoData()
    self:GetHistoryData()
  elseif gameFlowType == EGameFlowStageType.Game then
    self:OnUnInstallData()
  end
end

-- Original source @RankingListServer.lua, lines 121-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_OnSeasonRankScoreChangedNtf]
RankingListServer.OnSeasonRankScoreChangedNtf = function(self, ntf)
  loginfo("RankingListServer:_OnSeasonRankScoreChangedNtf call GetSeasonInfoData")
  self:GetSeasonInfoData()
end

-- Original source @RankingListServer.lua, lines 127-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:RefreshPlayerTitle]
RankingListServer.RefreshPlayerTitle = function(self, playerId, delayCall, isPrivacy)
  isPrivacy = setdefault(isPrivacy, false)
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.player_id = playerId
  req:Request(function(res)
    if res.result == 0 and delayCall then
      delayCall(res, isPrivacy)
    end
  end, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 146-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:SetTimerEnd]
RankingListServer.SetTimerEnd = function(self, rankType, areaId)
  if areaId ~= 0 then
    if self._RankListTimerTbl[rankType][2] then
      self._RankListTimerTbl[rankType][2].Time = nil
      self._RankListTimerTbl[rankType][2].CanReFresh = true
    end
  elseif self._RankListTimerTbl[rankType][1] then
    self._RankListTimerTbl[rankType][1].Time = nil
    self._RankListTimerTbl[rankType][1].CanReFresh = true
  end
end

-- Original source @RankingListServer.lua, lines 160-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetRankListBy]
RankingListServer.GetRankListBy = function(self, rankType, areaId, noRender)
  if not self._RankListTbl[rankType] then
    logerror("RankingListServer:GetRankListBy rankType not exist", rankType, areaId)
    return
  end
  if areaId ~= 0 then
    if self._RankListTimerTbl[rankType][2] and self._RankListTimerTbl[rankType][2].areaId == areaId and not self._RankListTimerTbl[rankType][2].CanReFresh then
      self.Events.evtGetRankListEnd:Invoke(self._RankListTbl[rankType][2], rankType, areaId, noRender)
      loginfo("RankingListServer:GetRankListBy areaId havedate return")
      return
    end
    if self._RankListTbl[rankType][2] and #self._RankListTbl[rankType][2] ~= 0 then
      self._RankListTbl[rankType][2] = {}
    end
    self._RankListTimerTbl[rankType][2].Time = Timer:NewIns(5, 1)
    local timerCallback = CreateCallBack(self.SetTimerEnd, self, rankType, areaId)
    self._RankListTimerTbl[rankType][2].Time:AddListener(timerCallback)
    self._RankListTimerTbl[rankType][2].CanReFresh = false
    self._RankListTimerTbl[rankType][2].areaId = areaId
    self._RankListTimerTbl[rankType][2].Time:Start()
  else
    if self._RankListTimerTbl[rankType][1] and not self._RankListTimerTbl[rankType][1].CanReFresh then
      self.Events.evtGetRankListEnd:Invoke(self._RankListTbl[rankType][1], rankType, areaId, noRender)
      loginfo("RankingListServer:GetRankListBy havedate return")
      return
    end
    if self._RankListTbl[rankType][1] and #self._RankListTbl[rankType][1] ~= 0 then
      self._RankListTbl[rankType][1] = {}
    end
    self._RankListTimerTbl[rankType][1].Time = Timer:NewIns(5, 1)
    local timerCallback = CreateCallBack(self.SetTimerEnd, self, rankType, areaId)
    self._RankListTimerTbl[rankType][1].Time:AddListener(timerCallback)
    self._RankListTimerTbl[rankType][1].CanReFresh = false
    self._RankListTimerTbl[rankType][1].Time:Start()
  end
  self:_GetRankListByPagIndex(1, rankType, areaId, noRender)
end

-- Original source @RankingListServer.lua, lines 204-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_GetRankListByPagIndex]
RankingListServer.GetRankListByPagIndex = function(self, pagIndex, rankType, areaId, noRender)
  local function OnCSRankGetListRes(res)
    if res.result == 0 then
      if res.page_max and pagIndex <= res.page_max then
        loginfo("FriendServer:_FetchFriendSectionList", pagIndex)
        
        for i, rankInfo in ipairs(res.list) do
          if areaId ~= 0 then
            table.insert(self._RankListTbl[rankType][2], rankInfo)
          else
            table.insert(self._RankListTbl[rankType][1], rankInfo)
          end
        end
        if pagIndex == res.page_max then
          if areaId ~= 0 then
            self.Events.evtGetRankListEnd:Invoke(self._RankListTbl[rankType][2], rankType, areaId, noRender)
          else
            self.Events.evtGetRankListEnd:Invoke(self._RankListTbl[rankType][1], rankType, areaId, noRender)
          end
        else
          self:_GetRankListByPagIndex(pagIndex + 1, rankType, areaId)
        end
      else
        loginfo("RankingListServer:_GetRankListByPagIndex", pagIndex)
        if areaId ~= 0 then
          self.Events.evtGetRankListEnd:Invoke(self._RankListTbl[rankType][2], rankType, areaId, noRender)
        else
          self.Events.evtGetRankListEnd:Invoke(self._RankListTbl[rankType][1], rankType, areaId, noRender)
        end
      end
    end
  end

  local req = pb.CSRankGetListReq:New()
  req.page_num = pagIndex
  req.page_size = 100
  req.adcode = areaId
  req.rank_data_type = rankType
  req:Request(OnCSRankGetListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 245-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:SetRankPrivacy]
RankingListServer.SetRankPrivacy = function(self, isShowOnRank)
  local function OnCSRankPrivacySetRes(res)
  end

  local req = pb.CSRankPrivacySetReq:New()
  req.is_show_on_rank = isShowOnRank
  req:Request(OnCSRankPrivacySetRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 253-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetRankArea]
RankingListServer.GetRankArea = function(self, delayCall)
  local function OnCSRankZoneGetRes(res)
    if res.result == 0 then
      self._selfAdcode = res.cur_adcode
      
      self._selfNextAdcode = res.next_adcode
      if delayCall then
        delayCall(res.cur_adcode, res.next_adcode)
      end
    end
  end

  local req = pb.CSRankZoneGetReq:New()
  req:Request(OnCSRankZoneGetRes, {bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetAdcode]
RankingListServer.GetAdcode = function(self)
  return self._selfAdcode
end

-- Original source @RankingListServer.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetNextAdcode]
RankingListServer.GetNextAdcode = function(self)
  return self._selfNextAdcode
end

-- Original source @RankingListServer.lua, lines 275-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:SetRankArea]
RankingListServer.SetRankArea = function(self, adcode, delayCall)
  local function OnCSRankZoneSetRes(res)
    if res.result == 0 then
      if delayCall then
        delayCall(tonumber(self._selfAdcode) == 0)
      end
      if tonumber(self._selfAdcode) == 0 then
        self._selfAdcode = adcode
      else
        self._selfNextAdcode = adcode
      end
    end
  end

  local req = pb.CSRankZoneSetReq:New()
  req.rank_adcode = adcode
  req:Request(OnCSRankZoneSetRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 293-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSelfRankScore]
RankingListServer.GetSelfRankScore = function(self)
  local function OnCSRankPlayerAuxDataRes(res)
    if res.result == 0 then
      self._bIsStopPeriod = false
      
      for index, data in ipairs(res.rank_player_aux_data) do
        self._selfRankScore[data.rank_data_type] = data.score
        self._selfRankData = res.rank_player_aux_data
      end
    else
      self._bIsStopPeriod = true
    end
  end

  local req = pb.CSRankGetPlayerRankAuxDataReq:New()
  req.data_type = 0
  req:Request(OnCSRankPlayerAuxDataRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetIsStopPeriod]
RankingListServer.GetIsStopPeriod = function(self)
  return self._bIsStopPeriod
end

-- Original source @RankingListServer.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSelfRankData]
RankingListServer.GetSelfRankData = function(self)
  return self._selfRankData
end

-- Original source @RankingListServer.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSelfRankDataMap]
RankingListServer.GetSelfRankDataMap = function(self)
  return self._selfRankScore
end

-- Original source @RankingListServer.lua, lines 322-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetPlayerRankMatchInfo]
RankingListServer.GetPlayerRankMatchInfo = function(self, dataType)
  local function OnCSRankGetPlayerRankAuxDataDetailRes(res)
    if res.result == 0 then
      self.Events.evtGetRankMatchListEnd:Invoke(res)
    end
  end

  local req = pb.CSRankGetPlayerRankAuxDataDetailReq:New()
  req.data_type = dataType
  req:Request(OnCSRankGetPlayerRankAuxDataDetailRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 333-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:SetAreaAcode]
RankingListServer.SetAreaAcode = function(self, adcode)
  self._localAdcode = adcode
  local length = string.len(self._localAdcode)
  if length == 6 then
    self._localAdcode = string.sub(adcode, 1, 4) .. "00"
  end
end

-- Original source @RankingListServer.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetLocalAcode]
RankingListServer.GetLocalAcode = function(self)
  return self._localAdcode
end

-- Original source @RankingListServer.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetbShowRedDot]
RankingListServer.GetbShowRedDot = function(self)
  return not self._bIsShowRedDot
end

-- Original source @RankingListServer.lua, lines 349-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:SetRankingListCheck]
RankingListServer.SetRankingListCheck = function(self)
  self._rankingListSetting.bIsShowRedPoint = true
  self._rankingListSetting:SaveDataConfig()
  self.Events.evtRankingListRedDot:Invoke()
end

-- Original source @RankingListServer.lua, lines 355-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSeasonInfoData]
RankingListServer.GetSeasonInfoData = function(self)
  self._selfDeltaData = {}
  self:GetSOLSeasonInfoData()
  self:GetMPSeasonInfoData()
end

-- Original source @RankingListServer.lua, lines 361-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSOLSeasonInfoData]
RankingListServer.GetSOLSeasonInfoData = function(self)
  local function OnCSSOLSeasonGetInfoRes(res)
    if res.result == 0 then
      local season_info = res.season_info
      
      local rank_summary = season_info.rank_summary
      self._selfDeltaData[RankDataType.SOL_SCORE] = {
        rank_summary.score_delta_by_mobile,
        rank_summary.score_delta_by_pc
      }
      loginfo("RankingListServer:GetSOLSeasonInfoData", "sol_score_delta_by_mobile", self._selfDeltaData[RankDataType.SOL_SCORE][1], "sol_score_delta_by_pc", self._selfDeltaData[RankDataType.SOL_SCORE][2])
    end
  end

  local req = pb.CSSeasonGetInfoReq:New()
  req:Request(OnCSSOLSeasonGetInfoRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 376-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetMPSeasonInfoData]
RankingListServer.GetMPSeasonInfoData = function(self)
  local function OnCSMPSeasonGetInfoRes(res)
    if res.result == 0 then
      local season_info = res.season_info
      
      local mp_rank_summary = season_info.mp_rank_summary
      local commander_rank_summary = season_info.commander_summary
      self._selfDeltaData[RankDataType.TDM_SCORE] = {
        mp_rank_summary.score_delta_by_mobile,
        mp_rank_summary.score_delta_by_pc
      }
      self._selfDeltaData[RankDataType.TDM_VICTORY_UNIT_SCORE] = {
        commander_rank_summary.score_delta_by_mobile,
        commander_rank_summary.score_delta_by_pc
      }
      loginfo("RankingListServer:GetMPSeasonInfoData", "tdm_score_delta_by_mobile", self._selfDeltaData[RankDataType.TDM_SCORE][1], "tdm_score_delta_by_pc", self._selfDeltaData[RankDataType.TDM_SCORE][2], "tdm_victory_unit_score_delta_by_mobile", self._selfDeltaData[RankDataType.TDM_VICTORY_UNIT_SCORE][1], "tdm_victory_unit_score_delta_by_pc", self._selfDeltaData[RankDataType.TDM_VICTORY_UNIT_SCORE][2])
    end
  end

  local req = pb.CSSeasonGetInfoReq:New()
  req.serial = 0
  req.mode = MatchGameType.MPGameType
  req:Request(OnCSMPSeasonGetInfoRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 397-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSelfDeltaData]
RankingListServer.GetSelfDeltaData = function(self)
  return self._selfDeltaData
end

-- Original source @RankingListServer.lua, lines 401-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSeasonTimeTbl]
RankingListServer.GetSeasonTimeTbl = function(self)
  local serialNumber = Server.TournamentServer:GetCurSerial()
  if serialNumber == nil then
    logerror("RankingListServer:GetSeasonTimeTbl serialNumber is nil")
    return false
  end
  for index = 1, serialNumber do
    if IsBuildRegionCN() then
      local seasonConfig = Module.Tournament:GetSeasonConfigBySerial(index)
      table.insert(self._seasonTimeTbl, {
        StartTime = seasonConfig.StartTime,
        EndTime = seasonConfig.EndTime
      })
    elseif index ~= 1 then
      local seasonConfig = Module.Tournament:GetSeasonConfigBySerial(index)
      table.insert(self._seasonTimeTbl, {
        StartTime = seasonConfig.StartTime,
        EndTime = seasonConfig.EndTime
      })
    end
  end
  return true
end

-- Original source @RankingListServer.lua, lines 427-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetHistoryData]
RankingListServer.GetHistoryData = function(self)
  local function OnRankGetPlayerHistoricalRecordRes(res)
    if res.result == 0 then
      self._selfHistoryData = res.record_info.season_list
      
      self._server_time = res.cur_timestamp
      self._bIsHistoryProcess = false
      loginfo("RankingListServer:GetHistoryData -> GetPlayerHistoricalRecordRes success! timestamp: ", self._server_time or 0)
    end
  end

  local req = pb.CSRankGetPlayerHistoricalRecordReq:New()
  req:Request(OnRankGetPlayerHistoricalRecordRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RankingListServer.lua, lines 474-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetSelfHistoryData]
RankingListServer.GetSelfHistoryData = function(self)
  if not self._bIsHistoryProcess then
    self._bIsHistoryProcess = true
    local ret = self:GetSeasonTimeTbl()
    if not ret then
      logerror("RankingListServer:GetSelfHistoryData GetSeasonTimeTbl failed!")
      self._selfHistoryData = {}
    else
      self._selfHistoryData = self:_HistoryPreProcess(self._selfHistoryData)
    end
  end
  return self._selfHistoryData
end

-- Original source @RankingListServer.lua, lines 506-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetLastPeriodData]
RankingListServer.GetLastPeriodData = function(self)
  self._selfHistoryData = self:GetSelfHistoryData()
  local serialNumber = Server.TournamentServer:GetCurSerial()
  local curPeriod = self:CalcPeriod(serialNumber, self:GetServerTime())
  local ret = {}
  if curPeriod == 1 then
    return ret
  end
  curPeriod = curPeriod - 1
  if self._selfHistoryData ~= nil and self._selfHistoryData[1] ~= nil then
    local seasonPack = self._selfHistoryData[1]
    if seasonPack ~= nil and seasonPack.season_id == serialNumber then
      local seasonData = seasonPack.season_data
      if seasonData ~= nil and seasonData[1] ~= nil and seasonData[1].period == curPeriod then
        ret = seasonData[1].content
      end
    end
  end
  return ret
end

-- Original source @RankingListServer.lua, lines 528-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetServerTime]
RankingListServer.GetServerTime = function(self)
  if self._server_time ~= nil and self._server_time > 0 then
    return self._server_time
  else
    return os.time()
  end
end

-- Original source @RankingListServer.lua, lines 536-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_HistoryPreProcess]
RankingListServer.HistoryPreProcess = function(self, dataList)
  if dataList == nil then
    return {}
  end
  table.sort(dataList, function(a, b)
    return a.season_no > b.season_no
  end)
  local serialNumber = Server.TournamentServer:GetCurSerial()
  local records = {}
  for i, item in ipairs(dataList) do
    if i > serialNumber then
      logwarning("RankingListServer:_HistoryPreProcess season_id invalid", item.season_no, serialNumber)
      break
    end
    local season_records = {}
    season_records.season_id = item.season_no
    table.sort(item.title_list, function(a, b)
      return a.timestamp > b.timestamp
    end)
    local period_data = {}
    for key, value in pairs(item.title_list) do
      local cur_period = self:CalcPeriod(item.season_no, value.timestamp)
      local period_item = {
        titleId = value.title_id,
        adCode = value.adCode,
        ranking = value.ranking_no,
        rank_data_type = value.rank_data_type,
        region = value.region,
        cycleinfo = value.cycleinfo
      }
      local content_ref
      for _, _iter_title_list in ipairs(period_data) do
        if _iter_title_list.period == cur_period then
          content_ref = _iter_title_list.content
          break
        end
      end
      if content_ref == nil then
        content_ref = {}
        table.insert(period_data, {period = cur_period, content = content_ref})
      end
      table.insert(content_ref, period_item)
    end
    if 0 < #period_data then
      for _, every_period in ipairs(period_data) do
        table.sort(every_period.content, function(a, b)
          return self:_RegionMapping(a.region) > self:_RegionMapping(b.region)
        end)
      end
      season_records.season_data = period_data
      table.insert(records, season_records)
    end
  end
  return records
end

-- Original source @RankingListServer.lua, lines 601-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_RegionMapping]
RankingListServer.RegionMapping = function(self, regionType)
  if regionType == RankBoardRegion.REGION_ALL then
    return 4
  elseif regionType == RankBoardRegion.REGION_PREVINCE then
    return 3
  elseif regionType == RankBoardRegion.REGION_CITY then
    return 2
  elseif regionType == RankBoardRegion.REGION_COUNTY then
    return 1
  else
    return 0
  end
end

-- Original source @RankingListServer.lua, lines 616-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_ToTimestamp]
RankingListServer.ToTimestamp = function(self, str)
  if str == nil or str == "" then
    return 0
  end
  local year, month, day, hour, min, sec = str:match("(%d+)%-(%d+)%-(%d+)%s+(%d+):(%d+):(%d+)")
  return os.time({
    year = tonumber(year),
    month = tonumber(month),
    day = tonumber(day),
    hour = tonumber(hour),
    min = tonumber(min),
    sec = tonumber(sec)
  })
end

-- Original source @RankingListServer.lua, lines 631-636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_BetweenTime]
RankingListServer.BetweenTime = function(self, nowTimestamp, beginTimestamp, endTimestamp)
  if beginTimestamp <= nowTimestamp and nowTimestamp <= endTimestamp then
    return true
  end
  return false
end

-- Original source @RankingListServer.lua, lines 638-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:CalcPeriod]
RankingListServer.CalcPeriod = function(self, season_id, timestamp)
  if timestamp == nil or timestamp <= 0 then
    return 0
  end
  if self._seasonTimeTbl == nil or #self._seasonTimeTbl == 0 then
    logerror("RankingListServer:_CalcPeriod seasonTimeTbl is empty")
    return 1
  end
  if season_id < 1 or season_id > #self._seasonTimeTbl then
    logerror("RankingListServer:_CalcPeriod season_id invalid", season_id)
    return 1
  end
  local StartTime = self:_GetMonday(self._seasonTimeTbl[season_id].StartTime)
  local StartTimestamp = self:_ToTimestamp(StartTime)
  local diffDays = math.floor((timestamp - StartTimestamp) / 86400)
  local periodNum = math.floor(diffDays / self._selfDayInterval) + 1
  if periodNum < 1 then
    periodNum = 1
  end
  return periodNum
end

-- Original source @RankingListServer.lua, lines 661-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_GetMonday]
RankingListServer.GetMonday = function(self, date_str)
  local year, month, day, hour, min, sec = date_str:match("(%d+)%-(%d+)%-(%d+) (%d+):(%d+):(%d+)")
  local t = {
    year = tonumber(year),
    month = tonumber(month),
    day = tonumber(day),
    hour = tonumber(hour),
    min = tonumber(min),
    sec = tonumber(sec)
  }
  local ts = os.time(t)
  local w = tonumber(os.date("%w", ts))
  local offset
  if w == 0 then
    offset = 6
  else
    offset = w - 1
  end
  local monday_ts = ts - offset * 24 * 3600
  return os.date("%Y-%m-%d 04:00:00", monday_ts)
end

-- Original source @RankingListServer.lua, lines 690-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:_CycleInfoToTimeStr]
RankingListServer.CycleInfoToTimeStr = function(self, cycleinfo)
  if cycleinfo == nil or cycleinfo == "" then
    return 0
  end
  if not string.sub(cycleinfo, 1, 1) == "w" then
    return 0
  end
  local dateStr = string.sub(cycleinfo, 2)
  local year = string.sub(dateStr, 1, 4)
  local month = string.sub(dateStr, 5, 6)
  local day = string.sub(dateStr, 7, 8)
  return string.format("%s-%s-%s 04:00:00", year, month, day)
end

-- Original source @RankingListServer.lua, lines 710-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetRankNum]
RankingListServer.GetRankNum = function(self, rankDataType, newAdCode)
  Server.RankingListServer:GetRankListBy(rankDataType, 0, true)
  local NextAdCode = self._selfNextAdcode
  if newAdCode then
    NextAdCode = newAdCode
  end
  if not NextAdCode or NextAdCode == 0 then
    return
  end
  if string.sub(NextAdCode, -3) == "000" then
    Server.RankingListServer:GetRankListBy(rankDataType, NextAdCode, true)
  else
    Server.RankingListServer:GetRankListBy(rankDataType, tonumber(string.sub(NextAdCode, 1, 3) .. "000"), true)
    if rankDataType ~= RankDataType.TDM_VICTORY_UNIT_SCORE then
      Server.RankingListServer:GetRankListBy(rankDataType, NextAdCode, true)
    end
  end
end

-- Original source @RankingListServer.lua, lines 732-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RankingListServer][string:GetRankListByPageId]
RankingListServer.GetRankListByPageId = function(self, act_id, data_type, num, size)
  local function OnCSRankGetListRes(res)
    if res.result == 0 then
      loginfo("GetRankListByPagIndex", res.list)
      
      self.Events.evtRankListData:Invoke(res.list)
    end
  end

  local req = pb.CSRankGetListReq:New()
  req.rank_data_type = data_type or RankDataType.ACTIVITY_MP_POINT_DIFFERENCE
  req.adcode = 0
  req.page_num = num or 1
  req.page_size = size or 100
  local extraKey = pb.ExtraKey:New()
  extraKey.activity_id = act_id or 0
  req.extra_key = extraKey
  req:Request(OnCSRankGetListRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

return RankingListServer
