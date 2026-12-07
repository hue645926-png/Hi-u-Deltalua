-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TimeUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TimeUtil = {}

-- Original source @TimeUtil.lua, lines 42-44.
-- First live path: PRIMARY._G[string:TimeUtil][string:InitTimeConfig]
TimeUtil.TimeUtil_InitTimeConfig = function()
  localizeTimeConfig = Facade.TableManager:GetTable("Localize/LocalizeTimeConfig")
end

-- Original source @TimeUtil.lua, lines 47-49.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetCurrentTime]
TimeUtil.TimeUtil_GetCurrentTime = function()
  return os.time()
end

-- Original source @TimeUtil.lua, lines 52-55.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetCurrentTimeMillis]
TimeUtil.TimeUtil_GetCurrentTimeMillis = function()
  return FDateTime.GetTimeMillis()
end

-- Original source @TimeUtil.lua, lines 58-65.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetLocalRemainTimeFormatHHMMSSString]
TimeUtil.TimeUtil_GetLocalRemainTimeFormatHHMMSSString = function(endTimestamp)
  local remainTime = endTimestamp - Facade.ClockManager:GetLocalTimestamp()
  if remainTime <= 0 then
    remainTime = 0
  end
  return TimeUtil.GetSecondsFormatHHMMSSString(remainTime)
end

-- Original source @TimeUtil.lua, lines 67-74.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetServerRemainTimeDHMSAsArray]
TimeUtil.TimeUtil_GetServerRemainTimeDHMSAsArray = function(endTimestamp)
  local remainTime = endTimestamp - Facade.ClockManager:GetServerTimestamp()
  if remainTime <= 0 then
    return {
      0,
      0,
      0,
      0
    }
  end
  local M = 60
  local H = M * 60
  local D = H * 24
  return {
    remainTime // D,
    remainTime % D // H,
    remainTime % H // M,
    remainTime % M
  }
end

-- Original source @TimeUtil.lua, lines 77-84.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetServerRemainTimeFormatHHMMSSString]
TimeUtil.TimeUtil_GetServerRemainTimeFormatHHMMSSString = function(endTimestamp)
  local remainTime = endTimestamp - Facade.ClockManager:GetServerTimestamp()
  if remainTime <= 0 then
    remainTime = 0
  end
  return TimeUtil.GetSecondsFormatHHMMSSString(remainTime)
end

-- Original source @TimeUtil.lua, lines 87-93.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetServerRemainTime2Seconds]
TimeUtil.TimeUtil_GetServerRemainTime2Seconds = function(endTimestamp)
  local remainTime = endTimestamp - Facade.ClockManager:GetServerTimestamp()
  if remainTime <= 0 then
    remainTime = 0
  end
  return remainTime
end

-- Original source @TimeUtil.lua, lines 96-100.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetLocalRemainTime2Seconds]
TimeUtil.TimeUtil_GetLocalRemainTime2Seconds = function(endTimestamp)
  local remainTime = endTimestamp - Facade.ClockManager:GetLocalTimestamp()
  return remainTime < 0 and 0 or remainTime
end

-- Original source @TimeUtil.lua, lines 106-109.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransUnixTimestamp2YYMMDDHHMMSS]
TimeUtil.TimeUtil_TransUnixTimestamp2YYMMDDHHMMSS = function(unixTime)
  local fDateTime = FDateTime.FromUnixTimestamp(unixTime)
  return fDateTime:GetYear(), fDateTime:GetMonth(), fDateTime:GetDay(), fDateTime:GetHour(), fDateTime:GetMinute(), fDateTime:GetSecond()
end

-- Original source @TimeUtil.lua, lines 115-126.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransUnixTimestamp2YYMMDDHHMMSSString]
TimeUtil.TimeUtil_TransUnixTimestamp2YYMMDDHHMMSSString = function(unixTime, formatName)
  formatName = setdefault(formatName, "YYMMDDHHMMSS")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%Y-%m-%d %H:%M:%S"
  end
  local str = os.date("!" .. timeFormat, unixTime)
  return TimeUtil.ParseStringWithMonth(str, unixTime, true)
end

-- Original source @TimeUtil.lua, lines 132-143.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransUnixTimestamp2YYMMDDHHMMString]
TimeUtil.TimeUtil_TransUnixTimestamp2YYMMDDHHMMString = function(unixTime, formatName)
  formatName = setdefault(formatName, "YYMMDDHHMM")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%Y/%m/%d %H:%M"
  end
  local str = os.date("!" .. timeFormat, unixTime)
  return TimeUtil.ParseStringWithMonth(str, unixTime, true)
end

-- Original source @TimeUtil.lua, lines 146-149.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransUnixTimestamp2YYMMDD]
TimeUtil.TimeUtil_TransUnixTimestamp2YYMMDD = function(unixTime)
  local fDateTime = FDateTime.FromUnixTimestamp(unixTime)
  return fDateTime:GetYear(), fDateTime:GetMonth(), fDateTime:GetDay()
end

-- Original source @TimeUtil.lua, lines 155-166.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransUnixTimestamp2YYMMDDStr]
TimeUtil.TimeUtil_TransUnixTimestamp2YYMMDDStr = function(unixTime, formatName)
  formatName = setdefault(formatName, "YY-MM-DD")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%Y-%m-%d"
  end
  local str = os.date("!" .. timeFormat, unixTime)
  return TimeUtil.ParseStringWithMonth(str, unixTime, true)
end

-- Original source @TimeUtil.lua, lines 172-183.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransUnixTimestamp2YYMMStr]
TimeUtil.TimeUtil_TransUnixTimestamp2YYMMStr = function(unixTime, formatName)
  formatName = setdefault(formatName, "YY/MM")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%Y/%m"
  end
  local str = os.date("!" .. timeFormat, unixTime)
  return TimeUtil.ParseStringWithMonth(str, unixTime, true)
end

-- Original source @TimeUtil.lua, lines 191-201.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2YYMMDDHHMMSSStr]
TimeUtil.TimeUtil_TransTimestamp2YYMMDDHHMMSSStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "YYMMDDHHMMSS")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%Y-%m-%d %H:%M:%S"
  end
  local str = os.date(timeFormat, timestamp)
  return TimeUtil.ParseStringWithMonth(str, timestamp)
end

-- Original source @TimeUtil.lua, lines 207-215.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2YYMMDDHHMMSSCNStr]
TimeUtil.TimeUtil_TransTimestamp2YYMMDDHHMMSSCNStr = function(timestamp)
  timestamp = math.floor(timestamp)
  local timeFormat = TimeUtil.GetFormatStrByName("YYMMDDHHMMSS_CN")
  if timeFormat == "" then
    timeFormat = "%d/%m/%Y %H:%M:%S"
  end
  local str = os.date(timeFormat, timestamp)
  return TimeUtil.ParseStringWithMonth(str, timestamp)
end

-- Original source @TimeUtil.lua, lines 221-229.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2MMDDHHMMAUCTIONStr]
TimeUtil.TimeUtil_TransTimestamp2MMDDHHMMAUCTIONStr = function(timestamp)
  timestamp = math.floor(timestamp)
  local timeFormat = TimeUtil.GetFormatStrByName("MMDDHHMM_AUCTION")
  if timeFormat == "" then
    timeFormat = "%m月%d日 %H:%M"
  end
  local str = os.date(timeFormat, timestamp)
  return TimeUtil.ParseStringWithMonth(str, timestamp)
end

-- Original source @TimeUtil.lua, lines 235-245.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2MMDDHHMMStr]
TimeUtil.TimeUtil_TransTimestamp2MMDDHHMMStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "MMDDHHMM")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%m-%d %H:%M"
  end
  local str = os.date(timeFormat, timestamp)
  return TimeUtil.ParseStringWithMonth(str, timestamp)
end

-- Original source @TimeUtil.lua, lines 251-260.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2HHMMSSStr]
TimeUtil.TimeUtil_TransTimestamp2HHMMSSStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "HHMMSS")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%H:%M:%S"
  end
  return os.date(timeFormat, timestamp)
end

-- Original source @TimeUtil.lua, lines 266-276.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2AYYMMDDStr]
TimeUtil.TimeUtil_TransTimestamp2AYYMMDDStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "YY.MM.DD")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%Y.%m.%d"
  end
  local str = os.date(timeFormat, timestamp)
  return TimeUtil.ParseStringWithMonth(str, timestamp)
end

-- Original source @TimeUtil.lua, lines 282-291.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2AHHMMSS_CNStr]
TimeUtil.TimeUtil_TransTimestamp2AHHMMSS_CNStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "HHMMSS_CN")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%H小时%M分钟%S秒"
  end
  return os.date(timeFormat, timestamp)
end

-- Original source @TimeUtil.lua, lines 293-304.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransSeconds2Str]
TimeUtil.TimeUtil_TransSeconds2Str = function(seconds)
  if seconds < 0 then
    seconds = 0
  end
  if 86400 <= seconds then
    return TimeUtil.TransTimestamp2DDHH_CNStr(seconds)
  elseif 3600 <= seconds then
    return TimeUtil.TransTimestamp2HHMM_CNStr(seconds)
  else
    return TimeUtil.TransTimestamp2MMSS_CNStr(seconds)
  end
end

-- Original source @TimeUtil.lua, lines 310-322.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2DDHH_CNStr]
TimeUtil.TimeUtil_TransTimestamp2DDHH_CNStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "DDHH_CN")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%d天%H小时"
  end
  local d, h, _, _ = TimeUtil.GetSecondsFormatDDHHMMSS(timestamp)
  local timeStr = timeFormat:gsub("%%d", d)
  timeStr = timeStr:gsub("%%H", h)
  return timeStr
end

-- Original source @TimeUtil.lua, lines 328-340.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2HHMM_CNStr]
TimeUtil.TimeUtil_TransTimestamp2HHMM_CNStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "HHMM_CN")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%H小时%M分钟"
  end
  local _, h, m, _ = TimeUtil.GetSecondsFormatDDHHMMSS(timestamp)
  local timeStr = timeFormat:gsub("%%H", h)
  timeStr = timeStr:gsub("%%M", m)
  return timeStr
end

-- Original source @TimeUtil.lua, lines 346-358.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2MMSS_CNStr]
TimeUtil.TimeUtil_TransTimestamp2MMSS_CNStr = function(timestamp, formatName)
  timestamp = math.floor(timestamp)
  formatName = setdefault(formatName, "MMSS_CN")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%M分钟%S秒"
  end
  local _, _, m, s = TimeUtil.GetSecondsFormatDDHHMMSS(timestamp)
  local timeStr = timeFormat:gsub("%%M", m)
  timeStr = timeStr:gsub("%%S", s)
  return timeStr
end

-- Original source @TimeUtil.lua, lines 363-404.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransTimestamp2AdaptiveTimeStr]
TimeUtil.TimeUtil_TransTimestamp2AdaptiveTimeStr = function(timestamp)
  timestamp = math.floor(timestamp)
  local currentTime = Facade.ClockManager:GetLocalTimestamp()
  local currentDate = os.date("*t", currentTime)
  local targetDate = os.date("*t", timestamp)
  local currentDayStart = os.time({
    year = currentDate.year,
    month = currentDate.month,
    day = currentDate.day,
    hour = 0,
    min = 0,
    sec = 0
  })
  local targetDayStart = os.time({
    year = targetDate.year,
    month = targetDate.month,
    day = targetDate.day,
    hour = 0,
    min = 0,
    sec = 0
  })
  local dayDiff = math.floor((currentDayStart - targetDayStart) / 86400)
  local formatName = ""
  local timeStr
  local isChineseEnv = LocalizeTool.IsChineseEnv()
  if dayDiff == 0 then
    formatName = "HHMM"
    local timeFormat = TimeUtil.GetFormatStrByName(formatName)
    timeStr = os.date(timeFormat, timestamp)
  elseif dayDiff == 1 and isChineseEnv then
    formatName = "HHMM"
    local timeFormat = TimeUtil.GetFormatStrByName(formatName)
    timeStr = StringUtil.Key2StrFormat(CommonConfig.Loc.YesterdayHHMM, {
      time = os.date(timeFormat, timestamp)
    })
  elseif dayDiff == 2 and isChineseEnv then
    formatName = "HHMM"
    local timeFormat = TimeUtil.GetFormatStrByName(formatName)
    timeStr = StringUtil.Key2StrFormat(CommonConfig.Loc.BeforeYesterdayHHMM, {
      time = os.date(timeFormat, timestamp)
    })
  elseif currentDate.year == targetDate.year then
    formatName = "MMDDHHMM"
    local timeFormat = TimeUtil.GetFormatStrByName(formatName)
    timeStr = os.date(timeFormat, timestamp)
  else
    formatName = "YYMMDDHHMM"
    local timeFormat = TimeUtil.GetFormatStrByName(formatName)
    timeStr = os.date(timeFormat, timestamp)
  end
  return TimeUtil.ParseStringWithMonth(timeStr, timestamp)
end

-- Original source @TimeUtil.lua, lines 408-414.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatDDHHMMSS]
TimeUtil.TimeUtil_GetSecondsFormatDDHHMMSS = function(second)
  local day = math.floor(second / 60 / 60 / 24)
  local hour = math.floor(second / 3600) % 24
  local min = math.floor(second / 60) % 60
  local sec = math.floor(second % 60)
  return day, hour, min, sec
end

-- Original source @TimeUtil.lua, lines 420-436.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatDDHHMMSSString]
TimeUtil.TimeUtil_GetSecondsFormatDDHHMMSSString = function(second, formatName)
  local formatName = setdefault(formatName, "DDHHMMSS")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "{day}:{hour}:{min}:{sec}"
  end
  local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(second)
  local param = {
    day = string.format("%02i", day),
    hour = string.format("%02i", hour),
    min = string.format("%02i", min),
    sec = string.format("%02i", sec)
  }
  return StringUtil.Key2StrFormat(timeFormat, param)
end

-- Original source @TimeUtil.lua, lines 439-444.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatDDHHMM]
TimeUtil.TimeUtil_GetSecondsFormatDDHHMM = function(second)
  local day = math.floor(second / 60 / 60 / 24)
  local hour = math.floor(second / 3600) % 24
  local min = math.floor(second / 60) % 60
  return day, hour, min
end

-- Original source @TimeUtil.lua, lines 457-472.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatDDHHMMString]
TimeUtil.TimeUtil_GetSecondsFormatDDHHMMString = function(second, formatName)
  local formatName = setdefault(formatName, "DDHHMM")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "{day} {hour}:{min}"
  end
  local day, hour, min = TimeUtil.GetSecondsFormatDDHHMM(second)
  local param = {
    day = string.format("%02i", day),
    hour = string.format("%02i", hour),
    min = string.format("%02i", min)
  }
  return StringUtil.Key2StrFormat(timeFormat, param)
end

-- Original source @TimeUtil.lua, lines 475-484.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatHHMMSS]
TimeUtil.TimeUtil_GetSecondsFormatHHMMSS = function(second)
  local hour = math.floor(second / 3600)
  local min = math.floor(second % 3600 / 60)
  second = second % 60
  return hour, min, second
end

-- Original source @TimeUtil.lua, lines 491-506.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatHHMMSSString]
TimeUtil.TimeUtil_GetSecondsFormatHHMMSSString = function(second, formatName)
  local formatName = setdefault(formatName, "HHMMSS_Second")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "{hour}:{min}:{sec}"
  end
  local hour, min, sec = TimeUtil.GetSecondsFormatHHMMSS(second)
  local param = {
    hour = string.format("%02i", hour),
    min = string.format("%02i", min),
    sec = string.format("%02i", sec)
  }
  return StringUtil.Key2StrFormat(timeFormat, param)
end

-- Original source @TimeUtil.lua, lines 513-527.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatHHMMString]
TimeUtil.TimeUtil_GetSecondsFormatHHMMString = function(second, formatName)
  local formatName = setdefault(formatName, "HHMM")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "%s:%s"
  else
    timeFormat = string.gsub(timeFormat, "H", "s")
    timeFormat = string.gsub(timeFormat, "M", "s")
  end
  local hour, min, sec = TimeUtil.GetSecondsFormatHHMMSS(second)
  local hourStr = string.format("%02i", hour)
  local minStr = string.format("%02i", min)
  return string.format(timeFormat, hourStr, minStr)
end

-- Original source @TimeUtil.lua, lines 530-534.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatMMSS]
TimeUtil.TimeUtil_GetSecondsFormatMMSS = function(sec)
  local min = sec // 60
  sec = sec - min * 60
  return min, sec
end

-- Original source @TimeUtil.lua, lines 540-555.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetSecondsFormatMMSSStr]
TimeUtil.TimeUtil_GetSecondsFormatMMSSStr = function(sec, formatName)
  local formatName = setdefault(formatName, "MMSS")
  local timeFormat = TimeUtil.GetFormatStrByName(formatName)
  if timeFormat == "" then
    timeFormat = "{min}:{sec}"
  end
  sec = math.floor(sec)
  local min, sec = TimeUtil.GetSecondsFormatMMSS(sec)
  local param = {
    min = string.format("%02d", min),
    sec = string.format("%02d", sec)
  }
  return StringUtil.Key2StrFormat(timeFormat, param)
end

-- Original source @TimeUtil.lua, lines 566-569.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetCurrentHour]
TimeUtil.TimeUtil_GetCurrentHour = function()
  local timestamp = TimeUtil.GetCurrentTime()
  return TimeUtil.GetCurrentHourByStamp(timestamp)
end

-- Original source @TimeUtil.lua, lines 571-578.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetIsIntegralHourByStamp]
TimeUtil.TimeUtil_GetIsIntegralHourByStamp = function(timestamp)
  local yy, mm, dd, hh, mu, ss = TimeUtil.TransUnixTimestamp2YYMMDDHHMMSS(timestamp)
  if tonumber(mu) == 0 and tonumber(ss) == 0 then
    return true
  else
    return false
  end
end

-- Original source @TimeUtil.lua, lines 580-583.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetCurrentHourByStamp]
TimeUtil.TimeUtil_GetCurrentHourByStamp = function(timestamp)
  local yy, mm, dd, hh, mu, ss = TimeUtil.TransUnixTimestamp2YYMMDDHHMMSS(timestamp)
  return tonumber(hh)
end

-- Original source @TimeUtil.lua, lines 585-587.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetHourAndMinuteByStamp]
TimeUtil.TimeUtil_GetHourAndMinuteByStamp = function(timestamp)
  return TimeUtil.TransTimestamp2MMDDHHMMStr(timestamp, "HHMM")
end

-- Original source @TimeUtil.lua, lines 593-602.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetHourAndMinuteByMinutes]
TimeUtil.TimeUtil_GetHourAndMinuteByMinutes = function(minutes, bConsiderTimeZone)
  bConsiderTimeZone = setdefault(bConsiderTimeZone, false)
  local seconds = minutes * 60
  if bConsiderTimeZone then
    seconds = seconds + TimeUtil.GetTimeOffsetInSeconds()
  end
  local oneDaySecond = 86400
  seconds = seconds % oneDaySecond
  return TimeUtil.GetSecondsFormatHHMMString(seconds, "HHMM")
end

-- Original source @TimeUtil.lua, lines 605-610.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetDeltaSeconds]
TimeUtil.TimeUtil_GetDeltaSeconds = function(ins)
  if ins == nil then
    error("")
  end
  return UGameplayStatics.GetWorldDeltaSeconds(ins)
end

-- Original source @TimeUtil.lua, lines 613-618.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetTimeSeconds]
TimeUtil.TimeUtil_GetTimeSeconds = function(ins)
  if ins == nil then
    error("")
  end
  return UGameplayStatics.GetTimeSeconds(ins)
end

-- Original source @TimeUtil.lua, lines 621-626.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetTimeStame]
TimeUtil.TimeUtil_GetTimeStame = function(timeFormat)
  local pattern = "(%d+)-(%d+)-(%d+) (%d+):(%d+):(%d+)"
  local runyear, runmonth, runday, runhour, runminute, runseconds = timeFormat:match(pattern)
  local convertedTimestamp = os.time({
    year = runyear,
    month = runmonth,
    day = runday,
    hour = runhour,
    min = runminute,
    sec = runseconds
  })
  return convertedTimestamp
end

-- Original source @TimeUtil.lua, lines 633-665.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetFormatStrByName]
TimeUtil.TimeUtil_GetFormatStrByName = function(inFormatName)
  if localizeTimeConfig == nil then
    localizeTimeConfig = Facade.TableManager:GetTable("Localize/LocalizeTimeConfig")
    if localizeTimeConfig == nil then
      loginfo("TimeUtil:GetTable LocalizeTimeConfig Load Failed!")
      return ""
    end
  end
  curCulture = LocalizeTool.GetCurrentCulture()
  if localizeTimeConfig[inFormatName] then
    local formatConfigRow = localizeTimeConfig[inFormatName]
    if formatConfigRow.TimeFormatConfig then
      local cultureFormat = formatConfigRow.TimeFormatConfig:Get(curCulture)
      if cultureFormat then
        return cultureFormat
      end
      local defaultFormat = formatConfigRow.TimeFormatConfig:Get("Default")
      if defaultFormat then
        return defaultFormat
      end
      return "%Y-%m-%d %H:%M:%S"
    end
  end
  return "%Y-%m-%d %H:%M:%S"
end

-- Original source @TimeUtil.lua, lines 667-671.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetWeekdayByTimestamp]
TimeUtil.TimeUtil_GetWeekdayByTimestamp = function(timestamp)
  local weekday = os.date("%w", timestamp)
  weekday = weekday == "0" and "7" or weekday
  return tonumber(weekday)
end

-- Original source @TimeUtil.lua, lines 673-678.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetMonthByTimestamp]
TimeUtil.TimeUtil_GetMonthByTimestamp = function(timestamp, bIsUTC)
  if bIsUTC then
    return os.date("!%m", timestamp)
  end
  return os.date("%m", timestamp)
end

-- Original source @TimeUtil.lua, lines 680-687.
-- First live path: PRIMARY._G[string:TimeUtil][string:ParseStringWithMonth]
TimeUtil.TimeUtil_ParseStringWithMonth = function(str, timestamp, bIsUTC)
  local Month = tonumber(TimeUtil.GetMonthByTimestamp(timestamp, bIsUTC))
  local MonthStr = tostring(TimeUtil.Loc.Month[Month])
  local MonthAbbrStr = tostring(TimeUtil.Loc.MonthAbbr[Month])
  str = string.gsub(str, "{month}", MonthStr)
  str = string.gsub(str, "{monthabbr}", MonthAbbrStr)
  return str
end

-- Original source @TimeUtil.lua, lines 689-691.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetTimeOffsetInSeconds]
TimeUtil.TimeUtil_GetTimeOffsetInSeconds = function()
  return math.floor(os.difftime(os.time(), os.time(os.date("!*t", os.time()))))
end

-- Original source @TimeUtil.lua, lines 693-695.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetClientTimeZone]
TimeUtil.TimeUtil_GetClientTimeZone = function()
  return TimeUtil.GetTimeOffsetInSeconds() / 3600
end

-- Original source @TimeUtil.lua, lines 701-713.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetTimeStampFromString]
TimeUtil.TimeUtil_GetTimeStampFromString = function(inTimeStr)
  local parseRet, dateTime = FDateTime.Parse(inTimeStr)
  if parseRet and dateTime then
    local timestamp = dateTime:ToUnixTimestamp()
    if IsBuildRegionCN() then
      timestamp = timestamp - 28800
    end
    return true, timestamp
  end
  return false, 0
end

-- Original source @TimeUtil.lua, lines 716-724.
-- First live path: PRIMARY._G[string:TimeUtil][string:TransMilliSecond2MMSSMsMsStr]
TimeUtil.TimeUtil_TransMilliSecond2MMSSMsMsStr = function(ms)
  local totalSeconds = math.floor(ms / 1000)
  local milliseconds = ms % 1000
  local minutes = math.floor(totalSeconds / 60)
  local seconds = totalSeconds % 60
  local formattedTime = string.format("%02d:%02d.%03d", minutes, seconds, milliseconds)
  return formattedTime
end

-- Original source @TimeUtil.lua, lines 727-732.
-- First live path: PRIMARY._G[string:TimeUtil][string:IsCurrentTimeBetween]
TimeUtil.TimeUtil_IsCurrentTimeBetween = function(startTime, endTime)
  local currentTime = os.time()
  local startTimeStame = TimeUtil.GetTimeStame(startTime)
  local endTimeStame = TimeUtil.GetTimeStame(endTime)
  return currentTime >= startTimeStame and currentTime <= endTimeStame
end

-- Original source @TimeUtil.lua, lines 735-748.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetNextLocalMidnightUTCUsingClockManager]
TimeUtil.TimeUtil_GetNextLocalMidnightUTCUsingClockManager = function()
  local ts = Facade.ClockManager:GetLocalTimestamp()
  local tz_offset = 0
  if IsBuildRegionCN() then
    tz_offset = 28800
  end
  local midnight_utc = (math.floor((ts + tz_offset) / 86400) + 1) * 86400 - tz_offset
  logerror("TimeUtil.GetNextLocalMidnightUTCUsingClockManager", ts, tz_offset, midnight_utc)
  return midnight_utc
end

-- Original source @TimeUtil.lua, lines 751-755.
-- First live path: PRIMARY._G[string:TimeUtil][string:IsCurrentInWeek]
TimeUtil.TimeUtil_IsCurrentInWeek = function(timeStamp)
  local currentTime = os.time()
  local diff = currentTime - timeStamp
  return diff < 604800
end

-- Original source @TimeUtil.lua, lines 757-761.
-- First live path: PRIMARY._G[string:TimeUtil][string:IsCurrentInDay]
TimeUtil.TimeUtil_IsCurrentInDay = function(timeStamp)
  local currentTime = os.time()
  local diff = currentTime - timeStamp
  return diff < 86400
end

-- Original source @TimeUtil.lua, lines 764-779.
-- First live path: PRIMARY._G[string:TimeUtil][string:GetNextLocalHourTimestamp]
TimeUtil.TimeUtil_GetNextLocalHourTimestamp = function(hour)
  if not hour or hour < 0 or 23 < hour then
    logerror("azhengzheng[TimeUtil.GetNextLocalHourTimestamp]:hour is invalid")
    return 0
  end
  local ts = Facade.ClockManager:GetLocalTimestamp()
  local tz_offset = IsBuildRegionCN() and 28800 or 0
  local today_hour = math.floor((ts + tz_offset) / 86400) * 86400 - tz_offset + hour * 3600
  if ts < today_hour then
    return today_hour
  end
  return today_hour + 86400
end

return TimeUtil
