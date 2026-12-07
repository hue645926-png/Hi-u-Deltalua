-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.Observer.Tourname<truncated>
-- Debug sources: @TournamentDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Tourname_truncated = {}

-- Original source @TournamentDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.Observer.Tourname<truncated>][string:Init]
Tourname_truncated.Init = function(self)
  self.name = "Tournament"
  self._obType = EReddotTrieObserverType.Tournament
  TournamentDataTrie:InitTrie()
  self._reddotDataTrie = TournamentDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @TournamentDataObserver.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.TournamentDotUnit.Observer.Tourname<truncated>][string:RegisterSupplyDataNode]
Tourname_truncated.RegisterSupplyDataNode = function(self)
end

return Tourname_truncated
