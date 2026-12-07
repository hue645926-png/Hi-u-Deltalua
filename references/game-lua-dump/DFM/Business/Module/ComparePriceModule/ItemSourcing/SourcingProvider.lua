-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider
-- Debug sources: @SourcingProvider.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SourcingProvider = {}

-- Original source @SourcingProvider.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:Ctor]
SourcingProvider.Ctor = function(self)
  self._providerType = 0
end

-- Original source @SourcingProvider.lua, lines 26-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:Reset]
SourcingProvider.Reset = function(self)
end

-- Original source @SourcingProvider.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:GetProviderType]
SourcingProvider.GetProviderType = function(self)
  return self._providerType
end

-- Original source @SourcingProvider.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:IsAvailable]
SourcingProvider.IsAvailable = function(self)
  return true
end

-- Original source @SourcingProvider.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:RefreshData]
SourcingProvider.RefreshData = function(self, ids)
  return Promise2.NewResolved()
end

-- Original source @SourcingProvider.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:QueryQuotes]
SourcingProvider.QueryQuotes = function(self, itemID)
  return {}
end

-- Original source @SourcingProvider.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:BuildPurchaseEntries]
SourcingProvider.BuildPurchaseEntries = function(self, planItems, context)
  return {}
end

-- Original source @SourcingProvider.lua, lines 87-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingProvider][string:MakeSourcingPlan]
SourcingProvider.MakeSourcingPlan = function(self, itemID, assignCount, quote)
  local SourcingPlanItem = require("DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingPlanItem")
  local planItem = SourcingPlanItem:NewIns()
  planItem:Init(itemID, assignCount, quote)
  return planItem
end

return SourcingProvider
