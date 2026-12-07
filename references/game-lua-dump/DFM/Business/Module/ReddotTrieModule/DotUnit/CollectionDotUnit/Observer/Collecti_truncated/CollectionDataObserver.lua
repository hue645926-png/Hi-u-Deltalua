-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.Observer.Collecti<truncated>
-- Debug sources: @CollectionDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Collecti_truncated = {}

-- Original source @CollectionDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.Observer.Collecti<truncated>][string:Init]
Collecti_truncated.Init = function(self)
  self.name = "Collection"
  self._obType = EReddotTrieObserverType.Collection
  CollectionDataTrie:InitTrie()
  self._reddotDataTrie = CollectionDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @CollectionDataObserver.lua, lines 23-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.CollectionDotUnit.Observer.Collecti<truncated>][string:RegisterSupplyDataNode]
Collecti_truncated.RegisterSupplyDataNode = function(self)
  self:AddReddotDataNode("NewCollectionPendant", CollectionDataTrie.CheckNewCollectionPendant)
  local pendantSuitList = Facade.TableManager:GetTable("MysticalPendantSuit")
  for id, pendantSuitData in pairs(pendantSuitList or {}) do
    local keyPendantSuit = string.format("NewCollectionPendant_%s", pendantSuitData.SuitId)
    local dataPendantSuit = self:GetReddotDataNodeByKey(keyPendantSuit)
    if not dataPendantSuit then
      self:AddReddotDataNode(keyPendantSuit, CollectionDataTrie.CheckNewCollectionPendantBySuitID, pendantSuitData.SuitId)
    end
    local keyPendantSuitActive = string.format("NewCollectionPendantActive_%s", pendantSuitData.SuitId)
    local dataPendantSuitActive = self:GetReddotDataNodeByKey(keyPendantSuitActive)
    if not dataPendantSuitActive then
      self:AddReddotDataNode(keyPendantSuitActive, CollectionDataTrie.CheckNewPendantSuitActive, pendantSuitData.SuitId)
    end
  end
end

return Collecti_truncated
