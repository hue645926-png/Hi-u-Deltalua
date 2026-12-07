-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.TDMMapDotUnit.Observer.TDMMapDataOb<truncated>
-- Debug sources: @TDMMapDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TDMMapDataOb_truncated = {}

-- Original source @TDMMapDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TDMMapDotUnit.Observer.TDMMapDataOb<truncated>][string:Init]
TDMMapDataOb_truncated.Init = function(self)
  self.name = "TDMMap"
  self._obType = EReddotTrieObserverType.TDMMap
  TDMMapDataTrie:InitTrie()
  self._reddotDataTrie = TDMMapDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @TDMMapDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TDMMapDotUnit.Observer.TDMMapDataOb<truncated>][string:RegisterSupplyDataNode]
TDMMapDataOb_truncated.RegisterSupplyDataNode = function(self)
end

return TDMMapDataOb_truncated
