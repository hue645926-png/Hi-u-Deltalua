-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Datastruct.Common.Agent.Timer.ChronoTimer
-- Debug source: @ChronoTimer.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Datastruct/Common/Agent/Timer/ChronoTimer.lua
-- Native chunk: module_bytecode/000133_ChronoTimer.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local ChronoTimer = {
  _lastTimestamp = nil,
  _hTimer = nil,
  _timers = {
    second = {},
    minute = {},
    hour = {},
    timestamp = {}
  },
  _allTimers = {},
  _nextToken = 1
}

function ChronoTimer:New(mode, timestamp, callback, ...)
  if mode == "timestamp" and type(timestamp) ~= "number" then
    return -1
  end
  if mode == "timestamp" then
    local now = Facade.ClockManager:GetLocalTimestamp()
    if timestamp <= now then
      callback(...)
      return -1
    end
  end
  local token = self:_Token()
  local timerStruct = {
    mode = mode,
    timestamp = timestamp,
    callback = callback,
    callbackParams = {
      ...
    },
    _removed = false,
    _dbgInfo = nil,
    _token = token
  }
  self._timers[mode][token] = timerStruct
  self._allTimers[token] = timerStruct
  self:_StartInternalTimer()
  return token
end

function ChronoTimer:AttachDebugInfo(timerToken, dbgInfo)
  if self._allTimers[timerToken] then
    self._allTimers[timerToken]._dbgInfo = dbgInfo
  end
end

function ChronoTimer:GetDebugInfo(timerToken)
  if self._allTimers[timerToken] then
    return self._allTimers[timerToken]._dbgInfo
  end
end

function ChronoTimer:Cancel(token)
  self:_MarkRemove(token)
end

function ChronoTimer:_StartInternalTimer()
  if not self._hTimer then
    self._hTimer = Timer.DelayCallSomeTimes(0.5, 0, function()
      self:_OnInternalTimer()
    end)
  end
end

function ChronoTimer:_StopInternalTimer()
  Timer.CancelDelay(self._hTimer)
  self._hTimer = nil
end

function ChronoTimer:_OnInternalTimer()
  local now = Facade.ClockManager:GetLocalTimestamp()
  if self._lastTimeStamp == nil then
    self._lastTimeStamp = now
  end
  if self._lastTimeStamp == now then
    return
  end
  self:_NotifyTimerByGroup("second")
  if self._lastTimeStamp // 60 ~= now // 60 then
    self:_NotifyTimerByGroup("minute")
  end
  if self._lastTimeStamp // 3600 ~= now // 3600 then
    self:_NotifyTimerByGroup("hour")
  end
  for token, timerStruct in pairs(self._timers.timestamp) do
    if timerStruct.timestamp and now >= timerStruct.timestamp and not timerStruct._removed then
      self:_NotifyTimer(timerStruct)
      self:_MarkRemove(token)
    end
  end
  self:_CleanUp()
  self._lastTimeStamp = now
end

function ChronoTimer:_CleanUp()
  for token, timerStruct in pairs(self._allTimers) do
    if timerStruct._removed then
      self:_ActualRemoveTimer(token)
    end
  end
  if next(self._allTimers) == nil then
    self:_StopInternalTimer()
  end
end

function ChronoTimer:_ActualRemoveTimer(token)
  local timerStruct = self._allTimers[token]
  if not timerStruct then
    return
  end
  self._timers[timerStruct.mode][token] = nil
  self._allTimers[token] = nil
end

function ChronoTimer:_MarkRemove(token)
  local timerStruct = self._allTimers[token]
  if not timerStruct then
    return
  end
  timerStruct._removed = true
end

function ChronoTimer:_NotifyTimerByGroup(groupKey)
  for token, timerStruct in pairs(self._timers[groupKey]) do
    if not timerStruct._removed then
      self:_NotifyTimer(timerStruct)
    end
  end
end

function ChronoTimer:_Token()
  local token = self._nextToken
  self._nextToken = self._nextToken + 1
  return token
end

function ChronoTimer:_NotifyTimer(timerStruct)
  logwarning("[finnywxu][ChronoTimer] Token=", timerStruct._token, " DbgInfo=[" .. tostring(timerStruct._dbgInfo) .. "] is getting notified.")
  timerStruct.callback(table.unpack(timerStruct.callbackParams))
end

return ChronoTimer
