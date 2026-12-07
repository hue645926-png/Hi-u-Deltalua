-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool
-- Debug sources: @ItemOperaTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemOperaTool = {}

-- Original source @ItemOperaTool.lua, lines 77-88.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckRunWarehouseLogic]
ItemOperaTool.CheckRunWarehouseLogic = function()
  if ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    return false
  end
  if Facade.GameFlowManager:IsInSpectateMode() then
    return false
  end
  EGameFlowStageType = import("EGameFlowStageType")
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  return NotWarehouseLogicGameFlows[curGameFlow] == nil or ItemOperaTool.bInSettlement
end

-- Original source @ItemOperaTool.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckRunCollectionRoomLootingLogic]
ItemOperaTool.CheckRunCollectionRoomLootingLogic = function()
  return ItemOperaTool.bIsInCollectionRoom and Facade.UIManager:GetStackUICount() == 0
end

-- Original source @ItemOperaTool.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckIsLootingOrDepositoryOrSettlement]
ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement = function()
  return Facade.UIManager:GetCurrentStackUIId() == UIName2ID.WarehouseMain or ItemOperaTool.bInSettlement or Facade.ModuleManager:IsModuleValid("Looting") and Module.Looting:IsLootPanelOrBag()
end

-- Original source @ItemOperaTool.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckIsDIYCabinetPanel]
ItemOperaTool.CheckIsDIYCabinetPanel = function()
  return Facade.UIManager:GetCurrentStackUIId() == UIName2ID.CollectionRoomDIYCabinetPanel
end

-- Original source @ItemOperaTool.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckIsWeaponRackPanel]
ItemOperaTool.CheckIsWeaponRackPanel = function()
  return Facade.UIManager:GetCurrentStackUIId() == UIName2ID.CollectionRoomWeaponRackPanel
end

-- Original source @ItemOperaTool.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckIsWarehouseMainPanel]
ItemOperaTool.CheckIsWarehouseMainPanel = function()
  return Facade.UIManager:GetCurrentStackUIId() == UIName2ID.WarehouseMain
end

-- Original source @ItemOperaTool.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckInAutoMode]
ItemOperaTool.CheckInAutoMode = function()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return Module.Inventory:GetAutoSort()
  else
    return Module.Looting:GetAutoLoot()
  end
end

-- Original source @ItemOperaTool.lua, lines 119-129.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckRunSolChallengeMode]
ItemOperaTool.CheckRunSolChallengeMode = function()
  local bChallengeSettlement = Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_SOLChallenge
  local challengeData = Server.SettlementServer:GetSOLChallengeData()
  local curLifeNum = challengeData and challengeData:LifelampCount() or 0
  if Facade.ModuleManager:IsModuleValid("LobbySOLChallenge") then
    return Module.LobbySOLChallenge:CheckInSOLChallengeMode() or bChallengeSettlement and 0 < curLifeNum
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 131-136.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:SetIsInCollectionRoom]
ItemOperaTool.SetIsInCollectionRoom = function(bIsInCollectionRoom)
  if ItemOperaTool.bIsInCollectionRoom ~= bIsInCollectionRoom then
    logerror("ItemOperaTool.SetIsInCollectionRoom", bIsInCollectionRoom)
    ItemOperaTool.bIsInCollectionRoom = bIsInCollectionRoom
  end
end

-- Original source @ItemOperaTool.lua, lines 140-147.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:TryPlaceItemInSlot]
ItemOperaTool.TryPlaceItemInSlot = function(item, targetSlot)
  local loc = targetSlot:TryFindLocationForItem(item)
  if not loc then
    return false
  end
  return ItemOperaTool.VerifyItemForLocation(item, loc, false)
end

-- Original source @ItemOperaTool.lua, lines 149-160.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:VerifyItemForSlot]
ItemOperaTool.VerifyItemForSlot = function(item, targetSlot, bShowTip)
  local newMoveCmd = ItemMoveCmd:NewIns()
  local oldSlot = item.InSlot
  local oldLocation = oldSlot and oldSlot:GetItemLocation(item) or nil
  local newLocation = ItemLocation:NewIns()
  newLocation:InitAnywhereLoc(targetSlot, item)
  newMoveCmd:InitCmd(item, oldLocation, newLocation)
  return newMoveCmd:CheckIsValid(bShowTip)
end

-- Original source @ItemOperaTool.lua, lines 165-194.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:VerifyItemForLocation]
ItemOperaTool.VerifyItemForLocation = function(item, targetLoc, bShowTip)
  local oldSlot = item.InSlot
  local oldLocation = oldSlot and oldSlot:GetItemLocation(item) or nil
  if not oldLocation then
    local adapterFeature = item:GetFeature(EFeatureType.Adapter)
    if adapterFeature and adapterFeature:IsAdapterInGun() then
      oldSlot = Server.InventoryServer:GetSlot(ESlotType.AdapterTmp)
      oldLocation = ItemLocation:NewIns()
      oldLocation:Init(oldSlot, 0, 0, 1, 1)
    end
    if item:IsCollectionCabinetItem() then
      oldSlot = Server.InventoryServer:GetSlot(ESlotType.AdapterTmp)
      oldLocation = ItemLocation:NewIns()
      oldLocation:Init(oldSlot, 0, 0, 1, 1)
    end
  end
  if not oldLocation then
    return false
  end
  local newMoveCmd = ItemMoveCmd:NewIns()
  newMoveCmd:InitCmd(item, oldLocation, targetLoc)
  return newMoveCmd:CheckIsValid(bShowTip)
end

-- Original source @ItemOperaTool.lua, lines 199-254.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:VerifyItemForTargetSlot]
ItemOperaTool.VerifyItemForTargetSlot = function(item, targetSlot, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  if not targetSlot or not item then
    return false
  end
  local bMatch, matchReason, notMatchSlotPartIds, carryMaxNum = targetSlot:CheckItemFitSlot(item)
  if bShowTip and not bMatch then
    local tip = ""
    if matchReason == ItemSlot.EItemFitReason.KeyContainerNotAllowInGame then
      tip = ItemOperaTool.Loc.KeyContainerNotAllowInGame
    elseif matchReason == ItemSlot.EItemFitReason.ArchiveNotMatchDeadBody then
      tip = ItemOperaTool.Loc.ArchiveNotMatchDeadBody
    elseif matchReason == ItemSlot.EItemFitReason.QualityNotFit then
      tip = ItemOperaTool.Loc.ItemQualityNotFit
    elseif matchReason == ItemSlot.EItemFitReason.VipExtExpired then
      tip = string.format(ItemOperaTool.Loc.VipExtExpiredTxt, item.name)
    elseif matchReason == ItemSlot.EItemFitReason.NotAllowedPutInAutoLoot then
      tip = ItemOperaTool.Loc.NotAllowedPutInAutoLoot
    elseif matchReason == ItemSlot.EItemFitReason.HasNotMatchSlotPart then
      tip = StringUtil.Key2StrFormat(ItemOperaTool.Loc.HasNotMatchSlotPart, {
        weapon = item.name,
        part = ItemConfigTool.GetItemName(notMatchSlotPartIds[1]),
        slot = targetSlot:GetSlotName()
      })
    elseif InGameController:Get():IsArena() and targetSlot.SlotType == ESlotType.SafeBox then
      tip = ItemOperaTool.Loc.ArenaTypeNotFit
    elseif matchReason == ItemSlot.EItemFitReason.ItemNotFit then
      tip = StringUtil.Key2StrFormat(ItemOperaTool.Loc.ItemTypeNotFit, {
        item = item.name,
        slot = targetSlot:GetSlotName()
      })
    elseif matchReason == ItemSlot.EItemFitReason.ItemNumNotFit then
      tip = StringUtil.Key2StrFormat(ItemOperaTool.Loc.ItemNumNotFit, {
        item = item.name,
        maxNum = carryMaxNum
      })
    elseif matchReason == ItemSlot.EItemFitReason.DeadBodyInterLayer then
      tip = ItemOperaTool.Loc.FailToMoveItemToInterLayer
    elseif matchReason == ItemSlot.EItemFitReason.UnCarryableItem then
      tip = string.format(ItemOperaTool.Loc.UnCarryableItem, targetSlot:GetSlotName())
    elseif matchReason == ItemSlot.EItemFitReason.ItemIDUnableToPutInTreasure then
      tip = ItemOperaTool.Loc.ItemIDUnableToPutInTreasure
    elseif matchReason == ItemSlot.EItemFitReason.MandelBrickNotPutInTreasure then
      tip = string.format(ItemOperaTool.Loc.UnCarryableItem, ItemConfigTool.GetItemName(99010000081))
    else
      tip = string.format(ItemOperaTool.Loc.TypeNotFit, targetSlot:GetSlotName())
    end
    Module.CommonTips:ShowSimpleTip(tip)
  end
  return bMatch, matchReason
end

-- Original source @ItemOperaTool.lua, lines 257-275.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:VerifyTargetSlotState]
ItemOperaTool.VerifyTargetSlotState = function(targetSlot, bShowTips)
  local bExpire, tip
  if targetSlot.SlotType == ESlotType.VipDepositContainer then
    local extSlot = Server.InventoryServer:GetSlot(targetSlot:GetExtSlotByExtContainerSlot())
    local extItem = extSlot and extSlot:GetEquipItem()
    if extItem and extItem.expireTimesTamp == 0 then
      bExpire = true
      tip = string.format(Module.Inventory.Config.Loc.NoActivationTips, extItem.name)
    elseif ItemBaseTool.GetItemExpiredState(extItem) then
      bExpire = true
      tip = string.format(Module.Inventory.Config.Loc.ExpiredMaskTips, extItem.name)
    end
  end
  if bShowTips and bExpire then
    Module.CommonTips:ShowSimpleTip(tip)
  end
  return bExpire
end

-- Original source @ItemOperaTool.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckKeyMatchIndex]
ItemOperaTool.CheckKeyMatchIndex = function(item, subIndex)
  return ItemOperaTool.GetSpaceIdForKey(item.id) == subIndex or subIndex == 0
end

-- Original source @ItemOperaTool.lua, lines 282-290.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetSpaceIdForKey]
ItemOperaTool.GetSpaceIdForKey = function(keyId)
  local keyInfoTable = Facade.TableManager:GetTable("KeyInfo")
  local mapInfo = keyInfoTable[tostring(keyId)]
  if mapInfo then
    return mapInfo.MapID
  else
    return 0
  end
end

-- Original source @ItemOperaTool.lua, lines 292-298.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:EnableUseCacheToSpeedUp]
ItemOperaTool.EnableUseCacheToSpeedUp = function(bUse)
  bUseCacheToSpeedUp = bUse
  if not bUse then
    cacheTryPlaceItemsResult = {}
    cacheAvailableSlots = {}
  end
end

-- Original source @ItemOperaTool.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:SetCacheAvailableSlotsForItem]
ItemOperaTool.SetCacheAvailableSlotsForItem = function(item, availableSlots)
  cacheAvailableSlots[item] = availableSlots
end

-- Original source @ItemOperaTool.lua, lines 310-329.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:TryPlaceItems]
ItemOperaTool.TryPlaceItems = function(items, targetSlot, bIgnoreItemSize, bIgnoreSort)
  bIgnoreItemSize = setdefault(bIgnoreItemSize, false)
  bIgnoreSort = setdefault(bIgnoreSort, false)
  if targetSlot and targetSlot.SlotType == ESlotType.NearbyPickups then
    return true
  end
  if bUseCacheToSpeedUp and #items == 1 and cacheTryPlaceItemsResult[targetSlot] and cacheTryPlaceItemsResult[targetSlot][items[1]] ~= nil then
    return cacheTryPlaceItemsResult[targetSlot][items[1]]
  end
  local result, mapItem2ActualPos, unfitItems = ItemOperaTool._CheckItemsCanBePlaced(items, targetSlot, bIgnoreItemSize, bIgnoreSort)
  if bUseCacheToSpeedUp and #items == 1 then
    if not cacheTryPlaceItemsResult[targetSlot] then
      cacheTryPlaceItemsResult[targetSlot] = {}
    end
    cacheTryPlaceItemsResult[targetSlot][items[1]] = result
  end
  return result, mapItem2ActualPos, unfitItems
end

-- Original source @ItemOperaTool.lua, lines 332-400.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:TryPlaceContainerItem]
ItemOperaTool.TryPlaceContainerItem = function(item, targetSlot, bShowTip)
  local bIgnoreSort = targetSlot:IsDepositorySlot()
  if not ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, targetSlot) then
    return false
  end
  if targetSlot and targetSlot.SlotType == ESlotType.NearbyPickups then
    return true
  end
  local items = {}
  table.insert(items, item)
  local containerSlot = item.InSlot:GetContainerSlot()
  if containerSlot == targetSlot then
    return false
  end
  if containerSlot then
    table.append(items, containerSlot:GetItems_RefConst())
  end
  for _, item in pairs(items) do
    if not targetSlot:CheckItemFitSlot(item) then
      if bShowTip then
        Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(ItemOperaTool.Loc.ItemTypeNotFit, {
          item = item.name,
          slot = targetSlot:GetSlotName()
        }))
      end
      return false
    end
  end
  local result = true
  if targetSlot:IsDepositorySlot() then
    local toRevertItems = {}
    local OldLocs = {}
    for _, item in ipairs(items) do
      if not targetSlot:HasItem(item) then
        local loc = targetSlot:TryFindLocationForItem(item)
        if loc then
          local oldLoc = item.InSlot and item.InSlot:GetItemLocation(item)
          if oldLoc then
            table.insert(OldLocs, oldLoc)
            table.insert(toRevertItems, item)
          end
          targetSlot:AddItem(item, false, false)
          targetSlot:SetItemPosFromLoc(item, loc)
        else
          result = false
          break
        end
      end
    end
    for index = 1, #toRevertItems do
      local item = toRevertItems[index]
      local oldLoc = OldLocs[index]
      local oldSlot = oldLoc.ItemSlot
      oldSlot:AddItem(item, false, false)
      oldSlot:SetItemPosFromLoc(item, oldLoc)
    end
  else
    result = ItemOperaTool.TryPlaceItems(items, targetSlot, false, bIgnoreSort)
  end
  if not result and bShowTip then
    Module.CommonTips:ShowSimpleTip(string.format(ItemMoveCmd.allItemMoveTip.NoEnoughSpace, targetSlot:GetSlotName()))
  end
  return result
end

-- Original source @ItemOperaTool.lua, lines 407-470.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:_CheckItemsCanBePlaced]
ItemOperaTool.CheckItemsCanBePlaced = function(items, slot, bIgnoreItemSize, bIgnoreSort)
  bIgnoreItemSize = setdefault(bIgnoreItemSize, false)
  bIgnoreSort = setdefault(bIgnoreSort, false)
  local mapItem2ActualPos, unfitItems = {}, {}
  local length = slot.Length
  local width = slot.Width
  if length == 0 or width == 0 then
    table.append(unfitItems, items)
    return false, mapItem2ActualPos, unfitItems
  end
  local slotType = slot.SlotType
  local waitItems = {}
  for i, item in ipairs(slot:GetItems_RefConst()) do
    if item.gameItemType == 0 then
      table.insert(waitItems, item)
    end
  end
  for i, item in ipairs(items) do
    if item.gameItemType == 0 then
      table.insert(waitItems, item)
    end
  end
  waitItems = table.unique(waitItems, true)
  local result = true
  ItemSortTool.EnableUseCacheToSpeedUp(true)
  if slot:GetSpacesNum() > 1 then
    if not bIgnoreSort then
      if ItemOperaTool.CheckRunWarehouseLogic() then
        table.sort(waitItems, ItemSortTool.GetWHSortFunction())
      else
        table.sort(waitItems, ItemSortTool.GetSizeOnlySortFunction())
      end
    end
    if ItemOperaTool.CheckRunWarehouseLogic() then
      result, mapItem2ActualPos, unfitItems = ItemSpaceAlgorithm.MultiFit_WH(waitItems, slot, bIgnoreItemSize)
    else
      result, mapItem2ActualPos, unfitItems = ItemSpaceAlgorithm.MultiFit(waitItems, slot, bIgnoreItemSize)
    end
  elseif not bIgnoreSort then
    if ItemOperaTool.CheckRunWarehouseLogic() then
      table.sort(waitItems, ItemSortTool.GetWHSortFunction())
      result, mapItem2ActualPos, unfitItems = ItemSpaceAlgorithm.Fit(waitItems, slotType, length, width, bIgnoreItemSize)
    else
      table.sort(waitItems, ItemSortTool.GetLootingSortFunction())
      result, mapItem2ActualPos, unfitItems = ItemSpaceAlgorithm.Fit(waitItems, slotType, length, width, bIgnoreItemSize)
    end
  else
    result, mapItem2ActualPos, unfitItems = ItemSpaceAlgorithm.Fit(waitItems, slotType, length, width, bIgnoreItemSize)
  end
  ItemSortTool.EnableUseCacheToSpeedUp(false)
  return result, mapItem2ActualPos, unfitItems
end

-- Original source @ItemOperaTool.lua, lines 477-493.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetItemDefaultEquipSlot]
ItemOperaTool.GetItemDefaultEquipSlot = function(item, slotGroup)
  slotGroup = setdefault(ESlotGroup.Player)
  local inventorySvr = Server.InventoryServer
  for k, slotType in pairs(EActualSlotType) do
    if slotType > ESlotType.EquipmentStart and slotType < ESlotType.EquipmentEnd and slotType ~= ESlotType.MainWeaponRight then
      local slot = inventorySvr:GetSlot(slotType, slotGroup)
      if slot:CheckItemFitSlot(item) then
        return slot
      end
    end
  end
  loginfo("No suitable slot found, return nil.")
  return nil
end

-- Original source @ItemOperaTool.lua, lines 497-510.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckIsEquippedNotEmptyContainer]
ItemOperaTool.CheckIsEquippedNotEmptyContainer = function(containerItem)
  if not containerItem then
    return false
  end
  local containerItemSlot = containerItem.InSlot
  if containerItemSlot and containerItemSlot:IsEquipContainerSlot() and containerItemSlot:GetEquipItem() then
    local containerSlot = Server.InventoryServer:GetSlot(containerItemSlot:GetContainerSlotType(), containerItemSlot:GetSlotGroup())
    if containerSlot and containerSlot:GetItemsNum() > 0 then
      return true
    end
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 515-522.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:ShouldCheckEquippedNotEmptyContainer]
ItemOperaTool.ShouldCheckEquippedNotEmptyContainer = function(containerItem, targetSlot)
  if ItemOperaTool.CheckIsEquippedNotEmptyContainer(containerItem) and targetSlot and not targetSlot:IsEquipableSlot() then
    return true
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 532-560.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoMoveItem]
ItemOperaTool.DoMoveItem = function(item, targetLoc, bShowTip, moveNum, moveParams)
  if not item.InSlot then
    return false
  end
  local oldSlot = item.InSlot
  local oldLocation = oldSlot:GetItemLocation(item)
  LogAnalysisTool.AnalysisCarryAction(item, oldSlot.SlotType, targetLoc.ItemSlot.SlotType)
  if targetLoc:IsAnywhere() and (not moveParams or not moveParams.bAutoMerge) then
    targetLoc = ItemOperaTool.FindExactLocation(item, moveNum or item.num, targetLoc.ItemSlot) or targetLoc
    if not targetLoc:IsAnywhere() then
      moveParams = moveParams or {}
      moveParams.bAllowRelocate = true
    end
  end
  local newMoveCmd = ItemMoveCmd:NewIns()
  newMoveCmd:InitCmd(item, oldLocation, targetLoc, moveNum, moveParams)
  local bCanMove = newMoveCmd:TryMove(bShowTip)
  if IsHD() then
    Module.Inventory.Config.Events.evtProcessItemMoveResultFrontEnd:Invoke(bCanMove, item)
  end
  return bCanMove
end

-- Original source @ItemOperaTool.lua, lines 569-592.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlaceItemAt]
ItemOperaTool.DoPlaceItemAt = function(item, targetSlot, x, y, index, bRotated, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  local inSlot = item.InSlot
  if not inSlot then
    return false
  end
  local curLocation = inSlot:GetItemLocation(item)
  if targetSlot == item.InSlot and curLocation:CheckSameLocation(x, y, index, bRotated) then
    return false
  end
  local newLocation = ItemLocation:NewIns()
  local length, height = item:GetSizeInSlot(targetSlot.SlotType)
  if bRotated then
    length, height = height, length
  end
  newLocation:Init(targetSlot, x, y, length, height, index)
  newLocation:SetRotation(bRotated)
  return ItemOperaTool.DoMoveItem(item, newLocation, bShowTip)
end

-- Original source @ItemOperaTool.lua, lines 597-601.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlaceItems]
ItemOperaTool.DoPlaceItems = function(itemsWithNum, targetSlot, bShowTip, moveParams)
  for _, itemWithNum in ipairs(itemsWithNum) do
    ItemOperaTool.DoPlaceItem(itemWithNum.item, targetSlot, bShowTip, itemWithNum.num, moveParams)
  end
end

-- Original source @ItemOperaTool.lua, lines 607-626.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlaceItemsByFrontendIgnoresChecks]
ItemOperaTool.DoPlaceItemsByFrontendIgnoresChecks = function(itemsWithNum, targetSlot, bShowTip, moveParams)
  if targetSlot then
    for _, itemWithNum in ipairs(itemsWithNum) do
      local item = itemWithNum.item
      local num = itemWithNum.num
      bShowTip = setdefault(bShowTip, true)
      local targetLoc = ItemLocation:NewIns()
      targetLoc:InitEquipLoc(targetSlot)
      targetLoc:SetIndex(0)
      local oldSlot = item.InSlot
      local oldLocation = oldSlot:GetItemLocation(item)
      LogAnalysisTool.AnalysisCarryAction(item, oldSlot.SlotType, targetLoc.ItemSlot.SlotType)
      local newMoveCmd = ItemMoveCmd:NewIns()
      newMoveCmd:InitCmd(item, oldLocation, targetLoc, num, moveParams)
      Server.InventoryServer:ProcessItemMoveCmdByFrontendIgnoresChecks(newMoveCmd)
    end
  end
end

-- Original source @ItemOperaTool.lua, lines 631-639.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlaceMeleeWeaponItem]
ItemOperaTool.DoPlaceMeleeWeaponItem = function(item, targetSlot, bShowTip, moveParams)
  if targetSlot then
    local newMoveCmd = {}
    newMoveCmd.prop_id = item.id
    newMoveCmd.prop_gid = item.instanceId
    newMoveCmd.target_pos = targetSlot.SlotType
    Server.InventoryServer:ProcessMeleeWeaponItemMoveCmd(newMoveCmd)
  end
end

-- Original source @ItemOperaTool.lua, lines 642-649.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlacePermissionItem]
ItemOperaTool.DoPlacePermissionItem = function(item, targetPos)
  if targetPos then
    local newMoveCmd = {}
    newMoveCmd.prop_id = item.id
    newMoveCmd.target_pos = targetPos
    Server.InventoryServer:ProcessMeleeWeaponItemMoveCmd(newMoveCmd)
  end
end

-- Original source @ItemOperaTool.lua, lines 655-680.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlaceItem]
ItemOperaTool.DoPlaceItem = function(item, targetSlot, bShowTip, moveNum, moveParams)
  bShowTip = setdefault(bShowTip, true)
  if not item or not targetSlot then
    return false
  end
  local targetLoc = ItemLocation:NewIns()
  if targetSlot:IsEquipableSlot() then
    targetLoc:InitEquipLoc(targetSlot)
  else
    targetLoc:InitAnywhereLoc(targetSlot, item)
  end
  if item and item.InSlot and item.InSlot:IsEquipableSlot() and ItemOperaTool.CheckTriggerReplaceShell(item, targetSlot) then
    moveParams = moveParams or {}
    moveParams.bForceReplaceShell = true
  end
  return ItemOperaTool.DoMoveItem(item, targetLoc, bShowTip, moveNum, moveParams)
end

-- Original source @ItemOperaTool.lua, lines 683-700.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlaceItemByPriority]
ItemOperaTool.DoPlaceItemByPriority = function(item, targetSlot, bShowTip, moveNum, moveParams)
  if not targetSlot then
    return
  end
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  table.insert(allDepositIds, 1, targetSlot.SlotType)
  allDepositIds = table.unique(allDepositIds, true)
  for _, depositId in ipairs(allDepositIds) do
    local depositSlot = Server.InventoryServer:GetSlot(depositId)
    if not ItemOperaTool.CheckItemCanMove(item, depositSlot) then
      return
    elseif depositSlot and depositSlot:CheckItemFitSlot(item) and ItemOperaTool.DoCarryItem(item, depositSlot, false) then
      return
    end
  end
  Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.ExtNoEnoughSpace)
end

-- Original source @ItemOperaTool.lua, lines 704-730.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:FindExactLocation]
ItemOperaTool.FindExactLocation = function(item, moveNum, targetSlot)
  if not ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() then
    return
  end
  if targetSlot:HasItem(item) then
    return
  end
  if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, targetSlot) then
    return
  end
  if item.InSlot and item.InSlot.SlotType == ESlotType.NearbyPickups then
    return
  end
  if targetSlot.SlotType == ESlotType.NearbyPickups then
    return
  end
  if item.canStack and moveNum >= item.num then
    local allItems = targetSlot:GetItems_RefConst()
    for _, inItem in ipairs(allItems) do
      if ItemBaseTool.CheckItemCanCombine(item, inItem) then
        return
      end
    end
  end
  return targetSlot:TryFindLocationForItem(item, {
    [item.gid] = true
  })
end

-- Original source @ItemOperaTool.lua, lines 733-763.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckTriggerReplaceShell]
ItemOperaTool.CheckTriggerReplaceShell = function(item, targetSlot)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return false
  end
  if targetSlot and item and item.InSlot then
    local sourceSlot = item.InSlot
    if targetSlot ~= sourceSlot and targetSlot:IsEquipContainerSlot() and targetSlot:CheckItemFitSlot(item) then
      local targetEquipItem = targetSlot:GetEquipItem()
      if targetEquipItem and (item.quality > targetEquipItem.quality or item.quality == targetEquipItem.quality and ItemBaseTool.GetCapacityByEquipmentId(item.id) > ItemBaseTool.GetCapacityByEquipmentId(targetEquipItem.id)) then
        if sourceSlot:IsEquipableSlot() and targetSlot:GetSlotGroup() == ESlotGroup.Player then
          local containerSlot = item.InSlot:GetContainerSlot()
          if containerSlot and containerSlot:GetItemsNum() == 0 then
            local targetContainerSlot = targetSlot:GetContainerSlot()
            if targetContainerSlot and ItemOperaTool.TryPlaceItems(targetContainerSlot:GetItems_RefConst(), containerSlot) then
              return true
            end
          end
        else
          return ItemOperaTool.IsViewedAsInGrid(item)
        end
      end
    end
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 767-800.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckTriggerReplaceArmor]
ItemOperaTool.CheckTriggerReplaceArmor = function(item, targetSlot)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return false
  end
  local equipFeature = item and item:GetFeature(EFeatureType.Equipment)
  local targetEquipItem = targetSlot:GetEquipItem()
  local targetEquipFeature = targetEquipItem and targetEquipItem:GetFeature(EFeatureType.Equipment)
  if equipFeature and targetEquipFeature and (equipFeature:IsHelmet() or equipFeature:IsBreastPlate()) and targetSlot:CheckItemFitSlot(targetEquipItem) then
    if equipFeature:GetDurabilityCurValue() > targetEquipFeature:GetDurabilityCurValue() then
      if item.quality >= targetEquipItem.quality then
        return true
      end
    elseif equipFeature:GetDurabilityCurValue() == targetEquipFeature:GetDurabilityCurValue() then
      if item.quality > targetEquipItem.quality then
        return true
      elseif item.quality == targetEquipItem.quality and equipFeature:GetDurabilityMaxValue() > targetEquipFeature:GetDurabilityMaxValue() then
        return true
      end
    elseif item.quality > targetEquipItem.quality and equipFeature:GetDurabilityRatio() >= targetEquipFeature:GetDurabilityRatio() then
      return true
    end
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 803-811.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:IsViewedAsPickupItem]
ItemOperaTool.IsViewedAsPickupItem = function(item)
  if item.InSlot and item.InSlot.SlotType == ESlotType.NearbyPickups then
    local lootObj = Server.LootingServer:GetSourceLootObj(item)
    if isvalid(lootObj) and lootObj.IsEquipContainerEmpty then
      return lootObj:IsEquipContainerEmpty()
    end
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 814-825.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:IsViewedAsInGrid]
ItemOperaTool.IsViewedAsInGrid = function(item)
  if not item or not item.InSlot then
    return false
  end
  if item.InSlot:IsEquipableSlot() then
    return false
  end
  if item.InSlot.SlotType == ESlotType.NearbyPickups then
    return ItemOperaTool.IsViewedAsPickupItem(item)
  end
  return true
end

-- Original source @ItemOperaTool.lua, lines 829-842.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoSwitchItem]
ItemOperaTool.DoSwitchItem = function(srcItem, tarItem)
  if srcItem == tarItem then
    return false
  end
  local targetSlot = tarItem.InSlot
  if not targetSlot then
    return false
  end
  local targetLocation = targetSlot:GetItemLocation(tarItem)
  return ItemOperaTool.DoPlaceItemAt(srcItem, targetSlot, targetLocation.X, targetLocation.Y, srcItem.num)
end

-- Original source @ItemOperaTool.lua, lines 846-865.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoEquipItem]
ItemOperaTool.DoEquipItem = function(item, targetSlot, bShowTip, moveNum, moveParams)
  if not targetSlot then
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    if item:IsEquipableItem() then
      targetSlot = Server.InventoryServer:GetEquipmentAvailableSlot(item)
      if not targetSlot then
        Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.NoAvailableEquipSlot)
        return false
      end
    elseif equipmentFeature and equipmentFeature:IsExtendItem() then
      targetSlot = Server.InventoryServer:GetExtendItemTargetSlot()
      if not targetSlot then
        Module.CommonTips:ShowSimpleTip(ServerTipCode.NoAvailableEmptyExtSlot)
        return false
      end
    end
  end
  return ItemOperaTool.DoPlaceItem(item, targetSlot, bShowTip, moveNum, moveParams)
end

-- Original source @ItemOperaTool.lua, lines 868-881.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoEquipOrCarryItem]
ItemOperaTool.DoEquipOrCarryItem = function(item, targetSlot, bShowTip, moveNum, moveParams)
  if not targetSlot then
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    if item:IsEquipableItem() then
      targetSlot = Server.InventoryServer:GetEquipmentEmptySlot(item)
      if not targetSlot then
        ItemOperaTool.DoCarryItem(item)
        return false
      end
    end
  end
  return ItemOperaTool.DoPlaceItem(item, targetSlot, bShowTip, moveNum, moveParams)
end

-- Original source @ItemOperaTool.lua, lines 884-891.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoEquipItem2EmptySlot]
ItemOperaTool.DoEquipItem2EmptySlot = function(item)
  local targetSlot = Server.InventoryServer:GetEquipmentEmptySlot(item)
  if targetSlot then
    return ItemOperaTool.DoPlaceItem(item, targetSlot)
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 895-905.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoEquipExtItem]
ItemOperaTool.DoEquipExtItem = function(item, extSlot, bShowTips)
  extSlot = extSlot or Server.InventoryServer:GetExtendItemTargetSlot()
  if not extSlot and bShowTips then
    Module.CommonTips:ShowSimpleTip(ServerTipCode.NoAvailableEmptyExtSlot)
    return false
  end
  return ItemOperaTool.DoEquipItem(item, extSlot, bShowTips)
end

-- Original source @ItemOperaTool.lua, lines 909-949.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoUnEquipItem]
ItemOperaTool.DoUnEquipItem = function(item, targetSlot, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  Module.CommonWidget:CancelItemSingleSelect()
  local bFindLocation = false
  if not targetSlot then
    targetSlot = Server.InventoryServer:GetItemAvaiableDepositSlot(item)
    if targetSlot then
      bFindLocation = targetSlot:TryFindLocationForItem(item) ~= nil
    else
      if bShowTip then
        Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.InventorySpaceLacking)
      end
      return false
    end
  end
  if not targetSlot or not bFindLocation then
    if bShowTip then
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.InventorySpaceLacking)
    end
    return false
  end
  if not item.InSlot then
    logerror("ItemOperaTool.DoUnEquipItem item is no InSlot!!!", item.name)
    return false
  end
  if item.InSlot.SlotType == ESlotType.SafeBox then
    if bShowTip then
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.UnEquipSafeBoxNotAllow)
    end
    return false
  end
  return ItemOperaTool.DoPlaceItem(item, targetSlot, bShowTip)
end

-- Original source @ItemOperaTool.lua, lines 953-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoCarryItem]
ItemOperaTool.DoCarryItem = function(item, targetSlot, bShowTip)
  if ItemOperaTool.CheckRunWarehouseLogic() and item:IsBullet() then
    if targetSlot then
      local moveNum = not targetSlot:TryFindLocationForItem(item) and targetSlot:GetStackCount(item) or nil
      local moveParams = {}
      moveParams.bAutoMerge = true
      moveParams.allow_partly = true
      return ItemOperaTool.DoPlaceItem(item, targetSlot, bShowTip, moveNum, moveParams)
    else
      local targetSlot, canStackNum, moveParams = ItemBaseTool.GetBulletEquipSlotAndMoveNum(item)
      if targetSlot then
        return ItemOperaTool.DoPlaceItem(item, targetSlot, bShowTip, canStackNum, moveParams)
      end
    end
  end
  targetSlot = targetSlot or Server.InventoryServer:GetItemAvaiableCarrySlot(item)
  if not targetSlot then
    if item and item:GetFeature(EFeatureType.Equipment) and item:GetFeature(EFeatureType.Equipment):IsExtendItem() then
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.NotAllowedPutIn)
    elseif ItemOperaTool.CheckRunWarehouseLogic() then
      local containersInOrder = ItemOperaTool.GetContainerOrderByItem(item)
      local itemNotFit, canMoveMaxNum = ItemMatchConditionTool.CheckCanMoveToSlot(item, containersInOrder[1])
      if canMoveMaxNum then
        local tip = StringUtil.Key2StrFormat(ItemOperaTool.Loc.ItemNumNotFit, {
          item = item.name,
          maxNum = canMoveMaxNum
        })
        Module.CommonTips:ShowSimpleTip(tip)
      elseif itemNotFit then
        Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.NotAllowedPutIn)
      else
        Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
    end
    return false
  end
  return ItemOperaTool.DoPlaceItem(item, targetSlot, bShowTip)
end

-- Original source @ItemOperaTool.lua, lines 1005-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoSplitItem]
ItemOperaTool.DoSplitItem = function(item, splitNum)
  local srcSlot = item.InSlot
  if not srcSlot then
    return false
  end
  local options = {
    srcSlot.SlotType
  }
  if srcSlot:IsDepositorySlot() then
    table.append(options, Server.InventoryServer:GetAllDepositIds())
  else
    table.insert(options, ESlotType.ChestHangingContainer)
    table.insert(options, ESlotType.Pocket)
    table.insert(options, ESlotType.BagContainer)
    table.insert(options, ESlotType.SafeBoxContainer)
    table.append(options, Server.InventoryServer:GetAllDepositIds())
  end
  options = table.unique(options, true)
  for _, option in ipairs(options) do
    local slot = Server.InventoryServer:GetSlot(option)
    if slot and slot:CheckItemFitSlot(item) then
      local targetLoc = slot:TryFindLocationForItem(item)
      if targetLoc and ItemOperaTool.DoMoveItem(item, targetLoc, false, splitNum) then
        Module.CommonTips:ShowSimpleTip(string.format(Module.Inventory.Config.Loc.SplitSuccess, item.name))
        return true
      end
    end
  end
  if srcSlot:IsDepositorySlot() then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SplitFailForNoWarehouseSpace)
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SplitFailForNoContainerSpace)
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 1049-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoSellItems].<upvalue:fCheckItemsCanBeSold>
ItemOperaTool.DoSellItems = function(items)
  for _, item in ipairs(items) do
    local itemMainType = ItemHelperTool.GetMainTypeById(item.id)
    local itemSubType = ItemHelperTool.GetSubTypeById(item.id)
    if itemMainType == EItemType.Equipment and itemSubType == EEquipmentType.SafeBox then
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.ItemCantSellDefaultTip)
      return false
    end
  end
  return true
end

-- Original source @ItemOperaTool.lua, lines 1139-1212.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoSellItems]
ItemOperaTool.DoSellItems__L1139_1212 = function(items, fSellResultCallback, sellNums)
  local bValidInMatch = true
  for _, item in ipairs(items) do
    local bItemHaveTeammateBindCondition, itemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(item, true)
    if bItemHaveTeammateBindCondition then
      if itemTeammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.SelfTeammateBind then
        Module.CommonTips:ShowSimpleTip(Module.CommonWidget.Config.Loc.TeammateBindingItemTip)
      elseif itemTeammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.HaveTeammateBind then
        Module.CommonTips:ShowSimpleTip(Module.CommonWidget.Config.Loc.TeammateBindingContainerExistsTip)
      elseif itemTeammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.HaveTeammateBindAdapter then
        Module.CommonTips:ShowSimpleTip(Module.CommonWidget.Config.Loc.TeammateBindingWeaponExistsTip)
      end
      return
    end
    if item and item.InSlot and ItemMoveCmd.MatchForbidSlots[item.InSlot.SlotType] then
      bValidInMatch = false
      break
    end
  end
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and not bValidInMatch then
    if readyState == 1 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellNotAvailableInMatching)
    elseif readyState == 2 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellNotAvailableInReadying)
    end
    return
  end
  if not sellNums then
    sellNums = {}
    for _, item in ipairs(items) do
      table.insert(sellNums, item.num)
    end
  end
  if not fCheckItemsCanBeSold(items) then
    return
  end
  if #items == 1 then
    local function IsHelmetOrArmor(item)
      local equipment = item:GetFeature(EFeatureType.Equipment)
      
      if equipment then
        return equipment:IsHelmet() or equipment:IsBreastPlate()
      else
        return false
      end
    end
    
    local bCanSellInAuction = Server.AuctionServer:CheckPropCanSell(items[1], false, not IsHelmetOrArmor(items[1]))
    
    local function onUILoaded(ui)
      Server.BlackSiteServer:BlackSiteGetAuctionTaxDiscountReq()
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.AuctionSellItemWindow, onUILoaded, nil, items, sellNums, bCanSellInAuction)
    return
  end
  local fConfirmbackIns = SafeCallBack(function()
    Server.ShopServer:DoSellItemsReq(items, sellNums, fSellResultCallback)
  end, nil)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseBatchSellWindow, nil, nil, items, sellNums)
end

-- Original source @ItemOperaTool.lua, lines 1219-1269.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoEquipPresetItem]
ItemOperaTool.DoEquipPresetItem = function(presetItem, targetSlot, bFromShop)
  if not ItemOperaTool.VerifyItemForTargetSlot(presetItem, targetSlot, true) and not presetItem:GetRawPropInfo() then
    loginfo("False here")
    return false
  end
  local equipItem = targetSlot:GetEquipItem()
  if equipItem then
    ItemOperaTool.DoRemovePresetItem(equipItem)
  end
  local propInfo = {}
  if ItemHelperTool.IsSOLWeaponSlotType(targetSlot.SlotType) then
    propInfo = presetItem:GetRawPropInfo()
  else
    propInfo = clone(presetItem:GetRawPropInfo())
  end
  propInfo.num = presetItem.num
  if not (not bFromShop and targetSlot.SlotType ~= ESlotType.Medicine and propInfo.gid) or propInfo.gid <= 0 then
    propInfo.gid = GetGid()
  end
  if not propInfo.loc then
    propInfo.loc = {}
    propInfo.position = targetSlot.SlotType
    propInfo.loc.pos = targetSlot.SlotType
    propInfo.loc.rotate = false
    propInfo.loc.space_id = 1
    propInfo.loc.start_x = 0
    propInfo.loc.start_y = 0
    propInfo.loc.x = 1
    propInfo.loc.y = 1
  end
  local newItem = Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
  local bIsMainWeaponSlot = targetSlot:IsMainWeaponSlot()
  if bIsMainWeaponSlot then
    local rawDescObj = presetItem:GetRawDescObj()
    newItem:SetRawDescObj(rawDescObj)
  end
  newItem.bNeedBuy = presetItem.bNeedBuy
  local equipmentFeature = newItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsContainerItem() then
    local containerSlotType = targetSlot:GetContainerSlotType()
    local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, ESlotGroup.OutFit)
    if containerSlot then
      containerSlot:InitSlotSize(newItem.id)
    end
  end
  return true
end

-- Original source @ItemOperaTool.lua, lines 1273-1284.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoLoadingAmmo]
ItemOperaTool.DoLoadingAmmo = function(ammoItem, weaponItem)
  local result = ItemOperaTool.CheckLoadingAmmoAvailable(ammoItem, weaponItem)
  if result ~= ELoadAmmoResult.Success then
    return result
  end
  local operateType = BulletOperateType.eBulletOperate_Load
  if Module.Gunsmith:OneBulletOperateCmdReq(operateType, ammoItem.id, ammoItem.gid, ammoItem.num, weaponItem.id, weaponItem.gid) then
    return ELoadAmmoResult.Success
  else
    return ELoadAmmoResult.Fail
  end
end

-- Original source @ItemOperaTool.lua, lines 1287-1307.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoUnloadingAllAmmo]
ItemOperaTool.DoUnloadingAllAmmo = function(weaponItem)
  if not weaponItem then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if Server.CollectionRoomServer:IsItemOnCabinet(weaponItem.gid) then
    return ELoadAmmoResult.Fail
  end
  local allAmmoProps = WeaponAssemblyTool.GetWeaponBullets(weaponItem:GetRawPropInfo())
  if #allAmmoProps == 0 then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local operateType = BulletOperateType.eBulletOperate_UnLoad
  local commonds = {}
  for _, prop in ipairs(allAmmoProps) do
    Module.Gunsmith:AddBulletOperateCmd(commonds, operateType, prop.id, prop.gid, prop.num, weaponItem.id, weaponItem.gid)
  end
  Server.GunsmithServer:CSDepositOperateBulletReq(commonds)
  return ELoadAmmoResult.Success
end

-- Original source @ItemOperaTool.lua, lines 1311-1350.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckLoadingAmmoAvailable]
ItemOperaTool.CheckLoadingAmmoAvailable = function(ammoItem, weaponItem)
  if not ItemOperaTool.CheckRunWarehouseLogic() and (not ammoItem:IsSearched() or not weaponItem:IsSearched()) then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if not ammoItem:IsBullet() then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if weaponItem.itemMainType ~= EItemType.Receiver then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if not ammoMgr:IsMatchWeapon(weaponItem.id, ammoItem.id) then
    return ELoadAmmoResult.AmmoWeaponNotMatch
  end
  if Server.CollectionRoomServer:IsItemOnCabinet(weaponItem.gid) then
    return ELoadAmmoResult.Fail
  end
  local ammoItemSlotType = ammoItem and ammoItem.InSlot and ammoItem.InSlot.SlotType
  local weaponItemSlotType = weaponItem and weaponItem.InSlot and weaponItem.InSlot.SlotType
  local bammoForbid = ItemMoveCmd.MatchForbidSlots[ammoItemSlotType]
  local bweaponForbid = ItemMoveCmd.MatchForbidSlots[weaponItemSlotType]
  local bValidInMatch = bammoForbid and bweaponForbid or not bammoForbid and not bweaponForbid
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and not bValidInMatch and readyState == 1 then
    return ELoadAmmoResult.InMatching
  end
  if Module.Looting:IsInAutoLootState() then
    if ammoItem and ammoItem.InSlot and ammoItem.InSlot:GetSlotGroup() ~= Server.LootingServer:GetSelfSlotGroup() then
      loginfo("ItemOperaTool.CheckLoadingAmmoAvailable not allowed in auto loot")
      return ELoadAmmoResult.InAutoLoot
    end
    if weaponItem and weaponItem.InSlot and weaponItem.InSlot:GetSlotGroup() ~= Server.LootingServer:GetSelfSlotGroup() then
      loginfo("ItemOperaTool.CheckLoadingAmmoAvailable not allowed in auto loot")
      return ELoadAmmoResult.InAutoLoot
    end
  end
  return ELoadAmmoResult.Success
end

-- Original source @ItemOperaTool.lua, lines 1361-1424.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckPutPokerToBoxAvailable]
ItemOperaTool.CheckPutPokerToBoxAvailable = function(pokerItem, pokerBoxItem)
  if not pokerItem or not pokerBoxItem then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() and (not pokerItem:IsSearched() or not pokerBoxItem:IsSearched()) then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if not pokerItem:IsPoker() then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if not pokerBoxItem:IsPokerBox() then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if pokerItem:CheckIsBind() then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  local bPokerBindCondition = ItemOperaTool.CheckItemHaveTeammateBindCondition(pokerItem)
  local bPokerBoxBindCondition = ItemOperaTool.CheckItemHaveTeammateBindCondition(pokerBoxItem)
  if bPokerBindCondition or bPokerBoxBindCondition then
    return ELoadAmmoResult.NoLoadAmmoLogic
  end
  if Server.CollectionRoomServer:IsItemOnCabinet(pokerBoxItem.gid) then
    return ELoadAmmoResult.Fail
  end
  if pokerBoxItem:IsPokerBoxFull() then
    return ELoadAmmoResult.ContainerFull
  end
  local pokerSlotType = pokerItem.InSlot and pokerItem.InSlot.SlotType
  local boxSlotType = pokerBoxItem.InSlot and pokerBoxItem.InSlot.SlotType
  local bPokerForbid = ItemMoveCmd.MatchForbidSlots[pokerSlotType]
  local bBoxForbid = ItemMoveCmd.MatchForbidSlots[boxSlotType]
  local bValidInMatch = bPokerForbid and bBoxForbid or not bPokerForbid and not bBoxForbid
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and not bValidInMatch and readyState == 1 then
    return ELoadAmmoResult.InMatching
  end
  if Module.Looting:IsInAutoLootState() then
    local selfGroup = Server.LootingServer:GetSelfSlotGroup()
    if pokerItem.InSlot and pokerItem.InSlot:GetSlotGroup() ~= selfGroup then
      return ELoadAmmoResult.InAutoLoot
    end
    if pokerBoxItem.InSlot and pokerBoxItem.InSlot:GetSlotGroup() ~= selfGroup then
      return ELoadAmmoResult.InAutoLoot
    end
  end
  return ELoadAmmoResult.Success
end

-- Original source @ItemOperaTool.lua, lines 1431-1443.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPutPokerToBox]
ItemOperaTool.DoPutPokerToBox = function(pokerItem, pokerBoxItem)
  local result = ItemOperaTool.CheckPutPokerToBoxAvailable(pokerItem, pokerBoxItem)
  if result ~= ELoadAmmoResult.Success then
    return result
  end
  if Server.InventoryServer:ProcessPutPokerToBoxReq(pokerItem, pokerBoxItem) then
    return ELoadAmmoResult.Success
  else
    return ELoadAmmoResult.Fail
  end
end

-- Original source @ItemOperaTool.lua, lines 1446-1448.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoRemovePresetItem]
ItemOperaTool.DoRemovePresetItem = function(presetItem)
  presetItem:RemoveSelf()
end

-- Original source @ItemOperaTool.lua, lines 1451-1455.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoSplitPresetItem]
ItemOperaTool.DoSplitPresetItem = function(presetItem, curSplitNum)
  local oldSlot = presetItem.InSlot
  presetItem.num = curSplitNum
  presetItem.rawPropInfo.num = curSplitNum
end

-- Original source @ItemOperaTool.lua, lines 1459-1505.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoCarryPresetItem]
ItemOperaTool.DoCarryPresetItem = function(presetItem, targetSlot)
  local defaultEquipSlot = Server.InventoryServer:GetEquipmentDefaultSlot(presetItem, ESlotGroup.OutFit)
  local defaultAvailableSlot, allAvailableSlots = Server.InventoryServer:GetItemAvaiableCarrySlot(presetItem, ESlotGroup.OutFit)
  table.removebyvalue(allAvailableSlots, defaultEquipSlot)
  targetSlot = targetSlot or defaultAvailableSlot
  if not targetSlot then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
    return
  end
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(presetItem.id)
  local maxNum = presetItem.num
  for i = 1, math.ceil(maxNum / maxStackNum) do
    if maxStackNum < maxNum then
      presetItem.num = maxStackNum
      maxNum = maxNum - maxStackNum
    else
      presetItem.num = maxNum
      maxNum = 0
    end
    local propInfo = ItemBaseTool.BuildPropInfoByItem(presetItem, true)
    local newLoc = targetSlot:TryFindLocationForItem(presetItem)
    if newLoc then
      local newItem = Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
      targetSlot:SetItemPosFromLoc(newItem, newLoc)
      newItem:FreshRawPropInfoByLoc(newLoc)
    else
      for i, otherSlot in ipairs(allAvailableSlots) do
        if otherSlot.SlotType ~= targetSlot.SlotType then
          local newLoc = otherSlot:TryFindLocationForItem(presetItem)
          if newLoc then
            local newItem = Server.InventoryServer:CreateNewItem(propInfo, otherSlot)
            otherSlot:SetItemPosFromLoc(newItem, newLoc)
            newItem:FreshRawPropInfoByLoc(newLoc)
            break
          end
        end
      end
      if newLoc == nil then
        Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
      end
    end
  end
end

-- Original source @ItemOperaTool.lua, lines 1509-1550.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckSlotAvaiable]
ItemOperaTool.CheckSlotAvaiable = function(item, slot)
  if not slot:CheckItemFitSlot(item) then
    return false
  end
  if slot:IsEquipSlot() then
    return true
  end
  if item.InSlot and item.InSlot:IsEquipableSlot() and item.InSlot:GetContainerSlot() == slot then
    return false
  end
  if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, slot) then
    return ItemOperaTool.TryPlaceContainerItem(item, slot)
  end
  local bAvailable = false
  if item.canStack then
    local allItems = slot:GetItems_RefConst()
    for _, inItem in ipairs(allItems) do
      if ItemBaseTool.CheckItemCanCombine(item, inItem) then
        bAvailable = true
        break
      end
    end
  end
  bAvailable = bAvailable or slot:TryFindLocationForItem(item)
  if not bAvailable and not slot:IsDepositorySlot() then
    bAvailable = ItemOperaTool.TryPlaceItems({item}, slot)
  end
  return bAvailable
end

-- Original source @ItemOperaTool.lua, lines 1554-1628.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetContainerOrderByItem]
ItemOperaTool.GetContainerOrderByItem = function(item)
  local ret = {}
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bRunWarehouseLogic then
    for _, specialSlotType in ipairs(SpecialPropsSlots) do
      local specialSlot = Server.InventoryServer:GetSlot(specialSlotType)
      if specialSlot and not specialSlot:GetEquipItem() and specialSlot:CheckItemFitSlot(item) then
        table.insert(ret, specialSlotType)
      end
    end
  end
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local keyChainFeature = keyChainSlot and keyChainSlot:GetEquipItem() and keyChainSlot:GetEquipItem():GetFeature(EFeatureType.Equipment)
  if bRunWarehouseLogic and keyChainFeature and not keyChainFeature:GetExpiredStatus() then
    local keyFeature = item:GetFeature(EFeatureType.Key)
    if keyFeature then
      table.insert(ret, ESlotType.KeyChainContainer)
    end
  end
  local bSafeBoxFirst = false
  if not bRunWarehouseLogic and (not item:IsBullet() or item.InSlot and not item.InSlot:IsSafeBoxContainerSlot()) then
    local safeboxThreshold = Module.Looting.Field:GetSafeBoxPriceThreshold()
    local itemPrice = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(item) * item.num
    local itemPrecePerGrid = itemPrice / (item.length * item.width)
    local bSafeBoxPreferHighValueItem = Module.Looting.Field:GetSafeBoxPreferHighValueItem()
    local bSafeBoxPreferMarkItem = Module.Looting.Field:GetSafeBoxPreferMarkItem()
    local bItemMarked = Server.InventoryServer:CheckItemMarked(item.id)
    if bSafeBoxPreferHighValueItem then
      bSafeBoxFirst = safeboxThreshold <= itemPrecePerGrid
    end
    if not bSafeBoxFirst and bSafeBoxPreferMarkItem then
      bSafeBoxFirst = bItemMarked
    end
    logerror("ItemOperaTool.GetContainerOrderByItem", item.name, item.gid, bSafeBoxFirst, bSafeBoxPreferHighValueItem, itemPrecePerGrid, safeboxThreshold, bSafeBoxPreferMarkItem, bItemMarked)
  end
  if bSafeBoxFirst then
    table.insert(ret, ESlotType.SafeBoxContainer)
  end
  if item:IsBullet() then
    table.insert(ret, ESlotType.Pocket)
    table.insert(ret, ESlotType.ChestHangingContainer)
    table.insert(ret, ESlotType.BagContainer)
  elseif item:IsMedicine() or item:IsUsableItem() then
    table.insert(ret, ESlotType.ChestHangingContainer)
    table.insert(ret, ESlotType.Pocket)
    table.insert(ret, ESlotType.BagContainer)
  elseif item:GetFeature(EFeatureType.Weapon) or item:GetFeature(EFeatureType.Equipment) then
    table.insert(ret, ESlotType.BagContainer)
    table.insert(ret, ESlotType.ChestHangingContainer)
  else
    ret = table.append({}, ULootUtil.GetPlayerContainerOrder(ret))
  end
  local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox)
  local safeBoxFeature = safeBoxSlot and safeBoxSlot:GetEquipItem() and safeBoxSlot:GetEquipItem():GetFeature(EFeatureType.Equipment)
  if safeBoxFeature and not bSafeBoxFirst and not safeBoxFeature:GetExpiredStatus() then
    table.insert(ret, ESlotType.SafeBoxContainer)
  end
  ret = table.unique(ret, true)
  return ret
end

-- Original source @ItemOperaTool.lua, lines 1638-1673.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetItemAvaiableCarrySlot]
ItemOperaTool.GetItemAvaiableCarrySlot = function(item, slotGroup)
  slotGroup = setdefault(slotGroup, ESlotGroup.Player)
  if slotGroup == ESlotGroup.Player then
    if ItemOperaTool.bIsInCollectionRoom then
      slotGroup = ESlotGroup.CollectionRoom
    elseif ItemOperaTool.CheckRunSolChallengeMode() then
      slotGroup = ESlotGroup.SOLChallenge
    end
  end
  local defaultAvailableSlot, allAvailableSlots = nil, {}
  local cachedAvailableSlots = cacheAvailableSlots[item]
  local containersInOrder = ItemOperaTool.GetContainerOrderByItem(item)
  for _, slotType in ipairs(containersInOrder) do
    local itemSlot = Server.InventoryServer:GetSlot(slotType, slotGroup)
    local bSlotAvaiable = false
    if cachedAvailableSlots then
      bSlotAvaiable = table.contains(cachedAvailableSlots, itemSlot)
    else
      bSlotAvaiable = ItemOperaTool.CheckSlotAvaiable(item, itemSlot)
    end
    if bSlotAvaiable and (not (ItemOperaTool.CheckRunWarehouseLogic() and Server.ArmedForceServer:CheckIsRentalStatus()) or not Server.ArmedForceServer:IsRentalReferenceSlot(itemSlot.SlotType)) then
      defaultAvailableSlot = defaultAvailableSlot or itemSlot
      table.insert(allAvailableSlots, itemSlot)
    end
  end
  if not defaultAvailableSlot then
    loginfo(string.format("No suitable slot found for item [%s], return nil.", item.id))
  end
  return defaultAvailableSlot, allAvailableSlots
end

-- Original source @ItemOperaTool.lua, lines 1681-1747.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:VerifyMPItemForTargetSlot]
ItemOperaTool.VerifyMPItemForTargetSlot = function(item, targetSlot, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  local inventorySvr = Server.InventoryServer
  if not targetSlot or not item then
    return false
  end
  local isContainerItem = false
  local isSafeBox = false
  local isKeyChain = false
  local isAdapter = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    local equipmentFeature = itemFeature
    isContainerItem = equipmentFeature:IsContainerItem()
    isSafeBox = equipmentFeature:IsSafeBox()
    isKeyChain = equipmentFeature:IsKeyChain()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  end
  if targetSlot:IsEquipSlot() then
    local curItem = targetSlot:GetEquipItem()
    local curWeaponFeature
    if curItem then
      curWeaponFeature = curItem:GetFeature(EFeatureType.Weapon)
    end
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature then
      if not weaponFeature:CheckWeaponIsValid() then
        if bShowTip then
          Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.WeaponDontHaveEnoughComponents)
        end
        return false
      end
      if ItemOperaTool.CheckRunWarehouseLogic() and not Module.ArmedForce:CheckWeaponItemIsFitCurrentArm(item) then
        if bShowTip then
          local fitArmName = Module.ArmedForce:GetFitArmName(item)
          local str = string.format(Module.ArmedForce.Config.Loc.WeaponNotMatchArm, fitArmName)
          Module.CommonTips:ShowSimpleTip(str)
        end
        return false
      end
    elseif curItem and curWeaponFeature and curWeaponFeature:IsWeapon() and isAdapter then
      if Module.FastEquip:CheckFastEquip(item, curItem, bShowTip) then
        return true
      else
        return false
      end
    end
  end
  if not targetSlot:CheckItemFitSlot(item) then
    if bShowTip then
      Module.CommonTips:ShowSimpleTip(ItemOperaTool.Loc.MPTypeNotFit, 2)
    end
    return false
  end
  return true
end

-- Original source @ItemOperaTool.lua, lines 1752-1770.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoApplyMPItem]
ItemOperaTool.DoApplyMPItem = function(mpItem, targetSlot, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  targetSlot = setdefault(targetSlot, Server.InventoryServer:GetEquipmentDefaultSlot(mpItem, ESlotGroup.MPApply))
  if targetSlot then
    local equipItem = targetSlot:GetEquipItem()
    if equipItem then
      ItemOperaTool.DoUnApplyMPItem(equipItem)
    end
    mpItem:AddToSlot(targetSlot, false, true)
    return true
  else
    logerror("ItemOperaTool.DoApplyMPItem targetSlot is nil", targetSlot, debug.traceback())
  end
end

-- Original source @ItemOperaTool.lua, lines 1773-1779.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoUnApplyMPItem]
ItemOperaTool.DoUnApplyMPItem = function(mpItem)
  local mpDepositSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer, ESlotGroup.MPApply)
  mpItem:RemoveSelf()
  mpItem:AddToSlot(mpDepositSlot, false, true)
  Server.InventoryServer:AddItemToList(mpItem, mpDepositSlot)
  return true
end

-- Original source @ItemOperaTool.lua, lines 1782-1803.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckUseFoldedIcon]
ItemOperaTool.CheckUseFoldedIcon = function(item, isDragging, isUseIVWarehouse)
  isDragging = setdefault(isDragging, false)
  local bUseFoldedIcon = true
  if ItemOperaTool.CheckRunWarehouseLogic() then
    bUseFoldedIcon = isUseIVWarehouse or isDragging
  end
  if item and bUseFoldedIcon and (not (not item.InSlot or item.InSlot:IsEquipableSlot()) or isDragging) then
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    if equipmentFeature and (equipmentFeature:IsBag() or equipmentFeature:IsChestHanging()) then
      return true
    end
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 1809-1835.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoMovePerk]
ItemOperaTool.DoMovePerk = function(srcPerkGid, targetPerkGid, srcWeaponGid, targetWeaponGid, targetSlot, targetPosX, targetPosY)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    Server.InventoryServer:DoMovePerk(srcPerkGid, targetPerkGid, srcWeaponGid, targetWeaponGid, targetSlot, targetPosX, targetPosY)
  else
    local playerInvMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
    local cppMoveCmd = FItemMoveCmd()
    cppMoveCmd.SourceGid = srcPerkGid or 0
    cppMoveCmd.TargetGid = targetPerkGid or 0
    cppMoveCmd.SourceWeaponGid = srcWeaponGid or 0
    cppMoveCmd.TargetWeaponGid = targetWeaponGid or 0
    cppMoveCmd.TargetPos = targetSlot and targetSlot.SlotType or ESlotType.None
    local actualTargetItem
    if targetWeaponGid and targetWeaponGid ~= 0 then
      actualTargetItem = targetWeaponGid
    else
      actualTargetItem = targetPerkGid
    end
    cppMoveCmd.TargetLootObj = Server.LootingServer:GetTargetLootObjs(targetSlot, actualTargetItem)
    cppMoveCmd.TargetX = targetPosX or -1
    cppMoveCmd.TargetY = targetPosY or -1
    playerInvMgr:ClientSendPerkMoveCmd(cppMoveCmd)
  end
end

-- Original source @ItemOperaTool.lua, lines 1839-1859.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:EquipPerk2Weapon]
ItemOperaTool.EquipPerk2Weapon = function(perkInfo, weaponItem)
  local srcPerkGid, targetPerkGid, srcWeaponGid, targetWeaponGid, targetSlotType
  srcPerkGid = perkInfo:GetGid()
  targetWeaponGid = weaponItem.gid
  srcWeaponGid = perkInfo:GetBindWeaponGid() or 0
  local weaponFeature = weaponItem:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:HasPerk() then
    targetPerkGid = weaponFeature:GetPerkInfo():GetGid()
  end
  if srcWeaponGid == targetWeaponGid then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PerkAlreadyOnThisWeapon)
    return
  end
  ItemOperaTool.DoMovePerk(srcPerkGid, targetPerkGid, srcWeaponGid, targetWeaponGid, nil)
end

-- Original source @ItemOperaTool.lua, lines 1863-1874.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:EquipPerkItem2Weapon]
ItemOperaTool.EquipPerkItem2Weapon = function(perkItem, weaponItem)
  if not perkItem or perkItem:GetFeatureType() ~= EFeatureType.WeaponPerk then
    return
  end
  if not weaponItem or weaponItem:GetFeatureType() ~= EFeatureType.Weapon then
    return
  end
  local perkFeature = perkItem:GetFeature(EFeatureType.WeaponPerk)
  ItemOperaTool.EquipPerk2Weapon(perkFeature, weaponItem)
end

-- Original source @ItemOperaTool.lua, lines 1878-1899.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:UnequipPerkFromWeapon]
ItemOperaTool.UnequipPerkFromWeapon = function(weaponItem, targetSlot, targetPosX, targetPosY)
  if not weaponItem or weaponItem:GetFeatureType() ~= EFeatureType.Weapon then
    return
  end
  targetSlot = targetSlot or Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  targetPosX = targetPosX or -1
  targetPosY = targetPosY or -1
  local srcPerkGid
  local weaponFeature = weaponItem:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:HasPerk() then
    srcPerkGid = weaponFeature:GetPerkInfo():GetGid()
  end
  if not srcPerkGid then
    return
  end
  local srcWeaponGid = weaponItem.gid
  ItemOperaTool.DoMovePerk(srcPerkGid, 0, srcWeaponGid, 0, targetSlot, targetPosX, targetPosY)
end

-- Original source @ItemOperaTool.lua, lines 1903-1916.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:UnEquipPerkFromPerkItem]
ItemOperaTool.UnEquipPerkFromPerkItem = function(perkItem, targetSlot)
  local perkFeature = perkItem:GetFeature(EFeatureType.WeaponPerk)
  if not perkFeature then
    return
  end
  local bindWeaponGid = perkFeature:GetBindWeaponGid()
  if not bindWeaponGid then
    return
  end
  ItemOperaTool.DoMovePerk(perkItem.gid, 0, bindWeaponGid, 0, targetSlot)
end

-- Original source @ItemOperaTool.lua, lines 1930-1937.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:StaticBuildDragDropInfo]
ItemOperaTool.StaticBuildDragDropInfo = function(item, itemPreview)
  local bWarehouse = ItemOperaTool.CheckRunWarehouseLogic()
  if bWarehouse then
    return Module.Inventory:CommonBuildDragDropInfoInWH(item, itemPreview)
  else
    return Module.Looting:CommonBuildDragDropInfoInLooting(item, itemPreview)
  end
end

-- Original source @ItemOperaTool.lua, lines 1941-1943.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetEquipSlotStatusByDragDropInfo]
ItemOperaTool.GetEquipSlotStatusByDragDropInfo = function(slot, dragDropInfo)
end

-- Original source @ItemOperaTool.lua, lines 1954-2020.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckItemHaveTeammateBindCondition]
ItemOperaTool.CheckItemHaveTeammateBindCondition = function(inItem, bCheckPrecision)
  bCheckPrecision = setdefault(bCheckPrecision, true)
  if not inItem then
    return false, ItemOperaTool.ETeammateBindConditionType.None
  end
  if ItemOperaTool.bInSettlement then
    local inSlot = inItem.InSlot
    if inItem:CheckIsTeammateBind() then
      return true, ItemOperaTool.ETeammateBindConditionType.SelfTeammateBind
    elseif bCheckPrecision and inItem:IsWeaponModule() then
      local bHaveTeammateBind = false
      
      local function FindTeammateBind(propInfo)
        if not bHaveTeammateBind then
          if propInfo and propInfo.weapon and propInfo.weapon.load_bullets then
            local bullets = propInfo.weapon.load_bullets
            for index, bulletPropInfo in ipairs(bullets) do
              local prop_data = bulletPropInfo
              if ItemOperaTool.CheckRunWarehouseLogic() and prop_data.bind_player and prop_data.bind_type then
                if prop_data.bind_player ~= 0 and prop_data.bind_player ~= Server.AccountServer:GetPlayerId() or prop_data.bind_type >= PropBindingType.BindingTeammate then
                  bHaveTeammateBind = true
                end
              else
                logerror(string.format("ItemOperaTool.CheckItemHaveTeammateBindCondition [子弹] CheckRunWarehouseLogic = %s, id = %s, gid = %s, num = %s, bind_player = %s, bind_type = %s", ItemOperaTool.CheckRunWarehouseLogic(), prop_data.id, prop_data.gid, prop_data.num, prop_data.bind_player, prop_data.bind_type))
              end
            end
          end
          if not bHaveTeammateBind then
            for index, child in pairs(propInfo.components) do
              local prop_data = child.prop_data
              if ItemOperaTool.CheckRunWarehouseLogic() and prop_data.bind_player and prop_data.bind_type then
                if prop_data.bind_player ~= 0 and prop_data.bind_player ~= Server.AccountServer:GetPlayerId() or prop_data.bind_type >= PropBindingType.BindingTeammate then
                  bHaveTeammateBind = true
                else
                  FindTeammateBind(child.prop_data)
                end
              else
                logerror(string.format("ItemOperaTool.CheckItemHaveTeammateBindCondition [配件] CheckRunWarehouseLogic = %s, id = %s, gid = %s, num = %s, bind_player = %s, bind_type = %s", ItemOperaTool.CheckRunWarehouseLogic(), prop_data.id, prop_data.gid, prop_data.num, prop_data.bind_player, prop_data.bind_type))
              end
            end
          end
        end
      end
      
      local propInfo = inItem:GetRawPropInfo()
      FindTeammateBind(propInfo)
      if bHaveTeammateBind then
        return true, ItemOperaTool.ETeammateBindConditionType.HaveTeammateBindAdapter
      end
      return false, ItemOperaTool.ETeammateBindConditionType.None
    end
  end
  return false, ItemOperaTool.ETeammateBindConditionType.None
end

-- Original source @ItemOperaTool.lua, lines 2023-2069.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckSlotHaveTeammateBindCondition]
ItemOperaTool.CheckSlotHaveTeammateBindCondition = function(slot)
  if not slot then
    return false, ItemOperaTool.ETeammateBindConditionType.None
  end
  if ItemOperaTool.bInSettlement then
    local equipItem = slot:GetEquipItem()
    if equipItem and equipItem:CheckIsTeammateBind() then
      return true, ItemOperaTool.ETeammateBindConditionType.TeammateBindingSlotItem
    end
  end
  return false, ItemOperaTool.ETeammateBindConditionType.None
end

-- Original source @ItemOperaTool.lua, lines 2071-2093.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:RenewalPermissionItem]
ItemOperaTool.RenewalPermissionItem = function(itemInfo)
  if not itemInfo then
    loginfo("please check item's legality")
    return
  end
  local itemFeature = itemInfo:GetFeature()
  local canRenewal = itemFeature and itemFeature:CanRenewal()
  if not canRenewal then
    Module.CommonTips:ShowSimpleTip(ItemOperaTool.Loc.ItemUnAllowRenewal)
    loginfo("RenewalItemInfo:", itemInfo.name, itemFeature._expireTimes, itemFeature.currencyType)
    return
  end
  local fConfirmbackIns = SafeCallBack(function()
    Server.InventoryServer:CSDepositBuySafeAndCardPackPermReq(itemInfo)
  end, nil)
  Module.CommonTips:ShowConfirmWindow(string.format(Module.Inventory.Config.Loc.RenewalTipsText, itemFeature._price), fConfirmbackIns, nil, Module.Inventory.Config.Loc.CancelText, Module.Inventory.Config.Loc.ConfirmText)
end

-- Original source @ItemOperaTool.lua, lines 2095-2142.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:TransferSlotItems]
ItemOperaTool.TransferSlotItems = function(slotType)
  local InventoryConfig = Module.Inventory.Config
  local items2Transfer = {}
  local targetContainer = Server.InventoryServer:GetSlot(slotType)
  local insideItems = targetContainer:GetItems_RefConst()
  for _, item in ipairs(insideItems) do
    table.insert(items2Transfer, item)
  end
  local isTransferSeccess
  if #items2Transfer == 0 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseNothing2Transfer)
    return
  else
    Module.Inventory.Config.Events.evtSaveExpansionNum:Invoke()
    local toDepositIds = Server.InventoryServer:GetAllDepositIds()
    ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.ClearBag
    local toDepositMainSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
    for _, item in ipairs(items2Transfer) do
      local bCanTrans = ItemOperaTool.DoPlaceItem(item, toDepositMainSlot, false)
      if not bCanTrans then
        for _, depositId in pairs(toDepositIds) do
          local otherDepositSlot = Server.InventoryServer:GetSlot(depositId)
          if ItemOperaTool.DoPlaceItem(item, otherDepositSlot, false) then
            isTransferSeccess = true
          end
        end
      else
        isTransferSeccess = true
      end
    end
  end
  if not isTransferSeccess then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.InventorySpaceLacking)
  end

  local function fTransferCallback(res)
    if res.result == 0 then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllSuccess)
      Module.Inventory.Config.Events.evtCompareExpansionNum:Invoke()
    else
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllFail)
    end
  end

  Server.InventoryServer:SyncInventoryChanged(fTransferCallback, {allow_partly = true, is_transfer_all = true})
end

-- Original source @ItemOperaTool.lua, lines 2144-2149.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoPlaceContainerItems]
ItemOperaTool.DoPlaceContainerItems = function(containerItem, slot, bShowTip)
  if containerItem and slot then
    return ItemOperaTool.DoPlaceItem(containerItem, slot, bShowTip, nil, {
      bDropItemsFromContainer = slot.SlotType == ESlotType.NearbyPickups
    })
  end
end

-- Original source @ItemOperaTool.lua, lines 2151-2153.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:IsInTestMap]
ItemOperaTool.IsInTestMap = function()
  return IsInEditor() and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game and Server.MatchServer:GetDsRoomId() == 0
end

-- Original source @ItemOperaTool.lua, lines 2155-2163.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckRunSingleClickMoveItemLogic]
ItemOperaTool.CheckRunSingleClickMoveItemLogic = function()
  if not IsHD() and Module.Inventory.Config.bEnableSingleClickTransferMode and ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() and not Facade.GameFlowManager:IsInOBMode() then
    return true
  end
end

-- Original source @ItemOperaTool.lua, lines 2166-2192.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetCurrentSingleClickMoveItem]
ItemOperaTool.GetCurrentSingleClickMoveItem = function()
  if not ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
    return
  end
  local singleClickMoveItem = Module.CommonWidget:PopSingleClickItem()
  if not singleClickMoveItem then
    local uiIns = Module.ItemDetail:GetItemDetailPanelUIIns()
    if uiIns and uiIns.bIsDelayClose and uiIns.IsVisible and uiIns:IsVisible() and uiIns.GetItem then
      singleClickMoveItem = uiIns:GetItem()
    end
  end
  if singleClickMoveItem then
    local SlotsNotAllowOperate
    if ItemOperaTool.CheckRunWarehouseLogic() then
      SlotsNotAllowOperate = Module.Inventory.Config.SlotsNotAllowOperate
    else
      SlotsNotAllowOperate = Module.Looting.Config.SlotsNotAllowOperate
    end
    if singleClickMoveItem and singleClickMoveItem.InSlot and not SlotsNotAllowOperate[singleClickMoveItem.InSlot.SlotType] then
      return singleClickMoveItem
    end
  end
end

-- Original source @ItemOperaTool.lua, lines 2194-2200.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:DoSelectItem]
ItemOperaTool.DoSelectItem = function(itemView, bSelected)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    Module.Inventory:DoSelectItemInWH(itemView, bSelected, false)
  else
    Module.Looting:DoSelectItem(itemView, bSelected)
  end
end

-- Original source @ItemOperaTool.lua, lines 2203-2226.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckMoveItemInfoNeedScrollTo]
ItemOperaTool.CheckMoveItemInfoNeedScrollTo = function(moveItemInfo)
  local lastModifyReason = moveItemInfo.item and moveItemInfo.item:GetLastModifyReason()
  if moveItemInfo.item and (moveItemInfo.Reason == PropChangeType.Add or moveItemInfo.Reason == PropChangeType.Move or moveItemInfo.Reason == PropChangeType.Modify and lastModifyReason ~= EItemInfoUpdatedReason.SearchState) then
    if not ItemOperaTool.CheckRunWarehouseLogic() then
      local currentInteractingBox = Server.LootingServer:GetCurrentInteractingBox()
      if currentInteractingBox and currentInteractingBox:GetCurrentLootingPlayerNum() > 1 then
        local slot = moveItemInfo.item.InSlot
        if slot:GetSlotGroup() ~= ESlotGroup.Player then
          return false
        end
      end
      local itemMainType = moveItemInfo.item.itemMainType
      local itemSubType = moveItemInfo.item.itemSubType
      if (itemMainType == EItemType.Medicine or itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate)) and (lastModifyReason == EItemInfoUpdatedReason.ItemState or lastModifyReason == EItemInfoUpdatedReason.Durability or lastModifyReason == EItemInfoUpdatedReason.DurabilityLimit) then
        return false
      end
    end
    return true
  end
  return false
end

-- Original source @ItemOperaTool.lua, lines 2230-2300.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetItemGidsNeedScrollTo]
ItemOperaTool.GetItemGidsNeedScrollTo = function(itemMoveInfos)
  local needScrollGids = {}
  if not ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() then
    for _, moveItemInfo in ipairs(itemMoveInfos) do
      if moveItemInfo.item then
        needScrollGids[moveItemInfo.item.gid] = true
      end
    end
    return needScrollGids
  end
  local needScrollCmds = {}
  for _, moveItemInfo in ipairs(itemMoveInfos) do
    if ItemOperaTool.CheckMoveItemInfoNeedScrollTo(moveItemInfo) then
      table.insert(needScrollCmds, moveItemInfo)
    end
  end
  if #needScrollCmds == 2 then
    local weaponMoveItemInfo, adapterMoveItemInfo
    local ammoMoveItemInfos = {}
    for _, moveItemInfo in ipairs(needScrollCmds) do
      if moveItemInfo.item then
        if moveItemInfo.item:IsWeapon() then
          weaponMoveItemInfo = moveItemInfo
        elseif moveItemInfo.item:IsBullet() then
          table.insert(ammoMoveItemInfos, moveItemInfo)
        elseif moveItemInfo.item:IsAdapter() then
          adapterMoveItemInfo = moveItemInfo
        end
      end
    end
    if weaponMoveItemInfo then
      if #ammoMoveItemInfos == 1 then
        local ammoMoveItemInfo = ammoMoveItemInfos[1]
        if ammoMoveItemInfo and (ammoMoveItemInfo.Reason == PropChangeType.Add or ammoMoveItemInfo.bIncreaseOrDecrease) then
          needScrollGids[ammoMoveItemInfo.item.gid] = true
        end
      end
      if adapterMoveItemInfo and adapterMoveItemInfo.Reason == PropChangeType.Add then
        needScrollGids[adapterMoveItemInfo.item.gid] = true
      end
    end
    if #ammoMoveItemInfos == 2 then
      if ammoMoveItemInfos[1].Reason == PropChangeType.Add and ammoMoveItemInfos[2].bIncreaseOrDecrease == false then
        needScrollGids[ammoMoveItemInfos[1].item.gid] = true
      elseif ammoMoveItemInfos[1].bIncreaseOrDecrease == false and ammoMoveItemInfos[2].Reason == PropChangeType.Add then
        needScrollGids[ammoMoveItemInfos[2].item.gid] = true
      end
    end
    if needScrollCmds[1].item.itemMainType == needScrollCmds[2].item.itemMainType and needScrollCmds[1].Reason == PropChangeType.Move and needScrollCmds[2].Reason == PropChangeType.Move and 1 == (needScrollCmds[1].NewLoc.ItemSlot.SlotType == ESlotType.MainContainer and 1 or 0) + (needScrollCmds[2].NewLoc.ItemSlot.SlotType == ESlotType.MainContainer and 1 or 0) then
      needScrollGids[needScrollCmds[1].item.gid] = true
      needScrollGids[needScrollCmds[2].item.gid] = true
    end
  elseif #needScrollCmds == 1 then
    needScrollGids[needScrollCmds[1].item.gid] = true
  end
  return needScrollGids
end

-- Original source @ItemOperaTool.lua, lines 2302-2323.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckItemCanMove]
ItemOperaTool.CheckItemCanMove = function(item, targetSlot, bShowTip)
  bShowTip = setdefault(bShowTip, true)
  if not item or not targetSlot then
    return false
  end
  local targetLoc = ItemLocation:NewIns()
  if targetSlot:IsEquipableSlot() then
    targetLoc:InitEquipLoc(targetSlot)
  else
    targetLoc:InitAnywhereLoc(targetSlot, item)
  end
  local oldSlot = item.InSlot
  local oldLocation = oldSlot:GetItemLocation(item)
  local newMoveCmd = ItemMoveCmd:NewIns()
  newMoveCmd:InitCmd(item, oldLocation, targetLoc)
  return newMoveCmd:CheckItemCanMove(bShowTip)
end

-- Original source @ItemOperaTool.lua, lines 2325-2336.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetCurrentMapId]
ItemOperaTool.GetCurrentMapId = function()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return 0
  end
  if IsInEditor() then
    local WorldName = tostring(UGPGameplayStatics.GetWorldName(GetWorld()))
    if string.starts_with(WorldName, "TestMap") then
      return 3901
    end
  end
  return InGameController:Get():GetCurrentMapId()
end

-- Original source @ItemOperaTool.lua, lines 2338-2343.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckKeyIndexMatchCurrentMapId]
ItemOperaTool.CheckKeyIndexMatchCurrentMapId = function(keyIndex, mapId)
  if mapId == nil then
    mapId = ItemOperaTool.GetCurrentMapId()
  end
  return type(keyIndex) == "number" and type(mapId) == "number" and ULootUtil.IsKeyContainerIndexMatchCurrentMap(keyIndex, mapId)
end

-- Original source @ItemOperaTool.lua, lines 2345-2347.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:PlayLootingDropAudio]
ItemOperaTool.PlayLootingDropAudio = function(itemID)
  Module.Looting:PlayDropAudio(itemID)
end

-- Original source @ItemOperaTool.lua, lines 2349-2354.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:GetSelfSlotGroup]
ItemOperaTool.GetSelfSlotGroup = function()
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return Server.LootingServer:GetSelfSlotGroup()
  end
  return ESlotGroup.Player
end

-- Original source @ItemOperaTool.lua, lines 2356-2382.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:ItemCanPutInDIYCabinet]
ItemOperaTool.ItemCanPutInDIYCabinet = function(item)
  local itemMainID = ItemHelperTool.GetMainTypeById(item.id)
  if itemMainID ~= 15 or item:CheckIsBind() then
    return false
  else
    local bInWhiteList = false
    local itemIDString = ULuautils.GetUInt64String(item.id)
    local ItemIDBanExemptionPrefix = UCollectionRoomConstantWrap.GetConstantByName("ItemIDBanExemptionPrefix")
    local prefixArray = string.split(ItemIDBanExemptionPrefix, ",")
    for _, prefix in pairs(prefixArray) do
      if string.starts_with(itemIDString, prefix) then
        bInWhiteList = true
        break
      end
    end
    if not bInWhiteList then
      local itemIDBanPrefix = UCollectionRoomConstantWrap.GetConstantByName("ItemIDBanPrefix")
      prefixArray = string.split(itemIDBanPrefix, ",")
      for _, prefix in pairs(prefixArray) do
        if string.starts_with(itemIDString, prefix) then
          return false
        end
      end
    end
  end
  return true
end

-- Original source @ItemOperaTool.lua, lines 2384-2386.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:CheckSafeBoxFirstByItemId]
ItemOperaTool.CheckSafeBoxFirstByItemId = function(itemId, itemNum)
  return Module.Looting:CheckSafeBoxFirstByItemId(itemId, itemNum)
end

-- Original source @ItemOperaTool.lua, lines 2397-2402.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:AddUseCharacterBusiness]
ItemOperaTool.AddUseCharacterBusiness = function(token)
  loginfo("ItemOperaTool.AddUseCharacterBusiness", token)
  if not table.contains(ItemOperaTool.SafeHouseCharacterIsUsedBy, token) then
    table.insert(ItemOperaTool.SafeHouseCharacterIsUsedBy, token)
  end
end

-- Original source @ItemOperaTool.lua, lines 2404-2407.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:RemoveUseCharacterBusiness]
ItemOperaTool.RemoveUseCharacterBusiness = function(token)
  loginfo("ItemOperaTool.RemoveUseCharacterBusiness", token)
  table.removebyvalue(ItemOperaTool.SafeHouseCharacterIsUsedBy, token)
end

-- Original source @ItemOperaTool.lua, lines 2427-2429.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:IsAutoLootEnabled]
ItemOperaTool.IsAutoLootEnabled = function()
  return not ItemOperaTool.bIsInCollectionRoom and (IsConsole() or ItemOperaTool.bAutoLootOnPCEnabled)
end

-- Original source @ItemOperaTool.lua, lines 2431-2437.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:IsItemIDForbiddenToCarryOut]
ItemOperaTool.IsItemIDForbiddenToCarryOut = function(ItemID)
  local forceType = 0
  if ItemOperaTool.CheckRunSolChallengeMode() then
    forceType = 2
  end
  return UGlobalConstWrapper.IsItemIDForbiddenToCarryOut(ItemID, forceType)
end

-- Original source @ItemOperaTool.lua, lines 2439-2452.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:IsSpecialPropSlotsUnlocked]
ItemOperaTool.IsSpecialPropSlotsUnlocked = function()
  if Module.Looting:IsCreatingUIForCollectionRoom() or ItemOperaTool.bIsInCollectionRoom then
    return false
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    if ItemOperaTool.IsInTestMap() then
      return true
    end
    local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
    return playerState and playerState.bSpecialItemSlotsUnlocked or false
  end
  return Server.InventoryServer.unLockSepSlots
end

-- Original source @ItemOperaTool.lua, lines 2454-2456.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool][string:IsLootPanelOrBag]
ItemOperaTool.IsLootPanelOrBag = function()
  return Facade.ModuleManager:IsModuleValid("Looting") and Module.Looting:IsLootPanelOrBag()
end

return ItemOperaTool
