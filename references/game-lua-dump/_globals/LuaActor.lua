-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaActor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaActor = {}

-- Original source @LuaActor.lua, lines 11-14.
-- First live path: PRIMARY._G[string:LuaActor][string:Ctor].<upvalue:IsActor>
LuaActor.LuaActor_Ctor = function(self)
  local Class = LAI.GetObjectClass(self)
  return issubclass(Class, AActor)
end

-- Original source @LuaActor.lua, lines 16-20.
-- First live path: PRIMARY._G[string:LuaActor][string:Ctor]
LuaActor.LuaActor_Ctor__L16_20 = function(self)
  if IsActor(self) then
    LuaActor.LevelActors[self] = true
  end
end

-- Original source @LuaActor.lua, lines 22-24.
-- First live path: PRIMARY._G[string:LuaActor][string:Destroy]
LuaActor.LuaActor_Destroy = function(self)
  LuaActor.LevelActors[self] = nil
end

return LuaActor
