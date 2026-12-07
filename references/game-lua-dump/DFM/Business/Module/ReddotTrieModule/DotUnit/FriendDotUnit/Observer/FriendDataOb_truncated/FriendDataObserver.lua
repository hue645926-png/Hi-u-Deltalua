-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDotUnit.Observer.FriendDataOb<truncated>
-- Debug sources: @FriendDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FriendDataOb_truncated = {}

-- Original source @FriendDataObserver.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDotUnit.Observer.FriendDataOb<truncated>][string:Init]
FriendDataOb_truncated.Init = function(self)
  self.name = "Friend"
  self._obType = EReddotTrieObserverType.Friend
  FriendDataTrie:InitTrie()
  self._reddotDataTrie = FriendDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @FriendDataObserver.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDotUnit.Observer.FriendDataOb<truncated>][string:RegisterSupplyDataNode]
FriendDataOb_truncated.RegisterSupplyDataNode = function(self)
end

return FriendDataOb_truncated
