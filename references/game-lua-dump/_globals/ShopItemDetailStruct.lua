-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ShopItemDetailStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopItemDetailStruct = {}

-- Original source @ShopItemDetailStruct.lua, lines 4-6.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:Ctor]
ShopItemDetailStruct.ShopItemDetailStruct_Ctor = function(self, shopItem)
  self:InitShopItemStruct(shopItem)
end

-- Original source @ShopItemDetailStruct.lua, lines 8-15.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:InitShopItemStruct]
ShopItemDetailStruct.ShopItemDetailStruct_InitShopItemStruct = function(self, shopItem)
  self.exchangeId = shopItem.exchangeId
  self.merchantId = shopItem.merchantId
  self.itemName = shopItem.item.name or ""
  self.priceItem = shopItem.priceItem
  self:_InitAmountInfo(shopItem)
  self:_InitUnlockType(shopItem)
end

-- Original source @ShopItemDetailStruct.lua, lines 17-21.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:_InitAmountInfo]
ShopItemDetailStruct.ShopItemDetailStruct_InitAmountInfo = function(self, shopItem)
  if shopItem then
    self.shopItemCount = shopItem.shopItemCount
  end
end

-- Original source @ShopItemDetailStruct.lua, lines 23-30.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:_InitUnlockType]
ShopItemDetailStruct.ShopItemDetailStruct_InitUnlockType = function(self, shopItem)
  self.unlockSeasonLv = shopItem.unlockSeasonLv
  self.unlockCondition = shopItem.unlockCondition
  self.unlockQuestId = shopItem.unlockQuestId
  self.prestigeId = shopItem.prestigeId
  self.unlockLv = shopItem.unlockLv
  self.unlockType = shopItem.unlockType
end

-- Original source @ShopItemDetailStruct.lua, lines 32-34.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetItemName]
ShopItemDetailStruct.ShopItemDetailStruct_GetItemName = function(self)
  return self.itemName
end

-- Original source @ShopItemDetailStruct.lua, lines 36-38.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:UpdateItemCount]
ShopItemDetailStruct.ShopItemDetailStruct_UpdateItemCount = function(self, shopItem)
  self._InitAmountInfo(shopItem)
end

return ShopItemDetailStruct
