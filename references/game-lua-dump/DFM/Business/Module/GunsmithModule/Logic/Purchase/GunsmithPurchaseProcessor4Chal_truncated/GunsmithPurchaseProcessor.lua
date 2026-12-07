-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>
-- Debug sources: @GunsmithPurchaseProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPurchaseProcessor4Chal_truncated = {}

-- Original source @GunsmithPurchaseProcessor.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>][string:Reset]
GunsmithPurchaseProcessor4Chal_truncated.Reset = function(self)
end

-- Original source @GunsmithPurchaseProcessor.lua, lines 34-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4Chal<truncated>][string:_GetShopItemFromPlanItems]
GunsmithPurchaseProcessor4Chal_truncated.GetShopItemFromPlanItems = function(self, itemData)
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  local planItems = itemData:GetPlanItems()
  for _, pi in ipairs(planItems) do
    if pi:GetProviderType() == ItemAcquisitionType.Shop then
      local quote = pi:GetQuote()
      if quote and quote.shopItem then
        return quote.shopItem
      end
    end
  end
  return nil
end

return GunsmithPurchaseProcessor4Chal_truncated
