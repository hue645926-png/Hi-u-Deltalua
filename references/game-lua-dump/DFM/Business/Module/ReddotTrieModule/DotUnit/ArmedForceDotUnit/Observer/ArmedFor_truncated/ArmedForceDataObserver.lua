-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ArmedForceDotUnit.Observer.ArmedFor<truncated>
-- Debug sources: @ArmedForceDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedFor_truncated = {}

-- Original source @ArmedForceDataObserver.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ArmedForceDotUnit.Observer.ArmedFor<truncated>][string:Init]
ArmedFor_truncated.Init = function(self)
  self.name = "ArmedForce"
  self._obType = EReddotTrieObserverType.ArmedForce
  ArmedForceDataTrie:InitTrie()
  self._reddotDataTrie = ArmedForceDataTrie
end

return ArmedFor_truncated
