-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.InventoryLogic
-- Debug sources: @InventoryLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryLogic = {}

-- Original source @InventoryLogic.lua, lines 24-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateItemView]
InventoryLogic.CreateItemView = function(itemStruct, bDraggable, fCallBack, compParentWidget, compWidget)
end

-- Original source @InventoryLogic.lua, lines 56-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CalculateTouchLogicPos]
InventoryLogic.CalculateTouchLogicPos = function(refSlot, inAbsPos, refGeometry)
  if refSlot:IsEquipableSlot() then
    return 0, 0
  end
  local localPos = refGeometry:AbsoluteToLocal(inAbsPos)
  local actualX = math.floor(localPos.X / ItemConfig.DefaultItemViewSize)
  local actualY = math.floor(localPos.Y / ItemConfig.DefaultItemViewSize)
  return actualX, actualY
end

-- Original source @InventoryLogic.lua, lines 70-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:SetItemLabelMark]
InventoryLogic.SetItemLabelMark = function(markWidget, itemId)
  local inventoryServer = Server.InventoryServer
  local bMarked = inventoryServer:CheckItemMarked(itemId)
  if bMarked then
    markWidget:SelfHitTestInvisible()
  else
    markWidget:Collapsed()
  end
end

-- Original source @InventoryLogic.lua, lines 83-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonOnDropForPerk]
InventoryLogic.CommonOnDropForPerk = function(dragItem, slot, x, y)
  x = x or 0
  y = y or 0
  local dropItem
  if slot:IsEquipableSlot() then
    dropItem = slot:GetEquipItem()
  else
    dropItem = slot:GetItemAtPos(x, y)
  end
  local weaponFeature, dropItemFeatureType
  if dropItem then
    dropItemFeatureType = dropItem:GetFeatureType()
    weaponFeature = dropItem:GetFeature(EFeatureType.Weapon)
  end
  local dragItemFeatureType = dragItem:GetFeatureType()
  if dragItemFeatureType == EFeatureType.WeaponPerk then
    local perkFeature = dragItem:GetFeature(EFeatureType.WeaponPerk)
    local bDropOnWeapon = dropItem and dropItem ~= dragItem and dropItemFeatureType == EFeatureType.Weapon
    if perkFeature:IsPerkOnWeapon() then
      if bDropOnWeapon then
        ItemOperaTool.EquipPerk2Weapon(perkFeature, dropItem)
        return true
      else
        local refWeaponGid = perkFeature:GetBindWeaponGid()
        local refWeapon
        if ItemOperaTool.CheckRunWarehouseLogic() then
          refWeapon = Server.InventoryServer:GetItemByGid(refWeaponGid)
        else
          refWeapon = Server.LootingServer:GetItemDataByGid(refWeaponGid)
        end
        if refWeapon then
          ItemOperaTool.UnequipPerkFromWeapon(refWeapon, slot, x, y)
        end
        return true
      end
    elseif bDropOnWeapon then
      ItemOperaTool.EquipPerk2Weapon(perkFeature, dropItem)
      return true
    else
      return false
    end
  end
  return false
end

-- Original source @InventoryLogic.lua, lines 146-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonOnDropForFastEquip]
InventoryLogic.CommonOnDropForFastEquip = function(inOperation, slot, x, y, index, bRotated, bShowTips)
  bShowTips = setdefault(bShowTips, true)
  local dragItemView = inOperation.DefaultDragVisual
  local dragItem = dragItemView and dragItemView.item or nil
  local actualLength, actualWidth = dragItem.length, dragItem.width
  local isAdapter = dragItem and dragItem:GetAdapter()
  if not isAdapter then
    return InventoryConfig.EFastEquipCheckResult.NoFastEquip
  end
  if dragItem.length == dragItem.width then
    bRotated = false
  end
  local itemLoc = ItemLocation:NewIns()
  if bRotated then
    actualLength = dragItem.width
    actualWidth = dragItem.length
  end
  if slot and slot:CheckVipContainerIsExpired() then
    return InventoryConfig.EFastEquipCheckResult.Fail
  end
  if slot:IsEquipContainerSlot() and slot:GetEquipItem() then
    local refContainerSlotType = slot:GetContainerSlotType()
    local refContainerSlot = Server.InventoryServer:GetSlot(refContainerSlotType, slot:GetSlotGroup())
    if ItemOperaTool.CheckRunWarehouseLogic() and not refContainerSlot:TryFindLocationForItem(dragItem) then
      return InventoryConfig.EFastEquipCheckResult.Fail
    end
    slot = refContainerSlot
    x = -1
    y = -1
    index = 0
    bRotated = false
  end
  itemLoc:Init(slot, x, y, actualLength, actualWidth, index, bRotated)
  if Module.FastEquip:IsFastEquipItem(inOperation) and (itemLoc:CheckLocationValidInSlot() or not slot:IsGridContainerSlot()) then
    local widgetRef = inOperation.WidgetReference
    local socketInfo = widgetRef and widgetRef.socketInfo
    if socketInfo then
      local item = inOperation.WidgetReference.item
      local gunItem = inOperation.WidgetReference.rootItem
      local curItem = slot:GetItemAtPos(x, y, index)
      local curWeaponFeature, gunWeaponFeature, adapterFeature
      if curItem then
        curWeaponFeature = curItem:GetFeature(EFeatureType.Weapon)
      end
      if gunItem then
        gunWeaponFeature = gunItem:GetFeature(EFeatureType.Weapon)
      end
      if item then
        adapterFeature = item:GetFeature(EFeatureType.Adapter)
      end
      local gunItemSlotType = gunItem and gunItem.InSlot and gunItem.InSlot.SlotType
      local curItemSlotType = curItem and curItem.InSlot and curItem.InSlot.SlotType
      local itemSlotType = item and item.InSlot and item.InSlot.SlotType
      if ItemOperaTool.CheckRunWarehouseLogic() and (not (InventoryLogic.CheckCanMoveInMatching(gunItemSlotType) and InventoryLogic.CheckCanMoveInMatching(curItemSlotType)) or not InventoryLogic.CheckCanMoveInMatching(itemSlotType)) then
        return InventoryConfig.EFastEquipCheckResult.InMatching
      end
      local bDropOnGun = false
      if curItem and curItem ~= item and adapterFeature and adapterFeature:IsAdapter() and curWeaponFeature and curWeaponFeature:IsWeapon() then
        bDropOnGun = true
      end
      if bDropOnGun then
        if gunItem and gunItem ~= curItem then
          local bCanUnequip = Module.FastEquip:CheckFastUnEquip(item, gunItem, false)
          local bCanEquip = Module.FastEquip:CheckFastEquip(item, curItem, bShowTips)
          if bCanUnequip and bCanEquip then
            Module.FastEquip:FastUnEquip(gunItem, slot, item, socketInfo, x, y, index, bRotated, bShowTips)
            return InventoryConfig.EFastEquipCheckResult.Success
          end
        elseif gunItem ~= curItem then
          if Module.FastEquip:CheckFastEquip(item, curItem, bShowTips) then
            Module.FastEquip:FastEquip(item, curItem, bShowTips)
            return InventoryConfig.EFastEquipCheckResult.Success
          else
            return InventoryConfig.EFastEquipCheckResult.Fail
          end
        end
      elseif gunItem and gunItem ~= item and adapterFeature and adapterFeature:IsAdapter() and gunWeaponFeature and gunWeaponFeature:IsWeapon() then
        if Module.FastEquip:CheckFastUnEquip(item, gunItem, bShowTips) and slot:CheckItemFitSlot(item) then
          Module.FastEquip:FastUnEquip(gunItem, slot, item, socketInfo, x, y, index, bRotated, bShowTips)
          return InventoryConfig.EFastEquipCheckResult.Success
        else
          return InventoryConfig.EFastEquipCheckResult.Fail
        end
      end
      return InventoryConfig.EFastEquipCheckResult.NoFastEquip
    end
  end
  local dropItem = slot:GetItemAtPos(x, y, index)
  local weaponFeature, dropItemFeatureType
  if dropItem then
    dropItemFeatureType = dropItem:GetFeatureType()
    weaponFeature = dropItem:GetFeature(EFeatureType.Weapon)
  end
  if dragItem and dropItem and dragItem ~= dropItem then
    local bDropItemHaveTeammateBindCondition, dropItemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(dropItem)
    local bDragItemHaveTeammateBindCondition, dragItemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(dragItem)
    if bDropItemHaveTeammateBindCondition or bDragItemHaveTeammateBindCondition then
      return InventoryConfig.EFastEquipCheckResult.NoFastEquip
    end
    local weaponFeature = dropItem:GetFeature(EFeatureType.Weapon)
    local adapterFeature = dragItem:GetFeature(EFeatureType.Adapter)
    local dragItemSlotType = dragItem.InSlot and dragItem.InSlot.SlotType
    if ItemOperaTool.CheckRunWarehouseLogic() and not InventoryLogic.CheckCanMoveInMatching(dragItemSlotType) then
      return InventoryConfig.EFastEquipCheckResult.InMatching
    end
    if adapterFeature and adapterFeature:IsAdapter() and weaponFeature and weaponFeature:IsWeapon() then
      if Module.FastEquip:CheckFastEquip(dragItem, dropItem, bShowTips) then
        Module.FastEquip:FastEquip(dragItem, dropItem)
        return InventoryConfig.EFastEquipCheckResult.Success
      else
        return InventoryConfig.EFastEquipCheckResult.Fail
      end
    else
      return InventoryConfig.EFastEquipCheckResult.NoFastEquip
    end
  end
  return InventoryConfig.EFastEquipCheckResult.NoFastEquip
end

-- Original source @InventoryLogic.lua, lines 336-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonOnDropForBullet]
InventoryLogic.CommonOnDropForBullet = function(inOperation, slot, x, y, index, bRotated)
  if slot and slot:CheckVipContainerIsExpired() then
    return ELoadAmmoResult.Fail
  end
  local dragItemView = inOperation.DefaultDragVisual
  if not dragItemView then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local dragItem = dragItemView.item
  if not dragItem then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local dropItem = slot:GetItemAtPos(x, y, index)
  if not dropItem then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local bDropItemHaveTeammateBindCondition, dropItemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(dropItem)
  local bDragItemHaveTeammateBindCondition, dragItemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(dragItem)
  if bDropItemHaveTeammateBindCondition or bDragItemHaveTeammateBindCondition then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local result
  if ItemOperaTool.CheckRunWarehouseLogic() then
    result = ItemOperaTool.DoLoadingAmmo(dragItem, dropItem)
  else
    if not dragItem:IsSearched() or not dropItem:IsSearched() then
      return ELoadAmmoResult.NoLoadAmmoLogic
    end
    result = Module.Looting:DoLoadingAmmo(dragItem, dropItem)
  end
  return result
end

-- Original source @InventoryLogic.lua, lines 371-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonOnDropForPoker]
InventoryLogic.CommonOnDropForPoker = function(inOperation, slot, x, y, index, bRotated)
  local dragItemView = inOperation.DefaultDragVisual
  if not dragItemView then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local dragItem = dragItemView.item
  if not dragItem then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local dropItem = slot:GetItemAtPos(x, y, index)
  if not dropItem then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  return ItemOperaTool.DoPutPokerToBox(dragItem, dropItem)
end

-- Original source @InventoryLogic.lua, lines 391-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:ShowLevelUpItemConfirmWindow]
InventoryLogic.ShowLevelUpItemConfirmWindow = function(item)
  local materials = ItemConfigTool.GetExtItemLevelUpMaterialList(item.id)
  if not table.isempty(materials) then
    local extDesRow = ItemConfigTool.GetExtentionBoxDescRowById(item.id)
    local nextLvItemId = extDesRow.NextLvItemID
    local nextLvItemConfig = ItemConfigTool.GetItemConfigById(nextLvItemId)
    ensure(nextLvItemConfig, string.format("Next level item [%s] has no config", tostring(nextLvItemId)))
    local confirmText = string.format(InventoryConfig.Loc.WarehouseExtItemLevelUpConfirmText, item.name, nextLvItemConfig.name)
    
    local function fOnConfirmBtnClick()
      Server.InventoryServer:DoLevelUpExtItem(item)
    end
    
    local materialIdsWithNum = {}
    for id, num in pairs(materials) do
      table.insert(materialIdsWithNum, {itemId = id, num = num})
    end
    Module.CommonTips:ShowConfirmItemsWindow(confirmText, fOnConfirmBtnClick, nil, nil, InventoryConfig.Loc.WarehouseExtItemLevelUpBtnText, materialIdsWithNum)
  end
end

-- Original source @InventoryLogic.lua, lines 423-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetItemCanSellInMultiModeById]
InventoryLogic.GetItemCanSellInMultiModeById = function(id)
  local allMatchItems = Server.InventoryServer:GetItemsById(id)
  local ret = {}
  for gid, item in pairs(allMatchItems) do
    if (item:IsInDepository() or item:IsInUserContainer()) and item.InSlot.SlotType ~= ESlotType.KeyChainContainer then
      table.insert(ret, item)
    end
  end
  return ret
end

-- Original source @InventoryLogic.lua, lines 437-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:ShowRepairConfirmWindow]
InventoryLogic.ShowRepairConfirmWindow = function(item)
  local confirmText = string.format(InventoryConfig.Loc.WarehouseExtItemRepairConfirmText, item.name)

  local function fOnConfirmBtnClick()
    Server.InventoryServer:DoRepairItem(item)
  end

  Module.CommonTips:ShowConfirmItemsWindow(confirmText, fOnConfirmBtnClick, nil, nil, InventoryConfig.Loc.WarehouseExtItemRepairBtnText, nil)
end

-- Original source @InventoryLogic.lua, lines 455-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:ShowSellMissionItemConfirmWindow]
InventoryLogic.ShowSellMissionItemConfirmWindow = function(item, sellNum)
  local itemName = item.name
  local itemNamesStr
  itemName = string.format(Module.Inventory.Config.Loc.QuickSellHint_QuestItemName, itemName)
  local appendStr
  if 0 < sellNum then
    appendStr = string.format("%s x %d", itemName, sellNum)
  else
    appendStr = itemName
  end
  if not itemNamesStr then
    itemNamesStr = appendStr
  else
    itemNamesStr = itemNamesStr .. CommonConfig.Loc.Comma .. appendStr
  end
  local totalPrice = math.round(item:GetSingleMallSellPrice() * sellNum)
  local currencyIconText = ECurrencyClientType2RichIconTxt[Server.ShopServer:GetRecycleCurrencyTypeByItem(item)]
  local totalPriceStr = currencyIconText .. tostring(totalPrice)
  itemNamesStr = string.format(Module.Inventory.Config.Loc.QuickSellHint, itemNamesStr, totalPriceStr)
  local fConfirmbackIns = SafeCallBack(function()
    if ItemOperaTool.CheckRunSolChallengeMode() then
      Server.ShopArenaServer:DoSellItemReq(item, sellNum)
    else
      Server.ShopServer:DoSellItemReq(item, sellNum)
    end
  end, nil)
  Module.CommonTips:ShowConfirmWindow(itemNamesStr, fConfirmbackIns, nil, Module.Inventory.Config.Loc.InvSellCancelText, Module.Inventory.Config.Loc.InvSellConfirmText)
end

-- Original source @InventoryLogic.lua, lines 489-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonItemDoubleClickedInWH]
InventoryLogic.CommonItemDoubleClickedInWH = function(item, curSelectDepositId)
  curSelectDepositId = setdefault(curSelectDepositId, ESlotType.MainContainer)
  if not item then
    return false
  end
  local slot = item.InSlot
  if not slot then
    return false
  end
  if item:IsInDepository() and Module.CommonWidget:CheckRunWeaponSelection(item) then
    return false
  end
  local itemFeatureType = item:GetFeatureType()
  if slot:IsDepositorySlot() then
    local isExtendItem = ItemBaseTool.IsExtendItem(item)
    if isExtendItem then
      ItemOperaTool.DoEquipExtItem(item)
    elseif itemFeatureType == EFeatureType.KeyBoxUnlockItem then
      Server.InventoryServer:DoUseItem(item)
    elseif item:IsEquipableItem() then
      if item:IsBullet() then
        local targetSlot = ItemBaseTool.GetBulletDefaultEquipSlot(item)
        if targetSlot then
          ItemOperaTool.DoPlaceItem(item, targetSlot, true)
        else
          ItemOperaTool.DoCarryItem(item)
        end
      else
        ItemOperaTool.DoEquipItem(item)
      end
    else
      ItemOperaTool.DoCarryItem(item)
    end
  else
    local targetDepositSlot = Server.InventoryServer:GetSlot(curSelectDepositId)
    ItemOperaTool.DoPlaceItem(item, targetDepositSlot, true)
  end
end

-- Original source @InventoryLogic.lua, lines 536-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonItemDoubleClickedInWH2Slot]
InventoryLogic.CommonItemDoubleClickedInWH2Slot = function(item, curSelectDepositId, depositIds)
  curSelectDepositId = setdefault(curSelectDepositId, ESlotType.MainContainer)
  if not item then
    return false
  end
  local slot = item.InSlot
  if not slot then
    return false
  end
  if item:IsInDepository() and Module.CommonWidget:CheckRunWeaponSelection(item) then
    return false
  end
  local itemFeatureType = item:GetFeatureType()
  if slot:IsDepositorySlot() then
    local isExtendItem = ItemBaseTool.IsExtendItem(item)
    if isExtendItem then
      ItemOperaTool.DoEquipExtItem(item)
    elseif itemFeatureType == EFeatureType.KeyBoxUnlockItem then
      Server.InventoryServer:DoUseItem(item)
    elseif item:IsEquipableItem() then
      ItemOperaTool.DoEquipItem(item)
    else
      ItemOperaTool.DoCarryItem(item)
    end
  elseif slot.SlotType == ESlotType.SafeBox or slot.SlotType == ESlotType.KeyChain or slot.SlotType == ESlotType.MeleeWeapon then
  else
    local allDepositIds = Server.InventoryServer:GetAllDepositIds()
    table.insert(allDepositIds, 1, curSelectDepositId)
    allDepositIds = table.unique(allDepositIds, true)
    for _, depositId in ipairs(allDepositIds) do
      local depositSlot = Server.InventoryServer:GetSlot(depositId)
      if not ItemOperaTool.CheckItemCanMove(item, depositSlot) then
        return
      elseif depositSlot and depositSlot:CheckItemFitSlot(item) and ItemOperaTool.DoCarryItem(item, depositSlot, false) then
        return
      end
    end
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.ExtNoEnoughSpace)
  end
end

-- Original source @InventoryLogic.lua, lines 604-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonItemDoubleClickedInWHForCarry]
InventoryLogic.CommonItemDoubleClickedInWHForCarry = function(item, curSelectDepositId)
  curSelectDepositId = setdefault(curSelectDepositId, ESlotType.MainContainer)
  if not item then
    return false
  end
  local slot = item.InSlot
  if not slot then
    return false
  end
  if slot:IsDepositorySlot() then
    if item:IsEquipableItem() then
      ItemOperaTool.DoEquipItem(item)
    else
      ItemOperaTool.DoCarryItem(item)
    end
  else
    local targetDepositSlot = Server.InventoryServer:GetSlot(curSelectDepositId)
    ItemOperaTool.DoPlaceItem(item, targetDepositSlot)
  end
end

-- Original source @InventoryLogic.lua, lines 628-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetAutoSnapSlotInWH]
InventoryLogic.GetAutoSnapSlotInWH = function(item)
  local autoSnapSlot
  local adapterFeature = item:GetFeature(EFeatureType.Adapter)
  if adapterFeature and adapterFeature:IsAdapterInGun() then
    local gid = adapterFeature:GetRootGid()
    local parentItem = Server.InventoryServer:GetItemByGid(gid)
    if parentItem and parentItem:IsInDepository() then
      autoSnapSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(item)
    else
      local curDepositId = Module.Inventory.Field:GetCurDepositId()
      autoSnapSlot = Server.InventoryServer:GetSlot(curDepositId)
    end
    return autoSnapSlot
  end
  if item:IsInDepository() then
    if item:IsEquipableItem() then
      if item:IsBullet() then
        autoSnapSlot = ItemBaseTool.GetBulletDefaultEquipSlot(item)
        if not autoSnapSlot then
          autoSnapSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(item)
        end
      else
        autoSnapSlot = Server.InventoryServer:GetEquipmentAvailableSlot(item)
      end
    else
      autoSnapSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(item)
    end
  else
    local curDepositId = Module.Inventory.Field:GetCurDepositId()
    autoSnapSlot = Server.InventoryServer:GetSlot(curDepositId)
  end
  return autoSnapSlot
end

-- Original source @InventoryLogic.lua, lines 668-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CommonBuildDragDropInfoInWH]
InventoryLogic.CommonBuildDragDropInfoInWH = function(item, itemPreview)
  local itemDragDropInfo = {
    item = item,
    itemPreview = itemPreview,
    allAvailableSlots = {},
    defaultTargetSlot = nil,
    curDepositId = Module.Inventory.Field:GetCurDepositId()
  }
  if not item then
    return itemDragDropInfo
  end
  ItemOperaTool.EnableUseCacheToSpeedUp(true)
  local allAvailableSlots = {}
  local allPlayerSlots = Server.InventoryServer:GetAllSlots(ESlotGroup.Player)
  for slotType, slot in pairs(allPlayerSlots) do
    if slot:IsEquipableSlot() or slot:IsContainerSlot() or slot:IsDepositorySlot() then
      local targetLoc
      if slot:IsEquipableSlot() then
        targetLoc = ItemLocation:NewIns()
        targetLoc:InitEquipLoc(slot)
      else
        targetLoc = slot:TryFindLocationForItem(item)
        if targetLoc == nil and not slot:IsDepositorySlot() and ItemOperaTool.TryPlaceItems({item}, slot) then
          targetLoc = ItemLocation:NewIns()
          targetLoc:Init(slot, -1, -1)
        end
      end
      if targetLoc and ItemOperaTool.VerifyItemForLocation(item, targetLoc, false) then
        if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, slot) then
          if ItemOperaTool.TryPlaceContainerItem(item, slot) then
            table.insert(allAvailableSlots, slot)
          end
        else
          table.insert(allAvailableSlots, slot)
        end
      end
    end
  end
  itemDragDropInfo.allAvailableSlots = allAvailableSlots
  ItemOperaTool.SetCacheAvailableSlotsForItem(item, allAvailableSlots)
  itemDragDropInfo.defaultTargetSlot = InventoryLogic.GetAutoSnapSlotInWH(item)
  ItemOperaTool.EnableUseCacheToSpeedUp(false)
  return itemDragDropInfo
end

-- Original source @InventoryLogic.lua, lines 723-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenDetailPanelInWH].<upvalue:fCustomCloseCallback>
InventoryLogic.OpenDetailPanelInWH = function(detailIns)
  local refItemWidget = detailIns:GetParentWidget()
  if refItemWidget then
    Module.Inventory:DoSelectItemInWH(refItemWidget, false)
  end
end

-- Original source @InventoryLogic.lua, lines 731-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateCommonDetailBtnsInWH]
InventoryLogic.CreateCommonDetailBtnsInWH = function(item, bSimplePanel)
  local btnTypeList = {}
  local isContainerItem = false
  local isPlayerEquipment = false
  local isAdapter = false
  local isExtendItem = false
  local isBlindBox = false
  local isNarrativeProps = false
  local isTreasureMap = false
  local isWeapon = false
  local isPoorWeapon = false
  local isRandomGift = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local isKeyBoxUnlockItem = false
  local inSlotType = item.InSlot and item.InSlot.SlotType or ESlotType.None
  local isSafeBox = false
  local isKeyChain = false
  local isBullet = false
  local isHongBao = false
  local isPokerBox = false
  if featureType == EFeatureType.Equipment then
    isPlayerEquipment = itemFeature:IsPlayerEquipment()
    isContainerItem = itemFeature:IsContainerItem()
    isExtendItem = itemFeature:IsExtendItem()
    isSafeBox = itemFeature:IsSafeBox()
    isKeyChain = itemFeature:IsKeyChain()
  elseif featureType == EFeatureType.Reward then
    isBlindBox = itemFeature:IsBlindBox()
    isRandomGift = itemFeature:IsRandomGift()
  elseif featureType == EFeatureType.Default then
    isNarrativeProps = itemFeature:IsNarrativeProps()
    isTreasureMap = itemFeature:IsTreasureMap()
    isHongBao = itemFeature:IsHongBao()
    isPokerBox = itemFeature:IsPokerBoxItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
    isPoorWeapon = itemFeature:IsPoorWeapon()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.KeyBoxUnlockItem then
    isKeyBoxUnlockItem = true
  elseif featureType == EFeatureType.Bullet then
    isBullet = true
  end
  local bVipExtExpire = item and item.InSlot and item.InSlot:CheckVipContainerIsExpired()
  local bIsInCollectionRoom = Module.CollectionRoom and (Module.CollectionRoom:GetIsInCollectionRoom() or Facade.UIManager:GetStackUIByUINavId(UIName2ID.CollectionRoomMainPanelNoPak) ~= nil)

  local function AddBtnTypeList(btnType, bSettlement, bVipExtExpire)
    setdefault(bSettlement, false)
    if not bSettlement and not bVipExtExpire then
      local bSkipCollectionRoom = bIsInCollectionRoom and btnType
      if bSkipCollectionRoom and btnType == Module.ItemDetail.Config.ButtonType.Sell then
        return
      end
      if bSkipCollectionRoom and btnType == Module.ItemDetail.Config.ButtonType.Carry then
        return
      end
      if btnType and btnType.btnType == Module.ItemDetail.Config.ButtonType.Sell.btnType then
        local bCansell = Server.ShopServer:CheckIsCanRecycle(item.id)
        if bCansell then
          table.insert(btnTypeList, btnType)
        end
      else
        table.insert(btnTypeList, btnType)
      end
    end
  end

  if isSafeBox then
  elseif (isWeapon or isPlayerEquipment) and not isKeyChain then
    if item and item.InSlot and item.InSlot:IsEquipContainerSlot() then
      if not ItemOperaTool.CheckIsEquippedNotEmptyContainer(item) then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
      end
    elseif item and item.InSlot and not item.InSlot:IsEquipContainerSlot() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    end
    if isWeapon then
      if bSimplePanel then
        local desc = itemFeature:GetRawDescObj()
        local curBulletId = desc:GetCurrentAmmoItemId()
        if curBulletId and curBulletId ~= 0 then
          table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.UnEquipBullet)
        end
      end
      if not ItemOperaTool.CheckRunSolChallengeMode() then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.BuyBullet, ItemOperaTool.bInSettlement, bVipExtExpire)
      end
      if isPoorWeapon then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Maintain)
      elseif not itemFeature:IsAirBrush() and not ItemOperaTool.bInSettlement and not Server.MatchServer:GetIsReadytoGo() then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Assembly, bVipExtExpire)
      end
    elseif isPlayerEquipment and (itemFeature:IsBreastPlate() or itemFeature:IsHelmet()) then
      local maxDurability = itemFeature:GetDurabilityMaxValue()
      local curDurability = itemFeature:GetDurabilityCurValue()
      if itemFeature:IsBreastPlate() and maxDurability <= itemFeature.MIN_CAN_REPAIR_DURABILITY or itemFeature:IsHelmet() and maxDurability <= 5 then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.RepairGrey, bVipExtExpire)
      elseif maxDurability > curDurability then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Repair, bVipExtExpire)
      end
    end
    if item:IsEquipped() then
      local function fUnEquipInWarehouse(item)
        local curSelectDepositId = Module.Inventory.Field:GetCurDepositId()
        
        local targetDepositSlot = Server.InventoryServer:GetSlot(curSelectDepositId)
        ItemOperaTool.DoPlaceItemByPriority(item, targetDepositSlot, true)
        Module.ItemDetail:CloseAllPopUI()
      end
      
      AddBtnTypeList({
        btnType = "UnEquip",
        fOnClick = fUnEquipInWarehouse,
        txt = Module.ItemDetail.Config.Loc.unEquip,
        pcRightIcon = InventoryLogic.GetIconList().UnEquip
      })
    else
      local targetSlot = Server.InventoryServer:GetEquipmentAvailableSlot(item)
      if targetSlot and targetSlot:GetEquipItem() then
        local copyBtnType = simpleclone(Module.ItemDetail.Config.ButtonType.Equip)
        copyBtnType.txt = Module.ItemDetail.Config.Loc.replaceExtItem
        copyBtnType.pcRightIcon = Module.ItemDetail.Config.pcRightIconList.Replace
        AddBtnTypeList(copyBtnType, nil, bVipExtExpire)
      else
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Equip)
      end
      if bSimplePanel then
        if item:IsInDepository() then
          local function fCarryBtnCallBack()
            ItemOperaTool.DoCarryItem(item)
          end
          
          AddBtnTypeList({
            btnType = "Carry",
            fOnClick = fCarryBtnCallBack,
            txt = Module.ItemDetail.Config.Loc.carry,
            pcRightIcon = InventoryLogic.GetIconList().UnEquip
          }, ItemOperaTool.bInSettlement)
        elseif item:IsInUserContainer() then
          AddBtnTypeList(InventoryLogic.GetButtonType().PutBack, ItemOperaTool.bInSettlement)
        end
      end
    end
  elseif isExtendItem then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    if 1 < curDepositNum and Facade.GameFlowManager:CheckIsInFrontEnd() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.ReplaceExtItem, bVipExtExpire)
    end
    if 0 < availableDepositNum then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipExtItem)
    end
  elseif isAdapter then
    if item:IsAdapterInGun() then
      AddBtnTypeList(InventoryLogic.GetButtonType().UnEquip)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
      if InventoryLogic.CheckIsEquippedWeapon(item) then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipAdapter, bVipExtExpire)
      else
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipAdapterGrey, bVipExtExpire)
      end
      if item:IsInUserContainer() then
        AddBtnTypeList(InventoryLogic.GetButtonType().PutBack, ItemOperaTool.bInSettlement)
      elseif IsHD() then
        AddBtnTypeList(InventoryLogic.GetButtonType().Carry, ItemOperaTool.bInSettlement)
      end
    end
  elseif isRandomGift then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Open, bVipExtExpire)
  elseif isBlindBox then
    if itemFeature:IsUndecipheredBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.PickUp)
    elseif itemFeature:IsUnableDecipherBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    elseif itemFeature:IsDecipheredBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenBlind, bVipExtExpire)
    elseif itemFeature:IsSpecialBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenBlind, bVipExtExpire)
    end
  elseif isKeyBoxUnlockItem then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Use)
  elseif isBullet then
    if bSimplePanel then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.SimpleSell, ItemOperaTool.bInSettlement)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    end
    if 1 < item.num then
      if bSimplePanel then
        AddBtnTypeList(InventoryLogic.GetButtonType().FastSplit, nil, bVipExtExpire)
      else
        AddBtnTypeList(InventoryLogic.GetButtonType().Split, nil, bVipExtExpire)
      end
    end
    if item:IsInDepository() then
      if IsHD() then
        AddBtnTypeList(InventoryLogic.GetButtonType().Carry, ItemOperaTool.bInSettlement)
      end
    else
      AddBtnTypeList(InventoryLogic.GetButtonType().PutBack, ItemOperaTool.bInSettlement)
    end
  elseif isHongBao then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenRedEnvelope, ItemOperaTool.bInSettlement)
  elseif isPokerBox then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenPokerBox, ItemOperaTool.bInSettlement)
    if item:IsInUserContainer() then
      AddBtnTypeList(InventoryLogic.GetButtonType().PutBack, ItemOperaTool.bInSettlement)
    elseif IsHD() then
      AddBtnTypeList(InventoryLogic.GetButtonType().Carry, ItemOperaTool.bInSettlement)
    end
  elseif isKeyChain then
  else
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Sell, ItemOperaTool.bInSettlement)
    if 1 < item.num then
      if bSimplePanel then
        AddBtnTypeList(InventoryLogic.GetButtonType().FastSplit, nil, bVipExtExpire)
      else
        AddBtnTypeList(InventoryLogic.GetButtonType().Split, nil, bVipExtExpire)
      end
    end
    if item:IsInUserContainer() or inSlotType == ESlotType.Medicine then
      AddBtnTypeList(InventoryLogic.GetButtonType().PutBack, ItemOperaTool.bInSettlement)
    elseif IsHD() then
      AddBtnTypeList(InventoryLogic.GetButtonType().Carry, ItemOperaTool.bInSettlement)
    end
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() and not ItemOperaTool.CheckRunSolChallengeMode() then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.RelatedSearch)
  end
  return btnTypeList
end

-- Original source @InventoryLogic.lua, lines 1024-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateCommonFoldDetailBtnsInWH]
InventoryLogic.CreateCommonFoldDetailBtnsInWH = function(item)
  local btnTypeList = {}
  local isContainerItem = false
  local isPlayerEquipment = false
  local isAdapter = false
  local isExtendItem = false
  local isBlindBox = false
  local isNarrativeProps = false
  local isTreasureMap = false
  local isWeapon = false
  local isPoorWeapon = false
  local isRandomGift = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local isKeyBoxUnlockItem = false
  local inSlotType = item.InSlot and item.InSlot.SlotType or ESlotType.None
  local isSafeBox = false
  local isKeyChain = false
  local isBullet = false
  local isHealth = false
  local isKey = false
  local isCollect = false
  local isArchiveItem = false
  local isPlayerArchiveItem = false
  if featureType == EFeatureType.Equipment then
    isPlayerEquipment = itemFeature:IsPlayerEquipment()
    isContainerItem = itemFeature:IsContainerItem()
    isExtendItem = itemFeature:IsExtendItem()
    isSafeBox = itemFeature:IsSafeBox()
    isKeyChain = itemFeature:IsKeyChain()
  elseif featureType == EFeatureType.Reward then
    isBlindBox = itemFeature:IsBlindBox()
    isRandomGift = itemFeature:IsRandomGift()
  elseif featureType == EFeatureType.Default then
    isNarrativeProps = itemFeature:IsNarrativeProps()
    isTreasureMap = itemFeature:IsTreasureMap()
    isCollect = itemFeature:IsCollectableItem()
    isArchiveItem = itemFeature:IsArchiveItem()
    isPlayerArchiveItem = itemFeature:IsPlayerArchiveItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
    isPoorWeapon = itemFeature:IsPoorWeapon()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.KeyBoxUnlockItem then
    isKeyBoxUnlockItem = true
  elseif featureType == EFeatureType.Bullet then
    isBullet = true
  elseif featureType == EFeatureType.Health then
    isHealth = true
  elseif featureType == EFeatureType.Key then
    isKey = true
  end
  local bVipExtExpire = item and item.InSlot and item.InSlot:CheckVipContainerIsExpired()

  local function AddBtnTypeList(btnType, bSettlement, bVipExtExpire)
    setdefault(bSettlement, false)
    if not bSettlement and not bVipExtExpire then
      table.insert(btnTypeList, btnType)
    end
  end

  if isSafeBox then
  elseif (isWeapon or isPlayerEquipment) and not isKeyChain then
    if item and item.InSlot and item.InSlot:IsEquipContainerSlot() then
      if not ItemOperaTool.CheckIsEquippedNotEmptyContainer(item) then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
      end
    elseif item and item.InSlot and not item.InSlot:IsEquipContainerSlot() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
    end
    if item:IsEquipped() then
      local function fUnEquipInWarehouse(item)
        local curSelectDepositId = Module.Inventory.Field:GetCurDepositId()
        
        local targetDepositSlot = Server.InventoryServer:GetSlot(curSelectDepositId)
        ItemOperaTool.DoPlaceItem(item, targetDepositSlot, true)
        Module.ItemDetail:CloseAllPopUI()
      end
      
      AddBtnTypeList({
        btnType = "UnEquip",
        fOnClick = fUnEquipInWarehouse,
        txt = Module.ItemDetail.Config.Loc.unEquip,
        pcRightIcon = InventoryLogic.GetIconList().UnEquip
      })
    else
      local targetSlot = Server.InventoryServer:GetEquipmentAvailableSlot(item)
      if targetSlot and targetSlot:GetEquipItem() then
        local copyBtnType = simpleclone(Module.ItemDetail.Config.ButtonType.Equip)
        copyBtnType.txt = Module.ItemDetail.Config.Loc.replaceExtItem
        copyBtnType.pcRightIcon = Module.ItemDetail.Config.pcRightIconList.Replace
        AddBtnTypeList(copyBtnType, nil, bVipExtExpire)
      else
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Equip)
      end
    end
    if isWeapon then
      local desc = itemFeature:GetRawDescObj()
      local curBulletId = desc:GetCurrentAmmoItemId()
      if curBulletId and curBulletId ~= 0 then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.UnEquipBullet)
      end
      if isPoorWeapon then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Maintain, nil, bVipExtExpire)
      end
    elseif isPlayerEquipment and (itemFeature:IsBreastPlate() or itemFeature:IsHelmet()) then
      local maxDurability = itemFeature:GetDurabilityMaxValue()
      local curDurability = itemFeature:GetDurabilityCurValue()
      if maxDurability > curDurability and (itemFeature:IsBreastPlate() and maxDurability > itemFeature.MIN_CAN_REPAIR_DURABILITY or itemFeature:IsHelmet() and 5 < maxDurability) then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Repair)
      else
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
      end
    end
    if item.InSlot and not item.InSlot:IsEquipContainerSlot() then
      if isPlayerEquipment and (itemFeature:IsBreastPlate() or itemFeature:IsHelmet()) then
      else
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
      end
    else
      loginfo("item.InSlot is nil")
    end
  elseif isExtendItem then
    local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    if 0 < availableDepositNum then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipExtItem)
    elseif 1 < curDepositNum and Facade.GameFlowManager:CheckIsInFrontEnd() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.ReplaceExtItem, nil, bVipExtExpire)
    end
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isAdapter then
    if not ItemOperaTool.CheckRunSolChallengeMode() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.RelatedSearch, ItemOperaTool.bInSettlement)
    end
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isRandomGift then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Open)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isBlindBox then
    if itemFeature:IsUndecipheredBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.PickUp)
    elseif itemFeature:IsUnableDecipherBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
    elseif itemFeature:IsDecipheredBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenBlind)
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
    elseif itemFeature:IsSpecialBrick() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenBlind)
    end
  elseif isKeyBoxUnlockItem then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Use)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isBullet then
    if 1 < item.num then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldFastSplit, nil, bVipExtExpire)
    end
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isHealth then
    if item:IsInUserContainer() or inSlotType == ESlotType.Medicine then
      AddBtnTypeList(InventoryLogic.GetButtonType().PutBack, ItemOperaTool.bInSettlement)
    else
      AddBtnTypeList(InventoryLogic.GetButtonType().Carry, ItemOperaTool.bInSettlement)
    end
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isKey then
    if Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Inventory:CheckRunWarehouseLogic() then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.PlaceOfUse)
    end
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isCollect then
    if Facade.GameFlowManager:CheckIsInFrontEnd() then
      if 1 < item.num then
        AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldFastSplit, nil, bVipExtExpire)
      else
        local allUsePlaceInfo = {}
        local haveUsePlace = false
        ItemDetailLogic.InitUsePlace(item, allUsePlaceInfo)
        for _, sourceInfo in ipairs(allUsePlaceInfo) do
          if 0 < #sourceInfo.dataList then
            haveUsePlace = true
            break
          end
        end
        if haveUsePlace then
          AddBtnTypeList(Module.ItemDetail.Config.ButtonType.UsePlaceOnFold)
        end
      end
    end
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isArchiveItem or isPlayerArchiveItem then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  elseif isKeyChain then
  else
    if 1 < item.num then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldFastSplit, nil, bVipExtExpire)
    end
    if item:IsInUserContainer() or inSlotType == ESlotType.Medicine then
      AddBtnTypeList(InventoryLogic.GetButtonType().PutBack, ItemOperaTool.bInSettlement)
    else
      AddBtnTypeList(InventoryLogic.GetButtonType().Carry, ItemOperaTool.bInSettlement)
    end
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.FoldSell, ItemOperaTool.bInSettlement)
  end
  return btnTypeList
end

-- Original source @InventoryLogic.lua, lines 1249-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateTransItemBtnListInWH]
InventoryLogic.CreateTransItemBtnListInWH = function(item)
  if IsHD() or not item then
    return {}
  end
  local btnTypeList = {}
  local isAdapter = false
  local isBlindBox = false
  local isWeapon = false
  local isPoorWeapon = false
  local isRandomGift = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local isKeyChain = false
  local isBullet = false
  local isKey = false
  local isHealth = false
  local isCollectableItem = false
  local isChest = false
  local isHelmet = false
  local isBreastPlate = false
  local isBag = false
  if featureType == EFeatureType.Equipment then
    isKeyChain = itemFeature:IsKeyChain()
    isChest = itemFeature:IsChestHanging()
    isHelmet = itemFeature:IsHelmet()
    isBreastPlate = itemFeature:IsBreastPlate()
    isBag = itemFeature:IsBag()
  elseif featureType == EFeatureType.Reward then
    isBlindBox = itemFeature:IsBlindBox()
    isRandomGift = itemFeature:IsRandomGift()
  elseif featureType == EFeatureType.Default then
    isCollectableItem = itemFeature:IsCollectableItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
    isPoorWeapon = itemFeature:IsPoorWeapon()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.Bullet then
    isBullet = true
  elseif featureType == EFeatureType.Health then
    isHealth = true
  elseif featureType == EFeatureType.Key then
    isKey = true
  end

  local function AddBtnTypeList(btnType)
    local data = {}
    data.item = item
    data.transBtnType = btnType
    table.insert(btnTypeList, data)
  end

  local bInChest = item.InSlot and item.InSlot.SlotType == ESlotType.ChestHangingContainer
  local bInPocket = item.InSlot and item.InSlot.SlotType == ESlotType.Pocket
  local bInBag = item.InSlot and item.InSlot.SlotType == ESlotType.BagContainer
  local bInSafeBox = item.InSlot and item.InSlot.SlotType == ESlotType.SafeBoxContainer
  local bHasBag = Server.InventoryServer:GetBagItem()
  if isWeapon or isPoorWeapon then
    if not bInChest and not bInPocket then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
    end
    if not bInBag and bHasBag then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
    end
  elseif isKey then
    if item.InSlot and item.InSlot.SlotType == ESlotType.KeyChainContainer then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
      if bHasBag then
        AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
      end
    else
      if not bInChest and not bInPocket then
        AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
      end
      if not bInBag and bHasBag then
        AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
      end
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToCardBag)
    end
  elseif isAdapter then
    if not bInChest and not bInPocket then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
    end
    if not bInBag and bHasBag then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
    end
  elseif isBullet or isHealth or isCollectableItem then
    if not bInChest and not bInPocket then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
    end
    if not bInBag and bHasBag then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
    end
    if not bInSafeBox then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToSafebox)
    end
  elseif isChest then
    if item.InSlot and item.InSlot.SlotType ~= ESlotType.ChestHanging and not bInChest and not bInPocket then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
    end
    if not bInBag and bHasBag then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
    end
  elseif isBag then
    if not bInChest and not bInPocket then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
    end
    if item.InSlot and item.InSlot.SlotType ~= ESlotType.Bag and not bInBag and bHasBag then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
    end
  elseif isHelmet or isBreastPlate then
    if not bInChest and not bInPocket then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToChestOrPocket)
    end
    if not bInBag and bHasBag then
      AddBtnTypeList(Module.ItemDetail.Config.TransBtnType.ToBag)
    end
  end
  return btnTypeList
end

-- Original source @InventoryLogic.lua, lines 1384-1428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenDetailPanelInWH]
InventoryLogic.OpenDetailPanelInWH__L1384_1428 = function(item, refWidget, bShowItemDetialBtn)
  local btnTypeList
  if Module.ItemDetail:CanOpenFoldDetail() then
    btnTypeList = InventoryLogic.CreateCommonFoldDetailBtnsInWH(item)
  else
    btnTypeList = InventoryLogic.CreateCommonDetailBtnsInWH(item)
  end
  local transBtnList = InventoryLogic.CreateTransItemBtnListInWH(item)
  if bShowItemDetialBtn == false then
    transBtnList = nil
  end
  bShowItemDetialBtn = setdefault(bShowItemDetialBtn, 0 < #btnTypeList)
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Weapon and itemFeature:IsKnife() then
    bShowItemDetialBtn = false
  end

  local function fOnWarehouseDetailPanelLoaded(detailIns)
    if detailIns then
      detailIns:IgnoreWidgetOnBtnUp(refWidget)
      detailIns:SetCustomClosePanelLogic(fCustomCloseCallback)
      if not Module.ItemDetail:CanOpenFoldDetail() then
        detailIns:SetHideInDraging(true)
        detailIns:SetAdapterDragState(true)
        detailIns:SetAdapterTipsShowButtonState(true)
        detailIns:SetAdapterFastUnequipState(true)
        if bShowItemDetialBtn == false then
          detailIns:SetAdapterTipsShowButtonState(false)
          detailIns:SetAdapterFastUnequipState(false)
          detailIns:SetWeaponBulletUnEquipVisible(false)
        end
      end
    end
  end

  LogAnalysisTool.SetCurHaveItemDetailUI(LogAnalysisTool.EItemDetailFromUIType.Inventory)
  Module.ItemDetail:OpenItemDetailPanel(item, refWidget, false, bShowItemDetialBtn, btnTypeList, nil, fOnWarehouseDetailPanelLoaded, nil, nil, nil, transBtnList, nil, true)
end

-- Original source @InventoryLogic.lua, lines 1430-1433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CloseDetailPanelInWH]
InventoryLogic.CloseDetailPanelInWH = function(bOnlyTop, bCloseSimpleBtnPanel)
  bOnlyTop = setdefault(bOnlyTop, true)
  Module.ItemDetail:CloseItemDetailPanel(0, bOnlyTop, bCloseSimpleBtnPanel)
end

-- Original source @InventoryLogic.lua, lines 1435-1489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateSimpleBtenList]
InventoryLogic.CreateSimpleBtenList = function(item)
  local btnTypeList = InventoryLogic.CreateCommonDetailBtnsInWH(item, true)

  local function AddBtnTypeList(btnType, index)
    index = setdefault(index, 1)
    table.insert(btnTypeList, index, btnType)
  end

  if Module.ItemDetail:IsShowLabelMarkBtn(item) then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.LabelMark)
  end
  AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenDetailPanel)
  local itemSlot = item and item.InSlot
  if Facade.GameFlowManager:CheckIsInFrontEnd() and not itemSlot:CheckVipContainerIsExpired() then
    local allSourceInfo = {}
    local allUsePlaceInfo = {}
    local haveSource = false
    local haveUsePlace = false
    ItemDetailLogic.InitSource(item, allSourceInfo)
    ItemDetailLogic.InitUsePlace(item, allUsePlaceInfo)
    for _, sourceInfo in ipairs(allSourceInfo) do
      if #sourceInfo.dataList > 0 then
        haveSource = true
        break
      end
    end
    for _, sourceInfo in ipairs(allUsePlaceInfo) do
      if #sourceInfo.dataList > 0 then
        haveUsePlace = true
        break
      end
    end
    if haveSource then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Source)
    end
    if haveUsePlace then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.UsePlace)
    end
  end
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Key and (Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Inventory:CheckRunWarehouseLogic()) then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.PlaceOfUse)
  end
  return btnTypeList
end

-- Original source @InventoryLogic.lua, lines 1491-1516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenSimpleBtnListPanelInWH]
InventoryLogic.OpenSimpleBtnListPanelInWH = function(refWidget, alignPosition)
  local item = refWidget.item
  local btnTypeList = InventoryLogic.CreateSimpleBtenList(item)
  local customData = {itemWidget = refWidget}

  local function fCustomCloseCallback()
    if Module.Inventory.Field.bInDetailPanel then
      Module.Inventory.Field:SetIsInDetailPanel(false)
      return
    end
    if refWidget then
      Module.Inventory:DoSelectItemInWH(refWidget, false)
    end
  end

  Module.ItemDetail:OpenSimpleBtnListPanel(item, btnTypeList, alignPosition, fCustomCloseCallback, nil, customData)
end

-- Original source @InventoryLogic.lua, lines 1518-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CloseSimpleBtnListPanelInWH]
InventoryLogic.CloseSimpleBtnListPanelInWH = function()
  Module.ItemDetail:CloseSimpleBtnListPanel()
end

-- Original source @InventoryLogic.lua, lines 1524-1626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateTransferItemBtnList]
InventoryLogic.CreateTransferItemBtnList = function(item)
  if not item.InSlot then
    return
  end
  if not IsHD() then
    return
  end
  local isAdapter = false
  local isBlindBox = false
  local isWeapon = false
  local isPoorWeapon = false
  local isRandomGift = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local isKeyChain = false
  local isBullet = false
  local isKey = false
  local isHealth = false
  local isCollectableItem = false
  local isChest = false
  local isHelmet = false
  local isBreastPlate = false
  local isBag = false
  if featureType == EFeatureType.Equipment then
    isKeyChain = itemFeature:IsKeyChain()
    isChest = itemFeature:IsChestHanging()
    isHelmet = itemFeature:IsHelmet()
    isBreastPlate = itemFeature:IsBreastPlate()
    isBag = itemFeature:IsBag()
  elseif featureType == EFeatureType.Reward then
    isBlindBox = itemFeature:IsBlindBox()
    isRandomGift = itemFeature:IsRandomGift()
  elseif featureType == EFeatureType.Default then
    isCollectableItem = itemFeature:IsCollectableItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
    isPoorWeapon = itemFeature:IsPoorWeapon()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.Bullet then
    isBullet = true
  elseif featureType == EFeatureType.Health then
    isHealth = true
  elseif featureType == EFeatureType.Key then
    isKey = true
  end
  local btnTypeList = {}

  local function AddBtnTypeList(btnType, isRec)
    isRec = setdefault(isRec, false)
    local copyBtnType = simpleclone(btnType)
    copyBtnType.isRec = isRec
    table.insert(btnTypeList, copyBtnType)
  end

  local itemNeedTransferType = Module.CommonWidget:GetItemNeedTransferType(item)
  if itemNeedTransferType == Module.CommonWidget.Config.EItemTransferType.None then
    return nil
  end
  local MainWeaponTypes = {
    ItemConfig.EWeaponItemType.Rifle,
    ItemConfig.EWeaponItemType.Submachine,
    ItemConfig.EWeaponItemType.Shotgun,
    ItemConfig.EWeaponItemType.LightMachine,
    ItemConfig.EWeaponItemType.PrecisionShootingRifle,
    ItemConfig.EWeaponItemType.Sniper
  }
  local bIsMainWeaponItem = false
  if isWeapon then
    bIsMainWeaponItem = table.contains(MainWeaponTypes, item.itemSubType)
  end
  if bIsMainWeaponItem then
    local mainWeaponLeftSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft)
    local mainWeaponRightSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight)
    if mainWeaponLeftSlot and mainWeaponLeftSlot:GetEquipItem() ~= nil then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.ReplaceMainWeaponLeft)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipMainWeaponLeft)
    end
    if mainWeaponRightSlot and mainWeaponRightSlot:GetEquipItem() ~= nil then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.ReplaceMainWeaponRight)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipMainWeaponRight)
    end
  else
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToChestOrPocket)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToBag)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToCardBag)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToSafeBox)
  end
  return btnTypeList
end

-- Original source @InventoryLogic.lua, lines 1628-1652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenTransferItemBtnListPanelInWH]
InventoryLogic.OpenTransferItemBtnListPanelInWH = function(refWidget, alignPosition)
  local item = refWidget.item
  local btnTypeList = InventoryLogic.CreateTransferItemBtnList(item)
  if btnTypeList == nil then
    Module.CommonWidget:SetOpenedPopItemView(nil)
    return
  end

  local function OpenTransferItemBtnListPanel()
    local function fCustomCloseCallback()
      if refWidget then
        Module.Looting:DoSelectItem(refWidget, false)
      end
    end
    
    local customData = {itemWidget = refWidget}
    Module.ItemDetail:OpenTransferItemBtnListPanel(item, btnTypeList, alignPosition, fCustomCloseCallback, nil, customData)
  end

  OpenTransferItemBtnListPanel()
end

-- Original source @InventoryLogic.lua, lines 1659-1663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenItemSplitPanel]
InventoryLogic.OpenItemSplitPanel = function(item, parentWidget)
  if item and item.num > 1 then
    Module.ItemDetail:OpenItemSplitPanel(item, parentWidget)
  end
end

-- Original source @InventoryLogic.lua, lines 1667-1701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateInteractionBtn]
InventoryLogic.CreateInteractionBtn = function(item)
  local btnTypeList = {}
  local bIsWeaponRackPanel = ItemOperaTool.CheckIsWeaponRackPanel()
  if bIsWeaponRackPanel then
    if item:IsWeapon() then
      if item:IsCollectionCabinetItem() then
        table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.CollectionRoomUnLoad)
      else
        table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.CollectionRoomPutIn)
        table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.Assembly)
      end
      table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.RelatedSearch)
    end
  elseif ItemOperaTool.ItemCanPutInDIYCabinet(item) then
    if item:IsCollectionCabinetItem() then
      table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.CollectionRoomUnLoad)
    else
      table.insert(btnTypeList, Module.ItemDetail.Config.ButtonType.CollectionRoomPutIn)
    end
  end
  return btnTypeList
end

-- Original source @InventoryLogic.lua, lines 1703-1722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenDetailPanelInCollectionRoom]
InventoryLogic.OpenDetailPanelInCollectionRoom = function(item, refWidget, bShowItemDetialBtn)
  if not Module.CollectionRoom:GetRackDepositIsVisible() then
    Module.CollectionRoom.Config.Events.evtExpandRackDeposit:Invoke(true)
    return
  end
  local btnTypeList = InventoryLogic.CreateInteractionBtn(item)
  bShowItemDetialBtn = setdefault(bShowItemDetialBtn, 0 < #btnTypeList)

  local function fOnWarehouseDetailPanelLoaded(detailIns)
    if detailIns then
      local function fCallback(detail)
        Timer.DelayCall(0.1, fCustomCloseCallback, self, detail)
      end
      
      detailIns:SetCustomClosePanelLogic(fCallback)
    end
  end

  Module.ItemDetail:OpenItemDetailPanel(item, refWidget, false, bShowItemDetialBtn, btnTypeList, nil, fOnWarehouseDetailPanelLoaded, nil, nil, nil, nil, nil, true)
end

-- Original source @InventoryLogic.lua, lines 1724-1778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CreateSimpleListInCollectionRoom]
InventoryLogic.CreateSimpleListInCollectionRoom = function(item)
  local btnTypeList = InventoryLogic.CreateInteractionBtn(item)

  local function AddBtnTypeList(btnType, index)
    index = setdefault(index, 1)
    table.insert(btnTypeList, index, btnType)
  end

  if Module.ItemDetail:IsShowLabelMarkBtn(item) then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.LabelMark)
  end
  AddBtnTypeList(Module.ItemDetail.Config.ButtonType.OpenDetailPanel)
  local itemSlot = item and item.InSlot
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    local allSourceInfo = {}
    local allUsePlaceInfo = {}
    local haveSource = false
    local haveUsePlace = false
    ItemDetailLogic.InitSource(item, allSourceInfo)
    ItemDetailLogic.InitUsePlace(item, allUsePlaceInfo)
    for _, sourceInfo in ipairs(allSourceInfo) do
      if #sourceInfo.dataList > 0 then
        haveSource = true
        break
      end
    end
    for _, sourceInfo in ipairs(allUsePlaceInfo) do
      if #sourceInfo.dataList > 0 then
        haveUsePlace = true
        break
      end
    end
    if haveSource then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.Source)
    end
    if haveUsePlace then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.UsePlace)
    end
  end
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Key and (Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Inventory:CheckRunWarehouseLogic()) then
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.PlaceOfUse)
  end
  return btnTypeList
end

-- Original source @InventoryLogic.lua, lines 1780-1798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenSimpleListPanelInCollectionRoom]
InventoryLogic.OpenSimpleListPanelInCollectionRoom = function(refWidget, alignPosition)
  local item = refWidget.item
  local btnTypeList = InventoryLogic.CreateSimpleListInCollectionRoom(item)
  local customData = {itemWidget = refWidget}

  local function fCustomCloseCallback()
    if Module.Inventory.Field.bInDetailPanel then
      Module.Inventory.Field:SetIsInDetailPanel(false)
      return
    end
    if refWidget then
      Module.Inventory:DoSelectItemInWH(refWidget, false)
    end
  end

  Module.ItemDetail:OpenSimpleBtnListPanel(item, btnTypeList, alignPosition, fCustomCloseCallback, nil, customData)
end

-- Original source @InventoryLogic.lua, lines 1806-1808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:ShowExtArrangeWindow]
InventoryLogic.ShowExtArrangeWindow = function(refExtItemId)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseArrangeWindow, nil, nil, refExtItemId)
end

-- Original source @InventoryLogic.lua, lines 1811-1842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:ShowFirstTimeEquipExtItemConfirmWindow]
InventoryLogic.ShowFirstTimeEquipExtItemConfirmWindow = function(item)
  local extItemId = item.id
  local extBoxDesc = ItemConfigTool.GetExtentionBoxDescRowById(extItemId)
  if not extBoxDesc then
    return
  end
  local itemSubType = ItemHelperTool.GetSubTypeById(extItemId)
  local subText = InventoryConfig.MapExtType2FirstTimeEquipTip[itemSubType]
  if not subText then
    return
  end
  local tip = string.format(InventoryConfig.Loc.WarehouseFirstEquipExtBoxTip, subText)

  local function fOnConfirm()
    local refExtId = item.InSlot.SlotType
    local refDepositId = Server.InventoryServer:GetDepositIdByExtId(refExtId)
    local depositSortClassTable = Facade.TableManager:GetTable("DepositSortClass")
    local forceExtFirstCls = {}
    for k, row in pairs(depositSortClassTable) do
      table.insert(forceExtFirstCls, tonumber(k))
    end
    Server.InventoryServer:DoSortSlots({
      ESlotType.MainContainer,
      refDepositId
    }, nil, forceExtFirstCls)
  end

  Module.CommonTips:ShowConfirmWindow(tip, fOnConfirm)
end

-- Original source @InventoryLogic.lua, lines 1855-1862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetSortClassRowById]
InventoryLogic.GetSortClassRowById = function(sortClassId)
  if type(sortClassId) == "number" then
    sortClassId = tostring(sortClassId)
  end
  local sortClsTable = Facade.TableManager:GetTable("DepositSortClass")
  return sortClsTable[sortClassId]
end

-- Original source @InventoryLogic.lua, lines 1864-1891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetFilterFunctionBySortClassId]
InventoryLogic.GetFilterFunctionBySortClassId = function(sortClassId)
  if sortClassId == eDepositSortClass.none then
    local function fFilterFunc(item)
      return true
    end
    
    return fFilterFunc
  end
  local row = InventoryLogic.GetSortClassRowById(sortClassId)
  if row then
    local types = row.ItemTypeID
    local tmpSlotConfig = SlotConfig:NewIns(ESlotType.None)
    for _, type in ipairs(types) do
      tmpSlotConfig:AddSingle(type, nil, false)
    end
    
    local function fFilterFunc(item)
      return tmpSlotConfig:CheckItemFit(item.id)
    end
    
    return fFilterFunc
  end
  return nil
end

-- Original source @InventoryLogic.lua, lines 1893-1910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:StartExtItemReplacement]
InventoryLogic.StartExtItemReplacement = function(extItem)
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  if 1 < curDepositNum then
    InventoryLogic.OpenExtReplaceSelectionWindow(extItem)
  end
end

-- Original source @InventoryLogic.lua, lines 1914-1970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:StartExtItemReplacementInvalidation]
InventoryLogic.StartExtItemReplacementInvalidation = function(extItem, targetExtSlot, bShowTips)
  local replaceItem = targetExtSlot and targetExtSlot:GetEquipItem()
  local canReplace = InventoryLogic.CheckExtItemReplacable(extItem, replaceItem)
  if not canReplace then
    if bShowTips then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.OnlySameTypeExtItemCanReplace)
    end
    return false
  end

  local function fOnServerCheckRes(res)
    if res.result == 0 then
      if res.can_be_replaced then
        local srcConfig = ItemConfigTool.GetExtentionBoxDescRowById(extItem.id)
        local targetConfig = ItemConfigTool.GetExtentionBoxDescRowById(replaceItem.id)
        ensure(srcConfig and targetConfig)
        local srcCapacity = srcConfig.GainPosLength * srcConfig.GainPosWidth
        local targetCapacity = targetConfig.GainPosLength * targetConfig.GainPosWidth
        if srcCapacity > targetCapacity then
          ItemOperaTool.DoEquipExtItem(extItem, targetExtSlot, bShowTips)
        else
          local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
          if bReady then
            if readyState == 1 then
              Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.MatchingText)
            elseif readyState == 2 then
              Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
            end
          else
            InventoryLogic.OpenExtReplaceConfirmWindow(extItem, replaceItem)
          end
        end
      elseif bShowTips then
        Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseCapacityNotEnoughAfterReplaceExtItem)
      end
    elseif res.result == -1 then
    elseif bShowTips then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseCapacityNotEnoughAfterReplaceExtItem)
    end
  end

  Server.InventoryServer:ReqServerToCheckExtReplacementValid(extItem, targetExtSlot, fOnServerCheckRes)
  return true
end

-- Original source @InventoryLogic.lua, lines 1974-2002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckExtItemReplacable]
InventoryLogic.CheckExtItemReplacable = function(srcItem, targetItem)
  if not srcItem or not targetItem then
    return false
  end
  local srcEquipmentFeature = srcItem:GetFeature(EFeatureType.Equipment)
  local targetEquipmentFeature = targetItem:GetFeature(EFeatureType.Equipment)
  local bAllAreExtItems = true
  bAllAreExtItems = bAllAreExtItems and srcEquipmentFeature and srcEquipmentFeature:IsExtendItem()
  bAllAreExtItems = bAllAreExtItems and targetEquipmentFeature and targetEquipmentFeature:IsExtendItem()
  if not bAllAreExtItems then
    return false
  end
  if targetItem.InSlot.SlotType == ESlotType.ExtensionVIP then
    return false
  end
  local subType1 = ItemHelperTool.GetSubTypeById(srcItem.id)
  local subType2 = ItemHelperTool.GetSubTypeById(targetItem.id)
  if subType1 == subType2 or subType1 == InventoryConfig.EExtItemType.AllBox then
    return true
  end
  return false
end

-- Original source @InventoryLogic.lua, lines 2004-2011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenExtReplaceSelectionWindow]
InventoryLogic.OpenExtReplaceSelectionWindow = function(extItem)
  if IsHD() then
    Module.Inventory.Config.Events.evtEnterReplaceExtPanel:Invoke(true, extItem)
  else
    Module.Inventory.Config.Events.evtEnterReplaceExtPanel:Invoke(true, extItem)
  end
end

-- Original source @InventoryLogic.lua, lines 2013-2015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:OpenExtReplaceConfirmWindow]
InventoryLogic.OpenExtReplaceConfirmWindow = function(extItem, targetExtItem)
  Facade.UIManager:AsyncShowUI(UIName2ID.ExtReplaceConfirmWindow, nil, nil, extItem, targetExtItem)
end

-- Original source @InventoryLogic.lua, lines 2018-2028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:ClearExtExChangeRedPoint]
InventoryLogic.ClearExtExChangeRedPoint = function(extItemID)
  local extInfoList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.ExtIDByShop, 1)
  if extInfoList and extItemID then
    for index, extID in pairs(extInfoList) do
      if tonumber(extID) == extItemID then
        table.remove(extInfoList, index)
      end
    end
  end
  Server.TipsRecordServer:SetArray(Server.TipsRecordServer.keys.ExtIDByShop, extInfoList)
end

-- Original source @InventoryLogic.lua, lines 2033-2060.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckWarehouseHasExpiredItem]
InventoryLogic.CheckWarehouseHasExpiredItem = function()
  for _, item in Server.InventoryServer:GetItemsIterator() do
    if ItemHelperTool.IsExpiredByItemBase(item) then
      return true
    end
  end
  return false
end

-- Original source @InventoryLogic.lua, lines 2064-2074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetAllExpiredItems]
InventoryLogic.GetAllExpiredItems = function()
  local expiredItems = {}
  for _, item in Server.InventoryServer:GetItemsIterator() do
    if (item:IsInDepository() or item:IsInUserContainer()) and ItemHelperTool.IsExpiredByItemBase(item) then
      table.insert(expiredItems, item)
    end
  end
  return expiredItems
end

-- Original source @InventoryLogic.lua, lines 2079-2087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetWishList]
InventoryLogic.GetWishList = function(sortIndex)
  local allItemMarkProps = Server.InventoryServer:GetAllItemMarkProps()
  local wishList = table.tolist(allItemMarkProps) or {}
  if sortIndex then
    Module.Inventory.Field:SetWishSortIndex(sortIndex)
    InventoryLogic.SortWishList(wishList, sortIndex)
  end
  return wishList
end

-- Original source @InventoryLogic.lua, lines 2089-2167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:SortWishList]
InventoryLogic.SortWishList = function(wishList, sortIndex)
  if sortIndex == InventoryConfig.EWishSortType.TimeAsc then
    table.sort(wishList, function(a, b)
      if a.change_time ~= b.change_time then
        return a.change_time < b.change_time
      elseif a.mark_num ~= b.mark_num then
        local aNum = a.mark_num == -1 and math.huge or a.mark_num
        local bNum = b.mark_num == -1 and math.huge or b.mark_num
        return aNum > bNum
      else
        local aQuality = ItemConfigTool.GetItemConfigById(a.prop.id).Quality
        local bQuality = ItemConfigTool.GetItemConfigById(b.prop.id).Quality
        if aQuality ~= bQuality then
          return aQuality > bQuality
        end
      end
    end)
  elseif sortIndex == InventoryConfig.EWishSortType.TimeDesc then
    table.sort(wishList, function(a, b)
      if a.change_time ~= b.change_time then
        return a.change_time > b.change_time
      elseif a.mark_num ~= b.mark_num then
        local aNum = a.mark_num == -1 and math.huge or a.mark_num
        local bNum = b.mark_num == -1 and math.huge or b.mark_num
        return aNum > bNum
      else
        local aQuality = ItemConfigTool.GetItemConfigById(a.prop.id).Quality
        local bQuality = ItemConfigTool.GetItemConfigById(b.prop.id).Quality
        if aQuality ~= bQuality then
          return aQuality > bQuality
        end
      end
    end)
  elseif sortIndex == InventoryConfig.EWishSortType.NumAsc then
    table.sort(wishList, function(a, b)
      if a.mark_num ~= b.mark_num then
        local aNum = a.mark_num == -1 and math.huge or a.mark_num
        local bNum = b.mark_num == -1 and math.huge or b.mark_num
        return aNum < bNum
      elseif a.change_time ~= b.change_time then
        return a.change_time > b.change_time
      else
        local aQuality = ItemConfigTool.GetItemConfigById(a.prop.id).Quality
        local bQuality = ItemConfigTool.GetItemConfigById(b.prop.id).Quality
        if aQuality ~= bQuality then
          return aQuality > bQuality
        end
      end
    end)
  elseif sortIndex == InventoryConfig.EWishSortType.NumDesc then
    table.sort(wishList, function(a, b)
      if a.mark_num ~= b.mark_num then
        local aNum = a.mark_num == -1 and math.huge or a.mark_num
        local bNum = b.mark_num == -1 and math.huge or b.mark_num
        return aNum > bNum
      elseif a.change_time ~= b.change_time then
        return a.change_time > b.change_time
      else
        local aQuality = ItemConfigTool.GetItemConfigById(a.prop.id).Quality
        local bQuality = ItemConfigTool.GetItemConfigById(b.prop.id).Quality
        if aQuality ~= bQuality then
          return aQuality > bQuality
        end
      end
    end)
  end
end

-- Original source @InventoryLogic.lua, lines 2177-2228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckWishNeedItemInfos]
InventoryLogic.CheckWishNeedItemInfos = function(param, wishNeedItemInfos)
  local function GetItemNumById(id)
    local itemMainType = ItemHelperTool.GetMainTypeById(id)
    
    if itemMainType == EItemType.Weapon then
      local recId = WeaponHelperTool.GetRecIdByWeaponPresetId(id)
      return Server.InventoryServer:GetItemNumById(recId)
    else
      return Server.InventoryServer:GetItemNumById(id)
    end
  end

  local bHasBeenClicked = Server.InventoryServer:CheckAddButtonStatus(param)
  local wishBtnStatus = EWishBtnStatus.Hide
  if bHasBeenClicked then
    for _, wishNeedItemInfo in ipairs(wishNeedItemInfos) do
      local id = wishNeedItemInfo.id
      local needNum = wishNeedItemInfo.needNum
      local ownNum = GetItemNumById(id) or 0
      if needNum <= ownNum then
        wishBtnStatus = wishBtnStatus > EWishBtnStatus.Hide and wishBtnStatus or EWishBtnStatus.Hide
      else
        local wishPropInfo = Server.InventoryServer:GetItemMarkProp(id)
        if wishPropInfo then
          local wishNum = wishPropInfo.mark_num == -1 and math.huge or wishPropInfo.mark_num
          if needNum <= wishNum then
            wishBtnStatus = wishBtnStatus > EWishBtnStatus.Unavailable and wishBtnStatus or EWishBtnStatus.Unavailable
          else
            wishBtnStatus = wishBtnStatus > EWishBtnStatus.Available and wishBtnStatus or EWishBtnStatus.Available
          end
        else
          wishBtnStatus = wishBtnStatus > EWishBtnStatus.Available and wishBtnStatus or EWishBtnStatus.Available
        end
      end
    end
  else
    for _, wishNeedItemInfo in ipairs(wishNeedItemInfos) do
      local id = wishNeedItemInfo.id
      local needNum = wishNeedItemInfo.needNum
      local ownNum = GetItemNumById(id) or 0
      if needNum <= ownNum then
        wishBtnStatus = wishBtnStatus > EWishBtnStatus.Hide and wishBtnStatus or EWishBtnStatus.Hide
      else
        wishBtnStatus = wishBtnStatus > EWishBtnStatus.Available and wishBtnStatus or EWishBtnStatus.Available
      end
    end
  end
  return wishBtnStatus
end

-- Original source @InventoryLogic.lua, lines 2231-2252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckIsEquippedWeapon]
InventoryLogic.CheckIsEquippedWeapon = function(adapterItem)
  local toCheckSlotGroup = Server.LootingServer:GetSelfSlotGroup()
  local mainWeaponLeft = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, toCheckSlotGroup):GetEquipItem()
  local mainWeaponRight = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, toCheckSlotGroup):GetEquipItem()
  local pistol = Server.InventoryServer:GetSlot(ESlotType.Pistrol, toCheckSlotGroup):GetEquipItem()
  local left, right, pistolWeapon
  if mainWeaponLeft and Module.FastEquip:CheckFastEquip(adapterItem, mainWeaponLeft, false) then
    left = mainWeaponLeft
  end
  if mainWeaponRight and Module.FastEquip:CheckFastEquip(adapterItem, mainWeaponRight, false) then
    right = mainWeaponRight
  end
  if pistol and Module.FastEquip:CheckFastEquip(adapterItem, pistol, false) then
    pistolWeapon = pistol
  end
  return left or right or pistolWeapon, left, right, pistolWeapon, mainWeaponLeft or mainWeaponRight or pistol
end

-- Original source @InventoryLogic.lua, lines 2255-2275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetRemainTime]
InventoryLogic.GetRemainTime = function(endTimestamp, showInWH)
  showInWH = setdefault(showInWH, false)
  local remainTime = endTimestamp - Facade.ClockManager:GetServerTimestamp()
  if remainTime <= 0 then
    remainTime = 0
  end
  local hour, min, second = TimeUtil.GetSecondsFormatHHMMSS(remainTime)
  local timeStr
  local day = math.floor(hour / 24)
  if 0 < day then
    timeStr = StringUtil.Key2StrFormat(InventoryConfig.Loc.DayAndHourText, {
      day = day,
      hour = hour % 24
    })
  elseif 0 < hour then
    timeStr = StringUtil.Key2StrFormat(InventoryConfig.Loc.HourAndMinText, {hour = hour, min = min})
  elseif 0 < min then
    timeStr = StringUtil.Key2StrFormat(InventoryConfig.Loc.MinAndSecondText, {min = min, second = second})
  else
    timeStr = StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.SecondText, {sec = second})
  end
  return timeStr
end

-- Original source @InventoryLogic.lua, lines 2277-2293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetMysticalRatityInfoBySkinId]
InventoryLogic.GetMysticalRatityInfoBySkinId = function(mysticalPropInfo, bSpecial)
  setdefault(bSpecial, false)
  local mysticalQuality = ItemConfigTool.GetItemQuality(mysticalPropInfo.SkinId)
  local wearTxt = ItemConfigTool.GetMysticalWearConfig(mysticalPropInfo.Wear) or ""
  if mysticalQuality == ItemConfig.EWeaponSkinQualityType.Orange then
    local bUseSpecial = bSpecial and not IsBuildRegionCN()
    local txt = bUseSpecial and Module.Inventory.Config.Loc.MysticalPendantTxt1 or Module.Inventory.Config.Loc.MysticalSkinWearAndRarity
    local ratityID = ItemConfigTool.GetItemRatityID(mysticalPropInfo.MysticalId)
    local ratityTxt = ratityID and Module.Inventory.Config.MysticalSkinRarityTxtMapping[ratityID] or "未找到稀有度id"
    local ratityAndWearTxt = string.format(txt, ratityTxt, wearTxt)
    return ratityAndWearTxt
  else
    local mysticalWearTxt = string.format(Module.Inventory.Config.Loc.MysticalSkinWearTxt, wearTxt)
    return mysticalWearTxt
  end
end

-- Original source @InventoryLogic.lua, lines 2295-2326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetMysticalPendantInfoByDetailInfos]
InventoryLogic.GetMysticalPendantInfoByDetailInfos = function(detailInfos, itemQuality)
  local rateText = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local wearText = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local kill_cnter_text = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  for index, mysticalPendantShowInfo in ipairs(detailInfos) do
    if mysticalPendantShowInfo.ShowType == Module.ItemDetail.Config.MysticalPendantShowType.M_P_ShowTypeMaterial and Module.ItemDetail.Config.EPendantColor[mysticalPendantShowInfo.Level] then
      rateText = Module.ItemDetail.Config.EPendantColor[mysticalPendantShowInfo.Level]
    end
    if mysticalPendantShowInfo.ShowType == Module.ItemDetail.Config.MysticalPendantShowType.M_P_ShowTypeEffect and Module.ItemDetail.Config.EPendantEffects[mysticalPendantShowInfo.Level] then
      wearText = Module.ItemDetail.Config.EPendantEffects[mysticalPendantShowInfo.Level]
    end
    if mysticalPendantShowInfo.ShowType == Module.ItemDetail.Config.MysticalPendantShowType.M_P_ShowTypePattern and Module.ItemDetail.Config.EPendantPlaceholderOne[mysticalPendantShowInfo.Level] then
      kill_cnter_text = Module.ItemDetail.Config.EPendantPlaceholderOne[mysticalPendantShowInfo.Level]
    end
  end
  local detailInfoStr = ""
  if itemQuality <= ItemConfig.EWeaponSkinQualityType.Blue then
    detailInfoStr = string.format(Module.Inventory.Config.Loc.MysticalPendantTxt2, rateText)
  elseif itemQuality <= ItemConfig.EWeaponSkinQualityType.Purple then
    detailInfoStr = string.format(Module.Inventory.Config.Loc.MysticalPendantTxt1, rateText, wearText)
  else
    detailInfoStr = string.format(Module.Inventory.Config.Loc.MysticalPendantTxt, rateText, wearText, kill_cnter_text)
  end
  return detailInfoStr
end

-- Original source @InventoryLogic.lua, lines 2328-2336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckCanMoveInMatching]
InventoryLogic.CheckCanMoveInMatching = function(slotType)
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and readyState == 1 then
    return not ItemMoveCmd.MatchForbidSlots[slotType]
  end
  return true
end

-- Original source @InventoryLogic.lua, lines 2339-2341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckSafeBoxExpiredStatus]
InventoryLogic.CheckSafeBoxExpiredStatus = function(groupId)
  return InventoryLogic._CommonCheckExpiredStatus(groupId, ESlotType.SafeBox)
end

-- Original source @InventoryLogic.lua, lines 2343-2345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckKeyChainExpiredStatus]
InventoryLogic.CheckKeyChainExpiredStatus = function(groupId)
  return InventoryLogic._CommonCheckExpiredStatus(groupId, ESlotType.KeyChain)
end

-- Original source @InventoryLogic.lua, lines 2347-2349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckIsInKeyChainManagement]
InventoryLogic.CheckIsInKeyChainManagement = function()
  return Module.Inventory.Field:GetIsInKeyChainManagement()
end

-- Original source @InventoryLogic.lua, lines 2351-2363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:_CommonCheckExpiredStatus]
InventoryLogic.CommonCheckExpiredStatus = function(groupId, slotType)
  groupId = setdefault(groupId, ESlotGroup.Player)
  local slot = Server.InventoryServer:GetSlot(slotType, groupId)
  local equipItem = slot:GetEquipItem()
  if equipItem then
    local equipmentFeature = equipItem:GetFeature(EFeatureType.Equipment)
    if equipmentFeature and not equipmentFeature:PermissionCanUse() then
      logerror(string.format("InventoryLogic._CommonCheckExpiredStatus %s--%s过期了", groupId, Module.Inventory.Config.SlotNameMapping[slotType]))
      return true
    end
  end
  return false
end

-- Original source @InventoryLogic.lua, lines 2365-2377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckDragItemType]
InventoryLogic.CheckDragItemType = function(healthItemId, equipmentItem)
  local dragItemInfo = ItemHelperTool.GetHealthInfoById(healthItemId)
  local equipmentFeature = equipmentItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and dragItemInfo then
    if equipmentFeature:IsHelmet() and dragItemInfo.ArmorInfo.bCanUseOnHelmet then
      return true
    elseif equipmentFeature:IsBreastPlate() and dragItemInfo.ArmorInfo.bCanUseOnArmor then
      return true
    end
  end
  return false
end

-- Original source @InventoryLogic.lua, lines 2379-2387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:CheckItemDurability]
InventoryLogic.CheckItemDurability = function(equipmentItem)
  local equipmentFeature = equipmentItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) and equipmentFeature:GetDurabilityMaxValue() ~= equipmentFeature:GetDurabilityCurValue() then
    return true
  end
  return false
end

-- Original source @InventoryLogic.lua, lines 2390-2396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetIconList]
InventoryLogic.GetIconList = function()
  if IsConsole() then
    return Module.ItemDetail.Config.consoleIconList
  else
    return Module.ItemDetail.Config.pcRightIconList
  end
end

-- Original source @InventoryLogic.lua, lines 2398-2404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetButtonType]
InventoryLogic.GetButtonType = function()
  if IsConsole() then
    return Module.ItemDetail.Config.ButtonTypeConsole
  else
    return Module.ItemDetail.Config.ButtonType
  end
end

-- Original source @InventoryLogic.lua, lines 2406-2465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetNearestNavTarget]
InventoryLogic.GetNearestNavTarget = function(Direction)
  if Direction < 0 or 3 < Direction then
    return nil
  end
  logwarning("yanmingjing:InventoryLogic.GetNearestNavTarget()")
  local itemView, overrideX, overrideY, overrideSlot = Module.Inventory.Field:GetNavStartItemview()
  local GID
  if itemView and itemView.item and itemView.item.InSlot then
    local item = itemView.item
    local slot = item.InSlot
    if slot then
      local loc = slot:GetItemLocation(item)
      local x, y, index = loc.X, loc.Y, loc.SubIndex
      GID = slot:GetNearestItemPosInDirection(x, y, index, Direction, false)
    else
      logerror("yanmingjing:No valid slot")
      return nil
    end
    if GID then
      local targetItem = Server.InventoryServer:GetItemByGid(GID)
      if targetItem then
        local slotView = itemView:GetViewParent(true)
        if slotView then
          local targetItemView = slotView:GetNavigationItemView_cppinst(targetItem)
          if targetItem.InSlot and targetItem.InSlot:IsDepositorySlot() then
            slotView:ScrollToItem(targetItem, true)
          end
          return targetItemView
        end
      end
    else
      logerror("yanmingjing:No valid GID,startitemview", itemView)
      return nil
    end
  else
    if overrideX and overrideY and overrideSlot then
      logerror("yanmingjing:No valid itemview,use override x and y,but logic not implemented now")
      GID = overrideSlot:GetNearestItemPosInDirection(overrideX, overrideY, 0, Direction, true)
    end
    if GID then
      local targetItem = Server.InventoryServer:GetItemByGid(GID)
      if targetItem then
        local slotView = InventoryNavManager.allInvSlotView[ESlotType.MainContainer]
        if slotView then
          local targetItemView = slotView:GetNavigationItemView_cppinst(targetItem)
          slotView:ScrollToItem(targetItem)
          Module.Inventory.Field:SetNavTargetItem(targetItem)
          return targetItemView
        end
      end
    else
      logerror("yanmingjing:No valid GID,uoverride x =“,override y =“,overrideSlot =“", overrideX, overrideY, overrideSlot)
      return nil
    end
  end
end

-- Original source @InventoryLogic.lua, lines 2481-2530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryLogic][string:GetNavNextTarget]
InventoryLogic.GetNavNextTarget = function(item, bInvert)
  bInvert = setdefault(bInvert, false)
  if not item or not item.InSlot then
    logerror(string.format("InventoryLogic.GetNavNextTarget item: %s or inSlot: %s is nil !!!!!", item, item and item.InSlot))
    return
  end
  local itemSlot = item.InSlot
  local nextItemGID = itemSlot:GetNavNextTarget(item)
  if nextItemGID then
    return Server.InventoryServer:GetItemByGid(nextItemGID, itemSlot:GetSlotGroup())
  end
  local nextCheckSlotType = nextItemNavMapping[itemSlot.SlotType]
  local targetItem
  while nextCheckSlotType and targetItem == nil do
    local nextCheckSlot = Server.InventoryServer:GetSlot(nextCheckSlotType, itemSlot:GetSlotGroup())
    nextItemGID = nextCheckSlot:GetFirstItem()
    targetItem = Server.InventoryServer:GetItemByGid(nextItemGID, itemSlot:GetSlotGroup())
    if not targetItem then
      nextCheckSlotType = nextItemNavMapping[nextCheckSlotType]
    end
  end
  if targetItem then
    return targetItem
  end
  nextItemGID = itemSlot:GetNavNextTarget(item, true)
  if nextItemGID then
    return Server.InventoryServer:GetItemByGid(nextItemGID, itemSlot:GetSlotGroup())
  end
  nextCheckSlotType = invertNextItemNavMapping[itemSlot.SlotType]
  while nextCheckSlotType and targetItem == nil do
    local nextCheckSlot = Server.InventoryServer:GetSlot(nextCheckSlotType, itemSlot:GetSlotGroup())
    nextItemGID = nextCheckSlot:GetLastItem()
    targetItem = Server.InventoryServer:GetItemByGid(nextItemGID, itemSlot:GetSlotGroup())
    if not targetItem then
      nextCheckSlotType = invertNextItemNavMapping[nextCheckSlotType]
    end
  end
  return targetItem
end

return InventoryLogic
