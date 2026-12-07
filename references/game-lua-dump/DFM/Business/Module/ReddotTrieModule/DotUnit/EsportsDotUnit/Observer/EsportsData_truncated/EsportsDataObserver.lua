-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.Observer.EsportsData<truncated>
-- Debug sources: @EsportsDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EsportsData_truncated = {}

-- Original source @EsportsDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.Observer.EsportsData<truncated>][string:Init]
EsportsData_truncated.Init = function(self)
  self.name = "Esports"
  self._obType = EReddotTrieObserverType.Esports
  EsportsDataTrie:InitTrie()
  self._reddotDataTrie = EsportsDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @EsportsDataObserver.lua, lines 25-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.EsportsDotUnit.Observer.EsportsData<truncated>][string:RegisterSupplyDataNode]
EsportsData_truncated.RegisterSupplyDataNode = function(self)
  if rawget(Server, "EsportsServer") and Server.EsportsServer.exchangeInfoMap then
    for exchangeID, _ in pairs(Server.EsportsServer.exchangeInfoMap) do
      local category = Server.EsportsServer.GetExchangeCategory and Server.EsportsServer:GetExchangeCategory(exchangeID) or 1
      if category == 1 or category == 2 then
        local categoryKey = "ExchangeMarkedAvailable_Category" .. tostring(category)
        self:AddReddotDataNode(categoryKey, nil)
        self:AddReddotDataNode(categoryKey .. "_Exchange" .. tostring(exchangeID), EsportsDataTrie.CheckExchangeMarkedAvailable, exchangeID)
      end
    end
  end
end

return EsportsData_truncated
