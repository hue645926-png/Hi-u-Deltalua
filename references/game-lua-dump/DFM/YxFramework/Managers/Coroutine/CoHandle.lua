-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Coroutine.CoHandle
-- Debug sources: @CoHandle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CoHandle = {}

-- Original source @CoHandle.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:Ctor]
CoHandle.Ctor = function(self, newcoroutine)
  self._bValid = true
  self.coroutine = newcoroutine
  self.objectOwnerTable = setmetatable({}, weakmeta_value)
end

-- Original source @CoHandle.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:Resume]
CoHandle.Resume = function(self, ...)
  return Facade.CoroutineManager:ResumeHandle(self, ...)
end

-- Original source @CoHandle.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:Yield]
CoHandle.Yield = function(self, ...)
  return Facade.CoroutineManager:YieldHandle(...)
end

-- Original source @CoHandle.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:GetStatus]
CoHandle.GetStatus = function(self)
  ensure(self.coroutine ~= nil, "self.coroutine is nil, handle: " .. tostring(self))
  return coroutine.status(self.coroutine)
end

-- Original source @CoHandle.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:IsDead]
CoHandle.IsDead = function(self)
  return self:GetStatus() == "dead"
end

-- Original source @CoHandle.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:SetOwner]
CoHandle.SetOwner = function(self, objectOwner)
  self.objectOwnerTable[1] = objectOwner
end

-- Original source @CoHandle.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:GetOwner]
CoHandle.GetOwner = function(self)
  return self.objectOwnerTable[1]
end

-- Original source @CoHandle.lua, lines 40-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:Destroy]
CoHandle.Destroy = function(self)
  self._bValid = false
  Facade.CoroutineManager:DestroyHandle(self)
  self.objectOwnerTable = setmetatable({}, weakmeta_value)
  self.coroutine = nil
end

-- Original source @CoHandle.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.CoHandle][string:IsValid]
CoHandle.IsValid = function(self)
  return self._bValid == true
end

return CoHandle
