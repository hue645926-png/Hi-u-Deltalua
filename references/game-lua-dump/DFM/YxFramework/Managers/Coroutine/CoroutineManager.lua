-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Coroutine.CoroutineManager
-- Debug sources: @CoroutineManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CoroutineManager = {}

-- Original source @CoroutineManager.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:Ctor]
CoroutineManager.Ctor = function(self)
  self:ResetThreads()
end

-- Original source @CoroutineManager.lua, lines 23-27.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:ResetThreads]
CoroutineManager.ResetThreads = function(self)
  self.handles = {}
  self.threadStack = {}
  self.threadStackLen = 0
end

-- Original source @CoroutineManager.lua, lines 29-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:Create]
CoroutineManager.Create = function(self, func)
  local function f(...)
    trycall(func, ...)
  end

  local newcoroutine = coroutine.create(f)
  local newhandle = CoHandle:NewIns(newcoroutine)
  self.handles[newcoroutine] = newhandle
  self.handles[newhandle] = newcoroutine
  return newhandle
end

-- Original source @CoroutineManager.lua, lines 40-60.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:ResumeHandle]
CoroutineManager.ResumeHandle = function(self, handle, ...)
  if self:Exist(handle) then
    self.threadStackLen = self.threadStackLen + 1
    self.threadStack[self.threadStackLen] = coroutine.running()
    assertlog(self.handles[handle] == handle.coroutine)
    local result = {
      coroutine.resume(handle.coroutine, ...)
    }
    if handle:IsValid() and handle:IsDead() then
      self.threadStack[self.threadStackLen] = nil
      self.threadStackLen = self.threadStackLen - 1
      handle:Release()
    end
    return unpack(result, 1, 10)
  end
end

-- Original source @CoroutineManager.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:YieldHandle]
CoroutineManager.YieldHandle = function(self, ...)
  self.threadStack[self.threadStackLen] = nil
  self.threadStackLen = self.threadStackLen - 1
  return coroutine.yield(...)
end

-- Original source @CoroutineManager.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:Exist]
CoroutineManager.Exist = function(self, co_or_handle)
  return self.handles[co_or_handle] ~= nil
end

-- Original source @CoroutineManager.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:GetHandle]
CoroutineManager.GetHandle = function(self)
  local co = coroutine.running()
  return co and self.handles[co]
end

-- Original source @CoroutineManager.lua, lines 77-80.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:GetHandleOfCo]
CoroutineManager.GetHandleOfCo = function(self, co)
  ensure(co ~= nil, "co is nil")
  return co and self.handles[co]
end

-- Original source @CoroutineManager.lua, lines 82-87.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:DestroyHandle]
CoroutineManager.DestroyHandle = function(self, handle)
  self.handles[handle] = nil
  if handle.coroutine then
    self.handles[handle.coroutine] = nil
  end
end

-- Original source @CoroutineManager.lua, lines 89-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:ClearAllHandles]
CoroutineManager.ClearAllHandles = function(self)
  for handle, _ in pairs(self.handles) do
    if type(handle) == "thread" then
    elseif type(handle) == "table" then
      handle:Release()
      self:DestroyHandle(handle)
    end
  end
  self:ResetThreads()
end

-- Original source @CoroutineManager.lua, lines 102-106.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:OnGameFlowChangeLeave]
CoroutineManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if not GF_CheckIsLoadingFlowType(gameFlowType) then
    self:Reset()
  end
end

-- Original source @CoroutineManager.lua, lines 109-110.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:OnGameFlowChangeEnter]
CoroutineManager.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @CoroutineManager.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoroutineManager][string:OnPostManagerCleanUp]
CoroutineManager.OnPostManagerCleanUp = function(self)
  self:Reset()
end

return CoroutineManager
