-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.ArmedForceField
-- Debug source: @ArmedForceField.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/ArmedForceField.lua
-- Native chunk: module_bytecode/000176_ArmedForceField.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceField = class("ArmedForceField", require("DFM.YxFramework.Managers.Module.FieldBase"))
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local MergeDataStruct = require("DFM.Business.Module.ArmedForceModule.Data.MergeDataStruct")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ArmedForceDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDataLogic")
local OutfitDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic")
local ObjectPool = require("DFM.YxFramework.Managers.Coroutine.ObjectPool")
local ArmedForceConfig = require("DFM.Business.Module.ArmedForceModule.ArmedForceConfig")
local ThemeHelperTool = require("DFM.StandaloneLua.BusinessTool.ThemeHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local EComp = CommonWidgetConfig.EIVWarehouseTempComponent
local EIVSlotPos = CommonWidgetConfig.EIVSlotPos
local EIVCompOrder = CommonWidgetConfig.EIVCompOrder
local log = require("DFM.Business.Module.CollectionRoomModule.Gameplay.ACollectionRoomInteractorExit").log

function ArmedForceField:Ctor()
  self._mainPanel = nil
  self._mapArmId2HeroIdList = {}
  self._mapArmId2HeroGidList = {}
  self._mapPos2NeedBuyItem = {}
  self._mapPos2FitSampleItem = {}
  self._mapPos2FitPresetData = {}
  self._bagSpaceContainerFitPresetDatas = {}
  self._mapId2BoughtNum = {}
  self._mapGid2UsedNum = {}
  self._mapPresetWeapon = {}
  self._outfitFlowFlag = nil
  self._wasOutfitting = false
  self._curSelectedSlot = nil
  self._curPropSlotSubId = nil
  self._curOperationType = nil
  self._curChosenPresetId = nil
  self._mergeDataList = {}
  self._curOperaMergeDataIdx = nil
  self._assemblySelectionDataList = {}
  self._curOperaAssemblySelectionDataIdx = nil
  self._mapId2SupplyData = {}
  self._mapSupplyType2InvInfos = {}
  self._mapSupplyType2EquipedInfos = {}
  self._supplySlotTypeList = {
    ESlotType.BagContainer,
    ESlotType.ChestHangingContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Medicine
  }
  self._mapSlotType2Space = {}
  self._mapSlotType2MaxNum = {}
  self._mapSlotType2bChanged = {}
  self._checkEquipAbnormalList = {}
  self._carryMedicineType = {}
  self._outFitConfirmationTimes = 0
  self._curSelectEditTarget = 0
  self._cachedShopItems = {}
  self._cachedCanBuyList = {}
  self._carryItemValueList = {}
  self._quickOperationDataInfo = {}
  self._limitGroupDataMap = {}
  self._cellV2ItemViewUIInsPool = {}
  self._usedPartGid = {}
  self._equipmentCheckData = {}
  self._bInAssembly = false
  self._bSendEquipmentChange = false
  self._comparePriceGun = nil
  self._mapMeleeId2SkinInfoList = {}
  self._mapArmedForceGoods = {}
  self._armedForceGoodsCount = 0
  self._armedForceGoodsIdList = {}
  self._commonHoverTipsHandle = nil
  self._commonHoverTipsTimerHandle = nil
  self.bNotShowHoverTips = false
  self._recordedValue = nil
  self._bShowQuickOperationTipsed = false
  self._curOperationOutfit = nil
  self._curOperationOutfitID = nil
  self._rentalDataTable = {}
  self._bApplyRentalProcessing = false
  self._invPresetItemDataMap = {}
  self._raidBulletCheckDataTable = {}
  self._assemblyWarehouseIVPools = {}
  self._waitToFocusItem = nil
  self._AssemblyCompletePropInfo = nil
  self._armPropSkinItemList = {}
  self._mapSkinId2ArmPropSkinItem = {}
  self._mapSkinId2PosIdx = {}
  self._curSkinID = nil
  self._curSelectArmPropId = nil
  for _, type in pairs(ArmedForceConfig.EAssemblyWarehouseIVPoolType) do
    self._assemblyWarehouseIVPools[type] = ObjectPool.Create(self._CreateWarehouseIV, self)
  end
end

function ArmedForceField:ResetData()
  self._invPresetItemDataMap = {}
  self._mapPos2FitPresetData = {}
  self._quickOperationDataInfo = {}
  self._checkEquipAbnormalList = {}
  self._carryMedicineType = {}
  self:CleanWarehouseIVPool()
  self:ClearArmPropSkinItemList()
end

function ArmedForceField:SetCachedShopItems(cachedShopItems)
  self._cachedShopItems = cachedShopItems
end

function ArmedForceField:GetCachedShopItems()
  return self._cachedShopItems
end

local mapSlotType2MainAndSubType = {
  [ESlotType.MainWeaponLeft] = {
    {
      EItemType.Weapon,
      0
    },
    {
      EItemType.Receiver,
      0
    }
  },
  [ESlotType.MainWeaponRight] = {
    {
      EItemType.Weapon,
      0
    },
    {
      EItemType.Receiver,
      0
    }
  },
  [ESlotType.BulletLeft] = {
    {
      EItemType.Bullet,
      0
    }
  },
  [ESlotType.BulletRight] = {
    {
      EItemType.Bullet,
      0
    }
  },
  [ESlotType.Medicine] = {
    {
      EItemType.Medicine,
      0
    }
  },
  [ESlotType.Helmet] = {
    {
      EItemType.Equipment,
      EEquipmentType.Helmet
    }
  },
  [ESlotType.BreastPlate] = {
    {
      EItemType.Equipment,
      EEquipmentType.BreastPlate
    }
  },
  [ESlotType.ChestHanging] = {
    {
      EItemType.Equipment,
      EEquipmentType.ChestHanging
    }
  },
  [ESlotType.Bag] = {
    {
      EItemType.Equipment,
      EEquipmentType.Bag
    }
  },
  [ESlotType.SafeBox] = {
    {
      EItemType.Equipment,
      EEquipmentType.SafeBox
    }
  }
}

function ArmedForceField:GetCachedShopItemsBySlotType(slotType)
  local mainAndSubTypes = mapSlotType2MainAndSubType[slotType]
  local res = {}
  for _, mainAndSubType in ipairs(mainAndSubTypes) do
    local mainType = mainAndSubType[1]
    local subType = mainAndSubType[2]
    if self._cachedShopItems and self._cachedShopItems[mainType] and self._cachedShopItems[mainType][subType] then
      table.append(res, self._cachedShopItems[mainType][subType])
    end
  end
  return res
end

function ArmedForceField:SetCachedCanBuyList(shopItem, bCanBuy)
  self._cachedCanBuyList[shopItem] = bCanBuy
end

function ArmedForceField:GetCachedCanBuyList()
  return self._cachedCanBuyList
end

function ArmedForceField:MarkOutfitFlowFlag(bFireEvent)
  loginfo("ArmedForceField:MarkOutfitFlowFlag")
  bFireEvent = setdefault(bFireEvent, true)
  self._outfitFlowFlag = true
  if bFireEvent then
    Module.ArmedForce.Config.evtOnSetOutfitFlag:Invoke()
    if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
      Server.TeamServer:PinTeamStates(true, TeamMemberState.MemPrepareComplete)
      local req = pb.CSTeamBroadcastTReq:New()
      req.team_id = Server.TeamServer:GetTeamID()
      req.broadcast_type = TeamBroadcastType.TBTEquitpCompletion
      req:Request()
    end
  end
end

function ArmedForceField:ClearOutfitFlowFlag(bFireEvent)
  loginfo("ArmedForceField:ClearOutfitFlowFlag")
  bFireEvent = setdefault(bFireEvent, true)
  self._outfitFlowFlag = nil
  if bFireEvent then
    Module.ArmedForce.Config.evtOnSetOutfitFlag:Invoke()
  end
end

function ArmedForceField:HasOutfitFlowFlag()
  loginfo("ArmedForceField:HasOutfitFlowFlag", self._outfitFlowFlag)
  return self._outfitFlowFlag
end

function ArmedForceField:WasOutfitting()
  return self._wasOutfitting
end

function ArmedForceField:SetIsOutfitting(bOutfitting)
  self._wasOutfitting = bOutfitting
end

function ArmedForceField:GetCurSlotType()
  if self._curSelectedSlot then
    return self._curSelectedSlot.SlotType
  end
  return ESlotType.None
end

function ArmedForceField:SetMapPos2FitSampleItem(slotType, fitSampleItemInfo)
  if slotType then
    self._mapPos2FitSampleItem[slotType] = fitSampleItemInfo
  else
    self._mapPos2FitSampleItem = {}
  end
  Module.ArmedForce.Config.evtPos2FitSampleItemChanged:Invoke(slotType)
end

function ArmedForceField:ClearMapPos2FitSampleItem()
  self._mapPos2FitSampleItem = {}
end

function ArmedForceField:GetMapPos2FitSampleItem(slotType)
  if slotType then
    return self._mapPos2FitSampleItem[slotType]
  else
    return self._mapPos2FitSampleItem
  end
end

function ArmedForceField:ClearNeedBuyItems()
  self._mapPos2NeedBuyItem = {}
  Module.ArmedForce.Config.evtPos2NeedBuyItemCleared:Invoke()
end

function ArmedForceField:SetNeedBuyItem(slotType, fitSampleItem)
  self._mapPos2NeedBuyItem[slotType] = fitSampleItem
  Module.ArmedForce.Config.evtPos2NeedBuyItemChanged:Invoke(slotType, fitSampleItem)
end

function ArmedForceField:GetNeedBuyItem(slotType)
  return self._mapPos2NeedBuyItem[slotType]
end

function ArmedForceField:GetMapPos2NeedBuyItem()
  return self._mapPos2NeedBuyItem
end

function ArmedForceField:SetMapArmId2HeroIdList(mapArmId2HeroIdList)
  self._mapArmId2HeroIdList = mapArmId2HeroIdList
  Module.ArmedForce.Config.evtArmId2HeroIdListChanged:Invoke(mapArmId2HeroIdList)
end

function ArmedForceField:GetMapArmId2HeroIdList()
  local mapArmId2HeroIdList = self._mapArmId2HeroIdList or {}
  return mapArmId2HeroIdList or {}
end

function ArmedForceField:GetHeroIdListByArmId(armId)
  return Server.HeroServer:GetHeroIdListByArmId(armId)
end

function ArmedForceField:SetMPMapArmId2HeroGidList(mapArmId2HeroGidList)
  self._mapArmId2HeroGidList = mapArmId2HeroGidList
  Module.ArmedForce.Config.evtArmId2HeroIdListChanged:Invoke(mapArmId2HeroGidList)
end

function ArmedForceField:GetMPMapArmId2HeroIGidList()
  local mapArmId2HeroGidList = self._mapArmId2HeroGidList or {}
  return mapArmId2HeroGidList or {}
end

function ArmedForceField:GetMPHeroGidListByArmId(armId)
  local mapArmId2HeroGidList = self._mapArmId2HeroGidList or {}
  return mapArmId2HeroGidList[armId] or {}
end

function ArmedForceField:SetMapPlanKey2AssemblyPresetInfo(mapPlanKey2AssemblyPresetInfo)
  self._mapPlanKey2AssemblyPresetInfo = mapPlanKey2AssemblyPresetInfo
end

function ArmedForceField:GetMapPlanKey2AssemblyPresetInfo()
  local mapPlanKey2AssemblyPresetInfo = self._mapPlanKey2AssemblyPresetInfo or {}
  return mapPlanKey2AssemblyPresetInfo
end

function ArmedForceField:GetAssemblyPresetInfoByPlanKey(type, planKey)
  local assemblyPresetInfo
  if self._mapPlanKey2AssemblyPresetInfo and self._mapPlanKey2AssemblyPresetInfo[type] then
    assemblyPresetInfo = self._mapPlanKey2AssemblyPresetInfo[type][planKey]
  end
  return assemblyPresetInfo
end

function ArmedForceField:GetOutfitInfoByArmOutfitParam(armOutfitParam)
  local planKey = string.format("%s_%s_%s", tostring(armOutfitParam.armId), tostring(armOutfitParam.pos), tostring(armOutfitParam.planLevel))
  local commonPlanKey = string.format("%s_%s_%s", tostring(0), tostring(armOutfitParam.pos), tostring(armOutfitParam.planLevel))
  local mapPlanKey2AssemblyPresetInfo = self._mapPlanKey2AssemblyPresetInfo or {}
  return mapPlanKey2AssemblyPresetInfo[planKey] or mapPlanKey2AssemblyPresetInfo[commonPlanKey]
end

function ArmedForceField:GetMapItemId2List()
  return {}
end

function ArmedForceField:SetMapPos2InvPresetItemData(invPresetItemDataMap)
  self._invPresetItemDataMap = invPresetItemDataMap
end

function ArmedForceField:GetMapPos2InvPresetItemData()
  local invPresetItemDataMap = self._invPresetItemDataMap or {}
  return invPresetItemDataMap
end

function ArmedForceField:GetMapPos2InvPresetItemDataByPosAndType(slotType, type)
  local invPresetItemDataList = {}
  if self._invPresetItemDataMap and self._invPresetItemDataMap[slotType] and self._invPresetItemDataMap[slotType][type] then
    invPresetItemDataList = self._invPresetItemDataMap[slotType][type]
  end
  return invPresetItemDataList
end

function ArmedForceField:ClearMapPos2InvPresetItemData()
  self._invPresetItemDataMap = {}
end

function ArmedForceField:SetMapPos2FitPresetData(slotType, fitPresetData)
  if slotType then
    self._mapPos2FitPresetData[slotType] = fitPresetData
  else
    self._mapPos2FitPresetData = {}
  end
  Module.ArmedForce.Config.evtPos2FitPresetDataChanged:Invoke(slotType)
end

function ArmedForceField:ClearMapPos2FitPresetData()
  self._mapPos2FitPresetData = {}
end

function ArmedForceField:GetMapPos2FitPresetData(slotType)
  if slotType then
    return self._mapPos2FitPresetData and self._mapPos2FitPresetData[slotType]
  else
    return self._mapPos2FitPresetData
  end
end

function ArmedForceField:SetBagSpaceContainerFitPresetDatas(fitPresetDatas)
  if not table.isempty(fitPresetDatas) then
    self._bagSpaceContainerFitPresetDatas = fitPresetDatas
  else
    self._bagSpaceContainerFitPresetDatas = {}
  end
  Module.ArmedForce.Config.evtBagSpaceContainerFitPresetDatasChanged:Invoke()
end

function ArmedForceField:ClearBagSpaceContainerFitPresetDatas()
  self._bagSpaceContainerFitPresetDatas = {}
end

function ArmedForceField:GetBagSpaceContainerFitPresetDatas()
  return self._bagSpaceContainerFitPresetDatas
end

function ArmedForceField:GetBagSpaceContainerFitPresetDatasForShow()
  local allList = {}
  for key, presetData in pairs(self._bagSpaceContainerFitPresetDatas) do
    local invTotalNum = presetData.invNum
    local onSellNum = presetData.needBuyNum
    local id = 0
    local invPresetItemData = presetData.invPresetItems[1]
    if invPresetItemData then
      local inventoryItem = Server.InventoryServer:GetItemByGid(invPresetItemData.gid, ESlotGroup.Player)
      if inventoryItem then
        id = inventoryItem.id
      end
    end
    if presetData.goods and id == 0 then
      id = presetData.goods:GetItemId()
    end
    local totalNum = presetData.invNum + onSellNum
    if id and 0 < totalNum then
      local bNeedBuy = false
      local maxStacksNum = ItemConfigTool.GetMaxStacksNumById(id)
      while 0 < totalNum do
        local operateNum = math.min(totalNum, maxStacksNum)
        if not bNeedBuy then
          invTotalNum = invTotalNum - operateNum
          bNeedBuy = invTotalNum < 0
        end
        local newItem = ItemBase:New(id, operateNum)
        local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(id)
        newItem.bNeedBuy = bNeedBuy
        totalNum = totalNum - operateNum
        if ItemHealthInfo and 0 < ItemHealthInfo.Durability and not bNeedBuy and not table.isempty(presetData.invPresetItems) then
          local index = presetData.invNum + onSellNum - totalNum
          if presetData.invPresetItems[index] then
            local inventoryItem = Server.InventoryServer:GetItemByGid(presetData.invPresetItems[index].gid, ESlotGroup.Player)
            if inventoryItem then
              local propInfo = {}
              deepcopy(propInfo, inventoryItem:GetRawPropInfo())
              newItem:SetRawPropInfo(propInfo)
            end
          end
        end
        table.insert(allList, newItem)
      end
    end
  end
  table.sort(allList, function(a, b)
    local featureA = a:GetFeatureType()
    local featureB = b:GetFeatureType()
    if featureA ~= featureB then
      return featureA < featureB
    end
    if a.id ~= b.id then
      return a.id < b.id
    end
    if a.num ~= b.num then
      return a.num > b.num
    end
    return false
  end)
  return allList
end

function ArmedForceField:SetMapPresetWeapon(slotType, presetWeaponItem)
  self._mapPresetWeapon[slotType] = presetWeaponItem
end

function ArmedForceField:GetMapPresetWeapon(slotType)
  return self._mapPresetWeapon[slotType]
end

function ArmedForceField:ClearMapPresetWeapon()
  self._mapPresetWeapon = {}
end

function ArmedForceField:SetMapGid2UsedNum(gid, num)
  declare_if_nil(self._mapGid2UsedNum, gid, 0)
  self._mapGid2UsedNum[gid] = self._mapGid2UsedNum[gid] + num
end

function ArmedForceField:GetMapGid2UsedNum(gid)
  return self._mapGid2UsedNum[gid] or 0
end

function ArmedForceField:ClearMapGid2UsedNum()
  self._mapGid2UsedNum = {}
end

function ArmedForceField:SetMapId2BoughtNum(id, num)
  declare_if_nil(self._mapId2BoughtNum, id, 0)
  self._mapId2BoughtNum[id] = self._mapId2BoughtNum[id] + num
end

function ArmedForceField:GetMapId2BoughtNum(id)
  return self._mapId2BoughtNum[id] or 0
end

function ArmedForceField:ClearMapId2BoughtNum()
  self._mapId2BoughtNum = {}
end

function ArmedForceField:GetSortedGidListByPos(slotType)
  return {}
end

function ArmedForceField:SetMapHeroModeKey2AbilityList(mapModeKey2AbilityList)
  self._mapModeKey2AbilityList = mapModeKey2AbilityList
end

function ArmedForceField:GetMapHeroModeKey2AbilityList()
  local mapModeKey2AbilityList = self._mapModeKey2AbilityList
  return mapModeKey2AbilityList
end

function ArmedForceField:GetAbilityListByHeroModeKey(heroModeKey)
  local mapModeKey2AbilityList = self._mapModeKey2AbilityList
  return mapModeKey2AbilityList[heroModeKey]
end

function ArmedForceField:SetCarryItemValueList(carryItemValueList)
  self._carryItemValueList = carryItemValueList
end

function ArmedForceField:GetCarryItemValueList()
  return self._carryItemValueList
end

function ArmedForceField:SetCurSelectedSlot(curSelectedSlot)
  self._curSelectedSlot = curSelectedSlot
end

function ArmedForceField:GetCurSelectedSlot()
  return self._curSelectedSlot
end

function ArmedForceField:SetCurPropSlotSubType(curPropSlotSubId)
  self._curPropSlotSubId = curPropSlotSubId
end

function ArmedForceField:GetCurPropSlotSubType()
  return self._curPropSlotSubId or 0
end

function ArmedForceField:SetCurOperationType(curOperationType)
  self._curOperationType = curOperationType
end

function ArmedForceField:GetCurOperationType()
  return self._curOperationType
end

function ArmedForceField:SetCurChosenPresetId(curChosenPresetId)
  self._curChosenPresetId = curChosenPresetId
  Module.ArmedForce.Config.evtChosenPresetIdChanged:Invoke(curChosenPresetId)
end

function ArmedForceField:GetCurChosenPresetId()
  return self._curChosenPresetId
end

function ArmedForceField:SetAssemblySelectionDataList(assemblySelectionDataList)
  local findItemId, findItemGid
  if self._curOperaAssemblySelectionDataIdx and type(self._curOperaAssemblySelectionDataIdx) == "number" then
    local curMergeDataInfo = self:GetCurAssemblySelectionData()
    if curMergeDataInfo then
      local needUpdateItem = curMergeDataInfo:GetRepresentativeItem()
      if needUpdateItem then
        findItemId = needUpdateItem.id
        findItemGid = needUpdateItem.gid
      end
    end
  end
  self._assemblySelectionDataList = assemblySelectionDataList
  local bIndexValid = false
  if findItemId and findItemGid and self._assemblySelectionDataList and next(self._assemblySelectionDataList) then
    local curMergeDataInfo = self:GetCurAssemblySelectionData()
    if curMergeDataInfo and curMergeDataInfo.GetRepresentativeItem then
      local needUpdateItem = curMergeDataInfo:GetRepresentativeItem()
      if needUpdateItem then
        if findItemId ~= needUpdateItem.id or findItemGid ~= needUpdateItem.gid then
          for idx, findMergeDataInfo in ipairs(self._assemblySelectionDataList) do
            if findMergeDataInfo then
              local findUpdateItem = findMergeDataInfo:GetRepresentativeItem()
              if findUpdateItem.id == findItemId and findUpdateItem.gid == findItemGid then
                self._curOperaAssemblySelectionDataIdx = idx
                bIndexValid = true
                logwarning("ArmedForceField --- 数据更新时重新选中当前道具:", findUpdateItem.id, findUpdateItem.gid, findUpdateItem.name)
                break
              end
            end
          end
        else
          bIndexValid = true
        end
      end
    end
  end
  if not bIndexValid then
    self._curOperaAssemblySelectionDataIdx = nil
  end
  Module.ArmedForce.Config.evtAssemblySelectionDataListGenerated:Invoke(assemblySelectionDataList)
end

function ArmedForceField:GetAssemblySelectionDataList()
  return self._assemblySelectionDataList
end

function ArmedForceField:GetAssemblySelectionDataByTypeAndId(type, id)
  if self._assemblySelectionDataList then
    for index, assemblySelectionData in ipairs(self._assemblySelectionDataList) do
      if type == assemblySelectionData.type then
        local item = assemblySelectionData:GetRepresentativeItem()
        if item and item.id == id then
          return assemblySelectionData
        end
      end
    end
  end
end

function ArmedForceField:GetAssemblySelectionDataIdx(assemblySelectionData)
  if assemblySelectionData then
    return table.indexof(self._assemblySelectionDataList, assemblySelectionData)
  end
end

function ArmedForceField:SetCurOperaAssemblySelectionDataIdx(curOperaAssemblySelectionDataIdx)
  self._curOperaAssemblySelectionDataIdx = curOperaAssemblySelectionDataIdx
end

function ArmedForceField:GetCurOperaAssemblySelectionDataIdx()
  return self._curOperaAssemblySelectionDataIdx
end

function ArmedForceField:GetAssemblySelectionDataByIdx(idx)
  if self._assemblySelectionDataList and self._assemblySelectionDataList[idx] then
    return self._assemblySelectionDataList[idx]
  end
end

function ArmedForceField:GetCurAssemblySelectionData()
  return self:GetAssemblySelectionDataByIdx(self._curOperaAssemblySelectionDataIdx)
end

function ArmedForceField:GetAssemblySelectionDataListLength()
  if self._assemblySelectionDataList and next(self._assemblySelectionDataList) then
    return #self._assemblySelectionDataList
  else
    return 0
  end
end

function ArmedForceField:OnCurOperaAssemblySelectionItemChanged(item)
  if item == nil then
    return
  end
end

function ArmedForceField:SetMergeDataList(mergeDataList)
  self._mergeDataList = mergeDataList
  Module.ArmedForce.Config.evtMergeDataListGenerated:Invoke(mergeDataList)
end

function ArmedForceField:GetMergeDataList()
  return self._mergeDataList
end

function ArmedForceField:GetMergeDataByTypeAndId(type, id)
  if self._mergeDataList then
    for index, mergeData in ipairs(self._mergeDataList) do
      if type == mergeData.type then
        local item = mergeData:GetRepresentativeItem()
        if item and item.id == id then
          return mergeData
        end
      end
    end
  end
end

function ArmedForceField:GetMergeDataIdx(mergeData)
  if mergeData then
    return table.indexof(self._mergeDataList, mergeData)
  end
end

function ArmedForceField:SetCurOperaMergeDataIdx(curOperaMergeDataIdx)
  self._curOperaMergeDataIdx = curOperaMergeDataIdx
end

function ArmedForceField:GetCurOperaMergeDataIdx()
  return self._curOperaMergeDataIdx
end

function ArmedForceField:GetMergeDataByIdx(idx)
  if self._mergeDataList and self._mergeDataList[idx] then
    return self._mergeDataList[idx]
  end
end

function ArmedForceField:GetCurMergeData()
  return self:GetMergeDataByIdx(self._curOperaMergeDataIdx)
end

function ArmedForceField:GetMergeDataListLength()
  if self._mergeDataList and next(self._mergeDataList) then
    return #self._mergeDataList
  else
    return 0
  end
end

function ArmedForceField:SetFromRoom(bFromRoom)
  self._bFromRoom = bFromRoom
end

function ArmedForceField:GetFromRoom()
  return self._bFromRoom
end

function ArmedForceField:SetMapSupplyType2InvInfos(mapSupplyType2InvInfos)
  self._mapSupplyType2InvInfos = mapSupplyType2InvInfos
  self._mapSupplyType2EquipedInfos = {}
  for _, supplyType in pairs(ESupplyType) do
    self:SetMapSupplyType2EquipedInfos(supplyType)
  end
end

function ArmedForceField:GetMapSupplyType2InvInfos()
  return self._mapSupplyType2InvInfos
end

function ArmedForceField:SetMapSupplyType2EquipedInfos(supplyType)
  local mapId2EquipedInfos = {}
  declare_if_nil(self._mapSupplyType2EquipedInfos, supplyType, {})
  if self._mapSupplyType2InvInfos[supplyType] then
    for id, infoList in pairs(self._mapSupplyType2InvInfos[supplyType]) do
      declare_if_nil(mapId2EquipedInfos, id, {})
      for _, info in ipairs(infoList) do
        local slot1 = Server.InventoryServer:GetSlot(107001, 1)
        local items = slot1:GetItems()
        local slot = Server.InventoryServer:GetSlot(info.infoInSlot.SlotType)
        if not slot:IsDepositorySlot() then
          table.insert(mapId2EquipedInfos[id], info)
        end
      end
    end
  end
  self._mapSupplyType2EquipedInfos[supplyType] = mapId2EquipedInfos
end

function ArmedForceField:GetMapSupplyType2EquipedInfos(supplyType)
  return self._mapSupplyType2EquipedInfos[supplyType]
end

function ArmedForceField:GetSupplyInvNums(supplyType)
  local mapId2InvNum = {}
  if self._mapSupplyType2InvInfos[supplyType] then
    for id, infoList in pairs(self._mapSupplyType2InvInfos[supplyType]) do
      declare_if_nil(mapId2InvNum, id, 0)
      for _, info in ipairs(infoList) do
        mapId2InvNum[id] = mapId2InvNum[id] + info.infoNum
      end
    end
  end
  return mapId2InvNum
end

function ArmedForceField:GetSupplyEquipedNums(supplyType)
  local mapId2EquipedNum = {}
  if self._mapSupplyType2InvInfos[supplyType] then
    for id, infoList in pairs(self._mapSupplyType2InvInfos[supplyType]) do
      declare_if_nil(mapId2EquipedNum, id, 0)
      for _, info in ipairs(infoList) do
        local slot = Server.InventoryServer:GetSlot(info.infoInSlot.SlotType)
        if not slot:IsDepositorySlot() then
          mapId2EquipedNum[id] = mapId2EquipedNum[id] + info.infoNum
        end
      end
    end
  end
  return mapId2EquipedNum
end

function ArmedForceField:GetSupplyEquipedMediNum()
  local num = 0
  local mapId2EquipedNum = self:GetSupplyEquipedNums(ESupplyType.Medicine)
  for id, equipedNum in pairs(mapId2EquipedNum) do
    num = num + equipedNum
  end
  return num
end

function ArmedForceField:GetSupplyEquipedTotalHeal()
  local healTotal = 0
  local supplyType = ESupplyType.Medicine
  if self._mapSupplyType2InvInfos[supplyType] then
    for id, infoList in pairs(self._mapSupplyType2InvInfos[supplyType]) do
      for _, info in ipairs(infoList) do
        local healthInfo = ItemHelperTool.GetHealthInfoById(id)
        if healthInfo then
          healTotal = healTotal + info.infoNum * info.infoCurDurability
        else
          print("ItemHealthInfo isnt exist")
        end
      end
    end
  end
  return healTotal
end

function ArmedForceField:GetSupplyEquipedItemNumById(supplyType, id)
  local equipedNum = 0
  if self._mapSupplyType2InvInfos[supplyType] then
    local infoList = self._mapSupplyType2InvInfos[supplyType][id]
    if infoList then
      for _, info in ipairs(infoList) do
        local slot = Server.InventoryServer:GetSlot(info.infoInSlot.SlotType)
        if not slot:IsDepositorySlot() then
          equipedNum = equipedNum + info.infoNum
        end
      end
    end
  end
  return equipedNum
end

function ArmedForceField:SetMapId2SupplyData(mapId2SupplyData)
  self._mapId2SupplyData = mapId2SupplyData
end

function ArmedForceField:GetMapId2SupplyData()
  return self._mapId2SupplyData
end

function ArmedForceField:GetSupplySlotTypeList()
  return self._supplySlotTypeList
end

function ArmedForceField:ResetSlotDatas()
  self._supplySlotTypeList = {
    ESlotType.BagSpaceContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Medicine
  }
  self._mapSlotType2Space = {}
  self._mapSlotType2bChanged = {}
  self._mapSlotType2MaxNum = {}
  for k, v in pairs(self._supplySlotTypeList) do
    local Slot = Server.InventoryServer:GetSlot(v)
    self._mapSlotType2Space[v] = Slot:GetRemainingSpaceSize()
    self._mapSlotType2MaxNum[v] = Slot:GetRemainingSpaceSize()
  end
end

function ArmedForceField:ResetNoMedicineSlotDatas()
  self._supplySlotTypeList = {
    ESlotType.BagContainer,
    ESlotType.ChestHangingContainer,
    ESlotType.SafeBoxContainer
  }
  self._mapSlotType2Space = {}
  self._mapSlotType2bChanged = {}
  self._mapSlotType2MaxNum = {}
  for k, v in pairs(self._supplySlotTypeList) do
    local Slot = Server.InventoryServer:GetSlot(v)
    self._mapSlotType2Space[v] = Slot:GetRemainingSpaceSize()
    self._mapSlotType2MaxNum[v] = Slot:GetRemainingSpaceSize()
  end
end

function ArmedForceField:ResetDeposSlotDatas()
  self._supplySlotTypeList = {
    ESlotType.MainContainer
  }
  self._mapSlotType2Space = {}
  self._mapSlotType2bChanged = {}
  self._mapSlotType2MaxNum = {}
  for k, v in pairs(self._supplySlotTypeList) do
    local Slot = Server.InventoryServer:GetSlot(v)
    self._mapSlotType2Space[v] = Slot:GetRemainingSpaceSize()
    self._mapSlotType2MaxNum[v] = Slot:GetRemainingSpaceSize()
  end
end

function ArmedForceField:SortSupplySlotTypeListByItem(optItem)
  table.sort(self._supplySlotTypeList, function(a, b)
    if a == ESlotType.SafeBoxContainer and b ~= ESlotType.SafeBoxContainer then
      return false
    end
  end)
end

function ArmedForceField:SetMapSpaceBySlotType(slotType, spaceNum)
  self._mapSlotType2Space[slotType] = spaceNum
end

function ArmedForceField:GetMapSpaceBySlotType(slotType)
  return self._mapSlotType2Space[slotType]
end

function ArmedForceField:SetMapSlotType2bChanged(mapSlotType2bChanged)
  self._mapSlotType2bChanged = mapSlotType2bChanged
end

function ArmedForceField:GetMapSlotType2bChanged()
  return self._mapSlotType2bChanged
end

function ArmedForceField:SetMapbChangedBySlotType(slotType, bChanged)
  self._mapSlotType2bChanged[slotType] = bChanged
end

function ArmedForceField:GetMapbChangedBySlotType(slotType)
  return self._mapSlotType2bChanged[slotType]
end

function ArmedForceField:SetMapMaxNumBySlotType(slotType, maxNum)
  self._mapSlotType2MaxNum[slotType] = maxNum
end

function ArmedForceField:GetMapMaxNumBySlotType(slotType)
  return self._mapSlotType2MaxNum[slotType]
end

function ArmedForceField:GetCheckEquipAbnormalList()
  return self._checkEquipAbnormalList or {}
end

function ArmedForceField:AddEquipAbnormal(abnormal)
  table.insert(self._checkEquipAbnormalList, abnormal)
end

function ArmedForceField:SortEquipAbnormal()
  if self._checkEquipAbnormalList and not table.isempty(self._checkEquipAbnormalList) then
    table.sort(self._checkEquipAbnormalList, function(a, b)
      return a.key < b.key
    end)
  end
end

function ArmedForceField:AddMedicineType(medicineType)
  if medicineType and not table.contains(self._carryMedicineType, medicineType) then
    table.insert(self._carryMedicineType, medicineType)
  end
end

function ArmedForceField:GetMedicineType()
  return self._carryMedicineType
end

function ArmedForceField:ResetEquipAbnormalDatas()
  self._checkEquipAbnormalList = {}
  self._carryMedicineType = {}
end

function ArmedForceField:GetOutFitConfirmationTimes()
  return self._outFitConfirmationTimes
end

function ArmedForceField:SetOutFitConfirmationTimes(outFitConfirmationTimes)
  self._outFitConfirmationTimes = outFitConfirmationTimes
end

function ArmedForceField:GetCurSelectEditTarget()
  return self._curSelectEditTarget
end

function ArmedForceField:SetCurSelectEditTarget(panelType)
  self._curSelectEditTarget = panelType
  Module.ArmedForce.Config.evtSelectEditTarget:Invoke(self._curSelectEditTarget)
end

function ArmedForceField:SetQuickOperationDataInfo(quickOperationDataInfo)
  local id = quickOperationDataInfo.id
  self._quickOperationDataInfo[id] = quickOperationDataInfo
end

function ArmedForceField:GetQuickOperationDataInfo(id)
  return self._quickOperationDataInfo[id]
end

function ArmedForceField:GetAllQuickOperationDataInfo()
  return self._quickOperationDataInfo
end

function ArmedForceField:ClearQuickOperationDataInfo()
  self._quickOperationDataInfo = {}
end

function ArmedForceField:GetlimitGroupDataMap()
  return self._limitGroupDataMap
end

function ArmedForceField:GetlimitGroupDataByType(type)
  return self._limitGroupDataMap[type]
end

function ArmedForceField:SetlimitGroupDataByType(type, limitGroupData)
  self._limitGroupDataMap[type] = limitGroupData
  Module.ArmedForce.Config.evtLimitGroupDataChanged:Invoke(type)
end

function ArmedForceField:SetlimitGroupDataMap(limitGroupDataMap)
  self._limitGroupDataMap = limitGroupDataMap
end

function ArmedForceField:SetEquipmentCheckData(equipmentCheckData)
  self._equipmentCheckData = equipmentCheckData
end

function ArmedForceField:GetEquipmentCheckData(checkMainType, checkSubType)
  if not checkMainType or not checkSubType then
    return
  end
  return self._equipmentCheckData[checkMainType] and self._equipmentCheckData[checkMainType][checkSubType] or nil
end

function ArmedForceField:GetInAssembly()
  return self._bInAssembly
end

function ArmedForceField:SetInAssembly(bInAssembly)
  self._bInAssembly = bInAssembly
end

function ArmedForceField:GetSendEquipmentChange()
  return self._bSendEquipmentChange
end

function ArmedForceField:SetSendEquipmentChange(bSelectedendEquipmentChange)
  self._bSendEquipmentChange = bSelectedendEquipmentChange
end

function ArmedForceField:ResetEquipmentChangeReport()
  self._bSendEquipmentChange = false
  self._bInAssembly = false
end

function ArmedForceField:GetComparePriceGun()
  return self._comparePriceGun
end

function ArmedForceField:SetComparePriceGun(comparePriceGun)
  self._comparePriceGun = comparePriceGun
end

function ArmedForceField:ClearCellV2ItemViewUIInsPool()
  self._cellV2ItemViewUIInsPool = {}
end

function ArmedForceField:GetCellV2ItemViewUIInsPool()
  while #self._cellV2ItemViewUIInsPool > 0 do
    local UIIns = table.remove(self._cellV2ItemViewUIInsPool)
    if UIIns and iscppvalid(UIIns) then
      return UIIns
    else
      logwarning("ArmedForceField:GetCellV2ItemViewUIInsPool", "获取到无效的UI实例，已丢弃", UIIns)
    end
  end
  return ArmedForceDataLogic.CreateCellV2ItemView(self)
end

function ArmedForceField:RecycleCellV2ItemViewUIIns(itemView)
  if not itemView or not iscppvalid(itemView) then
    logwarning("ArmedForceField:RecycleCellV2ItemViewUIIns", "回收到无效的UI实例，已丢弃", itemView)
    return
  end
  itemView:EnableComponent(EComp.GreyMask, false)
  itemView:EnableComponent(EComp.TopRightIconText, false)
  itemView:EnableComponent(EComp.BottomLeftIconText, false)
  itemView:EnableComponent(EComp.BottomRightIconText, false)
  table.insert(self._cellV2ItemViewUIInsPool, itemView)
end

function ArmedForceField:InitCellV2ItemViewUIInsPool(cellV2ItemViewUIInsPool)
  self._cellV2ItemViewUIInsPool = cellV2ItemViewUIInsPool
end

function ArmedForceField:CleanMapArmedForceGoods()
  self._armedForceGoodsCount = 0
  self._mapArmedForceGoods = {}
end

function ArmedForceField:AddMapArmedForceGoods(id)
  if not self._mapArmedForceGoods[id] then
    local goods = GoodsItemStruct:NewIns(id)
    if goods then
      self._mapArmedForceGoods[id] = goods
    end
  end
  self._armedForceGoodsCount = self._armedForceGoodsCount + 1
end

function ArmedForceField:GetArmedForceGoodsCount()
  return self._armedForceGoodsCount
end

function ArmedForceField:GetAllMapArmedForceGoods()
  return self._mapArmedForceGoods
end

function ArmedForceField:GetMapArmedForceGoods(id)
  local goods = self._mapArmedForceGoods[id]
  if goods then
    return goods
  else
    self:AddMapArmedForceGoods(id)
    return self._mapArmedForceGoods[id]
  end
end

function ArmedForceField:SetArmedForceGoodsIdList(armedForceGoodsIdList)
  self._armedForceGoodsIdList = armedForceGoodsIdList
end

function ArmedForceField:GetArmedForceGoodsIdList()
  return self._armedForceGoodsIdList
end

function ArmedForceField:SetRecordedValue(inRecordedValue)
  loginfo("ArmedForceField:SetRecordedValue", inRecordedValue)
  self._recordedValue = inRecordedValue
end

function ArmedForceField:GetRecordedValue()
  return self._recordedValue
end

function ArmedForceField:CheckRecordedValueEqual(inRecordedValue)
  return not self._recordedValue or self._recordedValue == inRecordedValue
end

function ArmedForceField:SetApplyRentalProcessing(bApplyRentalProcessing)
  self._bApplyRentalProcessing = bApplyRentalProcessing
end

function ArmedForceField:CheckApplyRentalProcessing()
  return self._bApplyRentalProcessing
end

function ArmedForceField:SetCurOperationOutfit(curOperationOutfit)
  self._curOperationOutfit = curOperationOutfit
end

function ArmedForceField:GetCurOperationOutfitEquipPositionBySlotType(slotType)
  if not self._curOperationOutfit then
    return nil
  end
  local equipPosition = table.find(self._curOperationOutfit.items, function(v, k)
    return v.position == slotType
  end)
  if not equipPosition then
    equipPosition = {
      position = slotType,
      load_props = {}
    }
    table.insert(self._curOperationOutfit.items, equipPosition)
  end
  return equipPosition
end

function ArmedForceField:GetCurOperationOutfit()
  return self._curOperationOutfit
end

function ArmedForceField:ClearCurOperationOutfit()
  self._curOperationOutfit = nil
end

function ArmedForceField:SetCurOperationOutfitID(curOperationOutfitID)
  self._curOperationOutfitID = curOperationOutfitID
  OutfitDataLogic.SendAnalysisData(Module.ArmedForce.Config.EAnalysisType.View, {
    OutfitID = self._curOperationOutfitID > 0 and self._curOperationOutfitID or 0
  })
end

function ArmedForceField:GetCurOperationOutfitID()
  return self._curOperationOutfitID
end

function ArmedForceField:ClearCurOperationOutfitID()
  self._curOperationOutfitID = nil
end

function ArmedForceField:GetAssemblyCompletePropInfo()
  return self._AssemblyCompletePropInfo
end

function ArmedForceField:SetAssemblyCompletePropInfo(propInfo)
  self._AssemblyCompletePropInfo = propInfo
end

function ArmedForceField:SetWaitToFocusItem(inWaitToFocusItem)
  if inWaitToFocusItem then
    self._waitToFocusItem = makeweak(inWaitToFocusItem)
  else
    self._waitToFocusItem = nil
  end
end

function ArmedForceField:GetWaitToFocusItem()
  return getfromweak(self._waitToFocusItem)
end

function ArmedForceField:SetMapMeleeId2SkinInfoList(mapMeleeId2SkinInfoList)
  self._mapMeleeId2SkinInfoList = mapMeleeId2SkinInfoList
  Module.ArmedForce.Config.evtOnMeleeWeaponDataChanged:Invoke(mapMeleeId2SkinInfoList)
end

function ArmedForceField:GetMapMeleeId2SkinInfoList()
  return self._mapMeleeId2SkinInfoList
end

function ArmedForceField:ShowAssembledTips(contents, caller)
  if self._commonHoverTipsHandleCaller ~= caller then
    if contents then
      local tipsAnchor
      if caller.GetTipsAnchor then
        tipsAnchor = caller:GetTipsAnchor()
      end
      if self._commonHoverTipsHandle then
        self:RemoveAssembledTips(caller, true)
      end
      self._commonHoverTipsHandle = Module.CommonTips:ShowAssembledTips(contents, tipsAnchor)
    end
    self._commonHoverTipsHandleCaller = caller
  end
end

function ArmedForceField:RemoveAssembledTips(caller, bIsForce)
  bIsForce = setdefault(bIsForce, false)
  local tipsAnchor
  if caller.GetTipsAnchor then
    tipsAnchor = caller:GetTipsAnchor()
  end
  if bIsForce or self._commonHoverTipsHandleCaller == caller then
    if self._commonHoverTipsHandle then
      Module.CommonTips:RemoveAssembledTips(self._commonHoverTipsHandle, tipsAnchor)
    end
    self._commonHoverTipsHandle = nil
    self._commonHoverTipsHandleCaller = nil
  end
end

function ArmedForceField:GetCommonHoverTipsHD()
  if IsHD() then
    return self._commonHoverTipsHandle
  end
end

function ArmedForceField:IsShowQuickOperationTipsed()
  return self._bShowQuickOperationTipsed
end

function ArmedForceField:SetShowQuickOperationTipsed(bShowQuickOperationTipsed)
  self._bShowQuickOperationTipsed = bShowQuickOperationTipsed
end

function ArmedForceField:SetRentalDataTable(rentalDataTable)
  self._rentalDataTable = rentalDataTable
end

function ArmedForceField:GetRentalDataTableByKey(key)
  return self._rentalDataTable[key]
end

function ArmedForceField:GetRentalDataTablePresetItemData(key, pos)
  return self._rentalDataTable[key][pos]
end

function ArmedForceField:SetRaidBulletCheckDataTable(raidBulletCheckDataTable)
  self._raidBulletCheckDataTable = raidBulletCheckDataTable
end

function ArmedForceField:GetRaidBulletCheckNum(matchModeID, weaponPrefixID)
  local raidBulletCheckMatchModeData = self._raidBulletCheckDataTable[matchModeID]
  if raidBulletCheckMatchModeData then
    return raidBulletCheckMatchModeData[weaponPrefixID] or 0
  end
  return 0
end

function ArmedForceField:SetMainPanel(mainPanel)
  self._mainPanel = mainPanel
end

function ArmedForceField:GetMainPanel()
  return self._mainPanel
end

function ArmedForceField:OnClearField()
  self._mainPanel = nil
  self._mapPos2NeedBuyItem = {}
  self._supplySlotTypeList = {
    ESlotType.BagContainer,
    ESlotType.ChestHangingContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Medicine
  }
  self._mapSlotType2Space = {}
  self._mapSlotType2MaxNum = {}
  self._mapSlotType2bChanged = {}
  self._wasOutfitting = false
  self:CleanWarehouseIVPool()
end

function ArmedForceField:GetAssemblyWarehouseIVPoolByType(type)
  local assemblyWarehouseIVPool = self._assemblyWarehouseIVPools[type]
  return assemblyWarehouseIVPool
end

function ArmedForceField:_CreateWarehouseIV()
  logerror("【ArmedForceField】管理warehouse对象池 CreateWarehouseIV")
  return Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.IVWarehouseTemplate)
end

function ArmedForceField:ObtainWarehouseIV(type)
  local assemblyWarehouseIVPool = self._assemblyWarehouseIVPools[type]
  if isvalid(assemblyWarehouseIVPool) then
    logerror("【ArmedForceField】管理warehouse对象池 ObtainWarehouseIV", type)
    return assemblyWarehouseIVPool:Obtain()
  else
    logerror("【ArmedForceField】管理warehouse对象池 ObtainWarehouseIV assemblyWarehouseIVPool is nil!!!")
  end
end

function ArmedForceField:FreeWarehouseIV(type, warehouseIV)
  local assemblyWarehouseIVPool = self._assemblyWarehouseIVPools[type]
  if isvalid(assemblyWarehouseIVPool) then
    logerror("【ArmedForceField】管理warehouse对象池 FreeWarehouseIV", type, warehouseIV)
    return assemblyWarehouseIVPool:Free(warehouseIV)
  else
    logerror("【ArmedForceField】管理warehouse对象池 FreeWarehouseIV assemblyWarehouseIVPool is nil!!!")
  end
end

function ArmedForceField:PreloadWarehouseIV(type, num, bFraming)
  local assemblyWarehouseIVPool = self._assemblyWarehouseIVPools[type]
  if not isvalid(assemblyWarehouseIVPool) then
    logerror("【ArmedForceField】管理warehouse对象池 PreloadWarehouseIV assemblyWarehouseIVPool is nil!!!", type)
    return
  end
  
  local function fOnPreloadIVDone()
    logerror(string.format("【ArmedForceField】管理warehouse对象池 Preload done, type = %d, num=%d, bFraming=%s", type, num, bFraming and "TRUE" or "FALSE"))
  end
  
  logerror("【ArmedForceField】管理warehouse对象池 PreloadWarehouseIV", type, num, bFraming)
  assemblyWarehouseIVPool:Preload(num, bFraming, fOnPreloadIVDone)
end

function ArmedForceField:CleanWarehouseIVPool()
  for type, assemblyWarehouseIVPool in pairs(self._assemblyWarehouseIVPools) do
    if isvalid(assemblyWarehouseIVPool) then
      local num = assemblyWarehouseIVPool:Num()
      logerror("【ArmedForceField】管理warehouse对象池 CleanWarehouseIVPool", type, num)
      assemblyWarehouseIVPool:Clean()
    end
  end
end

function ArmedForceField:CleanWarehouseIVPoolByType(type)
  local assemblyWarehouseIVPool = self._assemblyWarehouseIVPools[type]
  if isvalid(assemblyWarehouseIVPool) then
    local num = assemblyWarehouseIVPool:Num()
    logerror("【ArmedForceField】管理warehouse对象池 CleanWarehouseIVPoolByType", type, num)
    assemblyWarehouseIVPool:Clean()
  end
end

function ArmedForceField:SetCurSelectSkinID(curSkinID)
  self._curSkinID = curSkinID
end

function ArmedForceField:GetCurSelectSkinID()
  return self._curSkinID
end

function ArmedForceField:GetPreviewSkinItemBySkinID(skinID)
  local skinItem = Server.CollectionServer:GetArmedSkinIfOwned(skinID)
  skinItem = skinItem or ItemBase:New(skinID, 1)
  return skinItem
end

function ArmedForceField:GetCurSelectArmPropId()
  return self._curSelectArmPropId
end

function ArmedForceField:SetArmPropSkinItemList(armPropId)
  local equipItem = Server.InventoryServer:GetMPItemByID(armPropId)
  local skinIDList = Server.CollectionServer:GetMPArmPropSkinIDList(armPropId)
  self._armPropSkinItemList = {}
  self._mapSkinId2ArmPropSkinItem = {}
  self._mapSkinId2PosIdx = {}
  local originalSkinID = 0
  local posIdx = 1
  local originalArmPropItem = ItemBase:NewIns(armPropId, 1, equipItem.gid)
  local tPropinfo = clone(equipItem:GetRawPropInfo())
  originalArmPropItem:SetRawPropInfo(tPropinfo)
  ItemBase.SetWeaponSkinID2PropInfo(originalArmPropItem:GetRawPropInfo(), originalSkinID)
  logwarning("[ArmedPropSkin Debug] SetArmPropSkinItemList armPropId = ", armPropId, " skinIDList num = ", #skinIDList)
  table.insert(self._armPropSkinItemList, originalArmPropItem)
  self._mapSkinId2ArmPropSkinItem[originalSkinID] = originalArmPropItem
  self._mapSkinId2PosIdx[originalSkinID] = posIdx
  if skinIDList and next(skinIDList) then
    for i, skinID in ipairs(skinIDList) do
      if Server.CollectionServer and Server.CollectionServer:IsVisibleProp(skinID) == true then
        local armedPropItemWithSkin = ItemBase:NewIns(armPropId, 1, equipItem.gid)
        local newPropinfo = clone(equipItem:GetRawPropInfo())
        armedPropItemWithSkin:SetRawPropInfo(newPropinfo)
        ItemBase.SetWeaponSkinID2PropInfo(armedPropItemWithSkin:GetRawPropInfo(), skinID)
        if armedPropItemWithSkin then
          posIdx = posIdx + 1
          table.insert(self._armPropSkinItemList, armedPropItemWithSkin)
          self._mapSkinId2ArmPropSkinItem[skinID] = armedPropItemWithSkin
          self._mapSkinId2PosIdx[skinID] = posIdx
        end
      else
        logwarning("[ArmedPropSkin Debug] SetArmPropSkinItemList skinID is not visible", skinID)
      end
    end
  end
  self._curSelectArmPropId = armPropId
  Module.ArmedForce.Config.evtArmPropSkinDataListGenerated:Invoke(self._armPropSkinItemList)
end

function ArmedForceField:GetArmPropSkinItemList()
  return self._armPropSkinItemList
end

function ArmedForceField:GetArmPropSkinItemBySkinID(skinID)
  return self._mapSkinId2ArmPropSkinItem[skinID]
end

function ArmedForceField:GetPosIdxBySkinID(skinID)
  return self._mapSkinId2PosIdx[skinID]
end

function ArmedForceField:ClearArmPropSkinItemList()
  self._armPropSkinItemList = {}
  self._mapSkinId2ArmPropSkinItem = {}
  self._mapSkinId2PosIdx = {}
  self._curSkinID = nil
  self._curSelectArmPropId = nil
end

function ArmedForceField:OnDestroyField()
  self:CleanWarehouseIVPool()
end

return ArmedForceField
