-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldPresetLogic
-- Debug source: @BattleFieldPresetLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/BattleField/BattleFieldPresetLogic.lua
-- Native chunk: module_bytecode/000195_BattleFieldPresetLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local BattleFieldPresetLogic = {}
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
local ItemSortTool = require("DFM.StandaloneLua.BusinessTool.ItemSortTool")
local MergeDataStruct = require("DFM.Business.Module.ArmedForceModule.Data.MergeDataStruct")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")

function BattleFieldPresetLogic._CreateMergeData(slotType, commonDataType, dataInsList)
  local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.MPApply)
  local equipedItem = slot:GetEquipItem()
  local curItem = dataInsList[1]
  local bUsed
  if ItemHelperTool.IsMPArmedForceSlotType(slotType) then
    local curShowHeroId = Module.Hero:GetCurShowHeroId()
    bUsed = Server.HeroServer:IsItemIdUsedByHidAndModeAndSlotType(curItem.id, curShowHeroId, EArmedForceMode.MP, slotType)
  else
    bUsed = equipedItem and equipedItem.gid == curItem.gid and true or false
  end
  local mergeDataIns = MergeDataStruct:NewIns(bUsed, commonDataType, dataInsList)
  return mergeDataIns
end

function BattleFieldPresetLogic.GenMPMergeDataList(itemSlot, subType, slotGroupId)
  Module.ArmedForce.Field:SetCurPropSlotSubType(subType)
  if ItemHelperTool.IsMPArmedForceSlotType(itemSlot.SlotType) then
    return BattleFieldPresetLogic._GenMPMergeDataList_ArmedForceProp(itemSlot, subType, slotGroupId)
  else
    return BattleFieldPresetLogic._GenMPMergeDataList_NormalMP(itemSlot, subType, slotGroupId)
  end
end

function BattleFieldPresetLogic._GenMPMergeDataList_ArmedForceProp(itemSlot, subType, slotGroupId)
  assertlog(slotGroupId == ESlotGroup.MPApply, "生成MP装备列表失败，需要设置slotGroupId为：ESlotGroup.MPApply")
  local mergeDataList = {}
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
        local mergeDataInfo = BattleFieldPresetLogic._CreateMergeData(itemSlot.SlotType, MergeDataStruct.ESelectionDataType.ItemData, {item})
        table.insert(mergeDataList, mergeDataInfo)
      end
    end
    table.sort(mergeDataList, ItemSortTool.SortSelectionCommonDatas)
    BattleFieldPresetLogic._SetMergeDataSplitTag(mergeDataList)
    return mergeDataList
  else
    return mergeDataList
  end
end

function BattleFieldPresetLogic._GenMPMergeDataList_NormalMP(itemSlot, subType, slotGroupId)
  assertlog(slotGroupId == ESlotGroup.MPApply, "生成MP装备列表失败，需要设置slotGroupId为：ESlotGroup.MPApply")
  local mergeDataList = {}
  for _, item in Server.InventoryServer:GetItemsIterator(slotGroupId) do
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, itemSlot, subType, false, true) then
      local mergeDataInfo = BattleFieldPresetLogic._CreateMergeData(itemSlot.SlotType, MergeDataStruct.ESelectionDataType.ItemData, {item})
      table.insert(mergeDataList, mergeDataInfo)
    end
  end
  local weaponId2UnLockInfoMap = Server.InventoryServer:GetMPWeaponLockedInfoMap()
  for weaponId, unlockInfo in pairs(weaponId2UnLockInfoMap) do
    local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(weaponId)
    local item = ItemBase:NewIns(weaponId, 0, 0)
    item:SetRawPropInfo(WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId))
    item:ClientSetNum(0)
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, itemSlot, subType, false, true) then
      local mergeDataInfo = BattleFieldPresetLogic._CreateMergeData(itemSlot.SlotType, MergeDataStruct.ESelectionDataType.ItemData, {item})
      table.insert(mergeDataList, mergeDataInfo)
    end
  end
  table.sort(mergeDataList, ItemSortTool.SortSelectionCommonDatas)
  BattleFieldPresetLogic._SetMergeDataSplitTag(mergeDataList)
  return mergeDataList
end

function BattleFieldPresetLogic._SetMergeDataSplitTag(mergeDataList)
  local bSampleFirst = false
  for _, mergeDataInfo in ipairs(mergeDataList) do
    if bSampleFirst then
      break
    end
    if not bSampleFirst then
      bSampleFirst = true
      mergeDataInfo.bFirst = true
    end
  end
end

function BattleFieldPresetLogic.HandleMergeDataProcess(mergeDataInfo, targetSlot)
  local item = mergeDataInfo:GetRepresentativeItem()
  if targetSlot then
    local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
    Server.ArmedForceServer:DoSaveMPPresetItemByBagIdAndSlotTypeReq(expertBagId, targetSlot.SlotType, item)
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  end
end

function BattleFieldPresetLogic.CheckIsFitCurMPRuleListEmpty(slot, subType)
  local bEmpty = true
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.MPApply) do
    if ItemMatchConditionTool.CheckItemMatchMPCondition(item, slot, subType) then
      bEmpty = false
      break
    end
  end
  return bEmpty
end

function BattleFieldPresetLogic.GetCurSelectBagIdProcess()
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  loginfo("[ ArmedForce MP ]------------------------GetCurSelectBagIdProcess 当前选择展示的背包页id:", expertBagId)
  return expertBagId
end

function BattleFieldPresetLogic.GetPreSavedPresetName()
  local expertBagId = Server.ArmedForceServer:GetMPCurTempBagId()
  local customName = ""
  return customName
end

function BattleFieldPresetLogic.GetItemBySlotTypeProcess(slotType)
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

function BattleFieldPresetLogic.TryToAssemlyMPGunInSlot(item)
  local bAllCompDownloaded = Module.ArmedForce:CheckAllWeaponPartDownloaded()
  if bAllCompDownloaded then
    local curShowHeroId = Module.Hero:GetCurShowHeroId()
    local curHeroId = Server.HeroServer:GetCurUsedHeroId()
    if curShowHeroId ~= curHeroId then
      Module.Hero:UseHeroById(curShowHeroId)
    end
    local curSlotType = item:GetSlotType()
    local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
    local uiParam = GunsmithUIParam.SetFromItemBase(item, ESlotGroup.MPApply)
    if curSlotType ~= ESlotType.None then
      uiParam:SetSlotType(curSlotType)
    end
    Module.Gunsmith:OpenGunsmithMainUI(uiParam)
    return bAllCompDownloaded
  else
    return bAllCompDownloaded
  end
end

return BattleFieldPresetLogic
