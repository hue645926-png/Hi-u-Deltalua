-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaMemoryManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaMemoryManager = {}

-- Original source @LuaMemoryManager.lua, lines 125-129.
-- First live path: PRIMARY.debug.registry[number:161]
LuaMemoryManager.LuaMemoryManager = function(self)
  logerror("[MemoryDebug] OnLuaUObjectNumWarning")
  LuaGlobalEvents.evtUObjectNumWarning:Invoke()
  self:ReleaseResource(LuaMemoryPolicy.EReleaseResourceGroup.UObjectWarning)
end

-- Original source @LuaMemoryManager.lua, lines 131-135.
-- First live path: PRIMARY.debug.registry[number:163]
LuaMemoryManager.LuaMemoryManager__L131_135 = function(self)
  logerror("[MemoryDebug] OnLuaLowMemoryWarning")
  LuaGlobalEvents.evtLowMemoryWarning:Invoke()
  self:ReleaseResource(LuaMemoryPolicy.EReleaseResourceGroup.MemoryWarning)
end

-- Original source @LuaMemoryManager.lua, lines 137-144.
-- First live path: PRIMARY.debug.registry[number:165]
LuaMemoryManager.LuaMemoryManager__L137_144 = function(self)
  local isProcessMemoryFeature = MemoryUtil.IsLogicLowMemoryDevice()
  logerror("[MemoryDebug] OnLuaPreGC", isProcessMemoryFeature)
  LuaGlobalEvents.evtLuaHandleUEPreGC:Invoke()
  if isProcessMemoryFeature then
    self:ReleaseResource(LuaMemoryPolicy.EReleaseResourceGroup.PreUEGC)
  end
end

return LuaMemoryManager
