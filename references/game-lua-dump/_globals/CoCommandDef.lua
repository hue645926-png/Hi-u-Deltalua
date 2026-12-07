-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CoCommandDef.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CoCommandDef = {}

-- Original source @CoCommandDef.lua, lines 10-18.
-- First live path: PRIMARY._G[string:CoCall]
CoCommandDef.CoCall = function(CoFunc, ...)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "call"
  CoCmd._coHandle = coroutine.create(CoFunc)
  CoCmd._coArgs = {
    ...
  }
  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 24-56.
-- First live path: PRIMARY._G[string:CoWaitForSeconds]
CoCommandDef.CoWaitForSeconds = function(seconds)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"
  if seconds == nil then
    seconds = 0.01
  end

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._tickHandle = Timer.DelayCall(seconds, function()
      self:OnTimeUp()
    end)
  end

  function CoCmd:OnTimeUp()
    self._tickHandle = nil
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume()
    end
  end

  function CoCmd:OnCancel(OwnerCoTask)
    if self._tickHandle ~= nil then
      Timer.CancelDelay(self._tickHandle)
      self._tickHandle = nil
    end
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 63-96.
-- First live path: PRIMARY._G[string:CoWaitFrames]
CoCommandDef.CoWaitFrames = function(frameCount)
  local CoCmd = {}
  if frameCount == nil or frameCount <= 0 then
    frameCount = 1
  end
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._startFrameIndex = LuaTickController:Get():GetFrameIndex()
    self._startTimeMs = TimeUtil.GetCurrentTimeMillis()
    LuaTickController:Get():RegisterTick(self)
  end

  function CoCmd:OnCancel(OwnerCoTask)
    LuaTickController:Get():RemoveTick(self)
  end

  function CoCmd:Update(dltTime)
    if self._startFrameIndex + frameCount <= LuaTickController:Get():GetFrameIndex() then
      LuaTickController:Get():RemoveTick(self)
      if self._ownerCoTask ~= nil then
        self._ownerCoTask:Resume((TimeUtil.GetCurrentTimeMillis() - self._startTimeMs) / 1000)
      end
    end
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 103-137.
-- First live path: PRIMARY._G[string:CoWaitUntil]
CoCommandDef.CoWaitUntil = function(waitUntilCallback)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"
  if waitUntilCallback == nil then
    function waitUntilCallback()
      return true
    end
  end

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._startTimeMs = TimeUtil.GetCurrentTimeMillis()
    LuaTickController:Get():RegisterTick(self)
  end

  function CoCmd:OnCancel(OwnerCoTask)
    LuaTickController:Get():RemoveTick(self)
  end

  function CoCmd:Update(dltTime)
    if waitUntilCallback() then
      LuaTickController:Get():RemoveTick(self)
      if self._ownerCoTask ~= nil then
        self._ownerCoTask:Resume((TimeUtil.GetCurrentTimeMillis() - self._startTimeMs) / 1000)
      end
    end
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 143-195.
-- First live path: PRIMARY._G[string:CoWaitAllTaskFinished]
CoCommandDef.CoWaitAllTaskFinished = function(...)
  local CoCmd = {}
  local coIndexList = {}
  for i, index in ipairs({
    ...
  }) do
    if type(index) == "number" and table.contains(coIndexList, index) == false then
      table.insert(coIndexList, index)
    end
  end
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._ownerCoManager = OwnerCoTask._coManager
    self._ownerCoIndex = OwnerCoTask._coIndex
    local runningCoIndexList = {}
    for i, coIndex in ipairs(coIndexList) do
      if self._ownerCoManager:IsCoroutineRunning(coIndex) and coIndex ~= self._ownerCoIndex then
        table.insert(runningCoIndexList, coIndex)
      end
    end
    if #runningCoIndexList == 0 then
      Timer.DelayCall(0.01, function()
        self._ownerCoTask:Resume()
      end)
      return
    end
    self._coResultCallback = {}
    for i, coIndex in ipairs(runningCoIndexList) do
      self._coResultCallback[coIndex] = self._ownerCoManager:AddCoroutineResultCallback(coIndex, function(...)
        self._coResultCallback[coIndex] = nil
        if table.nums(self._coResultCallback) == 0 then
          self._ownerCoTask:Resume()
        end
      end)
    end
  end

  function CoCmd:OnCancel(OwnerCoTask)
    for coIndex, callbackIndex in pairs(self._coResultCallback) do
      self._ownerCoManager:RemoveCoroutineResultCallback(coIndex, callbackIndex)
    end
    self._coResultCallback = {}
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 201-256.
-- First live path: PRIMARY._G[string:CoWaitAnyTaskFinished]
CoCommandDef.CoWaitAnyTaskFinished = function(...)
  local CoCmd = {}
  local coIndexList = {}
  for i, index in ipairs({
    ...
  }) do
    if type(index) == "number" and table.contains(coIndexList, index) == false then
      table.insert(coIndexList, index)
    end
  end
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._ownerCoManager = OwnerCoTask._coManager
    self._ownerCoIndex = OwnerCoTask._coIndex
    local runningCoIndexList = {}
    for i, coIndex in ipairs(coIndexList) do
      if self._ownerCoManager:IsCoroutineRunning(coIndex) and coIndex ~= self._ownerCoIndex then
        table.insert(runningCoIndexList, coIndex)
      end
    end
    if #runningCoIndexList ~= #coIndexList then
      Timer.DelayCall(0.01, function()
        self._ownerCoTask:Resume()
      end)
      return
    end
    self._coResultCallback = {}
    for i, coIndex in ipairs(runningCoIndexList) do
      self._coResultCallback[coIndex] = self._ownerCoManager:AddCoroutineResultCallback(coIndex, function(...)
        self._coResultCallback[coIndex] = nil
        for coIndex, callbackIndex in pairs(self._coResultCallback) do
          self._ownerCoManager:RemoveCoroutineResultCallback(coIndex, callbackIndex)
        end
        self._coResultCallback = {}
        self._ownerCoTask:Resume()
      end)
    end
  end

  function CoCmd:OnCancel(OwnerCoTask)
    for coIndex, callbackIndex in pairs(self._coResultCallback) do
      self._ownerCoManager:RemoveCoroutineResultCallback(coIndex, callbackIndex)
    end
    self._coResultCallback = {}
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 264-268.
-- First live path: PRIMARY._G[string:CoLockMutex].<upvalue:AddCoMutexReleaseDelegate>
CoCommandDef.CoLockMutex = function(func)
  CoMutexFuncIndex = CoMutexFuncIndex + 1
  CoMutexReleaseFuncTbl[CoMutexFuncIndex] = func
  return CoMutexFuncIndex
end

-- Original source @CoCommandDef.lua, lines 270-275.
-- First live path: PRIMARY._G[string:CoLockMutex].<upvalue:RemoveCoMutexReleaseDelegate>
CoCommandDef.CoLockMutex__L270_275 = function(index)
  if index == nil then
    return
  end
  CoMutexReleaseFuncTbl[index] = nil
end

-- Original source @CoCommandDef.lua, lines 277-301.
-- First live path: PRIMARY._G[string:ManualReleaseCoMutex].<upvalue:BroadcastCoMutexRelease>
CoCommandDef.ManualReleaseCoMutex = function()
  local function DoBroadcastCoMutexRelease(mutexId)
    local copyMutexFuncTbl = {}
    
    for k, v in pairs(CoMutexReleaseFuncTbl) do
      copyMutexFuncTbl[k] = v
    end
    for k, v in pairs(copyMutexFuncTbl) do
      if v ~= nil then
        v()
      end
    end
  end

  if bInsideBroadcastCoMutexRelease == true then
    print("BroadcastCoMutexRelease is called inside BroadcastCoMutexRelease, delay 0.01s")
    Timer.DelayCall(0.01, BroadcastCoMutexRelease)
    return
  end
  bInsideBroadcastCoMutexRelease = true
  trycall(DoBroadcastCoMutexRelease)
  bInsideBroadcastCoMutexRelease = false
end

-- Original source @CoCommandDef.lua, lines 306-350.
-- First live path: PRIMARY._G[string:CoLockMutex]
CoCommandDef.CoLockMutex__L306_350 = function(mutexId)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    if CoMutexDict[mutexId] == nil then
      self:LockMutex()
      return
    end
    if CoMutexDict[mutexId] == OwnerCoTask then
      self._ownerCoTask:Resume()
      return
    end
    self._coMutexFuncIndex = AddCoMutexReleaseDelegate(function()
      if CoMutexDict[mutexId] ~= nil then
        return
      end
      RemoveCoMutexReleaseDelegate(self._coMutexFuncIndex)
      self:LockMutex()
    end)
  end

  function CoCmd:OnCancel(OwnerCoTask)
    RemoveCoMutexReleaseDelegate(self._coMutexFuncIndex)
  end

  function CoCmd:LockMutex()
    CoMutexDict[mutexId] = self._ownerCoTask
    self._ownerCoTask:__currentCoMutexDict()[mutexId] = 0
    self._ownerCoTask:Resume()
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 363-392.
-- First live path: PRIMARY._G[string:CoCheckMutex]
CoCommandDef.CoCheckMutex = function(mutexId)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    if CoMutexDict[mutexId] == nil then
      OwnerCoTask:Resume(ECoMutexCheckResult.NotLocked)
      return
    end
    if CoMutexDict[mutexId] ~= OwnerCoTask then
      OwnerCoTask:Resume(ECoMutexCheckResult.LockedByOther)
      return
    end
    if OwnerCoTask:__currentCoMutexDict()[mutexId] == nil then
      OwnerCoTask:Resume(ECoMutexCheckResult.LockedByCurrentTaskPrevHandle)
      return
    end
    OwnerCoTask:Resume(ECoMutexCheckResult.LockedByCurrentTaskCurrentHandle)
  end

  function CoCmd:OnCancel(OwnerCoTask)
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 397-421.
-- First live path: PRIMARY._G[string:CoReleaseMutex]
CoCommandDef.CoReleaseMutex = function(mutexId)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    if CoMutexDict[mutexId] ~= OwnerCoTask then
      OwnerCoTask:Resume()
      return
    end
    if OwnerCoTask:__currentCoMutexDict()[mutexId] ~= nil then
      CoMutexDict[mutexId] = nil
      OwnerCoTask:__currentCoMutexDict()[mutexId] = nil
      BroadcastCoMutexRelease()
    end
    OwnerCoTask:Resume()
  end

  function CoCmd:OnCancel(OwnerCoTask)
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 423-425.
-- First live path: PRIMARY._G[string:GetCoMutexDict]
CoCommandDef.GetCoMutexDict = function()
  return CoMutexDict
end

-- Original source @CoCommandDef.lua, lines 427-444.
-- First live path: PRIMARY._G[string:ManualReleaseCoMutex]
CoCommandDef.ManualReleaseCoMutex__L427_444 = function(mutexDict)
  if mutexDict == nil then
    return
  end
  if table.nums(mutexDict) == 0 then
    return
  end
  for mutexId, v in pairs(mutexDict) do
    if mutexId ~= nil and v ~= nil then
      CoMutexDict[mutexId] = nil
    end
  end
  BroadcastCoMutexRelease()
end

-- Original source @CoCommandDef.lua, lines 452-495.
-- First live path: PRIMARY._G[string:CoAsynCallback]
CoCommandDef.CoAsynCallback = function(AsyncCallFunc, ...)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"
  local Params = {
    ...
  }

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._AsyncCallFunc = AsyncCallFunc
    self._Params = Params
    self._cancelled = false
    local CallbackIndex = table.indexof(self._Params, CO_ASYNCALLBACK_PLACEHOLDER)
    
    local function RealCallback(...)
      if self._cancelled == true then
        return
      end
      self:Callback(...)
    end
    
    if CallbackIndex ~= 0 then
      self._Params[CallbackIndex] = RealCallback
    else
      table.insert(self._Params, RealCallback)
    end
    self._AsyncCallFunc(table.unpack(self._Params))
  end

  function CoCmd:OnCancel(OwnerCoTask)
    self._cancelled = true
  end

  function CoCmd:Callback(...)
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume(...)
    end
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 508-570.
-- First live path: PRIMARY._G[string:CoPbRequest]
CoCommandDef.CoPbRequest = function(ProtoClass, ReqArgs, SendParams, TimeoutInSeconds)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._pbReq = ProtoClass:New()
    self._cancelled = false
    if ReqArgs ~= nil and type(ReqArgs) == "table" then
      for k, v in pairs(ReqArgs) do
        CoCmd._pbReq[k] = v
      end
    end
    self._pbReq:Request(function(res)
      if self._cancelled == true then
        return
      end
      self:OnReceiveResponse(res)
    end, SendParams)
    if TimeoutInSeconds ~= nil then
      self._timeoutHandle = Timer.DelayCall(TimeoutInSeconds, function()
        self:OnTimeout()
      end)
    end
  end

  function CoCmd:OnCancel(OwnerCoTask)
    self._cancelled = true
    if self._timeoutHandle ~= nil then
      Timer.CancelDelay(self._timeoutHandle)
      self._timeoutHandle = nil
    end
  end

  function CoCmd:OnTimeout()
    self._timeoutHandle = nil
    self._cancelled = true
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume()
    end
  end

  function CoCmd:OnReceiveResponse(res)
    if self._timeoutHandle ~= nil then
      Timer.CancelDelay(self._timeoutHandle)
      self._timeoutHandle = nil
    end
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume(res)
    end
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 577-634.
-- First live path: PRIMARY._G[string:CoMultiPbRequest]
CoCommandDef.CoMultiPbRequest = function(PbReqPacks, SendParams, TimeoutInSeconds)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._reqPacks = PbReqPacks
    self._recvRes = {}
    for index, pbReq in ipairs(PbReqPacks) do
      pbReq:Request(function(res)
        if self._cancelled == true then
          return
        end
        self:OnReceiveResponse(index, res)
      end, SendParams)
    end
    if TimeoutInSeconds ~= nil then
      self._timeoutHandle = Timer.DelayCall(TimeoutInSeconds, function()
        self:OnTimeout()
      end)
    end
  end

  function CoCmd:OnCancel(OwnerCoTask)
    self._cancelled = true
    if self._timeoutHandle ~= nil then
      Timer.CancelDelay(self._timeoutHandle)
      self._timeoutHandle = nil
    end
  end

  function CoCmd:OnTimeout()
    self._timeoutHandle = nil
    self._cancelled = true
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume(self._recvRes)
    end
  end

  function CoCmd:OnReceiveResponse(index, res)
    self._recvRes[index] = res
    if table.nums(self._recvRes) == #self._reqPacks and self._ownerCoTask ~= nil then
      if self._timeoutHandle ~= nil then
        Timer.CancelDelay(self._timeoutHandle)
        self._timeoutHandle = nil
      end
      self._ownerCoTask:Resume(self._recvRes)
    end
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 645-724.
-- First live path: PRIMARY._G[string:CoHttpRequest]
CoCommandDef.CoHttpRequest = function(Url, Verb, RequestBody, HeaderTable, TimeoutInSeconds)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"
  if Verb == nil then
    Verb = "Get"
  end

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    local HttpModule = FHttpModule.Get()
    self._httpReq = HttpModule:CreateRequest()
    self._cancelled = false
    self._httpReq:OnProcessRequestComplete():Bind(function(HttpRequest, HttpResponse, bSucceeded)
      if self._cancelled == true then
        return
      end
      self:OnReceiveResponse(HttpRequest, HttpResponse, bSucceeded)
    end)
    self._httpReq:SetURL(Url)
    self._httpReq:SetVerb(Verb)
    if RequestBody ~= nil then
      self._httpReq:SetContentAsString(RequestBody)
    end
    if HeaderTable ~= nil and type(HeaderTable) == "table" then
      for k, v in pairs(HeaderTable) do
        self._httpReq:SetHeader(k, v)
      end
    end
    self._httpReq:ProcessRequest()
    if TimeoutInSeconds ~= nil then
      self._timeoutHandle = Timer.DelayCall(TimeoutInSeconds, function()
        self:OnTimeout()
      end)
    end
  end

  function CoCmd:OnCancel(OwnerCoTask)
    self._cancelled = true
    if self._timeoutHandle ~= nil then
      Timer.CancelDelay(self._timeoutHandle)
      self._timeoutHandle = nil
    end
  end

  function CoCmd:OnTimeout()
    self._timeoutHandle = nil
    self._cancelled = true
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume(self._httpReq, nil, false)
    end
  end

  function CoCmd:OnReceiveResponse(HttpRequest, HttpResponse, bSucceeded)
    if self._timeoutHandle ~= nil then
      Timer.CancelDelay(self._timeoutHandle)
      self._timeoutHandle = nil
    end
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume(HttpRequest, HttpResponse, bSucceeded)
    end
  end

  return CoCmd
end

-- Original source @CoCommandDef.lua, lines 730-790.
-- First live path: PRIMARY._G[string:CoMultiHttpRequest]
CoCommandDef.CoMultiHttpRequest = function(HttpReqPacks, TimeoutInSeconds)
  local CoCmd = {}
  CoCmd.__CoYieldType__ = "suspend"

  function CoCmd:OnSuspend(OwnerCoTask)
    self._ownerCoTask = OwnerCoTask
    self._reqPacks = HttpReqPacks
    self._recvRes = {}
    for index, httpReq in ipairs(HttpReqPacks) do
      httpReq:OnProcessRequestComplete():Bind(function(HttpRequest, HttpResponse, bSucceeded)
        if self._cancelled == true then
          return
        end
        self:OnReceiveResponse(index, {
          HttpRequest,
          HttpResponse,
          bSucceeded
        })
      end)
      httpReq:ProcessRequest()
    end
    if TimeoutInSeconds ~= nil then
      self._timeoutHandle = Timer.DelayCall(TimeoutInSeconds, function()
        self:OnTimeout()
      end)
    end
  end

  function CoCmd:OnCancel(OwnerCoTask)
    self._cancelled = true
    if self._timeoutHandle ~= nil then
      Timer.CancelDelay(self._timeoutHandle)
      self._timeoutHandle = nil
    end
  end

  function CoCmd:OnTimeout()
    self._timeoutHandle = nil
    self._cancelled = true
    if self._ownerCoTask ~= nil then
      self._ownerCoTask:Resume(self._recvRes)
    end
  end

  function CoCmd:OnReceiveResponse(index, res)
    self._recvRes[index] = res
    if table.nums(self._recvRes) == #self._reqPacks and self._ownerCoTask ~= nil then
      if self._timeoutHandle ~= nil then
        Timer.CancelDelay(self._timeoutHandle)
        self._timeoutHandle = nil
      end
      self._ownerCoTask:Resume(self._recvRes)
    end
  end

  return CoCmd
end

return CoCommandDef
