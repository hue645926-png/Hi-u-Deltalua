-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ShopStruct.ShopMysteryItemStruct
-- Debug source: @ShopMysteryItemStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ShopStruct/ShopMysteryItemStruct.lua
-- Native chunk: module_bytecode/000108_ShopMysteryItemStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ShopMysteryItemStruct = class("ShopMysteryItemStruct", ReObject)
local ShopHelperTool = require("DFM.StandaloneLua.BusinessTool.ShopHelperTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")

function ShopMysteryItemStruct:Ctor(prop)
  self:InitShopMysteryItemStruct(prop)
end

function ShopMysteryItemStruct:InitShopMysteryItemStruct(prop)
  self.isMystery = true
  self:_InitItemStruct(prop)
  self:_InitCostList(prop)
  self:_InitAmountInfo(prop)
end

function ShopMysteryItemStruct:_InitItemStruct(prop)
  local propInfo = prop.item
  if propInfo.gid == 0 then
    propInfo.gid = GetGid()
  end
  if self.item == nil then
    local newItem = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid, false)
    newItem:SetRawPropInfo(propInfo)
    self.item = newItem
  else
    self.item:SetRawPropInfo(propInfo)
  end
  self.rawShopProp = prop
  self.itemId = propInfo.id
end

function ShopMysteryItemStruct:_InitCostList(prop)
  local exchangeProps = prop.exchanged_props
  self._costList = {}
  self.isTekniq_Alloy_Buy = false
  local prop_price_info = prop.prop_price
  if #exchangeProps == 0 and prop_price_info then
    self.isTekniq_Alloy_Buy = true
    local costItem = {
      itemId = prop_price_info.money_type,
      num = prop_price_info.price
    }
    table.insert(self._costList, costItem)
    return
  end
  for _, prop in ipairs(exchangeProps) do
    local existed = false
    for _, cost in ipairs(self._costList) do
      if prop.id == cost.itemId then
        cost.num = cost.num + prop.num
        existed = true
        break
      end
    end
    if not existed then
      local costItem = {
        itemId = prop.id,
        num = prop.num
      }
      table.insert(self._costList, costItem)
    end
  end
end

function ShopMysteryItemStruct:_InitAmountInfo(prop)
  local propInfo = prop.item
  self.shopItemCount = propInfo.num
  self.bought = prop.bought
  self.purchaseLimit = 1
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(propInfo.id)
  self.tradeContentCount = prop.exchange_num and prop.exchange_num > 0 and prop.exchange_num or 1
  self.isGreatEarn = prop.IsGreatEarn
  self.is_easter_egg = prop.is_easter_egg
  self._costItemNumInfo = prop.prop_price
  local itemFeature = self.item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Bullet then
    logwarning("ShopMysteryItemStruct：神秘商人子弹包兑换tradeContentNum为：" .. self.tradeContentCount .. "，道具名称为：", self.item.name)
  end
end

function ShopMysteryItemStruct:GetCurOccuSpace(curBuyNum)
  local occupySpaceResult = 1
  curBuyNum = setdefault(curBuyNum, 1)
  local tradeContentCount = setdefault(self.tradeContentCount, 1)
  if self.item and self.item.id and ItemConfigTool.GetMaxStacksNumById then
    local maxStackNum = ItemConfigTool.GetMaxStacksNumById(self.item.id)
    if not maxStackNum or maxStackNum == 0 then
      maxStackNum = 1
    end
    local occupySpace = curBuyNum * tradeContentCount / maxStackNum
    if occupySpace and type(occupySpace) == "number" then
      occupySpaceResult = math.ceil(occupySpace)
    else
      occupySpaceResult = 1
    end
    loginfo("ShopMysteryItemStruct:GetCurOccuSpace(curBuyNum) item.name", self.item.name, "curBuyNum=", curBuyNum, "tradeContentCount=", tradeContentCount, "maxStackNum=", maxStackNum, "occupySpaceResult", occupySpaceResult)
  end
  return occupySpaceResult
end

function ShopMysteryItemStruct:GetItemID()
  return self.item and self.item.id or 0
end

function ShopMysteryItemStruct:GetOnSellNum()
  return self.item.num
end

function ShopMysteryItemStruct:GetItemPurchaseLimit()
  return self.item.num
end

function ShopMysteryItemStruct:GetRawItemNum()
  return self.item.num
end

function ShopMysteryItemStruct:GetRawProp()
  return self.rawShopProp
end

function ShopMysteryItemStruct:GetRawPropInfo()
  return self.item.rawPropInfo
end

function ShopMysteryItemStruct:GetIsGreatEarn()
  return self.isGreatEarn
end

function ShopMysteryItemStruct:GetIsTekniqAlloyBuy()
  return self.isTekniq_Alloy_Buy
end

function ShopMysteryItemStruct:GetTekniqAlloyBuyCost()
  return self._costItemNumInfo.money_type, self._costItemNumInfo.price
end

function ShopMysteryItemStruct:GetHeight()
  local item = self.item
  local isContainerItem = false
  local isWeapon = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    isContainerItem = itemFeature:IsContainerItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  end
  if isWeapon or isContainerItem then
    return LARGE_ITEM_HEIGHT
  else
    return LARGE_ITEM_HEIGHT
  end
end

function ShopMysteryItemStruct:GetWidth()
  local item = self.item
  local isContainerItem = false
  local isWeapon = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    isContainerItem = itemFeature:IsContainerItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  end
  if isWeapon or isContainerItem then
    return LARGE_ITEM_WIDTH
  else
    return SMALL_ITEM_WIDTH
  end
end

function ShopMysteryItemStruct:IsLargeItem()
  local item = self.item
  local isContainerItem = false
  local isWeapon = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    isContainerItem = itemFeature:IsContainerItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  end
  if isWeapon or isContainerItem then
    return true
  else
    return false
  end
end

function ShopMysteryItemStruct:GetCostList()
  return self._costList
end

function ShopMysteryItemStruct:GetIsCostItemEnough()
  if self:GetIsTekniqAlloyBuy() then
    for _, costItemNumInfo in ipairs(self._costList) do
      if not ShopHelperTool.GetIsCurrencyEnough(costItemNumInfo.itemId, costItemNumInfo.num) then
        return false
      end
    end
  else
    for _, costItemNumInfo in ipairs(self._costList) do
      if not ShopHelperTool.GetIsItemEnough(costItemNumInfo.itemId, costItemNumInfo.num) then
        return false
      end
    end
  end
  return true
end

function ShopMysteryItemStruct:GetItemCostNotEnoughList()
  local mapItemId2NeedNum = {}
  local bNotEnough = false
  for _, costItemNumInfo in ipairs(self._costList) do
    local needNum = costItemNumInfo.num
    local bEnough, needNum, findTotalNum = ShopHelperTool.GetIsItemEnough(costItemNumInfo.itemId, needNum)
    if not bEnough then
      mapItemId2NeedNum[costItemNumInfo.itemId] = needNum - findTotalNum
      bNotEnough = true
    end
  end
  return mapItemId2NeedNum, bNotEnough
end

function ShopMysteryItemStruct:GetCostItemIdList()
  local costItemIdList = {}
  if self._costList then
    for _, costItemNumInfo in ipairs(self._costList) do
      table.insert(costItemIdList, costItemNumInfo.itemId)
    end
  end
  return costItemIdList
end

function ShopMysteryItemStruct:GetExchangeType()
  return self:GetIsTekniqAlloyBuy() and EShopOptType.Purchase or EShopOptType.Exchange
end

function ShopMysteryItemStruct:GetIsSufficient()
  if self.bought then
    return false
  end
  return self.shopItemCount > 0
end

function ShopMysteryItemStruct:GetSampleItem(specifyNum)
  specifyNum = setdefault(specifyNum, 1)
  local tItem = ItemBase:NewIns(self.item.id, specifyNum, self.item.gid)
  local tPropinfo = clone(self.item:GetRawPropInfo())
  tPropinfo.num = specifyNum
  tItem:SetRawPropInfo(tPropinfo)
  return tItem
end

function ShopMysteryItemStruct:TryGetSoldOutStr()
  return Module.Shop.Config.Loc.SellOutBtnText
end

return ShopMysteryItemStruct
