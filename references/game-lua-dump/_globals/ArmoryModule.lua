-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ArmoryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmoryModule = {}

-- Original source @ArmoryModule.lua, lines 13-13.
-- First live path: PRIMARY._G[string:Module][string:Armory][string:itemBaseCache][string:fOnCacheMiss]
ArmoryModule.Armory_itemBaseCache_fOnCacheMiss = function(id)
  return ItemBase:NewIns(id)
end

return ArmoryModule
