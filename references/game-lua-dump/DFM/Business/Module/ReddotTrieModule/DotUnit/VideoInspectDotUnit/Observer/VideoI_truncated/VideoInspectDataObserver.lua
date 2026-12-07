-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.VideoInspectDotUnit.Observer.VideoI<truncated>
-- Debug sources: @VideoInspectDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoI_truncated = {}

-- Original source @VideoInspectDataObserver.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.VideoInspectDotUnit.Observer.VideoI<truncated>][string:Init]
VideoI_truncated.Init = function(self)
  self.name = "VideoInspect"
  self._obType = EReddotTrieObserverType.VideoInspect
  VideoInspectDataTrie:InitTrie()
  self._reddotDataTrie = VideoInspectDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @VideoInspectDataObserver.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.VideoInspectDotUnit.Observer.VideoI<truncated>][string:RegisterSupplyDataNode]
VideoI_truncated.RegisterSupplyDataNode = function(self)
end

return VideoI_truncated
