-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>
-- Debug sources: @BattleFieldSelectionDataLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattleFieldSelectionDataL_truncated = {}

-- Original source @BattleFieldSelectionDataLogic.lua, lines 28-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:_CreateSelectionData]
BattleFieldSelectionDataL_truncated.CreateSelectionData = function(id, selectionDataType, data, targetSlotType)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 51-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:GenMPSelectionDataList]
BattleFieldSelectionDataL_truncated.GenMPSelectionDataList = function(itemSlot, subType, slotGroupId, isGun)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 68-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:_GenMPMergeDataList_Melee]
BattleFieldSelectionDataL_truncated.GenMPMergeDataList_Melee = function(itemSlot, subType, slotGroupId, isGun)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 97-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:_GenMPMergeDataList_ArmedForceProp]
BattleFieldSelectionDataL_truncated.GenMPMergeDataList_ArmedForceProp = function(itemSlot, subType, slotGroupId, isGun)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 131-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:_GenMPMergeDataList_TDMProp]
BattleFieldSelectionDataL_truncated.GenMPMergeDataList_TDMProp = function(itemSlot, subType, slotGroupId, isGun)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 169-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:_GenMPMergeDataList_NormalMP]
BattleFieldSelectionDataL_truncated.GenMPMergeDataList_NormalMP = function(itemSlot, subType, slotGroupId, isGun)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 221-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:_SetMergeDataSplitTag]
BattleFieldSelectionDataL_truncated.SetMergeDataSplitTag = function(selectionDataList)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 239-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:CheckIsFitCurMPRuleListEmpty]
BattleFieldSelectionDataL_truncated.CheckIsFitCurMPRuleListEmpty = function(slot, subType)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 271-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:GetCurSelectBagIdProcess]
BattleFieldSelectionDataL_truncated.GetCurSelectBagIdProcess = function()
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  loginfo("[ ArmedForce MP ]------------------------GetCurSelectBagIdProcess 当前选择展示的背包页id:", expertBagId)
  return expertBagId
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 277-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:GetPreSavedPresetName]
BattleFieldSelectionDataL_truncated.GetPreSavedPresetName = function()
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  local customName = ""
  return customName
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 284-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:GetItemBySlotTypeProcess]
BattleFieldSelectionDataL_truncated.GetItemBySlotTypeProcess = function(slotType)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 297-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:HandleMergeDataProcess]
BattleFieldSelectionDataL_truncated.HandleMergeDataProcess = function(selectionDataInfo, targetSlot)
  local item = selectionDataInfo:GetRepresentativeItem()
  if targetSlot then
    local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
    Server.ArmedForceServer:DoSaveMPPresetItemByBagIdAndSlotTypeReq(expertBagId, targetSlot.SlotType, item)
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  end
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 308-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:HandlePresetDataProcess]
BattleFieldSelectionDataL_truncated.HandlePresetDataProcess = function(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
  BattleFieldSelectionDataLogic.HandlePresetDataProcess_AssemblyWithEquip(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 313-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:HandlePresetDataProcess_AssemblyWithEquip]
BattleFieldSelectionDataL_truncated.HandlePresetDataProcess_AssemblyWithEquip = function(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 356-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:HandlePresetDataProcess_AssemblyThenEquip]
BattleFieldSelectionDataL_truncated.HandlePresetDataProcess_AssemblyThenEquip = function(selectionDataInfo, targetSlot, fOnOperateCallback, caller)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 402-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:_HandleGidPropInfoProcess]
BattleFieldSelectionDataL_truncated.HandleGidPropInfoProcess = function(oriPropInfo, presetPropInfo)
  local bSuccess, gidWeaponPropInfo = Module.Gunsmith:OverrideDescSolutionFromPropInfo(oriPropInfo, presetPropInfo, true, true)
  logwarning("BattleFieldSelectionDataLogic.HandlePresetDataProcess Module.Gunsmith:OverrideDescSolutionFromPropInfo bSuccess, gidWeaponPropInfo", bSuccess, gidWeaponPropInfo)
  if bSuccess then
    gidWeaponPropInfo = WeaponAssemblyTool.LinkMPWeaponPartGUID(presetPropInfo, true)
  end
  return bSuccess, gidWeaponPropInfo
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 419-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:RefreshCurMergeData]
BattleFieldSelectionDataL_truncated.RefreshCurMergeData = function(itemSlot)
  local curMergeDataInfo = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if curMergeDataInfo:GetIsDeposData() then
    BattleFieldSelectionDataLogic.RefreshCurMergeData_Depos(itemSlot)
  else
    BattleFieldSelectionDataLogic.RefreshCurMergeData_Locked(itemSlot)
  end
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 428-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:RefreshCurMergeData_Depos]
BattleFieldSelectionDataL_truncated.RefreshCurMergeData_Depos = function(itemSlot)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 449-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:RefreshCurMergeData_Locked]
BattleFieldSelectionDataL_truncated.RefreshCurMergeData_Locked = function(itemSlot)
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 454-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:GenMPArmedPropSkinInfoList]
BattleFieldSelectionDataL_truncated.GenMPArmedPropSkinInfoList = function()
  local curSelectArmPropId = Module.ArmedForce.Field:GetCurSelectArmPropId()
  if curSelectArmPropId then
    Module.ArmedForce.Field:SetArmPropSkinItemList(curSelectArmPropId)
  end
end

-- Original source @BattleFieldSelectionDataLogic.lua, lines 462-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:HandleEquipFallbackWeaponItemProcess]
BattleFieldSelectionDataL_truncated.HandleEquipFallbackWeaponItemProcess = function(selectItem, targetSlot, fOnUpdatePresetCallback)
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

-- Original source @BattleFieldSelectionDataLogic.lua, lines 485-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataL<truncated>][string:IsFallbackWeaponItemEnableProcess]
BattleFieldSelectionDataL_truncated.IsFallbackWeaponItemEnableProcess = function(targetSlot)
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

return BattleFieldSelectionDataL_truncated
