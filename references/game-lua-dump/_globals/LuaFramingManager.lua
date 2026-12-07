-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaFramingManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaFramingManager = {}

-- Original source @LuaFramingManager.lua, lines 110-112.
-- First live path: PRIMARY._G[string:gOpenFramingDebugMsg]
LuaFramingManager.gOpenFramingDebugMsg = function(bOpen)
  PRINT_DEBUG_MSG = bOpen
end

-- Original source @LuaFramingManager.lua, lines 118-120.
-- First live path: PRIMARY.debug.registry[number:159]
LuaFramingManager.LuaFramingManager = function(delta)
  lfm:LateUpdate(delta)
end

return LuaFramingManager
