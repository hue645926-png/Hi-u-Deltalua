-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.MicoOfficialWebDotUnit.Observer.Mic<truncated>
-- Debug sources: @MicoOfficialWebDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Mic_truncated = {}

-- Original source @MicoOfficialWebDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MicoOfficialWebDotUnit.Observer.Mic<truncated>][string:Init]
Mic_truncated.Init = function(self)
  self.name = "MicoOfficialWeb"
  self._obType = EReddotTrieObserverType.MicroOfficialWeb
  MicoOfficialWebDataTrie:InitTrie()
  self._reddotDataTrie = MicoOfficialWebDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @MicoOfficialWebDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MicoOfficialWebDotUnit.Observer.Mic<truncated>][string:RegisterSupplyDataNode]
Mic_truncated.RegisterSupplyDataNode = function(self)
end

return Mic_truncated
