-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.MailDotUnit.MailTrie.MailDataTrie
-- Debug sources: @MailDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailDataTrie = {}

-- Original source @MailDataTrie.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MailDotUnit.MailTrie.MailDataTrie][string:InitTrie]
MailDataTrie.InitTrie = function(self)
  self:GenerateSubTrie(MailManifest)
end

-- Original source @MailDataTrie.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MailDotUnit.MailTrie.MailDataTrie][string:CheckMaiReceived]
MailDataTrie.CheckMaiReceived = function()
  local num = Server.MailServer:GetNewMailTotalNum()
  return num ~= 0
end

-- Original source @MailDataTrie.lua, lines 24-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MailDotUnit.MailTrie.MailDataTrie][string:CheckMailUnreadNumByType]
MailDataTrie.CheckMailUnreadNumByType = function(type)
  local mailNum = Server.MailServer:GetNewMailNum(type)
  if mailNum then
    if 99 <= mailNum then
      mailNum = 99
    end
    return mailNum ~= 0, mailNum
  end
  return false, 0
end

return MailDataTrie
