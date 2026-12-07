-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.TipsRecordServer
-- Debug sources: @TipsRecordServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TipsRecordServer = {}

-- Original source @TipsRecordServer.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:_InitData].<upvalue:logerr>
TipsRecordServer.InitData = function(...)
  logerror("[TipsRecordServer]", ...)
end

-- Original source @TipsRecordServer.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:_InitData].<upvalue:log>
TipsRecordServer.InitData__L20_22 = function(...)
  loginfo("[TipsRecordServer]", ...)
end

-- Original source @TipsRecordServer.lua, lines 24-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:Ctor]
TipsRecordServer.Ctor = function(self)
  self.keys = {
    GuideStageStep = 1001,
    GuideStageFinished = 1002,
    IsSetSkipGuideState = 1003,
    GuideGmShowState = 1004,
    GuideInGame3CFinished = 1005,
    GuideStageInGameInfo = 1006,
    GuideLootBtnShowTimes = 1007,
    GuideLootBtnClickedInGame = 1008,
    GuideSkipAllGuide = 1009,
    GuideSolVedioPlayed = 1010,
    GuideWarehouseOpened = 1011,
    GuideDepartmentOpened = 1012,
    GuideFirsetUnlockMap = 1013,
    GuideSpecLogSend = 1014,
    MpGuideIsFinished = 1015,
    GuideStageStepHD = 1016,
    NewMpGuideIsFinished = 1017,
    GuideIntroFirstDeadBody = 1018,
    GuideSettlementVideoPlayed = 1019,
    GuideStageDayPlayed = 1020,
    GuideSkillDataFlowInfo = 1021,
    NotFirstClickMarkBtn = 1100,
    FirstOpenInsurance = 1101,
    StrategicSelectionUnlockAnim = 1102,
    StrategicSelectionRaidUnlock = 1103,
    StrategicSelectionMultiPerson = 1104,
    SafeHouseDevice1001 = 1201,
    SafeHouseDevice1002 = 1202,
    SafeHouseDevice1003 = 1203,
    SafeHouseDevice1004 = 1204,
    SafeHouseDevice1005 = 1205,
    SafeHouseDevice1006 = 1206,
    SafeHouseDevice1007 = 1207,
    SafeHouseDevice1008 = 1208,
    SafeHouseDevice1009 = 1209,
    SafeHouseDevice1010 = 1210,
    SafeHouseDevice1011 = 1211,
    SafeHouseDevice1012 = 1212,
    SafeHouseDevice1013 = 1213,
    SafeHouseDevice1014 = 1214,
    SafeHouseDevice1015 = 1215,
    SafeHouseDevice1016 = 1216,
    SafeHouseDevice1017 = 1217,
    SafeHouseDevice1018 = 1218,
    SafeHouseDevice1019 = 1219,
    SafeHouseDevice1020 = 1220,
    MPGameNum = 1301,
    SOLGameNum = 1302,
    ArenaGameNum = 1303,
    MPTeachVideoHasPlayed = 1401,
    HeroItemReshapeConfirm = 1402,
    HeroItemApplyConfirm = 1403,
    HeroItemOverrideConfirm = 1404,
    HeroItemNeedPlayUnlockAnim = 1405,
    LobbyShowSkin = 1501,
    SkuAutoPurchase = 1502,
    MossAI = 1503,
    SkuAutoPurchaseList = 1504,
    BossModeType = 1505,
    SOLChallengeSignUp = 1506,
    isTournamentPanelOpenedOnce = 1601,
    TournamentSettlementedSeasons = 1602,
    isRankingPanelOpenedOnce = 1611,
    RankingSettlementedSeasons = 1612,
    isCommanderUnlockedOnce = 1621,
    CommanderSettlementedSeasons = 1622,
    isPeakPanelOpenedOnce = 1623,
    TDMMapReddotRecorder = 1631,
    TDMMapSelectRecorder = 1632,
    TDMMapSelectRecorderNew = 1633,
    TDMMapScrollGuideIsViewed = 1634,
    MpModeSelectorTabGuideShown = 1635,
    EsportsGuessStageEntered = 1641,
    EsportsLobbyEntryEntered = 1642,
    EsportsGuessTopicSeen = 1643,
    CloseSOLRankMatch = 1701,
    CloseMPScoreMatch = 1702,
    ReflowAlreadyPlayUnlockAnim = 1703,
    MPMandelBrickIsPlayGetAnim = 1711,
    ViewedBossArchives = 1801,
    UnlockAnimPlayedBossList = 1802,
    BHDTeachVideoHasPlayed = 2001,
    BHDBGMFirstPlayed = 2002,
    PlayerReturnLastDayLobbyPopupShown = 2100,
    PlayerReturnVO = {
      LobbyPopupFirstDay = 2101,
      SignIn = 2102,
      Task = 2103,
      NewContent = 2104
    },
    PlayerReturnClickEntrance = 2110,
    ArmoryLastStateShown = 2200,
    ArmoryLastActivatedItem = 2201,
    ShopMysteryRaffleHintShownMap = 2300,
    ShopMysteryDoubleConfirm = 2301,
    CollectionRoomShelveMap = 2400,
    CollectionRoomLevelMap = 2401,
    QuestSeasonalTutorial = 2500,
    FirstVictoryUniteRed = 2501,
    TitleUnlockPopLastShowTime = 2502,
    QuestFactUnlock = 2503,
    QuestSeasonCollector = 2504,
    QuestSeasonFact = 2505,
    ArmoryLastItem = 2506,
    QuestCollectorChecked = 2507,
    QuestLastSeasonId = 2508,
    QuestSeasonGroupReddot = 2509,
    ExtIDByShop = 2510,
    QuestRebirthChallengeReddot = 2511,
    QuestRebirthPrerequestReddot = 2512,
    RoleInfoFirstClickEvaluation = 2513,
    QuestSeasonInvestigationBoardEntryReddot = 2514,
    QuestSeasonInvestigationBoardAnimPlayed = 2515,
    QuestSeasonInvestigationBoardSubReddot = 2516,
    ArmorPref = 2601,
    ActivityIsView = 3000,
    SOLChallengeSalaryPanel = 2602,
    SOLChallengeShopPanel = 2603,
    MiniProgramMsgRedDot = 2611,
    VideoInspectPanelShowRedDot = 2612,
    Ma3SwitchModeHintConsumed = 2701,
    Ma3GuideFinishedOnce = 2702,
    Ma3LoginCountAfterGuide = 2703
  }
  self.events = {
    evtTipsRecordFetchDataFinished = LuaEvent:NewIns("evtTipsRecordFetchDataFinished"),
    evtTipsRecordSetDataSucceed = LuaEvent:NewIns("evtTipsRecordSetDataSucceed")
  }
  self.bIsInitFinished = false
  self._mapCacheData = {}
  self._mapCacheParseData = {}
  self:AddListeners()
end

-- Original source @TipsRecordServer.lua, lines 265-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:OnInitServer]
TipsRecordServer.OnInitServer = function(self)
end

-- Original source @TipsRecordServer.lua, lines 268-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:OnDestroyServer]
TipsRecordServer.OnDestroyServer = function(self)
  self._mapCacheData = {}
  self._mapCacheParseData = {}
  self:RemoveAllLuaEvent()
end

-- Original source @TipsRecordServer.lua, lines 287-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:OnGameFlowChangeLeave]
TipsRecordServer.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @TipsRecordServer.lua, lines 296-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:FetchServerData]
TipsRecordServer.FetchServerData = function(self)
  self._mapCacheData = {}
  self._mapCacheParseData = {}
  self:_InitData()
end

-- Original source @TipsRecordServer.lua, lines 305-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:_RealSetData]
TipsRecordServer.RealSetData = function(self, key, strData)
  self._mapCacheData[key] = strData

  local function fOnSetRecordDataRes(res)
    if res.result == 0 then
      log("_RealSetData:", key, strData)
      self.events.evtTipsRecordSetDataSucceed:Invoke(key)
    else
      logerr("_RealSetData 失败！！！")
      if self._mapCacheParseData[key] then
        self._mapCacheParseData[key] = nil
      end
      logbox("TipsRecord RealSetData 失败,", res.result, key, strData)
    end
  end

  local req = pb.CSGuideSetDataReq:New()
  local data = {key = key, data = strData}
  req.data = {data}
  req:Request(fOnSetRecordDataRes, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @TipsRecordServer.lua, lines 330-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:_InitData]
TipsRecordServer.InitData__L330_353 = function(self)
  local function fOnGetRecordDataRes(res)
    if res.result == 0 then
      log("拉取tips record成功")
      
      self._mapCacheData = {}
      for _, guideCustomData in ipairs(res.data) do
        self._mapCacheData[guideCustomData.key] = guideCustomData.data
        log(">>>", guideCustomData.key, guideCustomData.data)
      end
      self.bIsInitFinished = true
      self.events.evtTipsRecordFetchDataFinished:Invoke()
    elseif res.result > 0 then
      logbox("拉取tips record失败", res.result)
    else
      logerr("拉取tips record失败，等待重新发包", res.result)
      return
    end
  end

  local req = pb.CSGuideGetDataReq:New()
  req.get_all = true
  req:Request(fOnGetRecordDataRes, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @TipsRecordServer.lua, lines 358-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:SetNumber]
TipsRecordServer.SetNumber = function(self, key, numberValue)
  self:_RealSetData(key, tostring(numberValue))
end

-- Original source @TipsRecordServer.lua, lines 362-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:SetBoolean]
TipsRecordServer.SetBoolean = function(self, key, booleanValue)
  if self:GetBoolean(key) == booleanValue then
    return
  end
  self:_RealSetData(key, booleanValue and "1" or "0")
end

-- Original source @TipsRecordServer.lua, lines 370-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:SetString]
TipsRecordServer.SetString = function(self, key, strValue)
  self:_RealSetData(key, strValue)
end

-- Original source @TipsRecordServer.lua, lines 374-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:SetArray]
TipsRecordServer.SetArray = function(self, key, arrValue)
  local ret = ""
  for idx, data in ipairs(arrValue) do
    local dataType = type(data)
    if dataType == "table" then
      arrValue[idx] = table.concat(data, ",")
    elseif dataType == "string" then
    elseif dataType == "number" then
      arrValue[idx] = tostring(data)
    elseif dataType == "boolean" then
      arrValue[idx] = data and "1" or "0"
    else
      logwarning("TipsRecordServer:SetArray fail, data:", data)
      return
    end
  end
  ret = table.concat(arrValue, ";")
  loginfo("TipsRecordServer:SetArray:", ret)
  self:_RealSetData(key, ret)
end

-- Original source @TipsRecordServer.lua, lines 395-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:SetMap]
TipsRecordServer.SetMap = function(self, key, mapValue)
  local ret = ""
  local arrValue = {}
  local typeStr = "1%s"
  local typeNum = "2%d"
  local typeBool = "3%s"
  for k, data in pairs(mapValue) do
    local dataType = type(data)
    local strData = ""
    if dataType == "string" then
      strData = string.format(typeStr, data)
    elseif dataType == "number" then
      strData = tostring(data)
      strData = string.format(typeNum, strData)
    elseif dataType == "boolean" then
      strData = data and "1" or "0"
      strData = string.format(typeBool, strData)
    else
      logwarning("TipsRecordServer:SetArray fail, data:", data)
      return
    end
    table.insert(arrValue, string.format("%s:%s", k, strData))
  end
  ret = table.concat(arrValue, ";")
  loginfo("TipsRecordServer:SetMap:", key, ret)
  self:_RealSetData(key, ret)
  self._mapCacheParseData[key] = mapValue
end

-- Original source @TipsRecordServer.lua, lines 424-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:GetNumber]
TipsRecordServer.GetNumber = function(self, key)
  local value = self._mapCacheData[key]
  if value == nil then
    loginfo("TipsRecordServer:GetNumber is nil, key:", key)
    return 0
  end
  return tonumber(value)
end

-- Original source @TipsRecordServer.lua, lines 433-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:GetBoolean]
TipsRecordServer.GetBoolean = function(self, key)
  local value = self._mapCacheData[key]
  if value == nil or value == "0" then
    return false
  end
  return true
end

-- Original source @TipsRecordServer.lua, lines 441-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:GetString]
TipsRecordServer.GetString = function(self, key)
  local value = self._mapCacheData[key]
  if value == nil then
    return ""
  end
  return value
end

-- Original source @TipsRecordServer.lua, lines 450-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:GetArray]
TipsRecordServer.GetArray = function(self, key, dimension)
  local ret = {}
  local arrValue = self._mapCacheData[key]
  dimension = dimension or 2
  if arrValue == nil then
    return ret
  end
  local argsList = StringUtil.StringSplit(arrValue, ";")
  if not argsList then
    return ret
  end
  if dimension == 2 then
    for _, argStr in ipairs(argsList) do
      local tempTable = StringUtil.StringSplit(argStr, ",")
      if tempTable then
        table.insert(ret, tempTable)
      else
        table.insert(ret, {})
      end
    end
    return ret
  else
    return argsList
  end
end

-- Original source @TipsRecordServer.lua, lines 480-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:GetMap]
TipsRecordServer.GetMap = function(self, key)
  local ret = self._mapCacheParseData[key]
  if ret then
    return ret
  end
  ret = {}
  local mapValue = self._mapCacheData[key]
  if mapValue == nil then
    return ret
  end
  local argsList = StringUtil.StringSplit(mapValue, ";")
  if not argsList then
    return ret
  end
  local typeStr = "1"
  local typeNum = "2"
  local typeBool = "3"
  for _, argStr in ipairs(argsList) do
    local tempTable = StringUtil.StringSplit(argStr, ":")
    if tempTable and #tempTable == 2 then
      local dataType = type(tempTable[2])
      local value = tempTable[2]
      local prefix = string.sub(value, 1, 1)
      local value = string.sub(value, 2)
      if prefix == typeNum then
        value = tonumber(value)
      elseif prefix == typeBool then
        if value == "0" then
          value = false
        else
          value = true
        end
      end
      ret[tempTable[1]] = value
    else
      logerr("AnalysisArgs, mapValue wrong, str:", mapValue)
    end
  end
  self._mapCacheParseData[key] = ret
  return ret
end

-- Original source @TipsRecordServer.lua, lines 527-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.TipsRecordServer][string:GetDailyMap]
TipsRecordServer.GetDailyMap = function(self, key, resetClock)
  resetClock = resetClock or 4
  local map = self:GetMap(key)
  local date = map.__date
  local currentTimestamp = Facade.ClockManager:GetLocalTimestamp()
  local todayStr = os.date("%Y%m%d", currentTimestamp)
  if date == nil or date ~= todayStr then
    local currentTime = os.date("*t", currentTimestamp)
    local currentHour = currentTime.hour
    if date == nil or date ~= todayStr or resetClock <= currentHour then
      map = {}
      map.__date = todayStr
      self:SetMap(key, map)
      log("Another day and  Daily map reset for key:", key)
    end
  end
  return map
end

return TipsRecordServer
