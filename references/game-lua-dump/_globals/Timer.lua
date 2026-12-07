-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @Timer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Timer = {}

-- Original source @Timer.lua, lines 13-16.
-- First live path: PRIMARY._G[string:Timer][string:GenTimerId]
Timer.Timer_GenTimerId = function()
  TimerIdSeed = TimerIdSeed + 1
  return TimerIdSeed
end

-- Original source @Timer.lua, lines 22-32.
-- First live path: PRIMARY._G[string:gUseCppTimer]
Timer.gUseCppTimer = function(bUseCppTimer)
  if bNewTimer ~= bUseCppTimer then
    bNewTimer = bUseCppTimer
    if bNewTimer then
    else
    end
  end
end

-- Original source @Timer.lua, lines 34-36.
-- First live path: PRIMARY._G[string:bUseCppTimer]
Timer.bUseCppTimer = function()
  return bNewTimer
end

-- Original source @Timer.lua, lines 42-50.
-- First live path: PRIMARY._G[string:Timer][string:FastAddObjTimer]
Timer.Timer_FastAddObjTimer = function(caller, time, n, callback, ...)
  local handle = objTimerMapping[caller]
  if not handle then
    handle = Timer.DelayCallSomeTimes(time, n, callback, caller, ...)
    objTimerMapping[caller] = handle
  else
    logwarning(string.format("Timer.FastAddObjTimer timer already existed for obj=%s", caller._cname))
  end
end

-- Original source @Timer.lua, lines 52-62.
-- First live path: PRIMARY._G[string:Timer][string:FastRemoveObjTimer]
Timer.Timer_FastRemoveObjTimer = function(caller)
  local handle = objTimerMapping[caller]
  if handle then
    Timer.CancelDelay(handle)
    objTimerMapping[caller] = nil
  elseif not VersionUtil.IsShipping() then
    logwarning(string.format("Timer.FastRemoveObjTimer timer not existed for obj=%s", caller._cname))
  end
end

-- Original source @Timer.lua, lines 64-86.
-- First live path: PRIMARY._G[string:Timer][string:DelayCall]
Timer.Timer_DelayCall = function(time, callback, caller, ...)
  if bNewTimer then
    local handle
    if caller then
      handle = FLuaTimerHelper.SetTimer(callback, caller, ...)
    else
      handle = FLuaTimerHelper.SetTimer(callback, ...)
    end
    if time == 0 then
      time = 0.01
    end
    FLuaTimerHelper.SetRate(handle, time)
    FLuaTimerHelper.SetNum(handle, 1)
    return handle
  else
    local timerIns = Timer:NewIns(time, 1, ...)
    local delegateIns = SafeCallBack(callback, caller, ...)
    timerIns:AddListener(delegateIns, nil)
    timerIns:Start()
    return makerecycle(timerIns)
  end
end

-- Original source @Timer.lua, lines 89-110.
-- First live path: PRIMARY._G[string:Timer][string:DelayCallSomeTimes]
Timer.Timer_DelayCallSomeTimes = function(time, n, callback, caller, ...)
  if bNewTimer then
    local handle
    if caller then
      handle = FLuaTimerHelper.SetTimer(callback, caller, ...)
    else
      handle = FLuaTimerHelper.SetTimer(callback, ...)
    end
    if time == 0 then
      time = 0.01
    end
    FLuaTimerHelper.SetRate(handle, time)
    FLuaTimerHelper.SetNum(handle, n)
    return handle
  else
    local timerIns = Timer:NewIns(time, n, ...)
    local delegateIns = SafeCallBack(callback, caller, ...)
    timerIns:AddListener(delegateIns, nil)
    timerIns:Start()
    return makerecycle(timerIns)
  end
end

-- Original source @Timer.lua, lines 112-126.
-- First live path: PRIMARY._G[string:Timer][string:CancelDelay]
Timer.Timer_CancelDelay = function(timerHandle)
  if bNewTimer then
    if timerHandle then
      FLuaTimerHelper.ClearTimer(timerHandle)
    end
  elseif timerHandle then
    local timerIns = getfromrecycle(timerHandle)
    if timerIns then
      timerIns:Release()
    end
    timerHandle = nil
  end
end

-- Original source @Timer.lua, lines 128-140.
-- First live path: PRIMARY._G[string:Timer][string:IsFinished]
Timer.Timer_IsFinished = function(timerHandle)
  if timerHandle then
    if bNewTimer then
      return FLuaTimerHelper.IsFinished(timerHandle)
    else
      local timerIns = getfromrecycle(timerHandle)
      if timerIns and timerIns.targetCount and timerIns.targetCount > 0 and timerIns._currentCount >= timerIns.targetCount then
        return true
      end
    end
  end
  return false
end

-- Original source @Timer.lua, lines 146-164.
-- First live path: PRIMARY._G[string:Timer][string:Ctor]
Timer.Timer_Ctor = function(self, interval, targetCount, ...)
  self._interval = setdefault(interval, 0)
  self._targetCount = setdefault(targetCount, 1)
  self._timerEvtArgs = {
    ...
  }
  self._timerEvtArgs.n = select("#", ...)
  self._elapsed = 0
  self._currentCount = 0
  self._bIsPause = false
  self._bEnabled = false
  self._skipFrameIndexWhenStart = 0
  self.timerGid = Timer.GenTimerId()
  self._callbackIns = nil
  self._callbackDelegate = nil
  self._debugStr = ""
end

-- Original source @Timer.lua, lines 168-183.
-- First live path: PRIMARY._G[string:Timer][string:AddListener]
Timer.Timer_AddListener = function(self, callback, caller)
  local trueCallback = callback
  local name, upvalue = debug.getupvalue(callback, 2)
  if name and name == "callDelegate" then
    trueCallback = upvalue.callback
  end
  local debugInfo = debug.getinfo(trueCallback)
  local shortSrc = string.match(debugInfo.short_src, ".*/(.*)") or "None"
  self._debugStr = "[LuaTimer]" .. shortSrc .. ", line:" .. tostring(debugInfo.linedefined)
  CycleCounterLib.Create(self._debugStr)
  self._callbackIns, self._callbackDelegate = SafeCallBack(callback, caller)
  return self._callbackIns
end

-- Original source @Timer.lua, lines 187-193.
-- First live path: PRIMARY._G[string:Timer][string:RemoveListener]
Timer.Timer_RemoveListener = function(self, callback, caller)
  self._debugStr = ""
  if self._callbackDelegate then
    self._callbackDelegate:Clear()
  end
end

-- Original source @Timer.lua, lines 196-202.
-- First live path: PRIMARY._G[string:Timer][string:RemoveListenerByHandle]
Timer.Timer_RemoveListenerByHandle = function(self, id)
  self._debugStr = ""
  if self._callbackDelegate then
    self._callbackDelegate:Clear()
  end
end

-- Original source @Timer.lua, lines 204-206.
-- First live path: PRIMARY._G[string:Timer][string:GetTimerGid]
Timer.Timer_GetTimerGid = function(self)
  return self.timerGid
end

-- Original source @Timer.lua, lines 213-221.
-- First live path: PRIMARY._G[string:Timer][string:Start]
Timer.Timer_Start = function(self, bSkipCurrentFrame)
  setdefault(bSkipCurrentFrame, false)
  if bSkipCurrentFrame then
    self._skipFrameIndexWhenStart = LuaTickController:Get():GetFrameIndex()
  else
    self._skipFrameIndexWhenStart = 0
  end
  self:_SetIsEnabled(true)
end

-- Original source @Timer.lua, lines 224-227.
-- First live path: PRIMARY._G[string:Timer][string:Stop]
Timer.Timer_Stop = function(self)
  self:_SetIsEnabled(false)
  self:Reset()
end

-- Original source @Timer.lua, lines 230-232.
-- First live path: PRIMARY._G[string:Timer][string:Pause]
Timer.Timer_Pause = function(self)
  self._bIsPause = true
end

-- Original source @Timer.lua, lines 235-237.
-- First live path: PRIMARY._G[string:Timer][string:Continue]
Timer.Timer_Continue = function(self)
  self._bIsPause = false
end

-- Original source @Timer.lua, lines 240-245.
-- First live path: PRIMARY._G[string:Timer][string:Reset]
Timer.Timer_Reset = function(self)
  self._elapsed = 0
  self._currentCount = 0
  self._bIsPause = false
  self._bEnabled = false
end

-- Original source @Timer.lua, lines 247-249.
-- First live path: PRIMARY._G[string:Timer][string:GetIsEnabled]
Timer.Timer_GetIsEnabled = function(self)
  return self._bEnabled
end

-- Original source @Timer.lua, lines 252-254.
-- First live path: PRIMARY._G[string:Timer][string:GetIntervalValue]
Timer.Timer_GetIntervalValue = function(self)
  return self._interval
end

-- Original source @Timer.lua, lines 257-260.
-- First live path: PRIMARY._G[string:Timer][string:SetIntervalValue]
Timer.Timer_SetIntervalValue = function(self, interval)
  self._interval = interval
  FLuaTimerHelper.SetRate(self._newTimerHandle, self._interval)
end

-- Original source @Timer.lua, lines 263-265.
-- First live path: PRIMARY._G[string:Timer][string:GetCurCount]
Timer.Timer_GetCurCount = function(self)
  return self._currentCount
end

-- Original source @Timer.lua, lines 270-278.
-- First live path: PRIMARY._G[string:Timer][string:Destroy]
Timer.Timer_Destroy = function(self)
  self:_SetIsEnabled(false, true)
  self:Reset()
  if self._callbackDelegate then
    self._callbackDelegate:Destroy()
    self._callbackDelegate = nil
  end
  self._callbackIns = nil
end

-- Original source @Timer.lua, lines 280-310.
-- First live path: PRIMARY._G[string:Timer][string:_SetIsEnabled]
Timer.Timer_SetIsEnabled = function(self, bEnabled, bForce)
  if self._bEnabled ~= bEnabled then
    self._bEnabled = bEnabled
    if self._bEnabled then
      if bNewTimer then
        if self._newTimerHandle then
          FLuaTimerHelper.ClearTimer(self._newTimerHandle)
        end
        
        local function foo(...)
          if self._callbackIns then
            self._callbackIns(...)
          end
        end
        
        self._newTimerHandle = FLuaTimerHelper.SetTimer(foo, unpack(self._timerEvtArgs, 1, self._timerEvtArgs.n))
        FLuaTimerHelper.SetRate(self._newTimerHandle, self._interval)
        FLuaTimerHelper.SetNum(self._newTimerHandle, self._targetCount)
      else
        Facade.TimerManager:AddTimer(self)
      end
    elseif bNewTimer then
      if self._newTimerHandle then
        FLuaTimerHelper.ClearTimer(self._newTimerHandle)
        self._newTimerHandle = nil
      end
    else
      Facade.TimerManager:RemoveTimer(self, bForce)
    end
  end
end

-- Original source @Timer.lua, lines 288-292.
-- First live path: PRIMARY.debug.registry[number:139]
Timer.Timer = function(...)
  if self._callbackIns then
    self._callbackIns(...)
  end
end

-- Original source @Timer.lua, lines 313-356.
-- First live path: PRIMARY._G[string:Timer][string:InnerUpdate]
Timer.Timer_InnerUpdate = function(self, dt)
  local bShouldSampleSpecificPoints = LuaPerfTool.ShouldSampleSpecificPoints()
  if bShouldSampleSpecificPoints then
    CycleCounterLib.Start(self._debugStr)
  end
  if self._bIsPause then
    return
  end
  if self._skipFrameIndexWhenStart > 0 then
    if self._skipFrameIndexWhenStart == LuaTickController:Get():GetFrameIndex() then
      self._skipFrameIndexWhenStart = 0
      return
    end
    self._skipFrameIndexWhenStart = 0
  end
  self._elapsed = self._elapsed + dt
  if self._elapsed >= self._interval then
    if self._interval ~= 0 then
      while self._elapsed >= self._interval do
        self._elapsed = self._elapsed - self._interval
      end
    end
    if self._callbackIns then
      self._callbackIns(unpack(self._timerEvtArgs, 1, self._timerEvtArgs.n))
    end
    if 0 < self._targetCount then
      self._currentCount = self._currentCount + 1
      if self._currentCount >= self._targetCount then
        self:Release()
      end
    end
  end
  if bShouldSampleSpecificPoints then
    CycleCounterLib.Stop()
  end
end

return Timer
