-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataLogic
-- Debug source: @BattleFieldSelectionDataLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/BattleField/BattleFieldSelectionDataLogic.lua
-- Native chunk: module_bytecode/000196_BattleFieldSelectionDataLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local BattleFieldSelectionDataLogic = {}
local ArmedForcePresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemSortTool = require("DFM.StandaloneLua.BusinessTool.ItemSortTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
local AssemblySelectionDataStruct = require("DFM.Business.Module.ArmedForceModule.Data.AssemblySelectionDataStruct")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local SlotConfig = require("DFM.Business.DataStruct.InventoryStruct.SlotConfig")
require("DFM.Business.DataStruct.GoodsStruct.GoodsItemStruct")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local ArmedForceSelectionCommonLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Selection.ArmedForceSelectionCommonLogic")
local ArmedForceExpiredLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic")

function BattleFieldSelectionDataLogic._CreateSelectionData(id, selectionDataType, data, targetSlotType)
  local slot = Server.InventoryServer:GetSlot(targetSlotType, ESlotGroup.MPApply)
  local equipedItem = slot:GetEquipItem()
  local curItem = data
  local bUsed
  if ItemHelperTool.IsMPArmedForceSlotType(targetSlotType) then
    local curShowHeroId = Module.Hero:GetCurShowHeroId()
    bUsed = Server.HeroServer:IsItemIdUsedByHidAndModeAndSlotType(curItem.id, curShowHeroId, EArmedForceMode.MP, targetSlotType)
  elseif targetSlotType == ESlotType.MP_MeleeWeapon then
    bUsed = equipedItem and equipedItem.id == curItem.id and true or false
  else
    bUsed = equipedItem and equipedItem.gid == curItem.gid and true or false
  end
  local assemblySelectionDataIns = AssemblySelectionDataStruct:NewIns(id, selectionDataType, data, targetSlotType)
  assemblySelectionDataIns.bSample = bUsed
  return assemblySelectionDataIns
end

function BattleFieldSelectionDataLogic.GenMPSelectionDataList(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  Module.ArmedForce.Field:SetCurPropSlotSubType(subType)
  if ItemHelperTool.IsMPArmedForceSlotType(itemSlot.SlotType) then
    return BattleFieldSelectionDataLogic._GenMPMergeDataList_ArmedForceProp(itemSlot, subType, slotGroupId, isGun)
  elseif itemSlot.SlotType == ESlotType.MP_MeleeWeapon then
    return BattleFieldSelectionDataLogic._GenMPMergeDataList_Melee(itemSlot, subType, slotGroupId, isGun)
  elseif itemSlot.SlotType == ESlotType.MP_ArmedForceTDMProp then
    return BattleFieldSelectionDataLogic._GenMPMergeDataList_TDMProp(itemSlot, subType, slotGroupId, isGun)
  else
    return BattleFieldSelectionDataLogic._GenMPMergeDataList_NormalMP(itemSlot, subType, slotGroupId, isGun)
  end
end

function BattleFieldSelectionDataLogic._GenMPMergeDataList_Melee(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  assertlog(slotGroupId == ESlotGroup.MPApply, "生成MP装备列表失败，需要设置slotGroupId为：ESlotGroup.MPApply")
  
  local function fGetFindItems(meleeWeaponId)
    return Server.InventoryServer:GetItemsById(meleeWeaponId, ESlotGroup.MPApply)
  end
  
  local fCheckItemFitCondition = ItemMatchConditionTool.CheckItemMatchMPCondition
  
  local function fCreateSelectionData(id, selectionDataType, data, slotType)
    return BattleFieldSelectionDataLogic._CreateSelectionData(id, selectionDataType, data, slotType)
  end
  
  local fSortSelectionData = ItemSortTool.SortSelectionCommonDatas
  local selectionDataList = ArmedForceSelectionCommonLogic.CommonGenMeleeMergeDataListV2(itemSlot, subType, slotGroupId, isGun, fGetFindItems, fCheckItemFitCondition, fCreateSelectionData, fSortSelectionData)
  if selectionDataList[1] then
    local first = selectionDataList[1]
    local firstCopy = BattleFieldSelectionDataLogic._CreateSelectionData(first.itemId, first.type, first.inventoryItem, first.targetSlotType)
    firstCopy.isRandom = true
    table.insert(selectionDataList, 1, firstCopy)
  end
  return selectionDataList
end

function BattleFieldSelectionDataLogic._GenMPMergeDataList_ArmedForceProp(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  assertlog(slotGroupId == ESlotGroup.MPApply, "生成MP装备列表失败，需要设置slotGroupId为：ESlotGroup.MPApply")
  local selectionDataList = {}
  local curShowHeroId = Module.Hero:GetCurShowHeroId()
  local expertData = Server.HeroServer:GetCurModeExpertDataByHeroId(curShowHeroId)
  local armedForcePropPool = {}
  if itemSlot.SlotType == ESlotType.MP_ArmedForceProp1 then
    armedForcePropPool = expertData.armed_prop_pool1
  elseif itemSlot.SlotType == ESlotType.MP_ArmedForceProp2 then
    armedForcePropPool = expertData.armed_prop_pool2
  else
    armedForcePropPool = nil
  end
  if armedForcePropPool and next(armedForcePropPool) then
    for _, armedForceProp in ipairs(armedForcePropPool) do
      local item = Server.ArmedForceServer:BuildItemByArmedForceProp(armedForceProp)
      if ItemMatchConditionTool.CheckItemMatchMPCondition(item, itemSlot, subType, false, true) then
        local selectionDataInfo = BattleFieldSelectionDataLogic._CreateSelectionData(item.id, AssemblySelectionDataStruct.ESelectionDataType.IItemData, item, itemSlot.SlotType)
        table.insert(selectionDataList, selectionDataInfo)
      end
    end
    table.sort(selectionDataList, ItemSortTool.SortSelectionCommonDatas)
    BattleFieldSelectionDataLogic._SetMergeDataSplitTag(selectionDataList)
    return selectionDataList
  else
    return selectionDataList
  end
end

function BattleFieldSelectionDataLogic._GenMPMergeDataList_TDMProp(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  assertlog(slotGroupId == ESlotGroup.MPApply, "生成MP装备列表失败，需要设置slotGroupId为：ESlotGroup.MPApply")
  local selectionDataList = {}
  for _, item in Server.InventoryServer:GetItemsIterator(slotGroupId) do
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, itemSlot, subType, false, true) then
      local selectionDataInfo = BattleFieldSelectionDataLogic._CreateSelectionData(item.id, AssemblySelectionDataStruct.ESelectionDataType.IItemData, item, itemSlot.SlotType)
      table.insert(selectionDataList, selectionDataInfo)
    end
  end
  local weaponId2UnLockInfoMap = Server.InventoryServer:GetMPWeaponLockedInfoMap()
  for weaponId, unlockInfo in pairs(weaponId2UnLockInfoMap) do
    local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(weaponId)
    local item = ItemBase:NewIns(weaponId, 0, 0)
    item:SetRawPropInfo(WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId))
    item:ClientSetNum(0)
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, itemSlot, subType, false, true) then
      local selectionDataInfo = BattleFieldSelectionDataLogic._CreateSelectionData(item.id, AssemblySelectionDataStruct.ESelectionDataType.IItemData, item, itemSlot.SlotType)
      table.insert(selectionDataList, selectionDataInfo)
    end
  end
  table.sort(selectionDataList, ItemSortTool.SortSelectionCommonDatas)
  BattleFieldSelectionDataLogic._SetMergeDataSplitTag(selectionDataList)
  return selectionDataList
end

function BattleFieldSelectionDataLogic._GenMPMergeDataList_NormalMP(itemSlot, subType, slotGroupId, isGun)
  isGun = setdefault(isGun, false)
  assertlog(slotGroupId == ESlotGroup.MPApply, "生成MP装备列表失败，需要设置slotGroupId为：ESlotGroup.MPApply")
  local selectionDataList = {}
  for _, item in Server.InventoryServer:GetItemsIterator(slotGroupId) do
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, itemSlot, subType, false, true) then
      local selectionDataInfo = BattleFieldSelectionDataLogic._CreateSelectionData(item.id, AssemblySelectionDataStruct.ESelectionDataType.IItemData, item, itemSlot.SlotType)
      local bWeaponExpired, bCauseByPart = ArmedForceExpiredLogic.CheckExpired(item)
      if isGun and bWeaponExpired and not bCauseByPart and not item:IsEquipped() then
        logwarning("BattleFieldSelectionDataLogic._GenMPMergeDataList_NormalMP", "expired item not equipped on body should not appear in list", item.id)
      else
        table.insert(selectionDataList, selectionDataInfo)
      end
    end
  end
  local weaponId2UnLockInfoMap = Server.InventoryServer:GetMPWeaponLockedInfoMap()
  for weaponId, unlockInfo in pairs(weaponId2UnLockInfoMap) do
    local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(weaponId)
    local item = ItemBase:NewIns(weaponId, 0, 0)
    item:SetRawPropInfo(WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId))
    item:ClientSetNum(0)
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, itemSlot, subType, false, true) then
      local bWeaponExpired, bCauseByPart = ArmedForceExpiredLogic.CheckExpired(item)
      if isGun and bWeaponExpired and not bCauseByPart and not item:IsEquipped() then
        logwarning("BattleFieldSelectionDataLogic._GenMPMergeDataList_NormalMP", "expired locked item should not appear in list", weaponId)
      else
        local selectionDataInfo = BattleFieldSelectionDataLogic._CreateSelectionData(item.id, AssemblySelectionDataStruct.ESelectionDataType.IItemData, item, itemSlot.SlotType)
        table.insert(selectionDataList, selectionDataInfo)
      end
    end
  end
  table.sort(selectionDataList, ItemSortTool.SortSelectionCommonDatas)
  BattleFieldSelectionDataLogic._SetMergeDataSplitTag(selectionDataList)
  return selectionDataList
end

function BattleFieldSelectionDataLogic._SetMergeDataSplitTag(selectionDataList)
  local bSampleFirst = false
  for _, selectionDataInfo in ipairs(selectionDataList) do
    if bSampleFirst then
      break
    end
    if not bSampleFirst then
      bSampleFirst = true
      selectionDataInfo.bFirst = true
    end
  end
end

function BattleFieldSelectionDataLogic.CheckIsFitCurMPRuleListEmpty(slot, subType)
  local bEmpty = true
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, slot, subType) then
      bEmpty = false
      break
    end
  end
  local weaponId2UnLockInfoMap = Server.InventoryServer:GetMPWeaponLockedInfoMap()
  for weaponId, unlockInfo in pairs(weaponId2UnLockInfoMap) do
    local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(weaponId)
    local item = ItemBase:NewIns(weaponId, 0, 0)
    item:SetRawPropInfo(WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId))
    item:ClientSetNum(0)
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, slot, subType, bIgnorePartsCheck) then
      bEmpty = false
      break
    end
  end
  return bEmpty
end

function BattleFieldSelectionDataLogic.GetCurSelectBagIdProcess()
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  loginfo("[ ArmedForce MP ]------------------------GetCurSelectBagIdProcess 当前选择展示的背包页id:", expertBagId)
  return expertBagId
end

function BattleFieldSelectionDataLogic.GetPreSavedPresetName()
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  local customName = ""
  return customName
end

function BattleFieldSelectionDataLogic.GetItemBySlotTypeProcess(slotType)
  if ItemHelperTool.IsMPEquipmentSlotType(slotType) then
    if ItemHelperTool.IsMPArmedForceSlotType(slotType) then
      local armPropItem = Server.ArmedForceServer:TryGetNewItemByArmSlotType(slotType)
      return armPropItem
    else
      local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
      local item = Server.ArmedForceServer:GetMPPresetItemByBagIdAndSlotType(expertBagId, slotType)
      return item
    end
  end
end

function BattleFieldSelectionDataLogic.HandleMergeDataProcess(selectionDataInfo, targetSlot)
  local item = selectionDataInfo:GetRepresentativeItem()
  if targetSlot then
    local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
    Server.ArmedForceServer:DoSaveMPPresetItemByBagIdAndSlotTypeReq(expertBagId, targetSlot.SlotType, item)
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  end
end

function BattleFieldSelectionDataLogic.HandlePresetDataProcess(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
  BattleFieldSelectionDataLogic.HandlePresetDataProcess_AssemblyWithEquip(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
end

function BattleFieldSelectionDataLogic.HandlePresetDataProcess_AssemblyWithEquip(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
  local bHasEquipped = selectionDataInfo.bSample
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  local weaponItem
  if bHasEquipped then
    weaponItem = Server.ArmedForceServer:GetMPPresetItemByBagIdAndSlotType(expertBagId, targetSlot.SlotType)
  else
    weaponItem = selectionDataInfo:GetRepresentativeItem()
  end
  
  local function fDoOperateCallback(result, gun)
    if result == 0 then
      logwarning("BattleFieldSelectionDataLogic.HandlePresetDataProcess Finished")
    end
    if fOnOperateCallback then
      fOnOperateCallback(caller)
    end
  end
  
  if targetSlot and targetSlot.SlotType then
    if weaponItem then
      local promiseList = {}
      local presetPropInfo = selectionDataInfo:GetCurWeaponPresetData().presetPropInfo
      local oriPropInfo = weaponItem:GetRawPropInfo()
      local bSuccess, gidWeaponPropInfo = BattleFieldSelectionDataLogic._HandleGidPropInfoProcess(oriPropInfo, presetPropInfo)
      if bSuccess and gidWeaponPropInfo then
        weaponItem:SetRawPropInfo(gidWeaponPropInfo)
        table.insert(promiseList, ArmedForcePresetLogic.PDoMPAssembleWithEquipGunReq(gidWeaponPropInfo, targetSlot.SlotType, expertBagId):Then(function(result, gun)
          loginfo("[BattleFieldSelectionDataLogic] HandlePresetDataProcess 完成回调", targetSlot.SlotType, result)
          if fDoOperateCallback then
            fDoOperateCallback(result, gun)
          end
        end))
      else
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  end
end

function BattleFieldSelectionDataLogic.HandlePresetDataProcess_AssemblyThenEquip(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
  local bHasEquipped = selectionDataInfo.bSample
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  local weaponItem
  if bHasEquipped then
    weaponItem = Server.ArmedForceServer:GetMPPresetItemByBagIdAndSlotType(expertBagId, targetSlot.SlotType)
  else
    weaponItem = selectionDataInfo:GetRepresentativeItem()
  end
  
  local function fDoOperateCallback(result, gun)
    if result == 0 then
      logwarning("BattleFieldSelectionDataLogic.HandlePresetDataProcess Finished")
      if not bHasEquipped then
        Server.ArmedForceServer:DoSaveMPPresetItemByBagIdAndSlotTypeReq(expertBagId, targetSlot.SlotType, weaponItem)
      end
    end
    if fOnOperateCallback then
      fOnOperateCallback(caller)
    end
  end
  
  if targetSlot then
    if weaponItem then
      local promiseList = {}
      local presetPropInfo = selectionDataInfo:GetCurWeaponPresetData().presetPropInfo
      local oriPropInfo = weaponItem:GetRawPropInfo()
      local bSuccess, gidWeaponPropInfo = BattleFieldSelectionDataLogic._HandleGidPropInfoProcess(oriPropInfo, presetPropInfo)
      if bSuccess and gidWeaponPropInfo then
        weaponItem:SetRawPropInfo(gidWeaponPropInfo)
        table.insert(promiseList, ArmedForcePresetLogic.PDoMPAssembleGunReq(gidWeaponPropInfo, expertBagId):Then(function(result, gun)
          loginfo("[BattleFieldSelectionDataLogic] HandlePresetDataProcess 完成回调", targetSlot.SlotType, result)
          if fDoOperateCallback then
            fDoOperateCallback(result, gun)
          end
        end))
      else
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  end
end

function BattleFieldSelectionDataLogic._HandleGidPropInfoProcess(oriPropInfo, presetPropInfo)
  local bSuccess, gidWeaponPropInfo = Module.Gunsmith:OverrideDescSolutionFromPropInfo(oriPropInfo, presetPropInfo, true, true)
  logwarning("BattleFieldSelectionDataLogic.HandlePresetDataProcess Module.Gunsmith:OverrideDescSolutionFromPropInfo bSuccess, gidWeaponPropInfo", bSuccess, gidWeaponPropInfo)
  if bSuccess then
    gidWeaponPropInfo = WeaponAssemblyTool.LinkMPWeaponPartGUID(presetPropInfo, true)
  end
  return bSuccess, gidWeaponPropInfo
end

function BattleFieldSelectionDataLogic.RefreshCurMergeData(itemSlot)
  local curMergeDataInfo = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if curMergeDataInfo:GetIsDeposData() then
    BattleFieldSelectionDataLogic.RefreshCurMergeData_Depos(itemSlot)
  else
    BattleFieldSelectionDataLogic.RefreshCurMergeData_Locked(itemSlot)
  end
end

function BattleFieldSelectionDataLogic.RefreshCurMergeData_Depos(itemSlot)
  local targetGroup = ESlotGroup.MPApply
  local specifyItemList = {}
  local curMergeDataInfo = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  local needUpdateItem = curMergeDataInfo:GetRepresentativeItem()
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    if item.gid == needUpdateItem.gid and ItemBaseTool.CompareItem(item, needUpdateItem) then
      table.insert(specifyItemList, item)
      break
    end
  end
  if specifyItemList and 0 < #specifyItemList then
    curMergeDataInfo:RefetchDataInsList(specifyItemList)
    Module.ArmedForce.Config.evtMergeDataInfoChanged:Invoke(curMergeDataInfo)
  else
  end
end

function BattleFieldSelectionDataLogic.RefreshCurMergeData_Locked(itemSlot)
end

function BattleFieldSelectionDataLogic.GenMPArmedPropSkinInfoList()
  local curSelectArmPropId = Module.ArmedForce.Field:GetCurSelectArmPropId()
  if curSelectArmPropId then
    Module.ArmedForce.Field:SetArmPropSkinItemList(curSelectArmPropId)
  end
end

function BattleFieldSelectionDataLogic.HandleEquipFallbackWeaponItemProcess(selectItem, targetSlot, fOnUpdatePresetCallback)
  if targetSlot then
    local findItem
    for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
      if ItemMatchConditionTool.CheckItemMatchMPCondition(item, targetSlot, 0, false, true) and item.InSlot then
        local selectItemSlotType = item.InSlot.SlotType
        if not ItemHelperTool.IsMpWeaponSlotType(selectItemSlotType) and selectItem.id ~= item.id then
          findItem = item
          break
        end
      end
    end
    local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
    Server.ArmedForceServer:DoSaveMPPresetItemByBagIdAndSlotTypeReq(expertBagId, targetSlot.SlotType, findItem, fOnUpdatePresetCallback)
    return findItem
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
    return nil
  end
end

function BattleFieldSelectionDataLogic.IsFallbackWeaponItemEnableProcess(targetSlot)
  if targetSlot then
    local findItem
    for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
      if ItemMatchConditionTool.CheckItemMatchMPCondition(item, targetSlot, 0, false, true) and item.InSlot then
        local selectItemSlotType = item.InSlot.SlotType
        if not ItemHelperTool.IsMpWeaponSlotType(selectItemSlotType) then
          findItem = item
          return true
        end
      end
    end
  else
    return false
  end
end

return BattleFieldSelectionDataLogic
