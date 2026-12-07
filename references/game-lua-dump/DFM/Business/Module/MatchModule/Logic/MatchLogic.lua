-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MatchModule.Logic.MatchLogic
-- Debug sources: @MatchLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MatchLogic = {}

-- Original source @MatchLogic.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:AddListeners]
MatchLogic.AddListeners = function()
  Server.MatchServer.Events.evtJoinMatchFailed:AddListener(MatchLogic._OnJoinMatchFailed)
end

-- Original source @MatchLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:RemoveListeners]
MatchLogic.RemoveListeners = function()
  Server.MatchServer.Events.evtJoinMatchFailed:RemoveListener(MatchLogic._OnJoinMatchFailed)
end

-- Original source @MatchLogic.lua, lines 19-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetIsHighEndPlayer]
MatchLogic.GetIsHighEndPlayer = function()
  local hideScore = 3000
  local stage = 99
  local isHighEndPlayer = false
  if 3000 <= hideScore or 99 <= stage then
    isHighEndPlayer = true
  end
  return isHighEndPlayer
end

-- Original source @MatchLogic.lua, lines 30-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetMatchPredictTime]
MatchLogic.GetMatchPredictTime = function(bOriginalValue)
  local timeInfo = Server.MatchServer:GetMatchTimeInfo()
  local averageLength = 10
  if timeInfo and timeInfo.infos and timeInfo.infos[1] and timeInfo.infos[1].AvgMatchTime then
    averageLength = timeInfo.infos[1].AvgMatchTime
  else
    logerror("MatchLogic.GetMatchPredictTime match time info not valid")
  end
  if bOriginalValue then
    return averageLength
  else
    local predictLength = averageLength * 1.1
    predictLength = math.ceil(predictLength)
    return predictLength
  end
end

-- Original source @MatchLogic.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetMatchPredictTimes]
MatchLogic.GetMatchPredictTimes = function()
  local timeInfo = Server.MatchServer:GetMatchTimeInfo()
  local infos = timeInfo and timeInfo.infos
  local info = infos and infos[1]
  local timeList = info and info.EstimatedMatchingTimeList
  return timeList
end

-- Original source @MatchLogic.lua, lines 55-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetNextPredictTimeByCurTime]
MatchLogic.GetNextPredictTimeByCurTime = function(curTime)
  local timeList = MatchLogic.GetMatchPredictTimes()
  for k, v in pairs(timeList or {}) do
    if curTime < v then
      return v
    end
  end
  return timeList and timeList[#timeList]
end

-- Original source @MatchLogic.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetMaxPredictTime]
MatchLogic.GetMaxPredictTime = function()
  local timeList = MatchLogic.GetMatchPredictTimes()
  return timeList and timeList[#timeList]
end

-- Original source @MatchLogic.lua, lines 70-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetNeedPeopleNum]
MatchLogic.GetNeedPeopleNum = function()
  local timeInfo = Server.MatchServer:GetMatchTimeInfo()
  local needNum = -1
  if timeInfo and timeInfo.infos and timeInfo.infos[1] and timeInfo.infos[1].MaxPlayerNum then
    needNum = timeInfo.infos[1].MaxPlayerNum
  else
    logerror("MatchLogic.GetNeedPeopleNum match time info not valid")
  end
  return needNum
end

-- Original source @MatchLogic.lua, lines 81-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetCurrentPeopleNum]
MatchLogic.GetCurrentPeopleNum = function(matchTime)
  local realNum = 0
  local needNum = MatchLogic.GetNeedPeopleNum()
  local currentTime = matchTime
  local predictTime = MatchLogic.GetMatchPredictTime()
  local powerValue = 0.5
  local showedNum = (currentTime / predictTime) ^ powerValue * needNum
  showedNum = math.ceil(showedNum)
  local resultNum = math.max(showedNum, realNum)
  if needNum <= resultNum then
    resultNum = needNum - 1
  end
  return resultNum
end

-- Original source @MatchLogic.lua, lines 96-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:_OnJoinMatchFailed]
MatchLogic.OnJoinMatchFailed = function(errorCode, fCallback, bCustom)
  loginfo("MatchLogic._OnJoinMatchFailed", errorCode, bCustom)
  local errorStr = "?"
  if VersionUtil.IsShipping() then
    errorStr = Module.CommonTips.Config.Loc.ConnectionException
  elseif bCustom then
    errorStr = string.format("%s%s", Module.Match.Config.Loc.DsExitForException, Module.Match.Config.MatchEndNtf2StrMap[errorCode] or "Unknown")
  else
    errorStr = Module.CommonTips:GetErrCode2String(errorCode)
  end
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(errorStr, fCallback)
end

-- Original source @MatchLogic.lua, lines 112-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchLogic][string:GetMapName]
MatchLogic.GetMapName = function(armedForceMode)
  loginfo("MatchLogic.GetMapName", armedForceMode)
  local mapName = Module.BattlefieldEntry.Config.Loc.NoMap
  local armedForceMode = armedForceMode or Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    local modeList = Module.BattlefieldEntry:GetSelectedModeList()
    local mode = modeList and modeList[1]
    local matchModeId = mode and mode.match_mode_id
    local mapData = Module.BattlefieldEntry:GetMapDataByMatchId(matchModeId, Module.BattlefieldEntry:GetGroupId())
    if mapData then
      mapName = mapData.ModeName or mapName
    end
  else
    local matchMode = Server.GameModeServer:GetMatchMode()
    local matchModeId = matchMode and matchMode.match_mode_id or 0
    if matchMode and matchMode.game_rule == MatchGameRule.ArenaGameRule then
      mapName = Module.GameMode:GetGameRuleName(matchMode.game_rule)
    else
      mapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeId)
    end
  end
  return mapName
end

return MatchLogic
