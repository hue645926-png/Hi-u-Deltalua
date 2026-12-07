-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ShopStruct.ShopItemDetailStruct
-- Debug source: @ShopItemDetailStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ShopStruct/ShopItemDetailStruct.lua
-- Native chunk: module_bytecode/000106_ShopItemDetailStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ShopItemDetailStruct = class("ShopItemDetailStruct", ShopItemStruct)

function ShopItemDetailStruct:Ctor(shopItem)
  self:InitShopItemStruct(shopItem)
end

function ShopItemDetailStruct:InitShopItemStruct(shopItem)
  self.exchangeId = shopItem.exchangeId
  self.merchantId = shopItem.merchantId
  self.itemName = shopItem.item.name or ""
  self.priceItem = shopItem.priceItem
  self:_InitAmountInfo(shopItem)
  self:_InitUnlockType(shopItem)
end

function ShopItemDetailStruct:_InitAmountInfo(shopItem)
  if shopItem then
    self.shopItemCount = shopItem.shopItemCount
  end
end

function ShopItemDetailStruct:_InitUnlockType(shopItem)
  self.unlockSeasonLv = shopItem.unlockSeasonLv
  self.unlockCondition = shopItem.unlockCondition
  self.unlockQuestId = shopItem.unlockQuestId
  self.prestigeId = shopItem.prestigeId
  self.unlockLv = shopItem.unlockLv
  self.unlockType = shopItem.unlockType
end

function ShopItemDetailStruct:GetItemName()
  return self.itemName
end

function ShopItemDetailStruct:UpdateItemCount(shopItem)
  self._InitAmountInfo(shopItem)
end

return ShopItemDetailStruct
