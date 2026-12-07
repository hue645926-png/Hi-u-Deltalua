-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.LiveRadioDotUnit.Observer.LiveRadio<truncated>
-- Debug sources: @LiveRadioDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiveRadio_truncated = {}

-- Original source @LiveRadioDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.LiveRadioDotUnit.Observer.LiveRadio<truncated>][string:Init]
LiveRadio_truncated.Init = function(self)
  self.name = "LiveRadio"
  self._obType = EReddotTrieObserverType.LiveRadio
  LiveRadioDataTrie:InitTrie()
  self._reddotDataTrie = LiveRadioDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @LiveRadioDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.LiveRadioDotUnit.Observer.LiveRadio<truncated>][string:RegisterSupplyDataNode]
LiveRadio_truncated.RegisterSupplyDataNode = function(self)
end

return LiveRadio_truncated
