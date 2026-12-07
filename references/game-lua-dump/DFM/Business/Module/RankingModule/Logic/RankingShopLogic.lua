-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingModule.Logic.RankingShopLogic
-- Debug sources: @RankingShopLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingShopLogic = {}

-- Original source @RankingShopLogic.lua, lines 10-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingModule.Logic.RankingShopLogic][string:GetShopRefreshTimeByInterval]
RankingShopLogic.GetShopRefreshTimeByInterval = function(refreshInterval)
  loginfo("RankingShopLogic.GetShopRefreshTimeByInterval", refreshInterval)
  local refreshTime = {
    [1] = {hour = 0, min = 0},
    [2] = {
      weekDay = 1,
      hour = 0,
      min = 0
    }
  }
  if refreshTime[refreshInterval] then
    local timeInfo = refreshTime[refreshInterval]
    local yy, mm, dd, hh, mi, ss = TimeUtil.TransUnixTimestamp2YYMMDDHHMMSS(Facade.ClockManager:GetLocalTimestamp() + TimeUtil.GetTimeOffsetInSeconds())
    local endHour = timeInfo.hour
    local endMin = timeInfo.min
    local remainDay = 0
    if hh > timeInfo.hour or hh == timeInfo.hour and mi >= timeInfo.min then
      endHour = timeInfo.hour + 24
    end
    if mi >= timeInfo.min then
      endMin = timeInfo.min + 60
    end
    if timeInfo.weekDay then
      local endWeekday = timeInfo.weekDay
      local weekDay = TimeUtil.GetWeekdayByTimestamp(Facade.ClockManager:GetLocalTimestamp())
      if weekDay > timeInfo.weekDay or weekDay == timeInfo.weekDay and hh > timeInfo.hour or weekDay == timeInfo.weekDay and hh == timeInfo.hour and mi >= timeInfo.min then
        endWeekday = timeInfo.weekDay + 7
      end
      remainDay = endWeekday - weekDay
    end
    local remainHour = endHour - hh
    local remainMin = endMin - mi
    if endMin > timeInfo.min then
      remainHour = remainHour - 1
    end
    if endHour > timeInfo.hour then
      remainDay = remainDay - 1
    end
    local totalSeconds = 0
    if refreshInterval == 1 then
      totalSeconds = remainHour * 60 * 60 + remainMin * 60
      if totalSeconds == 86400 then
        totalSeconds = totalSeconds - 1
      end
    elseif refreshInterval == 2 then
      totalSeconds = remainDay * 24 * 60 * 60 + remainHour * 60 * 60 + remainMin * 60
      if totalSeconds == 604800 then
        totalSeconds = totalSeconds - 1
      end
    end
    local day, hour, min = TimeUtil.GetSecondsFormatDDHHMMSS(totalSeconds)
    return {
      day = day,
      hour = hour,
      min = min
    }
  end
end

return RankingShopLogic
