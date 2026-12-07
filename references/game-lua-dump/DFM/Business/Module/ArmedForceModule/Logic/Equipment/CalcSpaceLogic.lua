-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Equipment.CalcSpaceLogic
-- Debug source: @CalcSpaceLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/Equipment/CalcSpaceLogic.lua
-- Native chunk: module_bytecode/000198_CalcSpaceLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local CalcSpaceLogic = {}

function CalcSpaceLogic.GetApplicationMaxMergeFillNumById(itemId, targetSlotTypeList, curSupplyType)
  local spaceNum = Server.InventoryServer:CalMaxNumOfItemCanPlace(itemId, targetSlotTypeList)
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  local maxFillNum = spaceNum * maxStackNum
  local mergeCount = 0
  local mapSupplyType2InvInfos = Module.ArmedForce.Field:GetMapSupplyType2InvInfos()
  local curIdInfos = mapSupplyType2InvInfos[itemId]
  if curIdInfos then
    for k, v in ipairs(curIdInfos) do
      if table.contains(targetSlotTypeList, v.infoInSlot.SlotType) then
        local findNum = v.infoNum
        if maxStackNum > findNum then
          mergeCount = mergeCount + (maxStackNum - findNum)
        end
      end
    end
  end
  maxFillNum = maxFillNum + mergeCount
  return maxFillNum
end

function CalcSpaceLogic.CheckMedicineEquipSlotEmpty()
  local slot = Server.InventoryServer:GetSlot(ESlotType.Medicine)
  local mediItem = slot:GetEquipItem()
  if not mediItem then
    return true
  end
  local healthFeature = mediItem:GetFeature(EFeatureType.Health)
  if healthFeature and healthFeature:IsMedicine() then
    return false
  else
    return true
  end
end

function CalcSpaceLogic.GetRangeNum(mergeDataInfo, targetSlot)
  local maxChooseNum = 0
  local minChooseNum = 0
  local equipedNum = CalcSpaceLogic.GetMergeInfoEquipedNum(mergeDataInfo)
  local deposSlotIds = Server.InventoryServer:GetAllDepositIds()
  local bContainer = targetSlot:IsContainerSlot()
  if mergeDataInfo:GetIsStackItem() then
    if mergeDataInfo:GetIsDeposData() then
      local maxMoveToDeposNum = CalcSpaceLogic.GetApplicationMaxMergeFillNumById(mergeDataInfo.itemId, deposSlotIds)
      minChooseNum = equipedNum <= maxMoveToDeposNum and 0 or equipedNum - maxMoveToDeposNum
      local ownNum = mergeDataInfo:GetOwnTotalNum()
      if targetSlot then
        if not bContainer then
          maxChooseNum = ownNum <= mergeDataInfo.maxStackNum and ownNum or mergeDataInfo.maxStackNum
        else
          local maxFillTargetNum = CalcSpaceLogic.GetApplicationMaxMergeFillNumById(mergeDataInfo.itemId, {
            targetSlot.SlotType
          })
          maxFillTargetNum = maxFillTargetNum + equipedNum
          maxChooseNum = ownNum <= maxFillTargetNum and ownNum or maxFillTargetNum
        end
      else
        maxChooseNum = 0
      end
    else
      local shopBuyLimitNum = mergeDataInfo:GetSItem().purchaseLimit
      local maxBuyMoreNum = CalcSpaceLogic.GetApplicationMaxMergeFillNumById(mergeDataInfo.itemId, deposSlotIds)
      if targetSlot then
        if not bContainer then
          maxChooseNum = mergeDataInfo.maxStackNum
        else
          maxChooseNum = math.min(shopBuyLimitNum, maxBuyMoreNum)
        end
      else
        maxChooseNum = 0
      end
    end
  else
    maxChooseNum = 1
  end
  return minChooseNum, maxChooseNum
end

function CalcSpaceLogic.GetMergeInfoEquipedNum(mergeDataInfo)
  local item = mergeDataInfo:GetRepresentativeItem()
  local defaultEquipSlot = ItemOperaTool.GetItemDefaultEquipSlot(item)
  local slotEquipedNum = 0
  if defaultEquipSlot then
    slotEquipedNum = mergeDataInfo:GetEquipedNumBySlot(defaultEquipSlot)
  end
  print("default equip targetSlot EquipedNum:", slotEquipedNum)
  return slotEquipedNum
end

function CalcSpaceLogic.GetMergeInfoTargetSlotCarryNum(mergeDataInfo, targetSlot)
  local slotEquipedNum = 0
  if targetSlot then
    slotEquipedNum = mergeDataInfo:GetEquipedNumBySlot(targetSlot)
  end
  print("default equip targetSlot EquipedNum:", slotEquipedNum)
  return slotEquipedNum
end

function CalcSpaceLogic.CheckContainerIsEnableBattle()
  return true
end

return CalcSpaceLogic
