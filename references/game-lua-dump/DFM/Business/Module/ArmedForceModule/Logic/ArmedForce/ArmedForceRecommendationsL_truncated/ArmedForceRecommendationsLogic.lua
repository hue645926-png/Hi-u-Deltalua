-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>
-- Debug sources: @ArmedForceRecommendationsLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceRecommendationsL_truncated = {}

-- Original source @ArmedForceRecommendationsLogic.lua, lines 43-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleItemProcess]
ArmedForceRecommendationsL_truncated.TryGetFitSampleItemProcess = function(armId, slotType, planLevel, bOnlyEmptySlot)
  local armOutfitParam = {
    armId = armId,
    pos = slotType,
    planLevel = planLevel,
    bOnlyEmptySlot = bOnlyEmptySlot
  }
  local fitSampleItem, bNeedBuy = ArmedForceRecommendationsLogic.GetFitEquipItemByArmOutfitParam(armOutfitParam)
  return fitSampleItem, bNeedBuy
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 64-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:GetFitAbilityByHeroAbilityParam]
ArmedForceRecommendationsL_truncated.GetFitAbilityByHeroAbilityParam = function(heroAbilityParam)
  if ArmedForceRecommendationsLogic._CheckArmAbilityParamValid(heroAbilityParam) then
    local heroDataTable = Module.ArmedForce.Config.heroDataTable
    local armForceTable = Module.ArmedForce.Config.armForceTable
    local combatRoleAbilityData = Module.ArmedForce.Config.combatRoleAbilityData
    local heroInfo = heroDataTable[tostring(heroAbilityParam.heroId)]
    local armAbilityId = armForceTable[tostring(heroInfo.ArmedForceId)].AbilityId
    if ArmedForceRecommendationsLogic._CheckAbilityIdValid(armAbilityId) then
      local heroModeKey = string.format("%s_%s", tostring(heroAbilityParam.heroId), tostring(heroAbilityParam.gamemode))
      local abilityList = Module.ArmedForce.Field:GetAbilityListByHeroModeKey(heroModeKey)
      return armAbilityId, abilityList
    end
  end
  return nil, nil
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 90-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:GetFitEquipItemByArmOutfitParam]
ArmedForceRecommendationsL_truncated.GetFitEquipItemByArmOutfitParam = function(armOutfitParam)
  local fitSampleItem, bNeedBuy
  local targetSlotType = armOutfitParam.pos
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(targetSlotType, targetGroup)
  local curSlotEquipedItem = targetSlot:GetEquipItem()
  local bOnlyEmptySlot = armOutfitParam.bOnlyEmptySlot
  local bIsMainWeaponSlot = ItemHelperTool.IsMainWeaponSlotType(targetSlotType)
  local bMainWeaponFitArm = curSlotEquipedItem and bIsMainWeaponSlot and ArmedForceRecommendationsLogic._CheckSOLMainWeaponFitArm(curSlotEquipedItem, armOutfitParam.armId) or false
  if ArmedForceRecommendationsLogic._CheckArmOutfitParamValid(armOutfitParam) then
    if bOnlyEmptySlot and curSlotEquipedItem and (not bIsMainWeaponSlot or bMainWeaponFitArm) then
      fitSampleItem, bNeedBuy = curSlotEquipedItem, false
    elseif bIsMainWeaponSlot then
      fitSampleItem, bNeedBuy = ArmedForceRecommendationsLogic.TryGetFitSampleWeaponItem(armOutfitParam)
    else
      fitSampleItem, bNeedBuy = ArmedForceRecommendationsLogic.TryGetFitSampleItem(armOutfitParam)
    end
  else
    fitSampleItem, bNeedBuy = curSlotEquipedItem, false
    if bIsMainWeaponSlot then
      fitSampleItem, bNeedBuy = nil, false
    end
  end
  return fitSampleItem, bNeedBuy
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 121-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:GetAmmoItemByOutfitAmmoParam]
ArmedForceRecommendationsL_truncated.GetAmmoItemByOutfitAmmoParam = function(outfitAmmoParam)
  local fitBulletInfo
  local type = outfitAmmoParam.type
  local targetSlotType = outfitAmmoParam.slotType
  local level = outfitAmmoParam.level
  local needNum = outfitAmmoParam.num
  logwarning("[ ArmedForce ]--------------------------推荐子弹--- ####槽位###:", targetSlotType, "类型:", type, "等级:", level, "期望数量:", needNum)
  fitBulletInfo = ArmedForceRecommendationsLogic.TryGetFitBulletInfo(outfitAmmoParam)
  return fitBulletInfo
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 135-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CalPresetTotalPrice]
ArmedForceRecommendationsL_truncated.CalPresetTotalPrice = function(self, lastPropInfo)
  if not lastPropInfo then
    return nil
  end
  local curPriceValues = {}

  local function CalTotalPrice(propInfo)
    if propInfo.exchangeId > 0 and propInfo.bFind then
      if not curPriceValues[propInfo.currencyClientType] then
        curPriceValues[propInfo.currencyClientType] = propInfo.Price
      else
        curPriceValues[propInfo.currencyClientType] = propInfo.Price + curPriceValues[propInfo.currencyClientType]
      end
    end
    for index, child in ipairs(propInfo.components) do
      CalTotalPrice(child.prop_data)
    end
  end

  CalTotalPrice(lastPropInfo)
  return curPriceValues
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 158-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CheckReceiverCanBuy]
ArmedForceRecommendationsL_truncated.CheckReceiverCanBuy = function(presetPropInfo)
  local bHasLockPart = false
  local bHasSoldOutPart = false
  if presetPropInfo.InventoryGid == 0 and not presetPropInfo.bFind then
    bHasLockPart = true
    bHasSoldOutPart = true
  elseif presetPropInfo.InventoryGid == 0 and presetPropInfo.bFind then
    if presetPropInfo.bIsLock then
      bHasLockPart = true
    end
    if presetPropInfo.bIsSoldOut then
      bHasSoldOutPart = true
    end
  end
  return bHasLockPart, bHasSoldOutPart
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 177-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:Find_Gid_InPropInfo]
ArmedForceRecommendationsL_truncated.Find_Gid_InPropInfo = function(PropInfo, ItemId, ParentSlot)
  local function FindGid(propInfo, ItemId, Slot)
    local findResult = 0
    
    for index, child in pairs(propInfo.components) do
      if child.prop_data.id == ItemId and child.slot == ParentSlot then
        return child.prop_data.gid
      else
        findResult = FindGid(child.prop_data, ItemId, Slot)
        if 0 < findResult then
          return findResult
        end
      end
    end
    return findResult
  end

  local gid = FindGid(PropInfo, ItemId, ParentSlot)
  return gid
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 196-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:GetFitArmNameProcess]
ArmedForceRecommendationsL_truncated.GetFitArmNameProcess = function(curCheckItem)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local fitArmId = ArmedForceRecommendationsLogic.GetFitArmIdProcess(curCheckItem)
  if fitArmId == 0 then
    return ""
  elseif fitArmId == -1 then
    return ""
  elseif armedForceMode == EArmedForceMode.MP then
    return Module.ArmedForce.Config.MapArmId2Name[fitArmId]
  else
    return Module.ArmedForce.Config.MapArmId2Name[fitArmId]
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 212-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:GetFitArmIdProcess]
ArmedForceRecommendationsL_truncated.GetFitArmIdProcess = function(curCheckItem)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    local fitArmIdList = Server.InventoryServer:GetMPFitArmIdListByItemId(curCheckItem.id)
    return fitArmIdList and fitArmIdList[1] or -1
  else
    local itemType
    if curCheckItem.itemSubType >= 10 then
      itemType = curCheckItem.itemMainType .. curCheckItem.itemSubType
    else
      itemType = curCheckItem.itemMainType .. "0" .. curCheckItem.itemSubType
    end
    if curCheckItem.itemSubType == ItemConfig.EWeaponItemType.Pistol then
      return 0
    else
      local armForceTable = Module.ArmedForce.Config.armForceTable
      if armForceTable and next(armForceTable) then
        for _, armInfo in pairs(armForceTable) do
          local weaponMainTypeList = string.split(armInfo.WeaponTypeList, ",")
          local weaponIdList = string.split(armInfo.WeaponList, ",")
          if weaponMainTypeList and table.contains(weaponMainTypeList, itemType) or weaponIdList and table.contains(weaponIdList, curCheckItem.id) then
            return armInfo.ArmedForceId
          end
        end
      end
    end
    logwarning("cant find fit arm id by weapon item id:", curCheckItem.id)
    return -1
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 243-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CheckSOLMainWeaponFitArm]
ArmedForceRecommendationsL_truncated.CheckSOLMainWeaponFitArm = function(curCheckItem, armId)
  do return true end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    return true
  end
  local armForceTable = Module.ArmedForce.Config.armForceTable
  local armInfo = armForceTable[tostring(armId)]
  if armInfo then
    local weaponMainTypeList = string.split(armInfo.WeaponTypeList, ",")
    local weaponIdList = string.split(armInfo.WeaponList, ",")
    table.insert(weaponMainTypeList, "1810")
    editordump(weaponMainTypeList)
    local itemType
    if curCheckItem.itemSubType >= 10 then
      itemType = curCheckItem.itemMainType .. curCheckItem.itemSubType
    else
      itemType = curCheckItem.itemMainType .. "0" .. curCheckItem.itemSubType
    end
    if weaponMainTypeList and table.contains(weaponMainTypeList, itemType) or weaponIdList and table.contains(weaponIdList, curCheckItem.id) then
      return true
    else
      loginfo("[ ArmedForce ]-------------枪支不符合兵种筛选条件", itemType)
      return false
    end
  else
    logerror("armForceTable isnt exist row of armId:", armId)
    return false
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 282-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleWeaponItemByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitSampleWeaponItemByLastItemParam = function(lastItemParam)
  local needItemNum = lastItemParam.item.num or 1
  logwarning("[ ArmedForce ]--------------------------上次入局配装--- ####槽位###:", lastItemParam.slotType, "武器名字:", lastItemParam.item.name, "期望数量:", needItemNum)
  local invFindPreciseItem, findAmbiguousItem = ArmedForceRecommendationsLogic.TryGetFitSampleWeaponItemFromInventoryByLastItemParam(lastItemParam)
  if invFindPreciseItem then
    logwarning("最终推荐的武器为：", invFindPreciseItem.name, "是否需要购买：", false, "来自于仓库精准匹配")
    return invFindPreciseItem, false
  elseif findAmbiguousItem then
    logwarning("最终推荐的相似武器为：", findAmbiguousItem.name, "是否需要购买：", false, "来自于仓库模糊匹配")
    return findAmbiguousItem, false
  else
    return nil, true
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 302-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleWeaponItem]
ArmedForceRecommendationsL_truncated.TryGetFitSampleWeaponItem = function(armOutfitParam)
  local fitItem
  local bNeedBuy = false
  local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local needItemNum = outfitInfo.ItemNum or 1
  local minRecycleValue = outfitInfo.MinPrice or 0
  local maxRecycleValue = outfitInfo.MaxPrice or math.huge
  logwarning("[ ArmedForce ]--------------------------####槽位###:", armOutfitParam.pos, "期望价格区间:", minRecycleValue, " ~ ", maxRecycleValue, "期望数量:", needItemNum)
  local invGunClassOrders = ArmedForceRecommendationsLogic.TryGetFitSampleWeaponItemFromInventory(armOutfitParam)
  local systemGunClassOrders, playerGunClassOrders = ArmedForceRecommendationsLogic.TryGetFitSampleWeaponItemFromAssmbly(armOutfitParam)
  local shopGunClassOrders = ArmedForceRecommendationsLogic.TryGetFitSampleWeaponItemFromShop(armOutfitParam)
  for _, gunClassOrder in pairs(ArmedForceRecommendationsLogic.EWeaponItemTypeSort) do
    local invPreciseItem = invGunClassOrders[gunClassOrder] and invGunClassOrders[gunClassOrder].preciseItems[1] or nil
    local playerPreciseItem = playerGunClassOrders[gunClassOrder] and playerGunClassOrders[gunClassOrder].preciseItems[1] or nil
    local playerAmbiguousItem = playerGunClassOrders[gunClassOrder] and playerGunClassOrders[gunClassOrder].ambiguousItems[1] or nil
    local systemPreciseItem = systemGunClassOrders[gunClassOrder] and systemGunClassOrders[gunClassOrder].preciseItems[1] or nil
    local systemAmbiguousItem = playerGunClassOrders[gunClassOrder] and playerGunClassOrders[gunClassOrder].ambiguousItems[1] or nil
    local shopPreciseItem = shopGunClassOrders[gunClassOrder] and shopGunClassOrders[gunClassOrder].preciseItems[1] or nil
    local shopAmbiguousItem = shopGunClassOrders[gunClassOrder] and shopGunClassOrders[gunClassOrder].ambiguousItems[1] or nil
    if invPreciseItem then
      logwarning("最终推荐的武器为：", invPreciseItem.item.name, "是否需要购买：", false, "来自于仓库精准匹配")
      return invPreciseItem.item, false
    elseif playerPreciseItem then
      logwarning("最终推荐的武器为：", playerPreciseItem.item.name, "是否需要购买：", true, "来自于自定义改枪台精准匹配")
      return playerPreciseItem.item, true
    elseif shopPreciseItem then
      logwarning("最终推荐的武器为：", shopPreciseItem.item.name, "是否需要购买：", true, "来自于商店精准匹配")
      return shopPreciseItem.item, true
    elseif systemPreciseItem then
      logwarning("最终推荐的武器为：", systemPreciseItem.item.name, "是否需要购买：", true, "来自于系统改枪台精准匹配")
      return systemPreciseItem.item, true
    elseif playerAmbiguousItem then
      logwarning("最终推荐的武器为：", playerAmbiguousItem.item.name, "是否需要购买：", true, "来自于自定义改枪台模糊匹配")
      return playerAmbiguousItem.item, true
    elseif shopAmbiguousItem then
      logwarning("最终推荐的武器为：", shopAmbiguousItem.item.name, "是否需要购买：", true, "来自于商店模糊匹配")
      return shopAmbiguousItem.item, true
    elseif systemAmbiguousItem then
      logwarning("最终推荐的武器为：", systemAmbiguousItem.item.name, "是否需要购买：", true, "来自于系统改枪台模糊匹配")
      return systemAmbiguousItem.item, true
    end
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 358-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleWeaponItemFromAssmbly]
ArmedForceRecommendationsL_truncated.TryGetFitSampleWeaponItemFromAssmbly = function(armOutfitParam)
  loginfo("[ ArmedForce ]-------------------TryGetFitSampleWeaponItemFromAssmbly")
  local pos = armOutfitParam.pos
  local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local minRecycleValue = outfitInfo.MinPrice or 0
  local maxRecycleValue = outfitInfo.MaxPrice or math.huge
  local needItemNum = 1
  local systemGunClassOrders = {}
  local playerGunClassOrders = {}
  local ambiguousDelta = math.huge
  local curItem
  return systemGunClassOrders, playerGunClassOrders
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 467-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CheckItemFitRuleHandler][number:107]
ArmedForceRecommendationsL_truncated.CheckItemFitRuleHandler = function(curItem, armOutfitParam)
  return true
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 470-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CheckItemFitRuleHandler][number:101]
ArmedForceRecommendationsL_truncated.CheckItemFitRuleHandler__L470_477 = function(curItem, armOutfitParam)
  local equipmentFeature = curItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature then
    return equipmentFeature:GetDurabilityPercent() >= HEAD_DURABILITY_MIN_VALUE
  else
    return false
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 478-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CheckItemFitRuleHandler][number:105]
ArmedForceRecommendationsL_truncated.CheckItemFitRuleHandler__L478_485 = function(curItem, armOutfitParam)
  local equipmentFeature = curItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature then
    return equipmentFeature:GetDurabilityPercent() >= BREAST_DURABILITY_MIN_VALUE
  else
    return false
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 486-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CheckItemFitRuleHandler][number:122]
ArmedForceRecommendationsL_truncated.CheckItemFitRuleHandler__L486_493 = function(curItem, armOutfitParam)
  local healthFeature = curItem:GetFeature(EFeatureType.Health)
  if healthFeature then
    return healthFeature:GetDurabilityPercent() >= BREAST_DURABILITY_MIN_VALUE
  else
    return true
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 497-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CheckItemFitRuleHandler][number:112]
ArmedForceRecommendationsL_truncated.CheckItemFitRuleHandler__L497_499 = function(curItem, armOutfitParam)
  return ArmedForceRecommendationsLogic._CheckSOLMainWeaponFitArm(curItem, armOutfitParam.armId)
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 506-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleItemByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitSampleItemByLastItemParam = function(lastItemParam)
  local fitItem
  local bNeedBuy = false
  local needItemNum = lastItemParam.item.num or 1
  logwarning("[ ArmedForce ]--------------------------上次入局配装--- ####槽位###:", lastItemParam.slotType, "道具名:", lastItemParam.item.name, "期望数量:", needItemNum)
  local invPreciseItem = ArmedForceRecommendationsLogic.TryGetFitSampleItemFromInventoryByLastItemParam(lastItemParam)
  loginfo("[ ArmedForce ]-------------仓库精准符合条件:", invPreciseItem)
  local shopPreciseItem = ArmedForceRecommendationsLogic.TryGetFitSampleItemFromShopByLastItemParam(lastItemParam)
  loginfo("[ ArmedForce ]-------------商店精准符合条件:", shopPreciseItem)
  if invPreciseItem == nil then
    if shopPreciseItem == nil then
      if invAmbiguousItem == nil then
        fitItem, bNeedBuy = shopAmbiguousItem, true
      else
        fitItem, bNeedBuy = invAmbiguousItem, false
      end
    else
      fitItem, bNeedBuy = shopPreciseItem, true
    end
  else
    fitItem, bNeedBuy = invPreciseItem, false
  end
  return fitItem, bNeedBuy
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 535-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleItem]
ArmedForceRecommendationsL_truncated.TryGetFitSampleItem = function(armOutfitParam)
  local fitItem
  local bNeedBuy = false
  local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local needItemNum = outfitInfo.ItemNum or 1
  local minRecycleValue = outfitInfo.MinPrice or 0
  local maxRecycleValue = outfitInfo.MaxPrice or math.huge
  logwarning("[ ArmedForce ]--------------------------####槽位###:", armOutfitParam.pos, "期望价格区间:", minRecycleValue, " ~ ", maxRecycleValue, "期望数量:", needItemNum)
  local invPreciseItem, invAmbiguousItem, invDelta = ArmedForceRecommendationsLogic.TryGetFitSampleItemFromInventory(armOutfitParam)
  loginfo("[ ArmedForce ]-------------仓库精准符合条件:", invPreciseItem and invPreciseItem.name, " 替补道具:", invAmbiguousItem and invAmbiguousItem, " 差价:", invDelta)
  local shopPreciseItem, shopAmbiguousItem, shopDelta = ArmedForceRecommendationsLogic.TryGetFitSampleItemFromShop(armOutfitParam)
  loginfo("[ ArmedForce ]-------------商店精准符合条件:", shopPreciseItem and shopPreciseItem.name, " 替补道具:", shopAmbiguousItem and shopAmbiguousItem.name, " 差价:", shopDelta)
  if invPreciseItem == nil then
    if shopPreciseItem == nil then
      fitItem, bNeedBuy = shopAmbiguousItem, true
    else
      fitItem, bNeedBuy = shopPreciseItem, true
    end
  else
    fitItem, bNeedBuy = invPreciseItem, false
  end
  return fitItem, bNeedBuy
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 568-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleItemFromInventoryByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitSampleItemFromInventoryByLastItemParam = function(lastItemParam)
  local pos = lastItemParam.slotType
  local needItemNum = lastItemParam.item.num or 1
  local targetItem = lastItemParam.item
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(pos)
  local targetGroup = ESlotGroup.Player
  local findPreciseItem
  local ambiguousDelta = math.huge
  local curItem
  if invGidList then
    for _, gid in ipairs(invGidList) do
      curItem = Server.InventoryServer:GetItemByGid(gid, targetGroup)
      if curItem and curItem.id == targetItem.id then
        findPreciseItem = curItem
        break
      end
    end
  else
    loginfo("[ ArmedForce ]-------------------invGidList is nil")
  end
  return findPreciseItem
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 595-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleItemFromInventory]
ArmedForceRecommendationsL_truncated.TryGetFitSampleItemFromInventory = function(armOutfitParam)
  local pos = armOutfitParam.pos
  local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local needItemNum = outfitInfo.ItemNum or 1
  local minRecycleValue = outfitInfo.MinPrice or 0
  local maxRecycleValue = outfitInfo.MaxPrice or math.huge
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(pos)
  local targetGroup = ESlotGroup.Player
  local findPreciseItem, findAmbiguousItem
  local ambiguousDelta = math.huge
  local curItem
  local bFitRule = true
  if invGidList then
    for _, gid in ipairs(invGidList) do
      curItem = Server.InventoryServer:GetItemByGid(gid, targetGroup)
      if curItem then
        if ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos] then
          bFitRule = ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos](curItem, armOutfitParam)
        end
        if bFitRule then
          findPreciseItem, findAmbiguousItem, ambiguousDelta = ArmedForceRecommendationsLogic._CalcToFindItems(curItem, findPreciseItem, findAmbiguousItem, ambiguousDelta, minRecycleValue, maxRecycleValue, needItemNum)
        elseif ItemHelperTool.IsMainWeaponSlotType(pos) then
          loginfo("[ ArmedForce ]-------------------当前curItem:", curItem.name, "不符合兵种武器筛选条件")
        else
          loginfo("[ ArmedForce ]-------------------当前curItem:", curItem.name, "不符合槽位规则")
        end
      end
    end
  else
    loginfo("[ ArmedForce ]-------------------invGidList is nil")
  end
  return findPreciseItem, findAmbiguousItem, ambiguousDelta
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 645-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitBulletInfo]
ArmedForceRecommendationsL_truncated.TryGetFitBulletInfo = function(outfitAmmoParam)
  local fitBulletInfo = {
    fitSampleItem = nil,
    needBuyNum = 0,
    move = {}
  }
  local ammoType = outfitAmmoParam.type
  local targetSlotType = outfitAmmoParam.slotType
  local level = outfitAmmoParam.level
  local needNum = outfitAmmoParam.num
  local otherSlotType = targetSlotType == ESlotType.BulletLeft and ESlotType.BulletRight or ESlotType.BulletLeft
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(ESlotType.BulletLeft)
  local curShopItems = Module.ArmedForce.Field:GetCachedShopItemsBySlotType(ESlotType.BulletLeft)
  local targetGroup = ESlotGroup.Player
  local otherInfo = Module.ArmedForce.Field:GetMapPos2FitSampleItem(otherSlotType)
  local otherBulletItemGids
  if otherInfo and not table.isempty(otherInfo.move) then
    otherBulletItemGids = otherInfo.move
  end
  local propInfo
  local bNeedBuy = false
  if invGidList then
    for _, gid in ipairs(invGidList) do
      local bMatch = false
      local curItem = Server.InventoryServer:GetItemByGid(gid, targetGroup)
      if curItem then
        if propInfo and propInfo.id == curItem.id then
          bMatch = true
        else
          local bulletFeature = curItem:GetFeature(EFeatureType.Bullet)
          if bulletFeature and bulletFeature.bulletType == ammoType and bulletFeature.penetrateLevel == level then
            bMatch = true
            propInfo = clone(curItem:GetRawPropInfo())
          end
        end
        if bMatch then
          if otherBulletItemGids then
            if otherBulletItemGids[curItem.gid] and otherBulletItemGids[curItem.gid] < curItem.num then
              local optNum = math.min(needNum, curItem.num - otherBulletItemGids[curItem.gid])
              needNum = needNum - optNum
              fitBulletInfo.move[curItem.gid] = optNum
            elseif not otherBulletItemGids[curItem.gid] then
              local optNum = math.min(needNum, curItem.num)
              needNum = needNum - optNum
              fitBulletInfo.move[curItem.gid] = optNum
            end
          else
            local optNum = math.min(needNum, curItem.num)
            needNum = needNum - optNum
            fitBulletInfo.move[curItem.gid] = optNum
          end
          if needNum <= 0 then
            break
          end
        end
      end
    end
  else
    loginfo("[ ArmedForce ]-------------------invGidList is nil")
  end
  if 0 < needNum then
    for _, shopItem in pairs(curShopItems) do
      if propInfo and propInfo.id == shopItem.item.id then
        local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needNum, nil, IGNORE_CURRENCY_COUNT)
        local sellNum = shopItem:GetOnSellNum()
        if bCanBuy and needNum <= sellNum then
          bNeedBuy = true
          fitBulletInfo.needBuyNum = needNum
          needNum = 0
          break
        end
        if bCanBuy and sellNum < needNum then
          bNeedBuy = true
          fitBulletInfo.needBuyNum = sellNum
          needNum = needNum - sellNum
        end
        break
      else
        local bulletFeature = shopItem.item:GetFeature(EFeatureType.Bullet)
        if bulletFeature and bulletFeature.bulletType == ammoType and bulletFeature.penetrateLevel == level then
          local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needNum, nil, IGNORE_CURRENCY_COUNT)
          local sellNum = shopItem:GetOnSellNum()
          if bCanBuy and needNum <= sellNum then
            propInfo = clone(shopItem.item:GetRawPropInfo())
            bNeedBuy = true
            fitBulletInfo.needBuyNum = needNum
            needNum = 0
            break
          end
          if bCanBuy and sellNum < needNum then
            bNeedBuy = true
            fitBulletInfo.needBuyNum = sellNum
            needNum = needNum - sellNum
          end
          break
        end
      end
    end
  end
  if propInfo then
    if 0 < needNum then
      propInfo.num = outfitAmmoParam.num - needNum
      logerror("[ArmedForceRecommendationsLogic] TryGetFitBulletInfo 存在未解锁子弹数量为：", needNum)
    else
      propInfo.num = outfitAmmoParam.num
    end
    fitBulletInfo.fitSampleItem = ItemBase:New(propInfo.id)
    fitBulletInfo.fitSampleItem:SetRawPropInfo(propInfo)
    fitBulletInfo.fitSampleItem.bNeedBuy = bNeedBuy
  end
  return fitBulletInfo
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 768-811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleWeaponItemFromInventoryByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitSampleWeaponItemFromInventoryByLastItemParam = function(lastItemParam)
  local pos = (lastItemParam.slotType == ESlotType.MainWeaponLeft or lastItemParam.slotType == ESlotType.MainWeaponRight) and ESlotType.MainWeaponLeft or lastItemParam.slotType
  local otherWeaponPos = lastItemParam.slotType == ESlotType.MainWeaponLeft and ESlotType.MainWeaponRight or ESlotType.MainWeaponLeft
  local needItemNum = lastItemParam.item.num or 1
  local targetItem = lastItemParam.item
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(pos)
  local targetGroup = ESlotGroup.Player
  local findPreciseItem, findAmbiguousItem
  local curAmbiguousSimilarity = 0
  local otherInfo = Module.ArmedForce.Field:GetMapPos2FitSampleItem(otherWeaponPos)
  local otherWeaponItemGid
  if otherInfo and otherInfo.fitSampleItem and not otherInfo.bNeedBuy then
    otherWeaponItemGid = otherInfo.fitSampleItem:GetRawPropInfo().gid
  end
  if invGidList then
    for _, gid in ipairs(invGidList) do
      if not otherWeaponItemGid or otherWeaponItemGid and otherWeaponItemGid ~= gid then
        local curItem = Server.InventoryServer:GetItemByGid(gid, targetGroup)
        if curItem and curItem.id == targetItem.id and ItemSortTool.IsTrueWeapon(curItem) then
          findPreciseItem, findAmbiguousItem, curAmbiguousSimilarity = ArmedForceRecommendationsLogic._CalcToFindSimilarityLastWeapon(curItem, targetItem, findPreciseItem, findAmbiguousItem, curAmbiguousSimilarity)
          if findPreciseItem then
            break
          end
        end
      end
    end
  else
    loginfo("[ ArmedForce ]-------------------invGidList is nil")
  end
  return findPreciseItem, findAmbiguousItem
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 814-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CalcToFindSimilarityLastWeapon]
ArmedForceRecommendationsL_truncated.CalcToFindSimilarityLastWeapon = function(curItem, targetItem, findPreciseItem, findAmbiguousItem, curAmbiguousSimilarity)
  local ambiguousSimilarity = 0
  local targetComponents = targetItem:GetRawPropInfo().components
  local targetComponentsNum = #targetComponents or 0
  local curItemComponents = curItem:GetRawPropInfo().components
  for _, curChild in ipairs(curItemComponents) do
    for _, targetChild in ipairs(targetComponents) do
      if curChild.slot == targetChild.slot and curChild.prop_data.id == targetChild.prop_data.id then
        ambiguousSimilarity = ambiguousSimilarity + 1
      end
    end
  end
  if findPreciseItem == nil and ambiguousSimilarity == targetComponentsNum then
    findPreciseItem = curItem
    curAmbiguousSimilarity = ambiguousSimilarity
  end
  if ambiguousSimilarity > curAmbiguousSimilarity then
    findAmbiguousItem = curItem
    curAmbiguousSimilarity = ambiguousSimilarity
  end
  return findPreciseItem, findAmbiguousItem, curAmbiguousSimilarity
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 842-897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleWeaponItemFromInventory]
ArmedForceRecommendationsL_truncated.TryGetFitSampleWeaponItemFromInventory = function(armOutfitParam)
  local pos = armOutfitParam.pos
  local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local needItemNum = outfitInfo.ItemNum or 1
  local minRecycleValue = outfitInfo.MinPrice or 0
  local maxRecycleValue = outfitInfo.MaxPrice or math.huge
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(pos)
  local targetGroup = ESlotGroup.Player
  local gunClassOrders = {}
  local bFitRule = true
  if invGidList then
    for _, gid in ipairs(invGidList) do
      local curItem = Server.InventoryServer:GetItemByGid(gid, targetGroup)
      if curItem then
        if ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos] then
          bFitRule = ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos](curItem, armOutfitParam)
        end
        if bFitRule and ItemSortTool.IsTrueWeapon(curItem) then
          local orderType = ItemSortTool.GetGunClassOrder(curItem)
          declare_if_nil(gunClassOrders, orderType, {})
          declare_if_nil(gunClassOrders[orderType], "preciseItems", {})
          declare_if_nil(gunClassOrders[orderType], "ambiguousItems", {})
          local singleDynamicGuidePrice, bPrecise = ArmedForceRecommendationsLogic._GetPriceToFindWeapons(curItem, minRecycleValue, maxRecycleValue)
          if bPrecise then
            table.insert(gunClassOrders[orderType].preciseItems, {item = curItem, singleDynamicGuidePrice = singleDynamicGuidePrice})
          else
            table.insert(gunClassOrders[orderType].ambiguousItems, {item = curItem, singleDynamicGuidePrice = singleDynamicGuidePrice})
          end
          loginfo("[ ArmedForce ] 比价-------------------当前WeaponcurItem:", curItem.name, "价格：", singleDynamicGuidePrice, "类型：", orderType, "是否精确：", bPrecise)
        end
      end
    end
  else
    loginfo("[ ArmedForce ]-------------------invGidList is nil")
  end
  if not table.isempty(gunClassOrders) then
    for order, guns in pairs(gunClassOrders) do
      table.sort(guns.preciseItems, function(a, b)
        return a.singleDynamicGuidePrice > b.singleDynamicGuidePrice
      end)
      table.sort(guns.ambiguousItems, function(a, b)
        return a.singleDynamicGuidePrice > b.singleDynamicGuidePrice
      end)
    end
  end
  return gunClassOrders
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 900-923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleItemFromShopByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitSampleItemFromShopByLastItemParam = function(lastItemParam)
  local pos = lastItemParam.slotType
  local needItemNum = lastItemParam.item.num or 1
  local targetItem = lastItemParam.item
  local curShopItems = Module.ArmedForce.Field:GetCachedShopItemsBySlotType(pos)
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(pos, targetGroup)
  local findPreciseItem
  for _, shopItem in pairs(curShopItems) do
    if shopItem.item.id == targetItem.id and targetSlot:CheckItemFitSlot(shopItem.item) then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needItemNum, nil, IGNORE_CURRENCY_COUNT)
      local sellNum = shopItem:GetOnSellNum()
      if bCanBuy and needItemNum <= sellNum then
        local curItem = shopItem:GetSampleItem(needItemNum)
        findPreciseItem = curItem
        break
      end
    end
  end
  return findPreciseItem
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 926-969.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleItemFromShop]
ArmedForceRecommendationsL_truncated.TryGetFitSampleItemFromShop = function(armOutfitParam)
  local pos = armOutfitParam.pos
  local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local needItemNum = outfitInfo.ItemNum or 1
  local minRecycleValue = outfitInfo.MinPrice or 0
  local maxRecycleValue = outfitInfo.MaxPrice or math.huge
  local curShopItems = Module.ArmedForce.Field:GetCachedShopItemsBySlotType(pos)
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(pos, targetGroup)
  local findPreciseItem, findAmbiguousItem
  local ambiguousDelta = math.huge
  for _, shopItem in pairs(curShopItems) do
    if targetSlot:CheckItemFitSlot(shopItem.item) then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needItemNum, nil, IGNORE_CURRENCY_COUNT)
      local sellNum = shopItem:GetOnSellNum()
      if bCanBuy and needItemNum <= sellNum then
        local curItem = shopItem:GetSampleItem(needItemNum)
        if curItem then
          local bFitRule = true
          if ItemHelperTool.IsMainWeaponSlotType(pos) and ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos] then
            bFitRule = ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos](curItem, armOutfitParam)
          end
          if bFitRule then
            findPreciseItem, findAmbiguousItem, ambiguousDelta = ArmedForceRecommendationsLogic._CalcToFindItems(curItem, findPreciseItem, findAmbiguousItem, ambiguousDelta, minRecycleValue, maxRecycleValue, needItemNum)
          else
          end
        end
      end
    end
  end
  return findPreciseItem, findAmbiguousItem, ambiguousDelta
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 972-1002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleWeaponItemFromShopByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitSampleWeaponItemFromShopByLastItemParam = function(lastItemParam)
  local pos = lastItemParam.slotType
  local needItemNum = lastItemParam.item.num or 1
  local targetItem = lastItemParam.item
  local curShopItems = Module.ArmedForce.Field:GetCachedShopItemsBySlotType(pos)
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(pos, targetGroup)
  local findPreciseItem
  for _, shopItem in pairs(curShopItems) do
    if targetSlot:CheckItemFitSlot(shopItem.item) then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needItemNum, nil, IGNORE_CURRENCY_COUNT)
      local sellNum = shopItem:GetOnSellNum()
      if bCanBuy and needItemNum <= sellNum then
        local curItem = shopItem:GetSampleItem(needItemNum)
        if curItem and curItem.id == targetItem.id and ItemSortTool.IsTrueWeapon(curItem) then
          findPreciseItem = curItem
          break
        else
        end
      end
    end
  end
  return findPreciseItem
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1005-1066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitSampleWeaponItemFromShop]
ArmedForceRecommendationsL_truncated.TryGetFitSampleWeaponItemFromShop = function(armOutfitParam)
  local pos = armOutfitParam.pos
  local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local needItemNum = outfitInfo.ItemNum or 1
  local minRecycleValue = outfitInfo.MinPrice or 0
  local maxRecycleValue = outfitInfo.MaxPrice or math.huge
  local curShopItems = Module.ArmedForce.Field:GetCachedShopItemsBySlotType(pos)
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(pos, targetGroup)
  local gunClassOrders = {}
  for _, shopItem in pairs(curShopItems) do
    if targetSlot:CheckItemFitSlot(shopItem.item) then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needItemNum, nil, IGNORE_CURRENCY_COUNT)
      local sellNum = shopItem:GetOnSellNum()
      if bCanBuy and needItemNum <= sellNum then
        local curItem = shopItem:GetSampleItem(needItemNum)
        if curItem then
          local bFitRule = true
          if ItemHelperTool.IsMainWeaponSlotType(pos) and ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos] then
            bFitRule = ArmedForceRecommendationsLogic.CheckItemFitRuleHandler[pos](curItem, armOutfitParam)
          end
          if bFitRule and ItemSortTool.IsTrueWeapon(curItem) then
            local orderType = ItemSortTool.GetGunClassOrder(curItem)
            declare_if_nil(gunClassOrders, orderType, {})
            declare_if_nil(gunClassOrders[orderType], "preciseItems", {})
            declare_if_nil(gunClassOrders[orderType], "ambiguousItems", {})
            local singleDynamicGuidePrice, bPrecise = ArmedForceRecommendationsLogic._GetPriceToFindWeapons(curItem, minRecycleValue, maxRecycleValue)
            if bPrecise then
              table.insert(gunClassOrders[orderType].preciseItems, {item = curItem, singleDynamicGuidePrice = singleDynamicGuidePrice})
            else
              table.insert(gunClassOrders[orderType].ambiguousItems, {item = curItem, singleDynamicGuidePrice = singleDynamicGuidePrice})
            end
            loginfo("[ ArmedForce ]-------------------当前Weapon商店curItem:", curItem.name, "价格：", priceSpread, "类型：", orderType, "是否精确：", bPrecise)
          else
          end
        end
      end
    end
  end
  if not table.isempty(gunClassOrders) then
    for order, guns in pairs(gunClassOrders) do
      table.sort(guns.preciseItems, function(a, b)
        return a.singleDynamicGuidePrice > b.singleDynamicGuidePrice
      end)
      table.sort(guns.ambiguousItems, function(a, b)
        return a.singleDynamicGuidePrice > b.singleDynamicGuidePrice
      end)
    end
  end
  return gunClassOrders
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1068-1086.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitItemsByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitItemsByLastItemParam = function(lastItemParam)
  local invFitDrugItems = {}
  local shopFitDrugItem
  local needItemNum = lastItemParam.needNum or 1
  logwarning("[ ArmedForce ]--------------------------####上次配装推荐 背包空间里的id###:", lastItemParam.id, "期望数量:", needItemNum)
  local invDrugItems, needBuyNum = ArmedForceRecommendationsLogic.TryGetFitItemFromInventoryByLastItemParam(lastItemParam)
  if 0 < #invDrugItems then
    invFitDrugItems = invDrugItems
    loginfo("[ ArmedForce ]-------------仓库推荐背包空间里符合条件:", invDrugItems[1].itemData.name, "需要购买：", needItemNum - needBuyNum)
  end
  if 0 < needBuyNum then
    shopFitDrugItem = ArmedForceRecommendationsLogic.TryGetFitItemFromShopByLastItemParam(lastItemParam.id, needBuyNum, invDrugItems)
  end
  return invFitDrugItems, shopFitDrugItem
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1088-1108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitDrugItems]
ArmedForceRecommendationsL_truncated.TryGetFitDrugItems = function(drugOutfitInfo)
  local invFitDrugItems = {}
  local shopFitDrugItem
  local needItemNum = drugOutfitInfo.ItemNum or 1
  local minRecycleValue = drugOutfitInfo.MinPrice or 0
  local maxRecycleValue = drugOutfitInfo.MaxPrice or math.huge
  logwarning("[ ArmedForce ]--------------------------####药品类型###:", drugOutfitInfo.MedicineType, "期望价格区间:", minRecycleValue, " ~ ", maxRecycleValue, "期望数量:", needItemNum)
  local invDrugItems, needBuyNum = ArmedForceRecommendationsLogic.TryGetFitDrugItemFromInventory(drugOutfitInfo)
  if 0 < #invDrugItems then
    invFitDrugItems = invDrugItems
    loginfo("[ ArmedForce ]-------------仓库药品推荐符合条件:", invDrugItems[1].itemData.name, "需要购买个：", needItemNum - needBuyNum)
  end
  if 0 < needBuyNum then
    shopFitDrugItem = ArmedForceRecommendationsLogic.TryGetFitDrugItemFromShop(drugOutfitInfo, needBuyNum, invDrugItems)
  end
  return invFitDrugItems, shopFitDrugItem
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1112-1184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitItemFromInventoryByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitItemFromInventoryByLastItemParam = function(lastItemParam)
  local itemList = {}
  local resultInvList = {}
  local needItemNum = lastItemParam.needNum or 1
  local invList = Module.ArmedForce.Field:GetMapItemId2List()
  if invList then
    if invList[lastItemParam.id] then
      itemList = invList[lastItemParam.id]
    end
  else
    loginfo("[ ArmedForce ]-------------------DrugItemFromInventory is nil")
  end
  local otherBulletItemGids = {}
  if not table.isempty(itemList) then
    table.sort(itemList, function(a, b)
      return a.num > b.num
    end)
    local fitNumItem
    local mainType = ItemHelperTool.GetMainTypeById(lastItemParam.id)
    if mainType == EItemType.Bullet then
      local bulletTypeList = {
        ESlotType.BulletLeft,
        ESlotType.BulletRight
      }
      for _, slotType in ipairs(bulletTypeList) do
        local otherInfo = Module.ArmedForce.Field:GetMapPos2FitSampleItem(slotType)
        if otherInfo and not table.isempty(otherInfo.move) then
          for gid, num in pairs(otherInfo.move) do
            declare_if_nil(otherBulletItemGids, gid, 0)
            otherBulletItemGids[gid] = otherBulletItemGids[gid] + num
          end
        end
      end
      fitNumItem = table.find(itemList, function(v, _)
        return v.num == needItemNum and not otherBulletItemGids[v.gid]
      end)
    elseif mainType == EItemType.Medicine then
      fitNumItem = table.find(itemList, function(v, _)
        return v.num == needItemNum
      end)
    end
    if fitNumItem then
      needItemNum = 0
      table.insert(resultInvList, {
        itemData = fitNumItem,
        num = fitNumItem.num
      })
    else
      for _, item in ipairs(itemList) do
        if needItemNum <= 0 then
          break
        end
        if not table.isempty(otherBulletItemGids) then
          if otherBulletItemGids[item.gid] and otherBulletItemGids[item.gid] < item.num then
            local optNum = math.min(needItemNum, item.num - otherBulletItemGids[item.gid])
            needItemNum = needItemNum - optNum
            table.insert(resultInvList, {itemData = item, num = optNum})
          elseif not otherBulletItemGids[item.gid] then
            local optNum = math.min(needItemNum, item.num)
            needItemNum = needItemNum - optNum
            table.insert(resultInvList, {itemData = item, num = optNum})
          end
        else
          local optNum = math.min(needItemNum, item.num)
          needItemNum = needItemNum - optNum
          table.insert(resultInvList, {itemData = item, num = optNum})
        end
      end
    end
  end
  local needBuyNum = needItemNum
  return resultInvList, needBuyNum
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1188-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitDrugItemFromInventory]
ArmedForceRecommendationsL_truncated.TryGetFitDrugItemFromInventory = function(drugOutfitInfo)
  local tagDrugItemList = {}
  local resultInvList = {}
  local pos = 0
  local needItemNum = drugOutfitInfo.ItemNum or 1
  local minRecycleValue = drugOutfitInfo.MinPrice or 0
  local maxRecycleValue = drugOutfitInfo.MaxPrice or math.huge
  local invDrugList = Module.ArmedForce.Field:GetMapItemId2List()
  if invDrugList then
    for _, drugItems in pairs(invDrugList) do
      for _, curItem in ipairs(drugItems) do
        if curItem then
          local bTagFalg = true
          local healthFeature = curItem:GetFeature(EFeatureType.Health)
          if healthFeature then
            if drugOutfitInfo.MedicineType then
              local medicineType = healthFeature.medicineType
              if medicineType ~= drugOutfitInfo.MedicineType then
                bTagFalg = false
              end
            end
            if bTagFalg and ArmedForceRecommendationsLogic._CheckDrugItemPrice(curItem, minRecycleValue, maxRecycleValue) then
              loginfo("[ ArmedForce ]-------------------当前curItem:", curItem.name, bTagFalg, "药品类型适合!!!")
              table.insert(tagDrugItemList, curItem)
            else
              local singleDynamicGuidePrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(curItem)
              loginfo("[ ArmedForce ]-------------------当前curItem:", curItem.name, "药品类型不适合", bTagFalg, drugOutfitInfo.MedicineType, curItem:GetFeature(EFeatureType.Health).medicineType, "价格", singleDynamicGuidePrice)
            end
          end
        end
      end
    end
  else
    loginfo("[ ArmedForce ]-------------------DrugItemFromInventory is nil")
  end
  if not table.isempty(tagDrugItemList) then
    table.sort(tagDrugItemList, function(a, b)
      return a:GetSingleSellPrice() > b:GetSingleSellPrice()
    end)
    local fitNumDrugItem = table.find(tagDrugItemList, function(v, _)
      return v.num == needItemNum
    end)
    if fitNumDrugItem then
      needItemNum = 0
      table.insert(resultInvList, {
        itemData = fitNumDrugItem,
        num = fitNumDrugItem.num
      })
    else
      for _, item in ipairs(tagDrugItemList) do
        if needItemNum <= 0 then
          break
        end
        local optNum = math.min(needItemNum, item.num)
        needItemNum = needItemNum - optNum
        table.insert(resultInvList, {itemData = item, num = optNum})
      end
    end
  end
  local needBuyNum = needItemNum
  return resultInvList, needBuyNum
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1252-1255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CheckDrugItemPrice]
ArmedForceRecommendationsL_truncated.CheckDrugItemPrice = function(curItem, minRecycleValue, maxRecycleValue)
  local singleDynamicGuidePrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(curItem)
  return minRecycleValue <= singleDynamicGuidePrice and maxRecycleValue >= singleDynamicGuidePrice
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1258-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitItemFromShopByLastItemParam]
ArmedForceRecommendationsL_truncated.TryGetFitItemFromShopByLastItemParam = function(id, needBuyNum, invDrugItems)
  local findPreciseItem
  local tagDrugShopItemList = {}
  local invDrugItem = invDrugItems[1] and invDrugItems[1].itemData or nil
  local slotType
  local mainType = ItemHelperTool.GetMainTypeById(id)
  local otherBulletItemIds = {}
  if mainType == EItemType.Bullet then
    slotType = ESlotType.BulletLeft
    local bulletTypeList = {
      ESlotType.BulletLeft,
      ESlotType.BulletRight
    }
    for _, slotType1 in ipairs(bulletTypeList) do
      local otherInfo = Module.ArmedForce.Field:GetMapPos2FitSampleItem(slotType1)
      if otherInfo and otherInfo.needBuyNum > 0 then
        declare_if_nil(otherBulletItemIds, otherInfo.fitSampleItem.id, 0)
        otherBulletItemIds[otherInfo.fitSampleItem.id] = otherBulletItemIds[otherInfo.fitSampleItem.id] + otherInfo.needBuyNum
      end
    end
  else
    slotType = ESlotType.Medicine
  end
  local curShopItems = Module.ArmedForce.Field:GetCachedShopItemsBySlotType(slotType)
  if invDrugItem then
    local findShopItem = table.find(curShopItems, function(shopItem, _)
      return invDrugItem.id == shopItem.item.id
    end)
    if findShopItem then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(findShopItem, needBuyNum, nil, IGNORE_CURRENCY_COUNT)
      local otherBulletBuyNum = otherBulletItemIds[invDrugItem.id] or 0
      local sellNum = findShopItem:GetOnSellNum() - otherBulletBuyNum
      if bCanBuy and needBuyNum <= sellNum then
        findPreciseItem = findShopItem:GetSampleItem(needBuyNum)
        loginfo("[ ArmedForce ]-------------------当前对比[商店]curItem:", findPreciseItem.name, "curItem.num", findPreciseItem.num)
        return findPreciseItem
      elseif bCanBuy and needBuyNum > sellNum then
        findPreciseItem = findShopItem:GetSampleItem(sellNum)
        loginfo("[ ArmedForce ]-------------------当前对比[商店]在售数量不够curItem:", findPreciseItem.name, "curItem.num", findPreciseItem.num)
        return findPreciseItem
      end
    else
      logerror("[ ArmedForce ]-------------------上次配装的道具找不到直购商品", invDrugItem.name, "needBuyNum", needBuyNum)
    end
  end
  if slotType == ESlotType.Medicine then
    local drugSlotConfig = SlotConfig:NewIns(ESlotType.None)
    drugSlotConfig:AddSingle(14, nil, false)
    for _, shopItem in pairs(curShopItems) do
      if id == shopItem.item.id and drugSlotConfig:CheckItemFit(shopItem.item.id) then
        local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needBuyNum, nil, IGNORE_CURRENCY_COUNT)
        local sellNum = shopItem:GetOnSellNum()
        if bCanBuy and needBuyNum <= sellNum then
          local curItem = shopItem:GetSampleItem(needBuyNum)
          if curItem then
            return curItem
          end
        end
      end
    end
  elseif slotType == ESlotType.BulletLeft then
    for _, shopItem in pairs(curShopItems) do
      if id == shopItem.item.id then
        local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needBuyNum, nil, IGNORE_CURRENCY_COUNT)
        local otherBulletBuyNum = otherBulletItemIds[id] or 0
        local sellNum = shopItem:GetOnSellNum() - otherBulletBuyNum
        if bCanBuy and needBuyNum <= sellNum then
          local curItem = shopItem:GetSampleItem(needBuyNum)
          if curItem then
            return curItem
          end
        elseif bCanBuy and needBuyNum > sellNum then
          local curItem = shopItem:GetSampleItem(sellNum)
          if curItem then
            return curItem
          end
        end
      end
    end
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1353-1421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitDrugItemFromShop]
ArmedForceRecommendationsL_truncated.TryGetFitDrugItemFromShop = function(drugOutfitInfo, needBuyNum, invDrugItems)
  local findPreciseItem
  local tagDrugShopItemList = {}
  local invDrugItem = invDrugItems[1] and invDrugItems[1].itemData or nil
  local needItemNum = drugOutfitInfo.ItemNum or 1
  local minRecycleValue = drugOutfitInfo.MinPrice or 0
  local maxRecycleValue = drugOutfitInfo.MaxPrice or math.huge
  local curShopItems = Module.ArmedForce.Field:GetCachedShopItemsBySlotType(ESlotType.Medicine)
  table.sort(curShopItems, function(a, b)
    return a.item:GetSingleSellPrice() > b.item:GetSingleSellPrice()
  end)
  if invDrugItem then
    local findShopItem = table.find(curShopItems, function(shopItem, _)
      return invDrugItem.id == shopItem.item.id
    end)
    if findShopItem then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(findShopItem, needBuyNum, nil, IGNORE_CURRENCY_COUNT)
      local sellNum = findShopItem:GetOnSellNum()
      if bCanBuy and needBuyNum <= sellNum then
        findPreciseItem = findShopItem:GetSampleItem(needBuyNum)
        loginfo("[ ArmedForce ]-------------------当前对比[商店]curItem:", findPreciseItem.name, "curItem.num", findPreciseItem.num)
        return findPreciseItem
      end
    end
  end
  local drugSlotConfig = SlotConfig:NewIns(ESlotType.None)
  drugSlotConfig:AddSingle(14, nil, false)
  for _, shopItem in pairs(curShopItems) do
    if drugSlotConfig:CheckItemFit(shopItem.item.id) then
      local bCanBuy = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, needBuyNum, nil, IGNORE_CURRENCY_COUNT)
      local sellNum = shopItem:GetOnSellNum()
      if bCanBuy and needBuyNum <= sellNum then
        local curItem = shopItem:GetSampleItem(needBuyNum)
        if curItem then
          local bTagFalg = true
          if drugOutfitInfo.MedicineType then
            local medicineType = curItem:GetFeature(EFeatureType.Health).medicineType
            if medicineType ~= drugOutfitInfo.MedicineType then
              bTagFalg = false
            end
          end
          if bTagFalg and ArmedForceRecommendationsLogic._CheckDrugItemPrice(curItem, minRecycleValue, maxRecycleValue) then
            loginfo("[ ArmedForce ]-------------------当前[商店]curItem:", curItem.name, bTagFalg, "药品类型适合!!!")
            table.insert(tagDrugShopItemList, curItem)
          else
            local singleDynamicGuidePrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(curItem)
            loginfo("[ ArmedForce ]-------------------当前[商店]curItem:", curItem.name, "药品类型不适合", bTagFalg, drugOutfitInfo.MedicineType, curItem:GetFeature(EFeatureType.Health).medicineType, "价格", singleDynamicGuidePrice)
          end
        end
      end
    end
  end
  if not table.isempty(tagDrugShopItemList) then
    table.sort(tagDrugShopItemList, function(a, b)
      return a:GetSingleSellPrice() > b:GetSingleSellPrice()
    end)
    findPreciseItem = tagDrugShopItemList[1]
    if findPreciseItem then
      return findPreciseItem
    end
  else
    loginfo("[ ArmedForce ]-------------------tDrugItemFromShop is nil")
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1423-1449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CalcToFindItems]
ArmedForceRecommendationsL_truncated.CalcToFindItems = function(curItem, findPreciseItem, findAmbiguousItem, ambiguousDelta, minRecycleValue, maxRecycleValue, needItemNum)
  local bPrecise = false
  local singleDynamicGuidePrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(curItem)
  if findPreciseItem == nil then
    if minRecycleValue <= singleDynamicGuidePrice and maxRecycleValue >= singleDynamicGuidePrice and curItem.num == needItemNum then
      findPreciseItem = curItem
      bPrecise = true
    end
  else
    local curFindPreciseItem = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(findPreciseItem)
    if minRecycleValue <= singleDynamicGuidePrice and maxRecycleValue >= singleDynamicGuidePrice and curItem.num == needItemNum then
      if singleDynamicGuidePrice > curFindPreciseItem then
        findPreciseItem = curItem
      end
      bPrecise = true
    end
  end
  local curDelta = math.min(math.abs(singleDynamicGuidePrice - minRecycleValue), math.abs(singleDynamicGuidePrice - maxRecycleValue))
  if ambiguousDelta > curDelta and curItem.num == needItemNum then
    findAmbiguousItem = curItem
    ambiguousDelta = curDelta
  end
  loginfo("[ ArmedForce ] 比价-------------------curItem.name:", curItem.name, "singleDynamicGuidePrice", singleDynamicGuidePrice, "curItem.num", curItem.num, "curDelta", curDelta, "bPrecise", bPrecise)
  return findPreciseItem, findAmbiguousItem, ambiguousDelta
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1452-1458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_GetPriceToFindWeapons]
ArmedForceRecommendationsL_truncated.GetPriceToFindWeapons = function(curItem, minRecycleValue, maxRecycleValue)
  local singleDynamicGuidePrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(curItem)
  local midValue = (maxRecycleValue + minRecycleValue) / 2
  local bPrecise = minRecycleValue <= singleDynamicGuidePrice and maxRecycleValue >= singleDynamicGuidePrice
  return singleDynamicGuidePrice, bPrecise
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1463-1483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CheckArmOutfitParamValid]
ArmedForceRecommendationsL_truncated.CheckArmOutfitParamValid = function(armOutfitParam)
  if ArmedForceRecommendationsLogic._CheckArmIdValid(armOutfitParam.armId) then
    if armOutfitParam.pos and ItemHelperTool.IsEquipmentSlotType(armOutfitParam.pos) then
      if armOutfitParam.planLevel and table.contains(Module.ArmedForce.Config.EPlanLevel, armOutfitParam.planLevel) then
        local outfitInfo = Module.ArmedForce.Field:GetOutfitInfoByArmOutfitParam(armOutfitParam)
        if outfitInfo then
          return true
        else
          logwarning("不存在兵种为:", armOutfitParam.armId, "的相应价格风格:", armOutfitParam.planLevel, "的配置,槽位:", armOutfitParam.pos, "无推荐")
          return false
        end
      else
        logerror("planLevel参数错误:", armOutfitParam.planLevel, debug.traceback())
        return false
      end
    else
      logerror("装备Pos参数错误:", armOutfitParam.pos, debug.traceback())
      return false
    end
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1485-1497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CheckArmAbilityParamValid]
ArmedForceRecommendationsL_truncated.CheckArmAbilityParamValid = function(heroAbilityParam)
  if heroAbilityParam.heroId then
    if heroAbilityParam.gamemode and table.contains(EGameMainMode, heroAbilityParam.gamemode) then
      return true
    else
      logerror("GameMode参数错误:", heroAbilityParam.gamemode, debug.traceback())
      return false
    end
  else
    logerror("HeroId参数错误:", heroAbilityParam.heroId, debug.traceback())
    return false
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1499-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CheckAbilityIdValid]
ArmedForceRecommendationsL_truncated.CheckAbilityIdValid = function(abilityId)
  local armAbilityTable = Module.ArmedForce.Config.armAbilityTable
  if abilityId and armAbilityTable[tostring(abilityId)] then
    return true
  else
    logerror("兵种AbilityId参数错误:", abilityId, debug.traceback())
    return false
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1509-1516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_CheckArmIdValid]
ArmedForceRecommendationsL_truncated.CheckArmIdValid = function(armId)
  if armId and table.contains(EArmedForceId, armId) then
    return true
  else
    logerror("兵种Id参数错误:", armId, debug.traceback())
    return false
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1525-1540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitPresetDataProcess]
ArmedForceRecommendationsL_truncated.TryGetFitPresetDataProcess = function(planLevel, slotType)
  local fitPresetData
  if slotType then
    if ItemHelperTool.IsBulletSlotType(slotType) then
      local weaponSlotType = slotType == ESlotType.BulletLeft and ESlotType.MainWeaponLeft or ESlotType.MainWeaponRight
      local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(weaponSlotType)
      if presetData and presetData.weaponData and presetData.weaponData.propInfo then
        local type = ItemHelperTool.GetSubTypeById(presetData.weaponData.propInfo.id)
        fitPresetData = ArmedForceRecommendationsLogic.GetFitEquipPresetData("Bullet", planLevel, slotType, type)
      end
    else
      fitPresetData = ArmedForceRecommendationsLogic.GetFitEquipPresetData("Equipment", planLevel, slotType)
    end
  end
  return fitPresetData
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1545-1559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetBagSpaceContainerFitPresetDataProcess]
ArmedForceRecommendationsL_truncated.TryGetBagSpaceContainerFitPresetDataProcess = function(planLevel)
  local fitPresetDatas = {}
  if planLevel then
    local assemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey("Drug", tostring(planLevel))
    if assemblyPresetInfo then
      for _, presetInfo in ipairs(assemblyPresetInfo) do
        local fitPresetData = ArmedForceRecommendationsLogic.TryGetFitEquipPresetData(presetInfo)
        if fitPresetData then
          table.insert(fitPresetDatas, fitPresetData)
        end
      end
    end
  end
  return fitPresetDatas
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1567-1577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:GetFitEquipPresetData]
ArmedForceRecommendationsL_truncated.GetFitEquipPresetData = function(type, planLevel, slotType, subType)
  local fitPresetData
  local assemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey(type, string.format("%s_%s", slotType, planLevel))
  if assemblyPresetInfo then
    if subType then
      assemblyPresetInfo.subType = subType
    end
    fitPresetData = ArmedForceRecommendationsLogic.TryGetFitEquipPresetData(assemblyPresetInfo)
  end
  return fitPresetData
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1580-1642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitEquipPresetData]
ArmedForceRecommendationsL_truncated.TryGetFitEquipPresetData = function(assemblyPresetInfo)
  local pos = assemblyPresetInfo.Position
  local itemId = assemblyPresetInfo.ItemId
  local itemQuality = assemblyPresetInfo.ItemQuality
  local itemLevel = assemblyPresetInfo.Level
  local needItemNum = assemblyPresetInfo.ItemNum or 1
  local subType = assemblyPresetInfo.subType
  local fitPresetData = {
    invPresetItems = {},
    invNum = 0,
    goods = nil,
    needBuyNum = 0,
    needNum = needItemNum,
    weaponData = ItemHelperTool.IsMainWeaponSlotType(pos) and {
      propInfo = nil,
      bCanBuyAll = true,
      goodsList = {}
    } or nil
  }
  logwarning("[ArmedForceRecommendationsLogic] 推荐--------------------------####槽位###:", pos, " |道具id:", itemId, " |道具品阶:", itemQuality, " |道具等级:", itemLevel, " |道具所需数量:", needItemNum, " |所需子类型:", subType)
  if ItemHelperTool.IsMainWeaponSlotType(pos) then
    ArmedForceRecommendationsLogic.GenPresetWeaponData(fitPresetData.weaponData, assemblyPresetInfo, nil)
    if fitPresetData.weaponData.propInfo and fitPresetData.weaponData.bCanBuyAll then
      local itemName = ItemConfigTool.GetItemName(fitPresetData.weaponData.propInfo.id)
      loginfo("[ArmedForceRecommendationsLogic] 推荐 #武器#-------------", " |道具名:", itemName, " |道具id:", fitPresetData.weaponData.propInfo.id, " |道具仓库Gid:", fitPresetData.weaponData.propInfo.InventoryGid, " |是否能全买:", fitPresetData.weaponData.bCanBuyAll)
      if not table.isempty(fitPresetData.weaponData.goodsList) then
        for index, goods in ipairs(fitPresetData.weaponData.goodsList) do
          local goodsName = ItemConfigTool.GetItemName(goods:GetItemId())
          loginfo("[ArmedForceRecommendationsLogic] 推荐 #武器需要购买配件#-------------", " |道具id:", goods:GetItemId(), " |道具名:", goodsName, " |道具数量:", 1)
        end
      end
    end
  else
    local invPresetItemGids, needBuyNum = ArmedForceRecommendationsLogic.TryGetFitPresetItemsFromInventory(assemblyPresetInfo)
    loginfo("[ArmedForceRecommendationsLogic] 推荐-------------还需要购买数量:", needBuyNum)
    if not table.isempty(invPresetItemGids) then
      fitPresetData.invPresetItems = invPresetItemGids
      for _, invPresetItemGid in pairs(invPresetItemGids) do
        fitPresetData.invNum = fitPresetData.invNum + invPresetItemGid.num
        loginfo("[ArmedForceRecommendationsLogic] 推荐-------------仓库精准符合条件:", " |道具gid:", invPresetItemGid.gid, " |道具数量:", invPresetItemGid.num)
      end
    else
      loginfo("[ArmedForceRecommendationsLogic] 推荐-------------没找到仓库精准符合条件的道具！！！")
    end
    if 0 < needBuyNum then
      fitPresetData.goods, needBuyNum = ArmedForceRecommendationsLogic.TryGetFitPresetItemsFromGoods(assemblyPresetInfo, needBuyNum)
      fitPresetData.needBuyNum = needBuyNum
      if fitPresetData.goods then
        local item = fitPresetData.goods:GetItem()
        loginfo("[ArmedForceRecommendationsLogic] 推荐----￥￥￥------商品精准符合条件:", " |道具id:", item.id, " |道具名字:", item.name, " |道具数量:", needBuyNum, " |道具MinPrice:", fitPresetData.goods:GetMinPrice())
      else
        loginfo("[ArmedForceRecommendationsLogic] 推荐----￥￥￥------没找到商品精准符合条件的道具！！！")
      end
    end
  end
  return fitPresetData
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1648-1772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitPresetItemsFromInventory]
ArmedForceRecommendationsL_truncated.TryGetFitPresetItemsFromInventory = function(assemblyPresetInfo)
  local invPresetItemGids = {}
  local pos = assemblyPresetInfo.Position
  local itemId = assemblyPresetInfo.ItemId
  local itemQuality = assemblyPresetInfo.ItemQuality
  local itemLevel = assemblyPresetInfo.Level
  local needItemNum = assemblyPresetInfo.ItemNum or 1
  local subType = assemblyPresetInfo.subType
  local needBuyNum = needItemNum
  if itemQuality and itemQuality ~= 0 then
    local invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(pos, "Quality")[itemQuality]
    if invItems then
      if itemId and itemId ~= 0 then
        table.sort(invItems, function(itemA, itemB)
          if itemA.id == itemId and itemA.id == itemB.id then
            local singleDynamicGuidePriceA = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(itemA)
            local singleDynamicGuidePriceB = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(itemB)
            return singleDynamicGuidePriceA > singleDynamicGuidePriceB
          else
            return itemA.id < itemB.id
          end
        end)
      end
      for _, item in ipairs(invItems) do
        if ArmedForceRecommendationsLogic.CheckItemConditions(item, pos) and 0 < needBuyNum then
          local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
          local remainNum = item.num - usedNum
          if 0 < remainNum then
            local optNum = math.min(needBuyNum, remainNum)
            table.insert(invPresetItemGids, {
              gid = item.gid,
              num = optNum
            })
            needBuyNum = needBuyNum - optNum
            Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
          end
        end
      end
    end
  elseif itemLevel and itemLevel ~= 0 and subType then
    local invTypeItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(pos, "Level")[subType]
    if invTypeItems then
      local invItems = invTypeItems[itemLevel]
      if invItems then
        if itemId and itemId ~= 0 then
          table.sort(invItems, function(itemA, itemB)
            if itemA.id == itemId and itemA.id == itemB.id then
              local singleDynamicGuidePriceA = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(itemA)
              local singleDynamicGuidePriceB = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(itemB)
              return singleDynamicGuidePriceA > singleDynamicGuidePriceB
            else
              return itemA.id < itemB.id
            end
          end)
        end
        if pos == ESlotType.BulletLeft or pos == ESlotType.BulletRight then
          local mapId2Num = {}
          local maxNumId
          for _, item in ipairs(invItems) do
            declare_if_nil(mapId2Num, item.id, 0)
            mapId2Num[item.id] = mapId2Num[item.id] + item.num
            if not maxNumId then
              maxNumId = item.id
            elseif maxNumId ~= item.id and mapId2Num[maxNumId] < mapId2Num[item.id] then
              maxNumId = item.id
            end
          end
          for _, item in ipairs(invItems) do
            if ArmedForceRecommendationsLogic.CheckItemConditions(item, pos) and item.id == maxNumId and 0 < needBuyNum then
              local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
              local remainNum = item.num - usedNum
              if 0 < remainNum then
                local optNum = math.min(needBuyNum, remainNum)
                table.insert(invPresetItemGids, {
                  gid = item.gid,
                  num = optNum
                })
                needBuyNum = needBuyNum - optNum
                Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
              end
            end
          end
        else
          for _, item in ipairs(invItems) do
            if ArmedForceRecommendationsLogic.CheckItemConditions(item, pos) and 0 < needBuyNum then
              local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
              local remainNum = item.num - usedNum
              if 0 < remainNum then
                local optNum = math.min(needBuyNum, remainNum)
                table.insert(invPresetItemGids, {
                  gid = item.gid,
                  num = optNum
                })
                needBuyNum = needBuyNum - optNum
                Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
              end
            end
          end
        end
      end
    end
  elseif itemId and itemId ~= 0 then
    local invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(pos, "Id")[itemId]
    if invItems then
      for _, item in ipairs(invItems) do
        if ArmedForceRecommendationsLogic.CheckItemConditions(item, pos) and 0 < needBuyNum then
          local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
          local remainNum = item.num - usedNum
          if 0 < remainNum then
            local optNum = math.min(needBuyNum, remainNum)
            table.insert(invPresetItemGids, {
              gid = item.gid,
              num = optNum
            })
            needBuyNum = needBuyNum - optNum
            Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
          end
        end
      end
    end
  end
  return invPresetItemGids, needBuyNum
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1778-1873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitPresetItemsFromGoods]
ArmedForceRecommendationsL_truncated.TryGetFitPresetItemsFromGoods = function(assemblyPresetInfo, needBuyNum)
  local goods
  local resultNeedBuyNum = 0
  local pos = assemblyPresetInfo.Position
  local itemId = assemblyPresetInfo.ItemId
  local itemQuality = assemblyPresetInfo.ItemQuality
  local itemLevel = assemblyPresetInfo.Level
  local subType = assemblyPresetInfo.subType

  local function fCheckAndGetMatchQuality(id)
    local matchGoods
    if itemQuality and itemQuality ~= 0 then
      local quality = ItemConfigTool.GetItemQuality(id)
      if quality == itemQuality then
        local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
        matchGoods = newGoods
      end
    end
    return matchGoods
  end

  local function fCheckAndGetMatchLevel(id)
    local matchGoods
    if itemLevel and itemLevel ~= 0 and subType then
      local bulletCfg = WeaponHelperTool.GetAmmoConfig(id)
      if bulletCfg then
        local level = bulletCfg.PenetrateLevel
        local bulletType = bulletCfg.Type
        if level == itemLevel and bulletType == subType then
          local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
          matchGoods = newGoods
        end
      end
    end
    return matchGoods
  end

  if itemQuality and itemQuality ~= 0 or itemLevel and itemLevel ~= 0 and subType then
    if itemId and itemId ~= 0 then
      if itemQuality and itemQuality ~= 0 then
        local matchGoods = fCheckAndGetMatchQuality(itemId)
        if matchGoods and matchGoods:GetIsUnlock() then
          goods = matchGoods
          resultNeedBuyNum = needBuyNum
        end
      elseif itemLevel and itemLevel ~= 0 and subType then
        local matchGoods = fCheckAndGetMatchLevel(itemId)
        if matchGoods and matchGoods:GetIsUnlock() then
          goods = matchGoods
          resultNeedBuyNum = needBuyNum
        end
      end
    end
    if not goods then
      local matchIds = {}
      local typeInfo = Module.ArmedForce.Config.SlotType2Type[pos]
      if typeInfo then
        matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
      end
      table.sort(matchIds, function(a, b)
        local aDynamicGuidePrice = Server.ShopServer:GetShopDynamicGuidePrice(a)
        local bDynamicGuidePrice = Server.ShopServer:GetShopDynamicGuidePrice(b)
        if not aItemData or not bItemData then
          return false
        else
          return aDynamicGuidePrice < bDynamicGuidePrice
        end
      end)
      for index, id in ipairs(matchIds) do
        local matchGoods
        if itemQuality and itemQuality ~= 0 then
          matchGoods = fCheckAndGetMatchQuality(id)
        elseif itemLevel and itemLevel ~= 0 and subType then
          matchGoods = fCheckAndGetMatchLevel(id)
        end
        if matchGoods then
          goods = matchGoods
          resultNeedBuyNum = needBuyNum
          if matchGoods and matchGoods:GetIsUnlock() then
            break
          end
        end
      end
    end
  elseif itemId and itemId ~= 0 then
    local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(itemId)
    if newGoods then
      goods = newGoods
      resultNeedBuyNum = needBuyNum
    end
  end
  return goods, resultNeedBuyNum
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1875-1900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:FillWeaponBullets]
ArmedForceRecommendationsL_truncated.FillWeaponBullets = function(weaponPropInfo)
  local bullets = WeaponAssemblyTool.GetWeaponBullets(weaponPropInfo)
  if bullets and not table.isempty(bullets) then
    local bullet = bullets[1]
    local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(bullet.id)
    if not quickOperationDataInfo then
      quickOperationDataInfo = QuickOperationDataBulletStruct:NewIns(bullet.id)
      Module.ArmedForce.Field:SetQuickOperationDataInfo(quickOperationDataInfo)
    end
    local maxStackCount = quickOperationDataInfo:GetMaxStackCount()
    local operateNum = QuickOperationLogic.TryGetOperateNum(quickOperationDataInfo, bullet.num, maxStackCount)
    if operateNum ~= 0 then
      local equipItem = {
        id = weaponPropInfo.id,
        gid = weaponPropInfo.gid,
        num = weaponPropInfo.num
      }
      local remainDepositoryNum = quickOperationDataInfo:GetDepositoryNum()
      if 0 < remainDepositoryNum then
        local operateDepositoryNum = math.min(remainDepositoryNum, operateNum)
        quickOperationDataInfo:CalculateWeaponBulletMoveNum(equipItem, operateDepositoryNum)
        operateNum = operateNum - operateDepositoryNum
      end
      if 0 < operateNum then
        quickOperationDataInfo:CalculateWeaponBulletBuyNum(equipItem, operateNum)
      end
    end
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1902-1929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:UnloadWeaponBullets]
ArmedForceRecommendationsL_truncated.UnloadWeaponBullets = function(weaponPropInfo)
  if weaponPropInfo.InventoryGid > 0 then
    local playerWeapon = Server.InventoryServer:GetItemByGid(weaponPropInfo.InventoryGid, ESlotGroup.Player)
    if playerWeapon then
      local bullets = WeaponAssemblyTool.GetWeaponBullets(playerWeapon:GetRawPropInfo())
      for _, bullet in ipairs(bullets) do
        local operateNum = bullet.num
        local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(bullet.id)
        if not quickOperationDataInfo then
          quickOperationDataInfo = QuickOperationDataBulletStruct:NewIns(bullet.id)
          Module.ArmedForce.Field:SetQuickOperationDataInfo(quickOperationDataInfo)
        end
        if 0 < operateNum then
          quickOperationDataInfo:AddWeaponBulletMoveNum(playerWeapon, operateNum)
          local bulletItem = {
            id = bullet.id,
            gid = bullet.gid,
            num = bullet.num
          }
          quickOperationDataInfo:RemoveWeaponBulletMoveNum(playerWeapon, bulletItem, operateNum)
          quickOperationDataInfo:CalculateMoveNum(bulletItem, -operateNum)
        end
      end
    end
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 1935-2023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetFitPresetDataProcessByPropInfo]
ArmedForceRecommendationsL_truncated.TryGetFitPresetDataProcessByPropInfo = function(propInfo, slotType)
  local id = propInfo.id
  local needItemNum = propInfo.num
  local needBuyNum = needItemNum
  local fitPresetData = {
    invPresetItems = {},
    invNum = 0,
    goods = nil,
    needBuyNum = 0,
    needNum = needItemNum,
    weaponData = ItemHelperTool.IsMainWeaponSlotType(slotType) and {
      propInfo = nil,
      bCanBuyAll = true,
      goodsList = {}
    } or nil
  }
  if slotType then
    if ItemHelperTool.IsMainWeaponSlotType(slotType) then
      local presetPropInfo = {}
      deepcopy(presetPropInfo, propInfo)
      ArmedForceRecommendationsLogic.GenPresetWeaponData(fitPresetData.weaponData, nil, presetPropInfo)
      if fitPresetData.weaponData.propInfo and fitPresetData.weaponData.bCanBuyAll then
        local itemName = ItemConfigTool.GetItemName(fitPresetData.weaponData.propInfo.id)
        loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装 #武器#-------------", " |道具名:", itemName, " |道具id:", fitPresetData.weaponData.propInfo.id, " |道具仓库Gid:", fitPresetData.weaponData.propInfo.InventoryGid, " |是否能全买:", fitPresetData.weaponData.bCanBuyAll)
        if not table.isempty(fitPresetData.weaponData.goodsList) then
          for index, goods in ipairs(fitPresetData.weaponData.goodsList) do
            local goodsName = ItemConfigTool.GetItemName(goods:GetItemId())
            loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装 #武器需要购买配件#-------------", " |道具id:", goods:GetItemId(), " |道具名:", goodsName, " |道具数量:", 1)
          end
        end
      end
    else
      local invItems
      if ItemHelperTool.IsBulletSlotType(slotType) then
        invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(ESlotType.BulletLeft, "Id")[id]
      else
        invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(slotType, "Id")[id]
      end
      if invItems then
        for _, item in ipairs(invItems) do
          if ArmedForceRecommendationsLogic.CheckItemConditions(item, slotType) and 0 < needBuyNum then
            local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
            local remainNum = item.num - usedNum
            if 0 < remainNum then
              local optNum = math.min(needBuyNum, remainNum)
              table.insert(fitPresetData.invPresetItems, {
                gid = item.gid,
                num = optNum
              })
              needBuyNum = needBuyNum - optNum
              fitPresetData.invNum = fitPresetData.invNum + optNum
              Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
              loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装-------------仓库精准符合条件:", " |槽位:", slotType, " |道具id:", item.id, " |道具名:", item.name, " |道具gid:", item.gid, " |道具数量:", optNum)
            end
          end
        end
      end
      if 0 < needBuyNum then
        local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
        if not newGoods:GetItem():IsBullet() or newGoods:GetItem():IsBullet() and ArmedForceRecommendationsLogic.CheckItemConditions(newGoods:GetItem(), slotType) then
          fitPresetData.needBuyNum = needBuyNum
          fitPresetData.goods = newGoods
          if fitPresetData.goods then
            local item = fitPresetData.goods:GetItem()
            loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装----￥￥￥------商品精准符合条件:", " |道具id:", item.id, " |道具名字:", item.name, " |道具数量:", needBuyNum, " |道具MinPrice:", fitPresetData.goods:GetMinPrice())
          else
            loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装----￥￥￥------没找到商品精准符合条件的道具！！！")
          end
        end
      end
    end
  end
  return fitPresetData
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2028-2107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetBagSpaceContainerFitPresetDataProcessByLastItems]
ArmedForceRecommendationsL_truncated.TryGetBagSpaceContainerFitPresetDataProcessByLastItems = function(lastItems)
  local fitPresetDatas = {}
  if not lastItems then
    return fitPresetDatas
  end
  local mapId2Nums = {}
  for _, lastItem in ipairs(lastItems) do
    declare_if_nil(mapId2Nums, lastItem.id, 0)
    mapId2Nums[lastItem.id] = mapId2Nums[lastItem.id] + lastItem.num
  end
  if table.isempty(mapId2Nums) then
    logwarning("ArmedForceRecommendationsLogic.TryGetBagSpaceContainerFitPresetDataProcessByLastItems 上次入局无背包物品记录")
    return fitPresetDatas
  end
  for id, num in pairs(mapId2Nums) do
    local needItemNum = num
    local needBuyNum = needItemNum
    local fitPresetData = {
      invPresetItems = {},
      invNum = 0,
      goods = nil,
      needBuyNum = 0,
      needNum = needItemNum
    }
    local mainType = ItemHelperTool.GetMainTypeById(id)
    local invItems
    if mainType == EItemType.Bullet then
      invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(ESlotType.BulletLeft, "Id")[id]
    else
      invItems = Module.ArmedForce.Field:GetMapPos2InvPresetItemDataByPosAndType(ESlotType.BagSpaceContainer, "Id")[id]
    end
    if invItems then
      for _, item in ipairs(invItems) do
        if 0 < needBuyNum then
          local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(item.gid)
          local remainNum = item.num - usedNum
          if 0 < remainNum then
            local optNum = math.min(needBuyNum, remainNum)
            table.insert(fitPresetData.invPresetItems, {
              gid = item.gid,
              num = optNum
            })
            needBuyNum = needBuyNum - optNum
            fitPresetData.invNum = fitPresetData.invNum + optNum
            Module.ArmedForce.Field:SetMapGid2UsedNum(item.gid, optNum)
            loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装-------------仓库精准符合条件:", " |槽位:", ESlotType.BagSpaceContainer, " |道具id:", item.id, " |道具名:", item.name, " |道具gid:", item.gid, " |道具数量:", optNum)
          end
        end
      end
    end
    if 0 < needBuyNum then
      local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
      if newGoods then
        fitPresetData.needBuyNum = needBuyNum
        fitPresetData.goods = newGoods
      end
      if fitPresetData.goods then
        local item = fitPresetData.goods:GetItem()
        loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装----￥￥￥------商品精准符合条件:", " |道具id:", item.id, " |道具名字:", item.name, " |道具数量:", needBuyNum, " |道具MinPrice:", fitPresetData.goods:GetMinPrice())
      else
        loginfo("[ArmedForceRecommendationsLogic] 推荐上次配装----￥￥￥------没找到商品精准符合条件的道具！！！")
      end
    end
    if fitPresetData then
      table.insert(fitPresetDatas, fitPresetData)
    end
  end
  return fitPresetDatas
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2112-2143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:GenPresetWeaponData]
ArmedForceRecommendationsL_truncated.GenPresetWeaponData = function(weaponData, assemblyPresetInfo, presetPropInfo)
  local propInfo
  if assemblyPresetInfo then
    local itemId = assemblyPresetInfo.ItemId
    local pos = assemblyPresetInfo.Position
    propInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemId)
  else
    propInfo = presetPropInfo
  end
  if not propInfo then
    logerror("ArmedForceRecommendationsLogic.GenPresetWeaponData  propInfo为空！！！", itemId)
    return
  end
  local fSetUsedNum = CreateCallBack(Module.ArmedForce.Field.SetMapGid2UsedNum, Module.ArmedForce.Field)
  local fGetUsedNum = CreateCallBack(Module.ArmedForce.Field.GetMapGid2UsedNum, Module.ArmedForce.Field)
  local fSetBoughtNum = CreateCallBack(Module.ArmedForce.Field.SetMapId2BoughtNum, Module.ArmedForce.Field)
  local fGetBoughtNum = CreateCallBack(Module.ArmedForce.Field.GetMapId2BoughtNum, Module.ArmedForce.Field)
  local bCanRecommend, presetWeaponPropInfo, bCanBuyAll, goodsList = Module.ComparePrice:GenSOLPresetWeaponPropInfo(propInfo, true, nil, fSetUsedNum, fGetUsedNum, fSetBoughtNum, fGetBoughtNum)
  if bCanRecommend then
    weaponData.bCanBuyAll = bCanBuyAll
    weaponData.propInfo = presetWeaponPropInfo
    weaponData.goodsList = goodsList
    if presetWeaponPropInfo.InventoryGid == 0 and not presetWeaponPropInfo.goods then
      logerror("[ArmedForceRecommendationsLogic] GenPresetWeaponData", Module.ArmedForce.Config.Loc.MissingWeaponReceiverRecommendationFailed)
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.MissingWeaponReceiverRecommendationFailed, 2)
    elseif not bCanBuyAll then
      logerror("[ArmedForceRecommendationsLogic] GenPresetWeaponData", Module.ArmedForce.Config.Loc.MissingWeaponParts)
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.MissingWeaponParts)
    end
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2148-2176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:CheckItemConditions]
ArmedForceRecommendationsL_truncated.CheckItemConditions = function(item, slotType)
  local bFit = true
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local healthFeature = item:GetFeature(EFeatureType.Health)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    local checkData = Module.ArmedForce.Field:GetEquipmentCheckData(Module.ArmedForce.Config.EAbnormalType.InsufficientDurability, slotType)
    if checkData and checkData.switch and checkData.checkValue and MathUtil.GetTheSecondDecimal(equipmentFeature:GetDurabilityPercent()) <= MathUtil.GetTheSecondDecimal(checkData.checkValue) then
      bFit = false
    end
  elseif healthFeature then
    if healthFeature:GetDurabilityPercent() <= 0.5 then
      bFit = false
    end
  elseif item:IsBullet() then
    local weaponSlotType = slotType == ESlotType.BulletLeft and ESlotType.MainWeaponLeft or ESlotType.MainWeaponRight
    local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(weaponSlotType)
    if presetData and presetData.weaponData and presetData.weaponData.propInfo then
      if not ammoMgr:IsMatchWeapon(presetData.weaponData.propInfo.id, item.id) then
        bFit = false
      end
    else
      bFit = false
    end
  end
  return bFit
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2178-2221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetSystemOutfitPropInfo_Equip]
ArmedForceRecommendationsL_truncated.TryGetSystemOutfitPropInfo_Equip = function(outfitID, slotType)
  local propInfo
  local assemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey("Equipment", string.format("%s_%s", slotType, outfitID))
  if assemblyPresetInfo then
    if ItemHelperTool.IsMainWeaponSlotType(slotType) then
      local itemId = assemblyPresetInfo.ItemId
      propInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemId)
      loginfo(string.format("[ArmedForceRecommendationsLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统方案：%s , 槽位：%s -------------需要数量:%s", outfitID, slotType, assemblyPresetInfo.ItemNum))
      local name = ItemConfigTool.GetItemName(propInfo.id)
      loginfo(string.format("[ArmedForceRecommendationsLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统推荐武器 槽位:%s, 道具名:%s, id:%s", slotType, name, propInfo.id))
    else
      local invPresetItemGids, needBuyNum = ArmedForceRecommendationsLogic.TryGetFitPresetItemsFromInventory(assemblyPresetInfo)
      loginfo(string.format("[ArmedForceRecommendationsLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统方案：%s , 槽位：%s -------------还需要购买数量:%s", outfitID, slotType, needBuyNum))
      if not table.isempty(invPresetItemGids) then
        local invPresetItemData = invPresetItemGids[1]
        if invPresetItemData then
          local inventoryItem = Server.InventoryServer:GetItemByGid(invPresetItemData.gid, ESlotGroup.Player)
          if inventoryItem then
            propInfo = {}
            deepcopy(propInfo, inventoryItem:GetRawPropInfo())
            loginfo(string.format("[ArmedForceRecommendationsLogic] TryGetSystemOutfitPropInfo_Equip 推荐 系统仓库道具 槽位:%s, 道具名:%s, id:%s, gid:%s", slotType, inventoryItem.name, propInfo.id, propInfo.gid))
          end
        end
      else
        loginfo("[ArmedForceRecommendationsLogic] TryGetSystemOutfitPropInfo_Equip 推荐-------------没找到仓库精准符合条件的道具！！！")
      end
      if 0 < needBuyNum then
        local goods, canBuyNum = ArmedForceRecommendationsLogic.TryGetFitPresetItemsFromGoods(assemblyPresetInfo, needBuyNum)
        if goods then
          local item = goods:GetItem()
          propInfo = {
            id = item.id,
            num = canBuyNum
          }
          loginfo("[ArmedForceRecommendationsLogic] TryGetSystemOutfitPropInfo_Equip 推荐----￥￥￥------商品精准符合条件:", " |道具id:", item.id, " |道具名字:", item.name, " |道具数量:", needBuyNum, " |道具MinPrice:", goods:GetMinPrice())
        else
          loginfo("[ArmedForceRecommendationsLogic] TryGetSystemOutfitPropInfo_Equip 推荐----￥￥￥------没找到商品精准符合条件的道具！！！")
        end
      end
    end
  end
  return propInfo
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2222-2253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:RecommendPresetContainerEquips2Slots]
ArmedForceRecommendationsL_truncated.RecommendPresetContainerEquips2Slots = function(equipPositions)
  local function fSetSlotView(slotType)
    local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    
    presetSlot:ResetSlot()
    local containerType = presetSlot:GetContainerType()
    local equipPosition = table.find(equipPositions, function(v, k)
      return v.position == containerType
    end)
    if slotType == ESlotType.Pocket then
      presetSlot:InitPocketContainer()
    elseif slotType == ESlotType.SafeBoxContainer then
      local playerEquipContainerSlot = Server.InventoryServer:GetSlot(containerType)
      local equipment = playerEquipContainerSlot:GetEquipItem()
      if equipment then
        presetSlot:InitContainerByEquipmentId(equipment.id)
      end
    elseif equipPosition then
      local propinfo = equipPosition.load_props[1]
      local equipId = propinfo.id
      presetSlot:InitContainerByEquipmentId(equipId)
    end
  end

  fSetSlotView(ESlotType.ChestHangingContainer)
  fSetSlotView(ESlotType.Pocket)
  fSetSlotView(ESlotType.BagContainer)
  fSetSlotView(ESlotType.SafeBoxContainer)
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2255-2267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryIncreaseToSlot]
ArmedForceRecommendationsL_truncated.TryIncreaseToSlot = function(itemId, needNum, slotIncreaseDataMap)
  local function fTryIncreaseToSlot(slotType)
    if 0 < needNum then
      needNum = ArmedForceRecommendationsLogic._TryIncreaseToSlotProcess(itemId, needNum, slotType, slotIncreaseDataMap)
    end
  end

  for _, slotType in ipairs(QuickOperationLogic.ContainerSlotTypeList) do
    fTryIncreaseToSlot(slotType)
  end
  return needNum
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2269-2320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_TryIncreaseToSlotProcess]
ArmedForceRecommendationsL_truncated.TryIncreaseToSlotProcess = function(itemId, needNum, slotType, slotIncreaseDataMap)
  local maxStackCount = ItemConfigTool.GetMaxStacksNumById(itemId)
  local presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
  while 0 < needNum do
    local operateNum = math.min(needNum, maxStackCount)
    if operateNum == 0 then
      break
    end
    local operateItem = ItemBase:NewIns(itemId)
    local targetLoc = presetSlot:TryFindLocationForItem(operateItem)
    if targetLoc then
      local prop = pb.PropInfo:New()
      prop.id = itemId
      prop.gid = GetGid()
      prop.num = operateNum
      operateItem:SetRawPropInfo(prop)
      operateItem:FreshRawPropInfoByLoc(targetLoc)
      operateItem:AddToSlot(presetSlot)
      Server.InventoryServer:AddItemToList(operateItem, presetSlot)
      presetSlot:SetItemPosFromLoc(operateItem, targetLoc)
      declare_if_nil(slotIncreaseDataMap, slotType, {})
      table.insert(slotIncreaseDataMap[slotType], {item = operateItem, operateNum = operateNum})
      needNum = needNum - operateNum
    else
      logerror("找不到位置", itemId, operateNum, slotType)
      break
    end
  end
  return needNum
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2324-2405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:TryGetSystemOutfitPropInfo_Container]
ArmedForceRecommendationsL_truncated.TryGetSystemOutfitPropInfo_Container = function(outfitID, equipPositions)
  ArmedForceRecommendationsLogic.RecommendPresetContainerEquips2Slots(equipPositions)
  if outfitID then
    local medicineDatas = ArmedForceRecommendationsLogic._GenMedicineQuickOperationDatas(outfitID)
    for id, medicineData in pairs(medicineDatas) do
      local needNum = medicineData.num
      local slotIncreaseDataMap = {}
      needNum = ArmedForceRecommendationsLogic.TryIncreaseToSlot(id, needNum, slotIncreaseDataMap)
      for slotType, slotIncreaseData in pairs(slotIncreaseDataMap) do
        local equipPosition = table.find(equipPositions, function(v, k)
          return v.position == slotType
        end)
        if not equipPosition then
          equipPosition = {
            position = slotType,
            load_props = {}
          }
          table.insert(equipPositions, equipPosition)
        end
        for index, itemViewData in ipairs(slotIncreaseData) do
          local item = itemViewData.item
          local operateNum = itemViewData.operateNum
          if item then
            local propInfo = item:GetRawPropInfo()
            table.insert(equipPosition.load_props, propInfo)
          end
        end
      end
    end
    local bulletDatas = ArmedForceRecommendationsLogic._GenBulletQuickOperationDatas(outfitID, equipPositions)
    for weaponSlotType, bulletData in pairs(bulletDatas) do
      local id = bulletData.id
      local needNum = bulletData.num
      local slotIncreaseDataMap = {}
      local weaponEquipPosition = table.find(equipPositions, function(v, k)
        return v.position == weaponSlotType
      end)
      if weaponEquipPosition and weaponEquipPosition.load_props[1] then
        local weaponPropInfo = weaponEquipPosition.load_props[1]
        local capacity = WeaponAssemblyTool.GetWeaponCapacity(weaponPropInfo)
        local bulletPropInfo = pb.PropInfo:New()
        bulletPropInfo.id = id
        bulletPropInfo.gid = GetGid()
        bulletPropInfo.num = capacity
        table.insert(weaponPropInfo.weapon.load_bullets, bulletPropInfo)
      end
      needNum = ArmedForceRecommendationsLogic.TryIncreaseToSlot(id, needNum, slotIncreaseDataMap)
      for slotType, slotIncreaseData in pairs(slotIncreaseDataMap) do
        local equipPosition = table.find(equipPositions, function(v, k)
          return v.position == slotType
        end)
        if not equipPosition then
          equipPosition = {
            position = slotType,
            load_props = {}
          }
          table.insert(equipPositions, equipPosition)
        end
        for index, itemViewData in ipairs(slotIncreaseData) do
          local item = itemViewData.item
          local operateNum = itemViewData.operateNum
          if item then
            local propInfo = item:GetRawPropInfo()
            table.insert(equipPosition.load_props, propInfo)
          end
        end
      end
    end
  end
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2407-2430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_GenMedicineQuickOperationDatas]
ArmedForceRecommendationsL_truncated.GenMedicineQuickOperationDatas = function(outfitID)
  local needRecommendQuickOperationDatas = {}
  local drugAssemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey("Drug", tostring(outfitID))
  if drugAssemblyPresetInfo then
    for _, presetInfo in ipairs(drugAssemblyPresetInfo) do
      local id = presetInfo.ItemId
      local num = presetInfo.ItemNum
      local bTransaction = Server.AuctionServer:CheckIsInSaleList(id)
      if bTransaction then
        local data = {id = id, num = num}
        needRecommendQuickOperationDatas[id] = data
      end
    end
  end
  return needRecommendQuickOperationDatas
end

-- Original source @ArmedForceRecommendationsLogic.lua, lines 2432-2498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsL<truncated>][string:_GenBulletQuickOperationDatas]
ArmedForceRecommendationsL_truncated.GenBulletQuickOperationDatas = function(outfitID, equipPositions)
  local needRecommendQuickOperationDatas = {}
  local weaponTypeList = {
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.Pistrol
  }

  local function fCheckMatchLevel(itemLevel, id)
    if itemLevel and itemLevel ~= 0 then
      local bulletCfg = WeaponHelperTool.GetAmmoConfig(id)
      if bulletCfg then
        local bulletName = ItemConfigTool.GetItemName(id)
        local level = bulletCfg.PenetrateLevel
        if level == itemLevel then
          return true
        end
      end
    end
    return false
  end

  for _, slotType in ipairs(weaponTypeList) do
    if equipPositions then
      local equipPosition = table.find(equipPositions, function(v, k)
        return v.position == slotType
      end)
      if equipPosition and equipPosition.load_props[1] then
        local weaponName = ItemConfigTool.GetItemName(equipPosition.load_props[1].id)
        local bulletAssemblyPresetInfo = Module.ArmedForce.Field:GetAssemblyPresetInfoByPlanKey("Bullet", string.format("%s_%s", slotType, outfitID))
        if bulletAssemblyPresetInfo then
          local itemLevel = bulletAssemblyPresetInfo.Level
          local num = bulletAssemblyPresetInfo.ItemNum
          local levelMatchId
          if itemLevel and itemLevel ~= 0 then
            local typeInfo = Module.ArmedForce.Config.SlotType2Type[ESlotType.BulletLeft]
            if typeInfo then
              local matchIds = Server.AuctionServer:GetSaleIdListFromType(typeInfo.mainType, typeInfo.subType)
              for _, id in ipairs(matchIds) do
                local bTransaction = Server.AuctionServer:CheckIsInSaleList(id)
                if bTransaction and ammoMgr:IsMatchWeapon(equipPosition.load_props[1].id, id) and fCheckMatchLevel(itemLevel, id) then
                  levelMatchId = id
                  break
                end
              end
            end
          end
          if levelMatchId then
            local data = {id = levelMatchId, num = num}
            needRecommendQuickOperationDatas[slotType] = data
          end
        end
      end
    end
  end
  return needRecommendQuickOperationDatas
end

return ArmedForceRecommendationsL_truncated
