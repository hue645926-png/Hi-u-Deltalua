-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaSymbolTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaSymbolTool = {}

-- Original source @LuaSymbolTool.lua, lines 15-20.
-- First live path: PRIMARY._G[string:__ft_custom]
LuaSymbolTool.ft_custom = function(f, index)
  local name = string.format("Lua_Custom_%d", index)
  local creator = ULuaFunctionForward[name]
  assert(creator ~= nil, "Should have a creator for this function")
  return creator(f)
end

-- Original source @LuaSymbolTool.lua, lines 22-24.
-- First live path: PRIMARY._G[string:__openft]
LuaSymbolTool.openft = function()
  LuaSymbolTool.AddSymbolsGlobal()
end

return LuaSymbolTool
