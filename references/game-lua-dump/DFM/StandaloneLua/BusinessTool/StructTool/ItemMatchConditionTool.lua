-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool
-- Debug sources: @ItemMatchConditionTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemMatchConditionTool = {}

-- Original source @ItemMatchConditionTool.lua, lines 11-30.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckItemMatchSOLCondition]
ItemMatchConditionTool.CheckItemMatchSOLCondition = function(item, slot, subType, bIgnorePartsCheck)
  bIgnorePartsCheck = setdefault(bIgnorePartsCheck, false)
  local slotType = slot.SlotType
  if ItemHelperTool.IsSOLArmedForceSlotType(slotType) then
    return true
  elseif not subType or subType == 0 then
    return slot:CheckItemFitSlot(item, bIgnorePartsCheck)
  else
    local bFitSlot, eFailedReason = slot:CheckItemFitSlot(item, bIgnorePartsCheck)
    local checkSubType = item.itemSubType
    bFitSlot = bFitSlot and checkSubType == subType
    if not bFitSlot then
      logwarning("ItemMatchConditionTool.CheckItemMatchSOLCondition(item, slot, subType) subType检查不匹配 bFitSlot", bFitSlot, item.id, slot.SlotType, ItemSlot.__DebugOnly_ItemFitReasonName(eFailedReason), " item.itemSubType, subType:", item.itemSubType, subType, "checkSubType:", checkSubType)
    end
    return bFitSlot
  end
end

-- Original source @ItemMatchConditionTool.lua, lines 32-40.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckItemMatchSOLConditionByType]
ItemMatchConditionTool.CheckItemMatchSOLConditionByType = function(item, slotType, subType, bIgnorePartsCheck)
  local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
  if slot then
    return ItemMatchConditionTool.CheckItemMatchSOLCondition(item, slot, subType, bIgnorePartsCheck)
  else
    logerror("ItemMatchConditionTool.CheckItemMatchSOLConditionByType Slot is nil")
    return false
  end
end

-- Original source @ItemMatchConditionTool.lua, lines 43-90.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckItemMatchMPCondition]
ItemMatchConditionTool.CheckItemMatchMPCondition = function(item, slot, subType, bIgnoreMPRule, bIgnorePartsCheck)
  bIgnoreMPRule = setdefault(bIgnoreMPRule, false)
  bIgnorePartsCheck = setdefault(bIgnorePartsCheck, false)
  if ItemHelperTool.IsMPArmedForceSlotType(slot.SlotType) then
    return true
  else
    if not bIgnoreMPRule and slot.SlotType ~= ESlotType.MP_MeleeWeapon then
      local bFitRule = Server.ArmedForceServer:CheckIsFitCurArmRule(item.id, slot.SlotType)
      if not bFitRule then
        logwarning("ItemMatchConditionTool.CheckItemMatchMPCondition(item, slot, subType) bFitRule", bFitRule, item.id, slot.SlotType)
        return false
      end
    end
    if not subType or subType == 0 then
      local bFitSlot, eFailedReason = slot:CheckItemFitSlot(item, bIgnorePartsCheck)
      if not bFitSlot then
        logwarning("ItemMatchConditionTool.CheckItemMatchMPCondition(item, slot, subType) allSubType 检查不匹配 bFitSlot", bFitSlot, item.id, slot.SlotType, ItemSlot.__DebugOnly_ItemFitReasonName(eFailedReason))
      end
      return bFitSlot
    else
      local bFitSlot, eFailedReason = slot:CheckItemFitSlot(item, bIgnorePartsCheck)
      local checkSubType = item.itemSubType
      bFitSlot = bFitSlot and checkSubType == subType
      if not bFitSlot then
        logwarning("ItemMatchConditionTool.CheckItemMatchMPCondition(item, slot, subType) subType检查不匹配 bFitSlot", bFitSlot, item.id, slot.SlotType, ItemSlot.__DebugOnly_ItemFitReasonName(eFailedReason), " item.itemSubType, subType:", item.itemSubType, subType, "checkSubType:", checkSubType)
      end
      return bFitSlot
    end
  end
end

-- Original source @ItemMatchConditionTool.lua, lines 92-100.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckItemMatchMPConditionByType]
ItemMatchConditionTool.CheckItemMatchMPConditionByType = function(item, slotType, subType, bIgnoreMPRule, bIgnorePartsCheck)
  local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.MPApply)
  if slot then
    return ItemMatchConditionTool.CheckItemMatchMPCondition(item, slot, subType, bIgnoreMPRule, bIgnorePartsCheck)
  else
    logerror("ItemMatchConditionTool.CheckItemMatchMPConditionByType Slot is nil")
    return false
  end
end

-- Original source @ItemMatchConditionTool.lua, lines 103-117.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckWeaponCanFoldByPropInfo]
ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo = function(propInfo, slotType, bIsSOL)
  local bIsSOLWeaponSlotType = ItemHelperTool.IsSOLWeaponSlotType(slotType)
  bIsSOL = setdefault(bIsSOL, bIsSOLWeaponSlotType)
  local itemMainTypeID = ItemHelperTool.GetMainTypeById(propInfo.id)
  if itemMainTypeID ~= EItemType.Weapon and itemMainTypeID ~= EItemType.Receiver then
    return true
  end
  local bNotFitSlot = false
  local itemIDs = WeaponAssemblyTool.GetItemIDsByPropInfo(propInfo, false, false, true)
  local notFitPartIDs = {}
  bNotFitSlot, notFitPartIDs = UAssembleWeaponDataLibrary.HasNotMatchSlotPart(itemIDs, slotType, notFitPartIDs, bIsSOL)
  return not bNotFitSlot, notFitPartIDs
end

-- Original source @ItemMatchConditionTool.lua, lines 120-130.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckCanMoveToSlot].<upvalue:FindRowByItemRange>
ItemMatchConditionTool.CheckCanMoveToSlot = function(dataTable, item)
  if not dataTable then
    return nil
  end
  for _, row in pairs(dataTable) do
    if row.ItemId and ItemHelperTool.CheckItemIdInRange(item.id, row.ItemId) then
      return row
    end
  end
  return nil
end

-- Original source @ItemMatchConditionTool.lua, lines 133-181.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckCanMoveToSlot]
ItemMatchConditionTool.CheckCanMoveToSlot__L133_181 = function(item, slotType)
  local weaponPartsTable = Facade.TableManager:GetTable("UncarryableItem")
  local partRow = FindRowByItemRange(weaponPartsTable, item)
  if partRow then
    if partRow.WhiteIDList and ItemHelperTool.CheckItemIdInMultiRange(item.id, partRow.WhiteIDList) then
      return false
    end
    local qualityFilter = partRow.QualityFilter and tonumber(partRow.QualityFilter) or 0
    local valueFilter = partRow.ValueFilter and tonumber(partRow.ValueFilter) or 0
    if qualityFilter > (item.quality or 0) or valueFilter > (item:GetTotalMallSellPrice() or 0) then
      return false
    end
    local bannedInfos = string.split(partRow.UncarryablePropSlot, ",")
    local maxNum = partRow.CarryableMaxNum
    local carryableNum = 0
    if bannedInfos and maxNum ~= 0 and table.contains(bannedInfos, tostring(slotType)) then
      if table.contains(bannedInfos, tostring(item.InSlot.SlotType)) then
        return false
      end
      local checkSlot = {
        ESlotType.BagContainer,
        ESlotType.ChestHangingContainer,
        ESlotType.Pocket,
        ESlotType.SafeBoxContainer
      }
      for _, type in ipairs(checkSlot) do
        local slot = Server.InventoryServer:GetSlot(type, ESlotGroup.Player)
        if slot then
          carryableNum = carryableNum + slot:GetItemNumById(item.id)
        end
      end
      if maxNum <= carryableNum then
        return true, maxNum
      else
        return false
      end
    end
    if bannedInfos and table.contains(bannedInfos, tostring(slotType)) then
      return true
    end
  end
end

-- Original source @ItemMatchConditionTool.lua, lines 185-222.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool][string:CheckExpirePartWeaponToSlot]
ItemMatchConditionTool.CheckExpirePartWeaponToSlot = function(item, slotType)
  if not item then
    return true
  end
  if not ItemHelperTool.IsSOLWeaponSlotType(slotType) then
    return true
  end
  if not item:IsWeaponFromItemType() then
    return true
  end
  local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
  local isExpiredItem, expireTime = item:IsExpiredItem()
  if isExpiredItem and expireTime and currentTimestamp > expireTime then
    return false
  end
  local propInfo = item:GetRawPropInfo()
  if propInfo then
    local bHasExpiredPart = WeaponAssemblyTool.HasExpiredPartOnly(propInfo)
    if bHasExpiredPart then
      return false
    end
  end
  return true
end

return ItemMatchConditionTool
