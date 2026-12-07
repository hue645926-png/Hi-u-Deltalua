-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TournamentModule.Logic.TournamentLogic
-- Debug sources: @TournamentLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TournamentLogic = {}

-- Original source @TournamentLogic.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:DoSomeThingProcess]
TournamentLogic.DoSomeThingProcess = function(...)
end

-- Original source @TournamentLogic.lua, lines 18-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:ShowMainPanelProcess]
TournamentLogic.ShowMainPanelProcess = function(fCallback, ...)
  loginfo("TournamentLogic.ShowMainPanelProcess")
  local args = {
    ...
  }
  local dafultIndex = args[1]
  if dafultIndex ~= 2 or Module.BattlefieldEntry:CheckIsCommanderExtendDownloaded() then
    local mainPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.TournamentBasePanel, fCallback, nil, ...)
    Module.Tournament.Field:SetMainPanelHandle(mainPanelHandle)
  end
end

-- Original source @TournamentLogic.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:ShowRewardPanel]
TournamentLogic.ShowRewardPanel = function(selectedMajorLevel, rankMode)
  loginfo("TournamentLogic.ShowRewardPanel", selectedMajorLevel, rankMode)
  Facade.UIManager:AsyncShowUI(UIName2ID.TournamentRewardPanel, nil, nil, selectedMajorLevel, rankMode)
end

-- Original source @TournamentLogic.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:OnMainPanelCreateFinished]
TournamentLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Tournament.Field:SetMainPanel(uiIns)
end

-- Original source @TournamentLogic.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:CloseMainPanelProcess]
TournamentLogic.CloseMainPanelProcess = function()
  Facade.UIManager:CloseUIByHandle(Module.Tournament.Field:GetMainPanelHandle())
end

-- Original source @TournamentLogic.lua, lines 42-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:IsTournamentUnlocked]
TournamentLogic.IsTournamentUnlocked = function()
  loginfo("TournamentLogic.IsTournamentUnlocked")
  local isUnlocked = Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleScoreMP)
  local unlockInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleScoreMP)
  local unlocktips = unlockInfo and unlockInfo.unlocktips or "?"
  return isUnlocked, unlocktips
end

-- Original source @TournamentLogic.lua, lines 51-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetRankDataByMinor]
TournamentLogic.GetRankDataByMinor = function(minorLevel, serial)
  minorLevel = minorLevel or Server.TournamentServer:GetMinorLevel()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local tierTable = TournamentLogic.GetTierTableBySerial(serial)
  return tierTable and tierTable[minorLevel]
end

-- Original source @TournamentLogic.lua, lines 59-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetRankDataByMajor]
TournamentLogic.GetRankDataByMajor = function(majorLevel, serial)
  majorLevel = majorLevel or Server.TournamentServer:GetMajorLevel()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local sortedMinorTable = TournamentLogic.GetSortedMinorTable(serial)
  for k, v in pairs(sortedMinorTable) do
    if majorLevel == v.TierTypeID then
      return v
    end
  end
end

-- Original source @TournamentLogic.lua, lines 71-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetRankDataByScore]
TournamentLogic.GetRankDataByScore = function(score, serial)
  score = score or Server.TournamentServer:GetRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local sortedMinorTable = TournamentLogic.GetSortedMinorTable(serial)
  local minorData = sortedMinorTable[1]
  for k, v in pairs(sortedMinorTable) do
    if score >= v.MinPoint then
      minorData = v
    elseif score < v.MinPoint then
      break
    end
  end
  return minorData
end

-- Original source @TournamentLogic.lua, lines 86-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetTierTableBySerial]
TournamentLogic.GetTierTableBySerial = function(serial)
  serial = serial or Server.TournamentServer:GetCurSerial()
  local tierTable = {}
  for k, v in pairs(Module.Tournament.Config.TournamentTierTable or {}) do
    if table.contains(v.SeasonID or {}, serial) then
      tierTable[v.ID] = v
    end
  end
  return tierTable
end

-- Original source @TournamentLogic.lua, lines 97-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetMinorIndexByScore]
TournamentLogic.GetMinorIndexByScore = function(score, serial)
  loginfo("TournamentLogic.GetMinorIndexByScore", score, serial)
  score = score or Server.TournamentServer:GetRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local minorData = TournamentLogic.GetRankDataByScore(score, serial)
  local minorIdReverseList = {}
  for k, v in pairs(TournamentLogic.GetSortedMinorTable(serial) or {}) do
    if minorData and v.TierTypeID == minorData.TierTypeID then
      table.insert(minorIdReverseList, 1, v.ID)
    end
  end
  for k, v in pairs(minorIdReverseList) do
    if minorData and v == minorData.ID then
      return k
    end
  end
  return 1
end

-- Original source @TournamentLogic.lua, lines 116-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetMinorIndexByMinor]
TournamentLogic.GetMinorIndexByMinor = function(minorLevel, serial)
  loginfo("TournamentLogic.GetMinorIndexByMinor", minorLevel, serial)
  minorLevel = minorLevel or Server.TournamentServer:GetMinorLevel()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local minorData = TournamentLogic.GetRankDataByMinor(minorLevel, serial)
  local minorIdReverseList = {}
  for k, v in pairs(TournamentLogic.GetSortedMinorTable(serial) or {}) do
    if minorData and v.TierTypeID == minorData.TierTypeID then
      table.insert(minorIdReverseList, 1, v.ID)
    end
  end
  for k, v in pairs(minorIdReverseList) do
    if minorData and v == minorData.ID then
      return k
    end
  end
  return 1
end

-- Original source @TournamentLogic.lua, lines 135-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetStarNumByScore]
TournamentLogic.GetStarNumByScore = function(score, serial)
  loginfo("TournamentLogic.GetStarNumByScore", score, serial)
  score = score or Server.TournamentServer:GetRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local rankData = TournamentLogic.GetRankDataByScore(score, serial)
  if rankData then
    local scoreOver = score - rankData.MinPoint
    local starNum = 1
    local starsDivided = rankData.StarsDivided or 1
    if starsDivided == -1 then
      local rankConstant = Module.Tournament:GetRankConstant()
      starNum = math.ceil((scoreOver + 1) / rankConstant)
      starNum = math.max(starNum, 1)
    else
      local nextRankData = TournamentLogic.GetNextRankDataByScore(score, serial)
      local maxPoint = nextRankData and nextRankData.MinPoint or score
      local scoreRange = maxPoint - rankData.MinPoint
      starNum = math.ceil(scoreOver / (scoreRange / starsDivided))
      starNum = math.max(starNum, 1)
    end
    return starNum
  else
    logerror("TournamentLogic.GetStarNumByScore rankData is nil!!!")
    return 1
  end
end

-- Original source @TournamentLogic.lua, lines 164-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetLastStarPercentByScore]
TournamentLogic.GetLastStarPercentByScore = function(score, serial)
  loginfo("TournamentLogic.GetLastStarPercentByScore", score, serial)
  score = score or Server.TournamentServer:GetRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local rankData = TournamentLogic.GetRankDataByScore(score, serial)
  if rankData then
    local starsDivided = rankData.StarsDivided or 1
    if starsDivided == -1 then
      local rankConstant = Module.Tournament:GetRankConstant()
      local scoreOver = score - rankData.MinPoint
      local scoreRemain = scoreOver % rankConstant
      return scoreRemain / rankConstant
    else
      local nextRankData = TournamentLogic.GetNextRankDataByScore(score, serial)
      local maxPoint = nextRankData and nextRankData.MinPoint or score
      local scoreOver = score - rankData.MinPoint
      local scoreRange = maxPoint - rankData.MinPoint
      local scoreAverage = scoreRange / starsDivided
      local starNum = TournamentLogic.GetStarNumByScore(score, serial)
      local numScore = starNum * scoreAverage
      local lackScore = numScore - scoreOver
      local remainScore = scoreAverage - lackScore
      return remainScore / scoreAverage
    end
  else
    logerror("TournamentLogic.GetLastStarPercentByScore rankData is nil!!!")
    return 1
  end
end

-- Original source @TournamentLogic.lua, lines 194-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetNextRankDataByScore]
TournamentLogic.GetNextRankDataByScore = function(score, serial)
  score = score or Server.TournamentServer:GetRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  for k, v in pairs(TournamentLogic.GetSortedMinorTable(serial) or {}) do
    if score < v.MinPoint then
      return v
    end
  end
end

-- Original source @TournamentLogic.lua, lines 205-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetSortedMinorTable]
TournamentLogic.GetSortedMinorTable = function(serial)
  serial = serial or Server.TournamentServer:GetCurSerial()
  local sortedMinorTable = {}
  for k, v in pairs(TournamentLogic.GetTierTableBySerial(serial) or {}) do
    table.insert(sortedMinorTable, v)
  end
  table.sort(sortedMinorTable, function(a, b)
    return a.MinPoint < b.MinPoint
  end)
  return sortedMinorTable
end

-- Original source @TournamentLogic.lua, lines 215-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetRankIconByScore]
TournamentLogic.GetRankIconByScore = function(score, serial)
  score = score or Server.TournamentServer:GetRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local rankData = TournamentLogic.GetRankDataByScore(score, serial) or {}
  return {
    majorNormal = rankData.BadgeIcon,
    majorAbbr = rankData.BadgeIconThumbnail,
    minorNormal = rankData.BadgeMinIcon,
    minorAbbr = rankData.BadgeMinIconThumbnail
  }
end

-- Original source @TournamentLogic.lua, lines 223-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetTitleInfoBySubScore]
TournamentLogic.GetTitleInfoBySubScore = function(subScore)
  loginfo("TournamentLogic.GetTitleInfoBySubScore")
  local sortedTitleTable = TournamentLogic.GetSortedTitleTable()
  for k, v in pairs(sortedTitleTable) do
    if subScore.ScoreShoot >= v.Weapon and subScore.ScoreTactics >= v.Tactical and subScore.ScoreVehicle >= v.Vehicle then
      return v
    end
  end
end

-- Original source @TournamentLogic.lua, lines 233-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetSortedTitleTable]
TournamentLogic.GetSortedTitleTable = function()
  loginfo("TournamentLogic.GetSortedTitleTable")
  if not Module.Tournament.Field:GetSortedTitleTable() then
    local sortedTitleTable = {}
    for k, v in pairs(Module.Tournament.Config.TournamentTitleTable or {}) do
      table.insert(sortedTitleTable, v)
    end
    table.sort(sortedTitleTable, function(a, b)
      return a.ID > b.ID
    end)
    Module.Tournament.Field:SetSortedTitleTable(sortedTitleTable)
  end
  return Module.Tournament.Field:GetSortedTitleTable()
end

-- Original source @TournamentLogic.lua, lines 246-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetLevelRewardsInfo]
TournamentLogic.GetLevelRewardsInfo = function(majorLevel)
  loginfo("TournamentLogic.GetLevelRewardsInfo", majorLevel)
  majorLevel = majorLevel or Server.TournamentServer:GetMajorLevel()
  local rewardLevel2InfoMap = {}
  for k, v in pairs(TournamentLogic.GetCurSeasonRewardsTable() or {}) do
    rewardLevel2InfoMap[v.TierID] = v
  end
  return rewardLevel2InfoMap[majorLevel]
end

-- Original source @TournamentLogic.lua, lines 257-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetMaxRewardsInfo]
TournamentLogic.GetMaxRewardsInfo = function()
  loginfo("TournamentLogic.GetMaxRewardsInfo")
  local sortedRewardsTable = TournamentLogic.GetSortedRewardsTable()
  return sortedRewardsTable[#sortedRewardsTable]
end

-- Original source @TournamentLogic.lua, lines 263-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:ParseRewardStr]
TournamentLogic.ParseRewardStr = function(rewardStr)
  loginfo("TournamentLogic.ParseRewardStr", rewardStr)
  local strList = string.split(rewardStr or "", ":")
  local idStr = strList[1] or "0"
  local numStr = strList[2] or "0"
  return tonumber(idStr), tonumber(numStr)
end

-- Original source @TournamentLogic.lua, lines 271-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCurSeasonRewardsTable]
TournamentLogic.GetCurSeasonRewardsTable = function()
  local curSerial = Server.TournamentServer:GetCurSerial()
  if curSerial == 0 then
    logerror("TournamentLogic.GetCurSeasonRewardsTable, curSerial==0!!!")
  end
  local curSeasonRewardsList = {}
  for k, v in pairs(Module.Tournament.Config.TournamentRewardsTable or {}) do
    if v.SeasonID == curSerial then
      table.insert(curSeasonRewardsList, v)
    end
  end
  return curSeasonRewardsList
end

-- Original source @TournamentLogic.lua, lines 286-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetSortedRewardsTable]
TournamentLogic.GetSortedRewardsTable = function()
  local sortedRewardsTable = {}
  for k, v in pairs(TournamentLogic.GetCurSeasonRewardsTable() or {}) do
    table.insert(sortedRewardsTable, v)
  end
  table.sort(sortedRewardsTable, function(a, b)
    return a.TierID < b.TierID
  end)
  return sortedRewardsTable
end

-- Original source @TournamentLogic.lua, lines 295-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetRankConstant]
TournamentLogic.GetRankConstant = function()
  loginfo("TournamentLogic.GetRankConstant")
  local rankConstantRow = Module.Tournament.Config.TournamentParameterTable.StartValue
  return rankConstantRow and tonumber(rankConstantRow.Value) or 50
end

-- Original source @TournamentLogic.lua, lines 302-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetDefinedMaxMajorLevel]
TournamentLogic.GetDefinedMaxMajorLevel = function(serial)
  serial = serial or Server.TournamentServer:GetCurSerial()
  local definedMaxMajorLevel = 0
  for k, v in pairs(TournamentLogic.GetTierTableBySerial(serial) or {}) do
    if definedMaxMajorLevel < v.TierTypeID then
      definedMaxMajorLevel = v.TierTypeID
    end
  end
  return definedMaxMajorLevel
end

-- Original source @TournamentLogic.lua, lines 313-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetSeasonConfigBySerial]
TournamentLogic.GetSeasonConfigBySerial = function(serial)
  serial = serial or Server.TournamentServer:GetCurSerial() or 0
  return Module.Tournament.Config.TournamentSeasonTable[serial]
end

-- Original source @TournamentLogic.lua, lines 318-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderRankDataByMinor]
TournamentLogic.GetCommanderRankDataByMinor = function(minorLevel, serial)
  minorLevel = minorLevel or Server.TournamentServer:GetCommanderMinorLevel()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local tierTable = TournamentLogic.GetCommanderTierTableBySerial(serial)
  return tierTable and tierTable[minorLevel]
end

-- Original source @TournamentLogic.lua, lines 326-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderRankDataByMajor]
TournamentLogic.GetCommanderRankDataByMajor = function(majorLevel, serial)
  majorLevel = majorLevel or Server.TournamentServer:GetCommanderMajorLevel()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local sortedMinorTable = TournamentLogic.GetCommanderSortedMinorTable(serial)
  for k, v in pairs(sortedMinorTable) do
    if majorLevel == v.TierTypeID then
      return v
    end
  end
end

-- Original source @TournamentLogic.lua, lines 338-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderRankDataByScore]
TournamentLogic.GetCommanderRankDataByScore = function(score, serial)
  score = score or Server.TournamentServer:GetCommanderRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local sortedMinorTable = TournamentLogic.GetCommanderSortedMinorTable(serial)
  local minorData = sortedMinorTable[1]
  for k, v in pairs(sortedMinorTable) do
    if score >= v.MinPoint then
      minorData = v
    elseif score < v.MinPoint then
      break
    end
  end
  return minorData
end

-- Original source @TournamentLogic.lua, lines 353-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderTierTableBySerial]
TournamentLogic.GetCommanderTierTableBySerial = function(serial)
  serial = serial or Server.TournamentServer:GetCurSerial()
  local tierTable = {}
  for k, v in pairs(Module.Tournament.Config.CommanderTierTable or {}) do
    if table.contains(v.SeasonID or {}, serial) then
      tierTable[v.ID] = v
    end
  end
  return tierTable
end

-- Original source @TournamentLogic.lua, lines 364-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderMinorIndexByMinor]
TournamentLogic.GetCommanderMinorIndexByMinor = function(minorLevel, serial)
  loginfo("TournamentLogic.GetCommanderMinorIndexByMinor", minorLevel, serial)
  minorLevel = minorLevel or Server.TournamentServer:GetCommanderMinorLevel()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local minorData = TournamentLogic.GetCommanderRankDataByMinor(minorLevel, serial)
  local minorIdReverseList = {}
  for k, v in pairs(TournamentLogic.GetCommanderSortedMinorTable(serial) or {}) do
    if minorData and v.TierTypeID == minorData.TierTypeID then
      table.insert(minorIdReverseList, 1, v.ID)
    end
  end
  for k, v in pairs(minorIdReverseList) do
    if minorData and v == minorData.ID then
      return k
    end
  end
  return 1
end

-- Original source @TournamentLogic.lua, lines 383-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderStarNumByScore]
TournamentLogic.GetCommanderStarNumByScore = function(score, serial)
  loginfo("TournamentLogic.GetCommanderStarNumByScore", score, serial)
  score = score or Server.TournamentServer:GetCommanderRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local rankData = TournamentLogic.GetCommanderRankDataByScore(score, serial)
  if rankData then
    local scoreOver = score - rankData.MinPoint
    local starNum = 1
    local starsDivided = rankData.StarsDivided or 1
    if starsDivided == -1 then
      local rankConstant = Module.Tournament:GetCommanderRankConstant()
      starNum = math.ceil((scoreOver + 1) / rankConstant)
      starNum = math.max(starNum, 1)
    else
      local nextRankData = TournamentLogic.GetCommanderNextRankDataByScore(score, serial)
      local maxPoint = nextRankData and nextRankData.MinPoint or score
      local scoreRange = maxPoint - rankData.MinPoint
      starNum = math.ceil(scoreOver / (scoreRange / starsDivided))
      starNum = math.max(starNum, 1)
    end
    return starNum
  else
    logerror("TournamentLogic.GetCommanderStarNumByScore rankData is nil!!!")
    return 1
  end
end

-- Original source @TournamentLogic.lua, lines 412-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderLastStarPercentByScore]
TournamentLogic.GetCommanderLastStarPercentByScore = function(score, serial)
  loginfo("TournamentLogic.GetCommanderLastStarPercentByScore", score, serial)
  score = score or Server.TournamentServer:GetCommanderRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local rankData = TournamentLogic.GetCommanderRankDataByScore(score, serial)
  if rankData then
    local starsDivided = rankData.StarsDivided or 1
    if starsDivided == -1 then
      local rankConstant = Module.Tournament:GetCommanderRankConstant()
      local scoreOver = score - rankData.MinPoint
      local scoreRemain = scoreOver % rankConstant
      return scoreRemain / rankConstant
    else
      local nextRankData = TournamentLogic.GetCommanderNextRankDataByScore(score, serial)
      local maxPoint = nextRankData and nextRankData.MinPoint or score
      local scoreOver = score - rankData.MinPoint
      local scoreRange = maxPoint - rankData.MinPoint
      local scoreAverage = scoreRange / starsDivided
      local starNum = TournamentLogic.GetCommanderStarNumByScore(score, serial)
      local numScore = starNum * scoreAverage
      local lackScore = numScore - scoreOver
      local remainScore = scoreAverage - lackScore
      return remainScore / scoreAverage
    end
  else
    logerror("TournamentLogic.GetCommanderLastStarPercentByScore rankData is nil!!!")
    return 1
  end
end

-- Original source @TournamentLogic.lua, lines 442-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderNextRankDataByScore]
TournamentLogic.GetCommanderNextRankDataByScore = function(score, serial)
  score = score or Server.TournamentServer:GetCommanderRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  for k, v in pairs(TournamentLogic.GetCommanderSortedMinorTable(serial) or {}) do
    if score < v.MinPoint then
      return v
    end
  end
end

-- Original source @TournamentLogic.lua, lines 453-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderSortedMinorTable]
TournamentLogic.GetCommanderSortedMinorTable = function(serial)
  serial = serial or Server.TournamentServer:GetCurSerial()
  local sortedMinorTable = {}
  for k, v in pairs(TournamentLogic.GetCommanderTierTableBySerial(serial) or {}) do
    table.insert(sortedMinorTable, v)
  end
  table.sort(sortedMinorTable, function(a, b)
    return a.MinPoint < b.MinPoint
  end)
  return sortedMinorTable
end

-- Original source @TournamentLogic.lua, lines 463-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderRankIconByScore]
TournamentLogic.GetCommanderRankIconByScore = function(score, serial)
  score = score or Server.TournamentServer:GetCommanderRankScore()
  serial = serial or Server.TournamentServer:GetCurSerial()
  local rankData = TournamentLogic.GetCommanderRankDataByScore(score, serial) or {}
  return {
    majorNormal = rankData.BadgeIcon,
    majorAbbr = rankData.BadgeIconThumbnail,
    minorNormal = rankData.BadgeMinIcon,
    minorAbbr = rankData.BadgeMinIconThumbnail
  }
end

-- Original source @TournamentLogic.lua, lines 470-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderLevelRewardsInfo]
TournamentLogic.GetCommanderLevelRewardsInfo = function(majorLevel)
  loginfo("TournamentLogic.GetCommanderLevelRewardsInfo", majorLevel)
  majorLevel = majorLevel or Server.TournamentServer:GetCommanderMajorLevel()
  local rewardLevel2InfoMap = {}
  for k, v in pairs(TournamentLogic.GetCommanderCurSeasonRewardsTable() or {}) do
    rewardLevel2InfoMap[v.TierID] = v
  end
  return rewardLevel2InfoMap[majorLevel]
end

-- Original source @TournamentLogic.lua, lines 481-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderCurSeasonRewardsTable]
TournamentLogic.GetCommanderCurSeasonRewardsTable = function()
  local curSerial = Server.TournamentServer:GetCurSerial()
  if curSerial == 0 then
    logerror("TournamentLogic.GetCommanderCurSeasonRewardsTable, curSerial==0!!!")
  end
  local curSeasonRewardsList = {}
  for k, v in pairs(Module.Tournament.Config.CommanderRewardsTable or {}) do
    if v.SeasonID == curSerial then
      table.insert(curSeasonRewardsList, v)
    end
  end
  return curSeasonRewardsList
end

-- Original source @TournamentLogic.lua, lines 496-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderSortedRewardsTable]
TournamentLogic.GetCommanderSortedRewardsTable = function()
  local sortedRewardsTable = {}
  for k, v in pairs(TournamentLogic.GetCommanderCurSeasonRewardsTable() or {}) do
    table.insert(sortedRewardsTable, v)
  end
  table.sort(sortedRewardsTable, function(a, b)
    return a.TierID < b.TierID
  end)
  return sortedRewardsTable
end

-- Original source @TournamentLogic.lua, lines 505-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderRankConstant]
TournamentLogic.GetCommanderRankConstant = function()
  loginfo("TournamentLogic.GetCommanderRankConstant")
  local rankConstantRow = Module.Tournament.Config.CommanderParameterTable.StartValue
  return rankConstantRow and tonumber(rankConstantRow.Value) or 50
end

-- Original source @TournamentLogic.lua, lines 512-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderAbilityLevelParam]
TournamentLogic.GetCommanderAbilityLevelParam = function()
  loginfo("TournamentLogic.GetCommanderAbilityLevelParam")
  local rankConstantRow = Module.Tournament.Config.CommanderParameterTable.MedalThreshold
  local paramList = string.split(rankConstantRow and rankConstantRow.Value or "", ",")
  local newParamList = {}
  for k, v in pairs(paramList or {}) do
    table.insert(newParamList, tonumber(v))
  end
  return newParamList
end

-- Original source @TournamentLogic.lua, lines 524-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderWordParamByKey]
TournamentLogic.GetCommanderWordParamByKey = function(paramKey)
  paramKey = paramKey or ""
  local wordParamRow = Module.Tournament.Config.CommanderWordParameterTable[paramKey]
  return wordParamRow and wordParamRow.Value
end

-- Original source @TournamentLogic.lua, lines 531-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderDefinedMaxMajorLevel]
TournamentLogic.GetCommanderDefinedMaxMajorLevel = function(serial)
  serial = serial or Server.TournamentServer:GetCurSerial()
  local definedMaxMajorLevel = 0
  for k, v in pairs(TournamentLogic.GetCommanderTierTableBySerial(serial) or {}) do
    if definedMaxMajorLevel < v.TierTypeID then
      definedMaxMajorLevel = v.TierTypeID
    end
  end
  return definedMaxMajorLevel
end

-- Original source @TournamentLogic.lua, lines 542-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetCommanderSeasonConfigBySerial]
TournamentLogic.GetCommanderSeasonConfigBySerial = function(serial)
  loginfo("TournamentLogic.GetCommanderSeasonConfigBySerial", serial)
  serial = serial or Server.TournamentServer:GetCurSerial()
  return Module.Tournament.Config.CommanderSeasonTable[serial]
end

-- Original source @TournamentLogic.lua, lines 548-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:PrintTables]
TournamentLogic.PrintTables = function()
  local function fTransArrytoStr(strArray)
    local resultStr = ""
    
    local index = 1
    for k, v in pairs(strArray or {}) do
      local symbol = index ~= 1 and "," or ""
      resultStr = string.format("%s%s%s", resultStr, symbol, v)
      index = index + 1
    end
    return resultStr
  end

  loginfo("TournamentLogic.PrintTables, TournamentSeasonTable")
  for k, v in pairs(Module.Tournament.Config.TournamentSeasonTable or {}) do
    loginfo(v.ID, v.StartTime, v.EndTime, v.UIStartTime, v.UIEndTime, v.TimeDisplayDigit, v.Name, v.RankPopupExplainTips, v.TitleExplainTips, v.CoreAward, v.CoreTier, v.CoreAwardPicture)
  end
  loginfo("TournamentLogic.PrintTables, TournamentTierTable")
  for k, v in pairs(Module.Tournament.Config.TournamentTierTable or {}) do
    local seasonStr = fTransArrytoStr(v.SeasonID)
    loginfo(v.ID, v.TierTypeID, v.SubID, v.Name, v.Type, seasonStr, v.MinPoint, v.StarsDivided, v.BadgeIcon.AssetPathName, v.BadgeIconThumbnail.AssetPathName, v.BadgeMinIcon.AssetPathName, v.BadgeMinIconThumbnail.AssetPathName)
  end
  loginfo("TournamentLogic.PrintTables, TournamentRewardsTable")
  for k, v in pairs(Module.Tournament.Config.TournamentRewardsTable or {}) do
    local rewardStr = fTransArrytoStr(v.Rewards)
    local seasonRewardStr = fTransArrytoStr(v.SeasonRewards)
    loginfo(v.ID, v.TierID, v.SeasonID, v.RewardConditionPar, rewardStr, seasonRewardStr)
  end
  loginfo("TournamentLogic.PrintTables, TournamentTitleTable")
  for k, v in pairs(Module.Tournament.Config.TournamentTitleTable or {}) do
    loginfo(v.ID, v.TitleName, v.Weapon, v.Tactical, v.Vehicle)
  end
  loginfo("TournamentLogic.PrintTables, CommanderSeasonTable")
  for k, v in pairs(Module.Tournament.Config.CommanderSeasonTable or {}) do
    loginfo(v.ID, v.StartTime, v.EndTime, v.UIStartTime, v.UIEndTime, v.TimeDisplayDigit, v.Name, v.RankPopupExplainTips, v.TitleExplainTips, v.CoreAward, v.CoreTier, v.CoreAwardPicture)
  end
  loginfo("TournamentLogic.PrintTables, CommanderTierTable")
  for k, v in pairs(Module.Tournament.Config.CommanderTierTable or {}) do
    local seasonStr = fTransArrytoStr(v.SeasonID)
    loginfo(v.ID, v.TierTypeID, v.SubID, v.Name, v.Type, seasonStr, v.MinPoint, v.StarsDivided, v.BadgeIcon.AssetPathName, v.BadgeIconThumbnail.AssetPathName, v.BadgeMinIcon.AssetPathName, v.BadgeMinIconThumbnail.AssetPathName)
  end
  loginfo("TournamentLogic.PrintTables, CommanderRewardsTable")
  for k, v in pairs(Module.Tournament.Config.CommanderRewardsTable or {}) do
    local rewardStr = fTransArrytoStr(v.Rewards)
    local seasonRewardStr = fTransArrytoStr(v.SeasonRewards)
    loginfo(v.ID, v.TierID, v.SeasonID, v.RewardConditionPar, rewardStr, seasonRewardStr)
  end
end

-- Original source @TournamentLogic.lua, lines 605-614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:IsInSeasonInitProtectTime]
TournamentLogic.IsInSeasonInitProtectTime = function()
  loginfo("TournamentLogic.IsInSeasonInitProtectTime")
  local curTime = Facade.ClockManager:GetLocalTimestamp()
  local newSeasonComingTime = Module.Tournament.Field:GetNewSeasonComingTime()
  if newSeasonComingTime and curTime >= newSeasonComingTime and curTime <= newSeasonComingTime + 10 then
    return true, newSeasonComingTime + 10 - curTime
  else
    return false
  end
end

-- Original source @TournamentLogic.lua, lines 616-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:GetIsShowingSeasonRestartWindow]
TournamentLogic.GetIsShowingSeasonRestartWindow = function()
  return Module.Tournament.Field:GetIsShowingSeasonRestartWindow()
end

-- Original source @TournamentLogic.lua, lines 620-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TournamentModule.Logic.TournamentLogic][string:SetIsShowingSeasonRestartWindow]
TournamentLogic.SetIsShowingSeasonRestartWindow = function(isShowingSeasonRestartWindow)
  Module.Tournament.Field:SetIsShowingSeasonRestartWindow(isShowingSeasonRestartWindow)
end

return TournamentLogic
