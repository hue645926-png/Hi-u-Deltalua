-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.EsportsServer
-- Debug sources: @EsportsServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsServer = {}

-- Original source @EsportsServer.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnLoadingFrontend2Game].<upvalue:log>
EsportsServer.OnLoadingFrontend2Game = function(...)
  loginfo("[EsportsServer] ", ...)
end

-- Original source @EsportsServer.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetWelcomeRewardList].<upvalue:logerr>
EsportsServer.GetWelcomeRewardList = function(...)
  logerror("[EsportsServer] ", ...)
end

-- Original source @EsportsServer.lua, lines 33-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_AppendHardcodedChallengeExchangeInfos].<upvalue:_MakeHardcodedChallengePropInfo>
EsportsServer.AppendHardcodedChallengeExchangeInfos = function(itemID)
  local prop = pb.PropInfo:New()
  prop.id = itemID
  prop.num = 1
  return prop
end

-- Original source @EsportsServer.lua, lines 40-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:Ctor]
EsportsServer.Ctor = function(self)
  log("Ctor")
  self.Events = {
    evtTournamentBaseInfoUpdate = LuaEvent:NewIns("EsportsServer.evtTournamentBaseInfoUpdate"),
    evtTournamentScheduleUpdate = LuaEvent:NewIns("EsportsServer.evtTournamentScheduleUpdate"),
    evtTournamentGuessUpdate = LuaEvent:NewIns("EsportsServer.evtTournamentGuessUpdate"),
    evtTournamentRewardUpdate = LuaEvent:NewIns("EsportsServer.evtTournamentRewardUpdate"),
    evtTeamSupportChanged = LuaEvent:NewIns("EsportsServer.evtTeamSupportChanged"),
    evtWatchTimeUpdate = LuaEvent:NewIns("EsportsServer.evtWatchTimeUpdate"),
    evtCurrentGuessTopicChanged = LuaEvent:NewIns("EsportsServer.evtCurrentGuessTopicChanged"),
    evtGuessStageEnteredChanged = LuaEvent:NewIns("EsportsServer.evtGuessStageEnteredChanged"),
    evtLobbyEntryEnteredChanged = LuaEvent:NewIns("EsportsServer.evtLobbyEntryEnteredChanged"),
    evtGuessTopicSeenChanged = LuaEvent:NewIns("EsportsServer.evtGuessTopicSeenChanged"),
    evtTournamentExchangeSucceed = LuaEvent:NewIns("EsportsServer.evtTournamentExchangeSucceed"),
    evtMarkedExchangePropsUpdate = LuaEvent:NewIns("EsportsServer.evtMarkedExchangePropsUpdate"),
    evtExchangeMarkedAvailableReddotUpdate = LuaEvent:NewIns("EsportsServer.evtExchangeMarkedAvailableReddotUpdate")
  }
  self.ShopTournamentBaseConfig = Facade.TableManager:GetTable("ShopTournamentBase")
  self.ShopTournamentScheduleBaseLineConfig = Facade.TableManager:GetTable("ShopTournamentScheduleBaseLine")
  self.ShopTournamentExchangeConfig = Facade.TableManager:GetTable("ShopTournamentExchange")
  self.ShopTournamentBadgeExchangeConfig = Facade.TableManager:GetTable("ShopTournamentBadgeExchange")
  self.tournamentList = nil
  self.teamInfoMap = nil
  self.officialPlayerMap = nil
  self.teamSupportNumMap = nil
  self.teamSupportValMap = nil
  self.globalTeamSupportValMap = nil
  self.teamCardLevelMap = nil
  self.currencyMap = nil
  self.baseRewardClaimMap = nil
  self.currentWeek = nil
  self.currentTournamentID = nil
  self.scheduleList = nil
  self.guessOptionMap = nil
  self.guessRecordMap = nil
  self.guessCountByTournamentMap = nil
  self.correctCountByTournamentMap = nil
  self.exchangeInfoMap = nil
  self.exchangeRecordMap = nil
  self.activeTaskInfoMap = nil
  self.activeTaskRecordMap = nil
  self.badgeExchangeInfoMap = nil
  self.badgeExchangeRecordMap = nil
  self.markedExchangePropIds = nil
  self.cardIDToTeamIDMap = nil
  self.teamStructInfoList = nil
  self.currentGuessTopicID = nil
end

-- Original source @EsportsServer.lua, lines 172-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnInitServer]
EsportsServer.OnInitServer = function(self)
  log("EsportsServer()")
  Facade.ProtoManager:AddNtfListener("CSPrepareJoinMatchNtf", self._OnCSPrepareJoinMatchNtf, self)
end

-- Original source @EsportsServer.lua, lines 178-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:FetchServerData]
EsportsServer.FetchServerData = function(self)
  log("FetchServerData")
  self:ReqShopGetTournamentBaseInfo()
  self:ReqShopGetTournamentScheduleInfo()
  self:ReqShopGetTournamentGuessInfo()
  self:ReqShopGetTournamentRewardInfo()
  self:ReqGetMarkProps()
  self:ReqShopAutoRetroReward()
end

-- Original source @EsportsServer.lua, lines 196-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_ClearAllCache]
EsportsServer.ClearAllCache = function(self)
  self.tournamentList = nil
  self.teamInfoMap = nil
  self.officialPlayerMap = nil
  self.teamSupportNumMap = nil
  self.teamSupportValMap = nil
  self.globalTeamSupportValMap = nil
  self.teamCardLevelMap = nil
  self.currencyMap = nil
  self.baseRewardClaimMap = nil
  self.currentWeek = nil
  self.currentTournamentID = nil
  self.scheduleList = nil
  self.guessOptionMap = nil
  self.guessRecordMap = nil
  self.guessCountByTournamentMap = nil
  self.correctCountByTournamentMap = nil
  self.exchangeInfoMap = nil
  self.exchangeRecordMap = nil
  self.activeTaskInfoMap = nil
  self.activeTaskRecordMap = nil
  self.badgeExchangeInfoMap = nil
  self.badgeExchangeRecordMap = nil
  self.markedExchangePropIds = nil
  self.cardIDToTeamIDMap = nil
  self.teamStructInfoList = nil
  self.currentGuessTopicID = nil
end

-- Original source @EsportsServer.lua, lines 240-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnDestroyServer]
EsportsServer.OnDestroyServer = function(self)
  log("OnDestroyServer")
  self:_ClearAllCache()
end

-- Original source @EsportsServer.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnGameFlowChangeLeave]
EsportsServer.OnGameFlowChangeLeave = function(self, gameFlowType)
  log("OnGameFlowChangeLeave - gameFlowType: ", gameFlowType)
end

-- Original source @EsportsServer.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnGameFlowChangeEnter]
EsportsServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  log("OnGameFlowChangeEnter - gameFlowType: ", gameFlowType)
end

-- Original source @EsportsServer.lua, lines 257-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnLoadingLogin2Frontend]
EsportsServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  log("OnLoadingLogin2Frontend - gameFlowType: ", gameFlowType)
  self:FetchServerData()
end

-- Original source @EsportsServer.lua, lines 262-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnLoadingGame2Frontend]
EsportsServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  log("OnLoadingGame2Frontend - gameFlowType: ", gameFlowType)
  self:FetchServerData()
end

-- Original source @EsportsServer.lua, lines 270-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnLoadingFrontend2Game]
EsportsServer.OnLoadingFrontend2Game__L270_273 = function(self, gameFlowType)
  log("OnLoadingFrontend2Game - gameFlowType: ", gameFlowType)
  self:_ClearAllCache()
end

-- Original source @EsportsServer.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:OnPostRestartSystem]
EsportsServer.OnPostRestartSystem = function(self)
  log("OnPostRestartSystem")
end

-- Original source @EsportsServer.lua, lines 281-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetWelcomeDescLocStr]
EsportsServer.GetWelcomeDescLocStr = function(self)
  if self.ShopTournamentBaseConfig and self.currentTournamentID then
    local cfg = self.ShopTournamentBaseConfig[tostring(self.currentTournamentID)]
    if cfg and cfg.TournamentInformationDes then
      return cfg.TournamentInformationDes
    end
  end
  return ""
end

-- Original source @EsportsServer.lua, lines 292-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetWelcomeRewardList]
EsportsServer.GetWelcomeRewardList__L292_306 = function(self)
  local tournamentID = self:GetCurrTournamentID()
  if not tournamentID then
    logerr("No current tournament ID")
    return {}
  end
  local tournamentInfo = self:GetTournamentInfoByID(tournamentID)
  if not tournamentInfo then
    logerr("No tournament info found for current tournament ID - tournamentID: ", tournamentID)
    return {}
  end
  return tournamentInfo.gain_items or {}
end

-- Original source @EsportsServer.lua, lines 317-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTournamentGuessStageTimes]
EsportsServer.GetTournamentGuessStageTimes = function(self, tournamentID)
  tournamentID = tournamentID or self:GetCurrTournamentID()
  local empty = {
    regularBegin = 0,
    regularEnd = 0,
    playoffBegin = 0,
    playoffEnd = 0,
    finalBegin = 0,
    finalEnd = 0
  }
  if not tournamentID then
    logerr("GetTournamentGuessStageTimes no current tournament ID")
    return empty
  end
  if not self.ShopTournamentBaseConfig then
    logerr("GetTournamentGuessStageTimes ShopTournamentBaseConfig is nil")
    return empty
  end
  local cfg = self.ShopTournamentBaseConfig[tostring(tournamentID)]
  if not cfg then
    logerr("GetTournamentGuessStageTimes no config row - tournamentID: ", tournamentID)
    return empty
  end

  local function _Parse(s)
    if type(s) ~= "string" or s == "" then
      return 0
    end
    local ok, ts = pcall(Time.ParseTime, s)
    if not ok or type(ts) ~= "number" then
      return 0
    end
    return ts
  end

  return {
    regularBegin = _Parse(cfg.EnterTime1),
    regularEnd = _Parse(cfg.EndTime1),
    playoffBegin = _Parse(cfg.EnterTime2),
    playoffEnd = _Parse(cfg.EndTime2),
    finalBegin = _Parse(cfg.EnterTime3),
    finalEnd = _Parse(cfg.EndTime3)
  }
end

-- Original source @EsportsServer.lua, lines 361-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrentStageType]
EsportsServer.GetCurrentStageType = function(self, tournamentID)
  tournamentID = tournamentID or self:GetCurrTournamentID()
  if not tournamentID then
    return nil
  end
  local stageTimes = self:GetTournamentGuessStageTimes(tournamentID)
  local now = Facade.ClockManager and Facade.ClockManager:GetLocalTimestamp() or os.time()
  if stageTimes.regularBegin > 0 and 0 < stageTimes.regularEnd and now >= stageTimes.regularBegin and now <= stageTimes.regularEnd then
    return 0
  elseif 0 < stageTimes.playoffBegin and 0 < stageTimes.playoffEnd and now >= stageTimes.playoffBegin and now <= stageTimes.playoffEnd then
    return 1
  elseif 0 < stageTimes.finalBegin and 0 < stageTimes.finalEnd and now >= stageTimes.finalBegin and now <= stageTimes.finalEnd then
    return 2
  end
  return nil
end

-- Original source @EsportsServer.lua, lines 387-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrentStageRuleLocKey]
EsportsServer.GetCurrentStageRuleLocKey = function(self, tournamentID)
  tournamentID = tournamentID or self:GetCurrTournamentID()
  if not tournamentID then
    return ""
  end
  if not self.ShopTournamentBaseConfig then
    return ""
  end
  local cfg = self.ShopTournamentBaseConfig[tostring(tournamentID)]
  if not cfg then
    return ""
  end
  local stageType = self:GetCurrentStageType(tournamentID)
  if stageType == 0 then
    return cfg.TournamentRuleDesc1 or ""
  elseif stageType == 1 then
    return cfg.TournamentRuleDesc2 or ""
  elseif stageType == 2 then
    return cfg.TournamentRuleDesc3 or ""
  end
  return ""
end

-- Original source @EsportsServer.lua, lines 411-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetMainRuleLocKey]
EsportsServer.GetMainRuleLocKey = function(self, tournamentID)
  tournamentID = tournamentID or self:GetCurrTournamentID()
  if not tournamentID then
    return ""
  end
  if not self.ShopTournamentBaseConfig then
    return ""
  end
  local cfg = self.ShopTournamentBaseConfig[tostring(tournamentID)]
  if not cfg then
    return ""
  end
  return cfg.MainRuleDesc or ""
end

-- Original source @EsportsServer.lua, lines 431-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetAllScheduleBaseLineConfig]
EsportsServer.GetAllScheduleBaseLineConfig = function(self)
  return self.ShopTournamentScheduleBaseLineConfig or {}
end

-- Original source @EsportsServer.lua, lines 438-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleBaseLineConfig]
EsportsServer.GetScheduleBaseLineConfig = function(self, scheduleID)
  if not scheduleID then
    return nil
  end
  if not self.ShopTournamentScheduleBaseLineConfig then
    return nil
  end
  return self.ShopTournamentScheduleBaseLineConfig[tostring(scheduleID)]
end

-- Original source @EsportsServer.lua, lines 448-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleNameLocText]
EsportsServer.GetScheduleNameLocText = function(self, scheduleID)
  local cfg = self:GetScheduleBaseLineConfig(scheduleID)
  if not cfg then
    return ""
  end
  local key = cfg.ScheduleName
  if not key or key == "" then
    return ""
  end
  return LocalizeTool.GetTransStr(key) or ""
end

-- Original source @EsportsServer.lua, lines 464-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleStageID]
EsportsServer.GetScheduleStageID = function(self, scheduleID)
  if not scheduleID or scheduleID == "" then
    return ""
  end
  local mNum = tostring(scheduleID):match("M(%d+)$")
  if not mNum then
    return ""
  end
  return "G" .. mNum
end

-- Original source @EsportsServer.lua, lines 471-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetYearNum]
EsportsServer.GetYearNum = function(self)
  local timestamp = Facade.ClockManager:GetServerTimestamp()
  return tonumber(os.date("%Y", timestamp))
end

-- Original source @EsportsServer.lua, lines 478-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetDaysRemain]
EsportsServer.GetDaysRemain = function(self)
  local tournamentID = self:GetCurrTournamentID()
  if not tournamentID then
    logerr("GetDaysRemain no current tournament ID")
    return 0
  end
  local tournamentInfo = self:GetTournamentInfoByID(tournamentID)
  if not tournamentInfo then
    logerr("GetDaysRemain no tournament info found - tournamentID: ", tournamentID)
    return 0
  end
  local endTime = tonumber(tournamentInfo.end_time) or 0
  if endTime <= 0 then
    return 0
  end
  local now = Facade.ClockManager:GetServerTimestamp()
  local remainSec = endTime - now
  if remainSec <= 0 then
    return 0
  end
  return math.ceil(remainSec / 86400)
end

-- Original source @EsportsServer.lua, lines 506-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrTournamentID]
EsportsServer.GetCurrTournamentID = function(self)
  return self.currentTournamentID
end

-- Original source @EsportsServer.lua, lines 510-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTournamentInfoList]
EsportsServer.GetTournamentInfoList = function(self)
  return self.tournamentList
end

-- Original source @EsportsServer.lua, lines 514-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTournamentInfoByID]
EsportsServer.GetTournamentInfoByID = function(self, id)
  return self.tournamentList and self.tournamentList[tostring(id)]
end

-- Original source @EsportsServer.lua, lines 522-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleInfoListByTournamentID]
EsportsServer.GetScheduleInfoListByTournamentID = function(self, tournamentID)
  if tournamentID == nil then
    logerr("GetScheduleInfoListByTournamentID nil tournamentID")
    return {}
  end
  local target = tostring(tournamentID)
  local result = {}
  for _, info in pairs(self.scheduleList or {}) do
    if tostring(info.tournament_id or "") == target then
      result[#result + 1] = info
    end
  end
  return result
end

-- Original source @EsportsServer.lua, lines 538-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleInfoByID]
EsportsServer.GetScheduleInfoByID = function(self, tournamentID, scheduleID)
  local scheduleList = self:GetScheduleInfoListByTournamentID(tournamentID)
  if not scheduleList then
    logerr("GetScheduleInfoByID schedule list is nil - tournamentID: ", tournamentID)
    return
  end
  for _, scheduleInfo in ipairs(scheduleList) do
    if scheduleInfo.schedule_id == scheduleID then
      return scheduleInfo
    end
  end
end

-- Original source @EsportsServer.lua, lines 552-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamInfo]
EsportsServer.GetTeamInfo = function(self, id)
  local teamList = self:GetTeamInfoList()
  for _, teamInfo in ipairs(teamList) do
    if teamInfo.id == id then
      return teamInfo
    end
  end
end

-- Original source @EsportsServer.lua, lines 561-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamStructInfo]
EsportsServer.GetTeamStructInfo = function(self, id)
  local teamStructInfoList = self:GetTeamStructInfoList()
  for _, teamStructInfo in ipairs(teamStructInfoList) do
    if teamStructInfo.info and teamStructInfo.info.team_id == id then
      return teamStructInfo
    end
  end
end

-- Original source @EsportsServer.lua, lines 570-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamStructInfoList]
EsportsServer.GetTeamStructInfoList = function(self)
  return self.teamStructInfoList
end

-- Original source @EsportsServer.lua, lines 574-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:MakeTeamStructInfoList]
EsportsServer.MakeTeamStructInfoList = function(self)
  self.teamStructInfoList = {}
  for teamID, info in pairs(self.teamInfoMap or {}) do
    local pbInfo = self.teamInfoMap and self.teamInfoMap[teamID]
    local rawLogo = pbInfo and pbInfo.team_logo or ""
    local structInfo = {
      info = pbInfo,
      logoUrl = rawLogo ~= "" and "/Resource/ReelBetting/" .. rawLogo or "",
      supportNum = self.teamSupportNumMap and self.teamSupportNumMap[teamID] or 0,
      supportVal = self.teamSupportValMap and self.teamSupportValMap[teamID] or 0,
      allSupportVal = self.globalTeamSupportValMap and self.globalTeamSupportValMap[teamID] or 0,
      cardLevel = self.teamCardLevelMap and self.teamCardLevelMap[teamID] or 0
    }
    table.insert(self.teamStructInfoList, structInfo)
  end
end

-- Original source @EsportsServer.lua, lines 595-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleInfoByIDCurrTournament]
EsportsServer.GetScheduleInfoByIDCurrTournament = function(self, scheduleID)
  local list = self:GetScheduleListCurrTournament()
  for _, scheduleInfo in ipairs(list) do
    if scheduleInfo.schedule_id == scheduleID then
      return scheduleInfo
    end
  end
end

-- Original source @EsportsServer.lua, lines 604-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleListCurrTournament]
EsportsServer.GetScheduleListCurrTournament = function(self)
  local tournamentID = self:GetCurrTournamentID()
  if not tournamentID then
    logerr("GetScheduleListCurrTournament no current tournament ID")
    return {}
  end
  local result = {}
  for id, info in pairs(self.scheduleList or {}) do
    if info.tournament_id == tournamentID then
      table.insert(result, info)
    end
  end
  return result
end

-- Original source @EsportsServer.lua, lines 624-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessOptionListCurrTournament]
EsportsServer.GetGuessOptionListCurrTournament = function(self)
  local tournamentID = self:GetCurrTournamentID()
  if not tournamentID then
    logerr("GetGuessOptionListCurrTournament no current tournament ID")
    return {}
  end
  local result = {}
  for _, info in pairs(self.guessOptionMap or {}) do
    if info.tournament_id == tournamentID then
      table.insert(result, info)
    end
  end
  return result
end

-- Original source @EsportsServer.lua, lines 644-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessRecordByOptionID]
EsportsServer.GetGuessRecordByOptionID = function(self, guessOptionID)
  if not guessOptionID then
    logerr("GetGuessRecordByOptionID invalid guessOptionID")
    return nil
  end
  if not self.guessRecordMap then
    return nil
  end
  return self.guessRecordMap[guessOptionID]
end

-- Original source @EsportsServer.lua, lines 659-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetOfficialPlayerListCurrTournament]
EsportsServer.GetOfficialPlayerListCurrTournament = function(self)
  local tournamentID = self:GetCurrTournamentID()
  if not tournamentID then
    logerr("GetOfficialPlayerListCurrTournament no current tournament ID")
    return {}
  end
  local result = {}
  for _, info in pairs(self.officialPlayerMap or {}) do
    if info.tournament_id == tournamentID then
      table.insert(result, info)
    end
  end
  return result
end

-- Original source @EsportsServer.lua, lines 679-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetOfficialPlayerInfoCurrTournament]
EsportsServer.GetOfficialPlayerInfoCurrTournament = function(self, playerID)
  if not playerID then
    logerr("GetOfficialPlayerInfoCurrTournament invalid playerID")
    return nil
  end
  local tournamentID = self:GetCurrTournamentID()
  if not tournamentID then
    logerr("GetOfficialPlayerInfoCurrTournament no current tournament ID")
    return nil
  end
  local info = self.officialPlayerMap and self.officialPlayerMap[playerID]
  if not info then
    return nil
  end
  if info.tournament_id ~= tournamentID then
    return nil
  end
  return info
end

-- Original source @EsportsServer.lua, lines 708-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_OnResShopGetTournamentBaseInfo].<upvalue:_KVListToMap>
EsportsServer.OnResShopGetTournamentBaseInfo = function(list, toNumberKey)
  local map = {}
  if type(list) ~= "table" then
    return map
  end
  for _, kv in ipairs(list) do
    local key = kv.key
    key = toNumberKey and tonumber(key) or key
    map[key] = kv.value
  end
  return map
end

-- Original source @EsportsServer.lua, lines 747-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_NotifyCurrencyChanged]
EsportsServer.NotifyCurrencyChanged = function(self)
  if rawget(Server, "CurrencyServer") and Server.CurrencyServer.Events and Server.CurrencyServer.Events.evtCurrencyNumChanged then
    Server.CurrencyServer.Events.evtCurrencyNumChanged:Invoke()
  end
end

-- Original source @EsportsServer.lua, lines 756-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_RebuildCurrencyMapFromList]
EsportsServer.RebuildCurrencyMapFromList = function(self, currencyList)
  self.currencyMap = _KVListToMap(currencyList, true)
  self:_NotifyCurrencyChanged()
end

-- Original source @EsportsServer.lua, lines 770-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_ApplyDataChangeToCurrency]
EsportsServer.ApplyDataChangeToCurrency = function(self, change)
  if type(change) ~= "table" then
    return
  end
  if change.esports_currency_applied_client then
    return
  end
  change.esports_currency_applied_client = true
  local propChanges = change.prop_changes
  if type(propChanges) ~= "table" or #propChanges == 0 then
    return
  end
  local hit = false
  self.currencyMap = self.currencyMap or {}
  for _, pc in ipairs(propChanges) do
    local prop = pc and pc.prop
    local itemId = prop and prop.id
    if itemId and _WATCHED_ESPORTS_CURRENCY_ITEM_ID[itemId] then
      local cType = pc.change_type
      local num = prop.num or 0
      local cur = self.currencyMap[itemId] or 0
      if cType == PropChangeType.Add or cType == PropChangeType.AddWithInstall or cType == PropChangeType.SendBuyMail or cType == PropChangeType.ReissueToMail or cType == PropChangeType.ConflictToMail then
        pc.esports_currency_delta_client = num
        self.currencyMap[itemId] = cur + num
        hit = true
      elseif cType == PropChangeType.Del then
        pc.esports_currency_delta_client = -num
        self.currencyMap[itemId] = math.max(0, cur - num)
        hit = true
      else
        if cType == PropChangeType.Modify or cType == PropChangeType.ModifyWithMove then
          pc.esports_currency_delta_client = num - cur
          self.currencyMap[itemId] = num
          hit = true
        else
        end
      end
    end
  end
  if hit then
    self:_NotifyCurrencyChanged()
  end
end

-- Original source @EsportsServer.lua, lines 817-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_ApplyResChangeToCurrency]
EsportsServer.ApplyResChangeToCurrency = function(self, res)
  if type(res) ~= "table" then
    return
  end
  if res.change then
    self:_ApplyDataChangeToCurrency(res.change)
  end
  if res.changes then
    self:_ApplyDataChangeToCurrency(res.changes)
  end
  if res.data_change then
    self:_ApplyDataChangeToCurrency(res.data_change)
  end
end

-- Original source @EsportsServer.lua, lines 835-839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopGetTournamentBaseInfo]
EsportsServer.ReqShopGetTournamentBaseInfo = function(self)
  local fRes = CreateCallBack(self._OnResShopGetTournamentBaseInfo, self)
  local req = pb.CSShopGetTournamentBaseInfoReq:New()
  req:Request(fRes)
end

-- Original source @EsportsServer.lua, lines 841-896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_OnResShopGetTournamentBaseInfo]
EsportsServer.OnResShopGetTournamentBaseInfo__L841_896 = function(self, res)
  if not res or res.result ~= 0 then
    logerr("ReqShopGetTournamentBaseInfo failed - result: ", res and res.result)
    return
  end
  self.tournamentList = {}
  for _, info in ipairs(res.seasons or {}) do
    if info.tournament_id then
      self.tournamentList[info.tournament_id] = info
    end
  end
  self.teamInfoMap = {}
  self.cardIDToTeamIDMap = {}
  for _, info in ipairs(res.teams or {}) do
    if info.team_id then
      self.teamInfoMap[info.team_id] = info
      local cardID = self:_ExtractCardIDFromTeamInfo(info)
      if cardID then
        self.cardIDToTeamIDMap[tostring(cardID)] = info.team_id
      end
    end
  end
  self.officialPlayerMap = {}
  for _, info in ipairs(res.official_players or {}) do
    if info.player_id then
      self.officialPlayerMap[info.player_id] = info
    end
  end
  self.teamSupportNumMap = _KVListToMap(res.team_support_num_list, false)
  self.teamSupportValMap = _KVListToMap(res.team_support_val_list, false)
  self.globalTeamSupportValMap = _KVListToMap(res.global_team_support_val_list, false)
  self.teamCardLevelMap = _KVListToMap(res.team_card_level_list, false)
  self:_RebuildCurrencyMapFromList(res.currency_list)
  self.baseRewardClaimMap = _KVListToMap(res.base_reward_claimed_list, false)
  self.currentWeek = res.current_week
  self.currentTournamentID = res.current_tournament_id
  if self.currentTournamentID then
    self:EnsureLobbyEntryReddot(self.currentTournamentID)
  end
  self:MakeTeamStructInfoList()
  self.Events.evtTournamentBaseInfoUpdate:Invoke()
end

-- Original source @EsportsServer.lua, lines 903-907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopGetTournamentScheduleInfo]
EsportsServer.ReqShopGetTournamentScheduleInfo = function(self, teamID)
  local req = pb.CSShopGetTournamentScheduleInfoReq:New()
  if teamID then
    req.team_id = tostring(teamID)
  end
  req:Request(CreateCallBack(self._OnResShopGetTournamentScheduleInfo, self))
end

-- Original source @EsportsServer.lua, lines 909-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_OnResShopGetTournamentScheduleInfo]
EsportsServer.OnResShopGetTournamentScheduleInfo = function(self, res)
  if not res or res.result ~= 0 then
    logerr("ReqShopGetTournamentScheduleInfo failed - result: ", res and res.result)
    return
  end
  self.scheduleList = {}
  for _, info in ipairs(res.schedules or {}) do
    if info.schedule_id then
      self.scheduleList[info.schedule_id] = info
    end
  end
  local lastType1ScheduleIDByTournament = {}
  local lastType1StartTimeByTournament = {}
  for scheduleID, info in pairs(self.scheduleList) do
    if info.tournament_type == 1 and info.tournament_id then
      local prevTime = lastType1StartTimeByTournament[info.tournament_id]
      if not prevTime or info.start_time and prevTime < info.start_time then
        lastType1StartTimeByTournament[info.tournament_id] = info.start_time
        lastType1ScheduleIDByTournament[info.tournament_id] = scheduleID
      end
    end
  end
  for scheduleID, info in pairs(self.scheduleList) do
    if lastType1ScheduleIDByTournament[info.tournament_id] == scheduleID then
      info.tournament_type_client = 2
    else
      info.tournament_type_client = info.tournament_type
    end
  end
  self.Events.evtTournamentScheduleUpdate:Invoke()
end

-- Original source @EsportsServer.lua, lines 951-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopGetTournamentGuessInfo]
EsportsServer.ReqShopGetTournamentGuessInfo = function(self)
  local req = pb.CSShopGetTournamentGuessInfoReq:New()
  req:Request(CreateCallBack(self._OnResShopGetTournamentGuessInfo, self))
end

-- Original source @EsportsServer.lua, lines 956-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_OnResShopGetTournamentGuessInfo]
EsportsServer.OnResShopGetTournamentGuessInfo = function(self, res)
  if not res or res.result ~= 0 then
    logerr("ReqShopGetTournamentGuessInfo failed - result: ", res and res.result)
    return
  end
  self.guessOptionMap = {}
  for _, info in ipairs(res.options or {}) do
    if info.guess_option_id then
      self.guessOptionMap[info.guess_option_id] = info
    end
  end
  self:_RebuildCurrencyMapFromList(res.currency_list)
  self.guessRecordMap = {}
  for _, rec in ipairs(res.guess_records or {}) do
    if rec.guess_option_id then
      self.guessRecordMap[rec.guess_option_id] = rec
    end
  end
  self.guessCountByTournamentMap = _KVListToMap(res.guess_count_list, false)
  self.correctCountByTournamentMap = _KVListToMap(res.correct_count_list, false)
  self.Events.evtTournamentGuessUpdate:Invoke()
end

-- Original source @EsportsServer.lua, lines 992-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopGetTournamentRewardInfo]
EsportsServer.ReqShopGetTournamentRewardInfo = function(self)
  local req = pb.CSShopGetTournamentRewardInfoReq:New()
  req:Request(CreateCallBack(self._OnResShopGetTournamentRewardInfo, self))
end

-- Original source @EsportsServer.lua, lines 997-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_OnResShopGetTournamentRewardInfo]
EsportsServer.OnResShopGetTournamentRewardInfo = function(self, res)
  if not res or res.result ~= 0 then
    logerr("ReqShopGetTournamentRewardInfo failed - result: ", res and res.result)
    return
  end
  self.exchangeInfoMap = {}
  for _, info in ipairs(res.exchange_list or {}) do
    if info.exchange_id then
      self.exchangeInfoMap[info.exchange_id] = info
    end
  end
  self.exchangeRecordMap = {}
  for _, rec in ipairs(res.exchange_records or {}) do
    if rec.exchange_id then
      self.exchangeRecordMap[rec.exchange_id] = rec
    end
  end
  self.activeTaskInfoMap = {}
  for _, info in ipairs(res.active_task_list or {}) do
    if info.exchange_id then
      self.activeTaskInfoMap[info.exchange_id] = info
    end
  end
  self.activeTaskRecordMap = {}
  for _, rec in ipairs(res.active_task_records or {}) do
    if rec.exchange_id then
      self.activeTaskRecordMap[rec.exchange_id] = rec
    end
  end
  self.badgeExchangeInfoMap = {}
  for _, info in ipairs(res.badge_exchange_list or {}) do
    if info.exchange_id then
      self.badgeExchangeInfoMap[info.exchange_id] = info
    end
  end
  self.badgeExchangeRecordMap = {}
  for _, rec in ipairs(res.badge_exchange_records or {}) do
    if rec.exchange_id then
      self.badgeExchangeRecordMap[rec.exchange_id] = rec
    end
  end
  self:_AppendHardcodedChallengeExchangeInfos()
  self:EnsureAllExchangeMarkedAvailableReddots()
  self.Events.evtTournamentRewardUpdate:Invoke()
end

-- Original source @EsportsServer.lua, lines 1036-1053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_AppendHardcodedChallengeExchangeInfos]
EsportsServer.AppendHardcodedChallengeExchangeInfos__L1036_1053 = function(self)
  self.exchangeInfoMap = self.exchangeInfoMap or {}
  for _, config in ipairs(HARDCODED_CHALLENGE_EXCHANGE_INFOS) do
    local info = pb.TournamentExchangeInfo:New()
    info.exchange_id = config.exchangeID
    info.sort_id = config.sortID
    info.begin_time = HARDCODED_CHALLENGE_BEGIN_TIME
    info.end_time = HARDCODED_CHALLENGE_END_TIME
    info.limit_type = 0
    info.limit_num = 1
    info.cost_items = {}
    info.gain_items = {
      _MakeHardcodedChallengePropInfo(config.itemID)
    }
    info.gain_type = HARDCODED_CHALLENGE_GAIN_TYPE
    self.exchangeInfoMap[info.exchange_id] = info
  end
end

-- Original source @EsportsServer.lua, lines 1058-1078.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopTournamentGuess]
EsportsServer.ReqShopTournamentGuess = function(self, guessOptionID, guessContent, betAmount, winAmount, fCb)
  local req = pb.CSShopTournamentGuessReq:New()
  req.guess_option_id = guessOptionID
  req.guess_content = tostring(guessContent or "")
  req.bet_amount = betAmount or 0
  req.win_amount = winAmount or 0
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqShopTournamentGuess failed - result: ", res and res.result, " bet_ratio: ", res and res.bet_ratio)
      if fCb then
        fCb(false, res)
      end
      self:ReqShopGetTournamentGuessInfo()
      return
    end
    self:_RebuildCurrencyMapFromList(res.currency_list)
    if fCb then
      fCb(true, res)
    end
    self:ReqShopGetTournamentGuessInfo()
  end, {bShowErrTip = false})
end

-- Original source @EsportsServer.lua, lines 1083-1099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopClaimTournamentGuessReward]
EsportsServer.ReqShopClaimTournamentGuessReward = function(self, guessOptionID, fCb)
  local req = pb.CSShopClaimTournamentGuessRewardReq:New()
  req.guess_option_id = guessOptionID
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqShopClaimTournamentGuessReward failed - result: ", res and res.result)
      if fCb then
        fCb(false, res)
      end
      return
    end
    self:_ApplyResChangeToCurrency(res)
    local rec = self.guessRecordMap and self.guessRecordMap[guessOptionID]
    if rec then
      rec.claimed = true
    end
    self.Events.evtTournamentGuessUpdate:Invoke()
    if fCb then
      fCb(true, res)
    end
  end)
end

-- Original source @EsportsServer.lua, lines 1104-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopBuyTournamentExchange]
EsportsServer.ReqShopBuyTournamentExchange = function(self, exchangeID, num, fCb)
  local req = pb.CSShopBuyTournamentExchangeReq:New()
  req.exchange_id = exchangeID
  req.num = num or 1
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqShopBuyTournamentExchange failed - result: ", res and res.result)
      if fCb then
        fCb(false, res)
      end
      return
    end
    self:_ApplyResChangeToCurrency(res)
    self:ReqShopGetTournamentRewardInfo()
    self.Events.evtTournamentExchangeSucceed:Invoke(exchangeID, req.num, res)
    if fCb then
      fCb(true, res)
    end
  end, {
    bShowErrTip = true,
    whiteListErrorShow = {
      Err.ShopTournamentGuessCoinNotEnough
    }
  })
end

-- Original source @EsportsServer.lua, lines 1140-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopBuyTournamentActiveTask]
EsportsServer.ReqShopBuyTournamentActiveTask = function(self, items, fCb)
  if type(items) ~= "table" or #items == 0 then
    logerr("ReqShopBuyTournamentActiveTask invalid items")
    if fCb then
      fCb(false, nil)
    end
    return
  end
  local req = pb.CSShopBuyTournamentActiveTaskReq:New()
  req.items = {}
  for _, item in ipairs(items) do
    if item and item.exchangeID then
      local pbItem = pb.TournamentActiveTaskItem:New()
      pbItem.exchange_id = item.exchangeID
      pbItem.num = item.num or 1
      table.insert(req.items, pbItem)
    end
  end
  if #req.items == 0 then
    logerr("ReqShopBuyTournamentActiveTask all items invalid")
    if fCb then
      fCb(false, nil)
    end
    return
  end
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqShopBuyTournamentActiveTask failed - result: ", res and res.result)
      if fCb then
        fCb(false, res)
      end
      return
    end
    self:_ApplyResChangeToCurrency(res)
    self:ReqShopGetTournamentRewardInfo()
    if fCb then
      fCb(true, res)
    end
  end)
end

-- Original source @EsportsServer.lua, lines 1178-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopBuyTournamentActiveTaskOne]
EsportsServer.ReqShopBuyTournamentActiveTaskOne = function(self, exchangeID, num, fCb)
  self:ReqShopBuyTournamentActiveTask({
    {
      exchangeID = exchangeID,
      num = num or 1
    }
  }, fCb)
end

-- Original source @EsportsServer.lua, lines 1185-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopSupportTournamentTeam]
EsportsServer.ReqShopSupportTournamentTeam = function(self, teamID, supportNum, fCb)
  local req = pb.CSShopSupportTournamentTeamReq:New()
  req.team_id = tostring(teamID)
  req.support_num = supportNum or 1
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqShopSupportTournamentTeam failed - result: ", res and res.result)
      if fCb then
        fCb(false, res)
      end
      return
    end
    self:_ApplyResChangeToCurrency(res)
    self.teamSupportNumMap = self.teamSupportNumMap or {}
    self.teamSupportValMap = self.teamSupportValMap or {}
    self.teamSupportNumMap[tostring(teamID)] = res.support_num
    self.teamSupportValMap[tostring(teamID)] = res.support_val
    self.globalTeamSupportValMap[tostring(teamID)] = res.global_support_val
    self.Events.evtTeamSupportChanged:Invoke(teamID)
    self.Events.evtTournamentBaseInfoUpdate:Invoke()
    if fCb then
      fCb(true, res)
    end
  end)
end

-- Original source @EsportsServer.lua, lines 1213-1229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopClaimTournamentBaseReward]
EsportsServer.ReqShopClaimTournamentBaseReward = function(self, tournamentID, fCb)
  local req = pb.CSShopClaimTournamentBaseRewardReq:New()
  req.tournament_id = tostring(tournamentID)
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqShopClaimTournamentBaseReward failed - result: ", res and res.result)
      if fCb then
        fCb(false, res)
      end
      return
    end
    self:_ApplyResChangeToCurrency(res)
    self.baseRewardClaimMap = self.baseRewardClaimMap or {}
    self.baseRewardClaimMap[tostring(tournamentID)] = os.time()
    self.Events.evtTournamentBaseInfoUpdate:Invoke()
    if fCb then
      fCb(true, res)
    end
  end)
end

-- Original source @EsportsServer.lua, lines 1236-1249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopTournamentWatchAction]
EsportsServer.ReqShopTournamentWatchAction = function(self, scheduleID, action, fCb)
  local req = pb.CSShopTournamentWatchActionReq:New()
  req.schedule_id = scheduleID or ""
  req.action = action or 0
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqShopTournamentWatchAction failed - result: ", res and res.result)
      if fCb then
        fCb(false, res)
      end
      return
    end
    self.Events.evtWatchTimeUpdate:Invoke(scheduleID, res.watch_time)
    if fCb then
      fCb(true, res)
    end
  end)
end

-- Original source @EsportsServer.lua, lines 1254-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqShopAutoRetroReward]
EsportsServer.ReqShopAutoRetroReward = function(self)
  local req = pb.CSShopAutoRetroRewardReq:New()
  req:Request()
end

-- Original source @EsportsServer.lua, lines 1266-1269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamSupportNum]
EsportsServer.GetTeamSupportNum = function(self, teamID)
  if not teamID or not self.teamSupportNumMap then
    return 0
  end
  return self.teamSupportNumMap[tostring(teamID)] or 0
end

-- Original source @EsportsServer.lua, lines 1272-1275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamSupportVal]
EsportsServer.GetTeamSupportVal = function(self, teamID)
  if not teamID or not self.teamSupportValMap then
    return 0
  end
  return self.teamSupportValMap[tostring(teamID)] or 0
end

-- Original source @EsportsServer.lua, lines 1280-1283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGlobalTeamSupportVal]
EsportsServer.GetGlobalTeamSupportVal = function(self, teamID)
  if not teamID or not self.globalTeamSupportValMap then
    return 0
  end
  return self.globalTeamSupportValMap[tostring(teamID)] or 0
end

-- Original source @EsportsServer.lua, lines 1295-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamCardLevel]
EsportsServer.GetTeamCardLevel = function(self, teamID)
  if not teamID then
    return 1
  end
  if self.teamCardLevelMap then
    local raw = self.teamCardLevelMap[tostring(teamID)]
    if raw and 0 < raw then
      return raw
    end
  end
  return 1
end

-- Original source @EsportsServer.lua, lines 1307-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamCardInfo]
EsportsServer.GetTeamCardInfo = function(self, teamID)
  if not teamID then
    return nil
  end
  local teamInfo = self:GetServerTeamInfo(teamID)
  if not teamInfo then
    return nil
  end
  local maxSuportNum = teamInfo.max_support_num or 0
  local upgradeCounts = teamInfo.upgrade_count or {}
  local supportVal = self:GetTeamSupportVal(teamID)
  local allSupportVal = self:GetGlobalTeamSupportVal(teamID)
  local level = self:GetTeamCardLevel(teamID)
  local maxLevel = #upgradeCounts + 1
  local isMax = level >= maxLevel
  return {
    level = level,
    supportVal = supportVal,
    allSupportVal = allSupportVal,
    maxLevel = maxLevel,
    isMax = isMax,
    upgradeCounts = upgradeCounts,
    nextLevelThreshold = upgradeCounts[level] or math.huge
  }
end

-- Original source @EsportsServer.lua, lines 1333-1337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCardIDByTeamID]
EsportsServer.GetCardIDByTeamID = function(self, teamID)
  local teamInfo = self:GetServerTeamInfo(teamID)
  if not teamInfo then
    return nil
  end
  return self:_ExtractCardIDFromTeamInfo(teamInfo)
end

-- Original source @EsportsServer.lua, lines 1342-1345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamIDByCardID]
EsportsServer.GetTeamIDByCardID = function(self, cardID)
  if not cardID or not self.cardIDToTeamIDMap then
    return nil
  end
  return self.cardIDToTeamIDMap[tostring(cardID)]
end

-- Original source @EsportsServer.lua, lines 1350-1363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetTeamCardInfoByCardID]
EsportsServer.GetTeamCardInfoByCardID = function(self, cardID)
  local teamID = self:GetTeamIDByCardID(cardID)
  if not teamID then
    return nil
  end
  return self:GetTeamCardInfo(teamID)
end

-- Original source @EsportsServer.lua, lines 1366-1378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_CalcCardLevelByUpgradeCounts]
EsportsServer.CalcCardLevelByUpgradeCounts = function(self, upgradeCounts, supportVal)
  supportVal = tonumber(supportVal) or 0
  local level = 1
  for i = 1, #(upgradeCounts or {}) do
    local threshold = tonumber(upgradeCounts[i]) or math.huge
    if supportVal >= threshold then
      level = i + 1
    else
      break
    end
  end
  return level
end

-- Original source @EsportsServer.lua, lines 1382-1395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_ExtractCardIDFromTeamInfo]
EsportsServer.ExtractCardIDFromTeamInfo = function(self, teamInfo)
  if not teamInfo or not teamInfo.support_first_gain_item then
    return nil
  end
  for _, prop in ipairs(teamInfo.support_first_gain_item) do
    local itemID = prop and tonumber(prop.id)
    if itemID and 0 < itemID then
      local mainType = ItemHelperTool.GetMainTypeById(itemID)
      local subType = ItemHelperTool.GetSubTypeById(itemID)
      if mainType == EItemType.HeroAccessory and subType == EHeroAccessroy.Card then
        return itemID
      end
    end
  end
  return nil
end

-- Original source @EsportsServer.lua, lines 1402-1405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrencyNumByItemId]
EsportsServer.GetCurrencyNumByItemId = function(self, itemId)
  if not itemId or not self.currencyMap then
    return 0
  end
  return self.currencyMap[itemId] or self.currencyMap[tostring(itemId)] or 0
end

-- Original source @EsportsServer.lua, lines 1410-1412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrencyNumByClientId]
EsportsServer.GetCurrencyNumByClientId = function(self, currencyClientID)
  return self:GetCurrencyNumByItemId(_ESPORTS_CLIENT_ID_TO_ITEM_ID[currencyClientID])
end

-- Original source @EsportsServer.lua, lines 1416-1423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrencyNum]
EsportsServer.GetCurrencyNum = function(self, currencyID)
  if not currencyID then
    return 0
  end
  local mapped = _ESPORTS_CLIENT_ID_TO_ITEM_ID[currencyID]
  if mapped then
    return self:GetCurrencyNumByItemId(mapped)
  end
  return self:GetCurrencyNumByItemId(currencyID)
end

-- Original source @EsportsServer.lua, lines 1425-1427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsEsportsCurrency]
EsportsServer.IsEsportsCurrency = function(self, itemId)
  return _WATCHED_ESPORTS_CURRENCY_ITEM_ID[itemId] and true or false
end

-- Original source @EsportsServer.lua, lines 1430-1434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsBaseRewardClaimed]
EsportsServer.IsBaseRewardClaimed = function(self, tournamentID)
  if not tournamentID or not self.baseRewardClaimMap then
    return false
  end
  local t = self.baseRewardClaimMap[tostring(tournamentID)] or self.baseRewardClaimMap[tournamentID]
  return 0 < (t or 0)
end

-- Original source @EsportsServer.lua, lines 1442-1444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrentWeek]
EsportsServer.GetCurrentWeek = function(self)
  return self.currentWeek or 0
end

-- Original source @EsportsServer.lua, lines 1452-1455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrentScheduleStageType]
EsportsServer.GetCurrentScheduleStageType = function(self)
  return 0
end

-- Original source @EsportsServer.lua, lines 1458-1461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetServerTeamInfo]
EsportsServer.GetServerTeamInfo = function(self, teamID)
  if not teamID or not self.teamInfoMap then
    return nil
  end
  return self.teamInfoMap[tostring(teamID)]
end

-- Original source @EsportsServer.lua, lines 1465-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetAllServerTeamInfo]
EsportsServer.GetAllServerTeamInfo = function(self)
  return self.teamInfoMap or {}
end

-- Original source @EsportsServer.lua, lines 1470-1473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetOfficialPlayerInfo]
EsportsServer.GetOfficialPlayerInfo = function(self, playerID)
  if not playerID or not self.officialPlayerMap then
    return nil
  end
  return self.officialPlayerMap[tostring(playerID)]
end

-- Original source @EsportsServer.lua, lines 1477-1501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetScheduleMap]
EsportsServer.GetScheduleMap = function(self, isSortedList)
  local allScheduleMap = self.scheduleList or {}
  local result = {}
  for k, info in pairs(allScheduleMap) do
    if info.schedule_status ~= 2 then
      result[k] = info
    end
  end
  if isSortedList then
    local list = {}
    for _, info in pairs(result) do
      table.insert(list, info)
    end
    table.sort(list, function(a, b)
      local statusA = a.schedule_status == 4 and 1 or 0
      local statusB = b.schedule_status == 4 and 1 or 0
      if statusA ~= statusB then
        return statusA < statusB
      end
      return (a.start_time or 0) < (b.start_time or 0)
    end)
    result = list
  end
  return result
end

-- Original source @EsportsServer.lua, lines 1504-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessOptionInfo]
EsportsServer.GetGuessOptionInfo = function(self, guessOptionID)
  if not guessOptionID or not self.guessOptionMap then
    return nil
  end
  return self.guessOptionMap[guessOptionID]
end

-- Original source @EsportsServer.lua, lines 1510-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetAllGuessOptionInfo]
EsportsServer.GetAllGuessOptionInfo = function(self)
  return self.guessOptionMap or {}
end

-- Original source @EsportsServer.lua, lines 1517-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessCountByTournament]
EsportsServer.GetGuessCountByTournament = function(self, tournamentID)
  if not tournamentID or not self.guessCountByTournamentMap then
    return 0
  end
  return self.guessCountByTournamentMap[tostring(tournamentID)] or 0
end

-- Original source @EsportsServer.lua, lines 1521-1524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCorrectCountByTournament]
EsportsServer.GetCorrectCountByTournament = function(self, tournamentID)
  if not tournamentID or not self.correctCountByTournamentMap then
    return 0
  end
  return self.correctCountByTournamentMap[tostring(tournamentID)] or 0
end

-- Original source @EsportsServer.lua, lines 1527-1530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessRecord]
EsportsServer.GetGuessRecord = function(self, guessOptionID)
  if not guessOptionID or not self.guessRecordMap then
    return nil
  end
  return self.guessRecordMap[guessOptionID]
end

-- Original source @EsportsServer.lua, lines 1533-1535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetAllGuessRecord]
EsportsServer.GetAllGuessRecord = function(self)
  return self.guessRecordMap or {}
end

-- Original source @EsportsServer.lua, lines 1540-1550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessBetRatioMap]
EsportsServer.GetGuessBetRatioMap = function(self, guessOptionID)
  local info = self:GetGuessOptionInfo(guessOptionID)
  if not info or not info.bet_ratio_list then
    return {}
  end
  local map = {}
  for _, kv in ipairs(info.bet_ratio_list) do
    if kv.key ~= nil then
      map[tostring(kv.key)] = tonumber(kv.value) or 0
    end
  end
  return map
end

-- Original source @EsportsServer.lua, lines 1555-1565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessGlobalSupportMap]
EsportsServer.GetGuessGlobalSupportMap = function(self, guessOptionID)
  local info = self:GetGuessOptionInfo(guessOptionID)
  if not info or not info.global_support_list then
    return {}
  end
  local map = {}
  for _, kv in ipairs(info.global_support_list) do
    if kv.key ~= nil then
      map[tostring(kv.key)] = tonumber(kv.value) or 0
    end
  end
  return map
end

-- Original source @EsportsServer.lua, lines 1568-1573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsGuessSettled]
EsportsServer.IsGuessSettled = function(self, guessOptionID)
  local info = self:GetGuessOptionInfo(guessOptionID)
  if not info then
    return false
  end
  local s = info.settle_result
  return s ~= nil and s ~= "" and s ~= "0"
end

-- Original source @EsportsServer.lua, lines 1576-1579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessMaxBetInputCount]
EsportsServer.GetGuessMaxBetInputCount = function(self, guessOptionID)
  local info = self:GetGuessOptionInfo(guessOptionID)
  return info and (tonumber(info.max_bet_input_count) or 0) or 0
end

-- Original source @EsportsServer.lua, lines 1582-1586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsGuessRewardClaimable]
EsportsServer.IsGuessRewardClaimable = function(self, guessOptionID)
  local rec = self:GetGuessRecord(guessOptionID)
  if not rec then
    return false
  end
  return rec.status == 1 and not rec.claimed
end

-- Original source @EsportsServer.lua, lines 1589-1591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetExchangeInfo]
EsportsServer.GetExchangeInfo = function(self, exchangeID)
  return self.exchangeInfoMap and self.exchangeInfoMap[exchangeID]
end

-- Original source @EsportsServer.lua, lines 1592-1594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetExchangeRecord]
EsportsServer.GetExchangeRecord = function(self, exchangeID)
  return self.exchangeRecordMap and self.exchangeRecordMap[exchangeID]
end

-- Original source @EsportsServer.lua, lines 1609-1631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:ReqGetMarkProps]
EsportsServer.ReqGetMarkProps = function(self, fCb)
  local req = pb.CSPlayerInfoGetMarkPropsReq:New()
  req:Request(function(res)
    if not res or res.result ~= 0 then
      logerr("ReqGetMarkProps failed - result: ", res and res.result)
      if fCb then
        fCb(false, res)
      end
      return
    end
    local idSet = {}
    for _, mp in ipairs(res.marked_props or {}) do
      if mp and mp.situation_id == ESPORTS_EXCHANGE_MARK_SITUATION_ID and mp.prop and mp.prop.id then
        idSet[tonumber(mp.prop.id) or mp.prop.id] = true
      end
    end
    self.markedExchangePropIds = idSet
    self:EnsureAllExchangeMarkedAvailableReddots()
    self:_InvokeExchangeMarkedAvailableReddotUpdate()
    self.Events.evtMarkedExchangePropsUpdate:Invoke()
    if fCb then
      fCb(true, res)
    end
  end)
end

-- Original source @EsportsServer.lua, lines 1637-1642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsExchangePropMarked]
EsportsServer.IsExchangePropMarked = function(self, propId)
  if not self.markedExchangePropIds or propId == nil then
    return false
  end
  return self.markedExchangePropIds[tonumber(propId) or propId] == true or self.markedExchangePropIds[tostring(propId)] == true
end

-- Original source @EsportsServer.lua, lines 1648-1661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:SetExchangePropMarkedLocal]
EsportsServer.SetExchangePropMarkedLocal = function(self, propId, bMarked)
  if propId == nil then
    return
  end
  self.markedExchangePropIds = self.markedExchangePropIds or {}
  local key = tonumber(propId) or propId
  if bMarked then
    self.markedExchangePropIds[key] = true
  else
    self.markedExchangePropIds[key] = nil
    self.markedExchangePropIds[tostring(propId)] = nil
  end
  self:EnsureAllExchangeMarkedAvailableReddots()
  self:_InvokeExchangeMarkedAvailableReddotUpdate()
end

-- Original source @EsportsServer.lua, lines 1664-1676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetAllExchangeInfoSorted]
EsportsServer.GetAllExchangeInfoSorted = function(self)
  local list = {}
  for _, info in pairs(self.exchangeInfoMap or {}) do
    list[#list + 1] = info
  end
  table.sort(list, function(a, b)
    local sa = tonumber(a.sort_id) or math.huge
    local sb = tonumber(b.sort_id) or math.huge
    if sa ~= sb then
      return sa < sb
    end
    return (tonumber(a.exchange_id) or 0) < (tonumber(b.exchange_id) or 0)
  end)
  return list
end

-- Original source @EsportsServer.lua, lines 1679-1687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetExchangeRemainLimitNum]
EsportsServer.GetExchangeRemainLimitNum = function(self, exchangeID)
  local info = self:GetExchangeInfo(exchangeID)
  if not info then
    return 0
  end
  local limit = tonumber(info.limit_num) or 0
  if limit <= 0 then
    return math.huge
  end
  local record = self:GetExchangeRecord(exchangeID)
  local used = record and tonumber(record.num) or 0
  return math.max(0, limit - used)
end

-- Original source @EsportsServer.lua, lines 1689-1696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetExchangeCategory]
EsportsServer.GetExchangeCategory = function(self, exchangeID)
  if exchangeID == nil then
    return 1
  end
  local proto = self.ShopTournamentExchangeConfig and (self.ShopTournamentExchangeConfig[tostring(exchangeID)] or self.ShopTournamentExchangeConfig[exchangeID]) or nil
  return tonumber(proto and proto.CateoryType) or 1
end

-- Original source @EsportsServer.lua, lines 1698-1714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_GetExchangeCostOwnedNum]
EsportsServer.GetExchangeCostOwnedNum = function(self, itemId)
  if itemId == nil then
    return 0
  end
  local key = tonumber(itemId) or itemId
  if _WATCHED_ESPORTS_CURRENCY_ITEM_ID[key] then
    return self:GetCurrencyNumByItemId(key)
  end
  if type(key) == "number" and rawget(Server, "CurrencyServer") and Server.CurrencyServer.ConvertCurrencyIdByItemId and Server.CurrencyServer:ConvertCurrencyIdByItemId(key) ~= 0 and Server.CurrencyServer.GetNumByItemId then
    return Server.CurrencyServer:GetNumByItemId(key) or 0
  end
  if rawget(Server, "InventoryServer") and Server.InventoryServer.GetItemNumById then
    return Server.InventoryServer:GetItemNumById(key) or 0
  end
  return 0
end

-- Original source @EsportsServer.lua, lines 1721-1755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsTournamentExchangeCanExchange]
EsportsServer.IsTournamentExchangeCanExchange = function(self, exchangeID, count)
  local exchangeInfo = self:GetExchangeInfo(exchangeID)
  if not exchangeInfo then
    return false
  end
  if tonumber(exchangeInfo.gain_type) == HARDCODED_CHALLENGE_GAIN_TYPE then
    return false
  end
  local now = Facade.ClockManager and Facade.ClockManager:GetServerTimestamp() or os.time()
  local beginTime = tonumber(exchangeInfo.begin_time) or 0
  local endTime = tonumber(exchangeInfo.end_time) or 0
  if 0 < beginTime and now < beginTime then
    return false
  end
  if 0 < endTime and now > endTime then
    return false
  end
  local limitType = tonumber(exchangeInfo.limit_type) or 0
  local limitNum = tonumber(exchangeInfo.limit_num) or 0
  if 0 < limitType and 0 < limitNum then
    local exchangeRecord = self:GetExchangeRecord(exchangeID)
    local exchanged = exchangeRecord and tonumber(exchangeRecord.num) or 0
    if limitNum <= exchanged then
      return false
    end
  end
  local exchangeCount = tonumber(count) or 1
  for _, costItem in ipairs(exchangeInfo.cost_items or {}) do
    local costItemId = costItem and (tonumber(costItem.id) or costItem.id)
    local needNum = (tonumber(costItem and costItem.num) or 0) * exchangeCount
    if costItemId and 0 < needNum and needNum > self:_GetExchangeCostOwnedNum(costItemId) then
      return false
    end
  end
  return true
end

-- Original source @EsportsServer.lua, lines 1760-1766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsExchangeMarkedAvailable]
EsportsServer.IsExchangeMarkedAvailable = function(self, exchangeID)
  local exchangeInfo = self:GetExchangeInfo(exchangeID)
  local gainItem = exchangeInfo and exchangeInfo.gain_items and exchangeInfo.gain_items[1]
  if not gainItem or not gainItem.id then
    return false
  end
  if not self:IsExchangePropMarked(gainItem.id) then
    return false
  end
  return self:IsTournamentExchangeCanExchange(exchangeID, 1)
end

-- Original source @EsportsServer.lua, lines 1769-1771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetActiveTaskInfo]
EsportsServer.GetActiveTaskInfo = function(self, exchangeID)
  return self.activeTaskInfoMap and self.activeTaskInfoMap[exchangeID]
end

-- Original source @EsportsServer.lua, lines 1772-1774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetActiveTaskRecord]
EsportsServer.GetActiveTaskRecord = function(self, exchangeID)
  return self.activeTaskRecordMap and self.activeTaskRecordMap[exchangeID]
end

-- Original source @EsportsServer.lua, lines 1776-1778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetAllActiveTaskInfo]
EsportsServer.GetAllActiveTaskInfo = function(self)
  return self.activeTaskInfoMap or {}
end

-- Original source @EsportsServer.lua, lines 1780-1782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetAllActiveTaskRecord]
EsportsServer.GetAllActiveTaskRecord = function(self)
  return self.activeTaskRecordMap or {}
end

-- Original source @EsportsServer.lua, lines 1788-1792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetActiveTaskRequiredCount]
EsportsServer.GetActiveTaskRequiredCount = function(self, exchangeID)
  local info = self:GetActiveTaskInfo(exchangeID)
  if not info then
    return 0
  end
  return tonumber(info.required_count) or 0
end

-- Original source @EsportsServer.lua, lines 1798-1802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetActiveTaskCurrentProgress]
EsportsServer.GetActiveTaskCurrentProgress = function(self, exchangeID)
  local info = self:GetActiveTaskInfo(exchangeID)
  if not info then
    return 0
  end
  return tonumber(info.current_progress) or 0
end

-- Original source @EsportsServer.lua, lines 1805-1809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsActiveTaskAchieved]
EsportsServer.IsActiveTaskAchieved = function(self, exchangeID)
  local required = self:GetActiveTaskRequiredCount(exchangeID)
  if required <= 0 then
    return true
  end
  return required <= self:GetActiveTaskCurrentProgress(exchangeID)
end

-- Original source @EsportsServer.lua, lines 1812-1820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetActiveTaskRemainLimitNum]
EsportsServer.GetActiveTaskRemainLimitNum = function(self, exchangeID)
  local info = self:GetActiveTaskInfo(exchangeID)
  if not info then
    return 0
  end
  local limit = tonumber(info.limit_num) or 0
  if limit <= 0 then
    return math.huge
  end
  local record = self:GetActiveTaskRecord(exchangeID)
  local claimed = record and tonumber(record.num) or 0
  return math.max(0, limit - claimed)
end

-- Original source @EsportsServer.lua, lines 1823-1826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsActiveTaskClaimable]
EsportsServer.IsActiveTaskClaimable = function(self, exchangeID)
  if not self:IsActiveTaskAchieved(exchangeID) then
    return false
  end
  return self:GetActiveTaskRemainLimitNum(exchangeID) > 0
end

-- Original source @EsportsServer.lua, lines 1829-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetBadgeExchangeInfo]
EsportsServer.GetBadgeExchangeInfo = function(self, exchangeID)
  return self.badgeExchangeInfoMap and self.badgeExchangeInfoMap[exchangeID]
end

-- Original source @EsportsServer.lua, lines 1832-1834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetBadgeExchangeRecord]
EsportsServer.GetBadgeExchangeRecord = function(self, exchangeID)
  return self.badgeExchangeRecordMap and self.badgeExchangeRecordMap[exchangeID]
end

-- Original source @EsportsServer.lua, lines 1864-1866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureExchangeMarkedAvailableCategoryReddot].<upvalue:_GetEsportsReddotObserver>
EsportsServer.EnsureExchangeMarkedAvailableCategoryReddot = function()
  return ReddotTrieLogic.GetObserver(EReddotTrieObserverType.Esports)
end

-- Original source @EsportsServer.lua, lines 1873-1884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureWatchingRewardReddot].<upvalue:_EnsureEsportsReddot>
EsportsServer.EnsureWatchingRewardReddot = function(prefix, checkFunc, id)
  if id == nil then
    return nil
  end
  local key = prefix .. tostring(id)
  local observer = _GetEsportsReddotObserver()
  if observer == nil then
    return key
  end
  if observer:GetReddotDataNodeByKey(key) == nil then
    observer:AddReddotDataNode(key, checkFunc, id)
  end
  return key
end

-- Original source @EsportsServer.lua, lines 1886-1894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateGuessMainEntryReddot].<upvalue:_UpdateEsportsReddot>
EsportsServer.UpdateGuessMainEntryReddot = function(prefix, id)
  if id == nil then
    return
  end
  local observer = _GetEsportsReddotObserver()
  if observer == nil then
    return
  end
  local key = prefix .. tostring(id)
  if observer:GetReddotDataNodeByKey(key) then
    observer:UpdateStaticData(key)
  end
end

-- Original source @EsportsServer.lua, lines 1897-1900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureWatchingRewardReddot]
EsportsServer.EnsureWatchingRewardReddot__L1897_1900 = function(self, exchangeID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.WatchingReward, EsportsDataTrie.CheckWatchingReward, exchangeID)
end

-- Original source @EsportsServer.lua, lines 1901-1903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateWatchingRewardReddot]
EsportsServer.UpdateWatchingRewardReddot = function(self, exchangeID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.WatchingReward, exchangeID)
end

-- Original source @EsportsServer.lua, lines 1906-1909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureTeamSupportRewardReddot]
EsportsServer.EnsureTeamSupportRewardReddot = function(self, teamID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TeamSupportReward, EsportsDataTrie.CheckTeamSupportReward, teamID)
end

-- Original source @EsportsServer.lua, lines 1910-1912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateTeamSupportRewardReddot]
EsportsServer.UpdateTeamSupportRewardReddot = function(self, teamID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TeamSupportReward, teamID)
end

-- Original source @EsportsServer.lua, lines 1915-1918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureTournamentExchangeReddot]
EsportsServer.EnsureTournamentExchangeReddot = function(self, tournamentID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TournamentExchange, EsportsDataTrie.CheckTournamentExchange, tournamentID)
end

-- Original source @EsportsServer.lua, lines 1919-1921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateTournamentExchangeReddot]
EsportsServer.UpdateTournamentExchangeReddot = function(self, tournamentID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TournamentExchange, tournamentID)
end

-- Original source @EsportsServer.lua, lines 1923-1926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureExchangeMarkedAvailableCategoryReddot].<upvalue:_MakeExchangeMarkedAvailableCategoryKey>
EsportsServer.EnsureExchangeMarkedAvailableCategoryReddot__L1923_1926 = function(category)
  if category == nil then
    return nil
  end
  return ESPORTS_REDDOT_KEY_PREFIX.ExchangeMarkedAvailableCategory .. tostring(category)
end

-- Original source @EsportsServer.lua, lines 1928-1930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureExchangeMarkedAvailableCategoryReddot].<upvalue:_IsExchangeMarkedAvailableCategory>
EsportsServer.EnsureExchangeMarkedAvailableCategoryReddot__L1928_1930 = function(category)
  return category == 1 or category == 2
end

-- Original source @EsportsServer.lua, lines 1932-1935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateExchangeMarkedAvailableReddot].<upvalue:_MakeExchangeMarkedAvailableKey>
EsportsServer.UpdateExchangeMarkedAvailableReddot = function(category, exchangeID)
  if category == nil or exchangeID == nil then
    return nil
  end
  return _MakeExchangeMarkedAvailableCategoryKey(category) .. "_Exchange" .. tostring(exchangeID)
end

-- Original source @EsportsServer.lua, lines 1937-1942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureExchangeMarkedAvailableRootReddot]
EsportsServer.EnsureExchangeMarkedAvailableRootReddot = function(self)
  self:EnsureExchangeMarkedAvailableCategoryReddot(1)
  self:EnsureExchangeMarkedAvailableCategoryReddot(2)
  self:EnsureAllExchangeMarkedAvailableReddots()
  return ESPORTS_REDDOT_KEY_PREFIX.ExchangeMarkedAvailableRoot
end

-- Original source @EsportsServer.lua, lines 1945-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureExchangeMarkedAvailableCategoryReddot]
EsportsServer.EnsureExchangeMarkedAvailableCategoryReddot__L1945_1959 = function(self, category)
  if not _IsExchangeMarkedAvailableCategory(category) then
    return nil
  end
  local key = _MakeExchangeMarkedAvailableCategoryKey(category)
  if not key then
    return nil
  end
  local observer = _GetEsportsReddotObserver()
  if observer then
    if observer:GetReddotDataNodeByKey(ESPORTS_REDDOT_KEY_PREFIX.ExchangeMarkedAvailableRoot) == nil then
      observer:AddReddotDataNode(ESPORTS_REDDOT_KEY_PREFIX.ExchangeMarkedAvailableRoot, nil)
    end
    if observer:GetReddotDataNodeByKey(key) == nil then
      observer:AddReddotDataNode(key, nil)
    end
  end
  return key
end

-- Original source @EsportsServer.lua, lines 1962-1977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureExchangeMarkedAvailableReddot]
EsportsServer.EnsureExchangeMarkedAvailableReddot = function(self, exchangeID)
  if exchangeID == nil then
    return nil
  end
  local category = self:GetExchangeCategory(exchangeID)
  if not _IsExchangeMarkedAvailableCategory(category) then
    return nil
  end
  self:EnsureExchangeMarkedAvailableCategoryReddot(category)
  local key = _MakeExchangeMarkedAvailableKey(category, exchangeID)
  local observer = _GetEsportsReddotObserver()
  if observer == nil then
    return key
  end
  if observer:GetReddotDataNodeByKey(key) == nil then
    observer:AddReddotDataNode(key, EsportsDataTrie.CheckExchangeMarkedAvailable, exchangeID)
  end
  return key
end

-- Original source @EsportsServer.lua, lines 1978-1988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateExchangeMarkedAvailableReddot]
EsportsServer.UpdateExchangeMarkedAvailableReddot__L1978_1988 = function(self, exchangeID)
  if exchangeID == nil then
    return
  end
  local category = self:GetExchangeCategory(exchangeID)
  if not _IsExchangeMarkedAvailableCategory(category) then
    return
  end
  local observer = _GetEsportsReddotObserver()
  if observer == nil then
    return
  end
  local key = _MakeExchangeMarkedAvailableKey(category, exchangeID)
  if key and observer:GetReddotDataNodeByKey(key) then
    observer:UpdateStaticData(key)
  end
end

-- Original source @EsportsServer.lua, lines 1992-1998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureAllExchangeMarkedAvailableReddots]
EsportsServer.EnsureAllExchangeMarkedAvailableReddots = function(self)
  self:EnsureExchangeMarkedAvailableCategoryReddot(1)
  self:EnsureExchangeMarkedAvailableCategoryReddot(2)
  for exchangeID, _ in pairs(self.exchangeInfoMap or {}) do
    self:EnsureExchangeMarkedAvailableReddot(exchangeID)
  end
end

-- Original source @EsportsServer.lua, lines 2000-2004.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_InvokeExchangeMarkedAvailableReddotUpdate]
EsportsServer.InvokeExchangeMarkedAvailableReddotUpdate = function(self)
  if self.Events and self.Events.evtExchangeMarkedAvailableReddotUpdate then
    self.Events.evtExchangeMarkedAvailableReddotUpdate:Invoke()
  end
end

-- Original source @EsportsServer.lua, lines 2007-2010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureTournamentBaseRewardReddot]
EsportsServer.EnsureTournamentBaseRewardReddot = function(self, tournamentID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TournamentBaseReward, EsportsDataTrie.CheckTournamentBaseReward, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2011-2013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateTournamentBaseRewardReddot]
EsportsServer.UpdateTournamentBaseRewardReddot = function(self, tournamentID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TournamentBaseReward, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2016-2019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureTournamentGuessRewardReddot]
EsportsServer.EnsureTournamentGuessRewardReddot = function(self, tournamentID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TournamentGuessReward, EsportsDataTrie.CheckTournamentGuessReward, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2020-2022.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateTournamentGuessRewardReddot]
EsportsServer.UpdateTournamentGuessRewardReddot = function(self, tournamentID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.TournamentGuessReward, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2027-2030.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureGuessOtherTopicClaimableReddot]
EsportsServer.EnsureGuessOtherTopicClaimableReddot = function(self, tournamentID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.GuessOtherTopicClaimable, EsportsDataTrie.CheckGuessOtherTopicClaimable, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2031-2033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateGuessOtherTopicClaimableReddot]
EsportsServer.UpdateGuessOtherTopicClaimableReddot = function(self, tournamentID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.GuessOtherTopicClaimable, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2056-2059.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:MakeGuessStageCombinedID]
EsportsServer.MakeGuessStageCombinedID = function(self, tournamentID, stageType)
  if tournamentID == nil or stageType == nil then
    return nil
  end
  return tostring(tournamentID) .. "_" .. tostring(stageType)
end

-- Original source @EsportsServer.lua, lines 2062-2064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:MarkGuessStageEntered].<upvalue:_MakeGuessStageEnteredKey>
EsportsServer.MarkGuessStageEntered = function(tournamentID, stageType)
  return tostring(tournamentID) .. "_" .. tostring(stageType)
end

-- Original source @EsportsServer.lua, lines 2070-2083.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetGuessStageTimeWindow]
EsportsServer.GetGuessStageTimeWindow = function(self, tournamentID, stageType)
  local times = self:GetTournamentGuessStageTimes(tournamentID) or {}
  local b, e = 0, 0
  if stageType == 0 then
    b, e = times.regularBegin or 0, times.regularEnd or 0
  elseif stageType == 1 then
    b, e = times.playoffBegin or 0, times.playoffEnd or 0
  elseif stageType == 2 then
    b, e = times.finalBegin or 0, times.finalEnd or 0
  end
  log("[GuessStageReddot] GetGuessStageTimeWindow tournamentID=", tournamentID, " stageType=", stageType, " begin=", b, " end=", e)
  return b, e
end

-- Original source @EsportsServer.lua, lines 2087-2097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsGuessStageInWindow]
EsportsServer.IsGuessStageInWindow = function(self, tournamentID, stageType)
  local b, e = self:GetGuessStageTimeWindow(tournamentID, stageType)
  if b <= 0 or e <= 0 then
    log("[GuessStageReddot] IsGuessStageInWindow no time -> false")
    return false
  end
  local now = Facade.ClockManager and Facade.ClockManager:GetLocalTimestamp() or os.time()
  local ok = b <= now and e >= now
  log("[GuessStageReddot] IsGuessStageInWindow now=", now, " begin=", b, " end=", e, " -> ", ok)
  return ok
end

-- Original source @EsportsServer.lua, lines 2101-2115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsGuessStageEntered]
EsportsServer.IsGuessStageEntered = function(self, tournamentID, stageType)
  if not rawget(Server, "TipsRecordServer") then
    log("[GuessStageReddot] IsGuessStageEntered no TipsRecordServer -> false")
    return false
  end
  local map = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.EsportsGuessStageEntered)
  if not map then
    log("[GuessStageReddot] IsGuessStageEntered map=nil -> false")
    return false
  end
  local k = _MakeGuessStageEnteredKey(tournamentID, stageType)
  local hit = map[k] ~= nil
  log("[GuessStageReddot] IsGuessStageEntered key=", k, " hit=", hit)
  return hit
end

-- Original source @EsportsServer.lua, lines 2118-2148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:MarkGuessStageEntered]
EsportsServer.MarkGuessStageEntered__L2118_2148 = function(self, tournamentID, stageType)
  log("[GuessStageReddot] MarkGuessStageEntered tournamentID=", tournamentID, " stageType=", stageType)
  if tournamentID == nil or stageType == nil then
    log("[GuessStageReddot] MarkGuessStageEntered abort: nil arg")
    return
  end
  if not rawget(Server, "TipsRecordServer") then
    log("[GuessStageReddot] MarkGuessStageEntered abort: no TipsRecordServer")
    return
  end
  if self:IsGuessStageEntered(tournamentID, stageType) then
    log("[GuessStageReddot] MarkGuessStageEntered already entered, skip")
    return
  end
  local key = Server.TipsRecordServer.keys.EsportsGuessStageEntered
  local map = Server.TipsRecordServer:GetMap(key) or {}
  local newMap = {}
  for k, v in pairs(map) do
    newMap[k] = v
  end
  newMap[_MakeGuessStageEnteredKey(tournamentID, stageType)] = 1
  Server.TipsRecordServer:SetMap(key, newMap)
  log("[GuessStageReddot] MarkGuessStageEntered SetMap done key=", _MakeGuessStageEnteredKey(tournamentID, stageType))
  if self.Events and self.Events.evtGuessStageEnteredChanged then
    self.Events.evtGuessStageEnteredChanged:Invoke(tournamentID, stageType)
    log("[GuessStageReddot] MarkGuessStageEntered evt invoked")
  end
end

-- Original source @EsportsServer.lua, lines 2154-2190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:HasGuessRewardClaimableInStage]
EsportsServer.HasGuessRewardClaimableInStage = function(self, tournamentID, stageType)
  if tournamentID == nil or stageType == nil then
    log("[GuessStageReddot] HasGuessRewardClaimableInStage nil arg -> false")
    return false
  end
  local activeStageType = self:GetCurrentStageType(tournamentID)
  if activeStageType ~= stageType then
    log("[GuessStageReddot] HasGuessRewardClaimableInStage inactive stage -> false", " stageType=", stageType, " activeStageType=", activeStageType)
    return false
  end
  local optionMap = self:GetAllGuessOptionInfo() or {}
  local optionCount = 0
  for _ in pairs(optionMap) do
    optionCount = optionCount + 1
  end
  log("[GuessStageReddot] HasGuessRewardClaimableInStage tournamentID=", tournamentID, " stageType=", stageType, " optionCount=", optionCount)
  if optionCount == 0 then
    return false
  end
  local targetTournament = tostring(tournamentID)
  local matchedInStage = 0
  for optionID, optionInfo in pairs(optionMap) do
    if optionInfo and tostring(optionInfo.tournament_id or "") == targetTournament then
      matchedInStage = matchedInStage + 1
      local claimable = self:IsGuessRewardClaimable(optionID)
      log("[GuessStageReddot] HasGuessRewardClaimableInStage optionID=", optionID, " claimable=", claimable)
      if claimable then
        log("[GuessStageReddot] HasGuessRewardClaimableInStage -> true")
        return true
      end
    end
  end
  log("[GuessStageReddot] HasGuessRewardClaimableInStage matchedInStage=", matchedInStage, " -> false")
  return false
end

-- Original source @EsportsServer.lua, lines 2193-2201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureGuessStageEntryReddot]
EsportsServer.EnsureGuessStageEntryReddot = function(self, tournamentID, stageType)
  local combinedID = self:MakeGuessStageCombinedID(tournamentID, stageType)
  log("[GuessStageReddot] EnsureGuessStageEntryReddot tournamentID=", tournamentID, " stageType=", stageType, " combinedID=", combinedID)
  local key = _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.GuessStageEntry, EsportsDataTrie.CheckGuessStageEntry, combinedID)
  log("[GuessStageReddot] EnsureGuessStageEntryReddot returned key=", key)
  return key
end

-- Original source @EsportsServer.lua, lines 2202-2205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateGuessStageEntryReddot]
EsportsServer.UpdateGuessStageEntryReddot = function(self, tournamentID, stageType)
  local combinedID = self:MakeGuessStageCombinedID(tournamentID, stageType)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.GuessStageEntry, combinedID)
end

-- Original source @EsportsServer.lua, lines 2220-2231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:HasGoalActiveTaskClaimableInTournament]
EsportsServer.HasGoalActiveTaskClaimableInTournament = function(self, tournamentID)
  local taskMap = self:GetAllActiveTaskInfo() or {}
  if next(taskMap) == nil then
    return false
  end
  for exchangeID, info in pairs(taskMap) do
    if info and tonumber(info.exchange_type) == 3 and self:IsActiveTaskClaimable(exchangeID) then
      return true
    end
  end
  return false
end

-- Original source @EsportsServer.lua, lines 2233-2236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureGuessMainEntryReddot]
EsportsServer.EnsureGuessMainEntryReddot = function(self, tournamentID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.GuessMainEntry, EsportsDataTrie.CheckGuessMainEntry, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2237-2239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateGuessMainEntryReddot]
EsportsServer.UpdateGuessMainEntryReddot__L2237_2239 = function(self, tournamentID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.GuessMainEntry, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2255-2269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:HasWatchingActiveTaskClaimableInTournament]
EsportsServer.HasWatchingActiveTaskClaimableInTournament = function(self, tournamentID)
  local taskMap = self:GetAllActiveTaskInfo() or {}
  if next(taskMap) == nil then
    return false
  end
  for exchangeID, info in pairs(taskMap) do
    if info then
      local exType = tonumber(info.exchange_type)
      if (exType == 1 or exType == 2) and self:IsActiveTaskClaimable(exchangeID) then
        return true
      end
    end
  end
  return false
end

-- Original source @EsportsServer.lua, lines 2271-2274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureWatchingMainEntryReddot]
EsportsServer.EnsureWatchingMainEntryReddot = function(self, tournamentID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.WatchingMainEntry, EsportsDataTrie.CheckWatchingMainEntry, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2275-2277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateWatchingMainEntryReddot]
EsportsServer.UpdateWatchingMainEntryReddot = function(self, tournamentID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.WatchingMainEntry, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2285-2288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:EnsureLobbyEntryReddot]
EsportsServer.EnsureLobbyEntryReddot = function(self, tournamentID)
  return _EnsureEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.LobbyEntryEntered, EsportsDataTrie.CheckLobbyEntryEntered, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2289-2291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:UpdateLobbyEntryReddot]
EsportsServer.UpdateLobbyEntryReddot = function(self, tournamentID)
  _UpdateEsportsReddot(ESPORTS_REDDOT_KEY_PREFIX.LobbyEntryEntered, tournamentID)
end

-- Original source @EsportsServer.lua, lines 2297-2309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:SetCurrentGuessTopicID]
EsportsServer.SetCurrentGuessTopicID = function(self, optionID)
  log("[GuessTopicSeen] SetCurrentGuessTopicID optionID=", optionID, " prev=", self.currentGuessTopicID)
  if optionID ~= nil then
    self:MarkGuessTopicSeen(optionID)
  end
  if self.currentGuessTopicID == optionID then
    return
  end
  self.currentGuessTopicID = optionID
  if self.Events and self.Events.evtCurrentGuessTopicChanged then
    self.Events.evtCurrentGuessTopicChanged:Invoke(optionID)
  end
end

-- Original source @EsportsServer.lua, lines 2311-2313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:GetCurrentGuessTopicID]
EsportsServer.GetCurrentGuessTopicID = function(self)
  return self.currentGuessTopicID
end

-- Original source @EsportsServer.lua, lines 2330-2332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:MarkGuessTopicSeen].<upvalue:_MakeGuessTopicSeenSettledKey>
EsportsServer.MarkGuessTopicSeen = function(guessOptionID)
  return tostring(guessOptionID) .. "_settled"
end

-- Original source @EsportsServer.lua, lines 2337-2344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsGuessTopicSeen]
EsportsServer.IsGuessTopicSeen = function(self, guessOptionID)
  if guessOptionID == nil then
    return false
  end
  if not rawget(Server, "TipsRecordServer") then
    return false
  end
  local map = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.EsportsGuessTopicSeen)
  if not map then
    return false
  end
  return map[tostring(guessOptionID)] ~= nil
end

-- Original source @EsportsServer.lua, lines 2349-2356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsGuessTopicSeenSettled]
EsportsServer.IsGuessTopicSeenSettled = function(self, guessOptionID)
  if guessOptionID == nil then
    return false
  end
  if not rawget(Server, "TipsRecordServer") then
    return false
  end
  local map = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.EsportsGuessTopicSeen)
  if not map then
    return false
  end
  return map[_MakeGuessTopicSeenSettledKey(guessOptionID)] ~= nil
end

-- Original source @EsportsServer.lua, lines 2362-2398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:MarkGuessTopicSeen]
EsportsServer.MarkGuessTopicSeen__L2362_2398 = function(self, guessOptionID)
  if guessOptionID == nil then
    logerr("[GuessTopicSeen] MarkGuessTopicSeen abort: nil guessOptionID")
    return
  end
  if not rawget(Server, "TipsRecordServer") then
    logerr("[GuessTopicSeen] MarkGuessTopicSeen abort: no TipsRecordServer, guessOptionID=", guessOptionID)
    return
  end
  local plainKey = tostring(guessOptionID)
  local settledKey = _MakeGuessTopicSeenSettledKey(guessOptionID)
  local needPlain = not self:IsGuessTopicSeen(guessOptionID)
  local needSettled = self:IsGuessSettled(guessOptionID) and not self:IsGuessTopicSeenSettled(guessOptionID)
  if not needPlain and not needSettled then
    log("[GuessTopicSeen] MarkGuessTopicSeen skip (already seen) guessOptionID=", guessOptionID, " settled=", self:IsGuessSettled(guessOptionID))
    return
  end
  local key = Server.TipsRecordServer.keys.EsportsGuessTopicSeen
  local map = Server.TipsRecordServer:GetMap(key) or {}
  local newMap = {}
  for k, v in pairs(map) do
    newMap[k] = v
  end
  if needPlain then
    newMap[plainKey] = 1
  end
  if needSettled then
    newMap[settledKey] = 1
  end
  Server.TipsRecordServer:SetMap(key, newMap)
  log("[GuessTopicSeen] MarkGuessTopicSeen done guessOptionID=", guessOptionID, " plain=", needPlain, " settled=", needSettled)
  if self.Events and self.Events.evtGuessTopicSeenChanged then
    self.Events.evtGuessTopicSeenChanged:Invoke(guessOptionID)
  end
end

-- Original source @EsportsServer.lua, lines 2404-2425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:HasUnseenOtherGuessTopic]
EsportsServer.HasUnseenOtherGuessTopic = function(self, tournamentID)
  if tournamentID == nil then
    return false
  end
  local optionMap = self:GetAllGuessOptionInfo() or {}
  if next(optionMap) == nil then
    return false
  end
  local targetTournament = tostring(tournamentID)
  local currentTopicID = self:GetCurrentGuessTopicID()
  local currentTopicKey = currentTopicID and tostring(currentTopicID) or nil
  for optionID, optionInfo in pairs(optionMap) do
    if optionInfo and tostring(optionInfo.tournament_id or "") == targetTournament and (currentTopicKey == nil or tostring(optionID) ~= currentTopicKey) and not self:IsGuessTopicSeen(optionID) then
      log("[GuessTopicSeen] HasUnseenOtherGuessTopic -> true tournamentID=", tournamentID, " hitOptionID=", optionID, " currentTopic=", currentTopicKey)
      return true
    end
  end
  return false
end

-- Original source @EsportsServer.lua, lines 2432-2455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:HasUnseenSettledOtherGuessTopic]
EsportsServer.HasUnseenSettledOtherGuessTopic = function(self, tournamentID)
  if tournamentID == nil then
    return false
  end
  local optionMap = self:GetAllGuessOptionInfo() or {}
  if next(optionMap) == nil then
    return false
  end
  local targetTournament = tostring(tournamentID)
  local currentTopicID = self:GetCurrentGuessTopicID()
  local currentTopicKey = currentTopicID and tostring(currentTopicID) or nil
  for optionID, optionInfo in pairs(optionMap) do
    if optionInfo and tostring(optionInfo.tournament_id or "") == targetTournament and (currentTopicKey == nil or tostring(optionID) ~= currentTopicKey) and self:IsGuessSettled(optionID) and not self:IsGuessTopicSeenSettled(optionID) then
      log("[GuessTopicSeen] HasUnseenSettledOtherGuessTopic -> true tournamentID=", tournamentID, " hitOptionID=", optionID, " settleResult=", optionInfo.settle_result, " currentTopic=", currentTopicKey)
      return true
    end
  end
  return false
end

-- Original source @EsportsServer.lua, lines 2463-2495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:HasUnseenOtherGuessTopicInStage]
EsportsServer.HasUnseenOtherGuessTopicInStage = function(self, tournamentID, stageType)
  if tournamentID == nil or stageType == nil then
    return false
  end
  local activeStageType = self:GetCurrentStageType(tournamentID)
  if activeStageType ~= stageType then
    return false
  end
  local optionMap = self:GetAllGuessOptionInfo() or {}
  if next(optionMap) == nil then
    return false
  end
  local targetTournament = tostring(tournamentID)
  local currentTopicID = self:GetCurrentGuessTopicID()
  local currentTopicKey = currentTopicID and tostring(currentTopicID) or nil
  for optionID, optionInfo in pairs(optionMap) do
    if optionInfo and tostring(optionInfo.tournament_id or "") == targetTournament and (currentTopicKey == nil or tostring(optionID) ~= currentTopicKey) then
      if not self:IsGuessTopicSeen(optionID) then
        log("[GuessTopicSeen] HasUnseenOtherGuessTopicInStage -> true (unseen) tournamentID=", tournamentID, " stageType=", stageType, " hitOptionID=", optionID)
        return true
      end
      if self:IsGuessSettled(optionID) and not self:IsGuessTopicSeenSettled(optionID) then
        log("[GuessTopicSeen] HasUnseenOtherGuessTopicInStage -> true (settled-unseen) tournamentID=", tournamentID, " stageType=", stageType, " hitOptionID=", optionID, " settleResult=", optionInfo.settle_result)
        return true
      end
    end
  end
  return false
end

-- Original source @EsportsServer.lua, lines 2506-2513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:IsLobbyEntryEntered]
EsportsServer.IsLobbyEntryEntered = function(self, tournamentID)
  if tournamentID == nil then
    return false
  end
  if not rawget(Server, "TipsRecordServer") then
    return false
  end
  local map = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.EsportsLobbyEntryEntered)
  if not map then
    return false
  end
  return map[tostring(tournamentID)] ~= nil
end

-- Original source @EsportsServer.lua, lines 2518-2545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:MarkLobbyEntryEntered]
EsportsServer.MarkLobbyEntryEntered = function(self, tournamentID)
  if tournamentID == nil then
    log("[LobbyEntryReddot] MarkLobbyEntryEntered abort: nil tournamentID")
    return
  end
  if not rawget(Server, "TipsRecordServer") then
    log("[LobbyEntryReddot] MarkLobbyEntryEntered abort: no TipsRecordServer")
    return
  end
  if self:IsLobbyEntryEntered(tournamentID) then
    log("[LobbyEntryReddot] MarkLobbyEntryEntered already entered, skip tournamentID=", tournamentID)
    return
  end
  local key = Server.TipsRecordServer.keys.EsportsLobbyEntryEntered
  local map = Server.TipsRecordServer:GetMap(key) or {}
  local newMap = {}
  for k, v in pairs(map) do
    newMap[k] = v
  end
  newMap[tostring(tournamentID)] = 1
  Server.TipsRecordServer:SetMap(key, newMap)
  log("[LobbyEntryReddot] MarkLobbyEntryEntered SetMap done tournamentID=", tournamentID)
  if self.Events and self.Events.evtLobbyEntryEnteredChanged then
    self.Events.evtLobbyEntryEnteredChanged:Invoke(tournamentID)
    log("[LobbyEntryReddot] evtLobbyEntryEnteredChanged invoked")
  end
end

-- Original source @EsportsServer.lua, lines 2547-2549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.EsportsServer][string:_OnCSPrepareJoinMatchNtf]
EsportsServer.OnCSPrepareJoinMatchNtf = function(self)
  self:ReqShopGetTournamentBaseInfo()
end

return EsportsServer
