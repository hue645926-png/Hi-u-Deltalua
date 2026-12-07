-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ItemMoveCmd.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemMoveCmd = {}

-- Original source @ItemMoveCmd.lua, lines 10-12.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:RevertLocalProcess].<upvalue:log>
ItemMoveCmd.ItemMoveCmd_RevertLocalProcess = function(...)
  loginfo("[ItemMoveCmd]", ...)
end

-- Original source @ItemMoveCmd.lua, lines 67-69.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:RecordMoveOperation]
ItemMoveCmd.ItemMoveCmd_RecordMoveOperation = function(operation)
  ItemMoveCmd.LastMoveOperation = operation
end

-- Original source @ItemMoveCmd.lua, lines 114-117.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:Ctor]
ItemMoveCmd.ItemMoveCmd_Ctor = function(self)
  accumulateGid = accumulateGid + 1
  self.gid = accumulateGid
end

-- Original source @ItemMoveCmd.lua, lines 123-164.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:InitCmd]
ItemMoveCmd.ItemMoveCmd_InitCmd = function(self, item, originLoc, targetLoc, moveNum, moveParams)
  self.item = item
  self.targetItems = {}
  self.moveNum = moveNum or item.num
  self.moveParams = moveParams or {}
  self.originLoc = originLoc
  self.targetLoc = targetLoc
  self.bHasCheckedBagSwitch = false
  local bUsed, overlapItems = self.targetLoc:CheckLocationUsed()
  table.removebyvalue(overlapItems, self.item, true)
  self.targetItems = ItemMoveCmd.bIgnoreTargetItems and {} or overlapItems
  self.lootBehavior = nil
  self.clientMoveResult = ItemMoveCmd.EClientMoveResult.Other
  self.moveOperation = ItemMoveCmd.LastMoveOperation
  self.bPrebehave = false
  self.bIsTimeOut = false
  self.bReverted = false
  self.timeoutTimer = nil
end

-- Original source @ItemMoveCmd.lua, lines 166-189.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:CheckShouldMove]
ItemMoveCmd.ItemMoveCmd_CheckShouldMove = function(self)
  if self.originLoc:Equal(self.targetLoc) then
    return false
  end
  if Facade.GameFlowManager:IsInOBMode() then
    return false
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() and (self.moveNum == 0 or self.item and self.moveNum >= self.item.num) and self.originLoc and self.targetLoc and self.originLoc.ItemSlot == self.targetLoc.ItemSlot and (0 > self.targetLoc.X or 0 > self.targetLoc.Y) then
    return false
  end
  return true
end

-- Original source @ItemMoveCmd.lua, lines 193-195.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:GetSourceSlot]
ItemMoveCmd.ItemMoveCmd_GetSourceSlot = function(self)
  return self.originLoc and self.originLoc.ItemSlot or nil
end

-- Original source @ItemMoveCmd.lua, lines 199-201.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:GetTargetSlot]
ItemMoveCmd.ItemMoveCmd_GetTargetSlot = function(self)
  return self.targetLoc and self.targetLoc.ItemSlot or nil
end

-- Original source @ItemMoveCmd.lua, lines 203-217.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:CheckIsValid]
ItemMoveCmd.ItemMoveCmd_CheckIsValid = function(self, bShowTip)
  bShowTip = setdefault(bShowTip, false)
  local bValid = self:_CommonCheckIsValid(bShowTip)
  if bValid then
    if ItemOperaTool.CheckRunWarehouseLogic() then
      bValid = bValid and self:_CheckIsValidInWarehouse(bShowTip)
    else
      bValid = bValid and self:_CheckIsValidInLooting(bShowTip)
    end
  end
  return bValid
end

-- Original source @ItemMoveCmd.lua, lines 219-325.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CommonCheckIsValid]
ItemMoveCmd.ItemMoveCmd_CommonCheckIsValid = function(self, bShowTip)
  if ItemOperaTool.CheckRunWarehouseLogic() and self:_CheckIsRentalStatus(bShowTip) then
    return false
  end
  local srcSlot = self.item and self.item.InSlot or nil
  local srcSlotType = srcSlot and srcSlot.SlotType or nil
  if ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    if srcSlotType and not Module.Inventory.Config.SlotsAllowOperateInCollectionRoom[srcSlotType] then
      return false
    end
    local targetSlot = self.targetLoc and self.targetLoc.ItemSlot or nil
    local targetSlotType = targetSlot and targetSlot.SlotType or nil
    if targetSlotType and not Module.Inventory.Config.SlotsAllowOperateInCollectionRoom[targetSlotType] then
      return false
    end
  end
  local srcSlotGroup = srcSlot and srcSlot:GetSlotGroup() or nil
  if ItemMoveCmd.ENABLE_CHECK_FOR_AUTOLOOT and Module.Looting:IsInAutoLootState() then
    if srcSlotType == ESlotType.ChestHanging or srcSlotType == ESlotType.Bag then
      self:_ShowTip(Module.Looting.Config.Loc.NotAllowedOperateInAutoLoot, bShowTip)
      return false
    end
    if srcSlotGroup ~= Server.LootingServer:GetSelfSlotGroup() then
      self:_ShowTip(Module.Looting.Config.Loc.NotAllowedOperateInAutoLoot, bShowTip)
      return false
    end
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    local playerState = Facade.GameFlowManager:GetPlayerState()
    if isvalid(playerState) and playerState.bJailBreak and self.item and self.item:IsEquipableItem() then
      local targetSlot = self.targetLoc and self.targetLoc.ItemSlot or nil
      if targetSlot and targetSlot:GetSlotGroup() == ESlotGroup.Player then
        self:_ShowTip(Module.Looting.Config.Loc.LootingFail_JailBreakFobidden, bShowTip)
        return false
      end
    end
  end
  if self.item:TryGetRootGunItem() then
  elseif self.item:IsCollectionCabinetItem() then
  else
    local inSlot = self.item.InSlot
    if not inSlot then
      self:_ShowTip(allItemMoveTip.ParamsNotValid, bShowTip)
      return false
    end
    local itemLoc = inSlot:GetItemLocation(self.item)
    if not itemLoc or not self.originLoc:Equal(itemLoc) then
      self:_ShowTip(allItemMoveTip.ParamsNotValid, bShowTip)
      return false
    end
    if not self.targetLoc:CheckLocationValidInSlot() then
      self:_ShowTip(allItemMoveTip.PositonNotValid, bShowTip)
      return false
    end
  end
  if not ItemOperaTool.VerifyItemForTargetSlot(self.item, self.targetLoc.ItemSlot, bShowTip) then
    return false
  end
  if #self.targetItems > 0 then
    if self.moveParams and self.moveParams.bAllowReplace == false then
      return false
    end
    for _, targetItem in ipairs(self.targetItems) do
      if not ItemOperaTool.VerifyItemForTargetSlot(targetItem, self.originLoc.ItemSlot, bShowTip) then
        return false
      end
      local targetItemLoc = self.targetLoc.ItemSlot:GetItemLocation(targetItem)
      if not self.targetLoc:CheckSwapValid(targetItemLoc) then
        self:_ShowTip(allItemMoveTip.PositonNotValid, bShowTip)
        return false
      end
    end
  end
  if not self:_CheckHasEnoughSpace(bShowTip) then
    self.clientMoveResult = ItemMoveCmd.EClientMoveResult.NotEnoughSpace
    return false
  end
  return true
end

-- Original source @ItemMoveCmd.lua, lines 329-416.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CheckHasEnoughSpace]
ItemMoveCmd.ItemMoveCmd_CheckHasEnoughSpace = function(self, bShowTip)
  local srcSlot = self.originLoc.ItemSlot
  local tarSlot = self.targetLoc.ItemSlot
  if self.targetLoc:IsAnywhere() and ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(self.item, tarSlot) then
    local result = ItemOperaTool.TryPlaceContainerItem(self.item, tarSlot)
    if not result then
      local failTip = string.format(allItemMoveTip.NoEnoughSpace, tarSlot:GetSlotName())
      self:_ShowTip(failTip, bShowTip)
    end
    return result
  end
  local cacheLocations = {}
  cacheLocations[self.item] = srcSlot:GetItemLocation(self.item)
  srcSlot:ClearItemPosCache(self.item)
  for _, targetItem in ipairs(self.targetItems) do
    cacheLocations[targetItem] = tarSlot:GetItemLocation(targetItem)
    tarSlot:ClearItemPosCache(targetItem)
  end
  local bValid = true
  local failTip
  local bAllowAutoSort = not self.targetLoc.ItemSlot:IsDepositorySlot() and self.targetLoc:IsAnywhere()
  if tarSlot.SlotType == ESlotType.NearbyPickups then
    bValid = true
  else
    if self.targetLoc:IsAnywhere() then
      bValid = tarSlot:TryFindLocationForItem(self.item) ~= nil
    else
      bValid = ItemMoveCmd.bIgnoreTargetItems or not self.targetLoc:CheckLocationUsed()
    end
    if not bValid and bAllowAutoSort then
      bValid = ItemOperaTool.TryPlaceItems({
        self.item
      }, tarSlot)
    end
    if not bValid and self.targetLoc:IsAnywhere() then
      local allItems = tarSlot:GetItems()
      for _, item in ipairs(allItems) do
        if ItemBaseTool.CheckItemCanCombine(self.item, item) then
          bValid = true
          break
        end
      end
    end
    if not bValid and failTip == nil then
      failTip = string.format(allItemMoveTip.NoEnoughSpace, tarSlot:GetSlotName())
    end
  end
  if bValid and #self.targetItems == 1 then
    tarSlot:SetItemPosFromLoc(self.item, self.targetLoc)
    if srcSlot.SlotType == ESlotType.NearbyPickups then
      bValid = true
    else
      local singleItem = self.targetItems[1]
      bValid = srcSlot:TryFindLocationForItem(singleItem) ~= nil
      if not bValid and bAllowAutoSort then
        bValid = ItemOperaTool.TryPlaceItems({singleItem}, srcSlot)
      end
    end
    tarSlot:ClearItemPosCache(self.item)
  end
  if not bValid and failTip == nil then
    failTip = allItemMoveTip.NoEnoughSpaceForItemPutBack
  end
  srcSlot:SetItemPosFromLoc(self.item, cacheLocations[self.item])
  for _, targetItem in ipairs(self.targetItems) do
    tarSlot:SetItemPosFromLoc(targetItem, cacheLocations[targetItem])
  end
  if not bValid then
    self:_ShowTip(failTip, bShowTip)
  end
  return bValid
end

-- Original source @ItemMoveCmd.lua, lines 427-523.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CheckIsValidInWarehouse]
ItemMoveCmd.ItemMoveCmd_CheckIsValidInWarehouse = function(self, bShowTip)
  local sourceSlot = self.originLoc and self.originLoc.ItemSlot
  local targetSlot = self.targetLoc and self.targetLoc.ItemSlot
  if not sourceSlot or not targetSlot then
    loginfo("ItemMoveCmd:_CheckIsValidInWarehouse: sourceSlot or targetSlot is nil")
    return false
  end
  local sourceSlotGroup = sourceSlot and sourceSlot:GetSlotGroup()
  local targetSlotGroup = targetSlot and targetSlot:GetSlotGroup()
  local sourceSlotType = sourceSlot and sourceSlot.SlotType
  local targetSlotType = targetSlot and targetSlot.SlotType
  local bSourceForbidInMatch = ItemMoveCmd.MatchForbidSlots[sourceSlotType]
  local bTargetForbidInMatch = ItemMoveCmd.MatchForbidSlots[targetSlotType]
  local bInternal = sourceSlotType == targetSlotType
  local bValidInMatch = bInternal or not bSourceForbidInMatch and not bTargetForbidInMatch
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and not bValidInMatch then
    if readyState == 1 then
      self:_ShowTip(allItemMoveTip.InMatching, bShowTip)
    elseif readyState == 2 then
      self:_ShowTip(allItemMoveTip.InReadying, bShowTip)
    end
    return false
  end
  if (sourceSlotGroup == ESlotGroup.Player or targetSlotGroup == ESlotGroup.Player) and Server.ArmedForceServer:CheckIsRentalStatus() and (Server.ArmedForceServer:IsRentalReferenceSlot(sourceSlotType) or Server.ArmedForceServer:IsRentalReferenceSlot(targetSlotType)) then
    self:_ShowTip(allItemMoveTip.RentalStateMoveNotAllowd, bShowTip)
    return false
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and (targetSlotType == ESlotType.KeyChainContainer or targetSlotType == ESlotType.SafeBoxContainer) then
    local slot = Server.InventoryServer:GetSlot(math.floor(targetSlotType / 1000), self.targetLoc.ItemSlot:GetSlotGroup())
    if slot then
      local equipItem = slot:GetEquipItem()
      if equipItem then
        local equipmentFeature = equipItem:GetFeature(EFeatureType.Equipment)
        if equipmentFeature and equipmentFeature:PermissionNotExpired() then
          self:_ShowTip(Module.Inventory.Config.Loc.ExpiredTips, bShowTip)
          return false
        end
      end
    end
  end
  local itemSlotSubIndex = self.targetLoc and self.targetLoc.SubIndex
  local isInKeySlotView = self.targetLoc and self.targetLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer
  if itemSlotSubIndex and isInKeySlotView and not ItemOperaTool.CheckKeyMatchIndex(self.item, itemSlotSubIndex) then
    self:_ShowTip(Module.Inventory.Config.Loc.KeyIndexNotMatch, bShowTip)
  end
  if self:_CheckItemHaveTeammateBindCondition(bShowTip) then
    return false
  end
  local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
  local fromSlotType = self.originLoc.ItemSlot.SlotType
  if not (equipmentFeature and (equipmentFeature:IsKeyChain() or equipmentFeature:IsSafeBox())) or #self.targetItems > 0 then
  elseif fromSlotType == ESlotType.KeyChain or fromSlotType == ESlotType.SafeBox then
    local tip = string.format(allItemMoveTip.UnequipItemNotAllowed, self.item.name)
    self:_ShowTip(tip, bShowTip)
    return false
  end
  return true
end

-- Original source @ItemMoveCmd.lua, lines 533-645.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CheckIsValidInLooting]
ItemMoveCmd.ItemMoveCmd_CheckIsValidInLooting = function(self, bShowTip)
  if not self.item:TryGetRootGunItem() then
    local inSlot = self.item.InSlot
    local slotType = inSlot.SlotType
    if slotType == ESlotType.KeyChain then
      self:_ShowTip(allItemMoveTip.DiscardKeyChainNotAllowed)
      return false
    elseif slotType == ESlotType.SafeBox then
      self:_ShowTip(allItemMoveTip.DiscardSafeboxNotAllowed)
      return false
    end
  end
  if self.originLoc and self.originLoc.ItemSlot and self.originLoc.ItemSlot:IsSOLMeleeWeaponSlot() then
    return false
  end
  if self.targetLoc and self.targetLoc.ItemSlot and self.targetLoc.ItemSlot:IsSOLMeleeWeaponSlot() then
    return false
  end
  if self:_CheckItemBeingUsed(self.item, false) then
    if Facade.GameFlowManager:GetPlayerUin() ~= self.item:GetItemUsingPlayerUin() then
      self:_ShowTip(allItemMoveTip.ItemBeingUsedByOtherPlayer, bShowTip)
    else
      self:_ShowTip(allItemMoveTip.ItemBeingUsed, bShowTip)
    end
    return false
  end
  if self.item:NeedSearchByLocalPlayer() then
    self:_ShowTip(allItemMoveTip.ItemNotSearch, bShowTip)
    return false
  end
  if #self.targetItems > 0 then
    for _, targetItem in ipairs(self.targetItems) do
      if self:_CheckItemBeingUsed(targetItem, false) then
        self:_ShowTip(allItemMoveTip.ItemBeingUsed, bShowTip)
        return false
      end
      if self:_CheckItemNeedSearch(targetItem) then
        self:_ShowTip(allItemMoveTip.ItemNotSearch, bShowTip)
        return false
      end
    end
  end
  local srcSlot = self.originLoc.ItemSlot
  local tarSlot = self.targetLoc.ItemSlot
  if srcSlot and tarSlot and not srcSlot:IsEquipableSlot() and tarSlot:GetEquipItem() and tarSlot:GetContainerSlot() then
    local targetSlotGroup = tarSlot:GetSlotGroup()
    local targetEquipItem = tarSlot:GetEquipItem()
    local targetContainerSlot = tarSlot:GetContainerSlot()
    local items = table.append({}, targetContainerSlot:GetItems())
    if srcSlot == targetContainerSlot then
      table.insert(items, targetEquipItem)
      for index, item in ipairs(items) do
        if item == self.item then
          table.remove(items, index)
          break
        end
      end
    end
    local tempSlot = Server.InventoryServer:GetSlot(ESlotType.TempContainer, targetSlotGroup)
    tempSlot:ResetSlot()
    tempSlot:InitSlot(targetContainerSlot.SlotType, targetSlotGroup, self.item.id)
    local slots = {}
    table.insert(slots, tempSlot)
    for _, SlotType in ipairs(Module.Inventory.Config.ReplaceContainerShellCheckSlots) do
      if SlotType ~= targetContainerSlot.SlotType then
        table.insert(slots, Server.InventoryServer:GetSlot(SlotType, targetSlotGroup))
      end
    end
    local bValid = false
    for _, slot in ipairs(slots) do
      local typeFitItems = {}
      local typeUnfitItems = {}
      for _, item in ipairs(items) do
        if ItemOperaTool.VerifyItemForTargetSlot(item, slot, false) then
          table.insert(typeFitItems, item)
        else
          table.insert(typeUnfitItems, item)
        end
      end
      local _, _, unfitItems = ItemOperaTool.TryPlaceItems(typeFitItems, slot)
      table.append(unfitItems, typeUnfitItems)
      if #unfitItems == 0 then
        bValid = true
        break
      else
        items = unfitItems
      end
    end
    if not bValid then
      self:_ShowTip(allItemMoveTip.NoEnoughSpaceForReplace, bShowTip)
    end
    if not bValid then
      return false
    end
  end
  return true
end

-- Original source @ItemMoveCmd.lua, lines 648-650.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CheckItemNeedSearch]
ItemMoveCmd.ItemMoveCmd_CheckItemNeedSearch = function(self, item)
  return item:NeedSearchByLocalPlayer()
end

-- Original source @ItemMoveCmd.lua, lines 653-671.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CheckItemBeingUsed]
ItemMoveCmd.ItemMoveCmd_CheckItemBeingUsed = function(self, item, bIncludeInside)
  local bItemBeingUsed = item:CheckItemBeingUsed()
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if bItemBeingUsed then
    return true
  elseif bIncludeInside and equipmentFeature and equipmentFeature:IsContainerItem() and item:IsEquipped() then
    local refSlot = item.InSlot
    local containerSlot = Server.InventoryServer:GetRefContainerSlot(refSlot)
    local allItemsInside = containerSlot:GetItems()
    for _, itemInside in ipairs(allItemsInside) do
      local checkItemBeingUsedState2 = itemInside:CheckItemBeingUsed()
      if checkItemBeingUsedState2 then
        return true
      end
    end
  end
  return false
end

-- Original source @ItemMoveCmd.lua, lines 678-682.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_ShowTip]
ItemMoveCmd.ItemMoveCmd_ShowTip = function(self, tip, bShowTip)
  if bShowTip then
    LuaGlobalEvents.evtServerShowTip:Invoke(tip)
  end
end

-- Original source @ItemMoveCmd.lua, lines 684-687.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:CheckLocalMove]
ItemMoveCmd.ItemMoveCmd_CheckLocalMove = function(self)
  local group = self:GetSourceSlot():GetSlotGroup()
  return group == ESlotGroup.Preset or group == ESlotGroup.OutFit
end

-- Original source @ItemMoveCmd.lua, lines 689-714.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:TryMove]
ItemMoveCmd.ItemMoveCmd_TryMove = function(self, bShowTip)
  if not self:CheckIsValid(bShowTip) or not self:CheckShouldMove() then
    self:SendLootBebavior()
    return false
  end
  self:PlayMoveAudio()
  self.clientMoveResult = ItemMoveCmd.EClientMoveResult.Success
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if self:CheckLocalMove() then
      return self:ProcessLocally(false)
    end
    if self.originLoc.ItemSlot:IsExtendSlot() or self.targetLoc.ItemSlot:IsExtendSlot() then
      return Server.InventoryServer:ProcessExtItemMoveCmd(self)
    else
      return Server.InventoryServer:ProcessItemMoveCmd(self)
    end
  else
    return Server.LootingServer:ProcessItemMoveCmd(self)
  end
end

-- Original source @ItemMoveCmd.lua, lines 716-789.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:PlayMoveAudio]
ItemMoveCmd.ItemMoveCmd_PlayMoveAudio = function(self)
  local sourceItemSlot = self.originLoc and self.originLoc.ItemSlot
  local targetItemSlot = self.targetLoc and self.targetLoc.ItemSlot
  if self.item and sourceItemSlot and targetItemSlot then
    if sourceItemSlot.SlotType == ESlotType.NearbyPickups then
      if targetItemSlot.SlotType == ESlotType.NearbyPickups then
        LootingAudioLogic.PlayDropAudio(self.item.id)
      end
      return
    end
    if sourceItemSlot:IsEquipableSlot() and targetItemSlot.SlotType == ESlotType.NearbyPickups and LootingAudioLogic.HasDiscardFromEquipSlot3PAudio(self.item.id) then
      return
    end
    if sourceItemSlot:IsEquipableSlot() and sourceItemSlot:GetSlotGroup() == ESlotGroup.Nearby and targetItemSlot:IsEquipableSlot() and targetItemSlot:GetSlotGroup() == ESlotGroup.Player and LootingAudioLogic.HasInGameEquip3PAudio(self.item.id) then
      return
    end
    if targetItemSlot.SlotType == ESlotType.NearbyPickups then
      if sourceItemSlot:IsEquipableSlot() then
        LootingAudioLogic.PlayDiscardFromEquipSlotAudio(self.item.id)
      else
        LootingAudioLogic.PlayDiscardFromGridAudio(self.item.id)
      end
      return
    end
    local mainSlot
    local bMainSlotIsSource = false
    if sourceItemSlot:GetSlotGroup() == ESlotGroup.DeadBody and targetItemSlot:GetSlotGroup() == ESlotGroup.Player then
      mainSlot = targetItemSlot
      bMainSlotIsSource = false
    elseif targetItemSlot:GetSlotGroup() == ESlotGroup.DeadBody and sourceItemSlot:GetSlotGroup() == ESlotGroup.Player then
      mainSlot = sourceItemSlot
      bMainSlotIsSource = true
    end
    if mainSlot and mainSlot:IsEquipableSlot() then
      if bMainSlotIsSource then
        LootingAudioLogic.PlayUnEquipAudio(self.item.id)
      else
        LootingAudioLogic.PlayEquipAudio(self.item.id)
      end
    elseif targetItemSlot:IsEquipableSlot() and targetItemSlot:GetSlotGroup() ~= ESlotGroup.DeadBody then
      LootingAudioLogic.PlayEquipAudio(self.item.id)
    elseif sourceItemSlot:IsEquipableSlot() and sourceItemSlot:GetSlotGroup() ~= ESlotGroup.DeadBody then
      LootingAudioLogic.PlayUnEquipAudio(self.item.id)
    elseif targetItemSlot.SlotType ~= ESlotType.SafeBoxContainer then
      if LootingAudioLogic.ConsumeIgnoreNextDropAudio() then
        return
      end
      LootingAudioLogic.PlayDropAudio(self.item.id)
    else
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemMoveSafetyBox)
    end
  end
end

-- Original source @ItemMoveCmd.lua, lines 791-804.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:SendLootBebavior]
ItemMoveCmd.ItemMoveCmd_SendLootBebavior = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return
  end
  if not self.lootBehavior then
    self:GenerateLootBehavior()
  end
  if ItemMoveCmd.bDumpLootBehavior then
    logtable(self.lootBehavior)
  end
  LogAnalysisTool.AddTglog(self.lootBehavior)
end

-- Original source @ItemMoveCmd.lua, lines 806-841.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:GenerateLootBehavior]
ItemMoveCmd.ItemMoveCmd_GenerateLootBehavior = function(self, serverMoveResult)
  local lootBehavior = pb.PlayerLootBehavior:New()
  lootBehavior.RoomID = Server.MatchServer:GetDsRoomId()
  lootBehavior.ItemID = self.item.id
  lootBehavior.ItemQuality = self.item.quality
  lootBehavior.ItemMoveWay = self.moveOperation
  if serverMoveResult then
    self.clientMoveResult = serverMoveResult
  end
  if self.clientMoveResult == ItemMoveCmd.EClientMoveResult.Success then
    lootBehavior.Result = 0
    lootBehavior.FailReason = 0
  else
    lootBehavior.Result = 1
    lootBehavior.FailReason = self.clientMoveResult
  end
  lootBehavior.SourceSlotID = self.originLoc.ItemSlot.SlotType
  lootBehavior.TargetSlotID = self.targetLoc.ItemSlot.SlotType
  lootBehavior.IsReplaced = 0 < #self.targetItems and 1 or 0
  local bagContainerSlot = Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer)
  local safeBoxContainerSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer)
  lootBehavior.PlayerCapacity = bagContainerSlot:GetUsedCapacity() + safeBoxContainerSlot:GetUsedCapacity()
  lootBehavior.PlayerTotalCapacity = bagContainerSlot:GetTotalCapacity() + safeBoxContainerSlot:GetTotalCapacity()
  local keyChainContainerSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  lootBehavior.KeyChainCapacity = keyChainContainerSlot:GetUsedCapacity()
  lootBehavior.KeyChainTotalCapacity = keyChainContainerSlot:GetTotalCapacity()
  self.lootBehavior = lootBehavior
  if ItemMoveCmd.LastMoveOperation ~= ItemMoveCmd.EFromOperation.ItemViewDoubleClick then
    ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.None
  else
    Timer.DelayCall(0.2, function()
      ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.None
    end)
  end
end

-- Original source @ItemMoveCmd.lua, lines 843-846.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:GetAllowContainerReplaceFailBackup]
ItemMoveCmd.ItemMoveCmd_GetAllowContainerReplaceFailBackup = function(self)
  return self.moveOperation == ItemMoveCmd.EFromOperation.ItemViewDoubleClick or self.moveOperation == ItemMoveCmd.EFromOperation.ShortKey
end

-- Original source @ItemMoveCmd.lua, lines 848-850.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:IsDropItemsFromContainer]
ItemMoveCmd.ItemMoveCmd_IsDropItemsFromContainer = function(self)
  return self.moveParams and self.moveParams.bDropItemsFromContainer or false
end

-- Original source @ItemMoveCmd.lua, lines 852-854.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:IsForceReplaceShell]
ItemMoveCmd.ItemMoveCmd_IsForceReplaceShell = function(self)
  return self.moveParams and self.moveParams.bForceReplaceShell or false
end

-- Original source @ItemMoveCmd.lua, lines 856-858.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:IsAllowRelocate]
ItemMoveCmd.ItemMoveCmd_IsAllowRelocate = function(self)
  return self.moveParams and self.moveParams.bAllowRelocate or false
end

-- Original source @ItemMoveCmd.lua, lines 863-937.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:CheckPrebehaveAvailable]
ItemMoveCmd.ItemMoveCmd_CheckPrebehaveAvailable = function(self, bPrebehave)
  if not ItemMoveCmd.ENABLE_PREBEHAVE then
    return false
  end
  if self.moveOperation == ItemMoveCmd.EFromOperation.ClearBag then
    return false
  end
  if bPrebehave and not ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() then
    return false
  end
  if self.originLoc.ItemSlot:IsEquipContainerSlot() or self.targetLoc.ItemSlot:IsEquipContainerSlot() then
    return false
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and Server.GuideServer:IsGuideItemDisableOp(self.item.id) then
    return false
  end
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bPrebehave then
    if #self.targetItems == 1 then
      local item = self.targetItems[1]
      if ItemBaseTool.CheckItemCanCombine(self.item, item) then
        return false
      end
    end
    if self.moveNum < self.item.num then
      return false
    end
    if bRunWarehouseLogic and #self.targetItems > 0 then
      if #self.targetItems == 1 then
        local item = self.targetItems[1]
        if item.length ~= self.item.length or item.width ~= self.item.width then
          return false
        end
      else
        return false
      end
    end
    if not bRunWarehouseLogic and (self.originLoc.ItemSlot.SlotType == ESlotType.NearbyPickups or self.targetLoc.ItemSlot.SlotType == ESlotType.NearbyPickups) then
      return false
    end
  end
  if self.targetLoc:IsAnywhere() then
    if bPrebehave and (not self.moveParams or not self.moveParams.bAutoMerge) then
      local exactLoc = ItemOperaTool.FindExactLocation(self.item, self.moveNum, self.targetLoc.ItemSlot)
      self.targetLoc = exactLoc or self.targetLoc
      return exactLoc ~= nil
    end
    return false
  end
  return true
end

-- Original source @ItemMoveCmd.lua, lines 939-1110.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:ProcessLocally]
ItemMoveCmd.ItemMoveCmd_ProcessLocally = function(self, bPrebehave)
  if not self:CheckPrebehaveAvailable(bPrebehave) then
    return false
  end
  log(string.format("ProcessLocally bPrebehave=%s, item=%s", bPrebehave and "TRUE" or "FALSE", self.item.name))
  local moveCmd = self
  local bRunwarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  local bForceRevert = false
  local sourceSlot = moveCmd.originLoc.ItemSlot
  local targetSlot = moveCmd.targetLoc.ItemSlot
  self.itemSourceLocationsForRevert = {}
  self.itemSourceLocationsForRevert[moveCmd.item] = moveCmd.originLoc
  self.itemTargetLocationsForRevert = {}
  self.itemTargetLocationsForRevert[moveCmd.item] = moveCmd.targetLoc
  if not bPrebehave and #moveCmd.targetItems == 1 then
    local targetItem = moveCmd.targetItems[1]
    if ItemBaseTool.CheckItemCanCombine(moveCmd.item, targetItem) then
      local moveNum = math.min(targetItem.maxStackCount - targetItem.num, moveCmd.item.num)
      targetItem.num = targetItem.num + moveNum
      moveCmd.item.num = moveCmd.item.num - moveNum
      if moveCmd.item.num == 0 then
        sourceSlot:RemoveItem(moveCmd.item)
      end
      if not moveCmd.bPrebehave then
        Server.InventoryServer.Events.evtLocalMoveResult:Invoke(moveCmd)
      end
      return true
    end
  end
  local offsets = {}
  local targetLoc = moveCmd.targetLoc
  for _, item in ipairs(moveCmd.targetItems) do
    local inSlot = item.InSlot
    local loc = inSlot:GetItemLocation(item)
    local offset = {
      x = loc.X - targetLoc.X,
      y = loc.Y - targetLoc.Y,
      bRotated = loc.bRotated
    }
    offsets[item.gid] = offset
    self.itemSourceLocationsForRevert[item] = loc
  end
  sourceSlot:RemoveItem(moveCmd.item)
  for _, item in ipairs(moveCmd.targetItems) do
    targetSlot:RemoveItem(item)
  end
  targetSlot:AddItem(moveCmd.item)
  local loc = ItemLocation:NewIns()
  local length, height = moveCmd.item:GetSizeInSlot(targetLoc.ItemSlot.SlotType)
  loc:Init(targetLoc.ItemSlot, targetLoc.X, targetLoc.Y, length, height, targetLoc.SubIndex)
  if targetLoc.bRotated then
    loc.Length = height
    loc.Height = length
    loc:SetRotation(targetLoc.bRotated)
  end
  if not (not loc:IsAnywhere() and loc:CheckLocationValidInSlot()) or loc:CheckLocationUsed() then
    loc = targetSlot:TryFindLocationForItem(moveCmd.item)
    if bPrebehave then
      bForceRevert = true
    end
  end
  if not loc or bForceRevert then
    self:RevertLocalProcess(bPrebehave, false, false)
    return false
  end
  Server.InventoryServer:AddItemToList(moveCmd.item, targetSlot)
  targetSlot:SetItemPosFromLoc(moveCmd.item, loc)
  if bRunwarehouseLogic then
    moveCmd.item:FreshRawPropInfoByLoc(loc)
  end
  local originLoc = moveCmd.originLoc
  for _, item in ipairs(moveCmd.targetItems) do
    local loc = ItemLocation:NewIns()
    local length, height = item:GetSizeInSlot(originLoc.ItemSlot.SlotType)
    loc:Init(originLoc.ItemSlot, originLoc.X, originLoc.Y, length, height, originLoc.SubIndex)
    local offset = offsets[item.gid]
    if offset.bRotated then
      loc.Length = height
      loc.Height = length
      loc:SetRotation(offset.bRotated)
    end
    if offset then
      loc:SetPosition(loc.X + offset.x, loc.Y + offset.y)
    end
    if not (not loc:IsAnywhere() and loc:CheckLocationValidInSlot()) or loc:CheckLocationUsed() then
      loc = sourceSlot:TryFindLocationForItem(item)
      if bPrebehave then
        bForceRevert = true
      end
    end
    if not loc or bForceRevert then
      self:RevertLocalProcess(bPrebehave, false, false)
      return false
    end
    Server.InventoryServer:AddItemToList(item, sourceSlot)
    sourceSlot:AddItem(item)
    sourceSlot:SetItemPosFromLoc(item, loc)
    if bRunwarehouseLogic then
      item:FreshRawPropInfoByLoc(loc)
    end
    self.itemTargetLocationsForRevert[item] = loc
  end
  moveCmd.bPrebehave = bPrebehave
  if moveCmd.bPrebehave then
    local allMoveItems = {
      moveCmd.item
    }
    table.append(allMoveItems, moveCmd.targetItems)
    local itemMoveInfos = {}
    for i, item in ipairs(allMoveItems) do
      if not bRunwarehouseLogic and item:GetRawCppInfo() and item:GetRawCppInfo().LastUpdateReason then
        item:GetRawCppInfo().LastUpdateReason = EItemInfoUpdatedReason.Location
      end
      local itemMoveInfo = {
        item = item,
        OldLoc = self.itemSourceLocationsForRevert[item],
        NewLoc = self.itemTargetLocationsForRevert[item],
        Reason = PropChangeType.Move,
        bNeedScrollTo = true
      }
      table.insert(itemMoveInfos, itemMoveInfo)
    end
    local itemGidsNeedScrollTo = ItemOperaTool.GetItemGidsNeedScrollTo(itemMoveInfos)
    for i, itemMoveInfo in ipairs(itemMoveInfos) do
      itemMoveInfo.bNeedScrollTo = itemMoveInfo.item and itemGidsNeedScrollTo[itemMoveInfo.item.gid] or false
      if bRunwarehouseLogic then
        Server.InventoryServer.Events.evtItemMove:Invoke(itemMoveInfo, i)
      else
        Server.LootingServer.Events.evtLootingItemMove:Invoke(itemMoveInfo)
      end
    end
  else
    Server.InventoryServer.Events.evtLocalMoveResult:Invoke(moveCmd)
  end
  ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.None
  return true
end

-- Original source @ItemMoveCmd.lua, lines 1112-1164.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:RevertLocalProcess]
ItemMoveCmd.ItemMoveCmd_RevertLocalProcess__L1112_1164 = function(self, bPrebehave, bRefreshView, bUseDiffRevert)
  bUseDiffRevert = setdefault(bUseDiffRevert, true)
  log(string.format("ProcessLocally REVERT bPrebehave=%s, item=%s gid=%d bReverted=%s", bPrebehave and "TRUE" or "FALSE", self.item.name, self.item.instanceId, self.bReverted and "TRUE" or "FALSE"))
  if self.bReverted then
    return
  end
  local bRunwarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if not bRunwarehouseLogic and Server.LootingServer.USE_DIFF_REVERT_PREBEHAVE and bUseDiffRevert then
    Server.LootingServer:MarkNeedReloadAllItems("RevertPrebehave")
    return
  end
  self.bReverted = true
  local allMoveItems = {
    self.item
  }
  table.append(allMoveItems, self.targetItems)
  for _, item in ipairs(allMoveItems) do
    item:RemoveSelf()
  end
  for _, item in ipairs(allMoveItems) do
    local loc = self.itemSourceLocationsForRevert[item]
    local targetSlot = loc.ItemSlot
    Server.InventoryServer:AddItemToList(item, targetSlot)
    targetSlot:AddItem(item)
    targetSlot:SetItemPosFromLoc(item, loc)
    if bRunwarehouseLogic then
      item:FreshRawPropInfoByLoc(loc)
    end
  end
  if bRefreshView then
    for i, item in ipairs(allMoveItems) do
      local itemMoveInfo = {
        item = item,
        OldLoc = self.itemTargetLocationsForRevert[item],
        NewLoc = self.itemSourceLocationsForRevert[item],
        Reason = PropChangeType.Move
      }
      if bRunwarehouseLogic then
        Server.InventoryServer.Events.evtItemMove:Invoke(itemMoveInfo, i)
      else
        Server.LootingServer.Events.evtLootingItemMove:Invoke(itemMoveInfo)
      end
    end
  end
end

-- Original source @ItemMoveCmd.lua, lines 1166-1176.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_ShowItemHaveTeammateBindConditionTip]
ItemMoveCmd.ItemMoveCmd_ShowItemHaveTeammateBindConditionTip = function(self, bShowTip, teammateBindConditionReason)
  if teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.SelfTeammateBind then
    self:_ShowTip(allItemMoveTip.TeammateBindingItemTip, bShowTip)
  elseif teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.HaveTeammateBind then
    self:_ShowTip(allItemMoveTip.TeammateBindingContainerExistsTip, bShowTip)
  elseif teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.HaveTeammateBindAdapter then
    self:_ShowTip(allItemMoveTip.TeammateBindingWeaponExistsTip, bShowTip)
  elseif teammateBindConditionReason == ItemOperaTool.ETeammateBindConditionType.TeammateBindingSlotItem then
    self:_ShowTip(allItemMoveTip.TeammateBindingSlotItemTip, bShowTip)
  end
end

-- Original source @ItemMoveCmd.lua, lines 1178-1200.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CheckItemHaveTeammateBindCondition]
ItemMoveCmd.ItemMoveCmd_CheckItemHaveTeammateBindCondition = function(self, bShowTip)
  local bItemHaveTeammateBindCondition, itemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(self.item)
  local bSlotHaveTeammateBindCondition, slotTeammateBindConditionReason = ItemOperaTool.CheckSlotHaveTeammateBindCondition(self.targetLoc.ItemSlot)
  if bItemHaveTeammateBindCondition then
    self:_ShowItemHaveTeammateBindConditionTip(bShowTip, itemTeammateBindConditionReason)
    return true
  elseif bSlotHaveTeammateBindCondition then
    self:_ShowItemHaveTeammateBindConditionTip(bShowTip, slotTeammateBindConditionReason)
    return true
  end
  if #self.targetItems > 0 then
    for _, targetItem in ipairs(self.targetItems) do
      local bTargetItemHaveTeammateBindCondition, targetItemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(targetItem)
      if bTargetItemHaveTeammateBindCondition then
        self:_ShowItemHaveTeammateBindConditionTip(bShowTip, targetItemTeammateBindConditionReason)
        return true
      end
    end
  end
  return false
end

-- Original source @ItemMoveCmd.lua, lines 1202-1224.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:_CheckIsRentalStatus]
ItemMoveCmd.ItemMoveCmd_CheckIsRentalStatus = function(self, bShowTip)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return false
  end
  local sourceSlot = self.originLoc and self.originLoc.ItemSlot
  local targetSlot = self.targetLoc and self.targetLoc.ItemSlot
  if not sourceSlot or not targetSlot then
    return false
  end
  local sourceSlotGroup = sourceSlot and sourceSlot:GetSlotGroup()
  local targetSlotGroup = targetSlot and targetSlot:GetSlotGroup()
  local sourceSlotType = sourceSlot and sourceSlot.SlotType
  local targetSlotType = targetSlot and targetSlot.SlotType
  if (sourceSlotGroup == ESlotGroup.Player or targetSlotGroup == ESlotGroup.Player) and Server.ArmedForceServer:CheckIsRentalStatus() and (Server.ArmedForceServer:IsRentalReferenceSlot(sourceSlotType) or Server.ArmedForceServer:IsRentalReferenceSlot(targetSlotType)) then
    self:_ShowTip(allItemMoveTip.RentalStateMoveNotAllowd, bShowTip)
    return true
  end
end

-- Original source @ItemMoveCmd.lua, lines 1227-1233.
-- First live path: PRIMARY._G[string:ItemMoveCmd][string:CheckItemCanMove]
ItemMoveCmd.ItemMoveCmd_CheckItemCanMove = function(self, bShowTip)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return self:_CheckIsValidInWarehouse(bShowTip)
  else
    return self:_CheckIsValidInLooting(bShowTip)
  end
end

return ItemMoveCmd
