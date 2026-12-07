-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PriceStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PriceStruct = {}

-- Original source @PriceStruct.lua, lines 11-13.
-- First live path: PRIMARY._G[string:PriceStruct][string:Ctor]
PriceStruct.PriceStruct_Ctor = function(self, prop)
  self:InitPriceStruct(prop)
end

-- Original source @PriceStruct.lua, lines 16-36.
-- First live path: PRIMARY._G[string:PriceStruct][string:InitPriceStruct]
PriceStruct.PriceStruct_InitPriceStruct = function(self, prop)
  self.exchangeId = prop.exchangeId
  self.exchangeType = prop.exchangeType or EShopOptType.Purchase
  self.itemId = prop.itemId
  self.prices = prop.prices
  self.costItemIdNumList = {}
  self.merchantId = prop.merchantId
  for _, priceInfo in ipairs(self.prices) do
    local costItemNumInfo = {
      itemId = priceInfo.money_type,
      num = priceInfo.price
    }
    if table.contains(ECurrencyItemId, priceInfo.money_type) and self.exchangeType == EShopOptType.Exchange then
      logwarning("兑换商品消耗列表里竟然有货币,ExchangeId:", self.exchangeId, priceInfo.money_type, priceInfo.price)
    end
    table.insert(self.costItemIdNumList, costItemNumInfo)
  end
end

-- Original source @PriceStruct.lua, lines 38-40.
-- First live path: PRIMARY._G[string:PriceStruct][string:GetItemCostList]
PriceStruct.PriceStruct_GetItemCostList = function(self)
  return self.costItemIdNumList
end

-- Original source @PriceStruct.lua, lines 42-49.
-- First live path: PRIMARY._G[string:PriceStruct][string:CheckIsInCostItemList]
PriceStruct.PriceStruct_CheckIsInCostItemList = function(self, itemId)
  for idx, costItemInfo in ipairs(self.costItemIdNumList) do
    if costItemInfo.itemId == itemId then
      return true
    end
  end
  return false
end

-- Original source @PriceStruct.lua, lines 51-53.
-- First live path: PRIMARY._G[string:PriceStruct][string:GetItemExchangeType]
PriceStruct.PriceStruct_GetItemExchangeType = function(self)
  return self.exchangeType
end

-- Original source @PriceStruct.lua, lines 55-57.
-- First live path: PRIMARY._G[string:PriceStruct][string:GetItemExchangeID]
PriceStruct.PriceStruct_GetItemExchangeID = function(self)
  return self.exchangeId
end

-- Original source @PriceStruct.lua, lines 59-75.
-- First live path: PRIMARY._G[string:PriceStruct][string:GetItemShopBuyPrice]
PriceStruct.PriceStruct_GetItemShopBuyPrice = function(self)
  if self.exchangeType == EShopOptType.Purchase then
    for _, costItemNumInfo in ipairs(self.costItemIdNumList) do
      if table.contains(ECurrencyItemId, costItemNumInfo.itemId) then
        local currencyClientType = MapCurrencyId2ClientType[costItemNumInfo.itemId]
        if costItemNumInfo.itemId == ECurrencyItemId.ToDelete then
          currencyClientType = ECurrencyClientType.OnlyUnBind
        end
        return costItemNumInfo.num, currencyClientType
      end
    end
    print("------------------shop price is nil", self.exchangeId)
    return 0, 0
  else
    return 0, 0
  end
end

-- Original source @PriceStruct.lua, lines 78-105.
-- First live path: PRIMARY._G[string:PriceStruct][string:GetIsCostItemEnough]
PriceStruct.PriceStruct_GetIsCostItemEnough = function(self, curBuyNum)
  local curBuyNum = curBuyNum or 1
  local discount = Server.ShopServer:GetMerchantDiscount(self.merchantId)
  if self.exchangeType == EShopOptType.Purchase then
    for _, costItemNumInfo in ipairs(self.costItemIdNumList) do
      local needNum = curBuyNum * MathUtil.GetIntegerForMultiply(costItemNumInfo.num, discount, 2)
      if not ShopHelperTool.GetIsCurrencyEnough(costItemNumInfo.itemId, needNum) then
        return false
      end
    end
  else
    for _, costItemNumInfo in ipairs(self.costItemIdNumList) do
      local currencyClientType = MapCurrencyId2ClientType[costItemNumInfo.itemId]
      local needNum = costItemNumInfo.num * curBuyNum
      if currencyClientType then
        if not ShopHelperTool.GetIsCurrencyEnough(costItemNumInfo.itemId, needNum) then
          return false
        end
      elseif not ShopHelperTool.GetIsItemEnough(costItemNumInfo.itemId, needNum) then
        return false
      end
    end
  end
  return true
end

-- Original source @PriceStruct.lua, lines 107-141.
-- First live path: PRIMARY._G[string:PriceStruct][string:GetItemCostNotEnoughList]
PriceStruct.PriceStruct_GetItemCostNotEnoughList = function(self, curBuyNum)
  local curBuyNum = curBuyNum or 1
  local discount = Server.ShopServer:GetMerchantDiscount(self.merchantId)
  local mapItemId2NeedNum = {}
  local bNotEnough = false
  if self.exchangeType == EShopOptType.Purchase then
    for _, costItemNumInfo in ipairs(self.costItemIdNumList) do
      local needNum = curBuyNum * MathUtil.GetIntegerForMultiply(costItemNumInfo.num, discount, 2)
      local bEnough, needNum, findTotalNum = ShopHelperTool.GetIsCurrencyEnough(costItemNumInfo.itemId, needNum)
      if not bEnough then
        mapItemId2NeedNum[costItemNumInfo.itemId] = needNum - findTotalNum
        bNotEnough = true
      end
    end
  else
    for _, costItemNumInfo in ipairs(self.costItemIdNumList) do
      local currencyClientType = MapCurrencyId2ClientType[costItemNumInfo.itemId]
      local needNum = costItemNumInfo.num * curBuyNum
      if currencyClientType then
        local bEnough, needNum, findTotalNum = ShopHelperTool.GetIsCurrencyEnough(costItemNumInfo.itemId, needNum)
        if not bEnough then
          mapItemId2NeedNum[costItemNumInfo.itemId] = needNum - findTotalNum
          bNotEnough = true
        end
      else
        local bEnough, needNum, findTotalNum = ShopHelperTool.GetIsItemEnough(costItemNumInfo.itemId, needNum)
        if not bEnough then
          mapItemId2NeedNum[costItemNumInfo.itemId] = needNum - findTotalNum
          bNotEnough = true
        end
      end
    end
  end
  return mapItemId2NeedNum, bNotEnough
end

return PriceStruct
