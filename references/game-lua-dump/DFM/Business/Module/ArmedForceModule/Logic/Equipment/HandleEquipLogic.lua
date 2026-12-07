-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.Equipment.HandleEquipLogic
-- Debug source: @HandleEquipLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/Equipment/HandleEquipLogic.lua
-- Native chunk: module_bytecode/000202_HandleEquipLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local HandleEquipLogic = {}
local CalcSpaceLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.CalcSpaceLogic")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ShopHelperTool = require("DFM.StandaloneLua.BusinessTool.ShopHelperTool")
local MergeDataStruct = require("DFM.Business.Module.ArmedForceModule.Data.MergeDataStruct")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local EModularWeaponDescCompare = import("EModularWeaponDescCompare")

function HandleEquipLogic.CheckPresetChangeNeedSave()
  local curLoadedPreset = Server.PresetServer:GetCurLoadedPreset()
  
  local function callbackIns()
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SavePresetSuccess)
  end
  
  if curLoadedPreset:CheckPresetModified() then
    Server.PresetServer:SaveCurPreset(callbackIns)
  end
end

function HandleEquipLogic.CheckItemCanDragToSlot(item, targetSlot)
  if targetSlot:CheckItemFitSlot(item) and targetSlot:TryFindLocationForItem(item) then
    return true
  else
    return false
  end
end

function HandleEquipLogic.TryHandleItemProcess(item, targetSlot)
  local curView = Facade.UIManager:GetCurrentStackUI()
  if Server.InventoryServer:GetEditMode() == EEditMode.Preset or curView and curView.UINavID == UIName2ID.ContainerMainPanel then
    local curPreset = Server.PresetServer:GetCurLoadedPreset()
    if not curPreset:GetIsSystemPreset() then
      local curSliderNum = item.num
      HandleEquipLogic._HandleCustomPresetItem(item, targetSlot, curSliderNum)
    else
      HandleEquipLogic._HandleSystemPresetItem(item)
    end
  else
    if Server.InventoryServer:GetEditMode() == EEditMode.Normal then
      HandleEquipLogic._HandlePlayerItem(item, targetSlot)
    else
    end
  end
  Module.ArmedForce.Config.evtEquipmentResetLightTargetSlot:Invoke(item)
end

function HandleEquipLogic.HandleCustomPresetItemProcess(item, curSliderNum)
  HandleEquipLogic._HandleCustomPresetItem(item, nil, curSliderNum)
  Module.ItemDetail:CloseItemDetailPanel()
end

function HandleEquipLogic.HandleSystemPresetItemProcess(item)
  HandleEquipLogic._HandleSystemPresetItem(item)
end

function HandleEquipLogic.CarryPlayerItem(item, targetSlot)
  return ItemOperaTool.DoCarryItem(item, targetSlot)
end

function HandleEquipLogic._HandlePlayerItem(item, targetSlot)
  local result
  if not item.InSlot then
    logerror(string.format("HandleEquipLogic._HandlePlayerItem item.InSlot == nil (id=%d, gid=%d)", item.id, item.gid))
    return false
  end
  if item:IsEquipped() or item:IsInUserContainer() then
    result = HandleEquipLogic._TakeOffPlayerItem(item)
  elseif item:IsEquipableItem() then
    result = HandleEquipLogic._EquipPlayerItem(item, targetSlot)
  else
    result = ItemOperaTool.DoCarryItem(item, targetSlot)
  end
  return result
end

function HandleEquipLogic._EquipPlayerItem(item, targetSlot)
  local equipmentConfig = Module.ArmedForce.Config
  if not targetSlot then
    local currView = Facade.UIManager:GetCurrentStackUI()
    local curViewId = currView and currView.UINavID or nil
    if curViewId and curViewId == UIName2ID.AssemblySelectionMain then
      targetSlot = Module.ArmedForce.Field:GetCurSelectedSlot()
    elseif item:IsEquipableItem() then
      if item:IsBullet() then
        local canStackNum
        targetSlot, canStackNum = ItemBaseTool.GetBulletDefaultEquipSlot(item)
        if targetSlot then
          return ItemOperaTool.DoPlaceItem(item, targetSlot, true, canStackNum)
        else
          return ItemOperaTool.DoCarryItem(item)
        end
      else
        targetSlot = Server.InventoryServer:GetEquipmentAvailableSlot(item)
      end
    else
      targetSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(item)
    end
  end
  if not targetSlot then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.NoSuitableContainer)
    return
  end
  local result = ItemOperaTool.DoEquipItem(item, targetSlot)
  return result
end

function HandleEquipLogic._TakeOffPlayerItem(item)
  return ItemOperaTool.DoUnEquipItem(item)
end

function HandleEquipLogic._HandleCustomPresetItem(presetItem, specifyTargetSlot, curSliderNum)
  curSliderNum = setdefault(curSliderNum, presetItem.num)
  local slotGroup = ESlotGroup.Preset
  local defaultEquipSlot = Server.InventoryServer:GetEquipmentDefaultSlot(presetItem, slotGroup)
  local targetSlot = specifyTargetSlot or Module.ArmedForce.Field:GetCurSelectedSlot() or defaultEquipSlot
  local curView = Facade.UIManager:GetCurrentStackUI()
  if curView and curView.UINavID == UIName2ID.ContainerMainPanel then
    local defaultAvailableSlot, allAvailableSlots = Server.InventoryServer:GetItemAvaiableCarrySlot(presetItem, slotGroup)
    table.removebyvalue(allAvailableSlots, defaultEquipSlot)
    targetSlot = specifyTargetSlot or allAvailableSlots[1]
  end
  local result
  if presetItem:IsEquipped() or presetItem:IsInUserContainer() then
    print("preset item ready remove", presetItem.name, "curSliderNum:", curSliderNum, "totalNum:", presetItem.num)
    if curSliderNum < presetItem.num then
      result = ItemOperaTool.DoSplitPresetItem(presetItem, presetItem.num - curSliderNum)
    else
      result = ItemOperaTool.DoRemovePresetItem(presetItem)
    end
  elseif targetSlot then
    print("preset item ready carry/equip", targetSlot.SlotType, presetItem.name, presetItem.num)
    if targetSlot:IsContainerSlot() then
      result = ItemOperaTool.DoCarryPresetItem(presetItem, targetSlot)
    else
      result = ItemOperaTool.DoEquipPresetItem(presetItem, targetSlot)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
  end
  HandleEquipLogic.CheckPresetChangeNeedSave()
  return result
end

function HandleEquipLogic._HandleSystemPresetItem(item)
  Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SystemConfigReadOnly)
  Module.ItemDetail:CloseItemDetailPanel()
end

function HandleEquipLogic.HandleMergeDataProcess(mergeDataInfo, batchTargetSlot, uiCurNum)
  local targetSlot = batchTargetSlot
  local bContainer = targetSlot:IsContainerSlot()
  local item = mergeDataInfo:GetRepresentativeItem()
  local defaultEquipSlot = ItemOperaTool.GetItemDefaultEquipSlot(item)
  if not bContainer then
    assertlog(defaultEquipSlot == targetSlot)
  end
  local equipedNum = CalcSpaceLogic.GetMergeInfoTargetSlotCarryNum(mergeDataInfo, batchTargetSlot)
  local curNum = uiCurNum
  if not bContainer and not mergeDataInfo:GetIsStackItem() then
    curNum = 1
  end
  local changeNum = curNum - equipedNum
  if targetSlot then
    if not bContainer then
      local equipSlotItem = defaultEquipSlot:GetEquipItem()
      if equipSlotItem then
        if mergeDataInfo.itemId == equipSlotItem.id and mergeDataInfo.bBind == equipSlotItem:CheckIsBind() then
          loginfo("@@Selection 原药品槽药品数量改变[curProcessSlot]:", changeNum)
          if changeNum ~= 0 then
            if mergeDataInfo:GetIsDeposData() then
              HandleEquipLogic.DoSelectionDeposMoveToSlot(mergeDataInfo, changeNum, targetSlot)
            else
              HandleEquipLogic.DoSelectionShopBuyToSlot(mergeDataInfo, changeNum, targetSlot)
            end
          else
            ItemOperaTool.DoUnEquipItem(equipSlotItem)
          end
        elseif curNum ~= 0 then
          loginfo("@@Selection 卸掉药品槽原药品再装备", curNum, mergeDataInfo:GetRepresentativeItem().name, targetSlot.SlotType)
          if mergeDataInfo:GetIsDeposData() then
            HandleEquipLogic.DoReplaceItemWithMergeInfo(mergeDataInfo, curNum, targetSlot)
          else
            HandleEquipLogic.DoSelectionShopBuyToSlot(mergeDataInfo, curNum, targetSlot)
          end
        end
      else
        loginfo("@@Selection 药品槽为空直接装备", curNum, mergeDataInfo:GetRepresentativeItem().name, targetSlot.SlotType)
        assertlog(0 < curNum)
        if mergeDataInfo:GetIsDeposData() then
          HandleEquipLogic.DoSelectionDeposMoveToSlot(mergeDataInfo, curNum, targetSlot)
        else
          HandleEquipLogic.DoSelectionShopBuyToSlot(mergeDataInfo, curNum, targetSlot)
        end
      end
    else
      loginfo("@@Selection 非药品槽容器内药品数量改变[chooseTargetSlot]:", changeNum)
      if changeNum ~= 0 then
        if mergeDataInfo:GetIsDeposData() then
          if 0 < changeNum then
            local ownNum = mergeDataInfo:GetInventoryTotalNum()
            local defaultSlotEquipNum = mergeDataInfo:GetEquipedNumBySlot(defaultEquipSlot)
            local buyNum = curNum - (ownNum - defaultSlotEquipNum)
            if 0 < buyNum then
              local moveNum = ownNum - defaultSlotEquipNum - equipedNum
              loginfo("@@Selection 容器内药品购买数量:", buyNum, "移动数量:", moveNum)
              HandleEquipLogic.DoSelectionDeposMoveToSlot(mergeDataInfo, moveNum, targetSlot)
              HandleEquipLogic.DoSelectionShopBuyToSlot(mergeDataInfo, buyNum, targetSlot)
            else
              loginfo("@@Selection 容器内药品移动数量:", changeNum)
              HandleEquipLogic.DoSelectionDeposMoveToSlot(mergeDataInfo, changeNum, targetSlot)
            end
          else
            loginfo("@@Selection 容器内药品移动数量:", changeNum)
            HandleEquipLogic.DoSelectionDeposMoveToSlot(mergeDataInfo, changeNum, targetSlot)
          end
        else
          loginfo("@@Selection 容器内药品移动数量:", changeNum)
          HandleEquipLogic.DoSelectionShopBuyToSlot(mergeDataInfo, changeNum, targetSlot)
        end
      elseif mergeDataInfo:GetIsDeposData() then
        loginfo("@@Selection 容器内药品卸下数量:", changeNum)
        HandleEquipLogic.DoSelectionDeposMoveToSlot(mergeDataInfo, -changeNum, targetSlot)
      end
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  end
end

function HandleEquipLogic.HandleSelectionDataProcessByMeleeWeapon(assemblySelectionData, targetSlot, fProcessCallBack)
  if not assemblySelectionData then
    return
  end
  local item = assemblySelectionData:GetRepresentativeItem()
  ItemOperaTool.DoPlaceMeleeWeaponItem(item, targetSlot, false)
  Server.InventoryServer:SyncInventoryChanged(fProcessCallBack)
end

function HandleEquipLogic.HandleSelectionDataProcessByBullet(assemblySelectionData, batchTargetSlot, uiCurNum, fProcessCallBack)
  if not assemblySelectionData then
    return
  end
  local targetSlot = batchTargetSlot
  local bContainer = targetSlot:IsContainerSlot()
  local item = assemblySelectionData:GetRepresentativeItem()
  local curNum = uiCurNum
  local equipedNum = batchTargetSlot:GetItemNumById(assemblySelectionData.itemId)
  local changeNum = 0
  local ownNum = assemblySelectionData:GetInventoryTotalNum()
  changeNum = curNum - equipedNum
  local maxStackNum = assemblySelectionData.maxStackNum
  if 0 < changeNum then
    local curBulletItem = targetSlot:GetEquipItem()
    if curBulletItem and curBulletItem.id ~= assemblySelectionData.itemId then
      local needSize = MathUtil.GetRoundingNum(math.abs(curBulletItem.num) / maxStackNum)
      local mainContainerSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
      local toSlotRemainingSpaceSize = mainContainerSlot:GetRemainingSpaceSize()
      if needSize > toSlotRemainingSpaceSize then
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.DepositoryIsFull)
        return
      end
    end
  else
    local toSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
    local toSlotRemainingSpaceSize = toSlot:GetRemainingSpaceSize()
    local needSize = MathUtil.GetRoundingNum(math.abs(changeNum) / maxStackNum)
    if toSlotRemainingSpaceSize < needSize then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.DepositoryIsFull)
      return
    end
  end
  if targetSlot then
    if not bContainer then
      local buyNum = curNum - (ownNum + equipedNum)
      if 0 < buyNum then
        local moveNum = ownNum
        loginfo("@@Selection 容器内子弹购买数量:", buyNum, "移动数量:", moveNum)
        if 0 < moveNum then
          HandleEquipLogic.DoSelectionBulletMoveToSlot(assemblySelectionData, moveNum, targetSlot)
        end
        HandleEquipLogic.DoSelectionBulletShopBuyToSlot(assemblySelectionData, buyNum, targetSlot, fProcessCallBack)
      else
        loginfo("@@Selection 容器内子弹移动数量:", changeNum)
        HandleEquipLogic.DoSelectionBulletMoveToSlot(assemblySelectionData, changeNum, targetSlot)
        if fProcessCallBack then
          fProcessCallBack()
        end
      end
    elseif 0 < changeNum then
      local buyNum = curNum - (ownNum + equipedNum)
      if 0 < buyNum then
        local moveNum = ownNum
        loginfo("@@Selection 容器内子弹购买数量:", buyNum, "移动数量:", moveNum)
        if 0 < moveNum then
          HandleEquipLogic.DoSelectionBulletMoveToSlot(assemblySelectionData, moveNum, targetSlot)
        end
        HandleEquipLogic.DoSelectionBulletShopBuyToSlot(assemblySelectionData, buyNum, targetSlot, fProcessCallBack)
      else
        loginfo("@@Selection 容器内子弹移动数量:", changeNum)
        HandleEquipLogic.DoSelectionBulletMoveToSlot(assemblySelectionData, changeNum, targetSlot)
        if fProcessCallBack then
          fProcessCallBack()
        end
      end
    elseif changeNum < 0 then
      loginfo("@@Selection 容器内药品卸下数量:", changeNum)
      HandleEquipLogic.DoSelectionBulletMoveToSlot(assemblySelectionData, changeNum, targetSlot)
      if fProcessCallBack then
        fProcessCallBack()
      end
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.TargetSlotOperationFail)
  end
end

function HandleEquipLogic.DoReplaceItemWithMergeInfo(mergeDataInfo, needMoveNum, targetSlot)
  local fromSlotList = {
    Server.InventoryServer:GetSlot(ESlotType.MainContainer),
    Server.InventoryServer:GetSlot(ESlotType.BagContainer),
    Server.InventoryServer:GetSlot(ESlotType.ChestHangingContainer),
    Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer)
  }
  local toSlot = targetSlot
  local operaItemNums = {}
  local mergeItemList = mergeDataInfo.itemList or {}
  for _, ownItem in ipairs(mergeItemList) do
    if ownItem.InSlot and table.contains(fromSlotList, ownItem.InSlot) then
      if 0 < needMoveNum then
        if needMoveNum > ownItem.num then
          local finalOperateNum = ownItem.num
          table.insert(operaItemNums, {item = ownItem, num = finalOperateNum})
          needMoveNum = needMoveNum - finalOperateNum
          print(finalOperateNum, "replace num")
        else
          local finalOperateNum = needMoveNum
          table.insert(operaItemNums, {item = ownItem, num = finalOperateNum})
          needMoveNum = 0
          print(finalOperateNum, "replace num")
        end
      else
        break
      end
    end
  end
  ItemOperaTool.DoPlaceItems(operaItemNums, targetSlot, false, {bAutoMerge = true})
end

function HandleEquipLogic.DoSelectionDeposMoveToSlot(mergeDataInfo, changeNum, targetSlot)
  if changeNum < 0 then
    Module.ArmedForce.Field:ResetDeposSlotDatas()
  else
    Module.ArmedForce.Field:ResetSlotDatas()
  end
  HandleEquipLogic._FreshSlotType2MaxNumById(mergeDataInfo.itemId)
  if 0 < changeNum then
    local fromSlotList = {
      Server.InventoryServer:GetSlot(ESlotType.MainContainer),
      Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer),
      Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer)
    }
    table.removebyvalue(fromSlotList, targetSlot)
    local toSlot = targetSlot
    HandleEquipLogic._DoMoveToSlot(mergeDataInfo, changeNum, fromSlotList, toSlot)
    print("@@Selection ---------------- Carry", changeNum)
  else
    local fromSlot = targetSlot
    local toSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
    HandleEquipLogic._DoMoveToSlot(mergeDataInfo, -changeNum, {fromSlot}, toSlot)
    print("@@Selection ---------------- TakeOff", changeNum)
  end
  
  local function fOnRefreshCallback(bSuccess)
    if bSuccess then
      local EquipmentViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.EquipmentViewLogic")
      EquipmentViewLogic.ShowSupplyChangeTip()
    end
  end
  
  Server.EquipmentServer:DoEquipPlaceItemsReq(fOnRefreshCallback)
end

function HandleEquipLogic.DoSelectionBulletMoveToSlot(assemblySelectionData, changeNum, targetSlot)
  if 0 < changeNum then
    local fromSlots = {}
    for slotType = ESlotType.DepositoryStart, ESlotType.DepositoryEnd do
      local fromSlot = Server.InventoryServer:GetSlot(slotType)
      table.insert(fromSlots, fromSlot)
    end
    local toSlot = targetSlot
    HandleEquipLogic._DoMoveToSlotByBullet(assemblySelectionData, changeNum, fromSlots, toSlot)
    print("@@Selection ---------------- Carry", changeNum)
  else
    local fromSlot = targetSlot
    local toSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
    HandleEquipLogic._DoMoveToSlotByBullet(assemblySelectionData, -changeNum, {fromSlot}, toSlot)
    print("@@Selection ---------------- TakeOff", changeNum)
  end
end

function HandleEquipLogic._DoMoveToSlotByBullet(assemblySelectionData, changeNum, fromSlots, targetSlot)
  local finalOperateItemNums = {}
  local itemId = assemblySelectionData.itemId
  local toItemList = {}
  local fromItemList = {}
  for _, fromSlot in pairs(fromSlots) do
    for _, item in ipairs(fromSlot:GetItems()) do
      if item.id == itemId then
        table.insert(fromItemList, item)
      end
    end
  end
  local needChangeNum = changeNum
  for _, moveItem in ipairs(fromItemList) do
    if needChangeNum <= 0 then
      break
    end
    local optNum = math.min(needChangeNum, moveItem.num)
    needChangeNum = needChangeNum - optNum
    table.insert(finalOperateItemNums, {item = moveItem, num = optNum})
  end
  ItemOperaTool.DoPlaceItemsByFrontendIgnoresChecks(finalOperateItemNums, targetSlot, false, {bAutoMerge = true})
end

function HandleEquipLogic._DoMoveToSlot(mergeDataInfo, changeNum, fromSlotList, targetSlot)
  local finalOperateItemNums = {}
  local itemId = mergeDataInfo.itemId
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  local toItemList = {}
  local fromItemList = {}
  local mergeItemList = mergeDataInfo.itemList or {}
  for _, ownItem in ipairs(mergeItemList) do
    if ownItem.InSlot then
      if table.contains(fromSlotList, ownItem.InSlot) then
        table.insert(fromItemList, ownItem)
      else
        if ownItem.InSlot.SlotType == targetSlot.SlotType then
          table.insert(toItemList, ownItem)
        else
        end
      end
    else
    end
  end
  for _, moveItem in ipairs(fromItemList) do
    local optItem = Server.InventoryServer:GetItemByGid(moveItem.gid)
    print("是否一致：", moveItem, optItem)
    local moveItemNum = moveItem.num
    if 0 < changeNum then
      if changeNum <= moveItemNum then
        moveItemNum = changeNum
        changeNum = 0
        print("本次move:", moveItemNum, "剩余需要change:", changeNum)
        for _, needFillStackItem in ipairs(toItemList) do
          local needFillStackItemNum = needFillStackItem.num
          local finalOperateNum = 0
          local curStackCanFillNum = maxStackNum - needFillStackItemNum
          if not (0 < curStackCanFillNum) then
            break
          end
          if moveItemNum > curStackCanFillNum then
            finalOperateNum = curStackCanFillNum
            if 0 < finalOperateNum then
              finalOperateItemNums = HandleEquipLogic._UpdateMergeDataOperaCmds(finalOperateItemNums, optItem, finalOperateNum, targetSlot.SlotType)
              moveItemNum = moveItemNum - curStackCanFillNum
              needFillStackItemNum = maxStackNum
              needFillStackItem.num = needFillStackItemNum
            end
          else
            if not (0 < moveItemNum) then
              break
            end
            finalOperateNum = moveItemNum
            if 0 < finalOperateNum then
              finalOperateItemNums = HandleEquipLogic._UpdateMergeDataOperaCmds(finalOperateItemNums, optItem, finalOperateNum, targetSlot.SlotType)
              needFillStackItemNum = needFillStackItemNum + moveItemNum
              moveItemNum = 0
              needFillStackItem.num = needFillStackItemNum
              break
            else
              break
            end
          end
        end
        if 0 < moveItemNum then
          local targetRemainSpace = Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
          local canPlaceNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
          print("targetRemainSpace:", targetRemainSpace, "itemSize:", optItem:GetSizeInSlot(targetSlot.SlotType), "canPlaceNum:", canPlaceNum, "SlotType:", targetSlot.SlotType, "who is nil")
          if targetRemainSpace >= optItem:GetSizeInSlot(targetSlot.SlotType) and 0 < canPlaceNum then
            local finalOperateNum = moveItemNum
            if 0 < finalOperateNum and targetSlot:TryFindLocationForItem(optItem) then
              finalOperateItemNums = HandleEquipLogic._UpdateMergeDataOperaCmds(finalOperateItemNums, optItem, finalOperateNum, targetSlot.SlotType)
              moveItemNum = 0
              local itemSize = optItem:GetSizeInSlot(targetSlot.SlotType)
              local curSpace = Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
              Module.ArmedForce.Field:SetMapSpaceBySlotType(targetSlot.SlotType, curSpace - itemSize)
              local curNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
              Module.ArmedForce.Field:SetMapMaxNumBySlotType(targetSlot.SlotType, curNum - moveItemNum)
              break
            end
          end
        end
        break
      else
        changeNum = changeNum - moveItemNum
        print("本次move:", moveItemNum, "剩余需要change:", changeNum)
        for _, needFillStackItem in ipairs(toItemList) do
          local needFillStackItemNum = needFillStackItem.num
          local curStackCanFillNum = maxStackNum - needFillStackItemNum
          local finalOperateNum = 0
          if not (0 < curStackCanFillNum) then
            break
          end
          if moveItemNum > curStackCanFillNum then
            finalOperateNum = curStackCanFillNum
            if 0 < finalOperateNum then
              finalOperateItemNums = HandleEquipLogic._UpdateMergeDataOperaCmds(finalOperateItemNums, optItem, finalOperateNum, targetSlot.SlotType)
              moveItemNum = moveItemNum - curStackCanFillNum
              needFillStackItemNum = maxStackNum
              needFillStackItem.num = needFillStackItemNum
            end
          else
            if not (0 < moveItemNum) then
              break
            end
            finalOperateNum = moveItemNum
            if 0 < finalOperateNum then
              finalOperateItemNums = HandleEquipLogic._UpdateMergeDataOperaCmds(finalOperateItemNums, optItem, finalOperateNum, targetSlot.SlotType)
              needFillStackItemNum = needFillStackItemNum + moveItemNum
              moveItemNum = 0
              needFillStackItem.num = needFillStackItemNum
              break
            else
              break
            end
          end
        end
        if 0 < moveItemNum then
          local targetRemainSpace = Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
          local canPlaceNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
          if targetRemainSpace >= optItem:GetSizeInSlot(targetSlot.SlotType) and 0 < canPlaceNum then
            local finalOperateNum = moveItemNum
            if 0 < finalOperateNum and targetSlot:TryFindLocationForItem(optItem) then
              finalOperateItemNums = HandleEquipLogic._UpdateMergeDataOperaCmds(finalOperateItemNums, optItem, finalOperateNum, targetSlot.SlotType)
              moveItemNum = 0
              local itemSize = optItem:GetSizeInSlot(targetSlot.SlotType)
              local curSpace = Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
              Module.ArmedForce.Field:SetMapSpaceBySlotType(targetSlot.SlotType, curSpace - itemSize)
              local curNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
              Module.ArmedForce.Field:SetMapMaxNumBySlotType(targetSlot.SlotType, curNum - moveItemNum)
            end
          end
        end
      end
    end
  end
  local mapGid2finalOperateItemNums = {}
  for _, itemNums in ipairs(finalOperateItemNums) do
    local gid = "" .. itemNums.item.gid
    if mapGid2finalOperateItemNums[gid] then
      mapGid2finalOperateItemNums[gid].num = mapGid2finalOperateItemNums[gid].num + itemNums.num
      assertlog(mapGid2finalOperateItemNums[gid].num <= itemNums.item.maxStackCount)
      mapGid2finalOperateItemNums[gid].item.num = mapGid2finalOperateItemNums[gid].num
    else
      mapGid2finalOperateItemNums[gid] = itemNums
    end
  end
  finalOperateItemNums = table.values(mapGid2finalOperateItemNums)
  ItemOperaTool.DoPlaceItems(finalOperateItemNums, targetSlot, false, {bAutoMerge = true})
end

function HandleEquipLogic._UpdateMergeDataOperaCmds(finalOperateItemNums, optItem, num, targetSlotType)
  table.insert(finalOperateItemNums, {item = optItem, num = num})
  if not Module.ArmedForce.Field:GetMapbChangedBySlotType(targetSlotType) then
    Module.ArmedForce.Field:SetMapbChangedBySlotType(targetSlotType, true)
  end
  return finalOperateItemNums
end

function HandleEquipLogic.DoSelectionBulletShopBuyToSlot(assemblySelectionData, buyNum, targetSlot, fProcessCallBack)
  HandleEquipLogic._BuyBulletPropToSlot(assemblySelectionData, buyNum, targetSlot, fProcessCallBack)
end

function HandleEquipLogic.DoSelectionShopBuyToSlot(mergeDataInfo, buyNum, targetSlot)
  local MergeDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.MergeDataLogic")
  local equipSlotItem = targetSlot:GetEquipItem()
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(mergeDataInfo.itemId)
  if equipSlotItem then
    if not MergeDataLogic.CheckFilterFunc(mergeDataInfo, equipSlotItem) or maxStackNum <= equipSlotItem.num then
      print("@@Selection ---------------- TakeOff AndBuyToEquipSlot", mergeDataInfo.itemId, buyNum)
      ItemOperaTool.DoUnEquipItem(equipSlotItem)
      
      local function fOnRefreshCallback()
        HandleEquipLogic._BuyPropToSlot(mergeDataInfo, buyNum, targetSlot)
      end
      
      Server.EquipmentServer:DoSelectionOnlySyncItemsReq(fOnRefreshCallback)
    else
      print("@@Selection ---------------- Merge BuyToEquipSlot", mergeDataInfo.itemId, buyNum)
      HandleEquipLogic._BuyPropToSlot(mergeDataInfo, buyNum, targetSlot)
    end
  else
    print("@@Selection ---------------- BuyTo EmptyEquipSlot", mergeDataInfo.itemId, buyNum)
    HandleEquipLogic._BuyPropToSlot(mergeDataInfo, buyNum, targetSlot)
  end
end

function HandleEquipLogic._BuyPropToSlot(mergeDataInfo, buyNum, targetSlot)
  local bSuccess = true
  Module.ArmedForce.Field:ResetSlotDatas()
  HandleEquipLogic._FreshSlotType2MaxNumById(mergeDataInfo.itemId)
  if 0 < buyNum then
    local mallProps, totalPrice, currencyClientType = HandleEquipLogic._GenBatchBuyToSlotData(mergeDataInfo, buyNum, targetSlot)
    print("@@Selection need currency type :", currencyClientType, "num:", totalPrice)
    editordump(mallProps)
    
    local function fOnRefreshCallback(bSuccess)
      if bSuccess then
        local EquipmentViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.EquipmentViewLogic")
        EquipmentViewLogic.ShowSupplyChangeTip()
        print("@@Selection Buy bSuccess", mergeDataInfo.itemId, buyNum)
      end
    end
    
    if totalPrice <= Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType) then
      Server.EquipmentServer:DoSelectionBatchBuyReq(mallProps, totalPrice, fOnRefreshCallback)
    else
      local fCallbackIns = CreateCallBack(Server.EquipmentServer.DoSelectionBatchBuyReq, Server.EquipmentServer, mallProps, totalPrice, fOnRefreshCallback)
      ShopHelperTool.ShowNotEnoughConfirmByPrice(totalPrice, currencyClientType, fCallbackIns)
    end
  end
end

function HandleEquipLogic._BuyBulletPropToSlot(assemblySelectionData, buyNum, targetSlot, fProcessCallBack)
  local function fCheapBuyBatch(cheapBuyItem)
    LogAnalysisTool.SetPresetPriceFluctuationFlowValueByStr("PresetScene", PresetScene.PresetScene_Bullet)
    
    Module.ComparePrice:DoCheapBuyBatch({cheapBuyItem}, CSCheapBuyScene.CheapBuyScene_PresetEquipment, fProcessCallBack)
  end
  
  local goods = assemblySelectionData:GetGoods()
  if 0 < buyNum and goods and goods:GetIsUnlock() and goods:GetIsSufficient() then
    local cheapBuyChannel, minPrice, currencyClientType = goods:GetMinPrice()
    local totalPrice = minPrice * buyNum
    local cheapBuyItem = {
      id = goods:GetItemId(),
      num = buyNum,
      targetSlotType = targetSlot.SlotType
    }
    if totalPrice <= Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType) then
      fCheapBuyBatch(cheapBuyItem)
    else
      do
        local fCallbackIns = SafeCallBack(function()
          fCheapBuyBatch(cheapBuyItem)
        end)
        ShopHelperTool.ShowNotEnoughConfirmByPrice(totalPrice, currencyClientType, fCallbackIns)
      end
    end
  end
end

function HandleEquipLogic._GenBatchBuyBulletToSlotData(mergeDataInfo, buyNum, targetSlot)
  local MergeDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.MergeDataLogic")
  local itemId = mergeDataInfo.itemId
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  local mallProps = {}
  local totalBuyPrice = 0
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(itemId)
  local prop = clone(shopItem:GetRawPropInfo())
  local singleBuyPrice = shopItem:GetShopPropBuyPrice()
  local purchaseLimit = shopItem:GetItemPurchaseLimit()
  local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopItem.item.id)
  if not shopItem or not prop then
    error()
  end
  if 0 < buyNum then
    local finalOperateNum = buyNum
    totalBuyPrice = totalBuyPrice + finalOperateNum * singleBuyPrice
    if purchaseLimit < finalOperateNum then
      while 0 < finalOperateNum do
        local num = math.min(purchaseLimit, finalOperateNum)
        local propdata = HandleEquipLogic._GenSingleMallPropData(num, targetSlot.SlotType, shopItem, prop)
        table.insert(mallProps, propdata)
        finalOperateNum = finalOperateNum - num
      end
    else
      local propdata = HandleEquipLogic._GenSingleMallPropData(finalOperateNum, targetSlot.SlotType, shopItem, prop)
      table.insert(mallProps, propdata)
    end
  end
  return mallProps, totalBuyPrice, currencyClientType
end

function HandleEquipLogic._GenBatchBuyToSlotData(mergeDataInfo, buyNum, targetSlot)
  local MergeDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.MergeDataLogic")
  local itemId = mergeDataInfo.itemId
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  local equipSlotItem = targetSlot:GetEquipItem()
  local toItemList = {}
  if equipSlotItem and MergeDataLogic.CheckFilterFunc(mergeDataInfo, equipSlotItem) then
    table.insert(toItemList, equipSlotItem)
  end
  local mallProps = {}
  local totalBuyPrice = 0
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(itemId)
  local prop = clone(shopItem:GetRawPropInfo())
  local singleBuyPrice = shopItem:GetShopPropBuyPrice()
  local purchaseLimit = shopItem:GetItemPurchaseLimit()
  local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopItem.item.id)
  if not shopItem or not prop then
    error()
  end
  for _, needFillStackItem in ipairs(toItemList) do
    local needFillStackItemNum = needFillStackItem.num
    local finalOperateNum = 0
    local curStackCanFillNum = maxStackNum - needFillStackItemNum
    print("can fill to Item num:", curStackCanFillNum)
    if 0 < curStackCanFillNum then
      if buyNum > curStackCanFillNum then
        local finalOperateNum = curStackCanFillNum
        if 0 < finalOperateNum then
          totalBuyPrice = totalBuyPrice + singleBuyPrice * finalOperateNum
          buyNum = buyNum - finalOperateNum
          local propdata = HandleEquipLogic._GenSingleMallPropData(finalOperateNum, targetSlot.SlotType, shopItem, prop)
          table.insert(mallProps, propdata)
        end
      else
        local finalOperateNum = buyNum
        if 0 < finalOperateNum then
          totalBuyPrice = totalBuyPrice + singleBuyPrice * finalOperateNum
          buyNum = buyNum - finalOperateNum
          local propdata = HandleEquipLogic._GenSingleMallPropData(finalOperateNum, targetSlot.SlotType, shopItem, prop)
          table.insert(mallProps, propdata)
          break
        end
      end
    else
      break
    end
  end
  local needSpaceNum = math.ceil(buyNum / maxStackNum)
  print("need space num:", needSpaceNum)
  if 0 < buyNum then
    local targetRemainSpace = Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
    local canPlaceNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
    print("target remain space:", targetRemainSpace, targetSlot.SlotType, "canPlaceNum:", canPlaceNum)
    if 1 <= targetRemainSpace then
      if buyNum <= canPlaceNum then
        local finalOperateNum = buyNum
        if 0 < finalOperateNum then
          local curSpace = Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
          Module.ArmedForce.Field:SetMapSpaceBySlotType(targetSlot.SlotType, curSpace - needSpaceNum)
          local curNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
          Module.ArmedForce.Field:SetMapMaxNumBySlotType(targetSlot.SlotType, curNum - finalOperateNum)
          needSpaceNum = 0
          buyNum = 0
          totalBuyPrice = totalBuyPrice + finalOperateNum * singleBuyPrice
          if purchaseLimit < finalOperateNum then
            while 0 < finalOperateNum do
              local num = math.min(purchaseLimit, finalOperateNum)
              local propdata = HandleEquipLogic._GenSingleMallPropData(num, targetSlot.SlotType, shopItem, prop)
              table.insert(mallProps, propdata)
              finalOperateNum = finalOperateNum - num
            end
          else
            local propdata = HandleEquipLogic._GenSingleMallPropData(finalOperateNum, targetSlot.SlotType, shopItem, prop)
            table.insert(mallProps, propdata)
          end
        end
      else
        if 0 < canPlaceNum then
          local finalOperateNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
          if 0 < finalOperateNum and targetSlot:TryFindLocationForItem(shopItem.item) then
            needSpaceNum = needSpaceNum - Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
            local curSpace = Module.ArmedForce.Field:GetMapSpaceBySlotType(targetSlot.SlotType)
            Module.ArmedForce.Field:SetMapSpaceBySlotType(targetSlot.SlotType, 0)
            local curNum = Module.ArmedForce.Field:GetMapMaxNumBySlotType(targetSlot.SlotType)
            Module.ArmedForce.Field:SetMapMaxNumBySlotType(targetSlot.SlotType, curNum - finalOperateNum)
            buyNum = buyNum - finalOperateNum
            totalBuyPrice = totalBuyPrice + finalOperateNum * singleBuyPrice
            local propdata = HandleEquipLogic._GenSingleMallPropData(finalOperateNum, targetSlot.SlotType, shopItem, prop)
            table.insert(mallProps, propdata)
          end
        else
        end
      end
    end
  end
  return mallProps, totalBuyPrice, currencyClientType
end

function HandleEquipLogic._GenSingleMallPropData(finalOperateNum, targetSlotType, shopItem, prop)
  if not Module.ArmedForce.Field:GetMapbChangedBySlotType(targetSlotType) then
    Module.ArmedForce.Field:SetMapbChangedBySlotType(targetSlotType, true)
  end
  prop.position = targetSlotType
  prop.num = finalOperateNum
  local propData = {
    prop_info = clone(prop),
    exchange_id = shopItem.exchangeId,
    exchange_type = shopItem:GetExchangeType(),
    merchant_id = shopItem.merchantId,
    prices = prop.prices
  }
  return propData
end

function HandleEquipLogic._FreshSlotType2MaxNumById(itemId)
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  for i, enum in pairs(Module.ArmedForce.Field:GetSupplySlotTypeList()) do
    if enum ~= ESlotType.Medicine then
      local maxNum = Server.InventoryServer:CalMaxNumOfItemCanPlace(itemId, {enum}) * maxStackNum or 0
      Module.ArmedForce.Field:SetMapMaxNumBySlotType(enum, maxNum)
    else
      local maxNum = maxStackNum
      Module.ArmedForce.Field:SetMapMaxNumBySlotType(enum, maxNum)
    end
  end
end

function HandleEquipLogic.DoWeaponCheapBuyBatch(assemblySelectionData, targetSlot, fCallBack)
  local targetSlotType = targetSlot.SlotType
  local curWeaponPresetData = assemblySelectionData:GetCurWeaponPresetData()
  if curWeaponPresetData and curWeaponPresetData.presetPropInfo then
    local targetGid = 0
    local targetId = curWeaponPresetData.presetPropInfo.id
    local groupID = assemblySelectionData:GetTargetGroup()
    
    local function fDoAdapterProcess()
      local slot = Server.InventoryServer:GetSlot(targetSlotType)
      local weaponItem = slot:GetEquipItem()
      if weaponItem then
        local cheapBuyItems = {}
        if curWeaponPresetData.goodsList and not table.isempty(curWeaponPresetData.goodsList) then
          for socketGUID, goods in pairs(curWeaponPresetData.goodsList) do
            local id = goods:GetItemId()
            local mainType = ItemHelperTool.GetMainTypeById(id)
            if mainType == EItemType.Adapter and socketGUID then
              local posGuid = socketGUID
              local cheapBuyItem = {
                id = id,
                num = 1,
                pos_guid = targetGid ~= 0 and posGuid or nil,
                target_gid = targetGid and targetGid ~= 0 and targetGid or nil,
                target_id = targetGid and targetGid == 0 and targetId or nil,
                target_buy_gid = targetSlotType,
                targetSlotType = ESlotType.MainContainer
              }
              logwarning("配装改枪 【应用】 购买 配件", id, ItemConfigTool.GetItemConfigById(id).Name, posGuid, targetGid)
              table.insert(cheapBuyItems, cheapBuyItem)
            end
          end
        end
        if not table.isempty(cheapBuyItems) then
          local function fDoWeaponCheapBuyBatchCallback(bSuccess)
            if bSuccess then
              logwarning("配装改枪 【应用】 购买 配件购买成功+++++++++++++")
              
              HandleEquipLogic.DoAssembleGunReq(weaponItem, curWeaponPresetData.presetPropInfo, targetSlotType, groupID, fCallBack)
            else
              logerror("配装改枪 【应用】 购买 配件购买失败 武器应用方案失败+++++++++++++")
              if fCallBack then
                fCallBack()
              end
            end
          end
          
          LogAnalysisTool.SetPresetPriceFluctuationFlowValueByStr("PresetScene", PresetScene.PresetScene_Weapon)
          Module.ComparePrice:DoCheapBuyBatch(cheapBuyItems, CSCheapBuyScene.CheapBuyScene_PresetEquipment, fDoWeaponCheapBuyBatchCallback)
        else
          HandleEquipLogic.DoAssembleGunReq(weaponItem, curWeaponPresetData.presetPropInfo, targetSlotType, groupID, fCallBack)
        end
      else
        logerror("配装改枪 【应用】 weaponItem is nil 武器应用方案失败+++++++++++++")
        if fCallBack then
          fCallBack()
        end
        return
      end
    end
    
    local function fDoReceiverProcess()
      if assemblySelectionData:GetIsDeposData() then
        targetGid = assemblySelectionData:GetRepresentativeItem().gid
        local weaponItem = Server.InventoryServer:GetItemByGid(targetGid)
        if weaponItem then
          local bIsCurItem = weaponItem:IsEquipped()
          if bIsCurItem or weaponItem.InSlot.SlotType == targetSlotType then
            fDoAdapterProcess()
          elseif ItemOperaTool.DoPlaceItem(weaponItem, targetSlot) then
            Server.InventoryServer:SyncInventoryChanged(fDoAdapterProcess)
          elseif fCallBack then
            fCallBack()
          end
        elseif fCallBack then
          fCallBack()
        end
      elseif assemblySelectionData:GetIsGoodsData() then
        local function fOnBuyWeaponCallback(bSuccess)
          if bSuccess then
            Timer.DelayCall(0.1, function()
              logwarning("配装改枪 【应用】 购买 机匣成功了+++++++++++++", targetId, ItemConfigTool.GetItemConfigById(targetId).Name)
              
              local slot = Server.InventoryServer:GetSlot(targetSlotType)
              local weaponItem = slot:GetEquipItem()
              if weaponItem and weaponItem.id == targetId then
                targetGid = weaponItem.gid
              end
              fDoAdapterProcess()
            end)
          else
            logerror("配装改枪 【应用】 购买 机匣失败了+++++++++++++", targetId, ItemConfigTool.GetItemConfigById(targetId).Name)
            if fCallBack then
              fCallBack()
            end
          end
        end
        
        local cheapBuyItem = {
          id = targetId,
          num = 1,
          targetSlotType = targetSlotType
        }
        logwarning("配装改枪 【应用】 购买 机匣", targetId, ItemConfigTool.GetItemConfigById(targetId).Name)
        LogAnalysisTool.SetPresetPriceFluctuationFlowValueByStr("PresetScene", PresetScene.PresetScene_Weapon)
        Module.ComparePrice:DoCheapBuyBatch({cheapBuyItem}, CSCheapBuyScene.CheapBuyScene_PresetEquipment, fOnBuyWeaponCallback)
      end
    end
    
    fDoReceiverProcess()
  elseif fCallBack then
    fCallBack()
  end
end

function HandleEquipLogic.DoAssembleGunReq(gun, presetPropInfo, targetSlotType, groupID, fCallBack)
  local lhs, rhs
  local curPropInfo = gun:GetRawPropInfo()
  lhs = WeaponAssemblyTool.PropInfo_To_Desc(curPropInfo)
  rhs = WeaponAssemblyTool.PropInfo_To_Desc(presetPropInfo)
  local bEqual = WeaponHelperTool.CompareWeaponDescription(lhs, rhs, EModularWeaponDescCompare.SolutionCompare)
  if bEqual then
    logwarning("配装改枪 原武器和改装方案一致，无需请求改枪")
    if fCallBack then
      fCallBack()
    end
  else
    local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
    local bSuccess, newPropInfos = Module.Gunsmith:LinkWeaponDescriptionNodeGUIDFormPropInfos({curPropInfo}, {presetPropInfo}, groupId, false, false)
    if bSuccess then
      local presetWeaponPropInfo = newPropInfos[1]
      
      local function DebugPartInfo(propInfo, slot)
        logwarning("配装改枪 【应用】 遍历配件 配件", propInfo.id, ItemConfigTool.GetItemConfigById(propInfo.id).Name, propInfo.gid, slot)
        for _, child in ipairs(propInfo.components) do
          DebugPartInfo(child.prop_data, child.slot)
        end
      end
      
      logwarning("配装改枪 遍历配件 【应用】 最后改枪的prop=============================================================================>", ItemConfigTool.GetItemConfigById(presetWeaponPropInfo.id).Name)
      DebugPartInfo(presetWeaponPropInfo)
      
      local function fOnResCallback(result)
        logwarning("配装改枪 【应用】 改枪回包!!! ", result)
        if fCallBack then
          fCallBack()
        end
      end
      
      local dataType = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and 2 or 0
      Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(presetWeaponPropInfo, fOnResCallback, nil, nil, 0, nil, nil, nil, false, dataType)
    end
  end
end

function HandleEquipLogic.DoUnEquipItemLocally(item, targetSlot)
  if not item or not targetSlot then
    return false
  end
  targetSlot:RemoveItem(item)
end

function HandleEquipLogic.DoPlaceItemLocally(item, targetSlot)
  if not item or not targetSlot then
    return false
  end
  local oldItem = targetSlot:GetEquipItem()
  if oldItem then
    HandleEquipLogic.DoUnEquipItemLocally(oldItem, targetSlot)
  end
  Server.InventoryServer:AddItemToList(item, targetSlot)
  targetSlot:AddItem(item)
end

function HandleEquipLogic.DoBatchFetchAdapterList(weapon)
  if weapon then
    local propInfo = weapon:GetRawPropInfo()
    if propInfo then
      local adapterIds = WeaponAssemblyTool.GetItemIDsByPropInfo(propInfo, true, true, true)
      if not table.isempty(adapterIds) then
        local recId, k = table.find(adapterIds, function(v, k)
          return ItemHelperTool.GetMainTypeById(v) == EItemType.Receiver
        end)
        if recId then
          local presetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(recId)
          if presetId then
            adapterIds[k] = presetId
          else
            table.remove(adapterIds, k)
          end
        end
        Server.AuctionServer:DoBatchFetchSaleList(adapterIds)
      end
    end
  end
end

function HandleEquipLogic.DoSelectArmorDurability(curSelectedSelectionData, curProcessSlotType, caller, fCheapBuyBatchCallBack, fCloseCallback)
  if curSelectedSelectionData then
    local groupID = Server.ArmedForceServer:GetCurSlotGroupId()
    if groupID == ESlotGroup.Player then
      LogAnalysisTool.DoSendArmedForceRecommendOutfitClickFlowLog(curSelectedSelectionData.itemId, 1)
    elseif groupID == ESlotGroup.OutFit then
      LogAnalysisTool.DoSendArmedForceRecommendOutfitClickFlowLog(curSelectedSelectionData.itemId, 2)
    end
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyArmorPurchaseWindow, nil, caller, curSelectedSelectionData, curProcessSlotType, fCheapBuyBatchCallBack, fCloseCallback)
  else
    logerror("HandleEquipLogic.DoSelectArmorDurability selectItem is nil", curSelectedSelectionData.itemId)
  end
end

return HandleEquipLogic
