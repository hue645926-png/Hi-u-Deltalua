-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CollectionRoomUILogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomUILogic = {}

-- Original source @CollectionRoomUILogic.lua, lines 26-30.
-- First live path: PRIMARY._G[string:PrintCollectionRoomUILifeLog]
CollectionRoomUILogic.PrintCollectionRoomUILifeLog = function(logFunc, ...)
  if bEnableCollectionRoomUILifeLog then
    logFunc("[CollectionRoomUILife]", ...)
  end
end

return CollectionRoomUILogic
