-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ChatDotUnit.Observer.ChatDataObserv<truncated>
-- Debug sources: @ChatDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatDataObserv_truncated = {}

-- Original source @ChatDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatDotUnit.Observer.ChatDataObserv<truncated>][string:Init]
ChatDataObserv_truncated.Init = function(self)
  self.name = "Chat"
  self._obType = EReddotTrieObserverType.Chat
  ChatDataTrie:InitTrie()
  self._reddotDataTrie = ChatDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @ChatDataObserver.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatDotUnit.Observer.ChatDataObserv<truncated>][string:RegisterSupplyDataNode]
ChatDataObserv_truncated.RegisterSupplyDataNode = function(self)
end

return ChatDataObserv_truncated
