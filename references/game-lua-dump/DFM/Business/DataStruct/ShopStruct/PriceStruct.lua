-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ShopStruct.PriceStruct
-- Debug source: @PriceStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ShopStruct/PriceStruct.lua
-- Native chunk: module_bytecode/000105_PriceStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

PriceStruct = class("PriceStruct", ReObject)
PriceStruct._config_is_pool_enable = true
local ShopHelperTool = require("DFM.StandaloneLua.BusinessTool.ShopHelperTool")

function PriceStruct:Ctor(prop)
  self:InitPriceStruct(prop)
end

function PriceStruct:InitPriceStruct(prop)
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

function PriceStruct:GetItemCostList()
  return self.costItemIdNumList
end

function PriceStruct:CheckIsInCostItemList(itemId)
  for idx, costItemInfo in ipairs(self.costItemIdNumList) do
    if costItemInfo.itemId == itemId then
      return true
    end
  end
  return false
end

function PriceStruct:GetItemExchangeType()
  return self.exchangeType
end

function PriceStruct:GetItemExchangeID()
  return self.exchangeId
end

function PriceStruct:GetItemShopBuyPrice()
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

function PriceStruct:GetIsCostItemEnough(curBuyNum)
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

function PriceStruct:GetItemCostNotEnoughList(curBuyNum)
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
