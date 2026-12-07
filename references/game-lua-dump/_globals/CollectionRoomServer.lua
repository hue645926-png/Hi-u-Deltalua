-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CollectionRoomServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomServer = {}

-- Original source @CollectionRoomServer.lua, lines 44-53.
-- First live path: PRIMARY._G[string:EnableOrDisableCollectionRoomDebug]
CollectionRoomServer.EnableOrDisableCollectionRoomDebug = function(bEnable)
  if VersionUtil.IsShipping() then
    return
  end
  bEnableCollectionRoomDebug = bEnable
  if bEnable then
    CollectionRoomServerConfig.LoadItemIds()
  end
  Server.CollectionRoomServer:FetchServerData()
end

return CollectionRoomServer
