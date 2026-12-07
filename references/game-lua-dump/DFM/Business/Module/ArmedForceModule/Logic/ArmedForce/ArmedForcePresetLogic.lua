-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic
-- Debug source: @ArmedForcePresetLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForcePresetLogic.lua
-- Native chunk: module_bytecode/000191_ArmedForcePresetLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForcePresetLogic = {}
local ArmedForceBatchLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceBatchLogic")
local ArmedForceApplyLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceApplyLogic")
local ArmedForceRecommendationsLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsLogic")
local CheckEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CheckEquipLogic")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ArmedForceDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDataLogic")
local ItemSortTool = require("DFM.StandaloneLua.BusinessTool.ItemSortTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local QuickOperationLogic = require("DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local QuickOperationDataBulletStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataBulletStruct")
local QuickOperationDataMedicineStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataMedicineStruct")
ArmedForcePresetLogic.OutfitTypeList = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol,
  ESlotType.BreastPlate,
  ESlotType.Helmet,
  ESlotType.ChestHanging,
  ESlotType.Bag
}
ArmedForcePresetLogic.ContainerTypeList = {
  ESlotType.ChestHangingContainer,
  ESlotType.Pocket,
  ESlotType.BagContainer,
  ESlotType.SafeBoxContainer
}
ArmedForcePresetLogic.WeaponTypeList = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol
}

function ArmedForcePresetLogic.FreshMapPos2FitPresetData(armId, planLevel)
  ArmedForceDataLogic.GenInvPresetItemDataMap()
  Module.ArmedForce.Field:ClearMapPos2FitPresetData()
  Module.ArmedForce.Field:ClearBagSpaceContainerFitPresetDatas()
  Module.ArmedForce.Field:ClearMapGid2UsedNum()
  Module.ArmedForce.Field:ClearMapId2BoughtNum()
  Module.ArmedForce.Field:ClearMapPresetWeapon()
  for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
    local fitPresetData
    if planLevel == 0 then
      local equipmentItem = Server.PresetServer:GetSOLArmedForceLoadLastEquipment(slotType)
      if equipmentItem then
        fitPresetData = ArmedForceRecommendationsLogic.TryGetFitPresetDataProcessByPropInfo(equipmentItem, slotType)
      end
    else
      fitPresetData = ArmedForceRecommendationsLogic.TryGetFitPresetDataProcess(planLevel, slotType)
    end
    if fitPresetData then
      Module.ArmedForce.Field:SetMapPos2FitPresetData(slotType, fitPresetData)
    end
  end
end

function ArmedForcePresetLogic.PresetMapPos2FitSampleItem(slotType)
  local function fPresetFitSampleItem(slotType)
    local info = Module.ArmedForce.Field:GetMapPos2FitSampleItem(slotType)
    
    local targetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    if info and info.fitSampleItem then
      ItemOperaTool.DoEquipPresetItem(info.fitSampleItem, targetSlot, info.bNeedBuy)
    else
      local equipItem = targetSlot:GetEquipItem()
      if equipItem then
        ItemOperaTool.DoRemovePresetItem(equipItem)
      end
    end
    Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke(slotType)
  end
  
  if slotType then
    fPresetFitSampleItem(slotType)
    Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke()
  else
    Server.InventoryServer:ClearSlotGroup(ESlotGroup.OutFit)
    for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
      fPresetFitSampleItem(slotType)
    end
    Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke()
  end
  Server.InventoryServer:CalculateAllCarryItemsWeight()
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
end

function ArmedForcePresetLogic.PresetMapPos2FitPresetData(slotType)
  local function fPresetFitPresetData(slotType)
    local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
    
    local targetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    if presetData and (not (presetData.weaponData or table.isempty(presetData.invPresetItems)) or presetData.goods or presetData.weaponData and presetData.weaponData.propInfo) then
      if ItemHelperTool.IsMainWeaponSlotType(slotType) then
        local weaponData = presetData.weaponData
        local propInfo = weaponData.propInfo
        local item = ItemBase:New(propInfo.id)
        item:SetRawPropInfo(propInfo)
        local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
        local bNeedBuyWeaponBullet = false
        for _, bulletPropInfo in ipairs(bullets) do
          local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(bulletPropInfo.id)
          local weaponBulletBuyNum = quickOperationDataInfo:GetWeaponBulletBuyNum()
          if 0 < weaponBulletBuyNum then
            bNeedBuyWeaponBullet = true
            break
          end
        end
        item.bNeedBuy = not table.isempty(presetData.weaponData.goodsList) or bNeedBuyWeaponBullet
        ItemOperaTool.DoEquipPresetItem(item, targetSlot, item.bNeedBuy)
      elseif ItemHelperTool.IsBulletSlotType(slotType) then
        local invTotalNum = presetData.invNum
        local onSellNum = presetData.needBuyNum or 0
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
        local totalNum = invTotalNum + onSellNum
        if id and 0 < totalNum then
          local item = ItemBase:NewIns(id)
          local prop = pb.PropInfo:New()
          prop.id = id
          prop.num = totalNum
          prop.gid = GetGid()
          item:SetRawPropInfo(prop)
          item.bNeedBuy = 0 < onSellNum
          ItemOperaTool.DoEquipPresetItem(item, targetSlot, presetData.goods)
        end
      else
        local item
        local invPresetItemData = presetData.invPresetItems[1]
        if invPresetItemData then
          item = Server.InventoryServer:GetItemByGid(invPresetItemData.gid, ESlotGroup.Player)
        end
        if not item then
          item = presetData.goods and presetData.goods:GetItem()
          item.bNeedBuy = true
        end
        ItemOperaTool.DoEquipPresetItem(item, targetSlot, presetData.goods)
      end
    else
      local equipItem = targetSlot:GetEquipItem()
      if equipItem then
        ItemOperaTool.DoRemovePresetItem(equipItem)
      end
    end
    Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke(slotType)
  end
  
  if slotType then
    fPresetFitPresetData(slotType)
  else
    Server.InventoryServer:ClearSlotGroup(ESlotGroup.OutFit)
    for _, outfitSlotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
      fPresetFitPresetData(outfitSlotType)
    end
    local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
    local items = curOperationOutfit.items
    for _, outfitSlotType in ipairs(ArmedForcePresetLogic.ContainerTypeList) do
      local equipPosition = table.find(items, function(v, k)
        return v.position == outfitSlotType
      end)
      if equipPosition then
        for _, propInfo in ipairs(equipPosition.load_props) do
          local operateItem = ItemBase:New(propInfo.id)
          local newPropInfo = {}
          deepcopy(newPropInfo, propInfo)
          local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(propInfo.id)
          local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
          if itemMainType == EItemType.Medicine and quickOperationDataInfo then
            local prop = quickOperationDataInfo:GetDepositoryPropInfo()
            if prop then
              newPropInfo.originalGid = prop.originalGid
              newPropInfo.health = prop.health
              newPropInfo.health_max = prop.health_max
            end
          end
          operateItem:SetRawPropInfo(newPropInfo)
          if operateItem then
            local targetSlot = Server.InventoryServer:GetSlot(equipPosition.position, ESlotGroup.OutFit)
            operateItem:AddToSlot(targetSlot)
            Server.InventoryServer:AddItemToList(operateItem, targetSlot)
            local targetLoc = targetSlot:SetItemPosFromPb(operateItem, newPropInfo.loc)
            operateItem:FreshRawPropInfoByLoc(targetLoc)
          end
        end
      end
      Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke(outfitSlotType)
      if outfitSlotType ~= ESlotType.Pocket then
        Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke(math.floor(outfitSlotType / 1000))
      end
    end
  end
  Module.ArmedForce.Config.evtPresetFitSampleItemFinished:Invoke()
  Server.InventoryServer:CalculateAllCarryItemsWeight()
  CheckEquipLogic.CheckEquipmentBeforEnterGameProcess()
end

function ArmedForcePresetLogic.GetNeedBuyItemsCost()
  local curPriceValues = {}
  local mapPos2FitPresetData = Module.ArmedForce.Field:GetMapPos2FitPresetData()
  
  local function fCalculateCost(presetData)
    if presetData.weaponData then
      if presetData.weaponData.propInfo and not table.isempty(presetData.weaponData.goodsList) then
        for index, goods in ipairs(presetData.weaponData.goodsList) do
          if goods:GetIsUnlock() then
            local cheapBuyChannel, minPrice, currencyClientType = goods:GetMinPrice()
            if 0 < minPrice then
              local totalPrice = minPrice * 1
              if not curPriceValues[currencyClientType] then
                curPriceValues[currencyClientType] = totalPrice
              else
                curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
              end
            end
          end
        end
      end
    elseif presetData.goods and presetData.goods:GetIsUnlock() and 0 < presetData.needBuyNum then
      local cheapBuyChannel, minPrice, currencyClientType = presetData.goods:GetMinPrice()
      if 0 < minPrice then
        local totalPrice = minPrice * presetData.needBuyNum
        if not curPriceValues[currencyClientType] then
          curPriceValues[currencyClientType] = totalPrice
        else
          curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
        end
      end
    end
  end
  
  for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
    local presetData = mapPos2FitPresetData[slotType]
    if presetData then
      fCalculateCost(presetData)
    end
  end
  local operationPriceValues = QuickOperationLogic.GetQuickOperationDataCost()
  if operationPriceValues then
    for currencyClientType, totalPrice in pairs(operationPriceValues) do
      if not curPriceValues[currencyClientType] then
        curPriceValues[currencyClientType] = totalPrice
      else
        curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
      end
    end
  end
  if curPriceValues and next(curPriceValues) then
    return curPriceValues
  end
  return nil
end

function ArmedForcePresetLogic.GetCanBuyItemsCost()
  local curPriceValues = {}
  local remainPlayerCurrency = {}
  local bApplyAll = true
  
  local function fCalculateCost(presetData)
    if presetData.weaponData then
      if presetData.weaponData.propInfo and not table.isempty(presetData.weaponData.goodsList) then
        for index, goods in ipairs(presetData.weaponData.goodsList) do
          if goods:GetIsUnlock() then
            local cheapBuyChannel, minPrice, currencyClientType = goods:GetMinPrice()
            if 0 < minPrice then
              local totalPrice = minPrice * 1
              if not curPriceValues[currencyClientType] then
                curPriceValues[currencyClientType] = totalPrice
              else
                curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
              end
            end
          end
        end
      end
    elseif presetData.goods and presetData.goods:GetIsUnlock() and 0 < presetData.needBuyNum then
      local cheapBuyChannel, minPrice, currencyClientType = presetData.goods:GetMinPrice()
      if 0 < minPrice then
        if not remainPlayerCurrency[currencyClientType] then
          remainPlayerCurrency[currencyClientType] = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
        end
        local totalPrice = minPrice * presetData.needBuyNum
        if totalPrice <= remainPlayerCurrency[currencyClientType] then
          if not curPriceValues[currencyClientType] then
            curPriceValues[currencyClientType] = totalPrice
          else
            curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
          end
          remainPlayerCurrency[currencyClientType] = remainPlayerCurrency[currencyClientType] - totalPrice
          return true
        else
          bApplyAll = false
          return false
        end
      end
    end
  end
  
  local mapPos2FitPresetData = Module.ArmedForce.Field:GetMapPos2FitPresetData()
  for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
    local presetData = mapPos2FitPresetData[slotType]
    if presetData then
      fCalculateCost(presetData)
    end
  end
  local operationPriceValues = QuickOperationLogic.GetQuickOperationDataCost()
  if operationPriceValues then
    for currencyClientType, totalPrice in pairs(operationPriceValues) do
      if not curPriceValues[currencyClientType] then
        curPriceValues[currencyClientType] = totalPrice
      else
        curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
      end
    end
  end
  return curPriceValues, bApplyAll
end

function ArmedForcePresetLogic.GenPresetBuyList(presetPropInfo)
  local bHasLockPart = false
  local bHasSoldOutPart = false
  local buyList = {}
  local totalPrice = 0
  if not presetPropInfo then
    return buyList, Server.ShopServer:GenTotalPricesForReq(totalPrice), bHasLockPart, bHasSoldOutPart
  end
  
  local function fAddBuyList(propInfo, list)
    local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
    if propInfo.InventoryGid == 0 and 0 < propInfo.exchangeId and itemMainType == EItemType.Adapter then
      if propInfo.bIsLock then
        bHasLockPart = true
      end
      if propInfo.bIsSoldOut then
        bHasSoldOutPart = true
      end
      if not propInfo.bIsSoldOut and not propInfo.bIsLock then
        local buyItem = {}
        deepcopy(buyItem, propInfo)
        buyItem.components = {}
        buyItem.gid = 0
        buyItem.slot = nil
        buyItem.num = 1
        table.insert(buyList, {prop_info = buyItem, merchant_id = 1})
        totalPrice = totalPrice + buyItem.Price
      end
    end
    for index, child in ipairs(propInfo.components) do
      fAddBuyList(child.prop_data)
    end
  end
  
  fAddBuyList(presetPropInfo)
  return buyList, Server.ShopServer:GenTotalPricesForReq(totalPrice), bHasLockPart, bHasSoldOutPart
end

function ArmedForcePresetLogic.PDoAssembleGunReq(finalPreset)
  return Promise:NewIns(function(resolve, fReject)
    local function fOnResCallback(result, gun)
      loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo 改枪ing 3==>", result)
      
      logwarning("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo 改枪Sucess!!! 4")
      resolve(result)
    end
    
    Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(finalPreset, fOnResCallback, nil, nil, 0, nil, nil, nil, true)
  end)
end

function ArmedForcePresetLogic.PDoMPAssembleGunReq(finalPreset, bagId)
  return Promise:NewIns(function(resolve, fReject)
    local function fOnResCallback(result, gun)
      loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo MP 改枪ing 3==>", result)
      
      logwarning("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo  MP 改枪Sucess!!! 4")
      if finalPreset then
      end
      resolve(result)
    end
    
    Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(finalPreset, fOnResCallback, nil, nil, bagId)
  end)
end

function ArmedForcePresetLogic.PDoMPAssembleWithEquipGunReq(finalPreset, targetSlotType, bagId)
  return Promise:NewIns(function(resolve, fReject)
    local function fOnResCallback(result, gun)
      loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo MP 改枪ing 3==>", result)
      
      logwarning("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo  MP 改枪Sucess!!! 4")
      if finalPreset then
      end
      resolve(result)
    end
    
    Server.GunsmithServer:CSWeaponAssemblyMPUpdateWeaponAndEquipReq(finalPreset, fOnResCallback, nil, nil, targetSlotType, bagId)
  end)
end

function ArmedForcePresetLogic.UsedWeaponPresetPropInfo(fAssembleGunFinishCallback)
  loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo 改枪开始~")
  local promiseList = {}
  for index, slotType in ipairs({
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight
  }) do
    local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
    if presetData and presetData.weaponData and presetData.weaponData.propInfo then
      loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo 改枪ing 1==>", slotType)
      local slot = Server.InventoryServer:GetSlot(slotType)
      local equipment = slot:GetEquipItem()
      if equipment then
        loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo 改枪ing 2==>", equipment.name)
        local fSetUsedNum = CreateCallBack(Module.ArmedForce.Field.SetMapGid2UsedNum, Module.ArmedForce.Field)
        local fGetUsedNum = CreateCallBack(Module.ArmedForce.Field.GetMapGid2UsedNum, Module.ArmedForce.Field)
        local presetWeaponPropInfo = Module.ComparePrice:GenerateFinalPreset(equipment, presetData.weaponData.propInfo, fSetUsedNum, fGetUsedNum)
        if presetWeaponPropInfo then
          table.insert(promiseList, ArmedForcePresetLogic.PDoAssembleGunReq(presetWeaponPropInfo):Then(function(result)
            loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo 完成回调", slotType, result)
          end))
        end
      end
    end
  end
  if not table.isempty(promiseList) then
    PromiseAll(promiseList):Then(function(res)
      loginfo("[ArmedForcePresetLogic] UsedWeaponPresetPropInfo 改枪PromiseAll成功", res)
      if fAssembleGunFinishCallback then
        fAssembleGunFinishCallback()
      end
    end)
  elseif fAssembleGunFinishCallback then
    fAssembleGunFinishCallback()
  end
end

function ArmedForcePresetLogic.GenerateFinalPreset(gun, presetPropInfo)
  local function fAttachInventoryGID(propInfo)
    if propInfo.InventoryGid and propInfo.InventoryGid ~= 0 then
      propInfo.gid = propInfo.InventoryGid
    else
      local slotGroup = Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL and ESlotGroup.Player or ESlotGroup.MPApply
      local invItems = Server.InventoryServer:GetAllWeaponParts(slotGroup)
      for key, itembase in pairs(invItems) do
        if itembase.id == propInfo.id then
          local usedNum = Module.ArmedForce.Field:GetMapGid2UsedNum(itembase.gid)
          local remainNum = itembase.num - usedNum
          if 0 < remainNum then
            local optNum = math.min(propInfo.num, remainNum)
            if propInfo.InventoryGid == 0 then
              propInfo.InventoryGid = key
              propInfo.gid = key
              propInfo.bSelected = true
            end
            Module.ArmedForce.Field:SetMapGid2UsedNum(key, 1)
            break
          end
        end
      end
    end
    if propInfo.goods then
      propInfo.goods = nil
    end
    for index, child in ipairs(propInfo.components) do
      local gid = WeaponAssemblyTool.Find_Gid_InPropInfo(gun:GetRawPropInfo(), child.prop_data.id, child.slot)
      if 0 < gid then
        child.prop_data.InventoryGid = gid
        child.prop_data.gid = gid
      else
        child.prop_data.InventoryGid = 0
      end
      fAttachInventoryGID(child.prop_data)
    end
  end
  
  if gun and gun.gid > 0 then
    presetPropInfo.InventoryGid = gun.gid
  end
  fAttachInventoryGID(presetPropInfo)
end

function ArmedForcePresetLogic._ApplyBulletProcess(operateList)
  local mapBulletUsed = {}
  for slotType, equipOperateData in pairs(operateList.equip) do
    if slotType == ESlotType.BulletLeft or slotType == ESlotType.BulletRight then
      local weaponSlotType = slotType == ESlotType.BulletLeft and ESlotType.MainWeaponLeft or ESlotType.MainWeaponRight
      local equipWeaponItem = Server.InventoryServer:GetSlot(weaponSlotType):GetEquipItem()
      if equipWeaponItem then
        local finalOperateItemNums = {}
        local allMatchItems = Server.InventoryServer:GetItemsById(equipOperateData.id)
        local needChangeNum = equipOperateData.num
        for _, moveItem in ipairs(allMatchItems) do
          if needChangeNum <= 0 then
            break
          end
          if mapBulletUsed[moveItem.gid] then
            if mapBulletUsed[moveItem.gid] < moveItem.num then
              local optNum = math.min(needChangeNum, moveItem.num - mapBulletUsed[moveItem.gid])
              needChangeNum = needChangeNum - optNum
              loginfo("[ArmedForcePresetLogic] 推荐配装 _ApplyBulletProcess Used", moveItem.name, moveItem.gid, optNum, moveItem.InSlot.SlotType, slotType)
              table.insert(finalOperateItemNums, {item = moveItem, num = optNum})
              mapBulletUsed[moveItem.gid] = mapBulletUsed[moveItem.gid] + optNum
            end
          else
            local optNum = math.min(needChangeNum, moveItem.num)
            needChangeNum = needChangeNum - optNum
            loginfo("[ArmedForcePresetLogic] 推荐配装 _ApplyBulletProcess", moveItem.name, moveItem.gid, optNum, moveItem.InSlot.SlotType, slotType)
            table.insert(finalOperateItemNums, {item = moveItem, num = optNum})
            mapBulletUsed[moveItem.gid] = optNum
          end
        end
        local targetSlot = Server.InventoryServer:GetSlot(slotType)
        ItemOperaTool.DoPlaceItemsByFrontendIgnoresChecks(finalOperateItemNums, targetSlot, false, {bAutoMerge = true})
      end
    end
  end
  local finalOperateItemNums = {}
  for _, carryOperateData in pairs(operateList.carry) do
    local mainType = ItemHelperTool.GetMainTypeById(carryOperateData.id)
    local allMatchItems = Server.InventoryServer:GetItemsById(carryOperateData.id)
    local needChangeNum = carryOperateData.num
    if not table.isempty(allMatchItems) and mainType == EItemType.Bullet then
      for _, moveItem in ipairs(allMatchItems) do
        if needChangeNum <= 0 then
          break
        end
        if mapBulletUsed[moveItem.gid] then
          if mapBulletUsed[moveItem.gid] < moveItem.num then
            local optNum = math.min(needChangeNum, moveItem.num - mapBulletUsed[moveItem.gid])
            needChangeNum = needChangeNum - optNum
            loginfo("[ArmedForcePresetLogic] 推荐配装 CarryOp", moveItem.name, optNum, ESlotType.BagSpaceContainer)
            table.insert(finalOperateItemNums, {item = moveItem, num = optNum})
            mapBulletUsed[moveItem.gid] = mapBulletUsed[moveItem.gid] + optNum
          end
        else
          local optNum = math.min(needChangeNum, moveItem.num)
          needChangeNum = needChangeNum - optNum
          loginfo("[ArmedForcePresetLogic] 推荐配装 CarryOp", moveItem.name, optNum, ESlotType.BagSpaceContainer)
          table.insert(finalOperateItemNums, {item = moveItem, num = optNum})
          mapBulletUsed[moveItem.gid] = optNum
        end
      end
    end
  end
  ItemOperaTool.DoPlaceItemsByFrontendIgnoresChecks(finalOperateItemNums, Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer), false, {bAutoMerge = true})
end

function ArmedForcePresetLogic._GetItems2Transfer()
  local items2Transfer = {}
  local targetContainerTypes = {
    ESlotType.BagSpaceContainer,
    ESlotType.SafeBoxContainer
  }
  for _, targetContainerType in ipairs(targetContainerTypes) do
    local targetContainer = Server.InventoryServer:GetSlot(targetContainerType)
    local insideItems = targetContainer:GetItems()
    for _, item in ipairs(insideItems) do
      table.insert(items2Transfer, item)
    end
  end
  return items2Transfer
end

function ArmedForcePresetLogic.GenOperateList()
  local operateList = {
    unEquip = {},
    equip = {},
    buy = {},
    carry = {},
    buyAndCarry = {},
    buyAndAssembly = {}
  }
  for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
    local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(slotType)
    local playerSlot = Server.InventoryServer:GetSlot(slotType)
    local equipItem_player = playerSlot:GetEquipItem()
    if presetData then
      if ItemHelperTool.IsMainWeaponSlotType(slotType) then
        local socketGUIDMap = {}
        if presetData.weaponData.propInfo then
          local desc = WeaponAssemblyTool.PropInfo_To_Desc(presetData.weaponData.propInfo)
          if presetData.weaponData.propInfo.InventoryGid ~= 0 then
            operateList.equip[slotType] = {
              gid = presetData.weaponData.propInfo.InventoryGid,
              num = 1
            }
          elseif presetData.weaponData.propInfo.goods then
            operateList.buy[slotType] = {
              id = presetData.weaponData.propInfo.id,
              num = 1
            }
          end
          if not table.isempty(presetData.weaponData.goodsList) then
            for index, goods in ipairs(presetData.weaponData.goodsList) do
              local id = goods:GetItemId()
              local mainType = ItemHelperTool.GetMainTypeById(id)
              if mainType == EItemType.Adapter and desc then
                declare_if_nil(socketGUIDMap, id, {})
                local socketGUID = Module.ComparePrice:GetSocketGUID(desc, id, socketGUIDMap[id])
                socketGUIDMap[id][socketGUID] = true
                if socketGUID then
                  table.insert(operateList.buyAndAssembly, {
                    id = id,
                    num = 1,
                    pos_guid = socketGUID,
                    target_gid = presetData.weaponData.propInfo.InventoryGid,
                    target_id = presetData.weaponData.propInfo.id,
                    target_buy_gid = slotType
                  })
                end
              end
            end
          end
        elseif equipItem_player then
          operateList.unEquip[slotType] = {
            gid = equipItem_player.gid,
            num = equipItem_player.num
          }
        end
      else
        local invItemData = presetData.invPresetItems[1]
        if slotType == ESlotType.BulletLeft or slotType == ESlotType.BulletRight then
          if 0 < presetData.invNum then
            local inventoryItem = Server.InventoryServer:GetItemByGid(invItemData.gid, ESlotGroup.Player)
            local id = inventoryItem.id
            operateList.equip[slotType] = {
              id = id,
              num = presetData.invNum
            }
          end
          if 0 < presetData.needBuyNum then
            local item = presetData.goods:GetItem()
            operateList.buy[slotType] = {
              id = item.id,
              num = presetData.needBuyNum
            }
          end
        else
          if equipItem_player and (invItemData and equipItem_player.gid ~= invItemData.gid or presetData.invNum == 0 and presetData.needBuyNum == 0) then
            operateList.unEquip[slotType] = {
              gid = equipItem_player.gid,
              num = equipItem_player.num
            }
          end
          if equipItem_player and invItemData and equipItem_player.gid == invItemData.gid and not ItemHelperTool.IsMainWeaponSlotType(slotType) then
          elseif invItemData then
            operateList.equip[slotType] = {
              gid = invItemData.gid,
              num = invItemData.num
            }
          elseif presetData.goods and 0 < presetData.needBuyNum then
            operateList.buy[slotType] = {
              id = presetData.goods:GetItemId(),
              num = presetData.needBuyNum
            }
          end
        end
      end
    elseif equipItem_player then
      operateList.unEquip[slotType] = {
        gid = equipItem_player.gid,
        num = equipItem_player.num
      }
    end
  end
  return operateList
end

function ArmedForcePresetLogic.ProcessMainWeaponOutfit(fCallback)
  loginfo("[ArmedForcePresetLogic] 1 ProcessMainWeaponOutfit 卸下武器")
  
  local function OnUnEquipWeaponCallback(res)
    if not res or res and res.result == 0 then
      if fCallback then
        fCallback()
      end
    elseif res and res.result ~= 0 then
      Module.ArmedForce.Config.evtApplyOutfitError:Invoke()
      Facade.ProtoManager:ManuelHandleErrCode(res)
    end
  end
  
  local bHasWeapon = false
  for _, slotType in ipairs(ArmedForcePresetLogic.WeaponTypeList) do
    local playerSlot = Server.InventoryServer:GetSlot(slotType)
    local equipItem_player = playerSlot:GetEquipItem()
    if equipItem_player then
      if not ItemOperaTool.DoUnEquipItem(equipItem_player) then
        Module.ArmedForce.Config.evtApplyOutfitError:Invoke()
      end
      bHasWeapon = true
    end
  end
  if bHasWeapon then
    Server.InventoryServer:SyncInventoryChanged(OnUnEquipWeaponCallback)
  else
    OnUnEquipWeaponCallback()
  end
end

function ArmedForcePresetLogic.GenBuyList()
  local buyList = {}
  for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
    local outfitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    local equipItem_outfit = outfitSlot:GetEquipItem()
    if equipItem_outfit then
      if slotType == ESlotType.Medicine then
        local info = Module.ArmedForce.Field:GetMapPos2FitSampleItem(ESlotType.Medicine)
        local needBuyItem = 0
        if info then
          needBuyItem = ItemBase:NewIns(equipItem_outfit.id, info.needBuyNum, -1, false, ESlotGroup.OutFit)
        end
        buyList[ESlotType.Medicine] = needBuyItem
      else
        local playerItem = Server.InventoryServer:GetItemByGid(equipItem_outfit.gid)
        if not playerItem then
          buyList[slotType] = equipItem_outfit
        end
      end
    end
  end
  return buyList
end

function ArmedForcePresetLogic.UnEquipOp(operateList)
  for slotType, unEquipOperateData in pairs(operateList.unEquip) do
    if not operateList.equip[slotType] then
      local item = Server.InventoryServer:GetItemByGid(unEquipOperateData.gid, ESlotGroup.Player)
      if item then
        loginfo("[ArmedForcePresetLogic] 推荐配装 UnEquipOp", item.name, item.gid, slotType)
        ItemOperaTool.DoUnEquipItem(item)
      end
    end
  end
  Server.InventoryServer:SyncInventoryChanged()
end

function ArmedForcePresetLogic.EquipOp(operateList)
  for slotType, equipOperateData in pairs(operateList.equip) do
    if slotType ~= ESlotType.BulletLeft and slotType ~= ESlotType.BulletRight then
      local playerSlot = Server.InventoryServer:GetSlot(slotType)
      local item = Server.InventoryServer:GetItemByGid(equipOperateData.gid, ESlotGroup.Player)
      loginfo("[ArmedForcePresetLogic] 推荐配装 EquipOp", item.name, item.gid, slotType)
      ItemOperaTool.DoEquipItem(item, playerSlot)
    end
  end
end

function ArmedForcePresetLogic.BuyAndEquipOp(operateList)
  local cheapBuyItems = {}
  for slotType, buyOperateData in pairs(operateList.buy) do
    local cheapBuyItem = {
      id = buyOperateData.id,
      num = buyOperateData.num,
      targetSlotType = slotType
    }
    local itemRow = ItemConfigTool.GetItemConfigById(cheapBuyItem.id)
    loginfo("[ArmedForcePresetLogic] 推荐配装 BuyAndEquipOp", itemRow.Name, cheapBuyItem.num, slotType)
    table.insert(cheapBuyItems, cheapBuyItem)
  end
  for _, buyAndAssemblyOperateData in pairs(operateList.buyAndAssembly) do
    local cheapBuyItem = {
      id = buyAndAssemblyOperateData.id,
      num = buyAndAssemblyOperateData.num,
      targetSlotType = ESlotType.MainContainer
    }
    local itemRow = ItemConfigTool.GetItemConfigById(cheapBuyItem.id)
    loginfo("[ArmedForcePresetLogic] 推荐配装 BuyAndEquipOp", itemRow.Name, cheapBuyItem.num, ESlotType.MainContainer)
    table.insert(cheapBuyItems, cheapBuyItem)
  end
  return cheapBuyItems
end

function ArmedForcePresetLogic.BuyOp(cheapBuyItems, fCallback)
  if not table.isempty(cheapBuyItems) then
    LogAnalysisTool.SetPresetPriceFluctuationFlowValueByStr("PresetScene", PresetScene.PresetScene_Recommend)
    Module.ComparePrice:DoCheapBuyBatch(cheapBuyItems, CSCheapBuyScene.CheapBuyScene_PresetRecommend, fCallback)
  elseif fCallback then
    fCallback(true)
  end
end

function ArmedForcePresetLogic.CarryOp(operateList)
  local optItemTable = {}
  local mapItemUsed = {}
  for _, carryOperateData in pairs(operateList.carry) do
    local mainType = ItemHelperTool.GetMainTypeById(carryOperateData.id)
    local allMatchItems = Server.InventoryServer:GetItemsById(carryOperateData.id)
    local needChangeNum = carryOperateData.num
    if not table.isempty(allMatchItems) and mainType ~= EItemType.Bullet then
      for _, moveItem in ipairs(allMatchItems) do
        if needChangeNum <= 0 then
          break
        end
        if mapItemUsed[moveItem.gid] then
          if mapItemUsed[moveItem.gid] < moveItem.num then
            local optNum = math.min(needChangeNum, moveItem.num - mapItemUsed[moveItem.gid])
            needChangeNum = needChangeNum - optNum
            loginfo("[ArmedForcePresetLogic] 推荐配装 CarryOp", moveItem.name, optNum, ESlotType.BagSpaceContainer)
            table.insert(optItemTable, {item = moveItem, num = optNum})
            mapItemUsed[moveItem.gid] = mapItemUsed[moveItem.gid] + optNum
          end
        else
          local optNum = math.min(needChangeNum, moveItem.num)
          needChangeNum = needChangeNum - optNum
          loginfo("[ArmedForcePresetLogic] 推荐配装 CarryOp", moveItem.name, optNum, ESlotType.BagSpaceContainer)
          table.insert(optItemTable, {item = moveItem, num = optNum})
          mapItemUsed[moveItem.gid] = optNum
        end
      end
    end
  end
  ItemOperaTool.DoPlaceItems(optItemTable, Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer), false, {bAutoMerge = true})
  Server.InventoryServer:SyncInventoryChanged()
end

function ArmedForcePresetLogic.BuyAndCarryOp(operateList)
  local cheapBuyItems = {}
  for _, buyAndCarryOperateData in pairs(operateList.buyAndCarry) do
    local cheapBuyItem = {
      id = buyAndCarryOperateData.id,
      num = buyAndCarryOperateData.num,
      targetSlotType = ESlotType.BagSpaceContainer
    }
    local itemRow = ItemConfigTool.GetItemConfigById(cheapBuyItem.id)
    loginfo("[ArmedForcePresetLogic] 推荐配装 BuyAndCarryOp", itemRow.Name, cheapBuyItem.num, ESlotType.BagSpaceContainer)
    table.insert(cheapBuyItems, cheapBuyItem)
  end
  return cheapBuyItems
end

function ArmedForcePresetLogic.GetCanBuyList(shopItemBuyInfoList, remainPlayerCurrency)
  local newShopItemBuyInfoList = {}
  for _, info in pairs(shopItemBuyInfoList) do
    local buyPrice, currencyClientType = Server.ShopServer:GetShopBuyPriceByExchangeId(info.shopItem.exchangeId)
    if not remainPlayerCurrency[currencyClientType] then
      remainPlayerCurrency[currencyClientType] = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
    end
    local totalPrice = buyPrice * info.buyNum
    if totalPrice <= remainPlayerCurrency[currencyClientType] then
      table.insert(newShopItemBuyInfoList, info)
      remainPlayerCurrency[currencyClientType] = remainPlayerCurrency[currencyClientType] - totalPrice
    end
  end
  return newShopItemBuyInfoList, newShopItemBuyInfoList
end

function ArmedForcePresetLogic.BuildFakeItem(item, bIsRdmGid, num)
  num = num or item.num
  local fakeItem = ItemBase:NewIns(item.id, num, item.gid, false, ESlotGroup.OutFit)
  local propInfo = {}
  deepcopy(propInfo, item:GetRawPropInfo())
  propInfo.num = num
  propInfo.gid = bIsRdmGid and GetGid() or item.gid
  fakeItem:SetRawPropInfo(propInfo)
  return fakeItem
end

function ArmedForcePresetLogic.CheckCanPlaceItems(slotType)
  if ItemHelperTool.IsBagSlotType(slotType) then
    local outfitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    local equipedOutfitItem = outfitSlot:GetEquipItem()
    if equipedOutfitItem then
      local slot = Server.InventoryServer:GetSlot(slotType)
      local containerSlotType = slot:GetContainerSlotType()
      local containerSlot = Server.InventoryServer:GetSlot(containerSlotType)
      local allItems = containerSlot:GetItems()
      local fakeSlot = ItemSlot:New(containerSlotType, ESlotGroup.None, equipedOutfitItem.id)
      if allItems and next(allItems) then
        local result, mapItem2ActualPos, unfitItems = ItemOperaTool.TryPlaceItems(allItems, fakeSlot)
        if not result and unfitItems and next(unfitItems) then
          local equipedItem = slot:GetEquipItem()
          if equipedItem then
            table.insert(unfitItems, equipedItem)
          end
          local depositorySlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
          result, mapItem2ActualPos, unfitItems = ItemOperaTool.TryPlaceItems(unfitItems, depositorySlot)
          return result
        end
      end
    end
  end
  return true
end

function ArmedForcePresetLogic.CheckCanPlaceItemsByItem(item, slotType)
  if ItemHelperTool.IsBagSlotType(slotType) then
    local slot = Server.InventoryServer:GetSlot(slotType)
    local containerSlotType = slot:GetContainerSlotType()
    local containerSlot = Server.InventoryServer:GetSlot(containerSlotType)
    local allItems = containerSlot:GetItems()
    local fakeSlot = ItemSlot:New(containerSlotType, ESlotGroup.None, item.id)
    if allItems and next(allItems) then
      local result, mapItem2ActualPos, unfitItems = ItemOperaTool.TryPlaceItems(allItems, fakeSlot)
      if not result and unfitItems and next(unfitItems) then
        local equipedItem = slot:GetEquipItem()
        if equipedItem then
          table.insert(unfitItems, equipedItem)
        end
        local depositorySlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
        result, mapItem2ActualPos, unfitItems = ItemOperaTool.TryPlaceItems(unfitItems, depositorySlot)
        return result
      end
    end
  end
  return true
end

function ArmedForcePresetLogic.TryUnEquipInvaliedItemForArmProcess()
  local heroInfo = ItemConfigTool.GetHeroInfoById(Module.Hero:GetCurShowHeroId())
  if heroInfo then
    for _, slotType in pairs({
      ESlotType.MainWeaponLeft,
      ESlotType.MainWeaponRight
    }) do
      local weaponSlot = Server.InventoryServer:GetSlot(slotType)
      if weaponSlot then
        local weapon = weaponSlot:GetEquipItem()
        if weapon then
          local bFitArm = ArmedForceRecommendationsLogic._CheckSOLMainWeaponFitArm(weapon, heroInfo.ArmedForceId)
          if not bFitArm then
            ItemOperaTool.DoUnEquipItem(weapon)
          end
        end
      end
    end
  else
    logerror("ArmedForcePresetLogic.TryUnEquipInvaliedItemForArmProcess heroinfo is nil", Module.Hero:GetCurShowHeroId())
  end
end

function ArmedForcePresetLogic.TryUpdateOutfitProcess()
  if Server.ArmedForceServer:GetCurSlotGroupId() == ESlotGroup.OutFit then
    local armId = Server.ArmedForceServer:GetCurUsedArmedForceId()
    local planLevel = ArmedForceApplyLogic:GetLastPlan()
    ArmedForcePresetLogic.FreshMapPos2FitPresetData(armId, planLevel)
    ArmedForcePresetLogic.PresetMapPos2FitSampleItem()
  end
end

function ArmedForcePresetLogic.CheckIsOutFittingProcess()
  local curView = Facade.UIManager:GetCurrentStackUI()
  if curView and curView.UINavID == UIName2ID.AssemblyMainPanel and Server.ArmedForceServer:GetCurSlotGroupId() == ESlotGroup.OutFit then
    return true
  end
  if curView and curView.UINavID == UIName2ID.AssemblyHDMainPanel and IsHD() and Server.ArmedForceServer:GetCurSlotGroupId() == ESlotGroup.OutFit then
    return true
  end
  return false
end

function ArmedForcePresetLogic.SendAnalysisData(analysisType, param)
  if analysisType then
    if analysisType == Module.ArmedForce.Config.EAnalysisType.View then
      if param then
        LogAnalysisTool.ResetPlayerOutFitLogData()
        LogAnalysisTool.SetPlayerOutFitOutfitID(param.OutfitID)
        LogAnalysisTool.DoSendPlayerOutFitViewFlowLog()
      end
    elseif analysisType == Module.ArmedForce.Config.EAnalysisType.Apply then
      if param then
        LogAnalysisTool.ResetPlayerOutFitLogData()
        LogAnalysisTool.SetPlayerOutFitOutfitID(param.OutfitID)
        LogAnalysisTool.SetPlayerOutFitIsNotModify(param.IsNotModify)
        LogAnalysisTool.DoSendPlayerOutFitApplyFlowLog()
      end
    elseif analysisType == Module.ArmedForce.Config.EAnalysisType.Modify then
      if LogAnalysisTool.GetPlayerOutFitOutfitID() ~= 0 and LogAnalysisTool.GetPlayerOutFitIsNotModify() ~= 0 then
        local bDiff, mapSlotType2Diff = ArmedForcePresetLogic.GetCurEquipDiffPreset()
        local bDiffCarry = LogAnalysisTool.GetPlayerOutFitIsModifiedMedicine() ~= 0 or LogAnalysisTool.GetPlayerOutFitIsModifiedMedicine() ~= 0
        LogAnalysisTool.SetPlayerOutFitIsNotModify((bDiff or bDiffCarry) and 0 or 1)
        for slotType, diff in pairs(mapSlotType2Diff) do
          LogAnalysisTool.SetPlayerOutFitModified(slotType, diff and 1 or 0)
        end
      end
      LogAnalysisTool.DoSendPlayerOutFitModifyAGameFlowLog()
    end
  else
    logerror("ArmedForcePresetLogic.SendAnalysisData LogAnalysisTool Data is nil!")
  end
end

ArmedForcePresetLogic.EAnalysisSlotType = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Helmet,
  ESlotType.BreastPlate,
  ESlotType.Bag,
  ESlotType.ChestHanging
}

function ArmedForcePresetLogic.GetCurEquipDiffPreset()
  local armId = Server.ArmedForceServer:GetCurUsedArmedForceId()
  local planLevel = ArmedForceApplyLogic:GetLastPlan()
  local mapSlotType2Diff = {}
  local bModify = false
  for _, slotType in pairs(ArmedForcePresetLogic.EAnalysisSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) and ItemHelperTool.IsEquipmentSlotType(slotType) then
      local fitSampleItem, bNeedBuy = ArmedForceRecommendationsLogic.TryGetFitSampleItemProcess(armId, slotType, planLevel, false)
      local EquipSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
      local EquipItem = EquipSlot:GetEquipItem()
      local bDiff = not ItemBaseTool.CompareItem(EquipItem, fitSampleItem)
      if not bModify and bDiff then
        bModify = true
      end
      mapSlotType2Diff[slotType] = bDiff
    else
    end
  end
  return bModify, mapSlotType2Diff
end

function ArmedForcePresetLogic.ResetAnalysisData()
  LogAnalysisTool.ResetPlayerOutFitLogData()
end

function ArmedForcePresetLogic.GenCurOperationOutfit(outfitID)
  local curOperationOutfit = {}
  curOperationOutfit.items = {}
  if 0 < outfitID then
    Module.ArmedForce.Field:ClearMapGid2UsedNum()
    for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
      local propInfo = ArmedForcePresetLogic.TryGetSystemOutfitPropInfo_Equip(outfitID, slotType)
      local equipPosition = {
        position = slotType,
        load_props = {}
      }
      if propInfo then
        table.insert(equipPosition.load_props, propInfo)
      end
      table.insert(curOperationOutfit.items, equipPosition)
    end
    ArmedForcePresetLogic.TryGetSystemOutfitPropInfo_Container(outfitID, curOperationOutfit.items)
  elseif outfitID == 0 then
    local LoadLastEquipment = Server.PresetServer:GetSOLArmedForceLoadLastEquipment()
    deepcopy(curOperationOutfit.items, LoadLastEquipment)
    ArmedForcePresetLogic.TrySetOutfitPropInfoGid_Container(curOperationOutfit)
  elseif outfitID < 0 then
    local index = -outfitID - 1
    local customOutfit = Server.PresetServer:GetSOLArmedForceOutfit(index)
    deepcopy(curOperationOutfit.items, customOutfit.items)
    ArmedForcePresetLogic.TrySetOutfitPropInfoGid_Container(curOperationOutfit)
  end
  return curOperationOutfit
end

function ArmedForcePresetLogic.UsedCurOperationOutfit(curOperationOutfit, bRefreshPresetData)
  bRefreshPresetData = setdefault(bRefreshPresetData, true)
  ArmedForceDataLogic.GenInvPresetItemDataMap()
  Module.ArmedForce.Field:ClearMapPos2FitPresetData()
  Module.ArmedForce:ClearQuickOperationDataInfo()
  if not curOperationOutfit then
    return
  end
  Module.ArmedForce.Field:ClearMapGid2UsedNum()
  for _, slotType in ipairs(ArmedForcePresetLogic.OutfitTypeList) do
    local outFitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    outFitSlot:ResetSlot()
  end
  for _, slotType in ipairs(ArmedForcePresetLogic.ContainerTypeList) do
    local outFitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
    outFitSlot:ResetSlot()
    local containerType = outFitSlot:GetContainerType()
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == containerType
    end)
    if slotType == ESlotType.Pocket then
      outFitSlot:InitPocketContainer()
    elseif slotType == ESlotType.SafeBoxContainer then
      local playerEquipContainerSlot = Server.InventoryServer:GetSlot(containerType)
      local equipment = playerEquipContainerSlot:GetEquipItem()
      if equipment then
        outFitSlot:InitContainerByEquipmentId(equipment.id)
      end
    elseif equipPosition then
      do
        local propinfo = equipPosition.load_props[1]
        if propinfo then
          local equipId = propinfo.id
          outFitSlot:InitContainerByEquipmentId(equipId)
        end
      end
    end
  end
  local items = curOperationOutfit.items
  for _, equipPosition in ipairs(items) do
    ArmedForcePresetLogic.TryUsedOutfitByEquipPosition(equipPosition)
  end
  if bRefreshPresetData then
    ArmedForcePresetLogic.PresetMapPos2FitPresetData()
  end
end

function ArmedForcePresetLogic.ApplyMapPos2FitPresetDataItem()
  local operateList = ArmedForcePresetLogic.GenOperateList()
  
  local function fFinishCallBack()
    loginfo("[ArmedForcePresetLogic] 5 ApplyMapPos2FitPresetDataItem 结束回包 执行携带和子弹的处理")
    ArmedForcePresetLogic._ApplyBulletProcess(operateList)
    ArmedForcePresetLogic.CarryOp(operateList)
    Server.InventoryServer:ClearSlotGroup(ESlotGroup.OutFit)
    Module.ArmedForce.Field:ClearMapPos2FitSampleItem()
    Module.ArmedForce.Config.evtApplyOutfitFinished:Invoke()
    loginfo("[ArmedForcePresetLogic] 6 ApplyMapPos2FitPresetDataItem 结束!!!")
  end
  
  local function fFinally(bSuccess)
    if bSuccess == false then
      Module.ArmedForce.Config.evtApplyOutfitError:Invoke()
    end
    LogAnalysisTool.DoSendPresetPriceFluctuationFlowLog()
    ArmedForcePresetLogic.UsedWeaponPresetPropInfo(fFinishCallBack)
  end
  
  local function fBuyOperateCallback(res)
    loginfo("[ArmedForcePresetLogic] 3 ApplyMapPos2FitPresetDataItem 装备回包", res and res.result)
    if not res or res and res.result == 0 then
      local equipGoodsList = ArmedForcePresetLogic.BuyAndEquipOp(operateList)
      loginfo("[ArmedForcePresetLogic] ApplyMapPos2FitPresetDataItem 无物资转移")
      local carryGoodsList = ArmedForcePresetLogic.BuyAndCarryOp(operateList)
      table.append(equipGoodsList, carryGoodsList)
      ArmedForcePresetLogic.BuyOp(equipGoodsList, fFinally)
    elseif res and res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      Module.ArmedForce.Config.evtApplyOutfitError:Invoke()
    end
  end
  
  local function fEquipOperateCallback()
    loginfo("[ArmedForcePresetLogic] 2 ApplyMapPos2FitPresetDataItem 卸下武器回包", table.nums(operateList.equip))
    local bEquip = false
    for slotType, equipOperateData in pairs(operateList.equip) do
      if slotType ~= ESlotType.BulletLeft and slotType ~= ESlotType.BulletRight then
        bEquip = true
      end
    end
    loginfo("[ArmedForcePresetLogic] ApplyMapPos2FitPresetDataItem 是否需要Equip", bEquip)
    ArmedForcePresetLogic.UnEquipOp(operateList)
    if bEquip then
      ArmedForcePresetLogic.EquipOp(operateList)
      Server.InventoryServer:SyncInventoryChanged(fBuyOperateCallback)
    else
      fBuyOperateCallback()
    end
  end
  
  ArmedForcePresetLogic.ProcessMainWeaponOutfit(fEquipOperateCallback)
end

function ArmedForcePresetLogic.TryUsedOutfitByEquipPosition(equipPosition)
  local slotType = equipPosition.position
  if table.contains(ArmedForcePresetLogic.OutfitTypeList, slotType) then
    local fitPresetData
    local propInfo = equipPosition.load_props[1]
    if propInfo then
      fitPresetData = ArmedForceRecommendationsLogic.TryGetFitPresetDataProcessByPropInfo(propInfo, slotType)
    end
    Module.ArmedForce.Field:SetMapPos2FitPresetData(slotType, fitPresetData)
    if ItemHelperTool.IsMainWeaponSlotType(slotType) and fitPresetData and fitPresetData.weaponData and fitPresetData.weaponData.propInfo then
      ArmedForceRecommendationsLogic.UnloadWeaponBullets(fitPresetData.weaponData.propInfo)
      ArmedForceRecommendationsLogic.FillWeaponBullets(fitPresetData.weaponData.propInfo)
    end
  elseif table.contains(ArmedForcePresetLogic.ContainerTypeList, slotType) then
    local fitPresetDatas = {}
    for _, propInfo in ipairs(equipPosition.load_props) do
      local id = propInfo.id
      local gid = propInfo.gid
      local itemMainType = ItemHelperTool.GetMainTypeById(id)
      local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(id)
      if not quickOperationDataInfo then
        local quickOperationDataStructClass
        if itemMainType == EItemType.Medicine then
          quickOperationDataStructClass = QuickOperationDataMedicineStruct
        elseif itemMainType == EItemType.Bullet then
          quickOperationDataStructClass = QuickOperationDataBulletStruct
        end
        quickOperationDataInfo = quickOperationDataStructClass:NewIns(id)
        Module.ArmedForce.Field:SetQuickOperationDataInfo(quickOperationDataInfo)
      end
      local operateItem = {
        id = propInfo.id,
        gid = gid,
        num = propInfo.num
      }
      local bTransaction = Server.AuctionServer:CheckIsInSaleList(id)
      if bTransaction then
        QuickOperationLogic.CalculateOperateNum(quickOperationDataInfo, operateItem, operateItem.num)
        local quickOperationItemData = quickOperationDataInfo:GetItemDataByGid(gid)
        if quickOperationItemData then
          local buyNum = quickOperationItemData.buyNum
          local bNeedBuy = 0 < buyNum
          local bChanged = propInfo.bNeedBuy ~= bNeedBuy
          if bChanged then
            propInfo.bNeedBuy = bNeedBuy
          end
        end
      end
    end
  end
end

function ArmedForcePresetLogic.TryGetSystemOutfitPropInfo_Equip(outfitID, slotType)
  local propInfo = ArmedForceRecommendationsLogic.TryGetSystemOutfitPropInfo_Equip(outfitID, slotType)
  return propInfo
end

function ArmedForcePresetLogic.TryGetSystemOutfitPropInfo_Container(outfitID, equipPositions)
  ArmedForceRecommendationsLogic.TryGetSystemOutfitPropInfo_Container(outfitID, equipPositions)
end

function ArmedForcePresetLogic.TrySetOutfitPropInfoGid_Container(curOperationOutfit)
  local function fSetItemGid(slotType)
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == slotType
    end)
    if equipPosition then
      for _, propInfo in ipairs(equipPosition.load_props) do
        propInfo.gid = GetGid()
        local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
        if itemMainType == EItemType.Medicine then
          local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(propInfo.id)
          propInfo.health = ItemHealthInfo.Durability
          propInfo.health_max = ItemHealthInfo.Durability
        end
      end
    end
  end
  
  for _, slotType in ipairs(ArmedForcePresetLogic.ContainerTypeList) do
    fSetItemGid(slotType)
  end
end

function ArmedForcePresetLogic.UpdateOutfitEquipPosition(inEquipPosition, bRefreshPresetData)
  bRefreshPresetData = setdefault(bRefreshPresetData, true)
  local redistributeIdMap = {}
  local slotType = inEquipPosition.position
  local outFitSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.OutFit)
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  if curOperationOutfit and curOperationOutfit.items then
    for index, equipPosition in ipairs(curOperationOutfit.items) do
      if slotType == equipPosition.position then
        curOperationOutfit.items[index] = inEquipPosition
        break
      end
    end
  end
  if outFitSlot:IsEquipChestAndBagSlot() then
    local containerSlotType = outFitSlot:GetContainerSlotType()
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == containerSlotType
    end)
    if equipPosition then
      do
        local outFitContainerSlot = Server.InventoryServer:GetSlot(containerSlotType, ESlotGroup.OutFit)
        outFitContainerSlot:ResetSlot()
        if containerSlotType == ESlotType.Pocket then
          outFitContainerSlot:InitPocketContainer()
        elseif containerSlotType == ESlotType.SafeBoxContainer then
          local playerEquipContainerSlot = Server.InventoryServer:GetSlot(slotType)
          local equipment = playerEquipContainerSlot:GetEquipItem()
          if equipment then
            outFitContainerSlot:InitContainerByEquipmentId(equipment.id)
          end
        elseif inEquipPosition then
          local propinfo = inEquipPosition.load_props[1]
          if propinfo then
            local equipId = propinfo.id
            outFitContainerSlot:InitContainerByEquipmentId(equipId)
          end
        end
        equipPosition.load_props = {}
      end
    end
  end
  ArmedForcePresetLogic.UsedCurOperationOutfit(curOperationOutfit, bRefreshPresetData)
end

function ArmedForcePresetLogic.RedistributeQuickOperationDataInfo(ids)
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  for index, id in ipairs(ids) do
    local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(id)
    local depositoryTotalNum = quickOperationDataInfo:GetDepositoryNum()
    local buyNum = quickOperationDataInfo:GetBuyNum()
    if 0 < depositoryTotalNum and 0 < buyNum then
      local redistributeNum = math.min(depositoryTotalNum, buyNum)
      local allItemDatas = quickOperationDataInfo:GetAllItemDatas()
      for gid, quickOperationItemData in pairs(allItemDatas) do
        local itemDataBuyNum = quickOperationItemData.buyNum
        local itemDataMoveNum = quickOperationItemData.moveNum
        local itemDataNeedNum = itemDataBuyNum + itemDataMoveNum
        if 0 < redistributeNum and 0 < itemDataBuyNum then
          local operateItem = {
            id = quickOperationItemData.id,
            gid = quickOperationItemData.gid
          }
          QuickOperationLogic.CalculateOperateNum(quickOperationDataInfo, operateItem, -itemDataNeedNum)
          QuickOperationLogic.CalculateOperateNum(quickOperationDataInfo, operateItem, itemDataNeedNum)
          local newQuickOperationItemData = quickOperationDataInfo:GetItemDataByGid(gid)
          if newQuickOperationItemData then
            local outfitItem = Server.InventoryServer:GetItemByGid(gid, ESlotGroup.OutFit)
            if outfitItem then
              local slotType = outfitItem.InSlot.SlotType
              local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(slotType)
              if equipPosition and not table.isempty(equipPosition.load_props) then
                local propInfo = table.find(equipPosition.load_props, function(v, k)
                  return v.gid == gid
                end)
                if propInfo then
                  local newBuyNum = newQuickOperationItemData.buyNum
                  local bNeedBuy = 0 < newBuyNum
                  local bChanged = propInfo.bNeedBuy ~= bNeedBuy
                  if bChanged then
                    propInfo.bNeedBuy = bNeedBuy
                    outfitItem.bNeedBuy = bNeedBuy
                  end
                end
              end
            end
          end
          local itemDataRedistributeNum = math.min(itemDataBuyNum, redistributeNum)
          redistributeNum = redistributeNum - itemDataRedistributeNum
        end
      end
    end
  end
  for _, outfitSlotType in ipairs(ArmedForcePresetLogic.ContainerTypeList) do
    Module.ArmedForce.Config.evtPresetFitSampleItem:Invoke(outfitSlotType)
  end
end

function ArmedForcePresetLogic.GetCurOutfitEquipPositionBySlotType(slotType)
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  if curOperationOutfit and curOperationOutfit.items then
    local equipPosition = table.find(curOperationOutfit.items, function(v, k)
      return v.position == slotType
    end)
    return equipPosition
  end
end

function ArmedForcePresetLogic.SaveCustomOutfitReq(index)
  local curOperationOutfit = Module.ArmedForce.Field:GetCurOperationOutfit()
  local posItems = {}
  for _, equipPosition in ipairs(curOperationOutfit.items) do
    local pos = equipPosition.position
    local loadProps = equipPosition.load_props
    local customOutfitPositionItems = {
      pos = pos,
      items = {}
    }
    for _, propInfo in ipairs(loadProps) do
      local customOutfitItem = {
        prop_id = propInfo.id,
        num = propInfo.num,
        loc = propInfo.loc
      }
      if table.contains(ArmedForcePresetLogic.WeaponTypeList, pos) then
        customOutfitItem.weapon_design_slot_index = 0
        local recPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(propInfo.id))
        if WeaponHelperTool.CompareWeaponPropInfo(recPropInfo, propInfo) then
          customOutfitItem.weapon_design_slot_index = -1
        else
          local solutionData = Server.GunsmithServer:GetDataStore():GetSolutionDataItems(ESlotGroup.Player, propInfo.id)
          if solutionData then
            for _, value in pairs(solutionData) do
              local name, presetPropInfo, data_index = value:GetData()
              if WeaponHelperTool.CompareWeaponPropInfo(presetPropInfo, propInfo) then
                customOutfitItem.weapon_design_slot_index = data_index
                break
              end
            end
          end
        end
      end
      table.insert(customOutfitPositionItems.items, customOutfitItem)
    end
    table.insert(posItems, customOutfitPositionItems)
  end
  Server.PresetServer:UpdateOutfit(index, posItems)
end

function ArmedForcePresetLogic.OpenSaveSchemeWindow()
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblySaveSchemeWindow, nil, self)
end

return ArmedForcePresetLogic
