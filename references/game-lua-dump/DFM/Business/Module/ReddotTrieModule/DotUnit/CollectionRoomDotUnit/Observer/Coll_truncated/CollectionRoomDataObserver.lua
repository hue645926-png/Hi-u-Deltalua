-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.Observer.Coll<truncated>
-- Debug sources: @CollectionRoomDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Coll_truncated = {}

-- Original source @CollectionRoomDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.Observer.Coll<truncated>][string:Init]
Coll_truncated.Init = function(self)
  self.name = "CollectionRoom"
  self._obType = EReddotTrieObserverType.CollectionRoom
  CollectionRoomDataTrie:InitTrie()
  self._reddotDataTrie = CollectionRoomDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @CollectionRoomDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionRoomDotUnit.Observer.Coll<truncated>][string:RegisterSupplyDataNode]
Coll_truncated.RegisterSupplyDataNode = function(self)
end

return Coll_truncated
