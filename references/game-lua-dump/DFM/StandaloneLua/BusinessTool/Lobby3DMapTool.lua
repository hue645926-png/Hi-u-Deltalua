-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.Lobby3DMapTool
-- Debug sources: @Lobby3DMapTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Lobby3DMapTool = {}

-- Original source @Lobby3DMapTool.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.Lobby3DMapTool][string:MarkEnterCollectionRoom]
Lobby3DMapTool.MarkEnterCollectionRoom = function()
  Lobby3DMapTool._SyncLobby3DMapFlag(ELobby3DMapType.CollectionRoom)
end

-- Original source @Lobby3DMapTool.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.Lobby3DMapTool][string:MarkEnterSafeHouse3D]
Lobby3DMapTool.MarkEnterSafeHouse3D = function()
  Lobby3DMapTool._SyncLobby3DMapFlag(ELobby3DMapType.SafeHouse3D)
end

-- Original source @Lobby3DMapTool.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.Lobby3DMapTool][string:MarkEnterRange]
Lobby3DMapTool.MarkEnterRange = function()
  Lobby3DMapTool._SyncLobby3DMapFlag(ELobby3DMapType.Range)
end

-- Original source @Lobby3DMapTool.lua, lines 26-33.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.Lobby3DMapTool][string:_SyncLobby3DMapFlag]
Lobby3DMapTool.SyncLobby3DMapFlag = function(flag)
  if flag == nil then
    return
  end
  G_LOBBY_3D_MAP_FLAG = G_LOBBY_3D_MAP_FLAG | flag
  Lobby3DMapTool._SyncLobby3DMapFlag2Crashsight()
end

-- Original source @Lobby3DMapTool.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.Lobby3DMapTool][string:_SyncLobby3DMapFlag2Crashsight]
Lobby3DMapTool.SyncLobby3DMapFlag2Crashsight = function()
  CrashSightLogic.SetGameInfoData("Lobby3DMapFlag", tostring(G_LOBBY_3D_MAP_FLAG))
end

return Lobby3DMapTool
