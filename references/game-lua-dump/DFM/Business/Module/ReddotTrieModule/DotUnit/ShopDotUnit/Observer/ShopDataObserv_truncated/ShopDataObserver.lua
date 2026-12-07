-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.Observer.ShopDataObserv<truncated>
-- Debug sources: @ShopDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopDataObserv_truncated = {}

-- Original source @ShopDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.Observer.ShopDataObserv<truncated>][string:Init]
ShopDataObserv_truncated.Init = function(self)
  self.name = "Shop"
  self._obType = EReddotTrieObserverType.Shop
  ShopDataTrie:InitTrie()
  self._reddotDataTrie = ShopDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @ShopDataObserver.lua, lines 23-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.ShopDotUnit.Observer.ShopDataObserv<truncated>][string:RegisterSupplyDataNode]
ShopDataObserv_truncated.RegisterSupplyDataNode = function(self)
  local traderTable = Facade.TableManager:GetTable("TraderPageMain")
  if traderTable then
    for _, pageMain in pairs(traderTable) do
      local labelNo1 = pageMain.LabelNo1
      local key = string.format("NewUnlock_Merchant%s_LabelNo1%s", math.floor(tonumber(labelNo1) / 10000), labelNo1)
      local data = self:GetReddotDataNodeByKey(key)
      if not data then
        self:AddReddotDataNode(key, ShopDataTrie.CheckNewUnlockListByMidAndLabelNo1, labelNo1)
      end
    end
  end
end

return ShopDataObserv_truncated
