-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceApplyLogic
-- Debug source: @ArmedForceApplyLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceApplyLogic.lua
-- Native chunk: module_bytecode/000183_ArmedForceApplyLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceApplyLogic = {}
local ArmedForceRecommendationsLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsLogic")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ArmedForceBatchLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceBatchLogic")
local AssembleGunData = require("DFM.Business.DataStruct.WeaponAssemblyStruct.AssembleGunData")
local HeroSvr = Server.HeroServer
local ArmedForceSvr = Server.ArmedForceServer
local freshSlotList = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Medicine,
  ESlotType.Helmet,
  ESlotType.BreastPlate,
  ESlotType.ChestHanging,
  ESlotType.Bag
}

function ArmedForceApplyLogic.FreshEquipmentsByArmAndPlanProcess(armId, planLevel, ignoreEmptySlot)
  Module.ArmedForce.Field:ClearNeedBuyItems()
  loginfo("[ ArmedForce ]-------------#########################################################智能推荐配装#########兵种:", armId, "#########风格:", planLevel)
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsEquipmentSlotType(slotType) and table.contains(freshSlotList, slotType) then
      ArmedForceApplyLogic.TryUseFitSampleItemProcess(armId, slotType, planLevel, ignoreEmptySlot)
    end
  end
end

function ArmedForceApplyLogic.TryUseFitSampleItemProcess(armId, slotType, planLevel, ignoreEmptySlot)
  local fitSampleItem, bNeedBuy = ArmedForceRecommendationsLogic.TryGetFitSampleItemProcess(armId, slotType, planLevel)
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(slotType, targetGroup)
  local curSlotEquipedItem = targetSlot:GetEquipItem()
  local planKey = string.format("%s_%s_%s", tostring(armId), tostring(slotType), tostring(planLevel))
  local durabilityPer = 1
  local dynamicGuidePrice = fitSampleItem and Server.ShopServer:GetShopStackDynamicGuidePriceByItem(fitSampleItem, durabilityPer) or 0
  if curSlotEquipedItem then
    if fitSampleItem then
      if ItemHelperTool.IsStackSlotType(slotType) and 1 < fitSampleItem.num then
        if ItemBaseTool.CompareItem(curSlotEquipedItem, fitSampleItem) and curSlotEquipedItem.gid == fitSampleItem.gid and curSlotEquipedItem.num == fitSampleItem.num then
          loginfo("[ ArmedForce ]-------------------Batch槽位:", slotType, "装备Name:", curSlotEquipedItem.name, "装备gid:", curSlotEquipedItem.gid, "装备id:", curSlotEquipedItem.id, "装备num:", fitSampleItem.num, "【来源:槽位原装备】, planKey", planKey, "价值:", dynamicGuidePrice)
        elseif not bNeedBuy then
          ItemOperaTool.DoPlaceItem(fitSampleItem, targetSlot)
          loginfo("[ ArmedForce ]-------------------Batch槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:仓库已替换】, planKey", planKey, "价值:", dynamicGuidePrice)
        else
          local fitSampleItem, bNeedBatchBuy, finalNeedNum = ArmedForceBatchLogic.DoBatchItem(slotType, fitSampleItem)
          local invNum = finalNeedNum - fitSampleItem.num
          if 0 < invNum then
            loginfo("[ ArmedForce ]-------------------Batch槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", invNum, "【来源:仓库挪动合并】, planKey", planKey, "价值:", dynamicGuidePrice)
          end
          if bNeedBatchBuy then
            ArmedForceApplyLogic.AddToMapPos2NeedBuyItem(slotType, fitSampleItem)
            loginfo("[ ArmedForce ]-------------------Batch槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:商店待购买】, planKey", planKey, "价值:", dynamicGuidePrice)
          end
        end
      elseif ItemBaseTool.CompareItem(curSlotEquipedItem, fitSampleItem) and curSlotEquipedItem.gid == fitSampleItem.gid then
        loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", curSlotEquipedItem.name, "装备gid:", curSlotEquipedItem.gid, "装备id:", curSlotEquipedItem.id, "装备num:", fitSampleItem.num, "【来源:槽位原装备】, planKey", planKey, "价值:", dynamicGuidePrice)
      elseif bNeedBuy then
        ArmedForceApplyLogic.AddToMapPos2NeedBuyItem(slotType, fitSampleItem)
        ItemOperaTool.DoUnEquipItem(curSlotEquipedItem)
        loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:商店待购买并替换原有装备道具】, planKey", planKey, "价值:", dynamicGuidePrice)
      else
        ItemOperaTool.DoPlaceItem(fitSampleItem, targetSlot)
        loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:仓库已替换原有装备道具】, planKey", planKey, "价值:", dynamicGuidePrice)
      end
    else
      local defaultChestHangingId = Server.ArmedForceServer:GetDefaultChestHangingId()
      if curSlotEquipedItem.InSlot.SlotType == ESlotType.ChestHanging and curSlotEquipedItem.id == defaultChestHangingId then
        loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", curSlotEquipedItem.name, "装备gid:", curSlotEquipedItem.gid, "装备id:", curSlotEquipedItem.id, "【来源:无符合筛选条件道具, 使用默认装备道具】, planKey", planKey)
      else
        ItemOperaTool.DoUnEquipItem(curSlotEquipedItem)
        loginfo("[ ArmedForce ]-------------------槽位: ", slotType, " 空 【来源:无符合筛选条件道具, 卸掉原有装备道具】, planKey", planKey)
      end
    end
  elseif not ignoreEmptySlot then
    if fitSampleItem then
      if ItemHelperTool.IsStackSlotType(slotType) and 1 < fitSampleItem.num then
        if not bNeedBuy then
          ItemOperaTool.DoPlaceItem(fitSampleItem, targetSlot)
          loginfo("[ ArmedForce ]-------------------Batch槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:仓库已替换】, planKey", planKey, "价值:", dynamicGuidePrice)
        else
          local fitSampleItem, bNeedBatchBuy, finalNeedNum = ArmedForceBatchLogic.DoBatchItem(slotType, fitSampleItem)
          local invNum = finalNeedNum - fitSampleItem.num
          if 0 < invNum then
            loginfo("[ ArmedForce ]-------------------Batch槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", invNum, "【来源:仓库挪动合并】, planKey", planKey, "价值:", dynamicGuidePrice)
          end
          if bNeedBatchBuy then
            ArmedForceApplyLogic.AddToMapPos2NeedBuyItem(slotType, fitSampleItem)
            loginfo("[ ArmedForce ]-------------------Batch槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:商店待购买】, planKey", planKey, "价值:", dynamicGuidePrice)
          end
        end
      elseif bNeedBuy then
        ArmedForceApplyLogic.AddToMapPos2NeedBuyItem(slotType, fitSampleItem)
        loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:商店待购买，原槽位为空】, planKey", planKey, "价值:", dynamicGuidePrice)
      else
        ItemOperaTool.DoPlaceItem(fitSampleItem, targetSlot)
        loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "装备num:", fitSampleItem.num, "【来源:仓库已替换，原槽位为空】, planKey", planKey, "价值:", dynamicGuidePrice)
      end
    else
      logwarning("[ ArmedForce ]-------------------槽位: ", slotType, " 空 【来源:无符合筛选条件道具】, planKey", planKey)
    end
  end
end

function ArmedForceApplyLogic.AddToMapPos2NeedBuyItem(slotType, needBuyItem)
  Module.ArmedForce.Field:SetNeedBuyItem(slotType, needBuyItem)
end

function ArmedForceApplyLogic.ClearMapPos2NeedBuyItem()
  Module.ArmedForce.Field:ClearNeedBuyItems()
end

function ArmedForceApplyLogic.GetLastPlan()
end

function ArmedForceApplyLogic.GetCurrentSampleItemBySlotType(slotType)
end

function ArmedForceApplyLogic.CheckWeaponFitCurArmProcess(curCheckItem)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local armId = Server.ArmedForceServer:GetCurUsedArmedForceId()
  if armedForceMode == EArmedForceMode.MP then
    local weaponFeature = curCheckItem:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsMeleeWeapon() then
      return true
    else
      local fitArmIdList = Server.InventoryServer:GetMPFitArmIdListByItemId(curCheckItem.id)
      if table.contains(fitArmIdList, armId) then
        return true
      else
        return false
      end
    end
  else
    return ArmedForceRecommendationsLogic._CheckSOLMainWeaponFitArm(curCheckItem, armId)
  end
end

function ArmedForceApplyLogic.ApplyAndBuyItemProcess(fOnApplyCallbackIns)
  local assemblyItem, assemblySlotType
  local shopItemBuyInfoList = {}
  local canBuyItemList = ArmedForceApplyLogic.GetCanBuyItemList()
  if canBuyItemList then
    local count = table.nums(canBuyItemList)
    for _, fitSampleItemInfo in pairs(canBuyItemList) do
      local fitSampleItem = fitSampleItemInfo.fitSampleItem
      local slotType = fitSampleItemInfo.slotType
      local findShopItem = Server.ShopServer:TryGetShopItemByItem(fitSampleItem)
      if findShopItem then
        loginfo("[ ArmedForce ]-------------购买清单开始结算[商店] :", findShopItem.item.name, findShopItem.item)
        local shopItemBuyInfo = {
          shopItem = findShopItem,
          buyNum = fitSampleItem.num,
          targetSlotType = slotType
        }
        table.insert(shopItemBuyInfoList, shopItemBuyInfo)
      elseif ItemHelperTool.IsMainWeaponSlotType(slotType) then
        logwarning("[ ArmedForce ]-------------购买清单开始结算[改枪台] :", fitSampleItem.name, fitSampleItem)
        assemblyItem = fitSampleItem
        assemblySlotType = slotType
      else
        logwarning("[ ArmedForce ]-------------无法结算, 此商品不存在，且因为不是武器而无法组装定制购买 :", fitSampleItem.name, fitSampleItem)
      end
    end
  end
  if assemblyItem and assemblySlotType then
    local fCallbackIns = SafeCallBack(ArmedForceApplyLogic._OnAssemblyWeaponShopFinished, nil, shopItemBuyInfoList, fOnApplyCallbackIns)
    Module.Shop:DoAssemblyWeaponProp(assemblyItem, assemblySlotType, fCallbackIns)
  else
    ArmedForceApplyLogic._HandleNormalMultiShop(shopItemBuyInfoList, fOnApplyCallbackIns)
  end
end

function ArmedForceApplyLogic._OnAssemblyWeaponShopFinished(shopItemBuyInfoList, fOnApplyCallbackIns, assemblyPropMsg)
  ArmedForceApplyLogic._HandleNormalMultiShop(shopItemBuyInfoList, fOnApplyCallbackIns)
end

function ArmedForceApplyLogic._HandleNormalMultiShop(shopItemBuyInfoList, fOnApplyCallbackIns)
  local function fOnApplyAndBuyFinished(multiPropMsg)
    if multiPropMsg and multiPropMsg.bSuccess then
      logwarning("[ ArmedForce ]-------------------APPLY_BUY_SUCCESS")
      
      ArmedForceApplyLogic.ClearMapPos2NeedBuyItem()
    end
    if fOnApplyCallbackIns then
      fOnApplyCallbackIns(multiPropMsg)
      fOnApplyCallbackIns = nil
    end
  end
  
  if shopItemBuyInfoList and 0 < #shopItemBuyInfoList then
    local entranceType = LogAnalysisTool.EMallExtranceType.Equipment
    Module.Shop:DoShopMultiProp(shopItemBuyInfoList, fOnApplyAndBuyFinished, entranceType)
  else
    local fakeMultiPropMsg = {bSuccess = true}
    if fOnApplyAndBuyFinished then
      fOnApplyAndBuyFinished(fakeMultiPropMsg)
      fOnApplyAndBuyFinished = nil
    end
  end
end

function ArmedForceApplyLogic.GetNeedBuyCostCurrencyList()
  local curPriceValues = {}
  local mapPos2NeedBuyItem = Module.ArmedForce.Field:GetMapPos2NeedBuyItem()
  for slotType, fitSampleItem in pairs(mapPos2NeedBuyItem) do
    local findShopItem = Server.ShopServer:TryGetShopItemByItem(fitSampleItem)
    if findShopItem or Server.ShopServer:CheckItemBuyable(fitSampleItem) then
      local buyPrice, currencyClientType = Server.ShopServer:GetShopBuyPriceByItem(fitSampleItem)
      local totalPrice = buyPrice * fitSampleItem.num
      if not curPriceValues[currencyClientType] then
        curPriceValues[currencyClientType] = totalPrice
      else
        curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
      end
    end
  end
  return curPriceValues
end

function ArmedForceApplyLogic.GetCanBuyItemList()
  local mapPos2NeedBuyItem = Module.ArmedForce.Field:GetMapPos2NeedBuyItem()
  if table.nums(mapPos2NeedBuyItem) == 0 then
    return {}
  end
  local remainPlayerCurrency = {}
  local canBuyItemList = {}
  for _, slotType in pairs(freshSlotList) do
    local fitSampleItem = mapPos2NeedBuyItem[slotType]
    if fitSampleItem then
      local findShopItem = Server.ShopServer:TryGetShopItemByItem(fitSampleItem)
      if findShopItem or Server.ShopServer:CheckItemBuyable(fitSampleItem) then
        local buyPrice, currencyClientType = Server.ShopServer:GetShopBuyPriceByItem(fitSampleItem)
        if not remainPlayerCurrency[currencyClientType] then
          remainPlayerCurrency[currencyClientType] = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
        end
        local totalPrice = buyPrice * fitSampleItem.num
        if totalPrice <= remainPlayerCurrency[currencyClientType] then
          table.insert(canBuyItemList, {fitSampleItem = fitSampleItem, slotType = slotType})
          remainPlayerCurrency[currencyClientType] = remainPlayerCurrency[currencyClientType] - totalPrice
        end
      end
    end
  end
  return canBuyItemList
end

function ArmedForceApplyLogic.GetCanPayCurrencyList()
  local canPayCurrencyList = {}
  local canBuyItemList = ArmedForceApplyLogic.GetCanBuyItemList()
  if #canBuyItemList == 0 then
    return nil
  end
  for _, fitSampleItemInfo in pairs(canBuyItemList) do
    local fitSampleItem = fitSampleItemInfo.fitSampleItem
    local findShopItem = Server.ShopServer:TryGetShopItemByItem(fitSampleItem)
    if findShopItem or Server.ShopServer:CheckItemBuyable(fitSampleItem) then
      local buyPrice, currencyClientType = Server.ShopServer:GetShopBuyPriceByItem(fitSampleItem)
      local totalPrice = buyPrice * fitSampleItemInfo.fitSampleItem.num
      if not canPayCurrencyList[currencyClientType] then
        canPayCurrencyList[currencyClientType] = 0
      end
      canPayCurrencyList[currencyClientType] = canPayCurrencyList[currencyClientType] + totalPrice
    end
  end
  return canPayCurrencyList
end

return ArmedForceApplyLogic
