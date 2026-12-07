-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteConstructDotUnit.Observer.<truncated>
-- Debug sources: @BlackSiteConstructDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local truncated = {}

-- Original source @BlackSiteConstructDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteConstructDotUnit.Observer.<truncated>][string:Init]
truncated.Init = function(self)
  self.name = "BlackSiteConstruct"
  self._obType = EReddotTrieObserverType.BlackSiteConstruct
  BlackSiteConstructDataTrie:InitTrie()
  self._reddotDataTrie = BlackSiteConstructDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @BlackSiteConstructDataObserver.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.BlackSiteConstructDotUnit.Observer.<truncated>][string:RegisterSupplyDataNode]
truncated.RegisterSupplyDataNode = function(self)
end

return truncated
