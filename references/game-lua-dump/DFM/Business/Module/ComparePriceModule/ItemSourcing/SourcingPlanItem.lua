-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem
-- Debug sources: @SourcingPlanItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SourcingPlanItem = {}

-- Original source @SourcingPlanItem.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:Ctor]
SourcingPlanItem.Ctor = function(self)
  self._itemID = 0
  self._assignedCount = 0
  self._quote = nil
  self._providerSpecific = nil
end

-- Original source @SourcingPlanItem.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:Destroy]
SourcingPlanItem.Destroy = function(self)
  self._quote = nil
  self._providerSpecific = nil
end

-- Original source @SourcingPlanItem.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:Init]
SourcingPlanItem.Init = function(self, itemID, assignedCount, quote)
  self._itemID = itemID
  self._assignedCount = assignedCount
  self._quote = quote
end

-- Original source @SourcingPlanItem.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:GetItemID]
SourcingPlanItem.GetItemID = function(self)
  return self._itemID
end

-- Original source @SourcingPlanItem.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:GetAssignedCount]
SourcingPlanItem.GetAssignedCount = function(self)
  return self._assignedCount
end

-- Original source @SourcingPlanItem.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:GetQuote]
SourcingPlanItem.GetQuote = function(self)
  return self._quote
end

-- Original source @SourcingPlanItem.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:GetAcquisitionType]
SourcingPlanItem.GetAcquisitionType = function(self)
  return self:GetProviderType()
end

-- Original source @SourcingPlanItem.lua, lines 66-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:GetProviderType]
SourcingPlanItem.GetProviderType = function(self)
  if self._quote then
    return self._quote.providerType
  end
  return 0
end

-- Original source @SourcingPlanItem.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:SetProviderSpecific]
SourcingPlanItem.SetProviderSpecific = function(self, data)
  self._providerSpecific = data
end

-- Original source @SourcingPlanItem.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem][string:GetProviderSpecific]
SourcingPlanItem.GetProviderSpecific = function(self)
  return self._providerSpecific
end

return SourcingPlanItem
