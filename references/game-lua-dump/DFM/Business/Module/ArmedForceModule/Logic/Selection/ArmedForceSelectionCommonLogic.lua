-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Selection.ArmedForceSelectionCommonLogic
-- Debug source: @ArmedForceSelectionCommonLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/Selection/ArmedForceSelectionCommonLogic.lua
-- Native chunk: module_bytecode/000205_ArmedForceSelectionCommonLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceSelectionCommonLogic = {}
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local AssemblySelectionDataStruct = require("DFM.Business.Module.ArmedForceModule.Data.AssemblySelectionDataStruct")

function ArmedForceSelectionCommonLogic.InternalCloneItem4Selection(findItem, weaponId, skinId, itemNum, itemGid, bForceNotLegit)
  local templateItem = ItemBase:NewIns(weaponId, itemNum, itemGid)
  local tPropinfo = clone(findItem:GetRawPropInfo())
  templateItem:SetRawPropInfo(tPropinfo)
  templateItem.SetWeaponSkinID2PropInfo(templateItem:GetRawPropInfo(), skinId)
  local modularDesc = WeaponAssemblyTool.PropInfo_To_Desc(tPropinfo, findItem.RawDescObj)
  templateItem:SetRawDescObj(modularDesc)
  return templateItem
end

function ArmedForceSelectionCommonLogic.InternalCreateItem4Selection(weaponId, skinId, itemNum, itemGid, bForceNotLegit)
  local newMeleeItem = ItemBase:New(weaponId, itemNum, itemGid, false, nil, bForceNotLegit)
  local prop = pb.PropInfo:New()
  prop.id = weaponId
  prop.num = itemNum
  prop.gid = newMeleeItem.instanceId
  prop.components = newMeleeItem.components or {}
  prop.weapon = {}
  prop.weapon.skin_id = skinId
  newMeleeItem:SetRawPropInfo(prop)
  return newMeleeItem
end

function ArmedForceSelectionCommonLogic.CommonGenMeleeMergeDataListV2(itemSlot, subType, slotGroupId, isGun, fGetFindItems, fCheckItemFitCondition, fCreateSelectionData, fSortSelectionData)
  isGun = setdefault(isGun, false)
  local selectionDataList = {}
  local fromStr = slotGroupId == ESlotGroup.MPApply and "MP" or "SOL"
  local iterator = slotGroupId == ESlotGroup.MPApply and Server.InventoryServer:GetItemsIterator(slotGroupId) or Server.InventoryServer:GetSOLMeleeWeaponItemsIterator()
  local handleTip
  for _, findItem in iterator, nil, nil do
    local weaponFeature = findItem:GetFeature(EFeatureType.Weapon)
    local selectionDataInfo
    if weaponFeature and weaponFeature:IsMeleeWeapon() and fCheckItemFitCondition(findItem, itemSlot, subType) then
      local meleeSkinId = ItemBase.GetWeaponSkinIDFromPropInfo(findItem:GetRawPropInfo())
      local meleeWeaponId = findItem.id
      if meleeSkinId ~= 0 then
        if Server.CollectionServer:IsOwnedMeleeSkin(meleeSkinId) then
          local templateItem = ArmedForceSelectionCommonLogic.InternalCloneItem4Selection(findItem, findItem.id, meleeSkinId, findItem.num, findItem.gid)
          logwarning("[ MeleeWeapon Debug ] 从【", fromStr, "仓库】刷新的近战武器 meleeSkinId|meleeWeaponId :", meleeSkinId, meleeWeaponId)
          selectionDataInfo = fCreateSelectionData(meleeWeaponId, AssemblySelectionDataStruct.ESelectionDataType.IItemData, templateItem, itemSlot.SlotType)
          if selectionDataInfo then
            table.insert(selectionDataList, selectionDataInfo)
          end
        else
          logerror("[ MeleeWeapon Debug ]该近战武器在【", fromStr, "仓库】已经存在，但在藏品没有解锁对应皮肤，请检查 meleeSkinId|meleeWeaponId :", meleeSkinId, meleeWeaponId)
          handleTip = ServerTipCode.MeleeWeaponSkinIdNotExist
        end
      else
        logerror("[ MeleeWeapon Debug ]该近战武器在【", fromStr, "仓库】已经存在，但在仓库下发的道具内skinid填写了0，请检查 meleeSkinId|meleeWeaponId :", meleeSkinId, meleeWeaponId)
        handleTip = ServerTipCode.MeleeWeaponSkinIDZero
      end
    end
  end
  if not VersionUtil.IsShipping() and not VersionUtil.IsInReview() and handleTip then
    LuaGlobalEvents.evtServerShowTip:Invoke(handleTip)
  else
    logwarning("[ MeleeWeapon Debug ] 近战武器和藏品不一致", handleTip)
  end
  table.sort(selectionDataList, fSortSelectionData)
  return selectionDataList
end

function ArmedForceSelectionCommonLogic.CommonGenMeleeMergeDataListV1(itemSlot, subType, slotGroupId, isGun, fGetFindItems, fCheckItemFitCondition, fCreateSelectionData, fSortSelectionData)
  isGun = setdefault(isGun, false)
  local selectionDataList = {}
  local mapMeleeId2SkinInfoList = Module.ArmedForce.Field:GetMapMeleeId2SkinInfoList()
  local fromStr = slotGroupId == ESlotGroup.MPApply and "MP" or "SOL"
  for meleeWeaponId, skinInfoList in pairs(mapMeleeId2SkinInfoList) do
    local selectionDataInfo
    local findItems = fGetFindItems(meleeWeaponId)
    if findItems and next(findItems) then
      local findItem = findItems[1]
      if fCheckItemFitCondition(findItem, itemSlot, subType) then
        for _, meleeSkinInfo in ipairs(skinInfoList) do
          if meleeSkinInfo.bUnlock then
            local templateItem = ArmedForceSelectionCommonLogic.InternalCloneItem4Selection(findItem, findItem.id, meleeSkinInfo.meleeSkinId, findItem.num, findItem.gid)
            logwarning("[ MeleeWeapon Debug ] 从【", fromStr, "仓库】刷新的近战武器 meleeSkinId|meleeWeaponId :", meleeSkinInfo.meleeSkinId, meleeSkinInfo.meleeWeaponId)
            selectionDataInfo = fCreateSelectionData(meleeWeaponId, AssemblySelectionDataStruct.ESelectionDataType.IItemData, {templateItem}, itemSlot.SlotType)
            if selectionDataInfo then
              table.insert(selectionDataList, selectionDataInfo)
            end
          else
            logerror("[ MeleeWeapon Debug ]该近战武器在【", fromStr, "仓库】已经存在，但在藏品没有解锁对应皮肤，请检查 meleeSkinId|meleeWeaponId :", meleeSkinInfo.meleeSkinId, meleeSkinInfo.meleeWeaponId)
          end
        end
      end
    else
      for _, meleeSkinInfo in ipairs(skinInfoList) do
        if meleeSkinInfo.bUnlock then
          logerror("[ MeleeWeapon Debug ]该近战皮肤在藏品已经解锁，但【", fromStr, "】仓库没有找到对应武器，请检查 meleeSkinId|meleeWeaponId :", meleeSkinInfo.meleeSkinId, meleeSkinInfo.meleeWeaponId)
          local itemNum = 1
          local localGid = GetGid()
          local bForceNotLegit = true
          local newMeleeItem = ArmedForceSelectionCommonLogic.InternalCreateItem4Selection(meleeWeaponId, meleeSkinInfo.meleeSkinId, itemNum, localGid, bForceNotLegit)
          if fCheckItemFitCondition(newMeleeItem, itemSlot, subType) then
            logwarning("[ MeleeWeapon Debug ] 从藏品皮肤构造【已解锁但补丁】的【", fromStr, "】近战武器 meleeSkinId|meleeWeaponId :", meleeSkinInfo.meleeSkinId, meleeSkinInfo.meleeWeaponId)
            selectionDataInfo = fCreateSelectionData(meleeWeaponId, AssemblySelectionDataStruct.ESelectionDataType.IItemData, {newMeleeItem}, itemSlot.SlotType)
            if selectionDataInfo then
              table.insert(selectionDataList, selectionDataInfo)
            end
          end
        else
          local itemNum = 0
          local localGid = GetGid()
          local bForceNotLegit = true
          local newMeleeItem = ArmedForceSelectionCommonLogic.InternalCreateItem4Selection(meleeWeaponId, meleeSkinInfo.meleeSkinId, itemNum, localGid, bForceNotLegit)
          if fCheckItemFitCondition(newMeleeItem, itemSlot, subType) then
            logwarning("[ MeleeWeapon Debug ] 从藏品皮肤构造【未解锁】的【", fromStr, "】近战武器 meleeSkinId|meleeWeaponId :", meleeSkinInfo.meleeSkinId, meleeSkinInfo.meleeWeaponId)
            selectionDataInfo = fCreateSelectionData(meleeWeaponId, AssemblySelectionDataStruct.ESelectionDataType.IItemData, {newMeleeItem}, itemSlot.SlotType)
            if selectionDataInfo then
              table.insert(selectionDataList, selectionDataInfo)
            end
          end
        end
      end
    end
  end
  table.sort(selectionDataList, fSortSelectionData)
  return selectionDataList
end

return ArmedForceSelectionCommonLogic
