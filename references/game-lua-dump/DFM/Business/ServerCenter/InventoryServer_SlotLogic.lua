-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_SlotLogic
-- Debug sources: @InventoryServer_SlotLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_SlotLogic = {}

-- Original source @InventoryServer_SlotLogic.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetItemDefaultDepositorySlot]
InventoryServer_SlotLogic.GetItemDefaultDepositorySlot = function(self, slotGroup)
  slotGroup = setdefault(slotGroup, ESlotGroup.Player)
  return self:GetSlot(ESlotType.MainContainer, slotGroup)
end

-- Original source @InventoryServer_SlotLogic.lua, lines 20-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetExtendItemTargetSlot]
InventoryServer_SlotLogic.GetExtendItemTargetSlot = function(self)
  if Server.InventoryServer:GetItemAvaiableDepositSlotNum() <= 0 then
    return nil
  end
  local extId = self:GetAvailableExtId()
  if extId then
    return self:GetSlot(extId)
  else
    return nil
  end
end

-- Original source @InventoryServer_SlotLogic.lua, lines 34-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetItemAvaiableDepositSlot]
InventoryServer_SlotLogic.GetItemAvaiableDepositSlot = function(self, item)
  for _, depositId in ipairs(self:GetAllDepositIds()) do
    local depositSlot = self:GetSlot(depositId)
    if depositSlot:CheckItemFitSlot(item) then
      local newLoc = depositSlot:TryFindLocationForItem(item)
      if newLoc then
        return depositSlot, newLoc
      end
    end
  end
  return nil, nil
end

-- Original source @InventoryServer_SlotLogic.lua, lines 48-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetAllItemAvaiableDepositSlots]
InventoryServer_SlotLogic.GetAllItemAvaiableDepositSlots = function(self, item)
  local slots = {}
  for _, depositId in ipairs(self:GetAllDepositIds()) do
    local depositSlot = self:GetSlot(depositId)
    if depositSlot:CheckItemFitSlot(item) then
      table.insert(slots, depositSlot)
    end
  end
  return slots
end

-- Original source @InventoryServer_SlotLogic.lua, lines 61-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetEquipmentDefaultSlot]
InventoryServer_SlotLogic.GetEquipmentDefaultSlot = function(self, item, slotGroup)
  slotGroup = setdefault(slotGroup, ESlotGroup.Player)
  if slotGroup == ESlotGroup.Player then
    if ItemOperaTool.bIsInCollectionRoom then
      slotGroup = ESlotGroup.CollectionRoom
    elseif ItemOperaTool.CheckRunSolChallengeMode() then
      slotGroup = ESlotGroup.SOLChallenge
    end
  end
  if not item:IsEquipableItem() then
    loginfo("This item is not an equitable item.")
    return nil
  end
  if item.itemMainType == EItemType.Receiver then
    if item.itemSubType == ItemConfig.EWeaponItemType.Pistol then
      local slot = self:GetSlot(ESlotType.Pistrol, slotGroup)
      if slot and slot:CheckItemFitSlot(item) then
        return slot
      end
    end
    if item.itemSubType == ItemConfig.EWeaponItemType.Melee or item.itemSubType == ItemConfig.EWeaponItemType.EmptyHand then
      local slot = self:GetSlot(ESlotType.MeleeWeapon, slotGroup)
      if slot and slot:CheckItemFitSlot(item) then
        return slot
      end
    end
    for _, slotType in ipairs(SOLWeaponSlotType) do
      if slotType ~= ESlotType.MainWeaponRight then
        local slot = self:GetSlot(slotType, slotGroup)
        if slot and slot:CheckItemFitSlot(item) then
          return slot
        end
      end
    end
  end
  for k, slotType in pairs(EActualSlotType) do
    if slotType > ESlotType.EquipmentStart and slotType < ESlotType.EquipmentEnd and slotType ~= ESlotType.PVEMainWeaponLeft and slotType ~= ESlotType.PVEMainWeaponRight and slotType ~= ESlotType.MainWeaponRight or table.contains(SpecialPropsSlots, slotType) then
      local slot = self:GetSlot(slotType, slotGroup)
      if slot and slot:CheckItemFitSlot(item) then
        return slot
      end
    end
  end
  loginfo("No suitable slot found, return nil.")
  return nil
end

-- Original source @InventoryServer_SlotLogic.lua, lines 120-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetAllEquipSlots]
InventoryServer_SlotLogic.GetAllEquipSlots = function(self, item, slotGroup)
  local ret = {}
  if not item:IsEquipableItem() then
    loginfo("This item is not an equitable item.")
    return ret
  end
  for k, slotType in pairs(EActualSlotType) do
    local slot = self:GetSlot(slotType, slotGroup)
    if slot:CheckItemFitSlot(item) then
      table.insert(ret, slot)
    end
  end
  return ret
end

-- Original source @InventoryServer_SlotLogic.lua, lines 139-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetEquipmentAvailableSlot]
InventoryServer_SlotLogic.GetEquipmentAvailableSlot = function(self, item, slotGroup)
  slotGroup = setdefault(slotGroup, ESlotGroup.Player)
  if slotGroup == ESlotGroup.Player then
    if ItemOperaTool.bIsInCollectionRoom then
      slotGroup = ESlotGroup.CollectionRoom
    elseif ItemOperaTool.CheckRunSolChallengeMode() then
      slotGroup = ESlotGroup.SOLChallenge
    end
  end
  if not item:IsEquipableItem() then
    loginfo("This item is not an equitable item.")
    return nil
  end
  local mainItemSlot = self:GetEquipmentDefaultSlot(item, slotGroup)
  if not mainItemSlot then
    return nil
  end
  local subItemSlot, targetEquipSlot, leftWeapon, rightWeapon
  if mainItemSlot.SlotType == ESlotType.MainWeaponLeft then
    subItemSlot = self:GetSlot(ESlotType.MainWeaponRight, slotGroup)
    leftWeapon = mainItemSlot:GetEquipItem()
    rightWeapon = subItemSlot:GetEquipItem()
    local pistrolSlot = self:GetSlot(ESlotType.Pistrol, slotGroup)
    local pistrolWeapon = pistrolSlot:GetEquipItem()
    if not leftWeapon then
      targetEquipSlot = mainItemSlot
    elseif not rightWeapon then
      targetEquipSlot = subItemSlot
    elseif not pistrolWeapon and pistrolSlot:CheckItemFitSlot(item) then
      targetEquipSlot = pistrolSlot
    else
      targetEquipSlot = mainItemSlot
    end
  else
    targetEquipSlot = mainItemSlot
  end
  return targetEquipSlot
end

-- Original source @InventoryServer_SlotLogic.lua, lines 183-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetEquipmentEmptySlot]
InventoryServer_SlotLogic.GetEquipmentEmptySlot = function(self, item, slotGroup, bPrintLog)
  slotGroup = setdefault(slotGroup, ESlotGroup.Player)
  bPrintLog = setdefault(bPrintLog, false)
  if slotGroup == ESlotGroup.Player then
    if ItemOperaTool.bIsInCollectionRoom then
      slotGroup = ESlotGroup.CollectionRoom
    elseif ItemOperaTool.CheckRunSolChallengeMode() then
      slotGroup = ESlotGroup.SOLChallenge
    end
  end
  local availableSlot = self:GetEquipmentAvailableSlot(item, slotGroup)
  if not availableSlot then
    if bPrintLog then
      loginfo("InventoryServer:GetEquipmentEmptySlot unable to find available slot")
    end
    return nil
  end
  local equippedItem = availableSlot:GetEquipItem()
  if availableSlot and equippedItem then
    if bPrintLog then
      loginfo("InventoryServer:GetEquipmentEmptySlot available slot", availableSlot:GetSlotGroup(), "has equipped item", availableSlot.SlotType, equippedItem.name, equippedItem.gid)
    end
    return nil
  end
  return availableSlot
end

-- Original source @InventoryServer_SlotLogic.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetItemAvaiableCarrySlot]
InventoryServer_SlotLogic.GetItemAvaiableCarrySlot = function(self, item, slotGroup)
  return ItemOperaTool.GetItemAvaiableCarrySlot(item, slotGroup)
end

-- Original source @InventoryServer_SlotLogic.lua, lines 228-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetItemCanUseCarrySlot]
InventoryServer_SlotLogic.GetItemCanUseCarrySlot = function(self, item, slotGroup, bIgnoreInSlot)
  bIgnoreInSlot = setdefault(bIgnoreInSlot, false)
  local defaultCanUseSlot, allCanUseSlots = nil, {}
  local containersInOrder = {
    ESlotType.BagSpaceContainer,
    ESlotType.SafeBoxContainer
  }
  local keyFeature = item:GetFeature(EFeatureType.Key)
  if keyFeature then
    table.insert(containersInOrder, 1, ESlotType.KeyChainContainer)
  end
  for _, slotType in ipairs(containersInOrder) do
    local itemSlot = self:GetSlot(slotType, slotGroup)
    if (not bIgnoreInSlot and itemSlot ~= inSlot or bIgnoreInSlot) and itemSlot:CheckItemFitSlot(item) then
      defaultCanUseSlot = defaultCanUseSlot or itemSlot
      table.insert(allCanUseSlots, itemSlot)
    end
  end
  if not defaultCanUseSlot then
    loginfo(string.format("No can use slot found for item [%s], return nil.", item.id))
  end
  return defaultCanUseSlot, allCanUseSlots
end

-- Original source @InventoryServer_SlotLogic.lua, lines 260-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetRefContainerSlot]
InventoryServer_SlotLogic.GetRefContainerSlot = function(self, containerItemSlot)
  if containerItemSlot:IsEquipContainerSlot() then
    local slotType = containerItemSlot:GetContainerSlotType()
    local slotGroup = containerItemSlot:GetSlotGroup()
    return self:GetSlot(slotType, slotGroup)
  end
end

-- Original source @InventoryServer_SlotLogic.lua, lines 272-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:GetRefContainerItemSlot]
InventoryServer_SlotLogic.GetRefContainerItemSlot = function(self, containerSlot)
  if containerSlot:IsContainerSlot() then
    local slotType = containerSlot:GetContainerType()
    local slotGroup = containerSlot:GetSlotGroup()
    return self:GetSlot(slotType, slotGroup)
  end
end

-- Original source @InventoryServer_SlotLogic.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SlotLogic][string:SetDragDropInfoGroups]
InventoryServer_SlotLogic.SetDragDropInfoGroups = function(self, slotGroups)
  self._dragDropGroups = slotGroups
end

return InventoryServer_SlotLogic
