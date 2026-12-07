-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.Observer.QuestDataObse<truncated>
-- Debug sources: @QuestDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestDataObse_truncated = {}

-- Original source @QuestDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.Observer.QuestDataObse<truncated>][string:Init]
QuestDataObse_truncated.Init = function(self)
  self.name = "Quest"
  self._obType = EReddotTrieObserverType.Quest
  QuestDataTrie:InitTrie()
  self._reddotDataTrie = QuestDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @QuestDataObserver.lua, lines 23-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.Observer.QuestDataObse<truncated>][string:RegisterSupplyDataNode]
QuestDataObse_truncated.RegisterSupplyDataNode = function(self)
end

return QuestDataObse_truncated
