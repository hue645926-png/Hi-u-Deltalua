-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.Observer.Re<truncated>
-- Debug sources: @RebornGrowthLineDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Re_truncated = {}

-- Original source @RebornGrowthLineDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.Observer.Re<truncated>][string:Init]
Re_truncated.Init = function(self)
  self.name = "RebornGrowthLine"
  self._obType = EReddotTrieObserverType.RebornGrowthLine
  RebornGrowthLineDataTrie:InitTrie()
  self._reddotDataTrie = RebornGrowthLineDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @RebornGrowthLineDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RebornGrowthLineDotUnit.Observer.Re<truncated>][string:RegisterSupplyDataNode]
Re_truncated.RegisterSupplyDataNode = function(self)
end

return Re_truncated
