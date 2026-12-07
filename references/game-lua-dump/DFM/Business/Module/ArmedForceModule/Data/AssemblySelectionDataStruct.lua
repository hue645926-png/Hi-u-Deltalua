-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Data.AssemblySelectionDataStruct
-- Debug source: @AssemblySelectionDataStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Data/AssemblySelectionDataStruct.lua
-- Native chunk: module_bytecode/000178_AssemblySelectionDataStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblySelectionDataStruct = class("AssemblySelectionDataStruct", ReObject)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
local ECompLockReason = WeaponAssemblyTool.ECompLockReason
local EModularWeaponDescCompare = import("EModularWeaponDescCompare")
AssemblySelectionDataStruct.ESelectionDataType = {
  IItemData = 0,
  BItemData = 1,
  CItemData = 2,
  GItemData = 3,
  CollectionData = 4,
  BlackSiteData = 5
}

function AssemblySelectionDataStruct:Ctor(id, selectionDataType, data, targetSlotType)
  self.bFirst = false
  self.type = selectionDataType or AssemblySelectionDataStruct.ESelectionDataType.IItemData
  self._targetGroup = Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL and ESlotGroup.Player or ESlotGroup.MPApply
  self.itemId = id
  self.targetSlotType = targetSlotType
  self.inventoryItem = nil
  self.blueprintItem = nil
  self.goods = nil
  self.product = nil
  self._curPresetData = {}
  if self:GetIsDeposData() then
    self.inventoryItem = data
  elseif self:GetIsBuleprintData() then
    self.blueprintItem = data
  elseif self:GetIsCustomData() then
    self.customItem = data
  elseif self:GetIsGoodsData() then
    self.goods = data
  elseif self:GetIsBlackSiteData() then
    self.product = data
  elseif self:GetIsCollectionData() then
    self.collectionItem = data
  elseif self:GetIsPresetData() then
    self.presetItem = data
  end
  self.maxStackNum = ItemConfigTool.GetMaxStacksNumById(self.itemId)
end

function AssemblySelectionDataStruct:GetRepresentativeItem()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.IItemData then
    return self.inventoryItem
  elseif self.type == AssemblySelectionDataStruct.ESelectionDataType.BItemData then
    return self.blueprintItem
  elseif self.type == AssemblySelectionDataStruct.ESelectionDataType.CItemData then
    return self.customItem
  elseif self.type == AssemblySelectionDataStruct.ESelectionDataType.GItemData then
    return self.goods:GetItem()
  elseif self.type == AssemblySelectionDataStruct.ESelectionDataType.BlackSiteData then
    return self.product
  elseif self.type == AssemblySelectionDataStruct.ESelectionDataType.CollectionData then
    return self.collectionItem
  end
end

function AssemblySelectionDataStruct:GetIsDeposData()
  return self.type == AssemblySelectionDataStruct.ESelectionDataType.IItemData
end

function AssemblySelectionDataStruct:GetIsCollectionData()
  return self.type == AssemblySelectionDataStruct.ESelectionDataType.CollectionData
end

function AssemblySelectionDataStruct:GetIsGoodsData()
  return self.type == AssemblySelectionDataStruct.ESelectionDataType.GItemData
end

function AssemblySelectionDataStruct:GetIsBlackSiteData()
  return self.type == AssemblySelectionDataStruct.ESelectionDataType.BlackSiteData
end

function AssemblySelectionDataStruct:GetIsBuleprintData()
  return self.type == AssemblySelectionDataStruct.ESelectionDataType.BItemData
end

function AssemblySelectionDataStruct:GetIsCustomData()
  return self.type == AssemblySelectionDataStruct.ESelectionDataType.CItemData
end

function AssemblySelectionDataStruct:GetGoods()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.GItemData then
    return self.goods
  end
end

function AssemblySelectionDataStruct:GetBlackSiteProduct()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.BlackSiteData then
    return self.product
  end
end

function AssemblySelectionDataStruct:GetSItem()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.GItemData then
    return self.goods:GetShopItem()
  end
end

function AssemblySelectionDataStruct:GetSaleInfo()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.GItemData then
    return self.goods:GetSaleInfo()
  end
end

function AssemblySelectionDataStruct:GetBItem()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.BItemData then
    return self.blueprintItem
  end
end

function AssemblySelectionDataStruct:GetCItem()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.CItemData then
    return self.customItem
  end
end

function AssemblySelectionDataStruct:GetCollectionItem()
  if self.type == AssemblySelectionDataStruct.ESelectionDataType.CollectionData then
    return self.collectionItem
  end
end

function AssemblySelectionDataStruct:GetIsStackItem()
  return self.maxStackNum > 1
end

function AssemblySelectionDataStruct:GetInventoryTotalNum()
  local inventoryTotalNum = 0
  for _, item in Server.InventoryServer:GetItemsIterator(self._targetGroup) do
    if item.InSlot:IsDepositorySlot() and item.id == self.itemId then
      inventoryTotalNum = inventoryTotalNum + item.num
    end
  end
  return inventoryTotalNum
end

function AssemblySelectionDataStruct:IsOwnItem(item)
  if self:GetIsDeposData() and ItemBaseTool.CompareItem(item, self.inventoryItem) then
    return true
  end
end

function AssemblySelectionDataStruct:GetWeaponPresetDataList()
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  if not curSelectedSlot then
    logerror("AssemblySelectionDataStruct:GetWeaponPresetDataList curSelectedSlot is nil!!!!")
    return
  end
  local weaponPresetDataList, rawPropInfo
  if self:GetIsDeposData() then
    rawPropInfo = self.inventoryItem:GetRawPropInfo()
  elseif self:GetIsCustomData() then
    local curSlotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(curSelectedSlot.SlotType)
    if self.bCurPlan and equipPosition and equipPosition.load_props[1] and equipPosition.load_props[1].id == self.itemId then
      rawPropInfo = equipPosition.load_props[1]
    else
      local item = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(self.itemId)
      rawPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(item:GetRawDescObj())
    end
  else
    local item = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(self.itemId)
    if item then
      rawPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(item:GetRawDescObj())
    end
  end
  weaponPresetDataList = {}
  local mainType = ItemHelperTool.GetMainTypeById(self.itemId)
  if mainType == EItemType.Receiver then
    local noPresetData
    if self:GetIsCustomData() then
      noPresetData = self:MakePresetData(0, Module.ArmedForce.Config.Loc.NoPresetPlan, rawPropInfo, true)
    else
      noPresetData = self:MakePresetData(0, Module.ArmedForce.Config.Loc.NoPresetPlan, nil, true)
    end
    table.insert(weaponPresetDataList, noPresetData)
    local solutionData = Server.GunsmithServer:GetDataStore():GetSolutionDataItems(self._targetGroup, self.itemId)
    if solutionData then
      for _, value in pairs(solutionData) do
        local name, propInfo, data_index = value:GetData()
        local lhs, rhs
        lhs = WeaponAssemblyTool.PropInfo_To_Desc(rawPropInfo)
        rhs = WeaponAssemblyTool.PropInfo_To_Desc(propInfo)
        local bOriginal = WeaponHelperTool.CompareWeaponDescription(lhs, rhs, EModularWeaponDescCompare.SolutionCompare)
        local presetData = self:MakePresetData(data_index, name, propInfo, bOriginal)
        table.insert(weaponPresetDataList, presetData)
      end
    end
    table.sort(weaponPresetDataList, function(a, b)
      if a.index ~= b.index then
        return a.index < b.index
      end
    end)
  end
  return weaponPresetDataList
end

function AssemblySelectionDataStruct:MakePresetData(index, presetName, propInfo, bOriginal)
  local curSelectedSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
  local bLock = false
  local lockDesc = ""
  if propInfo then
    local bFitSlot, notFitPartIDs = ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo(propInfo, curSelectedSlot.SlotType)
    bLock = not bFitSlot
    lockDesc = Module.ArmedForce.Config.Loc.NonFoldable
  end
  local presetData = {
    index = index,
    presetName = presetName,
    propInfo = propInfo,
    bOriginal = bOriginal,
    bLock = bLock,
    lockDesc = lockDesc
  }
  return presetData
end

function AssemblySelectionDataStruct:DebugPartInfo(propInfo, slot)
  logwarning("配装改枪 【预览】 遍历配件 配件", propInfo.id, ItemConfigTool.GetItemConfigById(propInfo.id).Name, slot)
  for _, child in ipairs(propInfo.components) do
    self:DebugPartInfo(child.prop_data, child.slot)
  end
end

function AssemblySelectionDataStruct:GenWeaponPresetPropInfo(idx)
  local weaponPresetDataList = self:GetWeaponPresetDataList()
  local presetData = weaponPresetDataList[idx]
  if presetData then
    if presetData.propInfo then
      local targetPropInfo = {}
      deepcopy(targetPropInfo, presetData.propInfo)
      local curPropInfo = self:GetRepresentativeItem():GetRawPropInfo()
      if self._targetGroup == ESlotGroup.Player then
        if self:GetIsDeposData() then
          local bSuccess, newPropInfos, lockPartsInfos = Module.Gunsmith:GetLocksPartsFromPropInfos({curPropInfo}, {targetPropInfo}, ESlotGroup.Player, false, false)
          if bSuccess then
            local presetWeaponPropInfo = newPropInfos[1]
            presetWeaponPropInfo.gid = curPropInfo.gid
            local lockPartsInfo = lockPartsInfos[1]
            local goodsList = {}
            for socketGUID, id in pairs(lockPartsInfo) do
              local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
              goodsList[socketGUID] = goods
            end
            logwarning("配装改枪 遍历配件 【预览】 最后改枪的prop=============================================================================>", ItemConfigTool.GetItemConfigById(presetWeaponPropInfo.id).Name)
            self:DebugPartInfo(presetWeaponPropInfo)
            self._curPresetData = {
              presetPropInfo = presetWeaponPropInfo,
              goodsList = goodsList,
              bOriginal = presetData.bOriginal
            }
          else
            logerror("AssemblySelectionDataStruct:GenWeaponPresetPropInfo 传入的数量不对", curPropInfo, targetPropInfo)
          end
        elseif self:GetIsCustomData() then
          logwarning("配装改枪 遍历配件 【预览】 最后改枪的prop=============================================================================>", ItemConfigTool.GetItemConfigById(targetPropInfo.id).Name)
          self:DebugPartInfo(targetPropInfo)
          self._curPresetData = {
            presetPropInfo = targetPropInfo,
            goodsList = {},
            bOriginal = presetData.bOriginal
          }
        elseif self:GetIsGoodsData() then
          local bSuccess, newPropInfos, lockPartsInfos = Module.Gunsmith:GetLocksPartsFromPropInfos({curPropInfo}, {targetPropInfo}, ESlotGroup.Player, false, false)
          if bSuccess then
            local goodsList = {}
            local presetWeaponPropInfo = newPropInfos[1]
            presetWeaponPropInfo.gid = curPropInfo.gid
            local lockPartsInfo = lockPartsInfos[1]
            lockPartsInfo[0] = curPropInfo.id
            for socketGUID, id in pairs(lockPartsInfo) do
              local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(id)
              goodsList[socketGUID] = goods
            end
            logwarning("配装改枪 遍历配件 【预览】 最后改枪的prop=============================================================================>", ItemConfigTool.GetItemConfigById(presetWeaponPropInfo.id).Name)
            self:DebugPartInfo(presetWeaponPropInfo)
            self._curPresetData = {
              presetPropInfo = presetWeaponPropInfo,
              goodsList = goodsList,
              bOriginal = presetData.bOriginal
            }
          end
        end
      else
        local bUnlock, eCompLockReason = WeaponAssemblyTool.IsAllUnlockMPWeapon2PartFromPropInfo(curPropInfo, targetPropInfo, false)
        local goodsList = {}
        if not bUnlock then
          goodsList = {1}
        end
        logwarning("配装改枪 遍历配件 【预览】 最后改枪的prop=============================================================================>", ItemConfigTool.GetItemConfigById(targetPropInfo.id).Name)
        self:DebugPartInfo(targetPropInfo)
        self._curPresetData = {
          presetPropInfo = targetPropInfo,
          goodsList = goodsList,
          bOriginal = presetData.bOriginal,
          eCompLockReason = eCompLockReason
        }
      end
    elseif self._targetGroup == ESlotGroup.Player then
      if self:GetIsGoodsData() then
        local newGoods = Module.ArmedForce.Field:GetMapArmedForceGoods(self.itemId)
        local goodsOnSellNum = newGoods:GetTotalOnSellNum()
        local cheapBuyChannel, minPrice, currencyClientType = newGoods:GetMinPrice()
        if newGoods and newGoods:GetIsUnlock() and 0 < goodsOnSellNum and 0 < minPrice then
          self._curPresetData = {
            goodsList = {newGoods},
            bOriginal = presetData.bOriginal
          }
        else
          self._curPresetData = {
            bOriginal = presetData.bOriginal
          }
        end
      else
        self._curPresetData = {
          bOriginal = presetData.bOriginal
        }
      end
    else
      self._curPresetData = {
        bOriginal = presetData.bOriginal
      }
    end
  end
  return
end

function AssemblySelectionDataStruct:GetCurWeaponPresetData()
  return self._curPresetData
end

function AssemblySelectionDataStruct:GetWeaponPresetItem()
  local item = self:GetRepresentativeItem()
  local rootPropInfo = self._curPresetData.presetPropInfo
  if rootPropInfo then
    local gid = item.gid
    local presetItem = ItemBase:New(rootPropInfo.id, nil, item.gid)
    if self._targetGroup == ESlotGroup.MPApply then
      local skinId = WeaponAssemblyTool.GetSkinIDFromPropinfo(item.rawPropInfo)
      if skinId then
        ItemBase.SetWeaponSkinID2PropInfo(rootPropInfo, skinId)
      end
      local skinGUID = WeaponAssemblyTool.GetSkinGUIDFromPropinfo(item.rawPropInfo)
      if skinGUID then
        ItemBase.SetWeaponSkinGUID2PropInfo(rootPropInfo, skinGUID)
      end
      Server.InventoryServer:OverridePropInfoSkinInfosChecked(rootPropInfo)
    end
    presetItem:SetRawPropInfo(rootPropInfo)
    presetItem:InternalSetGid(gid)
    return presetItem
  end
  return item
end

function AssemblySelectionDataStruct:GetWeaponPresetCompLockReason()
  if self:IsWeaponPresetNeedBuy() then
    if self._curPresetData and self._curPresetData.eCompLockReason then
      return self._curPresetData.eCompLockReason
    else
      return ECompLockReason.LevelLock
    end
  else
    return ECompLockReason.Unlock
  end
end

function AssemblySelectionDataStruct:IsWeaponPresetNeedBuy()
  local bNeedBuy = false
  if self._curPresetData.goodsList and not table.isempty(self._curPresetData.goodsList) then
    bNeedBuy = true
  end
  return bNeedBuy
end

function AssemblySelectionDataStruct:GetWeaponPresetAllCost()
  local curPriceValues = 0
  local currencyType
  local bCanBuy = true
  if self:IsWeaponPresetNeedBuy() then
    for soceketGUID, goods in pairs(self._curPresetData.goodsList) do
      if goods:GetIsUnlock() then
        local cheapBuyChannel, minPrice, currencyClientType = goods:GetMinPrice()
        currencyType = currencyClientType
        if 0 < minPrice then
          local totalPrice = minPrice * 1
          curPriceValues = totalPrice + curPriceValues
        end
      end
      if goods:GetItemId() == self.itemId and (not goods:GetIsUnlock() or not goods:GetIsSufficient()) then
        bCanBuy = false
      end
    end
  end
  return curPriceValues, currencyType, bCanBuy
end

function AssemblySelectionDataStruct:IsOriginalPropInfo()
  local bEqual = true
  if self._curPresetData and self._curPresetData.presetPropInfo then
    bEqual = self._curPresetData.bOriginal
  end
  return bEqual
end

function AssemblySelectionDataStruct:CheckIsLocked()
  local item = self:GetRepresentativeItem()
  return item.num == 0
end

function AssemblySelectionDataStruct:GetTargetGroup()
  return self._targetGroup
end

function AssemblySelectionDataStruct:CheckIsDownloaded()
  local item = self:GetRepresentativeItem()
  if ItemHelperTool.IsArmedForceUniquePropByItem(item) then
    local bItemCompDownloaded = Module.ArmedForce:CheckItemWithCompsDownloaded(item)
    return bItemCompDownloaded
  end
  local bAllCompDownloaded = Module.ArmedForce:CheckAllWeaponPartDownloaded()
  return bAllCompDownloaded
end

function AssemblySelectionDataStruct:GetArenaShopLimitType()
  local goods = self:GetGoods()
  if goods then
    return goods:GetArenaShopLimitType()
  end
  return 0
end

return AssemblySelectionDataStruct
