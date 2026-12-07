-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ObjectPool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ObjectPool = {}

-- Original source @ObjectPool.lua, lines 13-15.
-- First live path: PRIMARY._G[string:ItemLocation][string:__fPoolCreate]
ObjectPool.ItemLocation_fPoolCreate = function(self)
  return self:NewIns()
end

-- Original source @ObjectPool.lua, lines 16-22.
-- First live path: PRIMARY._G[string:ItemLocation][string:PoolObtain]
ObjectPool.ItemLocation_PoolObtain = function(self)
  local obj = self.__pool:Obtain()
  if self.__bReinitialize then
    obj:Initialize()
  end
  return obj
end

-- Original source @ObjectPool.lua, lines 23-25.
-- First live path: PRIMARY._G[string:ItemLocation][string:PoolFree]
ObjectPool.ItemLocation_PoolFree = function(self, ins)
  self.__pool:Free(ins)
end

return ObjectPool
