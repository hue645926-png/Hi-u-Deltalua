-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Promise
-- Debug source: @Promise.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Promise.lua
-- Native chunk: module_bytecode/000034_Promise.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local Promise2 = class("Promise2", LuaObject)

local function GetDebugName(obj)
  if type(obj) == "table" then
    return obj._debugName and tostring(obj._debugName) or tostring(obj)
  end
  return tostring(obj)
end

local function IsCallable(obj)
  if type(obj) == "function" then
    return true
  end
  local mt = getmetatable(obj)
  if not mt then
    return false
  end
  if type(mt.__call) == "function" then
    return true
  end
  return false
end

local function IsIndexable(obj)
  if type(obj) == "table" then
    return true
  end
  if type(obj) == "userdata" then
    local mt = getmetatable(obj)
    if not mt then
      return false
    end
    return mt.__index ~= nil
  end
  return false
end

local function IsThenable_Inner(obj)
  if not IsIndexable(obj) then
    return false
  end
  return IsCallable(obj.Then)
end

local function IsThenable(obj, fError)
  local result = false
  local success, result = pcall(IsThenable_Inner, obj)
  return success and result
end

local function xpcall_packed(func, handler, ...)
  local function packHelper(first, ...)
    return first, table.pack(...)
  end
  
  return packHelper(xpcall(func, handler, ...))
end

function Promise2.New(optExecutor, optDebugName)
  return Promise2:NewIns(optExecutor, optDebugName)
end

function Promise2.NewRejected(...)
  local obj = Promise2.New()
  obj:Reject(...)
  return obj
end

function Promise2.NewResolved(...)
  local obj = Promise2.New()
  obj:Resolve(...)
  return obj
end

function Promise2.NewError(...)
  local obj = Promise2.New()
  obj:_Error(...)
  return obj
end

function Promise2:Ctor(optExecutor, optDebugName)
  self._state = "pending"
  self._packedValue = table.pack()
  self._isError = false
  self._errTrace = nil
  self._debugName = nil
  self:PromiseDbgName(optDebugName)
  
  function self.fResolve(...)
    self:Resolve(...)
  end
  
  function self.fReject(...)
    self:Reject(...)
  end
  
  self._queue = {}
  self:_DerivedInit()
  self:_Execute(optExecutor)
end

function Promise2:_DerivedInit()
end

function Promise2:_Execute(optExecutor)
  if not IsCallable(optExecutor) then
    optExecutor = nil
  end
  if optExecutor then
    self:_ProtectedExec(optExecutor, self.fResolve, self.fReject)
  end
end

function Promise2.ConvertLegacy(unknownPromise)
  if not unknownPromise then
    return
  end
  if unknownPromise.OnRejecteds then
    logwarning("[Promise2] converted legacy promise ", unknownPromise)
    local p = Promise2.New()
    unknownPromise:Then(function(value)
      p:Resolve(value)
    end, function(value)
      p:Reject(value)
    end)
    return p
  end
  return unknownPromise
end

function Promise2:Resolve(...)
  if self._state ~= "pending" then
    return
  end
  local pack = table.pack(...)
  local isPacked = pack.n > 1
  local value = pack[1]
  if self._debugName then
    loginfo(string.format("[Promise2] RESOLVE [%s]", self._debugName))
  end
  if not isPacked then
    if value == self then
      self:Reject("Can't resolve a promise with itself as value.")
      return
    end
    if IsThenable(value) then
      if self._debugName then
        loginfo(string.format("[Promise2] ADOPT_STATE [%s] <- [%s]", self._debugName, GetDebugName(value)))
      end
      self:_AdoptStateFromThenable(value)
      return
    end
  end
  self._packedValue = pack
  self._state = "fulfilled"
  self:_ProcessQueue()
end

function Promise2:Reject(...)
  if self._state ~= "pending" then
    return
  end
  if self._debugName then
    loginfo(string.format("[Promise2] REJECT [%s]", self._debugName))
  end
  self._packedValue = table.pack(...)
  self._state = "rejected"
  self:_ProcessQueue()
end

local PROMISE2_TRACE_ERROR = true
local PROMISE2_SHOW_ERROR = true
local PROMISE2_CAN_RESUME = true

function Promise2:_ErrHandler(...)
  local trace = ""
  local err = (...)
  if PROMISE2_TRACE_ERROR then
    trace = debug.traceback(err)
  end
  logerror(err, trace)
  if PROMISE2_SHOW_ERROR and ULuaExtension and ULuaExtension.GetLuaErrTipsFlag() then
    local dispText = string.format([[
Error in promise %s (execution resumed)
%s
%s]], GetDebugName(self), err, trace)
    ULuaExtension.LuaErrTipsWithoutFrameWork(dispText)
  end
  if not PROMISE2_CAN_RESUME then
    error(err)
    return
  else
    self:_ErrorInner(trace, err)
  end
end

function Promise2:_ProtectedExec(func, ...)
  local function handler(err)
    self:_ErrHandler(err)
  end
  
  local success, results = xpcall_packed(func, handler, ...)
  return success, results
end

function Promise2:_Error(...)
  self:_ErrorInner(debug.traceback(), ...)
end

function Promise2:_ErrorInner(trace, ...)
  self._isError = true
  self._errTrace = trace
  local pack = {
    ...
  }
  self._errMsg = pack[1]
  logerror(string.format([[
Lua promise %s is being rejected by an error: %s 
 %s]], self, self._errMsg, self._errTrace))
  self:Reject(...)
end

function Promise2:_PropagateError(trace, errMsg, ...)
  self._isError = true
  self._errTrace = trace
  self._errMsg = errMsg
  self:Reject(...)
end

function Promise2:Then(onFulfilled, onRejected, optDbgChainedPromiseName)
  if self._debugName and not optDbgChainedPromiseName then
    optDbgChainedPromiseName = string.format("%s:Then", self._debugName)
  end
  if optDbgChainedPromiseName then
    loginfo(string.format("[Promise2] CHAIN [%s] THEN [%s]", GetDebugName(self._debugName), optDbgChainedPromiseName))
  end
  local queueItem = {
    onFulfilled = onFulfilled,
    onRejected = onRejected,
    promise = Promise2:NewIns(nil, optDbgChainedPromiseName)
  }
  if self._state == "pending" then
    table.insert(self._queue, queueItem)
    return queueItem.promise
  else
    self:_ProcessQueueItem(queueItem)
    return queueItem.promise
  end
end

function Promise2:Else(onRejected)
  return self:Then(nil, onRejected)
end

function Promise2:Always(onDone)
  return self:Then(onDone, onDone)
end

function Promise2:ThenCB(cbOnFulfilled, _, cbOnRejected, _)
  return self:Then(cbOnFulfilled, cbOnRejected)
end

function Promise2:_ProcessQueue()
  while #self._queue > 0 do
    local queueItem = table.remove(self._queue, 1)
    self:_ProcessQueueItem(queueItem)
  end
end

function Promise2:_ProcessQueueItem(queueItem)
  if self._state == "pending" then
    return
  end
  local funcName = self._state == "fulfilled" and "onFulfilled" or "onRejected"
  local func = queueItem[funcName]
  if not IsCallable(func) then
    self:_PropagateDoneState(queueItem.promise)
    return
  end
  local success, results = queueItem.promise:_ProtectedExec(func, table.unpack(self._packedValue))
  if not success then
    return
  end
  queueItem.promise:Resolve(table.unpack(results, 1, results.n))
end

function Promise2:_AdoptStateFromThenable(other)
  if self._state ~= "pending" then
    return
  end
  self:_ProtectedExec(other.Then, other, self.fResolve, self.fReject)
end

function Promise2:_PropagateDoneState(other)
  if not (self._state ~= "pending" and other) or other._state ~= "pending" then
    return
  end
  if self._isError then
    other:_PropagateError(self._errTrace, self._errMsg, table.unpack(self._packedValue))
  elseif self._state == "fulfilled" then
    other:Resolve(table.unpack(self._packedValue))
  else
    other:Reject(table.unpack(self._packedValue))
  end
end

function Promise2:PassThrough(next)
  return self:Then(next.fResolve, next.fReject)
end

function Promise2:PromiseDbgName(dbgName)
  self._debugName = dbgName
  if dbgName then
    loginfo(string.format("[Promise2] PROMISE [%s]", dbgName))
  end
  return self
end

function Promise2:IsResolved()
  return self._state == "fulfilled"
end

function Promise2:IsRejected()
  return self._state == "rejected"
end

function Promise2:IsPending()
  return self._state == "pending"
end

function Promise2:GetValue()
  if self:IsPending() then
    return nil
  end
  return table.unpack(self._packedValue)
end

function Promise2:GetResolveValue()
  if not self:IsResolved() then
    return nil
  end
  return table.unpack(self._packedValue)
end

function Promise2:GetRejectValue()
  if not self:IsRejected() then
    return nil
  end
  return table.unpack(self._packedValue)
end

Promise2.PC_RESOLVE = {}
Promise2.PC_REJECT = {}

function Promise2.PromiseCall(func, ...)
  local p = Promise2.New()
  local args = table.pack(...)
  for idx = 1, args.n do
    local arg = args[idx]
    if arg == Promise2.PC_RESOLVE then
      args[idx] = p.fResolve
    elseif arg == Promise2.PC_REJECT then
      args[idx] = p.fReject
    end
  end
  func(table.unpack(args))
  return p
end

function Promise2.PromiseSelfCall(obj, funcName, ...)
  if not obj then
    return Promise2.NewRejected()
  end
  if not funcName then
    return Promise2.NewRejected()
  end
  if not obj[funcName] then
    return Promise2.NewRejected()
  end
  return Promise2.PromiseCall(obj[funcName], obj, ...)
end

function Promise2.AsyncFunc2PromiseFunc(func, ...)
  return function(...)
    return Promise2.PromiseCall(func, ...)
  end
end

function Promise2.Combine(promises, method, emptyResult)
  method = method or "all"
  if emptyResult == nil then
    emptyResult = true
  end
  if not promises or table.isempty(promises) then
    if emptyResult then
      return Promise2.NewResolved()
    else
      return Promise2.NewRejected()
    end
  end
  local p = Promise2.New()
  local totalCnt = #promises
  local fulfillmentCnt = 0
  local rejectionCnt = 0
  
  local function HandlePromiseReturn(promise, index)
    if not p:IsPending() then
      return
    end
    if method == "&" and promise:IsRejected() then
      p:Reject(index)
      return
    elseif method == "|" and promise:IsResolved() then
      p:Resolve(index)
      return
    end
    if promise:IsResolved() then
      fulfillmentCnt = fulfillmentCnt + 1
    else
      rejectionCnt = rejectionCnt + 1
    end
    if rejectionCnt + fulfillmentCnt < totalCnt then
      return
    end
    if method == "all" then
      p:Resolve()
      return
    elseif method == "&" and rejectionCnt == 0 then
      p:Resolve()
      return
    elseif method == "|" and 0 < fulfillmentCnt then
      p:Resolve()
      return
    else
      p:Reject()
      return
    end
  end
  
  for i, promise in ipairs(promises) do
    promise:Then(function()
      HandlePromiseReturn(promise, i)
    end, function()
      HandlePromiseReturn(promise, i)
    end)
  end
  return p
end

Promise2.TIMEOUT = {}

function Promise2.Timeout(promise, timeout)
  local p = Promise2.New()
  promise:Then(function(...)
    if p:IsPending() then
      p:Resolve(...)
    end
  end, function(...)
    if p:IsPending() then
      p:Reject(...)
    end
  end)
  Timer.DelayCall(timeout, function()
    if p:IsPending() then
      p:Reject(Promise2.TIMEOUT)
    end
  end)
  return p
end

function Promise2.Wait(time)
  local p = Promise2.New()
  Timer.DelayCall(time, function()
    p:Resolve()
  end)
  return p
end

function Promise2.Poll(endCondition, pollInterval, timeout)
  local result = endCondition()
  if result then
    return Promise2.NewResolved(result)
  end
  local p = Promise2.New()
  local startTime = os.clock()
  local isTimeOut = true
  local wait = Promise2.TimerWhile(pollInterval, function()
    result = endCondition()
    if result then
      isTimeOut = false
      return false
    end
    if os.clock() - startTime > timeout then
      return false
    end
    return true
  end)(function()
  end)
  wait:Then(function()
    if isTimeOut then
      p:Reject(Promise2.TIMEOUT)
    else
      p:Resolve(result)
    end
  end, function()
    wait:_PropagateDoneState(p)
  end)
  return p
end

function Promise2.For(f, s, var)
  return setmetatable({}, {
    __call = function(_, body)
      return Promise2.For_Inner(body, f, s, var)
    end
  })
end

function Promise2.Fori(ibegin, iend, step)
  step = step or 1
  assert(step ~= 0)
  local current = ibegin - step
  
  local function iter()
    current = current + step
    if 0 < step and current > iend or step < 0 and current < iend then
      return nil
    end
    return current
  end
  
  return Promise2.For(iter)
end

function Promise2.While(cond)
  local function iter()
    if cond() then
      return true
    else
      return nil
    end
  end
  
  return Promise2.For(iter)
end

function Promise2.For_Inner(body, f, s, var)
  local p = Promise2.New()
  local fHelper
  
  function fHelper()
    local vars = table.pack(f(s, var))
    if vars[1] == nil then
      p:Resolve()
      return
    end
    var = vars[1]
    local ok, results = p:_ProtectedExec(body, table.unpack(vars))
    if not ok then
      return
    end
    local nextPromise = results[1]
    if not nextPromise then
      local bodyInfo = debug.getinfo(body, "nS")
      local diagStr = (bodyInfo.name or "?") .. " @ " .. bodyInfo.source .. ":" .. bodyInfo.linedefined
      p:_Error("Async for body must return a promise (" .. diagStr .. ")")
      return
    end
    nextPromise:Then(fHelper, function(...)
      nextPromise:_PropagateDoneState(p)
    end)
  end
  
  fHelper()
  return p
end

function Promise2.TimerFor(interval, f, s, var)
  return setmetatable({}, {
    __call = function(_, body)
      return Promise2.TimerFor_Inner(interval, body, f, s, var)
    end
  })
end

function Promise2.TimerFori(interval, ibegin, iend, step)
  step = step or 1
  assert(step ~= 0)
  local current = ibegin - step
  
  local function iter()
    current = current + step
    if 0 < step and current > iend or step < 0 and current < iend then
      return nil
    end
    return current
  end
  
  return Promise2.TimerFor(interval, iter)
end

function Promise2.TimerWhile(interval, cond)
  return Promise2.TimerFor(interval, function()
    return cond() and true or nil
  end)
end

function Promise2.TimerFor_Inner(interval, body, f, s, var)
  assert(0 < interval)
  local p = Promise2.New()
  local timer
  
  local function fHelper()
    local iterOk, iteResult = p:_ProtectedExec(f, s, var)
    if not iterOk then
      return
    end
    local var1 = iteResult[1]
    if var1 == nil then
      p:Resolve()
      return
    end
    var = var1
    local bodyOk, _ = p:_ProtectedExec(body, table.unpack(iteResult, 1, iteResult.n))
    if not bodyOk then
      return
    end
  end
  
  timer = Timer.DelayCallSomeTimes(interval, 0, fHelper)
  p:Always(function()
    Timer.CancelDelay(timer)
  end)
  return p
end

local CancellablePromise = class("CancellablePromise", Promise2)
Promise2.CancellablePromise = CancellablePromise

function CancellablePromise:Ctor()
end

function CancellablePromise.New(optExecutor, optDebugName)
  return CancellablePromise:NewIns(optExecutor, optDebugName)
end

function CancellablePromise:_DerivedInit()
  self._cancelHandler = nil
  self._cancelRequested = false
  self._cancelReason = table.pack()
end

function CancellablePromise:_Execute(optExecutor)
  if not IsCallable(optExecutor) then
    return
  end
  
  local function wrappedExecutor(resolve, reject)
    optExecutor(resolve, reject, self)
  end
  
  Promise2._Execute(self, wrappedExecutor)
end

Promise2.ERR_ALREADY_CANCELLED = {}
Promise2.ERR_ALREADY_DONE = {}
Promise2.ERR_EXECUTOR_UNHANDLED = {}
Promise2.CANCELED = {
  __promise_cancel = true,
  result = table.pack()
}

function Promise2.MakeCancelResult(...)
  local result = {
    __promise_cancel = true,
    result = table.pack(...)
  }
  return result
end

function Promise2.UnpackCancelResult(result)
  if type(result) == "table" and result.__promise_cancel then
    return true, table.unpack(result.result, 1, result.result.n)
  end
  return nil
end

function CancellablePromise:Cancel(...)
  if self._cancelRequested then
    return Promise2.NewRejected(Promise2.ERR_ALREADY_CANCELLED)
  elseif not self:IsPending() then
    return Promise2.NewRejected(Promise2.ERR_ALREADY_DONE)
  end
  self._cancelRequested = true
  self._cancelReason = table.pack(...)
  if not self._cancelHandler then
    return Promise2.NewRejected(Promise2.ERR_EXECUTOR_UNHANDLED)
  end
  local reply = self._cancelHandler(...)
  if IsThenable(reply) then
    return reply
  else
    return Promise2.NewResolved(reply)
  end
end

function CancellablePromise:OnCancel(handler)
  self._cancelHandler = handler
end

function CancellablePromise:UseDefaultCancel(bAutoReject)
  bAutoReject = setdefault(bAutoReject, true)
  self:OnCancel(function(...)
    if bAutoReject then
      self:Reject(Promise2.MakeCancelResult(...))
    end
  end)
  return self
end

function CancellablePromise:UseDeferredCancel(bAutoReject)
  bAutoReject = setdefault(bAutoReject, true)
  local p = Promise2.New()
  self:OnCancel(function()
    if bAutoReject then
      p:Then(function(...)
        self:Reject(Promise2.MakeCancelResult(...))
      end)
    end
    return p
  end)
  return p
end

function CancellablePromise:ShouldContinue()
  return not self._cancelRequested and self:IsPending()
end

function CancellablePromise:ShouldStop()
  return self._cancelRequested or not self:IsPending()
end

function CancellablePromise:IsCancelRequested()
  return self._cancelRequested
end

function CancellablePromise:NoCancelRequested()
  return not self._cancelRequested
end

function CancellablePromise:GetCancelReason()
  if not self._cancelRequested then
    return nil
  end
  return table.unpack(self._cancelReason, 1, self._cancelReason.n)
end

function CancellablePromise:GetMarkedCancelReason()
  if not self._cancelRequested then
    return nil
  end
  return self._cancelReason
end

local AsyncChain = class("AsyncChain", Object)
Promise2.AsyncChain = AsyncChain

function AsyncChain.New(cancelMode)
  return AsyncChain:NewIns(cancelMode)
end

function AsyncChain:Ctor(cancelMode)
  self._p = Promise2.CancellablePromise.New()
  if cancelMode == "deferred" then
    self._pCancelReply = self._p:UseDeferredCancel()
  elseif cancelMode == "immediate" then
    self._p:UseDefaultCancel()
  end
  self._pNext = Promise2.NewResolved()
  self._exitInfo = nil
end

function AsyncChain:Append(onResolved, onRejected)
  self._pNext = self._pNext:Then(onResolved, onRejected)
  return self, self._pNext
end

function AsyncChain:AppendP(promise)
  self._pNext = self._pNext:PassThrough(promise)
end

function AsyncChain:CheckCancel(optExitLabel, optCleanUpSetInfo)
  return self:Append(function(...)
    if self._p:ShouldStop() then
      if self._pCancelReply then
        self._pCancelReply:Resolve()
      end
      self._exitLabel = optExitLabel
      if optCleanUpSetInfo then
        self._exitInfo = optCleanUpSetInfo(self)
      end
      return Promise2.NewRejected(self._p:GetMarkedCancelReason())
    end
    return ...
  end)
end

function AsyncChain:Finalize()
  self._pNext:PassThrough(self._p)
  return self
end

function AsyncChain:HandleCancel(handler)
  self._p:Else(function(result)
    local function Inner(isCancel, ...)
      if isCancel then
        handler(self, ...)
      end
    end
    
    Inner(Promise2.UnpackCancelResult(result))
  end)
end

function AsyncChain:GetExitInfo()
  return self._exitLabel, self._exitInfo
end

function AsyncChain:GetPromise()
  return self._p
end

function AsyncChain:GetNext()
  return self._pNext
end

function Promise2.ProtoReq(proto, sendParam)
  return Promise2.New(function(resolve, reject)
    proto:Request(function(res)
      if res.result == 0 then
        resolve(res)
      else
        reject(res.result)
      end
    end, sendParam)
  end)
end

function Promise2.AsyncShowUI(uiid, ...)
  local p = Promise2.New()
  Facade.UIManager:AsyncShowUI(uiid, function(uiIns)
    p:Resolve(uiIns)
  end, nil, ...)
  return p
end

return Promise2
