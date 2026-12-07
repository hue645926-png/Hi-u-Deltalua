-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.MiniProgramDotUnit.Observer.MiniPro<truncated>
-- Debug sources: @MiniProgramDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MiniPro_truncated = {}

-- Original source @MiniProgramDataObserver.lua, lines 8-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MiniProgramDotUnit.Observer.MiniPro<truncated>][string:Init]
MiniPro_truncated.Init = function(self)
  self.name = "MiniProgram"
  self._obType = EReddotTrieObserverType.MiniProgram
  MiniProgramDataTrie:InitTrie()
  self._reddotDataTrie = MiniProgramDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @MiniProgramDataObserver.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MiniProgramDotUnit.Observer.MiniPro<truncated>][string:RegisterSupplyDataNode]
MiniPro_truncated.RegisterSupplyDataNode = function(self)
end

return MiniPro_truncated
