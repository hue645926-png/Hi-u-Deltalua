-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ActivityDotUnit.Observer.ActivityDa<truncated>
-- Debug sources: @ActivityDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ActivityDa_truncated = {}

-- Original source @ActivityDataObserver.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ActivityDotUnit.Observer.ActivityDa<truncated>][string:Init]
ActivityDa_truncated.Init = function(self)
  self.name = "Activity"
  self._obType = EReddotTrieObserverType.Activity
  ActivityDataTrie:InitTrie()
  self._reddotDataTrie = ActivityDataTrie
  self:RegisterSupplyDataNode()
  self.Manager = ActivityRedDotLogic.Init(self)
end

-- Original source @ActivityDataObserver.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ActivityDotUnit.Observer.ActivityDa<truncated>][string:RegisterSupplyDataNode]
ActivityDa_truncated.RegisterSupplyDataNode = function(self)
end

return ActivityDa_truncated
