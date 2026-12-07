-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.DataStruct.UIDataStruct.CountDownText
-- Debug sources: @CountDownText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CountDownText = {}

-- Original source @CountDownText.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.UIDataStruct.CountDownText][string:New]
CountDownText.New = function()
  local obj = setmetatable({}, {__index = CountDownText})
  return obj
end

-- Original source @CountDownText.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.UIDataStruct.CountDownText][string:Start2]
CountDownText.Start2 = function(self, params)
  self:Start(params.timestamp, params.setTextCallback, params.formatText, params.timeFormatTextTable, params.extraCallback)
end

-- Original source @CountDownText.lua, lines 47-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.UIDataStruct.CountDownText][string:Start]
CountDownText.Start = function(self, timestamp, setTextCallback, optFormatText, optExtraCallback, optTimeFormatTextTable)
  self:Stop()
  self.time = timestamp
  self.hTimer = Timer.DelayCallSomeTimes(1, 0, self._OnTimer, self)
  self.formatText = optFormatText or "%s"
  self.setTextCallback = setTextCallback
  self.extraCallback = optExtraCallback
  self.timeFormatTextTable = optTimeFormatTextTable or DefFormatTextTable
  self:_OnTimer()
end

-- Original source @CountDownText.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.UIDataStruct.CountDownText][string:Resume]
CountDownText.Resume = function(self)
  if self.hTimer then
    return
  end
  self:_OnTimer()
  self.hTimer = Timer.DelayCallSomeTimes(1, 0, self._OnTimer, self)
end

-- Original source @CountDownText.lua, lines 68-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.UIDataStruct.CountDownText][string:Stop]
CountDownText.Stop = function(self)
  if self.hTimer then
    Timer.CancelDelay(self.hTimer)
    self.hTimer = nil
  end
end

-- Original source @CountDownText.lua, lines 75-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.UIDataStruct.CountDownText][string:_OnTimer]
CountDownText.OnTimer = function(self)
  if self.setTextCallback or self.extraCallback then
    local now = Facade.ClockManager:GetLocalTimestamp()
    local diff = self.time - now
    local timeText = CountDownText.GetTimeText(diff, self.timeFormatTextTable)
    local fmtText = string.format(self.formatText, timeText)
    if self.setTextCallback then
      self.setTextCallback(fmtText)
    end
    if self.extraCallback then
      self.extraCallback(now, diff, timeText, fmtText)
    end
  end
end

-- Original source @CountDownText.lua, lines 88-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.UIDataStruct.CountDownText][string:GetTimeText]
CountDownText.GetTimeText = function(second, formatTextTable)
  formatTextTable = formatTextTable or DefFormatTextTable
  local day = math.floor(second / 60 / 60 / 24)
  local hour = math.floor(second / 3600) % 24
  local min = math.floor(second / 60) % 60
  local sec = math.floor(second % 60)
  local text = ""
  if 0 < day then
    text = string.format(formatTextTable.DayAndHourFmt, day, hour)
  elseif 0 < hour then
    text = string.format(formatTextTable.HourAndMinFmt, hour, min)
  elseif 0 < min then
    text = string.format(formatTextTable.MinAndSecFmt, min, sec)
  elseif 0 < sec then
    text = string.format(formatTextTable.SecFmt, sec)
  end
  return text
end

return CountDownText
