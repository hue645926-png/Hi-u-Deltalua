-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDynamicDotUnit.Observer.Frien<truncated>
-- Debug sources: @FriendDynamicDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Frien_truncated = {}

-- Original source @FriendDynamicDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDynamicDotUnit.Observer.Frien<truncated>][string:Init]
Frien_truncated.Init = function(self)
  self.name = "FriendDynamic"
  self._obType = EReddotTrieObserverType.FriendDynamic
  FriendDynamicDataTrie:InitTrie()
  self._reddotDataTrie = FriendDynamicDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @FriendDynamicDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDynamicDotUnit.Observer.Frien<truncated>][string:RegisterSupplyDataNode]
Frien_truncated.RegisterSupplyDataNode = function(self)
end

return Frien_truncated
