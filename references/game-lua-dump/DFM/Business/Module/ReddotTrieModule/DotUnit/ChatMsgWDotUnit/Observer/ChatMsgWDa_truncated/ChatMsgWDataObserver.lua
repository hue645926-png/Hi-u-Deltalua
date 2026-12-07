-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ChatMsgWDotUnit.Observer.ChatMsgWDa<truncated>
-- Debug sources: @ChatMsgWDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatMsgWDa_truncated = {}

-- Original source @ChatMsgWDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatMsgWDotUnit.Observer.ChatMsgWDa<truncated>][string:Init]
ChatMsgWDa_truncated.Init = function(self)
  self.name = "ChatMsgW"
  self._obType = EReddotTrieObserverType.ChatMsgWidget
  ChatMsgWDataTrie:InitTrie()
  self._reddotDataTrie = ChatMsgWDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @ChatMsgWDataObserver.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatMsgWDotUnit.Observer.ChatMsgWDa<truncated>][string:RegisterSupplyDataNode]
ChatMsgWDa_truncated.RegisterSupplyDataNode = function(self)
end

return ChatMsgWDa_truncated
