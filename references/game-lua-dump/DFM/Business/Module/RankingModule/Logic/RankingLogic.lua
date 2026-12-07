-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingModule.Logic.RankingLogic
-- Debug sources: @RankingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingLogic = {}

-- Original source @RankingLogic.lua, lines 78-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:DoSomeThingProcess]
RankingLogic.DoSomeThingProcess = function(...)
end

-- Original source @RankingLogic.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:ShowMainPanelProcess]
RankingLogic.ShowMainPanelProcess = function(fCallback, ...)
  loginfo("RankingLogic.ShowMainPanelProcess")
  local mainPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.RankingBasePanel, fCallback, nil, ...)
  Module.Ranking.Field:SetMainPanelHandle(mainPanelHandle)
end

-- Original source @RankingLogic.lua, lines 91-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:ShowRankRewardPanel]
RankingLogic.ShowRankRewardPanel = function(majorLevel)
  loginfo("RankingLogic.ShowRankRewardPanel", majorLevel)
  majorLevel = majorLevel or Server.RankingServer:GetMaxMajorLevel()

  local function fOnOpenRankingMainPanel()
    Facade.UIManager:AsyncShowUI(UIName2ID.RankingSeasonRewardWindow, nil, nil, majorLevel)
  end

  RankingLogic.ShowMainPanelProcess(fOnOpenRankingMainPanel)
end

-- Original source @RankingLogic.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:ShowSeasonRestartWindow]
RankingLogic.ShowSeasonRestartWindow = function(settlementInfo, fCloseCallback)
  loginfo("RankingLogic.ShowSeasonRestartWindow")
  Facade.UIManager:AsyncShowUI(UIName2ID.RankingSeasonRestartWindow, nil, nil, settlementInfo, fCloseCallback)
end

-- Original source @RankingLogic.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:OnMainPanelCreateFinished]
RankingLogic.OnMainPanelCreateFinished = function(uiIns)
end

-- Original source @RankingLogic.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:CloseMainPanelProcess]
RankingLogic.CloseMainPanelProcess = function()
  Facade.UIManager:CloseUIByHandle(Module.Ranking.Field:GetMainPanelHandle())
end

-- Original source @RankingLogic.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMinorRankData]
RankingLogic.GetMinorRankData = function(minorLevel)
  loginfo("RankingLogic.GetMinorRankData", minorLevel)
  minorLevel = minorLevel or Server.RankingServer:GetMinorLevel()
  return Module.Ranking.Config.RankingMinorRanksTable[minorLevel]
end

-- Original source @RankingLogic.lua, lines 120-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMajorRankData]
RankingLogic.GetMajorRankData = function(majorLevel)
  majorLevel = majorLevel or Server.RankingServer:GetMajorLevel()
  return Module.Ranking.Config.RankingMajorRanksTable[majorLevel]
end

-- Original source @RankingLogic.lua, lines 126-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMinorDataByScore]
RankingLogic.GetMinorDataByScore = function(score)
  score = score or Server.RankingServer:GetRankScore()
  for k, v in pairs(Module.Ranking.Config.RankingMinorRanksTable) do
    if score >= v.MinScore and score <= v.MaxScore then
      return v
    elseif score >= v.MinScore and v.StarsDivided == -1 then
      return v
    end
  end
  return Module.Ranking.Config.RankingMinorRanksTable[1]
end

-- Original source @RankingLogic.lua, lines 138-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMinorDataByMajor]
RankingLogic.GetMinorDataByMajor = function(majorLevel)
  majorLevel = majorLevel or Server.RankingServer:GetMajorLevel()
  for k, v in pairs(RankingLogic.GetSortedMinorTable() or {}) do
    if v.MajorRankEnlisted == majorLevel then
      return v
    end
  end
end

-- Original source @RankingLogic.lua, lines 148-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMinorIndexByScore]
RankingLogic.GetMinorIndexByScore = function(score)
  loginfo("RankingLogic.GetMinorIndexByScore", score)
  score = score or Server.RankingServer:GetRankScore()
  if not Module.Ranking.Field:GetMajorLevel2MinorList() then
    local majorLevel2MinorList = {}
    for k, v in pairs(RankingLogic.GetSortedMinorTable() or {}) do
      if not majorLevel2MinorList[v.MajorRankEnlisted] then
        majorLevel2MinorList[v.MajorRankEnlisted] = {}
      end
      table.insert(majorLevel2MinorList[v.MajorRankEnlisted], k)
    end
    Module.Ranking.Field:SetMajorLevel2MinorList(majorLevel2MinorList)
  end
  local majorLevel2MinorList = Module.Ranking.Field:GetMajorLevel2MinorList()
  local minorData = RankingLogic.GetMinorDataByScore(score)
  if minorData and majorLevel2MinorList[minorData.MajorRankEnlisted] then
    return majorLevel2MinorList[minorData.MajorRankEnlisted][#majorLevel2MinorList[minorData.MajorRankEnlisted]] - minorData.MinorRankID + 1
  else
    return 1
  end
end

-- Original source @RankingLogic.lua, lines 170-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMinorIndexByMinor]
RankingLogic.GetMinorIndexByMinor = function(minorLevel)
  loginfo("RankingLogic.GetMinorIndexByMinor", minorLevel)
  minorLevel = minorLevel or Server.RankingServer:GetMinorLevel()
  if not Module.Ranking.Field:GetMajorLevel2MinorList() then
    local majorLevel2MinorList = {}
    for k, v in pairs(RankingLogic.GetSortedMinorTable() or {}) do
      if not majorLevel2MinorList[v.MajorRankEnlisted] then
        majorLevel2MinorList[v.MajorRankEnlisted] = {}
      end
      table.insert(majorLevel2MinorList[v.MajorRankEnlisted], k)
    end
    Module.Ranking.Field:SetMajorLevel2MinorList(majorLevel2MinorList)
  end
  local minorData = RankingLogic.GetMinorRankData(minorLevel)
  local majorLevel2MinorList = Module.Ranking.Field:GetMajorLevel2MinorList()
  if minorData and majorLevel2MinorList[minorData.MajorRankEnlisted] then
    return majorLevel2MinorList[minorData.MajorRankEnlisted][#majorLevel2MinorList[minorData.MajorRankEnlisted]] - minorData.MinorRankID + 1
  else
    return 1
  end
end

-- Original source @RankingLogic.lua, lines 199-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetSortedMinorTable]
RankingLogic.GetSortedMinorTable = function()
  if not Module.Ranking.Field:GetSortedMinorTable() then
    local sortedMinorTable = {}
    for k, v in pairs(Module.Ranking.Config.RankingMinorRanksTable) do
      local snapshot = {}
      slua.batchReadStruct2Table(v, snapshot, _RankingMinorFieldNames, _RankingMinorFieldKeys)
      table.insert(sortedMinorTable, snapshot)
    end
    table.sort(sortedMinorTable, function(a, b)
      return a.MinScore < b.MinScore
    end)
    Module.Ranking.Field:SetSortedMinorTable(sortedMinorTable)
  end
  return Module.Ranking.Field:GetSortedMinorTable()
end

-- Original source @RankingLogic.lua, lines 217-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetStarNumByScore]
RankingLogic.GetStarNumByScore = function(score)
  loginfo("RankingLogic.GetStarNumByScore", score)
  score = score or Server.RankingServer:GetRankScore()
  local rankData = RankingLogic.GetMinorDataByScore(score)
  if rankData then
    local scoreOver = score - rankData.MinScore
    local scoreRange = rankData.MaxScore - rankData.MinScore
    local starNum = 1
    if rankData.StarsDivided == -1 then
      local rankConstant = Module.Ranking:GetRankConstant()
      starNum = math.ceil((scoreOver + 1) / rankConstant)
      starNum = math.max(starNum, 1)
    else
      starNum = math.ceil(scoreOver / (scoreRange / rankData.StarsDivided))
      starNum = math.max(starNum, 1)
    end
    return starNum
  else
    logerror("RankingLogic.GetStarNumByScore rankData is nil!!!")
    return 1
  end
end

-- Original source @RankingLogic.lua, lines 241-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetLastStarPercentByScore]
RankingLogic.GetLastStarPercentByScore = function(score)
  loginfo("RankingLogic.GetLastStarPercentByScore", score)
  score = score or Server.RankingServer:GetRankScore()
  local rankData = RankingLogic.GetMinorDataByScore(score)
  if rankData then
    if rankData.StarsDivided == -1 then
      local rankConstant = Module.Ranking:GetRankConstant()
      local scoreOver = score - rankData.MinScore
      local scoreRemain = scoreOver % rankConstant
      return scoreRemain / rankConstant
    else
      local scoreOver = score - rankData.MinScore
      local scoreRange = rankData.MaxScore - rankData.MinScore
      local scoreAverage = scoreRange / rankData.StarsDivided
      local starNum = RankingLogic.GetStarNumByScore(score)
      local numScore = starNum * scoreAverage
      local lackScore = numScore - scoreOver
      local remainScore = scoreAverage - lackScore
      return remainScore / scoreAverage
    end
  else
    logerror("RankingLogic.GetStarPercentByScore rankData is nil!!!")
    return 1
  end
end

-- Original source @RankingLogic.lua, lines 267-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetRankIconByScore]
RankingLogic.GetRankIconByScore = function(score)
  score = score or Server.RankingServer:GetRankScore()
  local minorData = RankingLogic.GetMinorDataByScore(score) or {}
  local majorData = RankingLogic.GetMajorRankData(minorData.MajorRankEnlisted)
  local majorNormal = string.format(Module.Ranking.Config.RankIconPath.MajorNormal, majorData.RankIcon, majorData.RankIcon)
  local majorAbbr = string.format(Module.Ranking.Config.RankIconPath.MajorAbbr, majorData.RankABBRICon, majorData.RankABBRICon)
  local minorNormal = string.format(Module.Ranking.Config.RankIconPath.MinorNormal, minorData.RankIconSmall, minorData.RankIconSmall)
  local minorAbbr = string.format(Module.Ranking.Config.RankIconPath.MinorAbbr, minorData.RankIconAbbrNumber, minorData.RankIconAbbrNumber)
  return {
    majorNormal = majorNormal,
    majorAbbr = majorAbbr,
    minorNormal = minorNormal,
    minorAbbr = minorAbbr
  }
end

-- Original source @RankingLogic.lua, lines 278-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMajorNormalIconByScore]
RankingLogic.GetMajorNormalIconByScore = function(score)
  loginfo("RankingLogic.GetMajorNormalIconByScore", score)
  return RankingLogic.GetRankIconByScore(score).majorNormal
end

-- Original source @RankingLogic.lua, lines 283-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMajorAbbrIconByScore]
RankingLogic.GetMajorAbbrIconByScore = function(score)
  loginfo("RankingLogic.GetMajorAbbrIconByScore", score)
  return RankingLogic.GetRankIconByScore(score).majorAbbr
end

-- Original source @RankingLogic.lua, lines 288-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMinorNormalIconByScore]
RankingLogic.GetMinorNormalIconByScore = function(score)
  loginfo("RankingLogic.GetMinorNormalIconByScore", score)
  return RankingLogic.GetRankIconByScore(score).minorNormal
end

-- Original source @RankingLogic.lua, lines 293-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMinorAbbrIconByScore]
RankingLogic.GetMinorAbbrIconByScore = function(score)
  loginfo("RankingLogic.GetMinorAbbrIconByScore", score)
  return RankingLogic.GetRankIconByScore(score).minorAbbr
end

-- Original source @RankingLogic.lua, lines 298-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetLevelRewardsInfo]
RankingLogic.GetLevelRewardsInfo = function(majorLevel)
  loginfo("RankingLogic.GetLevelRewardsInfo", majorLevel)
  majorLevel = majorLevel or Server.RankingServer:GetMajorLevel()
  local seasonConfigRow = RankingLogic.GetRankSeasonConfigBySerial(Server.RankingServer:GetCurSerial())
  local seasonNo = seasonConfigRow and seasonConfigRow.ID or 0
  local rewardLevel2InfoMap = {}
  for k, v in pairs(RankingLogic.GetCurSeasonRewardsTable() or {}) do
    rewardLevel2InfoMap[v.ConnectedMajorRank] = v
  end
  return rewardLevel2InfoMap[majorLevel]
end

-- Original source @RankingLogic.lua, lines 311-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetMaxRewardsInfo]
RankingLogic.GetMaxRewardsInfo = function()
  loginfo("RankingLogic.GetMaxRewardsInfo")
  local sortedRewardsTable = RankingLogic.GetSortedRewardsTable()
  return sortedRewardsTable[#sortedRewardsTable]
end

-- Original source @RankingLogic.lua, lines 317-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetSeasonalRewardsInfo]
RankingLogic.GetSeasonalRewardsInfo = function(majorLevel)
  loginfo("RankingLogic.GetSeasonalRewardsInfo", majorLevel)
  for k, v in pairs(Module.Ranking.Config.RankingRankRewardsSeasonalTable or {}) do
    if v.ConnectedMajorRank == majorLevel then
      return v
    end
  end
end

-- Original source @RankingLogic.lua, lines 326-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:ParseRewardStr]
RankingLogic.ParseRewardStr = function(rewardStr)
  loginfo("RankingLogic.ParseRewardStr", rewardStr)
  local strList = string.split(rewardStr or "", ":")
  local idStr = strList[1] or "0"
  local numStr = strList[2] or "0"
  return tonumber(idStr), tonumber(numStr)
end

-- Original source @RankingLogic.lua, lines 334-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetCurSeasonRewardsTable]
RankingLogic.GetCurSeasonRewardsTable = function()
  local curSerial = Server.RankingServer:GetCurSerial()
  local seasonConfigRow = RankingLogic.GetRankSeasonConfigBySerial(curSerial)
  local curSeasonNo = seasonConfigRow and seasonConfigRow.ID
  local curSeasonRewardsList = {}
  for k, v in pairs(Module.Ranking.Config.RankingRankRewardsTable or {}) do
    if v.SeasonNo == curSeasonNo then
      table.insert(curSeasonRewardsList, v)
    end
  end
  table.sort(curSeasonRewardsList, function(a, b)
    return a.ConnectedMajorRank < b.ConnectedMajorRank
  end)
  local curSeasonRewardsTable = {}
  local index = 1
  for k, v in pairs(curSeasonRewardsList or {}) do
    curSeasonRewardsTable[index] = v
    index = index + 1
  end
  return curSeasonRewardsTable
end

-- Original source @RankingLogic.lua, lines 354-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetSortedRewardsTable]
RankingLogic.GetSortedRewardsTable = function()
  local sortedRewardsTable = {}
  for k, v in pairs(RankingLogic.GetCurSeasonRewardsTable() or {}) do
    table.insert(sortedRewardsTable, v)
  end
  table.sort(sortedRewardsTable, function(a, b)
    return a.ConnectedMajorRank < b.ConnectedMajorRank
  end)
  return sortedRewardsTable
end

-- Original source @RankingLogic.lua, lines 363-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetRankConstant]
RankingLogic.GetRankConstant = function()
  loginfo("RankingLogic.GetRankConstant")
  return tonumber(Module.Ranking.Config.RankingRankConstantsTable[1].Value) or 50
end

-- Original source @RankingLogic.lua, lines 369-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetRankSeasonConfigBySerial]
RankingLogic.GetRankSeasonConfigBySerial = function(serial)
  serial = serial or Server.RankingServer:GetCurSerial()
  for k, v in pairs(Module.Ranking.Config.RankingSeasonInfoTable or {}) do
    if v.Index == serial then
      return v
    end
  end
end

-- Original source @RankingLogic.lua, lines 378-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetCurRankSeasonID]
RankingLogic.GetCurRankSeasonID = function()
  loginfo("RankingLogic.GetCurRankSeasonID")
  local serial = Server.RankingServer:GetCurSerial()
  for k, v in pairs(Module.Ranking.Config.seasonData or {}) do
    if v.Index == serial then
      return v.ID
    end
  end
end

-- Original source @RankingLogic.lua, lines 388-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetDefinedMaxMajorLevel]
RankingLogic.GetDefinedMaxMajorLevel = function()
  if not Module.Ranking.Field:GetDefinedMaxMajorLevel() then
    local definedMaxMajorLevel = 0
    for k, v in pairs(Module.Ranking.Config.RankingMajorRanksTable) do
      if definedMaxMajorLevel < v.MajorRankID then
        definedMaxMajorLevel = v.MajorRankID
      end
    end
    Module.Ranking.Field:SetDefinedMaxMajorLevel(definedMaxMajorLevel)
  end
  return Module.Ranking.Field:GetDefinedMaxMajorLevel()
end

-- Original source @RankingLogic.lua, lines 401-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:PrintTables]
RankingLogic.PrintTables = function()
  loginfo("RankingLogic.PrintTables, RankingMinorRanksTable")
  for k, v in pairs(Module.Ranking.Config.RankingMinorRanksTable or {}) do
    loginfo(v.MinorRankID, v.MajorRankEnlisted, v.MinScore, v.MaxScore, v.RankName, v.RankIconSmall, v.RankIconAbbrNumber, v.RankDesciption, v.StarsDivided)
  end
  loginfo("RankingLogic.PrintTables, RankingMajorRanksTable")
  for k, v in pairs(Module.Ranking.Config.RankingMajorRanksTable or {}) do
    loginfo(v.MajorRankID, v.MajorRankName, v.RankIcon, v.RankABBRICon)
  end

  local function fTransArrytoStr(strArray)
    local rewardStr = ""
    local index = 1
    for i, j in pairs(strArray or {}) do
      local symbol = index ~= 1 and "," or ""
      rewardStr = string.format("%s%s%s", rewardStr, symbol, j)
      index = index + 1
    end
    return rewardStr
  end

  loginfo("RankingLogic.PrintTables, RankingRankRewardsTable")
  for k, v in pairs(Module.Ranking.Config.RankingRankRewardsTable or {}) do
    local rewardStr = fTransArrytoStr(v.Rewards)
    loginfo(v.RewardID, v.ConnectedMajorRank, v.GamesRequired, v.SeasonNo, rewardStr)
  end
  loginfo([[

  RankingLogic.PrintTables, RankingRankConstantsTable]])
  for k, v in pairs(Module.Ranking.Config.RankingRankConstantsTable or {}) do
    loginfo(v.ConstantID, v.Value)
  end
  loginfo([[

  RankingLogic.PrintTables, RankingSeasonInfoTable]])
  for k, v in pairs(Module.Ranking.Config.RankingSeasonInfoTable or {}) do
    loginfo(v.ID, v.Index, v.SeasonName, v.SeasonDesc, v.StartTime, v.EndTime, v.UIStartTime, v.UIEndTime, v.StopMatchTime, v.RankShopTitle)
    loginfo(v.CoreURL, v.CoreID, v.CoreRank, v.PeakRanksCoreURL, v.PeakRanksCoreID, v.PeakRanksCoreRank)
  end
  loginfo("RankingLogic.PrintTables, PeakMinorRanksTable")
  for k, v in pairs(Module.Ranking.Config.PeakMinorRanksTable or {}) do
    loginfo(v.MinorRankID, v.MajorRankID, v.MinScore, v.MaxScore, v.RankName, v.RankDesciption, v.StarsDivided, v.RankShieldLimitTime, v.MinTeamRanks, v.MaxTeamRanks, v.GameBet)
  end
  loginfo("RankingLogic.PrintTables, PeakMajorRanksTable")
  for k, v in pairs(Module.Ranking.Config.PeakMajorRanksTable or {}) do
    loginfo(v.MajorRankID, v.MajorRankName)
  end
  loginfo("RankingLogic.PrintTables, PeakRankRewardsTable")
  for k, v in pairs(Module.Ranking.Config.PeakRankRewardsTable or {}) do
    local rewardStr = fTransArrytoStr(v.Rewards)
    loginfo(v.RewardID, v.MajorRankID, v.GamesRequired, v.SeasonID, rewardStr)
  end
  loginfo([[

  RankingLogic.PrintTables, PeakRankConstantsTable]])
  for k, v in pairs(Module.Ranking.Config.PeakRankConstantsTable or {}) do
    loginfo(v.ConsID, v.ConsName, v.Value)
  end
end

-- Original source @RankingLogic.lua, lines 468-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:IsInSeasonInitProtectTime]
RankingLogic.IsInSeasonInitProtectTime = function()
  loginfo("RankingLogic.IsInSeasonInitProtectTime")
  local curTime = Facade.ClockManager:GetLocalTimestamp()
  local newSeasonComingTime = Module.Ranking.Field:GetNewSeasonComingTime()
  if newSeasonComingTime and curTime >= newSeasonComingTime and curTime <= newSeasonComingTime + 10 then
    return true, newSeasonComingTime + 10 - curTime
  else
    return false
  end
end

-- Original source @RankingLogic.lua, lines 479-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetSeasonRemainTime]
RankingLogic.GetSeasonRemainTime = function()
  loginfo("RankingLogic.GetSeasonRemainTime")
  return TimeUtil.GetSecondsFormatDDHHMMSS(math.max(0, Server.RankingServer:GetUIEndTime() - Facade.ClockManager:GetLocalTimestamp()))
end

-- Original source @RankingLogic.lua, lines 484-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetIsShowingSeasonRestartWindow]
RankingLogic.GetIsShowingSeasonRestartWindow = function()
  return Module.Ranking.Field:GetIsShowingSeasonRestartWindow()
end

-- Original source @RankingLogic.lua, lines 488-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:SetIsShowingSeasonRestartWindow]
RankingLogic.SetIsShowingSeasonRestartWindow = function(isShowingSeasonRestartWindow)
  Module.Ranking.Field:SetIsShowingSeasonRestartWindow(isShowingSeasonRestartWindow)
end

-- Original source @RankingLogic.lua, lines 496-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakMinorRankData]
RankingLogic.GetPeakMinorRankData = function(minorLevel)
  minorLevel = minorLevel or Server.RankingServer:GetPeakMinorLevel()
  return Module.Ranking.Config.PeakMinorRanksTable[minorLevel]
end

-- Original source @RankingLogic.lua, lines 501-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakMajorRankData]
RankingLogic.GetPeakMajorRankData = function(majorLevel)
  majorLevel = majorLevel or Server.RankingServer:GetPeakMajorLevel()
  return Module.Ranking.Config.PeakMajorRanksTable[majorLevel]
end

-- Original source @RankingLogic.lua, lines 508-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakMinorDataByScore]
RankingLogic.GetPeakMinorDataByScore = function(score)
  score = score or Server.RankingServer:GetPeakRankScore()
  for k, v in pairs(RankingLogic.GetPeakSortedMinorTable()) do
    if score >= v.MinScore and score <= v.MaxScore then
      return v
    elseif score >= v.MinScore and v.StarsDivided == -1 then
      return v
    end
  end
  logerror("RankingLogic.GetPeakMinorDataByScore, rankData is nil!!!", score)
  return RankingLogic.GetPeakSortedMinorTable()[1]
end

-- Original source @RankingLogic.lua, lines 523-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakMinorDataByMajor]
RankingLogic.GetPeakMinorDataByMajor = function(majorLevel)
  majorLevel = majorLevel or Server.RankingServer:GetPeakMajorLevel()
  for k, v in pairs(RankingLogic.GetPeakSortedMinorTable() or {}) do
    if v.MajorRankID == majorLevel then
      return v
    end
  end
end

-- Original source @RankingLogic.lua, lines 532-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakMinorIndexByMinor]
RankingLogic.GetPeakMinorIndexByMinor = function(minorLevel)
  local minorData = RankingLogic.GetPeakMinorRankData(minorLevel)
  if not minorData then
    logerror("RankingLogic.GetPeakMinorIndexByMinor, minorData is nil!!!", minorLevel)
    return 1
  end
  local count = 0
  local index = 0
  for k, v in pairs(RankingLogic.GetPeakSortedMinorTable() or {}) do
    if v.MajorRankID == minorData.MajorRankID then
      count = count + 1
      if v.MinorRankID == minorLevel then
        index = count
      end
    end
  end
  return count - index + 1
end

-- Original source @RankingLogic.lua, lines 553-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakStarNumByScore]
RankingLogic.GetPeakStarNumByScore = function(score)
  score = score or Server.RankingServer:GetPeakRankScore()
  local rankData = RankingLogic.GetPeakMinorDataByScore(score)
  if rankData then
    local scoreOver = score - rankData.MinScore
    local starNum = 1
    if rankData.StarsDivided == -1 then
      local rankConstant = RankingLogic.GetPeakRankConstantByKey("MagicStars")
      starNum = math.ceil((scoreOver + 1) / rankConstant)
      starNum = math.max(starNum, 1)
    else
      local scoreRange = rankData.MaxScore - rankData.MinScore
      starNum = math.ceil(scoreOver / (scoreRange / rankData.StarsDivided))
      starNum = math.max(starNum, 1)
    end
    return starNum
  else
    logerror("RankingLogic.GetPeakStarNumByScore rankData is nil!!!")
    return 1
  end
end

-- Original source @RankingLogic.lua, lines 575-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakLastStarPercentByScore]
RankingLogic.GetPeakLastStarPercentByScore = function(score)
  score = score or Server.RankingServer:GetPeakRankScore()
  local rankData = RankingLogic.GetPeakMinorDataByScore(score)
  if rankData then
    if rankData.StarsDivided == -1 then
      local rankConstant = RankingLogic.GetPeakRankConstantByKey("MagicStars")
      local scoreOver = score - rankData.MinScore
      local scoreRemain = scoreOver % rankConstant
      return scoreRemain / rankConstant
    else
      local scoreOver = score - rankData.MinScore
      local scoreRange = rankData.MaxScore - rankData.MinScore
      local scoreAverage = scoreRange / rankData.StarsDivided
      local starNum = RankingLogic.GetPeakStarNumByScore(score)
      local numScore = starNum * scoreAverage
      local lackScore = numScore - scoreOver
      local remainScore = scoreAverage - lackScore
      return remainScore / scoreAverage
    end
  else
    logerror("RankingLogic.GetPeakLastStarPercentByScore rankData is nil!!!", score)
    return 1
  end
end

-- Original source @RankingLogic.lua, lines 600-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakRankIconByScore]
RankingLogic.GetPeakRankIconByScore = function(score)
  score = score or Server.RankingServer:GetPeakRankScore()
  local minorData = RankingLogic.GetPeakMinorDataByScore(score) or {}
  local majorData = RankingLogic.GetPeakMajorRankData(minorData.MajorRankID or 0) or {}
  local majorNormal = string.format(Module.Ranking.Config.PeakRankIconPath.MajorNormal, majorData.RankIcon or "", majorData.RankIcon or "")
  local majorAbbr = string.format(Module.Ranking.Config.PeakRankIconPath.MajorAbbr, majorData.SmallRankIcon or "", majorData.SmallRankIcon or "")
  local minorNormal = string.format(Module.Ranking.Config.PeakRankIconPath.MinorNormal, minorData.RankIconNum or "", minorData.RankIconNum or "")
  local minorAbbr = string.format(Module.Ranking.Config.PeakRankIconPath.MinorAbbr, minorData.SmallRankIconNum or "", minorData.SmallRankIconNum or "")
  return {
    majorNormal = majorNormal,
    majorAbbr = majorAbbr,
    minorNormal = minorNormal,
    minorAbbr = minorAbbr
  }
end

-- Original source @RankingLogic.lua, lines 612-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakDefinedMaxMajorLevel]
RankingLogic.GetPeakDefinedMaxMajorLevel = function()
  if not Module.Ranking.Field:GetPeakDefinedMaxMajorLevel() then
    local definedMaxMajorLevel = 0
    for k, v in pairs(Module.Ranking.Config.PeakMajorRanksTable) do
      if definedMaxMajorLevel < v.MajorRankID then
        definedMaxMajorLevel = v.MajorRankID
      end
    end
    Module.Ranking.Field:SetPeakDefinedMaxMajorLevel(definedMaxMajorLevel)
  end
  return Module.Ranking.Field:GetPeakDefinedMaxMajorLevel()
end

-- Original source @RankingLogic.lua, lines 625-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakRankConstantByKey]
RankingLogic.GetPeakRankConstantByKey = function(key)
  for k, v in pairs(Module.Ranking.Config.PeakRankConstantsTable or {}) do
    if v.ConsName == key then
      return tonumber(v.Value or 0)
    end
  end
  logerror("RankingLogic.GetPeakRankConstantByKey, key not found!!!", key)
  return 0
end

-- Original source @RankingLogic.lua, lines 635-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakSortedRewardsTable]
RankingLogic.GetPeakSortedRewardsTable = function()
  local sortedRewardsTable = {}
  for k, v in pairs(RankingLogic.GetPeakCurSeasonRewardsTable() or {}) do
    table.insert(sortedRewardsTable, v)
  end
  table.sort(sortedRewardsTable, function(a, b)
    return a.MajorRankID < b.MajorRankID
  end)
  return sortedRewardsTable
end

-- Original source @RankingLogic.lua, lines 644-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakCurSeasonRewardsTable]
RankingLogic.GetPeakCurSeasonRewardsTable = function()
  local curSerial = Server.RankingServer:GetCurSerial()
  local seasonConfigRow = RankingLogic.GetRankSeasonConfigBySerial(curSerial)
  local curSeasonNo = seasonConfigRow and seasonConfigRow.ID
  local curSeasonRewardsList = {}
  for k, v in pairs(Module.Ranking.Config.PeakRankRewardsTable or {}) do
    if v.SeasonID == curSeasonNo then
      table.insert(curSeasonRewardsList, v)
    end
  end
  table.sort(curSeasonRewardsList, function(a, b)
    return a.MajorRankID < b.MajorRankID
  end)
  local curSeasonRewardsTable = {}
  local index = 1
  for k, v in pairs(curSeasonRewardsList or {}) do
    curSeasonRewardsTable[index] = v
    index = index + 1
  end
  if table.nums(curSeasonRewardsTable) == 0 then
    logerror("RankingLogic.GetPeakCurSeasonRewardsTable, curSeasonRewardsTable is empty!!!", curSerial, seasonConfigRow, curSeasonNo)
  end
  return curSeasonRewardsTable
end

-- Original source @RankingLogic.lua, lines 675-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakSortedMinorTable]
RankingLogic.GetPeakSortedMinorTable = function()
  if not Module.Ranking.Field:GetPeakSortedMinorTable() then
    local sortedMinorTable = {}
    for k, v in pairs(Module.Ranking.Config.PeakMinorRanksTable) do
      local snapshot = {}
      slua.batchReadStruct2Table(v, snapshot, _PeakMinorFieldNames, _PeakMinorFieldKeys)
      table.insert(sortedMinorTable, snapshot)
    end
    table.sort(sortedMinorTable, function(a, b)
      return a.MinScore < b.MinScore
    end)
    Module.Ranking.Field:SetPeakSortedMinorTable(sortedMinorTable)
  end
  return Module.Ranking.Field:GetPeakSortedMinorTable()
end

-- Original source @RankingLogic.lua, lines 693-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakLevelRewardsInfo]
RankingLogic.GetPeakLevelRewardsInfo = function(majorLevel)
  majorLevel = majorLevel or Server.RankingServer:GetPeakMajorLevel()
  local rewardLevel2InfoMap = {}
  for k, v in pairs(RankingLogic.GetPeakCurSeasonRewardsTable() or {}) do
    rewardLevel2InfoMap[v.MajorRankID] = v
  end
  return rewardLevel2InfoMap[majorLevel]
end

-- Original source @RankingLogic.lua, lines 702-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:IsPeakUnlocked]
RankingLogic.IsPeakUnlocked = function()
  local requiredSeasonLevel = 60
  local isUnlock = requiredSeasonLevel <= Server.RoleInfoServer.seasonLevel
  local unlockDescSeasonLevel = StringUtil.Key2StrFormat(Module.Ranking.Config.Loc.PeakUnlockSeasonLevel, {level = requiredSeasonLevel})
  local unlockDesc = StringUtil.Key2StrFormat(Module.Ranking.Config.Loc.PeakUnlockCondition, {condition = unlockDescSeasonLevel})
  return isUnlock, unlockDesc
end

-- Original source @RankingLogic.lua, lines 710-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetPeakGameplayDescByKey]
RankingLogic.GetPeakGameplayDescByKey = function(key)
  local peakGameplayDesMap = Module.Ranking.Field:GetPeakGameplayDesMap()
  if not peakGameplayDesMap then
    peakGameplayDesMap = {}
    for k, v in pairs(Module.Ranking.Config.PeakGameplayDescriptionTable or {}) do
      peakGameplayDesMap[v.Key] = v.DesText
    end
    Module.Ranking.Field:SetPeakGameplayDesMap(peakGameplayDesMap)
  end
  return peakGameplayDesMap[key]
end

-- Original source @RankingLogic.lua, lines 722-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:SetSeasonRestartGMParam]
RankingLogic.SetSeasonRestartGMParam = function(seasonRestartGMParam)
  Module.Ranking.Field:SetSeasonRestartGMParam(seasonRestartGMParam)
end

-- Original source @RankingLogic.lua, lines 726-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingLogic][string:GetSeasonRestartGMParam]
RankingLogic.GetSeasonRestartGMParam = function()
  return Module.Ranking.Field:GetSeasonRestartGMParam()
end

return RankingLogic
