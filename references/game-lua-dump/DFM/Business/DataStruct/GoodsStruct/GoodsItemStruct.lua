-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GoodsStruct.GoodsItemStruct
-- Debug source: @GoodsItemStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GoodsStruct/GoodsItemStruct.lua
-- Native chunk: module_bytecode/000048_GoodsItemStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

GoodsItemStruct = class("GoodsItemStruct", ReObject)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local URecFunctionTableManager = import("RecFunctionTableManager")

function GoodsItemStruct:Ctor(id)
  self:_InitGoodsItemStruct(id)
end

function GoodsItemStruct:_InitGoodsItemStruct(id)
  self._itemId = id
  self:_InitShopItemExchangeId()
  self:_InitItemStruct()
end

function GoodsItemStruct:_InitShopItemExchangeId()
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(self._itemId)
  self._exchangeId = shopItem and shopItem.exchangeId or nil
end

function GoodsItemStruct:_InitItemStruct()
  local shopItem
  if self._exchangeId then
    shopItem = Server.ShopServer:GetShopItemByExchangeId(self._exchangeId)
  end
  if shopItem then
    self._item = shopItem:GetSampleItem(1)
    local weaponFeature = self._item:GetFeature(EFeatureType.Weapon)
    local isWeapon = weaponFeature and weaponFeature:IsWeapon()
    if isWeapon then
      local recPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(self._itemId))
      if recPropInfo then
        recPropInfo.bind_type = PropBindingType.BindingBinded
      else
        logerror("GoodsItemStruct 预设id desc为nil!!!", WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(self._itemId))
      end
      self._item:SetRawPropInfo(recPropInfo)
    end
  else
    self._item = ItemBase:New(self._itemId)
    local weaponFeature = self._item:GetFeature(EFeatureType.Weapon)
    local isWeapon = weaponFeature and weaponFeature:IsWeapon()
    if isWeapon then
      local recPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(self._itemId))
      if recPropInfo then
        recPropInfo.bind_type = PropBindingType.BindingBinded
      else
        logerror("GoodsItemStruct 预设id desc为nil!!!", WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(self._itemId))
      end
      self._item:SetRawPropInfo(recPropInfo)
    else
      local prop = pb.PropInfo:New()
      prop.bind_type = PropBindingType.BindingBinded
      prop.id = self._itemId
      prop.num = 1
      prop.gid = GetGid()
      local itemMainType = ItemHelperTool.GetMainTypeById(self._itemId)
      local itemSubType = ItemHelperTool.GetSubTypeById(self._itemId)
      if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
        local durability = self:_GetArmorDurability()
        prop.health = durability
        prop.health_max = durability
      end
      self._item:SetRawPropInfo(prop)
    end
  end
end

function GoodsItemStruct:_GetArmorDurability()
  local durability = 0
  local itemSubType = ItemHelperTool.GetSubTypeById(self._itemId)
  local armorFunctionTable
  if itemSubType == EEquipmentType.Helmet then
    armorFunctionTable = ItemConfigTool.GetHelmetArmorFunctionById(self._itemId)
  elseif itemSubType == EEquipmentType.BreastPlate then
    armorFunctionTable = ItemConfigTool.GetBodyArmorFunctionById(self._itemId)
  end
  if armorFunctionTable then
    local rawDurability = armorFunctionTable.MaxDurability
    durability = rawDurability
    local durabilitylvl = Server.ArmedForceServer:GetArmorPref(self._itemId)
    if not self:GetIsSufficient(durabilitylvl) then
      durabilitylvl = self:GetDurabilitylvlBySufficient()
    end
    if durabilitylvl == 0 then
      durabilitylvl = Server.ArmedForceServer:GetArmorPref(self._itemId)
    end
    local saleInfo = self:GetSaleInfo(durabilitylvl)
    if saleInfo then
      durability = MathUtil.GetPreciseDecimal(math.floor(saleInfo.durability_ratio * rawDurability / 100), 1)
    end
  end
  return durability
end

function GoodsItemStruct:GetItemId()
  return self._itemId
end

function GoodsItemStruct:GetShopItem()
  if self._exchangeId then
    return Server.ShopServer:GetShopItemByExchangeId(self._exchangeId)
  else
    local shopItem = Server.ShopServer:GetPurchaseShopItemById(self._itemId)
    self._exchangeId = shopItem and shopItem.exchangeId or nil
    if self._exchangeId then
      return Server.ShopServer:GetShopItemByExchangeId(self._exchangeId)
    else
      return shopItem
    end
  end
  return nil
end

function GoodsItemStruct:GetSaleInfo(durabilitylvl)
  local saleInfo
  if ItemHelperTool.GetMainTypeById(self._itemId) == EItemType.Receiver then
    local recRowData = URecFunctionTableManager.Get():GetRow(self._itemId)
    if recRowData then
      saleInfo = Server.AuctionServer:GetPropSaleInfo(recRowData.DefaultPreset, durabilitylvl)
    end
  else
    saleInfo = Server.AuctionServer:GetPropSaleInfo(self._itemId, durabilitylvl)
  end
  return saleInfo
end

function GoodsItemStruct:GetItem()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(self._itemId)
  if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
    local prop = self._item:GetRawPropInfo()
    local durability = self:_GetArmorDurability()
    prop.health = durability
    prop.health_max = durability
    self._item:SetRawPropInfo(prop)
  end
  return self._item
end

function GoodsItemStruct:GetMinPrice(durabilitylvl)
  local itemMainType = ItemHelperTool.GetMainTypeById(self._itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(self._itemId)
  if not durabilitylvl and itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
    durabilitylvl = Server.ArmedForceServer:GetArmorPref(self._itemId)
    if not self:GetIsSufficient(durabilitylvl) then
      durabilitylvl = self:GetDurabilitylvlBySufficient()
    end
  end
  local cheapBuyChannel, minPrice, currencyClientType = Module.ComparePrice:SimpleComparePrice(self._itemId, durabilitylvl)
  if cheapBuyChannel then
    return cheapBuyChannel, minPrice, currencyClientType
  else
    return CheapBuyChannel.Channel_Invalid, 0, Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ECurrencyClientType.SOLChallengeCoin or ECurrencyClientType.OnlyUnBind
  end
end

function GoodsItemStruct:GetDurabilitylvlBySufficient()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(self._itemId)
  if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
    for i = 1, 3 do
      local bIsSufficient = self:GetIsSufficient(i)
      if bIsSufficient then
        return i
      end
    end
  end
  return 0
end

function GoodsItemStruct:GetUnlockInfos()
  local unlockInfos = {}
  if self:CheckInSOLChallengeMode() then
    self:GetShopItemUnlockInfos(unlockInfos)
  else
    self:GetShopItemUnlockInfos(unlockInfos)
    self:GetAuctionUnlockInfos(unlockInfos)
  end
  return unlockInfos
end

function GoodsItemStruct:GetShopItemUnlockInfos(unlockInfos)
  local sItem = self:GetShopItem()
  if sItem then
    local bShopUnlock = sItem:GetIsUnlock()
    unlockInfos.shopInfo = {
      bUnlock = bShopUnlock,
      unlockTips = sItem:GetUnlockLvText(true)
    }
  end
end

function GoodsItemStruct:GetAuctionUnlockInfos(unlockInfos)
  local bAuctionUnlock = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)
  unlockInfos.auctionInfo = {
    bUnlock = self:GetSaleInfo() and bAuctionUnlock or false,
    unlockTips = Module.ArmedForce.Config.Loc.AuctionIsLock
  }
end

function GoodsItemStruct:GetIsUnlock()
  local unlockInfos = self:GetUnlockInfos()
  for _, unlockInfo in pairs(unlockInfos) do
    if unlockInfo.bUnlock then
      return true
    end
  end
  return false
end

function GoodsItemStruct:GetOnSellNumInfos(durabilitylvl)
  local sellNumInfos = {shopOnSellNum = 0, auctionOnSellNum = 0}
  local forceBuyChannel = Server.ComparePriceServer:GetForceBuyChannel()
  if forceBuyChannel == CheapBuyChannel.Channel_Invalid then
    self:GetOnSellNumInfos_All(sellNumInfos, durabilitylvl)
  elseif forceBuyChannel == CheapBuyChannel.Channel_Mall then
    self:GetOnSellNumInfos_Mall(sellNumInfos, durabilitylvl)
  elseif forceBuyChannel == CheapBuyChannel.Channel_Auction then
    self:GetOnSellNumInfos_Auction(sellNumInfos, durabilitylvl)
  end
  return sellNumInfos
end

function GoodsItemStruct:GetOnSellNumInfos_All(sellNumInfos, durabilitylvl)
  self:GetOnSellNumInfos_Mall(sellNumInfos, durabilitylvl)
  self:GetOnSellNumInfos_Auction(sellNumInfos, durabilitylvl)
end

function GoodsItemStruct:GetOnSellNumInfos_Mall(sellNumInfos, durabilitylvl)
  local sItem = self:GetShopItem()
  if (not durabilitylvl or durabilitylvl <= 1) and sItem and sItem:GetIsUnlock() then
    sellNumInfos.shopOnSellNum = sItem:GetOnSellNum()
  end
end

function GoodsItemStruct:GetOnSellNumInfos_Auction(sellNumInfos, durabilitylvl)
  local bAuctionUnlock = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)
  if bAuctionUnlock then
    local itemMainType = ItemHelperTool.GetMainTypeById(self._itemId)
    local itemSubType = ItemHelperTool.GetSubTypeById(self._itemId)
    if not durabilitylvl and itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
      for i = 1, 3 do
        local saleInfo = self:GetSaleInfo(i)
        if saleInfo then
          local curNum = saleInfo.cur_num or 0
          if 0 < curNum then
            sellNumInfos.auctionOnSellNum = curNum
            break
          end
        end
      end
    else
      local saleInfo = self:GetSaleInfo(durabilitylvl)
      if saleInfo then
        sellNumInfos.auctionOnSellNum = saleInfo.cur_num or 0
      end
    end
  end
end

function GoodsItemStruct:GetTotalOnSellNum(durabilitylvl)
  local totalOnSellNum = 0
  local onSellNumInfos = self:GetOnSellNumInfos(durabilitylvl)
  for _, num in pairs(onSellNumInfos) do
    totalOnSellNum = totalOnSellNum + num
  end
  return totalOnSellNum
end

function GoodsItemStruct:GetIsSufficient(durabilitylvl)
  return self:GetTotalOnSellNum(durabilitylvl) > 0
end

function GoodsItemStruct:GetInventoryTotalNum()
  local inventoryTotalNum = 0
  local groupId = self:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  for _, item in Server.InventoryServer:GetItemsIterator(groupId) do
    if item.InSlot:IsDepositorySlot() and item.id == self._itemId then
      inventoryTotalNum = inventoryTotalNum + item.num
    end
  end
  return inventoryTotalNum
end

function GoodsItemStruct:CheckInSOLChallengeMode()
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    return true
  else
    return false
  end
end

function GoodsItemStruct:GetArenaShopLimitType()
  if self:CheckInSOLChallengeMode() then
    local shopItem = self:GetShopItem()
    if shopItem then
      local arenaShopLimitType = shopItem:GetArenaShopLimitType()
      return arenaShopLimitType
    end
  end
  return 0
end

function GoodsItemStruct:GetArenaShopGroupInfo()
  if self:CheckInSOLChallengeMode() and self:GetArenaShopLimitType() > 0 then
    local shopItem = self:GetShopItem()
    if shopItem then
      local limitNum = shopItem:GetArenaShopLimitNum()
      local buyedNum = shopItem:GetArenaShopGroupBuyedNum()
      return buyedNum, limitNum
    end
  end
  return 0, 0
end

return GoodsItemStruct
