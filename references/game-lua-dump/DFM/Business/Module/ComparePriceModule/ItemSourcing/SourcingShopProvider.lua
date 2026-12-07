-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider
-- Debug sources: @SourcingShopProvider.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SourcingShopProvider = {}

-- Original source @SourcingShopProvider.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider][string:Ctor]
SourcingShopProvider.Ctor = function(self)
  self._providerType = ItemAcquisitionType.Shop
end

-- Original source @SourcingShopProvider.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider][string:Reset]
SourcingShopProvider.Reset = function(self)
end

-- Original source @SourcingShopProvider.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider][string:IsAvailable]
SourcingShopProvider.IsAvailable = function(self)
  return Server.ComparePriceServer:GetForceBuyChannel() ~= CheapBuyChannel.Channel_Auction
end

-- Original source @SourcingShopProvider.lua, lines 35-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider][string:RefreshData]
SourcingShopProvider.RefreshData = function(self, ids)
  if not Server.ShopServer:IsDataReady() then
    loginfo("SourcingShopProvider:RefreshData need fetch")
    local p = Promise.New()
    Server.ShopServer:FetchMerchantsWithGoodsEx(p.fResolve, p.fResolve)
    return p
  end
  loginfo("SourcingShopProvider:RefreshData pass")
  return Promise.NewResolved()
end

-- Original source @SourcingShopProvider.lua, lines 48-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider][string:QueryQuotes]
SourcingShopProvider.QueryQuotes = function(self, itemID)
  local quotes = {}
  local shopItemList = Server.ShopServer:GetShopItemListById(itemID)
  if shopItemList == nil then
    return quotes
  end
  for _, shopItem in ipairs(shopItemList) do
    local price = shopItem:GetShopPropBuyPrice()
    local count = shopItem:GetOnSellNum()
    local isUnlocked = shopItem:GetIsUnlock()
    local currencyType = shopItem:GetShopPropCurrencyClientType()
    local quote = {
      itemID = itemID,
      unitPrice = price,
      availableCount = count,
      currencyType = currencyType,
      isUnlocked = isUnlocked,
      providerType = ItemAcquisitionType.Shop,
      shopItem = shopItem
    }
    table.insert(quotes, quote)
  end
  return quotes
end

-- Original source @SourcingShopProvider.lua, lines 80-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ItemSourcing.SourcingShopProvider][string:BuildPurchaseEntries]
SourcingShopProvider.BuildPurchaseEntries = function(self, planItems, context)
  local entries = {}
  for _, planItem in ipairs(planItems) do
    local quote = planItem:GetQuote()
    local shopItem = quote.shopItem
    if shopItem then
      local buyInfo = pb.PropBuyInfo:New()
      buyInfo.channel = CheapBuyChannel.Channel_Mall
      local mallProp = pb.MallPropInfo:New()
      mallProp.exchange_id = shopItem.exchangeId
      mallProp.buy_num = planItem:GetAssignedCount()
      buyInfo.mall_prop = mallProp
      buyInfo.mall_prices = {}
      local costList = shopItem:GetCostList()
      if costList then
        for _, costItem in ipairs(costList) do
          local propPrice = pb.PropPrice:New()
          propPrice.currency = costItem.itemId
          propPrice.price = costItem.num * planItem:GetAssignedCount()
          table.insert(buyInfo.mall_prices, propPrice)
        end
      end
      table.insert(entries, buyInfo)
    end
  end
  return entries
end

return SourcingShopProvider
