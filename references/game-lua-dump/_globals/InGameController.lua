-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InGameController.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameController = {}

-- Original source @InGameController.lua, lines 24-26.
-- First live path: PRIMARY.debug.registry[number:45].<upvalue:log>
InGameController.log = function(...)
  loginfo("[InGameController]", ...)
end

-- Original source @InGameController.lua, lines 97-100.
-- First live path: PRIMARY.debug.registry[number:51]
InGameController.InGameController = function(self)
  log("_OnActorProxyUpdate")
  self:ClearMemorizeCache()
end

-- Original source @InGameController.lua, lines 102-105.
-- First live path: PRIMARY.debug.registry[number:47]
InGameController.InGameController__L102_105 = function(self)
  log("_OnLuaClientSeamlessTravelStart")
  self:CancelMemorize()
end

-- Original source @InGameController.lua, lines 107-110.
-- First live path: PRIMARY.debug.registry[number:49]
InGameController.InGameController__L107_110 = function(self)
  log("_OnLuaClientSeamlessTravelEnd")
  self:StartMemorize()
end

-- Original source @InGameController.lua, lines 123-126.
-- First live path: PRIMARY.debug.registry[number:45]
InGameController.InGameController__L123_126 = function(self)
  log("InGameController:_OnLuaPreClearDynamicObjects")
  LuaGlobalEvents.evtInGameControllerLuaPreClearDynamicObjects:Invoke()
end

-- Original source @InGameController.lua, lines 128-131.
-- First live path: PRIMARY.debug.registry[number:53]
InGameController.InGameController__L128_131 = function(self, character)
  log("InGameController:_OnCharacterSpawnSuccess", character)
  LuaGlobalEvents.evtInGameControllerInited:Invoke()
end

return InGameController
