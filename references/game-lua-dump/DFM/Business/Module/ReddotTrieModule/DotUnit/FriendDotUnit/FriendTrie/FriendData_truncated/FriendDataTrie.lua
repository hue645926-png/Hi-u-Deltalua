-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDotUnit.FriendTrie.FriendData<truncated>
-- Debug sources: @FriendDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FriendData_truncated = {}

-- Original source @FriendDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDotUnit.FriendTrie.FriendData<truncated>][string:InitTrie]
FriendData_truncated.InitTrie = function(self)
  self:GenerateSubTrie(FriendManifest)
end

-- Original source @FriendDataTrie.lua, lines 17-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.FriendDotUnit.FriendTrie.FriendData<truncated>][string:CheckFriendMessageNumByType]
FriendData_truncated.CheckFriendMessageNumByType = function(id)
  local num = Server.FriendServer:GetNewFriendMsgNum()
  if id == 0 then
    return 0 < num
  end
  return num ~= 0, num
end

return FriendData_truncated
