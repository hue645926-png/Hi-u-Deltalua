-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ShopMysteryItemStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMysteryItemStruct = {}

-- Original source @ShopMysteryItemStruct.lua, lines 8-10.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:Ctor]
ShopMysteryItemStruct.ShopMysteryItemStruct_Ctor = function(self, prop)
  self:InitShopMysteryItemStruct(prop)
end

-- Original source @ShopMysteryItemStruct.lua, lines 13-22.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:InitShopMysteryItemStruct]
ShopMysteryItemStruct.ShopMysteryItemStruct_InitShopMysteryItemStruct = function(self, prop)
  self.isMystery = true
  self:_InitItemStruct(prop)
  self:_InitCostList(prop)
  self:_InitAmountInfo(prop)
end

-- Original source @ShopMysteryItemStruct.lua, lines 25-41.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:_InitItemStruct]
ShopMysteryItemStruct.ShopMysteryItemStruct_InitItemStruct = function(self, prop)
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

-- Original source @ShopMysteryItemStruct.lua, lines 44-76.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:_InitCostList]
ShopMysteryItemStruct.ShopMysteryItemStruct_InitCostList = function(self, prop)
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

-- Original source @ShopMysteryItemStruct.lua, lines 79-114.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:_InitAmountInfo]
ShopMysteryItemStruct.ShopMysteryItemStruct_InitAmountInfo = function(self, prop)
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

-- Original source @ShopMysteryItemStruct.lua, lines 116-132.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetCurOccuSpace]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetCurOccuSpace = function(self, curBuyNum)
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

-- Original source @ShopMysteryItemStruct.lua, lines 138-140.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetItemID]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetItemID = function(self)
  return self.item and self.item.id or 0
end

-- Original source @ShopMysteryItemStruct.lua, lines 142-144.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetOnSellNum]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetOnSellNum = function(self)
  return self.item.num
end

-- Original source @ShopMysteryItemStruct.lua, lines 154-156.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetRawProp]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetRawProp = function(self)
  return self.rawShopProp
end

-- Original source @ShopMysteryItemStruct.lua, lines 158-160.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetRawPropInfo]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetRawPropInfo = function(self)
  return self.item.rawPropInfo
end

-- Original source @ShopMysteryItemStruct.lua, lines 163-165.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetIsGreatEarn]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetIsGreatEarn = function(self)
  return self.isGreatEarn
end

-- Original source @ShopMysteryItemStruct.lua, lines 168-170.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetIsTekniqAlloyBuy]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetIsTekniqAlloyBuy = function(self)
  return self.isTekniq_Alloy_Buy
end

-- Original source @ShopMysteryItemStruct.lua, lines 173-175.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetTekniqAlloyBuyCost]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetTekniqAlloyBuyCost = function(self)
  return self._costItemNumInfo.money_type, self._costItemNumInfo.price
end

-- Original source @ShopMysteryItemStruct.lua, lines 180-196.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetHeight]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetHeight = function(self)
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

-- Original source @ShopMysteryItemStruct.lua, lines 198-214.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetWidth]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetWidth = function(self)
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

-- Original source @ShopMysteryItemStruct.lua, lines 216-232.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:IsLargeItem]
ShopMysteryItemStruct.ShopMysteryItemStruct_IsLargeItem = function(self)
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

-- Original source @ShopMysteryItemStruct.lua, lines 242-244.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetCostList]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetCostList = function(self)
  return self._costList
end

-- Original source @ShopMysteryItemStruct.lua, lines 246-262.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetIsCostItemEnough]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetIsCostItemEnough = function(self)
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

-- Original source @ShopMysteryItemStruct.lua, lines 264-277.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetItemCostNotEnoughList]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetItemCostNotEnoughList = function(self)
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

-- Original source @ShopMysteryItemStruct.lua, lines 280-288.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetCostItemIdList]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetCostItemIdList = function(self)
  local costItemIdList = {}
  if self._costList then
    for _, costItemNumInfo in ipairs(self._costList) do
      table.insert(costItemIdList, costItemNumInfo.itemId)
    end
  end
  return costItemIdList
end

-- Original source @ShopMysteryItemStruct.lua, lines 298-300.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetExchangeType]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetExchangeType = function(self)
  return self:GetIsTekniqAlloyBuy() and EShopOptType.Purchase or EShopOptType.Exchange
end

-- Original source @ShopMysteryItemStruct.lua, lines 305-310.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetIsSufficient]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetIsSufficient = function(self)
  if self.bought then
    return false
  end
  return self.shopItemCount > 0
end

-- Original source @ShopMysteryItemStruct.lua, lines 314-321.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:GetSampleItem]
ShopMysteryItemStruct.ShopMysteryItemStruct_GetSampleItem = function(self, specifyNum)
  specifyNum = setdefault(specifyNum, 1)
  local tItem = ItemBase:NewIns(self.item.id, specifyNum, self.item.gid)
  local tPropinfo = clone(self.item:GetRawPropInfo())
  tPropinfo.num = specifyNum
  tItem:SetRawPropInfo(tPropinfo)
  return tItem
end

-- Original source @ShopMysteryItemStruct.lua, lines 323-326.
-- First live path: PRIMARY._G[string:ShopMysteryItemStruct][string:TryGetSoldOutStr]
ShopMysteryItemStruct.ShopMysteryItemStruct_TryGetSoldOutStr = function(self)
  return Module.Shop.Config.Loc.SellOutBtnText
end

return ShopMysteryItemStruct
