-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.MailDotUnit.Observer.MailDataObserv<truncated>
-- Debug sources: @MailDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailDataObserv_truncated = {}

-- Original source @MailDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MailDotUnit.Observer.MailDataObserv<truncated>][string:Init]
MailDataObserv_truncated.Init = function(self)
  self.name = "Mail"
  self._obType = EReddotTrieObserverType.Mail
  MailDataTrie:InitTrie()
  self._reddotDataTrie = MailDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @MailDataObserver.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.MailDotUnit.Observer.MailDataObserv<truncated>][string:RegisterSupplyDataNode]
MailDataObserv_truncated.RegisterSupplyDataNode = function(self)
end

return MailDataObserv_truncated
