-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ArmoryDotUnit.ArmoryDataObserver
-- Debug sources: @ArmoryDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmoryDataObserver = {}

-- Original source @ArmoryDataObserver.lua, lines 9-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmoryDotUnit.ArmoryDataObserver][string:Init]
ArmoryDataObserver.Init = function(self)
  self.name = "Armory"
  self._obType = EReddotTrieObserverType.Armory
  ArmoryDataTree:InitTrie()
  self._reddotDataTrie = ArmoryDataTree
  self:RegisterSupplyDataNode()
end

-- Original source @ArmoryDataObserver.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmoryDotUnit.ArmoryDataObserver][string:RegisterSupplyDataNode]
ArmoryDataObserver.RegisterSupplyDataNode = function(self)
end

return ArmoryDataObserver
