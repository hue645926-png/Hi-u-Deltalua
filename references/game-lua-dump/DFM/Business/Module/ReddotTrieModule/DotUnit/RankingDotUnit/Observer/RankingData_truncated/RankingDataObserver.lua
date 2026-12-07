-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.Observer.RankingData<truncated>
-- Debug sources: @RankingDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingData_truncated = {}

-- Original source @RankingDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.Observer.RankingData<truncated>][string:Init]
RankingData_truncated.Init = function(self)
  self.name = "Ranking"
  self._obType = EReddotTrieObserverType.Ranking
  RankingDataTrie:InitTrie()
  self._reddotDataTrie = RankingDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @RankingDataObserver.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingDotUnit.Observer.RankingData<truncated>][string:RegisterSupplyDataNode]
RankingData_truncated.RegisterSupplyDataNode = function(self)
end

return RankingData_truncated
