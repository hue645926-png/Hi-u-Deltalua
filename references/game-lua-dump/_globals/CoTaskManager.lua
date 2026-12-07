-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CoTaskManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CoTaskManager = {}

-- Original source @CoTaskManager.lua, lines 9-27.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:Ctor]
CoTaskManager.gMapCls2DestroyFuncs_Ctor = function(self, CoManager, CoIndex, CoFunc)
  self._coManager = CoManager
  self._coIndex = CoIndex
  self._coExternalStack = CoTask.__buildStackTrace(6)
  self._coResultCallbackIndex = 0
  self._coResultCallback = {}
  self._coHandleStack = {}
  self._coMutexStack = {}
  self:__pushCoHandle(coroutine.create(CoFunc))
  self._coCommand = nil
end

-- Original source @CoTaskManager.lua, lines 30-35.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__currentCoHandle]
CoTaskManager.gMapCls2DestroyFuncs_currentCoHandle = function(self)
  if #self._coHandleStack == 0 then
    return nil
  end
  return self._coHandleStack[#self._coHandleStack]
end

-- Original source @CoTaskManager.lua, lines 38-43.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__currentCoMutexDict]
CoTaskManager.gMapCls2DestroyFuncs_currentCoMutexDict = function(self)
  if #self._coMutexStack == 0 then
    return nil
  end
  return self._coMutexStack[#self._coMutexStack]
end

-- Original source @CoTaskManager.lua, lines 46-49.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__pushCoHandle]
CoTaskManager.gMapCls2DestroyFuncs_pushCoHandle = function(self, CoHandle)
  table.insert(self._coHandleStack, CoHandle)
  table.insert(self._coMutexStack, {})
end

-- Original source @CoTaskManager.lua, lines 52-56.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__popCoHandle]
CoTaskManager.gMapCls2DestroyFuncs_popCoHandle = function(self)
  local mutexDict = table.remove(self._coMutexStack, #self._coMutexStack)
  ManualReleaseCoMutex(mutexDict)
  table.remove(self._coHandleStack, #self._coHandleStack)
end

-- Original source @CoTaskManager.lua, lines 59-114.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:Resume]
CoTaskManager.gMapCls2DestroyFuncs_Resume = function(self, ...)
  local resumeArgs = {
    ...
  }
  while true do
    if self:__currentCoHandle() == nil then
      return
    end
    local yieldArgPack = {
      coroutine.resume(self:__currentCoHandle(), unpack(resumeArgs))
    }
    if self:__currentCoHandle() == nil then
      return
    end
    if #yieldArgPack == 0 then
      self:__exception(self:__currentCoHandle(), "Unknown Exception!")
      return
    end
    if yieldArgPack[1] == false then
      self:__exception(self:__currentCoHandle(), yieldArgPack[2])
      return
    end
    if #yieldArgPack == 2 and type(yieldArgPack[2]) == "table" and yieldArgPack[2].__CoYieldType__ ~= nil then
      self._coCommand = yieldArgPack[2]
    else
      self._coCommand = nil
    end
    if self._coCommand ~= nil then
      if self._coCommand.__CoYieldType__ == "call" then
        self:__pushCoHandle(self._coCommand._coHandle)
        resumeArgs = self._coCommand._coArgs
      elseif self._coCommand.__CoYieldType__ == "suspend" then
        self._coCommand:OnSuspend(self)
        return
      else
        self._coCommand:OnSuspend(self)
        return
      end
    else
      table.remove(yieldArgPack, 1)
      resumeArgs = yieldArgPack
      if 1 >= #self._coHandleStack then
        self:__return(unpack(resumeArgs))
        return
      end
      self:__popCoHandle()
    end
  end
end

-- Original source @CoTaskManager.lua, lines 116-121.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:AddResultCallback]
CoTaskManager.gMapCls2DestroyFuncs_AddResultCallback = function(self, callback)
  self._coResultCallbackIndex = self._coResultCallbackIndex + 1
  local index = self._coResultCallbackIndex
  self._coResultCallback[index] = callback
  return index
end

-- Original source @CoTaskManager.lua, lines 123-125.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:RemoveResultCallback]
CoTaskManager.gMapCls2DestroyFuncs_RemoveResultCallback = function(self, callbackIndex)
  self._coResultCallback[callbackIndex] = nil
end

-- Original source @CoTaskManager.lua, lines 128-142.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__return]
CoTaskManager.gMapCls2DestroyFuncs_return = function(self, ...)
  for i, f in pairs(self._coResultCallback) do
    f(...)
  end
  for i, mutexDict in ipairs(self._coMutexStack) do
    ManualReleaseCoMutex(mutexDict)
  end
  self._coMutexStack = {}
  self._coHandleStack = {}
  self._coCommand = nil
  self._coManager._coTasksTbl[self._coIndex] = nil
end

-- Original source @CoTaskManager.lua, lines 145-170.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__exception]
CoTaskManager.gMapCls2DestroyFuncs_exception = function(self, CoHandle, ExceptionMsg)
  local CoCallStack = self:FormExceptionStackTrace(ExceptionMsg)
  local stacktrace = table.concat(CoCallStack, "\n")
  if self._coExceptionCallback ~= nil then
    self._coExceptionCallback(stacktrace)
  end
  stacktrace = stacktrace .. [[

  -----------------------External Call Stack-------------------------
  ]] .. table.concat(self._coExternalStack, "\n")
  xpcall_err_handle_lua(ExceptionMsg, stacktrace)
  if self._coCommand ~= nil and self._coCommand.OnCancel ~= nil then
    self._coCommand:OnCancel(self)
  end
  for i, mutexDict in ipairs(self._coMutexStack) do
    ManualReleaseCoMutex(mutexDict)
  end
  self._coMutexStack = {}
  self._coHandleStack = {}
  self._coCommand = nil
  self._coManager._coTasksTbl[self._coIndex] = nil
end

-- Original source @CoTaskManager.lua, lines 172-183.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:FormStackTrace]
CoTaskManager.gMapCls2DestroyFuncs_FormStackTrace = function(self)
  local CoStackTrace = {}
  for stackLevel, coHandle in ipairs(self._coHandleStack) do
    local info = debug.getinfo(coHandle, 1, "Snl")
    if info ~= nil then
      table.insert(CoStackTrace, 1, string.format("%s:%d", info.source, info.currentline))
    end
  end
  return CoStackTrace
end

-- Original source @CoTaskManager.lua, lines 185-196.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:FormExceptionStackTrace]
CoTaskManager.gMapCls2DestroyFuncs_FormExceptionStackTrace = function(self, ExceptionMsg)
  local CoStackTrace = {}
  for stackLevel, coHandle in ipairs(self._coHandleStack) do
    local info = debug.getinfo(coHandle, 1, "Snl")
    if info ~= nil then
      table.insert(CoStackTrace, 1, string.format("%s:%d", info.source, info.currentline))
    end
  end
  table.insert(CoStackTrace, 1, ExceptionMsg)
  return CoStackTrace
end

-- Original source @CoTaskManager.lua, lines 198-210.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__buildStackTrace]
CoTaskManager.gMapCls2DestroyFuncs_buildStackTrace = function(startLevel)
  local lines = {}
  local level = startLevel or 2
  for i = 1, 2 do
    local info = debug.getinfo(level, "Sl")
    if not info then
      break
    end
    local src = info.short_src or info.source or "?"
    local line = info.currentline or 0
    table.insert(lines, string.format("%s:%d", src, line))
    level = level + 1
  end
  return lines
end

-- Original source @CoTaskManager.lua, lines 213-225.
-- First live path: PRIMARY._G[string:gMapCls2DestroyFuncs][table:table: 000000013FA806C0].<key>[string:__cancel]
CoTaskManager.gMapCls2DestroyFuncs_cancel = function(self)
  if self._coCommand ~= nil and self._coCommand.OnCancel ~= nil then
    self._coCommand:OnCancel(self)
  end
  for i, mutexDict in ipairs(self._coMutexStack) do
    ManualReleaseCoMutex(mutexDict)
  end
  self._coMutexStack = {}
  self._coHandleStack = {}
  self._coCommand = nil
end

-- Original source @CoTaskManager.lua, lines 238-244.
-- First live path: PRIMARY._G[string:CoTaskManager][string:Ctor]
CoTaskManager.CoTaskManager_Ctor = function(self)
  self._coTasksTbl = {}
  self._coTaskIndex = 0
  table.insert(GCoTaskManagerList, self)
  trycall(self._InitSignature, self)
end

-- Original source @CoTaskManager.lua, lines 246-258.
-- First live path: PRIMARY._G[string:CoTaskManager][string:_InitSignature]
CoTaskManager.CoTaskManager_InitSignature = function(self)
  self._signature = "No Valid Signature"
  local info = debug.getinfo(7, "Sl")
  if info and info.short_src then
    local signatures = string.split(info.short_src, "/")
    if signatures ~= false then
      local fileName = signatures[#signatures]
      local line = info.currentline or 0
      self._signature = string.format("%s:%d", fileName, line)
    end
  end
end

-- Original source @CoTaskManager.lua, lines 264-275.
-- First live path: PRIMARY._G[string:CoTaskManager][string:StartCoroutine]
CoTaskManager.CoTaskManager_StartCoroutine = function(self, CoFunc, ...)
  self._coTaskIndex = self._coTaskIndex + 1
  local coIndex = self._coTaskIndex
  local coTask = CoTask:NewIns(self, coIndex, CoFunc)
  coTask:Resume(...)
  if coTask:__currentCoHandle() ~= nil then
    self._coTasksTbl[coIndex] = coTask
  end
  return coIndex
end

-- Original source @CoTaskManager.lua, lines 283-295.
-- First live path: PRIMARY._G[string:CoTaskManager][string:StartCoroutineForResult]
CoTaskManager.CoTaskManager_StartCoroutineForResult = function(self, ResultCallback, CoFunc, ...)
  self._coTaskIndex = self._coTaskIndex + 1
  local coIndex = self._coTaskIndex
  local coTask = CoTask:NewIns(self, coIndex, CoFunc)
  coTask:AddResultCallback(ResultCallback)
  coTask:Resume(...)
  if coTask:__currentCoHandle() ~= nil then
    self._coTasksTbl[coIndex] = coTask
  end
  return coIndex
end

-- Original source @CoTaskManager.lua, lines 300-302.
-- First live path: PRIMARY._G[string:CoTaskManager][string:IsCoroutineRunning]
CoTaskManager.CoTaskManager_IsCoroutineRunning = function(self, CoIndex)
  return self._coTasksTbl[CoIndex] ~= nil
end

-- Original source @CoTaskManager.lua, lines 306-312.
-- First live path: PRIMARY._G[string:CoTaskManager][string:StopCoroutine]
CoTaskManager.CoTaskManager_StopCoroutine = function(self, CoIndex)
  local coThread = self._coTasksTbl[CoIndex]
  if coThread ~= nil then
    coThread:__cancel()
    self._coTasksTbl[CoIndex] = nil
  end
end

-- Original source @CoTaskManager.lua, lines 316-318.
-- First live path: PRIMARY._G[string:CoTaskManager][string:RunningCoroutineCount]
CoTaskManager.CoTaskManager_RunningCoroutineCount = function(self)
  return table.nums(self._coTasksTbl)
end

-- Original source @CoTaskManager.lua, lines 321-327.
-- First live path: PRIMARY._G[string:CoTaskManager][string:StopAllCoroutines]
CoTaskManager.CoTaskManager_StopAllCoroutines = function(self)
  for coIndex, coThread in pairs(self._coTasksTbl) do
    coThread:__cancel()
  end
  self._coTasksTbl = {}
end

-- Original source @CoTaskManager.lua, lines 332-337.
-- First live path: PRIMARY._G[string:CoTaskManager][string:GetStackTrace]
CoTaskManager.CoTaskManager_GetStackTrace = function(self, CoIndex)
  local coTask = self._coTasksTbl[CoIndex]
  if coTask ~= nil then
    return coTask:FormStackTrace()
  end
end

-- Original source @CoTaskManager.lua, lines 339-347.
-- First live path: PRIMARY._G[string:CoTaskManager][string:DebugPrintStackTrace]
CoTaskManager.CoTaskManager_DebugPrintStackTrace = function(self, CoIndex)
  local coTask = self._coTasksTbl[CoIndex]
  if coTask ~= nil then
    local stackTrace = coTask:FormStackTrace()
    for i, v in ipairs(stackTrace) do
      print(v)
    end
  end
end

-- Original source @CoTaskManager.lua, lines 349-358.
-- First live path: PRIMARY._G[string:CoTaskManager][string:DebugPrintAllStackTrace]
CoTaskManager.CoTaskManager_DebugPrintAllStackTrace = function(self, CoIndex)
  print("Running CoTask Count - ", self:RunningCoroutineCount())
  for coIndex, coTask in pairs(self._coTasksTbl) do
    print("  ", coIndex, "-", coTask)
    local stackTrace = coTask:FormStackTrace()
    for i, v in ipairs(stackTrace) do
      print("     ", string.format("stack %d:%s", i, v))
    end
  end
end

-- Original source @CoTaskManager.lua, lines 364-369.
-- First live path: PRIMARY._G[string:CoTaskManager][string:AddCoroutineResultCallback]
CoTaskManager.CoTaskManager_AddCoroutineResultCallback = function(self, CoIndex, CallbackFunc)
  local coTask = self._coTasksTbl[CoIndex]
  if coTask ~= nil then
    return coTask:AddResultCallback(CallbackFunc)
  end
end

-- Original source @CoTaskManager.lua, lines 374-379.
-- First live path: PRIMARY._G[string:CoTaskManager][string:RemoveCoroutineResultCallback]
CoTaskManager.CoTaskManager_RemoveCoroutineResultCallback = function(self, CoIndex, CallbackIndex)
  local coTask = self._coTasksTbl[CoIndex]
  if coTask ~= nil then
    coTask:RemoveResultCallback(CallbackIndex)
  end
end

-- Original source @CoTaskManager.lua, lines 384-389.
-- First live path: PRIMARY._G[string:CoTaskManager][string:SetCoroutineExceptionCallback]
CoTaskManager.CoTaskManager_SetCoroutineExceptionCallback = function(self, CoIndex, CallbackFunc)
  local coTask = self._coTasksTbl[CoIndex]
  if coTask ~= nil then
    coTask._coExceptionCallback = CallbackFunc
  end
end

-- Original source @CoTaskManager.lua, lines 391-397.
-- First live path: PRIMARY._G[string:CoTaskManager][string:Destroy]
CoTaskManager.CoTaskManager_Destroy = function(self)
  self:StopAllCoroutines()
  self._coTasksTbl = {}
  self._coTaskIndex = 0
  table.removebyvalue(GCoTaskManagerList, self)
end

return CoTaskManager
