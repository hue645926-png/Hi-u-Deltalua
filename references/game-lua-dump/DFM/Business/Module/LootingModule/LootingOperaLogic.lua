-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingOperaLogic
-- Debug sources: @LootingOperaLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingOperaLogic = {}

-- Original source @LootingOperaLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:CheckSafeBoxFirstByItemId].<upvalue:getField>
LootingOperaLogic.CheckSafeBoxFirstByItemId = function()
  return Module.Looting.Field
end

-- Original source @LootingOperaLogic.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoPlaceItem]
LootingOperaLogic.DoPlaceItem = function(item, targetSlot, bShowTip, moveParams)
  return ItemOperaTool.DoPlaceItem(item, targetSlot, bShowTip, nil, moveParams)
end

-- Original source @LootingOperaLogic.lua, lines 32-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoEquipItem]
LootingOperaLogic.DoEquipItem = function(itemData, bAllowReplace, bShowTip)
  local targetSlot
  local targetGroup = ESlotGroup.Player
  if bAllowReplace then
    targetSlot = Server.InventoryServer:GetEquipmentAvailableSlot(itemData, targetGroup)
  else
    targetSlot = Server.InventoryServer:GetEquipmentEmptySlot(itemData, targetGroup)
  end
  if targetSlot then
    return ItemOperaTool.DoPlaceItem(itemData, targetSlot, bShowTip)
  elseif bShowTip then
    Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.NoSuitableEquipmentSlot)
  end
  return false
end

-- Original source @LootingOperaLogic.lua, lines 60-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoCarryItem]
LootingOperaLogic.DoCarryItem = function(item, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  local targetSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
  if not targetSlot then
    if bShowTip then
      local playerState = Facade.GameFlowManager:GetPlayerState()
      if isvalid(playerState) and playerState.bJailBreak and item and item:IsEquipableItem() then
      elseif Module.Looting:IsInAutoLootState() and item and item.InSlot and item.InSlot.SlotType ~= Server.LootingServer:GetSelfSlotGroup() then
        LuaGlobalEvents.evtServerShowTip:Invoke(LootingConfig.Loc.NotAllowedOperateInAutoLoot)
      else
        Module.CommonTips:ShowTipWithGrid(Module.Inventory.Config.Loc.PackageSpaceLacking, 2, item.length, item.width)
      end
    end
    LootingConfig.Events.evtCarryItemFail:Invoke()
    for _, slotType in ipairs(highlightSlotCandidates) do
      local slot = Server.InventoryServer:GetSlot(slotType)
      if slot and slot:CheckItemFitSlot(item) and slot:GetTotalCapacity() > 0 then
        LootingConfig.Events.evtHighlightCarryItemNoSpace:Invoke(slot)
        break
      end
    end
    return false
  elseif targetSlot == item.InSlot then
    return false
  end
  return ItemOperaTool.DoPlaceItem(item, targetSlot)
end

-- Original source @LootingOperaLogic.lua, lines 98-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoEquipBulletItem]
LootingOperaLogic.DoEquipBulletItem = function(itemData)
  if not itemData:IsBullet() then
    return false
  end
  local targetSlot = ItemBaseTool.GetBulletDefaultEquipSlot(itemData)
  if targetSlot then
    return ItemOperaTool.DoPlaceItem(itemData, targetSlot, true)
  end
  return false
end

-- Original source @LootingOperaLogic.lua, lines 112-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoUnEquipItem]
LootingOperaLogic.DoUnEquipItem = function(itemData)
  local availableCarrySlot = LootingOperaLogic.GetItemAvaiableCarrySlot(itemData, ESlotGroup.Player)
  if availableCarrySlot then
    ItemOperaTool.DoPlaceItem(itemData, availableCarrySlot)
    return true
  else
    Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootingFailNoEnoughSpaceTip)
    return false
  end
  return false
end

-- Original source @LootingOperaLogic.lua, lines 127-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoLoadingAmmo]
LootingOperaLogic.DoLoadingAmmo = function(ammoItem, weaponItem, useItemSource)
  if not ammoItem:IsSearched() or not weaponItem:IsSearched() then
    return ELoadAmmoResult.Fail
  end
  local result = ItemOperaTool.CheckLoadingAmmoAvailable(ammoItem, weaponItem)
  if result ~= ELoadAmmoResult.Success then
    return result
  end
  local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  useItemSource = setdefault(useItemSource, EUseItemInputSource.None)
  local arg = FUseItemArgs()
  arg.TargetItemGID = weaponItem.gid
  arg.TargetItemID = weaponItem.id
  arg.UseItemSource = useItemSource
  arg.PutInSafeBoxFirst = LootingOperaLogic.GetPutInSafeBoxFirstArray(weaponItem.gid)
  local ammoItemCppInfo = ammoItem:GetRawCppInfo()
  local reason = invMgr:AttemptUseItemWithArgs(ammoItemCppInfo, arg)
  if reason == EItemUseCondition.ItemUseCondition_OK then
    return ELoadAmmoResult.Success
  else
    return ELoadAmmoResult.Fail
  end
end

-- Original source @LootingOperaLogic.lua, lines 153-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoUseItem]
LootingOperaLogic.DoUseItem = function(itemData, useItemSource)
  local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  local reason = 0
  useItemSource = setdefault(useItemSource, EUseItemInputSource.None)
  loginfo("LootingOperaLogic DoUseItem ", itemData.id)
  if not itemData.InSlot then
    reason = invMgr:AttemptUseItemByID(itemData.id, 0)
  else
    if Module.Looting:IsInAutoLootState() and itemData.InSlot and itemData.InSlot:GetSlotGroup() ~= Server.LootingServer:GetSelfSlotGroup() then
      loginfo("LootingOperaLogic.DoUseItem not allowed in auto loot")
      return false
    end
    local cppItemInfo = itemData:GetRawCppInfo()
    if isvalid(cppItemInfo) then
      reason = invMgr:AttemptUseItem(cppItemInfo, 0, useItemSource)
    else
      logerror("DoUseItem error cppItemInfo == nil")
    end
  end
  if reason == EItemUseCondition.ItemUseCondition_OK then
    LootingConfig.Events.evtUseItemInGame:Invoke(itemData.id)
  end
  return reason == EItemUseCondition.ItemUseCondition_OK
end

-- Original source @LootingOperaLogic.lua, lines 180-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoUseItemById]
LootingOperaLogic.DoUseItemById = function(itemId, useItemSource)
  local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  useItemSource = setdefault(useItemSource, EUseItemInputSource.None)
  loginfo("DoUseItemById  ", itemData.id)
  if not invMgr then
    logerror("DoUseItemById invMgr == nil ", itemData.id)
    return
  end
  local reason = invMgr:AttemptUseItemByID(itemId, 0, useItemSource)
  if reason == EItemUseCondition.ItemUseCondition_OK then
    LootingConfig.Events.evtUseItemInGame:Invoke(itemId)
  end
  return reason == EItemUseCondition.ItemUseCondition_OK
end

-- Original source @LootingOperaLogic.lua, lines 195-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoCancelUseItem]
LootingOperaLogic.DoCancelUseItem = function()
  local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  if not invMgr then
    return
  end
  invMgr:AttemptCancelUseItem()
end

-- Original source @LootingOperaLogic.lua, lines 205-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:DoSplitItem]
LootingOperaLogic.DoSplitItem = function(item, splitNum)
  local sourceSlot = item.InSlot
  if sourceSlot.SlotType == ESlotType.NearbyPickups then
    local targetLoc = ItemLocation:NewIns()
    targetLoc:InitAnywhereLoc(sourceSlot, item)
    return ItemOperaTool.DoMoveItem(item, targetLoc, true, splitNum)
  end
  local group = sourceSlot:GetSlotGroup()
  local options = {
    sourceSlot.SlotType
  }
  if sourceSlot:GetSlotGroup() == ESlotGroup.Player then
    table.insert(options, ESlotType.ChestHangingContainer)
    table.insert(options, ESlotType.Pocket)
    table.insert(options, ESlotType.BagContainer)
    table.insert(options, ESlotType.SafeBoxContainer)
  elseif sourceSlot:GetSlotGroup() == ESlotGroup.DeadBody then
    table.insert(options, ESlotType.ChestHangingContainer)
    table.insert(options, ESlotType.Pocket)
    table.insert(options, ESlotType.BagContainer)
  end
  options = table.unique(options, true)
  local targetSlot
  for _, option in ipairs(options) do
    local slot = Server.InventoryServer:GetSlot(option, group)
    if slot:CheckItemFitSlot(item) and slot:TryFindLocationForItem(item) then
      targetSlot = slot
      break
    end
  end
  if not targetSlot then
    Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootingFailNoEnoughSpaceTip)
    return false
  end
  local targetLoc = ItemLocation:NewIns()
  targetLoc:InitAnywhereLoc(targetSlot, item)
  return ItemOperaTool.DoMoveItem(item, targetLoc, true, splitNum)
end

-- Original source @LootingOperaLogic.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:GetItemAvaiableCarrySlot]
LootingOperaLogic.GetItemAvaiableCarrySlot = function(item, slotGroup)
  return ItemOperaTool.GetItemAvaiableCarrySlot(item, slotGroup)
end

-- Original source @LootingOperaLogic.lua, lines 255-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:GetCurrentInteractingSlot]
LootingOperaLogic.GetCurrentInteractingSlot = function(item)
  local data = Server.LootingServer:GetCurrentSelectorData()
  if data then
    local type = data.type
    local slot
    if type == EGamePickupType.SceneBox then
      slot = Server.InventoryServer:GetSlot(ESlotType.NearbyContainer, ESlotGroup.Nearby)
    elseif type == EGamePickupType.DropContainer then
      slot = Server.LootingServer:GetDropContainerSlot()
    elseif type == EGamePickupType.NearbyDeadBody then
      local SlotTypesToCheck = {}
      if item.InSlot and item.InSlot:GetSlotGroup() == ESlotGroup.Player then
        table.insert(SlotTypesToCheck, item.InSlot.SlotType)
      end
      table.append(SlotTypesToCheck, DeadbodySlotTypes)
      SlotTypesToCheck = table.unique(SlotTypesToCheck, true)
      for _, slotType in ipairs(SlotTypesToCheck) do
        local trySlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.DeadBody)
        if ItemOperaTool.CheckSlotAvaiable(item, trySlot) and (not trySlot:IsEquipSlot() or not trySlot:GetEquipItem()) then
          slot = trySlot
          break
        end
      end
    elseif type == EGamePickupType.NearbyPickups then
      slot = Server.InventoryServer:GetSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby)
    end
    return slot
  else
    return nil
  end
end

-- Original source @LootingOperaLogic.lua, lines 292-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:GetAutoSnapSlotInLooting]
LootingOperaLogic.GetAutoSnapSlotInLooting = function(item)
  local autoSnapSlot, inSlot
  local adapterFeature = item:GetFeature(EFeatureType.Adapter)
  if adapterFeature and adapterFeature:IsAdapterInGun() then
    local gid = adapterFeature:GetRootGid()
    local parentItem = Server.LootingServer:GetItemDataByGid(gid)
    inSlot = parentItem and parentItem.InSlot
  else
    inSlot = item.InSlot
  end
  local bIsPlayerSlot = true
  if inSlot then
    bIsPlayerSlot = inSlot:GetSlotGroup() == ESlotGroup.Player
  end
  local bIsLooting = Server.LootingServer:GetCurrentSelectorData() ~= nil
  local itemFeatureType = item:GetFeatureType()
  if bIsPlayerSlot then
    if bIsLooting then
      autoSnapSlot = LootingOperaLogic.GetCurrentInteractingSlot(item)
    elseif item:IsInUserContainer() then
      if item:IsEquipableItem() then
        autoSnapSlot = Server.InventoryServer:GetEquipmentAvailableSlot(item)
      else
        autoSnapSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
      end
    else
      autoSnapSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
    end
  elseif item:IsEquipableItem() then
    if itemFeatureType == EFeatureType.Weapon or itemFeatureType == EFeatureType.Health then
      local targetEquipSlot = Server.InventoryServer:GetEquipmentEmptySlot(item)
      if targetEquipSlot then
        autoSnapSlot = targetEquipSlot
      else
        autoSnapSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
      end
    elseif itemFeatureType == EFeatureType.Equipment then
      local equipmentFeature = item:GetFeature()
      local targetEquipSlot = Server.InventoryServer:GetEquipmentDefaultSlot(item)
      if targetEquipSlot then
        local targetEquipItem = targetEquipSlot:GetEquipItem()
        local targetEquipFeature = targetEquipItem and targetEquipItem:GetFeature(EFeatureType.Equipment) or nil
        local bContainerItem = equipmentFeature:IsContainerItem()
        local bEquip2TargetSlot = false
        if bContainerItem then
          if targetEquipItem and targetEquipFeature then
            if bContainerItem then
              bEquip2TargetSlot = equipmentFeature:GetContainerSize() > targetEquipFeature:GetContainerSize()
            elseif ItemOperaTool.CheckTriggerReplaceShell(item, targetEquipSlot) then
              bEquip2TargetSlot = true
            end
          else
            bEquip2TargetSlot = true
          end
        elseif equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate() then
          if targetEquipFeature then
            bEquip2TargetSlot = ItemOperaTool.CheckTriggerReplaceArmor(item, targetEquipSlot)
          else
            bEquip2TargetSlot = true
          end
        else
          bEquip2TargetSlot = false
        end
        if bEquip2TargetSlot then
          autoSnapSlot = targetEquipSlot
        else
          autoSnapSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
        end
      end
    elseif item:IsBullet() then
      local leftBulletSlot = Server.InventoryServer:GetSlot(ESlotType.BulletLeft)
      local rightBulletSlot = Server.InventoryServer:GetSlot(ESlotType.BulletRight)
      local lEquipItem = leftBulletSlot:GetEquipItem()
      local rEquipItem = rightBulletSlot:GetEquipItem()
      local bLeftFit = leftBulletSlot:CheckItemFitSlot(item)
      local bRightFit = rightBulletSlot:CheckItemFitSlot(item)
      bLeftFit = bLeftFit and (not lEquipItem or lEquipItem.id == item.id and not lEquipItem:ReachMaxStack())
      bRightFit = bRightFit and (not rEquipItem or rEquipItem.id == item.id and not rEquipItem:ReachMaxStack())
      if bLeftFit and not lEquipItem then
        autoSnapSlot = leftBulletSlot
      elseif bRightFit and not rEquipItem then
        autoSnapSlot = rightBulletSlot
      elseif bLeftFit then
        autoSnapSlot = leftBulletSlot
      elseif bRightFit then
        autoSnapSlot = rightBulletSlot
      else
        autoSnapSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
      end
    else
      autoSnapSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
    end
  else
    autoSnapSlot = LootingOperaLogic.GetItemAvaiableCarrySlot(item)
  end
  if item and item.InSlot and item.InSlot:GetContainerSlot() == autoSnapSlot then
    autoSnapSlot = nil
  end
  return autoSnapSlot
end

-- Original source @LootingOperaLogic.lua, lines 414-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:GetAutoSnapSlotInLooting_Vehicle]
LootingOperaLogic.GetAutoSnapSlotInLooting_Vehicle = function(item)
  local bIsPlayerSlot = item.InSlot:GetSlotGroup() == ESlotGroup.Player
  if bIsPlayerSlot then
    return Server.InventoryServer:GetSlot(ESlotType.NearbyContainer, ESlotGroup.Nearby)
  else
    return Server.InventoryServer:GetSlot(ESlotType.AbilityVehicle, ESlotGroup.Player)
  end
end

-- Original source @LootingOperaLogic.lua, lines 426-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:AutoProcessItem]
LootingOperaLogic.AutoProcessItem = function(item)
  if not item or not item.InSlot then
    return
  end
  if Server.LootingServer:GetCurrentSelectorData() then
    LootingOperaLogic.AutoProcessItem_Loot(item)
  else
    LootingOperaLogic.AutoProcessItem_Bag(item)
  end
end

-- Original source @LootingOperaLogic.lua, lines 441-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:AutoProcessItem_Bag]
LootingOperaLogic.AutoProcessItem_Bag = function(item)
  local inSlot = item.InSlot
  local itemFeatureType = item:GetFeatureType()
  if Module.CommonWidget:CheckRunWeaponSelection(item) then
    return false
  end
  local bSuccess = false
  if itemFeatureType == EFeatureType.Weapon then
    if inSlot.SlotType == ESlotType.Pistrol then
      bSuccess = LootingOperaLogic.DoUnEquipItem(item)
    elseif inSlot.SlotType ~= ESlotType.MainWeaponLeft then
      bSuccess = LootingOperaLogic.DoEquipItem(item, true)
    end
  elseif itemFeatureType == EFeatureType.Equipment then
    if inSlot:IsEquipableSlot() then
      bSuccess = LootingOperaLogic.DoUnEquipItem(item)
    else
      bSuccess = LootingOperaLogic.DoEquipItem(item, true)
    end
  else
    bSuccess = Module.Looting:DoQuickLootItem(item, ESlotGroup.Player, true, false)
  end
  if not bSuccess then
  end
end

-- Original source @LootingOperaLogic.lua, lines 472-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:CheckItemCanPickup]
LootingOperaLogic.CheckItemCanPickup = function(item)
  if not item then
    return false
  end
  return LootingOperaLogic.AutoProcessItem_Loot(item, false, true)
end

-- Original source @LootingOperaLogic.lua, lines 481-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:AutoProcessItem_Loot]
LootingOperaLogic.AutoProcessItem_Loot = function(item, bShowTip, bPreviewForPickup)
  bShowTip = setdefault(bShowTip, true)
  bPreviewForPickup = setdefault(bPreviewForPickup, false)
  local itemFeatureType = item:GetFeatureType()
  local bIsPlayerSlot = item.InSlot and item.InSlot:GetSlotGroup() == Server.LootingServer:GetSelfSlotGroup()
  local result = false
  if bIsPlayerSlot and not bPreviewForPickup then
    local targetInteractingSlot = LootingOperaLogic.GetCurrentInteractingSlot(item)
    if targetInteractingSlot then
      if bPreviewForPickup then
        result = ItemOperaTool.TryPlaceItemInSlot(item, targetInteractingSlot)
      else
        result = LootingOperaLogic.DoPlaceItem(item, targetInteractingSlot, bShowTip)
      end
    elseif bShowTip then
      if Module.Looting:IsInAutoLootState() then
        Module.CommonTips:ShowSimpleTip(ItemOperaTool.Loc.NotAllowedPutInAutoLoot)
      else
        Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.LootingFailNoEnoughSpaceTip)
      end
    end
  else
    if item:IsEquipableItem() then
      if itemFeatureType == EFeatureType.Weapon then
        local targetEquipSlot = Server.InventoryServer:GetEquipmentEmptySlot(item, nil, true)
        if targetEquipSlot then
          result = bPreviewForPickup or LootingOperaLogic.DoPlaceItem(item, targetEquipSlot, bShowTip)
        end
      elseif itemFeatureType == EFeatureType.Equipment then
        local equipmentFeature = item:GetFeature()
        local targetEquipSlot = Server.InventoryServer:GetEquipmentDefaultSlot(item)
        if targetEquipSlot then
          local targetEquipItem = targetEquipSlot:GetEquipItem()
          local targetEquipFeature = targetEquipItem and targetEquipItem:GetFeature(EFeatureType.Equipment) or nil
          local bContainerItem = equipmentFeature:IsContainerItem()
          local bEquip2TargetSlot = false
          if bContainerItem then
            if targetEquipItem == nil then
              bEquip2TargetSlot = true
            elseif ItemOperaTool.CheckTriggerReplaceShell(item, targetEquipSlot) then
              bEquip2TargetSlot = true
            end
          elseif equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate() then
            if targetEquipFeature then
              bEquip2TargetSlot = ItemOperaTool.CheckTriggerReplaceArmor(item, targetEquipSlot)
            else
              bEquip2TargetSlot = true
            end
          else
            bEquip2TargetSlot = false
          end
          if bEquip2TargetSlot then
            result = bPreviewForPickup or LootingOperaLogic.DoPlaceItem(item, targetEquipSlot, bShowTip)
          end
        end
      end
    end
    if not result then
      if bPreviewForPickup then
        result = ItemOperaTool.GetItemAvaiableCarrySlot(item) ~= nil
      else
        result = LootingOperaLogic.DoCarryItem(item, bShowTip)
      end
    end
  end
  return result
end

-- Original source @LootingOperaLogic.lua, lines 566-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:AutoProcessItem_VehicleLoot]
LootingOperaLogic.AutoProcessItem_VehicleLoot = function(itemView)
  local item = itemView.item
  local inSlot = item.InSlot
  local inSlotType = inSlot.SlotType
  local itemFeatureType = item:GetFeatureType()
  local bIsPlayerSlot = item.InSlot:GetSlotGroup() == ESlotGroup.Player
  if bIsPlayerSlot then
  else
    local targetSlot = Server.InventoryServer:GetSlot(ESlotType.AbilityVehicle)
    LootingOperaLogic.DoPlaceItem(item, targetSlot, true)
  end
end

-- Original source @LootingOperaLogic.lua, lines 583-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:AutoProcessItem_VehicleManage]
LootingOperaLogic.AutoProcessItem_VehicleManage = function(itemView)
  local item = itemView.item
  local inSlot = item.InSlot
  local inSlotType = inSlot.SlotType
  local itemFeatureType = item:GetFeatureType()
  local bIsPlayerSlot = item.InSlot:GetSlotGroup() == ESlotGroup.Player
  if inSlotType == ESlotType.AbilityVehicle then
    LootingOperaLogic.DoCarryItem(item)
  else
    LootingOperaLogic.AutoProcessItem_Bag(itemView)
  end
end

-- Original source @LootingOperaLogic.lua, lines 599-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:CheckSafeBoxFirstByItemId]
LootingOperaLogic.CheckSafeBoxFirstByItemId__L599_625 = function(itemId, itemNum)
  itemNum = setdefault(itemNum, 1)
  local itemTable = Facade.TableManager:GetTable("GameItem")
  if not itemTable then
    return false
  end
  local itemConfig = itemTable[tostring(itemId)]
  if not itemConfig then
    logerror("LootingOperaLogic.CheckSafeBoxFirstByItemId unable to find config for ItemID=", ULuautils.GetUInt64String(itemId))
    return false
  end
  local bSafeBoxFirst = false
  local safeboxThreshold = getField():GetSafeBoxPriceThreshold()
  local totalDynamicGuidePrice = Server.ShopServer:GetShopDynamicGuidePrice(itemId, 1)
  totalDynamicGuidePrice = MathUtil.GetRoundingNum(totalDynamicGuidePrice)
  local itemPrice = itemNum * totalDynamicGuidePrice
  local itemPricePerGrid = itemPrice / (itemConfig.Length * itemConfig.Width)
  if getField():GetSafeBoxPreferHighValueItem() then
    bSafeBoxFirst = safeboxThreshold <= itemPricePerGrid
    loginfo("LootingOperaLogic.CheckSafeBoxFirstByItemId bSafeBoxFirst", bSafeBoxFirst and "true" or "false", "ItemID", itemId, "ItemNum", itemNum, "PricePerGrid", itemPricePerGrid, "SafeBoxThreshold", safeboxThreshold)
  end
  if not bSafeBoxFirst and getField():GetSafeBoxPreferMarkItem() then
    bSafeBoxFirst = Server.InventoryServer:CheckItemMarked(itemId)
    loginfo("LootingOperaLogic.CheckSafeBoxFirstByItemId bSafeBoxFirst", bSafeBoxFirst and "true" or "false", "ItemID", itemId)
  end
  return bSafeBoxFirst
end

-- Original source @LootingOperaLogic.lua, lines 627-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingOperaLogic][string:GetPutInSafeBoxFirstArray]
LootingOperaLogic.GetPutInSafeBoxFirstArray = function(weaponGid)
  local PutInSafeBoxFirst = {}
  local gunItem = Server.LootingServer:GetItemDataByGid(weaponGid)
  if gunItem and gunItem.GetRawDescObj and gunItem.InSlot then
    local descObj = gunItem:GetRawDescObj()
    if descObj and descObj.GetAmmoDataItems then
      local ammoDataItems = descObj:GetAmmoDataItems()
      if isvalid(ammoDataItems) then
        for _, ammoDataItem in ipairs(ammoDataItems) do
          local bSafeBoxFirst = LootingOperaLogic.CheckSafeBoxFirstByItemId(ammoDataItem.ItemId, ammoDataItem.Num)
          table.insert(PutInSafeBoxFirst, bSafeBoxFirst)
        end
      end
    end
  end
  return PutInSafeBoxFirst
end

return LootingOperaLogic
