-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ObserverBase
-- Debug sources: @ObserverBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ObserverBase = {}

-- Original source @ObserverBase.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ObserverBase][string:Ctor]
ObserverBase.Ctor = function(self)
  self.name = ""
  self._obType = EReddotTrieObserverType.Unknown
  self._reddotDataTrie = nil
  self._dynamicDataNodesMap = {}
end

-- Original source @ObserverBase.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ObserverBase][string:Init]
ObserverBase.Init = function(self, info)
  self.name = info.name
  self._obType = info.obType
end

return ObserverBase
