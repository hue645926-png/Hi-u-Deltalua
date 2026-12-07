-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.ItemSortTool
-- Debug sources: @ItemSortTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSortTool = {}

-- Original source @ItemSortTool.lua, lines 14-33.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortItemDefault]
ItemSortTool.SortItemDefault = function(a, b)
  local aIsEquipped, bIsEquipped = a:IsEquipped(), b:IsEquipped()
  if aIsEquipped and not bIsEquipped then
    return true
  elseif not aIsEquipped and bIsEquipped then
    return false
  end
  if a.size ~= b.size then
    return a.size > b.size
  end
  if a.itemMainType ~= b.itemMainType then
    return a.itemMainType < b.itemMainType
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  return a.instanceId < b.instanceId
end

-- Original source @ItemSortTool.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:EnableUseCacheToSpeedUp]
ItemSortTool.EnableUseCacheToSpeedUp = function(bUse)
  bUseCacheToSpeedUp = bUse
  if not bUse then
    cacheItemTotalSellPrice = {}
  end
end

-- Original source @ItemSortTool.lua, lines 52-125.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:CommonSortItem]
ItemSortTool.CommonSortItem = function(a, b)
  local aPriority = a.priority
  local bPriority = b.priority
  if aPriority ~= bPriority then
    return aPriority > bPriority
  end
  if a.quality ~= b.quality then
    return a.quality > b.quality
  end
  local bReverse = false
  local aPrice, bPrice
  if bUseCacheToSpeedUp then
    aPrice = cacheItemTotalSellPrice[a] or a:GetTotalSellPrice()
    bPrice = cacheItemTotalSellPrice[b] or b:GetTotalSellPrice()
    if not cacheItemTotalSellPrice[a] then
      cacheItemTotalSellPrice[a] = aPrice
    end
    if not cacheItemTotalSellPrice[b] then
      cacheItemTotalSellPrice[b] = bPrice
    end
  else
    aPrice = a:GetTotalSellPrice()
    bPrice = b:GetTotalSellPrice()
  end
  if aPrice ~= bPrice then
    if bReverse then
      return aPrice < bPrice
    else
      return aPrice > bPrice
    end
  end
  local aSize = a.length * a.width
  local bSize = b.length * b.width
  if aSize ~= bSize then
    return aSize > bSize
  end
  local curDurability = 0
  local curDurability1 = 0
  local itemFeature = a:GetFeature()
  local itemFeature1 = b:GetFeature()
  if itemFeature and itemFeature.GetDurabilityCurValue then
    curDurability = itemFeature:GetDurabilityCurValue()
  end
  if itemFeature1 and itemFeature1.GetDurabilityCurValue then
    curDurability1 = itemFeature1:GetDurabilityCurValue()
  end
  if curDurability ~= curDurability1 then
    return curDurability > curDurability1
  end
  local aIsBind = a:CheckIsBind()
  local bIsBind = b:CheckIsBind()
  if aIsBind ~= bIsBind then
    if aIsBind then
      return true
    else
      return false
    end
  end
  return a.instanceId < b.instanceId
end

-- Original source @ItemSortTool.lua, lines 146-155.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:GetSizeOnlySortFunction]
ItemSortTool.GetSizeOnlySortFunction = function()
  local function f(a, b)
    if a.size ~= b.size then
      return a.size > b.size
    end
    return a.instanceId < b.instanceId
  end

  return f
end

-- Original source @ItemSortTool.lua, lines 158-175.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:GetWHSortFunction]
ItemSortTool.GetWHSortFunction = function()
  local function f(a, b)
    if a.size ~= b.size then
      return a.size > b.size
    end
    if a.length ~= b.length then
      return a.length < b.length
    end
    if a.id ~= b.id then
      return a.id < b.id
    end
    return a.instanceId < b.instanceId
  end

  return f
end

-- Original source @ItemSortTool.lua, lines 178-230.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:GetLootingSortFunction]
ItemSortTool.GetLootingSortFunction = function()
  local function f(a, b)
    local aSize = a.length * a.width
    
    local bSize = b.length * b.width
    if aSize ~= bSize then
      return aSize > bSize
    end
    if a.length ~= b.length then
      return a.length > b.length
    end
    local aPrice, bPrice
    if bUseCacheToSpeedUp then
      aPrice = cacheItemTotalSellPrice[a] or a:GetTotalSellPrice()
      bPrice = cacheItemTotalSellPrice[b] or b:GetTotalSellPrice()
      if not cacheItemTotalSellPrice[a] then
        cacheItemTotalSellPrice[a] = aPrice
      end
      if not cacheItemTotalSellPrice[b] then
        cacheItemTotalSellPrice[b] = bPrice
      end
    else
      aPrice = a:GetTotalSellPrice()
      bPrice = b:GetTotalSellPrice()
    end
    if aPrice ~= bPrice then
      return aPrice > bPrice
    end
    local aMainType = ItemHelperTool.GetMainTypeById(a.id)
    local bMainType = ItemHelperTool.GetMainTypeById(b.id)
    if aMainType ~= bMainType then
      return aMainType < bMainType
    end
    if a.quality ~= b.quality then
      return a.quality > b.quality
    end
    return GreaterThanBetweenUInt64s(b.instanceId, a.instanceId)
  end

  return f
end

-- Original source @ItemSortTool.lua, lines 232-249.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:GetStrictSortFunction]
ItemSortTool.GetStrictSortFunction = function()
  local CustomSortFunc = ItemSortTool.CommonSortItem

  local function f(a, b)
    if a.size ~= b.size then
      return a.size > b.size
    else
      local Result = CustomSortFunc(a, b)
      if Result ~= nil then
        return Result
      else
        return ItemSortTool.SortItemDefault(a, b)
      end
    end
  end

  return f
end

-- Original source @ItemSortTool.lua, lines 251-264.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:GetWeakSortFunction]
ItemSortTool.GetWeakSortFunction = function()
  local CustomSortFunc = ItemSortTool.CommonSortItem

  local function f(a, b)
    local Result = CustomSortFunc(a, b)
    if Result ~= nil then
      return Result
    else
      return ItemSortTool.SortItemDefault(a, b)
    end
  end

  return f
end

-- Original source @ItemSortTool.lua, lines 270-302.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortSelectionCommonDatas]
ItemSortTool.SortSelectionCommonDatas = function(LhsCommonData, RhsCommonData)
  if LhsCommonData.bSample ~= RhsCommonData.bSample then
    return LhsCommonData.bSample == true
  end
  if LhsCommonData.type ~= RhsCommonData.type then
    return LhsCommonData.type < RhsCommonData.type
  end
  if LhsCommonData:GetIsDeposData() and RhsCommonData:GetIsDeposData() then
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    if armedForceMode == EArmedForceMode.MP then
      local bLhsLocked = LhsCommonData:CheckIsLocked()
      local bRhsLocked = RhsCommonData:CheckIsLocked()
      if bLhsLocked ~= bRhsLocked then
        return bLhsLocked == false
      end
      local lhsLockedInfo = Server.InventoryServer:GetMPWeaponLockedInfoById(LhsCommonData.itemId)
      local rhsLockedInfo = Server.InventoryServer:GetMPWeaponLockedInfoById(RhsCommonData.itemId)
      if lhsLockedInfo.level and rhsLockedInfo.level and lhsLockedInfo.level ~= rhsLockedInfo.level then
        return lhsLockedInfo.level < rhsLockedInfo.level
      end
    end
    return ItemSortTool.SortSelectionDeposItem(LhsCommonData:GetRepresentativeItem(), RhsCommonData:GetRepresentativeItem())
  else
    return ItemSortTool.SortSelectionShopSItem(LhsCommonData.shopItem, RhsCommonData.shopItem)
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 307-320.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortAssemblySelectionDatas]
ItemSortTool.SortAssemblySelectionDatas = function(LhsCommonData, RhsCommonData)
  if LhsCommonData.type ~= RhsCommonData.type then
    return LhsCommonData.type < RhsCommonData.type
  end
  if LhsCommonData:GetIsDeposData() and RhsCommonData:GetIsDeposData() then
    return ItemSortTool.SortSelectionDeposItem(LhsCommonData:GetRepresentativeItem(), RhsCommonData:GetRepresentativeItem())
  else
    return ItemSortTool.SortSelectionGoodsItem(LhsCommonData, RhsCommonData)
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 325-340.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortSelectionGunDatas]
ItemSortTool.SortSelectionGunDatas = function(LhsCommonData, RhsCommonData)
  if LhsCommonData.bSample ~= RhsCommonData.bSample then
    return LhsCommonData.bSample == true
  end
  if LhsCommonData.type ~= RhsCommonData.type then
    return LhsCommonData.type < RhsCommonData.type
  end
  if LhsCommonData:GetIsDeposData() and RhsCommonData:GetIsDeposData() then
    return ItemSortTool.SortSelectionDeposItem(LhsCommonData:GetRepresentativeItem(), RhsCommonData:GetRepresentativeItem(), true)
  elseif LhsCommonData:GetIsShopData() and RhsCommonData:GetIsShopData() then
    return ItemSortTool.SortSelectionShopSItem(LhsCommonData:GetSItem(), RhsCommonData:GetSItem())
  elseif LhsCommonData:GetIsBuleprintData() and RhsCommonData:GetIsBuleprintData() then
    return ItemSortTool.SortSelectionBulePrintSItem(LhsCommonData:GetBItem(), RhsCommonData:GetBItem())
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 345-358.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortAssemblySelectionGunDatas]
ItemSortTool.SortAssemblySelectionGunDatas = function(LhsCommonData, RhsCommonData)
  if LhsCommonData.type ~= RhsCommonData.type then
    return LhsCommonData.type < RhsCommonData.type
  end
  local targetSlotType = LhsCommonData.targetSlotType
  if LhsCommonData:GetIsDeposData() and RhsCommonData:GetIsDeposData() then
    return ItemSortTool.SortSelectionDeposItem(LhsCommonData:GetRepresentativeItem(), RhsCommonData:GetRepresentativeItem(), true, targetSlotType)
  else
    return ItemSortTool.SortSelectionGoodsItem(LhsCommonData, RhsCommonData, targetSlotType)
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 363-475.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortSelectionDeposItem]
ItemSortTool.SortSelectionDeposItem = function(Lhs, Rhs, isGun, targetSlotType)
  local EWeaponItemTypeSort = {
    [ItemConfig.EWeaponItemType.Rifle] = 1,
    [ItemConfig.EWeaponItemType.Submachine] = 2,
    [ItemConfig.EWeaponItemType.Sniper] = 3,
    [ItemConfig.EWeaponItemType.Shotgun] = 4
  }
  isGun = setdefault(isGun, false)
  local bLhsInUsed = Lhs:IsAdapterInGun() or Lhs.InSlot == nil or Lhs.InSlot:IsEquipSlot()
  local bRhsInUsed = Rhs:IsAdapterInGun() or Rhs.InSlot == nil or Rhs.InSlot:IsEquipSlot()
  if bLhsInUsed ~= bRhsInUsed then
    if bLhsInUsed then
      return true
    else
      return false
    end
  end
  local weaponFeature = Lhs:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    local bLhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Lhs)
    local bRhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Rhs)
    if bLhsFitArm ~= bRhsFitArm then
      if bLhsFitArm then
        return true
      else
        return false
      end
    end
  end
  local isTrueWeapon = ItemSortTool.IsTrueWeapon(Lhs)
  local isTrueWeapon1 = ItemSortTool.IsTrueWeapon(Rhs)
  if isTrueWeapon and isTrueWeapon1 and ItemSortTool.GetGunClassOrder(Lhs) ~= ItemSortTool.GetGunClassOrder(Rhs) then
    if isGun then
      local LhsSortType = EWeaponItemTypeSort[ItemSortTool.GetGunClassOrder(Lhs)]
      local RhsSortType = EWeaponItemTypeSort[ItemSortTool.GetGunClassOrder(Rhs)]
      if LhsSortType and RhsSortType then
        return LhsSortType < RhsSortType
      elseif LhsSortType and not RhsSortType then
        return true
      elseif not LhsSortType and RhsSortType then
        return false
      else
        return ItemSortTool.GetGunClassOrder(Lhs) < ItemSortTool.GetGunClassOrder(Rhs)
      end
    else
      return ItemSortTool.GetGunClassOrder(Lhs) < ItemSortTool.GetGunClassOrder(Rhs)
    end
  end
  local bAscending = true
  if Lhs.quality ~= Rhs.quality then
    if bAscending then
      return Lhs.quality < Rhs.quality
    else
      return Lhs.quality > Rhs.quality
    end
  end
  local aPriority = Lhs.priority
  local bPriority = Rhs.priority
  if aPriority ~= bPriority then
    return aPriority > bPriority
  end
  local aPrice = Server.ShopServer:GetShopDynamicGuidePrice(Lhs.id)
  local bPrice = Server.ShopServer:GetShopDynamicGuidePrice(Rhs.id)
  if aPrice ~= bPrice then
    if bAscending then
      return aPrice < bPrice
    else
      return aPrice > bPrice
    end
  end
  local aIsBind = Lhs:CheckIsBind()
  local bIsBind = Rhs:CheckIsBind()
  if aIsBind ~= bIsBind then
    if aIsBind then
      return true
    else
      return false
    end
  end
  if Lhs.instanceId ~= Rhs.instanceId then
    return Lhs.instanceId < Rhs.instanceId
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 480-495.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortSelectionBulePrintSItem]
ItemSortTool.SortSelectionBulePrintSItem = function(Lhs, Rhs)
  local LhsGainedTime = Server.CollectionServer:GetCollectionPropById(Lhs.id).gained_time or 0
  local RhsGainedTime = Server.CollectionServer:GetCollectionPropById(Rhs.id).gained_time or 0
  if LhsGainedTime ~= RhsGainedTime then
    if LhsGainedTime < RhsGainedTime then
      return true
    else
      return false
    end
  else
    return Lhs.id < Rhs.id
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 500-581.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortSelectionShopSItem]
ItemSortTool.SortSelectionShopSItem = function(LhsSItem, RhsSItem)
  local Lhs = LhsSItem.item
  local Rhs = RhsSItem.item
  local bLhsCanBuy = LhsSItem:GetIsUnlock() and true or false
  local bRhsCanBuy = RhsSItem:GetIsUnlock() and true or false
  if bLhsCanBuy ~= bRhsCanBuy then
    if bLhsCanBuy then
      return true
    else
      return false
    end
  end
  local weaponFeature = Lhs:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    local bLhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Lhs)
    local bRhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Rhs)
    if bLhsFitArm ~= bRhsFitArm then
      if bLhsFitArm then
        return true
      else
        return false
      end
    end
  end
  local UnlockLvLhs = LhsSItem:GetSafeHouseUnlockInfo().unlockLv
  local UnlockLvRhs = RhsSItem:GetSafeHouseUnlockInfo().unlockLv
  if UnlockLvLhs and UnlockLvRhs and UnlockLvLhs ~= UnlockLvRhs then
    return UnlockLvLhs < UnlockLvRhs
  end
  local isTrueWeapon = ItemSortTool.IsTrueWeapon(Lhs)
  local isTrueWeapon1 = ItemSortTool.IsTrueWeapon(Rhs)
  if isTrueWeapon and isTrueWeapon1 and ItemSortTool.GetGunClassOrder(Lhs) ~= ItemSortTool.GetGunClassOrder(Rhs) then
    return ItemSortTool.GetGunClassOrder(Lhs) < ItemSortTool.GetGunClassOrder(Rhs)
  end
  local bAscending = true
  if Lhs.quality ~= Rhs.quality then
    if bAscending then
      return Lhs.quality < Rhs.quality
    else
      return Lhs.quality > Rhs.quality
    end
  end
  local aPriority = Lhs.priority
  local bPriority = Rhs.priority
  if aPriority ~= bPriority then
    return aPriority > bPriority
  end
  local aPrice = Lhs:GetSingleSellPrice()
  local bPrice = Rhs:GetSingleSellPrice()
  if aPrice ~= bPrice then
    if bAscending then
      return aPrice < bPrice
    else
      return aPrice > bPrice
    end
  end
  if LhsSItem.order ~= RhsSItem.order then
    return LhsSItem.order < RhsSItem.order
  end
  if Lhs.instanceId ~= Rhs.instanceId then
    return Lhs.instanceId < Rhs.instanceId
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 586-697.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortSelectionGoodsItem]
ItemSortTool.SortSelectionGoodsItem = function(LhsCommonData, RhsCommonData, targetSlotType)
  local LhsSItem = LhsCommonData:GetSItem()
  local LhsSaleInfo = LhsCommonData:GetSaleInfo()
  local RhsSItem = RhsCommonData:GetSItem()
  local RhsSaleInfo = RhsCommonData:GetSaleInfo()
  local Lhs = LhsCommonData:GetRepresentativeItem()
  local Rhs = RhsCommonData:GetRepresentativeItem()
  local LarenaShopLimitType = LhsCommonData:GetArenaShopLimitType()
  local RArenaShopLimitType = RhsCommonData:GetArenaShopLimitType()
  if LarenaShopLimitType ~= RArenaShopLimitType then
    return LarenaShopLimitType > RArenaShopLimitType
  end
  local bLhsCanBuy = (LhsSItem and LhsSItem:GetIsUnlock() or Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)) and true or false
  local bRhsCanBuy = (RhsSItem and RhsSItem:GetIsUnlock() or Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)) and true or false
  if bLhsCanBuy ~= bRhsCanBuy then
    if bLhsCanBuy then
      return true
    else
      return false
    end
  end
  local weaponFeature = Lhs:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    local bLhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Lhs)
    local bRhsFitArm = Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(Rhs)
    if bLhsFitArm ~= bRhsFitArm then
      if bLhsFitArm then
        return true
      else
        return false
      end
    end
  end
  local isTrueWeapon = ItemSortTool.IsTrueWeapon(Lhs)
  local isTrueWeapon1 = ItemSortTool.IsTrueWeapon(Rhs)
  if isTrueWeapon and isTrueWeapon1 and ItemSortTool.GetGunClassOrder(Lhs) ~= ItemSortTool.GetGunClassOrder(Rhs) then
    return ItemSortTool.GetGunClassOrder(Lhs) < ItemSortTool.GetGunClassOrder(Rhs)
  end
  local bAscending = true
  if Lhs.quality ~= Rhs.quality then
    if bAscending then
      return Lhs.quality < Rhs.quality
    else
      return Lhs.quality > Rhs.quality
    end
  end
  local aPriority = Lhs.priority
  local bPriority = Rhs.priority
  if aPriority ~= bPriority then
    return aPriority > bPriority
  end
  local aPrice = Lhs:GetSingleSellPrice()
  local bPrice = Rhs:GetSingleSellPrice()
  if aPrice ~= bPrice then
    if bAscending then
      return aPrice < bPrice
    else
      return aPrice > bPrice
    end
  end
  if LhsSItem and RhsSItem and LhsSItem.order ~= RhsSItem.order then
    return LhsSItem.order < RhsSItem.order
  end
  if Lhs.instanceId ~= Rhs.instanceId then
    return Lhs.instanceId < Rhs.instanceId
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 702-769.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortMerchantShopSItem]
ItemSortTool.SortMerchantShopSItem = function(LhsSItem, RhsSItem)
  local Lhs = LhsSItem.item
  local Rhs = RhsSItem.item
  local bLhsUnlockNew = Server.ShopServer:GetIsUnlockNewByExchangeId(LhsSItem.exchangeId)
  local bRhsUnlockNew = Server.ShopServer:GetIsUnlockNewByExchangeId(RhsSItem.exchangeId)
  if bLhsUnlockNew ~= bRhsUnlockNew then
    if bLhsUnlockNew then
      return true
    else
      return false
    end
  end
  local bLhsCanBuy = LhsSItem:GetIsUnlock() and true or false
  local bRhsCanBuy = RhsSItem:GetIsUnlock() and true or false
  if bLhsCanBuy ~= bRhsCanBuy then
    if bLhsCanBuy then
      return true
    else
      return false
    end
  end
  if not LhsSItem:GetIsUnlock() and not RhsSItem:GetIsUnlock() then
    if LhsSItem.unlockSeasonLv ~= 0 and RhsSItem.unlockSeasonLv ~= 0 and LhsSItem.unlockSeasonLv ~= RhsSItem.unlockSeasonLv then
      return LhsSItem.unlockSeasonLv < RhsSItem.unlockSeasonLv
    end
    if LhsSItem.unlockLv ~= 0 and RhsSItem.unlockLv ~= 0 and LhsSItem.unlockLv ~= RhsSItem.unlockLv then
      return LhsSItem.unlockLv < RhsSItem.unlockLv
    end
    if LhsSItem.unlockQuestId ~= 0 and RhsSItem.unlockQuestId ~= 0 and LhsSItem.unlockQuestId ~= RhsSItem.unlockQuestId then
      return LhsSItem.unlockQuestId < RhsSItem.unlockQuestId
    end
  end
  if LhsSItem.order ~= RhsSItem.order then
    return LhsSItem.order < RhsSItem.order
  end
  if Lhs.instanceId ~= Rhs.instanceId then
    return Lhs.instanceId < Rhs.instanceId
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 771-774.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:GetGunClassOrder]
ItemSortTool.GetGunClassOrder = function(GunItem)
  local SubType = ItemHelperTool.GetSubTypeById(GunItem.id)
  return SubType
end

-- Original source @ItemSortTool.lua, lines 776-782.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:IsTrueWeapon]
ItemSortTool.IsTrueWeapon = function(item)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    return weaponFeature:IsTrueWeapon()
  end
  return false
end

-- Original source @ItemSortTool.lua, lines 784-790.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortBindPriority]
ItemSortTool.SortBindPriority = function(aItem, bItem)
  local aIsBind = aItem:CheckIsBind()
  local bIsBind = bItem:CheckIsBind()
  if aIsBind ~= bIsBind then
    return aIsBind
  end
end

-- Original source @ItemSortTool.lua, lines 792-798.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortMainContainerPriority]
ItemSortTool.SortMainContainerPriority = function(LI, RI)
  if LI.InSlot and LI.InSlot.SlotType and RI.InSlot and RI.InSlot.SlotType and LI.InSlot.SlotType == ESlotType.MainContainer and RI.InSlot.SlotType ~= ESlotType.MainContainer then
    return LI
  end
end

-- Original source @ItemSortTool.lua, lines 800-812.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.ItemSortTool][string:SortShopCostItems]
ItemSortTool.SortShopCostItems = function(aItem, bItem)
  local aIsBind = aItem:CheckIsBind()
  local bIsBind = bItem:CheckIsBind()
  if aIsBind ~= bIsBind then
    return aIsBind
  end
  if aItem.InSlot and aItem.InSlot.SlotType and bItem.InSlot and bItem.InSlot.SlotType and aItem.InSlot.SlotType == ESlotType.MainContainer and bItem.InSlot.SlotType ~= ESlotType.MainContainer then
    return aItem
  end
end

return ItemSortTool
