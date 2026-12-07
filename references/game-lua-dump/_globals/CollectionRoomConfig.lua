-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CollectionRoomConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomConfig = {}

-- Original source @CollectionRoomConfig.lua, lines 412-415.
-- First live path: PRIMARY._G[string:ShowOrHideAll3DUI]
CollectionRoomConfig.ShowOrHideAll3DUI = function(bShow)
  Module.CollectionRoom.Field.bShow3DUI = bShow
  Module.CollectionRoom.Config.Events.evtShowOrHideAll3DUI:Invoke()
end

return CollectionRoomConfig
