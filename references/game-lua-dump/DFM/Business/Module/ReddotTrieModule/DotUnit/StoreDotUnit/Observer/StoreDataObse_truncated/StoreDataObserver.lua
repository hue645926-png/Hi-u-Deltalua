-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.Observer.StoreDataObse<truncated>
-- Debug sources: @StoreDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreDataObse_truncated = {}

-- Original source @StoreDataObserver.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.Observer.StoreDataObse<truncated>][string:Init]
StoreDataObse_truncated.Init = function(self)
  self.name = "Store"
  self._obType = EReddotTrieObserverType.Store
  StoreManifest.subTries[1].childNodes = Server.StoreServer:GetReddotChildNodes()
  StoreDataTrie:InitTrie()
  self._reddotDataTrie = StoreDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @StoreDataObserver.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.StoreDotUnit.Observer.StoreDataObse<truncated>][string:RegisterSupplyDataNode]
StoreDataObse_truncated.RegisterSupplyDataNode = function(self)
end

return StoreDataObse_truncated
