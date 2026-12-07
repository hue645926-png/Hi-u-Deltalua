-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDynamicDotUnit.FriendDynamicT<truncated>
-- Debug sources: @FriendDynamicDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FriendDynamicT_truncated = {}

-- Original source @FriendDynamicDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDynamicDotUnit.FriendDynamicT<truncated>][string:InitTrie]
FriendDynamicT_truncated.InitTrie = function(self)
  self:GenerateSubTrie(FriendDynamicManifest)
end

-- Original source @FriendDynamicDataTrie.lua, lines 17-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDynamicDotUnit.FriendDynamicT<truncated>][string:CheckFriendDynamicMsgNumByType]
FriendDynamicT_truncated.CheckFriendDynamicMsgNumByType = function(id)
  local num1 = Server.FriendServer:GetNewSelfDynamicNum()
  local num2 = Server.FriendServer:GetNewInteractiveNum()
  if id == 2 then
    return 0 < num2, num2
  end
  return 0 < num1 + num2, num1 + num2
end

return FriendDynamicT_truncated
