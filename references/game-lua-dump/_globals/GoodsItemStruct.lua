-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GoodsItemStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GoodsItemStruct = {}

-- Original source @GoodsItemStruct.lua, lines 10-12.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:Ctor]
GoodsItemStruct.GoodsItemStruct_Ctor = function(self, id)
  self:_InitGoodsItemStruct(id)
end

-- Original source @GoodsItemStruct.lua, lines 14-19.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:_InitGoodsItemStruct]
GoodsItemStruct.GoodsItemStruct_InitGoodsItemStruct = function(self, id)
  self._itemId = id
  self:_InitShopItemExchangeId()
  self:_InitItemStruct()
end

-- Original source @GoodsItemStruct.lua, lines 21-24.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:_InitShopItemExchangeId]
GoodsItemStruct.GoodsItemStruct_InitShopItemExchangeId = function(self)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(self._itemId)
  self._exchangeId = shopItem and shopItem.exchangeId or nil
end

-- Original source @GoodsItemStruct.lua, lines 26-73.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:_InitItemStruct]
GoodsItemStruct.GoodsItemStruct_InitItemStruct = function(self)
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

-- Original source @GoodsItemStruct.lua, lines 75-103.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:_GetArmorDurability]
GoodsItemStruct.GoodsItemStruct_GetArmorDurability = function(self)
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

-- Original source @GoodsItemStruct.lua, lines 105-107.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetItemId]
GoodsItemStruct.GoodsItemStruct_GetItemId = function(self)
  return self._itemId
end

-- Original source @GoodsItemStruct.lua, lines 109-122.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetShopItem]
GoodsItemStruct.GoodsItemStruct_GetShopItem = function(self)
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

-- Original source @GoodsItemStruct.lua, lines 124-135.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetSaleInfo]
GoodsItemStruct.GoodsItemStruct_GetSaleInfo = function(self, durabilitylvl)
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

-- Original source @GoodsItemStruct.lua, lines 137-148.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetItem]
GoodsItemStruct.GoodsItemStruct_GetItem = function(self)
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

-- Original source @GoodsItemStruct.lua, lines 154-172.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetMinPrice]
GoodsItemStruct.GoodsItemStruct_GetMinPrice = function(self, durabilitylvl)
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

-- Original source @GoodsItemStruct.lua, lines 174-187.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetDurabilitylvlBySufficient]
GoodsItemStruct.GoodsItemStruct_GetDurabilitylvlBySufficient = function(self)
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

-- Original source @GoodsItemStruct.lua, lines 192-202.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetUnlockInfos]
GoodsItemStruct.GoodsItemStruct_GetUnlockInfos = function(self)
  local unlockInfos = {}
  if self:CheckInSOLChallengeMode() then
    self:GetShopItemUnlockInfos(unlockInfos)
  else
    self:GetShopItemUnlockInfos(unlockInfos)
    self:GetAuctionUnlockInfos(unlockInfos)
  end
  return unlockInfos
end

-- Original source @GoodsItemStruct.lua, lines 204-214.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetShopItemUnlockInfos]
GoodsItemStruct.GoodsItemStruct_GetShopItemUnlockInfos = function(self, unlockInfos)
  local sItem = self:GetShopItem()
  if sItem then
    local bShopUnlock = sItem:GetIsUnlock()
    unlockInfos.shopInfo = {
      bUnlock = bShopUnlock,
      unlockTips = sItem:GetUnlockLvText(true)
    }
  end
end

-- Original source @GoodsItemStruct.lua, lines 216-223.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetAuctionUnlockInfos]
GoodsItemStruct.GoodsItemStruct_GetAuctionUnlockInfos = function(self, unlockInfos)
  local bAuctionUnlock = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)
  unlockInfos.auctionInfo = {
    bUnlock = self:GetSaleInfo() and bAuctionUnlock or false,
    unlockTips = Module.ArmedForce.Config.Loc.AuctionIsLock
  }
end

-- Original source @GoodsItemStruct.lua, lines 225-233.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetIsUnlock]
GoodsItemStruct.GoodsItemStruct_GetIsUnlock = function(self)
  local unlockInfos = self:GetUnlockInfos()
  for _, unlockInfo in pairs(unlockInfos) do
    if unlockInfo.bUnlock then
      return true
    end
  end
  return false
end

-- Original source @GoodsItemStruct.lua, lines 237-254.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetOnSellNumInfos]
GoodsItemStruct.GoodsItemStruct_GetOnSellNumInfos = function(self, durabilitylvl)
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

-- Original source @GoodsItemStruct.lua, lines 256-261.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetOnSellNumInfos_All]
GoodsItemStruct.GoodsItemStruct_GetOnSellNumInfos_All = function(self, sellNumInfos, durabilitylvl)
  self:GetOnSellNumInfos_Mall(sellNumInfos, durabilitylvl)
  self:GetOnSellNumInfos_Auction(sellNumInfos, durabilitylvl)
end

-- Original source @GoodsItemStruct.lua, lines 263-269.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetOnSellNumInfos_Mall]
GoodsItemStruct.GoodsItemStruct_GetOnSellNumInfos_Mall = function(self, sellNumInfos, durabilitylvl)
  local sItem = self:GetShopItem()
  if (not durabilitylvl or durabilitylvl <= 1) and sItem and sItem:GetIsUnlock() then
    sellNumInfos.shopOnSellNum = sItem:GetOnSellNum()
  end
end

-- Original source @GoodsItemStruct.lua, lines 271-295.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetOnSellNumInfos_Auction]
GoodsItemStruct.GoodsItemStruct_GetOnSellNumInfos_Auction = function(self, sellNumInfos, durabilitylvl)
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

-- Original source @GoodsItemStruct.lua, lines 299-306.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetTotalOnSellNum]
GoodsItemStruct.GoodsItemStruct_GetTotalOnSellNum = function(self, durabilitylvl)
  local totalOnSellNum = 0
  local onSellNumInfos = self:GetOnSellNumInfos(durabilitylvl)
  for _, num in pairs(onSellNumInfos) do
    totalOnSellNum = totalOnSellNum + num
  end
  return totalOnSellNum
end

-- Original source @GoodsItemStruct.lua, lines 310-312.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetIsSufficient]
GoodsItemStruct.GoodsItemStruct_GetIsSufficient = function(self, durabilitylvl)
  return self:GetTotalOnSellNum(durabilitylvl) > 0
end

-- Original source @GoodsItemStruct.lua, lines 314-323.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetInventoryTotalNum]
GoodsItemStruct.GoodsItemStruct_GetInventoryTotalNum = function(self)
  local inventoryTotalNum = 0
  local groupId = self:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  for _, item in Server.InventoryServer:GetItemsIterator(groupId) do
    if item.InSlot:IsDepositorySlot() and item.id == self._itemId then
      inventoryTotalNum = inventoryTotalNum + item.num
    end
  end
  return inventoryTotalNum
end

-- Original source @GoodsItemStruct.lua, lines 326-332.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:CheckInSOLChallengeMode]
GoodsItemStruct.GoodsItemStruct_CheckInSOLChallengeMode = function(self)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    return true
  else
    return false
  end
end

-- Original source @GoodsItemStruct.lua, lines 335-344.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetArenaShopLimitType]
GoodsItemStruct.GoodsItemStruct_GetArenaShopLimitType = function(self)
  if self:CheckInSOLChallengeMode() then
    local shopItem = self:GetShopItem()
    if shopItem then
      local arenaShopLimitType = shopItem:GetArenaShopLimitType()
      return arenaShopLimitType
    end
  end
  return 0
end

-- Original source @GoodsItemStruct.lua, lines 347-359.
-- First live path: PRIMARY._G[string:GoodsItemStruct][string:GetArenaShopGroupInfo]
GoodsItemStruct.GoodsItemStruct_GetArenaShopGroupInfo = function(self)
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
