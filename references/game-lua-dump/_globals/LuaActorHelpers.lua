-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaActorHelpers.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaActorHelpers = {}

-- Original source @LuaActorHelpers.lua, lines 11-17.
-- First live path: PRIMARY._G[string:LuaArrayHelper][string:__index]
LuaActorHelpers.LuaArrayHelper_index = function(t, k)
  if type(k) == "number" then
    return ULuaArrayHelper.Get(t, k)
  else
    return __index(t, k)
  end
end

-- Original source @LuaActorHelpers.lua, lines 20-26.
-- First live path: PRIMARY._G[string:LuaArrayHelper][string:__newindex]
LuaActorHelpers.LuaArrayHelper_newindex = function(t, k, v)
  if type(k) == "number" then
    ULuaArrayHelper.Set(t, k, v)
  else
    __newindex(t, k, v)
  end
end

-- Original source @LuaActorHelpers.lua, lines 32-44.
-- First live path: PRIMARY._G[string:LuaMapHelper][string:__index]
LuaActorHelpers.LuaMapHelper_index = function(t, k)
  local f = ULuaMapHelper[k]
  if f then
    return f
  else
    f = CppObject[k]
    if f then
      return f
    else
      return ULuaMapHelper.Get(t, k)
    end
  end
end

-- Original source @LuaActorHelpers.lua, lines 47-49.
-- First live path: PRIMARY._G[string:LuaMapHelper][string:__newindex]
LuaActorHelpers.LuaMapHelper_newindex = function(t, k, v)
  ULuaMapHelper.Set(t, k, v)
end

-- Original source @LuaActorHelpers.lua, lines 55-67.
-- First live path: PRIMARY._G[string:LuaSetHelper][string:__index]
LuaActorHelpers.LuaSetHelper_index = function(t, k)
  local f = ULuaSetHelper[k]
  if f then
    return f
  else
    f = CppObject[k]
    if f then
      return f
    else
      return ULuaSetHelper.Get(t, k)
    end
  end
end

-- Original source @LuaActorHelpers.lua, lines 70-72.
-- First live path: PRIMARY._G[string:LuaSetHelper][string:__newindex]
LuaActorHelpers.LuaSetHelper_newindex = function(t, k, v)
  ULuaSetHelper.Set(t, k, v)
end

return LuaActorHelpers
