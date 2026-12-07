-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ChatMsgWDotUnit.ChatMsgWTrie.ChatMs<truncated>
-- Debug sources: @ChatMsgWDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatMs_truncated = {}

-- Original source @ChatMsgWDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatMsgWDotUnit.ChatMsgWTrie.ChatMs<truncated>][string:InitTrie]
ChatMs_truncated.InitTrie = function(self)
  self:GenerateSubTrie(ChatMsgWManifest)
end

-- Original source @ChatMsgWDataTrie.lua, lines 17-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ChatMsgWDotUnit.ChatMsgWTrie.ChatMs<truncated>][string:CheckUnreadMsg]
ChatMs_truncated.CheckUnreadMsg = function(id)
  if not id then
    return false
  end
  if Server.ChatServer:HasNewAppoint() then
    return true
  end
  return false
end

return ChatMs_truncated
