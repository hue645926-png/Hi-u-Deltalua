-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteProduceDotUnit.Observer.Bl<truncated>
-- Debug sources: @BlackSiteProduceDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Bl_truncated = {}

-- Original source @BlackSiteProduceDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteProduceDotUnit.Observer.Bl<truncated>][string:Init]
Bl_truncated.Init = function(self)
  self.name = "BlackSiteProduce"
  self._obType = EReddotTrieObserverType.BlackSiteProduce
  BlackSiteProduceDataTrie:InitTrie()
  self._reddotDataTrie = BlackSiteProduceDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @BlackSiteProduceDataObserver.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteProduceDotUnit.Observer.Bl<truncated>][string:RegisterSupplyDataNode]
Bl_truncated.RegisterSupplyDataNode = function(self)
end

return Bl_truncated
