-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>
-- Debug sources: @BattlePassDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePa_truncated = {}

-- Original source @BattlePassDataObserver.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:Init]
BattlePa_truncated.Init = function(self)
  self.name = "BattlePass"
  self._obType = EReddotTrieObserverType.BattlePass
  BattlePassDataTrie:InitTrie()
  self._reddotDataTrie = BattlePassDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @BattlePassDataObserver.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BattlePassDotUnit.Observer.BattlePa<truncated>][string:RegisterSupplyDataNode]
BattlePa_truncated.RegisterSupplyDataNode = function(self)
end

return BattlePa_truncated
