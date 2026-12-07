-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Rental.RentalDataLogic
-- Debug source: @RentalDataLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/Rental/RentalDataLogic.lua
-- Native chunk: module_bytecode/000204_RentalDataLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
local Promise = require("DFM.Business.DataStruct.Common.Base.Promise")
local UAmmoDataManager = import("AmmoDataManager")
local ammoMgr = UAmmoDataManager.Get()
local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local RentalDataLogic = {}
RentalDataLogic.EquipmentTypeList = {
  ESlotType.Helmet,
  ESlotType.BreastPlate,
  ESlotType.ChestHanging,
  ESlotType.Bag,
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol
}
RentalDataLogic.ContainerTypeList = {
  ESlotType.Pocket,
  ESlotType.ChestHangingContainer,
  ESlotType.BagContainer
}
RentalDataLogic.WeaponTypeList = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol
}

function RentalDataLogic.ReqRentalDatas(consumableId, bTimeIsUp, fCallback, weapon_bullet_id, equip_item_id)
  if consumableId then
    Server.ArmedForceServer:ReqArmedForceGetRental(consumableId, bTimeIsUp, fCallback, weapon_bullet_id, equip_item_id)
  end
end

function RentalDataLogic.CancelRental(fCallback)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    return
  end
  
  local function fConfirmCallback()
    Server.ArmedForceServer:ReqArmedForceCancelEquipmentRental(fCallback)
  end
  
  local curRentalPlan_ConsumableID = Server.ArmedForceServer:GetCurRentalPlan_ConsumableID()
  local name1 = ItemConfigTool.GetItemName(curRentalPlan_ConsumableID)
  local text = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.RentalVocherExpirationCancelConfirmation, {Name1 = name1})
  RentalDataLogic.CheckUsedRentalPlanExpirationConfirmation(fConfirmCallback, text)
end

function RentalDataLogic.ApplyRental(rentalData, fCallback)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    Module.ArmedForce.Field:SetApplyRentalProcessing(false)
    return
  end
  Server.ArmedForceServer:ReqArmedForceEquipmentRental(rentalData, fCallback)
end

function RentalDataLogic.ReqRefreshRental(inRentalData, fCallback)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    return
  end
  if inRentalData then
    Server.ArmedForceServer:ReqArmedForceRefreshRental(inRentalData, fCallback)
  else
    logerror("RentalDataLogic.ReqRefreshRental inRentalData is nil!!!")
  end
end

local EquipTimerHandle = {
  [ESlotGroup.Rental_1] = nil,
  [ESlotGroup.Rental_2] = nil,
  [ESlotGroup.Rental_3] = nil,
  [ESlotGroup.MainRental] = nil
}
local ContainerTimerHandle = {
  [ESlotGroup.Rental_1] = {},
  [ESlotGroup.Rental_2] = {},
  [ESlotGroup.Rental_3] = {},
  [ESlotGroup.MainRental] = {}
}

function RentalDataLogic.GenSlotGroupData(slotGroupId, rentalData, fRefreshEquipSlotView, fRefreshContainerView, bImmediately, bOverridedSkin)
  bImmediately = setdefault(bImmediately, false)
  logwarning(string.format("[RentalDataLogic] GenSlotGroupData ========================> slotGroupId = %s, typeID = %s, presetID = %s, bImmediately = %s", slotGroupId or "nil", rentalData.type_id or "nil", rentalData.preset_id or "nil", bImmediately))
  if not slotGroupId or not rentalData then
    logerror("[RentalDataLogic] GenSlotGroupData slotGroupId or rentalData is nil !!! ")
  end
  local tempItemDataList = {}
  deepcopy(tempItemDataList, rentalData.itemDataList)
  
  local function fContainerProcess(slotType)
    local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
    rentalSlot:ResetSlot()
    local containerType = rentalSlot:GetContainerType()
    if slotType == ESlotType.Pocket then
      rentalSlot:InitPocketContainer()
    else
      local rentalContainerEquipSlot = Server.InventoryServer:GetSlot(containerType, slotGroupId)
      if rentalContainerEquipSlot then
        local equipItem = rentalContainerEquipSlot:GetEquipItem()
        if equipItem then
          local equipId = equipItem.id
          rentalSlot:InitContainerByEquipmentId(equipId)
        end
      end
    end
    local itemList = tempItemDataList[slotType]
    RentalDataLogic.GenContainerItems(slotGroupId, slotType, itemList, fRefreshContainerView)
  end
  
  local function fEquipmentProcess()
    for _, slotType in ipairs(RentalDataLogic.EquipmentTypeList) do
      local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
      rentalSlot:ResetSlot()
      local itemList = tempItemDataList[slotType]
      RentalDataLogic.GenEquipmentItem(slotGroupId, slotType, itemList, fRefreshEquipSlotView, bOverridedSkin)
    end
    RentalDataLogic.FilledBulletToWeapon(slotGroupId, tempItemDataList)
    for index, slotType in ipairs(RentalDataLogic.ContainerTypeList) do
      if bImmediately then
        fContainerProcess(slotType)
      else
        ContainerTimerHandle[slotGroupId][slotType] = Timer.DelayCall(index * 0.02, fContainerProcess, nil, slotType)
      end
    end
  end
  
  if EquipTimerHandle[slotGroupId] then
    Timer.CancelDelay(EquipTimerHandle[slotGroupId])
    EquipTimerHandle[slotGroupId] = nil
  end
  for index, slotType in ipairs(RentalDataLogic.ContainerTypeList) do
    if ContainerTimerHandle[slotGroupId][slotType] then
      Timer.CancelDelay(ContainerTimerHandle[slotGroupId][slotType])
      ContainerTimerHandle[slotGroupId][slotType] = nil
    end
  end
  if bImmediately then
    fEquipmentProcess()
  else
    EquipTimerHandle[slotGroupId] = Timer.DelayCall(0, fEquipmentProcess)
  end
end

function RentalDataLogic.GenEquipmentItem(slotGroupId, slotType, itemList, fRefreshEquipSlotView, bOverridedSkin)
  local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  if itemList and not table.isempty(itemList) then
    for _, itemData in ipairs(itemList) do
      local id = itemData.id
      local num = itemData.num
      local pos = itemData.position
      local rentalEquipItem
      if ItemHelperTool.IsMainWeaponSlotType(pos) or pos == ESlotType.Pistrol then
        local propInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(id)
        if bOverridedSkin then
          local bOverrided = WeaponAssemblyTool.OverrideDefaultAppearanceInfo(propInfo)
        end
        if propInfo then
          rentalEquipItem = ItemBase:New(propInfo.id, num)
          rentalEquipItem:SetRawPropInfo(propInfo)
        end
      else
        rentalEquipItem = ItemBase:New(id, num)
      end
      loginfo(string.format("[RentalDataLogic] GenEquipmentItem 推荐的装备 ==> id = %s, num = %s, pos = %s, name = %s, slotGroupId = %s", id, num, pos, rentalEquipItem and rentalEquipItem.name, slotGroupId))
      if rentalEquipItem then
        if ItemMatchConditionTool.CheckItemMatchSOLCondition(rentalEquipItem, rentalSlot) then
          rentalEquipItem:AddToSlot(rentalSlot)
          Server.InventoryServer:AddItemToList(rentalEquipItem, rentalSlot)
          local loc = ItemLocation:NewIns()
          loc:Init(rentalSlot, 0, 0, rentalEquipItem.length, rentalEquipItem.width)
          rentalEquipItem:FreshRawPropInfoByLoc(loc)
        else
          logerror(string.format("[RentalDataLogic] GenEquipmentItem 推荐的装备不符合槽位 ==> id = %s, num = %s, pos = %s, name = %s, slotGroupId = %s", id, num, pos, rentalEquipItem and rentalEquipItem.name, slotGroupId))
        end
      else
        logerror(string.format("[RentalDataLogic] GenEquipmentItem 推荐的装备没item生成 ==> id = %s, num = %s, pos = %s, slotGroupId = %s", id, num, pos, slotGroupId))
      end
    end
  end
  if fRefreshEquipSlotView then
    fRefreshEquipSlotView()
  end
end

function RentalDataLogic.GenContainerItems(slotGroupId, slotType, itemList, fRefreshContainerView)
  local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  if itemList and not table.isempty(itemList) then
    for _, itemData in ipairs(itemList) do
      local id = itemData.id
      local needNum = itemData.num
      local pos = itemData.position
      if 0 < needNum then
        needNum = RentalDataLogic.TryIncreaseToSlot(id, needNum, pos, slotGroupId)
        local itemName = ItemConfigTool.GetItemName(id)
        loginfo(string.format("[RentalDataLogic] GenContainerItems 推荐的容器道具 ==> id = %s, num = %s, pos = %s, name = %s, neednum = %s, slotGroupId = %s", id, itemData.num, pos, itemName, needNum, slotGroupId))
      end
    end
  end
  Module.ArmedForce.Config.evtOnRentalWeaponBulletChanged:Invoke(slotGroupId)
  if fRefreshContainerView then
    fRefreshContainerView(slotType)
  end
end

function RentalDataLogic.FilledBulletToWeapon(slotGroupId, tempItemDataList)
  local bulletItemList = {}
  for index, slotType in ipairs(RentalDataLogic.ContainerTypeList) do
    local itemList = tempItemDataList[slotType]
    if itemList then
      for _, itemData in ipairs(itemList) do
        local id = itemData.id
        local mainType = ItemHelperTool.GetMainTypeById(id)
        if mainType == EItemType.Bullet then
          table.insert(bulletItemList, itemData)
        end
      end
    end
  end
  table.sort(bulletItemList, function(a, b)
    return a.index < b.index
  end)
  for _, weaponSlotType in ipairs(RentalDataLogic.WeaponTypeList) do
    local slot = Server.InventoryServer:GetSlot(weaponSlotType, slotGroupId)
    local weaponItem = slot:GetEquipItem()
    if weaponItem then
      for _, itemData in ipairs(bulletItemList) do
        if itemData.num > 0 then
          local id = itemData.id
          local pos = itemData.position
          local weaponNeedNum = RentalDataLogic._CheckBulletToWeaponFilled(id, weaponItem)
          if 0 < weaponNeedNum then
            local operateNum = math.min(weaponNeedNum, itemData.num)
            if 0 < operateNum then
              local bulletPropInfo = pb.PropInfo:New()
              bulletPropInfo.id = id
              bulletPropInfo.gid = GetGid()
              bulletPropInfo.num = operateNum
              local load_bullets = weaponItem:GetRawPropInfo().weapon.load_bullets
              table.insert(load_bullets, bulletPropInfo)
              local desc = WeaponAssemblyTool.PropInfo_To_Desc(weaponItem:GetRawPropInfo())
              weaponItem:SetRawDescObj(desc)
              itemData.num = itemData.num - operateNum
              local itemName = ItemConfigTool.GetItemName(id)
              loginfo(string.format("[RentalDataLogic] FilledBulletToWeapon 推荐的武器弹匣 ==> weaponItem = %s, bulletId = %s, num = %s, sourcePos = %s, bulletName = %s, slotGroupId = %s", weaponItem.name, id, operateNum, pos, itemName, slotGroupId))
            end
          end
        end
      end
    end
  end
end

function RentalDataLogic._CheckBulletToWeaponFilled(bulletId, weaponItem)
  local needNum = 0
  if weaponItem and ammoMgr:IsMatchWeapon(weaponItem.id, bulletId) then
    local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(weaponItem:GetRawPropInfo())
    needNum = capacity - currentBulletNum
  end
  return needNum
end

function RentalDataLogic.TryIncreaseToSlot(itemId, needNum, pos, slotGroupId)
  if 0 < needNum then
    needNum = RentalDataLogic._TryIncreaseToSlotProcess(itemId, needNum, pos, slotGroupId)
  end
  return needNum
end

function RentalDataLogic._TryIncreaseToSlotProcess(itemId, needNum, slotType, slotGroupId)
  local maxStackCount = ItemConfigTool.GetMaxStacksNumById(itemId)
  local rentalSlot = Server.InventoryServer:GetSlot(slotType, slotGroupId)
  while 0 < needNum do
    local operateNum = math.min(needNum, maxStackCount)
    if operateNum == 0 then
      break
    end
    local operateItem = ItemBase:NewIns(itemId)
    local targetLoc = rentalSlot:TryFindLocationForItem(operateItem)
    if targetLoc then
      local prop = pb.PropInfo:New()
      prop.id = itemId
      prop.gid = GetGid()
      prop.num = operateNum
      operateItem:SetRawPropInfo(prop)
      operateItem:FreshRawPropInfoByLoc(targetLoc)
      operateItem:AddToSlot(rentalSlot)
      Server.InventoryServer:AddItemToList(operateItem, rentalSlot)
      rentalSlot:SetItemPosFromLoc(operateItem, targetLoc)
      needNum = needNum - operateNum
    else
      logerror("找不到位置", itemId, operateNum, slotType)
      break
    end
  end
  return needNum
end

function RentalDataLogic.OnCSWAssemblyApplySkinRes(res)
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    local groupId = Server.ArmedForceServer:GetCurSlotGroupId()
    for _, slotType in ipairs(RentalDataLogic.WeaponTypeList) do
      local slot = Server.InventoryServer:GetSlot(slotType, groupId)
      if slot then
        local equipItem = slot:GetEquipItem()
        if equipItem then
          local propInfo = equipItem:GetRawPropInfo()
          if propInfo then
            local bOverrided = WeaponAssemblyTool.OverrideDefaultAppearanceInfo(propInfo)
            if bOverrided and propInfo then
              equipItem:SetRawPropInfo(propInfo)
            end
          end
        end
      end
    end
  end
end

function RentalDataLogic.RentalApplyProcess(rentalData)
  if Server.ArmedForceServer:CheckIsRentalStatus() and rentalData then
    RentalDataLogic.GenSlotGroupData(ESlotGroup.MainRental, rentalData, nil, nil, true, true)
    Server.InventoryServer:CalculateAllCarryItemsWeight(ESlotGroup.MainRental)
  end
  Server.ArmedForceServer.Events.evtRentalApplySuccess:Invoke(rentalData)
end

function RentalDataLogic.CheckAndGenerateRentalData()
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    local mainWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, ESlotGroup.MainRental)
    if not mainWeaponSlot or mainWeaponSlot and not mainWeaponSlot:GetEquipItem() then
      local curRentalPlan = Server.ArmedForceServer:GetCurRentalPlan()
      RentalDataLogic.RentalApplyProcess(curRentalPlan)
    end
  end
end

local ReflowUsage = {
  REFLOW_USAGE_SUCCESS = 1,
  REFLOW_USAGE_FAILED_FULL = 2,
  REFLOW_USAGE_FAILED_OTHER = 3
}

function RentalDataLogic.AsyncFetchReflowRentalData(consumableId, typeId)
  local p = Promise.New(nil)
  Server.ArmedForceServer:ReqArmedForceGetRental(consumableId, false, function(res)
    if res.result ~= 0 then
      logerror("RentalDataLogic.ReflowSupport Server里获取回流物资券失败", consumableId)
      p:Reject(ReflowUsage.REFLOW_USAGE_FAILED_OTHER)
      return
    end
    local rentalData = Server.ArmedForceServer:GetCurRentalInfo_RentalData(consumableId, typeId)
    if not rentalData then
      logerror("RentalDataLogic.ReflowSupport Server里获取回流物资券失败，rentalData 为空", consumableId, typeId)
      p:Reject(ReflowUsage.REFLOW_USAGE_FAILED_OTHER)
      return
    end
    local consumableID = rentalData.consumable_id
    local rentalVoucherNum = Server.CollectionServer:GetCollectionItemsNumById(consumableID)
    if rentalVoucherNum <= 0 then
      logerror("RentalDataLogic.ReflowSupport rentalVoucherNum 小于等于0", consumableId, typeId)
      p:Reject(ReflowUsage.REFLOW_USAGE_FAILED_OTHER)
      return
    end
    p:Resolve(rentalData)
  end)
  return p
end

function RentalDataLogic.OpenEquipMainPanelWaitFinish()
  return Promise.New(function(resolve)
    if IsHD() then
      Module.CommonBar:ChangeStackUITab(UIName2ID.AssemblyHDMainPanel, function()
        Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow, resolve)
      end)
    else
      Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow, resolve)
    end
  end)
end

function RentalDataLogic.ApplyReflowRental(rentalData)
  return Promise.New(function(resolve, reject)
    RentalDataLogic.ApplyRental(rentalData, function(res)
      if res.result == Err.EquipmentRentalUnEquipFailed then
        reject(ReflowUsage.REFLOW_USAGE_FAILED_FULL)
        return
      end
      if res.result ~= 0 then
        reject(ReflowUsage.REFLOW_USAGE_FAILED_OTHER)
        return
      end
      resolve()
    end)
  end)
end

function RentalDataLogic.ReflowSupport(consumableId, typeId)
  logerror(string.format("[RentalDataLogic.ReflowSupport] 回流 传入的typeid = %s, consumableId = %s", typeId, consumableId))
  if not consumableId or not typeId then
    return Promise.NewRejected()
  end
  return RentalDataLogic.AsyncFetchReflowRentalData(consumableId, typeId):PromiseDbgName("AsyncFetchReflowRentalData"):Then(RentalDataLogic.ApplyReflowRental):PromiseDbgName("ApplyReflowRental"):Then(RentalDataLogic.OpenEquipMainPanelWaitFinish):PromiseDbgName("OpenEquipMainPanelWaitFinish")
end

function RentalDataLogic.GetRentalVoucherCollectionItemsByFunction(func)
  local rentalVoucherCollectionItems = {}
  local collectionItems = Server.CollectionServer:GetCollectionItemsByMainTypeOrSubType(EItemType.CollectionProp, ECollectableType.RentalVoucher, false)
  table.walk(collectionItems, function(v, k)
    if func(v, k) then
      local stackedItems = Server.CollectionServer:GetCollectionStackedItemsById(v.id)
      for _, item in ipairs(stackedItems) do
        table.insert(rentalVoucherCollectionItems, item)
      end
    end
  end)
  return rentalVoucherCollectionItems
end

function RentalDataLogic.CheckConsumableIDCanBeApply(consumableId)
  local bCanBeApply = false
  if Server.RoomServer:GetIsInRoom() then
    local roomInfo = Server.RoomServer:GetRoomInfo()
    if roomInfo and roomInfo.mode.match_mode_id then
      local commonEquipmentPreset, uniqueEquipmentPreset = Server.GameModeServer:GetModeEquipTicket(roomInfo.mode.match_mode_id, roomInfo.isOpenRebornBossType)
      bCanBeApply = table.contains(commonEquipmentPreset, consumableId) or table.contains(uniqueEquipmentPreset, consumableId)
    end
  else
    local commonEquipmentPreset, uniqueEquipmentPreset = Server.GameModeServer:GetMatchModeEquipTicket()
    bCanBeApply = table.contains(commonEquipmentPreset, consumableId) or table.contains(uniqueEquipmentPreset, consumableId)
  end
  return bCanBeApply
end

function RentalDataLogic.CheckUsedRentalPlanExpirationConfirmation(fConfirmCallback, text, fCancelCallback)
  local curRentalPlan_ConsumableID = Server.ArmedForceServer:GetCurRentalPlan_ConsumableID()
  if 0 < curRentalPlan_ConsumableID then
    local name = ItemConfigTool.GetItemName(curRentalPlan_ConsumableID)
    local propExpireInfo = Server.CollectionServer:GetPropExpireInfo(curRentalPlan_ConsumableID)
    if propExpireInfo then
      local remainTime = TimeUtil.GetLocalRemainTime2Seconds(propExpireInfo[1].expireTime)
      logerror(string.format("RentalDataLogic.CheckUsedRentalPlanExpirationConfirmation 【%s：%s】剩余时间%s", name, curRentalPlan_ConsumableID, remainTime))
      if remainTime == 0 then
        Module.CommonTips:ShowConfirmWindow(text, fConfirmCallback, fCancelCallback)
        return
      else
        logerror(string.format("RentalDataLogic.CheckUsedRentalPlanExpirationConfirmation 【%s：%s】限时道具，暂未过期 直接处理", name, curRentalPlan_ConsumableID))
      end
    else
      logerror(string.format("RentalDataLogic.CheckUsedRentalPlanExpirationConfirmation 【%s：%s】拿不到限时数据 直接处理", name, curRentalPlan_ConsumableID))
    end
  end
  fConfirmCallback()
end

function RentalDataLogic.CheckCommonConsumableId(consumableId)
  return table.contains(Module.ArmedForce.Config.RentalConsumableID, consumableId)
end

function RentalDataLogic.GetItemWeaponBulletGroupIdAndEquipGroupId(item)
  local weaponBulletGroupId = 0
  local equipGroupId = 0
  if item and item.rawPropInfo then
    weaponBulletGroupId = item.rawPropInfo.weapon_bullet_group_id
    equipGroupId = item.rawPropInfo.equip_item_group_id
  end
  return weaponBulletGroupId, equipGroupId
end

function RentalDataLogic.CheckIsMa2Vouchers(item)
  local weaponBulletGroupId, equipGroupId = RentalDataLogic.GetItemWeaponBulletGroupIdAndEquipGroupId(item)
  return weaponBulletGroupId ~= 0 or equipGroupId ~= 0
end

return RentalDataLogic
