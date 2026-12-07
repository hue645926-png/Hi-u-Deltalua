-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemData
-- Debug sources: @BatchBuyItemData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BatchBuyItemData = {}

-- Original source @BatchBuyItemData.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemData][string:Ctor]
BatchBuyItemData.Ctor = function(self)
  self._id = 0
  self._planItems = {}
end

-- Original source @BatchBuyItemData.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemData][string:Destroy]
BatchBuyItemData.Destroy = function(self)
  self._planItems = {}
end

-- Original source @BatchBuyItemData.lua, lines 47-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.Data.BatchBuyItemData][string:OnBatchBuyItemDataChildReset]
BatchBuyItemData.OnBatchBuyItemDataChildReset = function(self)
end

return BatchBuyItemData
