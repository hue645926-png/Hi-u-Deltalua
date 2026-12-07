-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RankingListDotUnit.Observer.Ranking<truncated>
-- Debug sources: @RankingListDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Ranking_truncated = {}

-- Original source @RankingListDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingListDotUnit.Observer.Ranking<truncated>][string:Init]
Ranking_truncated.Init = function(self)
  self.name = "RankingList"
  self._obType = EReddotTrieObserverType.RankingList
  RankingListDataTrie:InitTrie()
  self._reddotDataTrie = RankingListDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @RankingListDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RankingListDotUnit.Observer.Ranking<truncated>][string:RegisterSupplyDataNode]
Ranking_truncated.RegisterSupplyDataNode = function(self)
end

return Ranking_truncated
