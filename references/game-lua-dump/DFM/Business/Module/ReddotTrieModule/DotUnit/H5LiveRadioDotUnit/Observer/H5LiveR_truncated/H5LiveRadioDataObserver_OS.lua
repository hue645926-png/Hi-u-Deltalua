-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.H5LiveRadioDotUnit.Observer.H5LiveR<truncated>
-- Debug sources: @H5LiveRadioDataObserver_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local H5LiveR_truncated = {}

-- Original source @H5LiveRadioDataObserver_OS.lua, lines 10-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.H5LiveRadioDotUnit.Observer.H5LiveR<truncated>][string:Init]
H5LiveR_truncated.Init = function(self)
  self.name = "H5LiveRadio"
  self._obType = EReddotTrieObserverType.H5LiveRadio
  H5LiveRadioDataTrie_OS:InitTrie()
  self._reddotDataTrie = H5LiveRadioDataTrie_OS
  self:RegisterSupplyDataNode()
end

-- Original source @H5LiveRadioDataObserver_OS.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.H5LiveRadioDotUnit.Observer.H5LiveR<truncated>][string:RegisterSupplyDataNode]
H5LiveR_truncated.RegisterSupplyDataNode = function(self)
end

return H5LiveR_truncated
