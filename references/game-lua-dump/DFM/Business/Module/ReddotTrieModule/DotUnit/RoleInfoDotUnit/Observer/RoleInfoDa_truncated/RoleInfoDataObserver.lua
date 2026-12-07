-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.Observer.RoleInfoDa<truncated>
-- Debug sources: @RoleInfoDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoleInfoDa_truncated = {}

-- Original source @RoleInfoDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.Observer.RoleInfoDa<truncated>][string:Init]
RoleInfoDa_truncated.Init = function(self)
  self.name = "RoleInfo"
  self._obType = EReddotTrieObserverType.RoleInfo
  RoleInfoDataTrie:InitTrie()
  self._reddotDataTrie = RoleInfoDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @RoleInfoDataObserver.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.RoleInfoDotUnit.Observer.RoleInfoDa<truncated>][string:RegisterSupplyDataNode]
RoleInfoDa_truncated.RegisterSupplyDataNode = function(self)
end

return RoleInfoDa_truncated
