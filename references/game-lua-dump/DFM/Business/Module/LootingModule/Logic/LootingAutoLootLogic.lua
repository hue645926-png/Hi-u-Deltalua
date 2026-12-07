-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic
-- Debug sources: @LootingAutoLootLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingAutoLootLogic = {}

-- Original source @LootingAutoLootLogic.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:TryAutoLoot].<upvalue:getServer>
LootingAutoLootLogic.TryAutoLoot = function()
  return Server.LootingServer
end

-- Original source @LootingAutoLootLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:StartAutoLoot].<upvalue:getField>
LootingAutoLootLogic.StartAutoLoot = function()
  return Module.Looting.Field
end

-- Original source @LootingAutoLootLogic.lua, lines 52-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:StartAutoLoot]
LootingAutoLootLogic.StartAutoLoot__L52_80 = function()
  if not ItemOperaTool.IsAutoLootEnabled() then
    return
  end
  if getField().bInAutoLootState then
    return
  end
  local lootObjType = getServer():GetCurrentInteractorType()
  if not lootObjType then
    return
  end
  LootingAutoLootLogic.bHasFindItemFitSingleGridPrice = false
  if not LootingAutoLootLogic.HasItemToAutoLoot() then
    if not LootingAutoLootLogic.bHasFindItemFitSingleGridPrice then
      Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.NoItemFitSingleGridPrice)
    else
      Module.CommonTips:ShowSimpleTip(LootingConfig.Loc.FailToStartAutoLoot)
    end
    return
  end
  loginfo("LootingAutoLootLogic.StartAutoLoot")
  getField().bInAutoLootState = true
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnClientNotifyPickupDeadbodyCurrency:Add(LootingAutoLootLogic._OnClientNotifyPickupDeadbodyCurrency)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnItemMoveResult:Add(LootingAutoLootLogic._OnItemMoveResult)
  getServer().Events.evtLootingItemPreMove:AddListener(LootingAutoLootLogic._OnLootingItemPreMove)
  LuaTickController:Get():RegisterTick(LootingAutoLootLogic)
  trycall(LootingConfig.Events.evtAutoLootStateChange.Invoke, LootingConfig.Events.evtAutoLootStateChange, true)
  Facade.SoundManager:PlayUIAudioEvent("UI_Loot_All_Pickup_Start")
end

-- Original source @LootingAutoLootLogic.lua, lines 82-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:StopAutoLoot]
LootingAutoLootLogic.StopAutoLoot = function(tips)
  if not getField().bInAutoLootState then
    return
  end
  loginfo("LootingAutoLootLogic.StopAutoLoot", tips)
  getField().bInAutoLootState = false
  LootingAutoLootLogic.AccumulatedTime = 0
  LootingAutoLootLogic.HasCheckEquipItemGid = {}
  LootingAutoLootLogic.HasCheckPickupItemGid = {}
  LootingAutoLootLogic.CurrentWaitCmdGid = 0
  LootingAutoLootLogic.CurrentWaitItemGid = nil
  LootingAutoLootLogic.UpdateInterval = LootingConfig.AutoLootCheckInterval
  if LootingAutoLootLogic.DelayStopTimerHandle then
    Timer.CancelDelay(LootingAutoLootLogic.DelayStopTimerHandle)
    LootingAutoLootLogic.DelayStopTimerHandle = nil
  end
  LootingAutoLootLogic.CancelWaitServerTimer()
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnClientNotifyPickupDeadbodyCurrency:Remove(LootingAutoLootLogic._OnClientNotifyPickupDeadbodyCurrency)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnItemMoveResult:Remove(LootingAutoLootLogic._OnItemMoveResult)
  getServer().Events.evtLootingItemPreMove:RemoveListener(LootingAutoLootLogic._OnLootingItemPreMove)
  LuaTickController:Get():RemoveTick(LootingAutoLootLogic)
  if tips then
    Module.CommonTips:ShowSimpleTip(tips)
  end
  trycall(LootingConfig.Events.evtAutoLootStateChange.Invoke, LootingConfig.Events.evtAutoLootStateChange, false)
  Facade.SoundManager:PlayUIAudioEvent("UI_Loot_All_Pickup_End")
end

-- Original source @LootingAutoLootLogic.lua, lines 110-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:Update]
LootingAutoLootLogic.Update = function(self, delta)
  LootingAutoLootLogic.AccumulatedTime = LootingAutoLootLogic.AccumulatedTime + delta
  if LootingAutoLootLogic.AccumulatedTime < LootingAutoLootLogic.UpdateInterval then
    return
  end
  LootingAutoLootLogic.UpdateInterval = LootingConfig.AutoLootCheckInterval
  LootingAutoLootLogic.AccumulatedTime = 0
  if LootingAutoLootLogic.TryAutoLoot() then
    if LootingAutoLootLogic.DelayStopTimerHandle then
      Timer.CancelDelay(LootingAutoLootLogic.DelayStopTimerHandle)
      LootingAutoLootLogic.DelayStopTimerHandle = nil
    end
    return
  end
  if not LootingAutoLootLogic.DelayStopTimerHandle then
    LootingAutoLootLogic.DelayStopTimerHandle = Timer.DelayCall(LootingConfig.DelayStopAutoLootInterval, LootingAutoLootLogic.StopAutoLoot, nil, LootingConfig.Loc.FinishAutoLoot)
  end
end

-- Original source @LootingAutoLootLogic.lua, lines 129-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:TryAutoLoot]
LootingAutoLootLogic.TryAutoLoot__L129_189 = function(bOnlyTest)
  bOnlyTest = setdefault(bOnlyTest, false)
  local lootObjType = getServer():GetCurrentInteractorType()
  if not lootObjType then
    LootingAutoLootLogic.StopAutoLoot(LootingConfig.Loc.BreakAutoLoot)
    return false
  end
  local lootObj = getServer():GetCurrentInteractingBox()
  if lootObjType == EGamePickupType.NearbyDeadBody then
    if LootingAutoLootLogic.TryPickupCurrency(lootObj, bOnlyTest) then
      return true
    end
    for _, slotType in ipairs(equipmentSlotsToCheck) do
      if LootingAutoLootLogic.TryEquipItemInSlot(slotType, ESlotGroup.DeadBody, bOnlyTest) then
        return true
      end
    end
    for _, slotType in ipairs(containerSlotsToCheck) do
      if LootingAutoLootLogic.TryEquipItemInSlot(slotType, ESlotGroup.DeadBody, bOnlyTest) then
        return true
      end
    end
    for _, slotType in ipairs(equipmentSlotsToCheck) do
      if LootingAutoLootLogic.TryPickupItemInSlot(slotType, ESlotGroup.DeadBody, bOnlyTest) then
        return true
      end
    end
    for _, slotType in ipairs(containerSlotsToCheck) do
      if LootingAutoLootLogic.TryPickupItemInSlot(slotType, ESlotGroup.DeadBody, bOnlyTest) then
        return true
      end
    end
  elseif lootObjType == EGamePickupType.DropContainer then
    local slotType = getServer():GetSlotTypeByDropContainer(lootObj)
    if LootingAutoLootLogic.TryEquipItemInSlot(slotType, ESlotGroup.Nearby, bOnlyTest) then
      return true
    end
    local containerSlotType = slotType * 1000 + 1
    if LootingAutoLootLogic.TryEquipItemInSlot(containerSlotType, ESlotGroup.Nearby, bOnlyTest) then
      return true
    end
    if LootingAutoLootLogic.TryPickupItemInSlot(containerSlotType, ESlotGroup.Nearby, bOnlyTest) then
      return true
    end
  elseif lootObjType == EGamePickupType.SceneBox then
    if LootingAutoLootLogic.TryEquipItemInSlot(ESlotType.NearbyContainer, ESlotGroup.Nearby, bOnlyTest) then
      return true
    end
    if LootingAutoLootLogic.TryPickupItemInSlot(ESlotType.NearbyContainer, ESlotGroup.Nearby, bOnlyTest) then
      return true
    end
  elseif lootObjType == EGamePickupType.NearbyPickups then
    if LootingAutoLootLogic.TryEquipItemInSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby, bOnlyTest) then
      return true
    end
    if LootingAutoLootLogic.TryPickupItemInSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby, bOnlyTest) then
      return true
    end
  end
  return false
end

-- Original source @LootingAutoLootLogic.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:HasItemToAutoLoot]
LootingAutoLootLogic.HasItemToAutoLoot = function()
  return LootingAutoLootLogic.TryAutoLoot(true)
end

-- Original source @LootingAutoLootLogic.lua, lines 195-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:TryPickupCurrency]
LootingAutoLootLogic.TryPickupCurrency = function(deadbody, bOnlyTest)
  bOnlyTest = setdefault(bOnlyTest, false)
  if deadbody:GetDeadbodyCurrency() > 0 then
    if bOnlyTest then
      return true
    end
    local invMgr = getServer():GetCharacterInventoryMgr()
    invMgr:ReqPickupCurrency(deadbody)
    LootingAutoLootLogic.PickupCurrencyDeadbody = deadbody
    LootingAutoLootLogic.PauseAutoLoot()
    return true
  end
  return false
end

-- Original source @LootingAutoLootLogic.lua, lines 210-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:CheckItemHasBeenMarkedEquipped]
LootingAutoLootLogic.CheckItemHasBeenMarkedEquipped = function(item, bOnlyTest)
  if not item:IsSearched() then
    return false
  end
  if item and item.InSlot and (item.InSlot.SlotType == ESlotType.ChestHanging or item.InSlot.SlotType == ESlotType.Bag) then
    local selfEquipSlot = Server.InventoryServer:GetSlot(item.InSlot.SlotType, getServer():GetSelfSlotGroup())
    if LootingAutoLootLogic.DoSomethingSafely(function()
      return ItemOperaTool.CheckTriggerReplaceShell(item, selfEquipSlot)
    end) then
      return true
    end
  end
  if (bOnlyTest or not LootingAutoLootLogic.HasCheckEquipItemGid[item.gid]) and (item.itemMainType == EItemType.Receiver or item.itemMainType == EItemType.Equipment) then
    return true
  end
end

-- Original source @LootingAutoLootLogic.lua, lines 229-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:CheckShouldEquipItem]
LootingAutoLootLogic.CheckShouldEquipItem = function(objEquipItem)
  if not objEquipItem then
    return false
  end
  if not objEquipItem:IsSearched() then
    return false
  end
  return LootingAutoLootLogic.DoSomethingSafely(function()
    if objEquipItem.itemMainType == EItemType.Equipment then
      local slotType = EEquipmentTypeToSlotType[objEquipItem.itemSubType]
      local selfEquipSlot = Server.InventoryServer:GetSlot(slotType, getServer():GetSelfSlotGroup())
      local selfEquipItem = selfEquipSlot and selfEquipSlot:GetEquipItem()
      if not selfEquipItem and LootingAutoLootLogic.CheckSingleGridPrice(objEquipItem) then
        return true
      end
      if objEquipItem.itemSubType == EEquipmentType.Helmet or objEquipItem.itemSubType == EEquipmentType.BreastPlate then
        if ItemOperaTool.CheckTriggerReplaceArmor(objEquipItem, selfEquipSlot) then
          return true
        end
      elseif ItemOperaTool.CheckTriggerReplaceShell(objEquipItem, selfEquipSlot) then
        return true
      end
    elseif Server.InventoryServer:GetEquipmentEmptySlot(objEquipItem) and LootingAutoLootLogic.CheckSingleGridPrice(objEquipItem) then
      return true
    end
    return false
  end)
end

-- Original source @LootingAutoLootLogic.lua, lines 263-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:TryEquipItemInSlot]
LootingAutoLootLogic.TryEquipItemInSlot = function(slotType, slotGroup, bOnlyTest)
  bOnlyTest = setdefault(bOnlyTest, false)
  local slot = Server.InventoryServer:GetSlot(slotType, slotGroup)
  local items
  if slot:IsEquipableSlot() then
    items = slot:GetItems_RefConst()
  else
    items = slot:GetOrderedItems()
  end
  for _, item in ipairs(items) do
    if LootingAutoLootLogic.CheckItemHasBeenMarkedEquipped(item, bOnlyTest) then
      if not bOnlyTest then
        LootingAutoLootLogic.HasCheckEquipItemGid[item.gid] = true
      end
      if LootingAutoLootLogic.CheckShouldEquipItem(item) then
        if bOnlyTest then
          loginfo("LootingAutoLootLogic.TryEquipItemInSlot pass the check", item.name, item.gid)
          return true
        end
        if bShowAutoLootTips then
          if slot:IsEquipableSlot() then
            Module.CommonTips:ShowSimpleTip(string.format("%s槽位中的%s通过了检查，向服务器请求装备", slot:GetSlotName(), item.name))
          else
            Module.CommonTips:ShowSimpleTip(string.format("%s网格中的%s通过了检查，向服务器请求装备", slot:GetSlotName(), item.name))
          end
        end
        LootingAutoLootLogic.HasCheckEquipItemGid[item.gid] = true
        if LootingAutoLootLogic.DoSomethingSafely(function()
          return Module.Looting:DoEquipItem(item, item.itemMainType ~= EItemType.Receiver, false)
        end) then
          LootingAutoLootLogic.CurrentWaitCmdGid = getServer().lastSendCmdGid
          LootingAutoLootLogic.CurrentWaitItemGid = item.gid
          LootingAutoLootLogic.PauseAutoLoot()
          loginfo("LootingAutoLootLogic.TryEquipItemInSlot succeed to request to equip", item.name, item.gid, LootingAutoLootLogic.CurrentWaitCmdGid)
        else
          loginfo("LootingAutoLootLogic.TryEquipItemInSlot fail to request to equip", item.name, item.gid)
        end
      elseif not bOnlyTest then
        loginfo("LootingAutoLootLogic.TryEquipItemInSlot fail to pass check", item.name, item.gid)
        if bShowAutoLootTips then
          if slot:IsEquipableSlot() then
            Module.CommonTips:ShowSimpleTip(string.format("%s槽位中的%s未通过检查", slot:GetSlotName(), item.name))
          else
            Module.CommonTips:ShowSimpleTip(string.format("%s网格中的%s未通过检查", slot:GetSlotName(), item.name))
          end
        end
      end
      if not bOnlyTest then
        return true
      end
    end
  end
  return false
end

-- Original source @LootingAutoLootLogic.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:CheckItemHasBeenMarkedPickuped]
LootingAutoLootLogic.CheckItemHasBeenMarkedPickuped = function(item, bOnlyTest)
  return (bOnlyTest or not LootingAutoLootLogic.HasCheckPickupItemGid[item.gid]) and item:IsSearched()
end

-- Original source @LootingAutoLootLogic.lua, lines 325-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:CheckShouldPickupItem]
LootingAutoLootLogic.CheckShouldPickupItem = function(item)
  if not item then
    return false
  end
  if not item:IsSearched() then
    return false
  end
  if not LootingAutoLootLogic.CheckSingleGridPrice(item) then
    return false
  end
  return LootingAutoLootLogic.DoSomethingSafely(function()
    if item.InSlot and item.InSlot:IsEquipChestAndBagSlot() then
      local slot = item.InSlot:GetContainerSlot()
      if slot and slot:GetItemsNum() > 0 then
        return false
      end
    end
    if LootingOperaLogic.GetItemAvaiableCarrySlot(item, getServer():GetSelfSlotGroup()) then
      return true
    end
    return false
  end)
end

-- Original source @LootingAutoLootLogic.lua, lines 350-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:TryPickupItemInSlot]
LootingAutoLootLogic.TryPickupItemInSlot = function(slotType, slotGroup, bOnlyTest)
  bOnlyTest = setdefault(bOnlyTest, false)
  local slot = Server.InventoryServer:GetSlot(slotType, slotGroup)
  local items
  if slot:IsEquipableSlot() then
    items = slot:GetItems_RefConst()
  else
    items = slot:GetOrderedItems()
  end
  for _, item in ipairs(items) do
    if LootingAutoLootLogic.CheckItemHasBeenMarkedPickuped(item, bOnlyTest) then
      if not bOnlyTest then
        LootingAutoLootLogic.HasCheckPickupItemGid[item.gid] = true
      end
      if LootingAutoLootLogic.CheckShouldPickupItem(item) then
        if bOnlyTest then
          loginfo("LootingAutoLootLogic.TryPickupItemInSlot pass the check", item.name, item.gid)
          return true
        end
        if bShowAutoLootTips then
          if slot:IsEquipableSlot() then
            Module.CommonTips:ShowSimpleTip(string.format("%s槽位中的%s通过了检查，向服务器请求拾取", slot:GetSlotName(), item.name))
          else
            Module.CommonTips:ShowSimpleTip(string.format("%s网格中的%s通过了检查，向服务器请求拾取", slot:GetSlotName(), item.name))
          end
        end
        if LootingAutoLootLogic.DoSomethingSafely(function()
          return Module.Looting:DoQuickLootItem(item, getServer():GetSelfSlotGroup(), true, false, false)
        end) then
          LootingAutoLootLogic.CurrentWaitCmdGid = getServer().lastSendCmdGid
          LootingAutoLootLogic.CurrentWaitItemGid = item.gid
          LootingAutoLootLogic.PauseAutoLoot()
          loginfo("LootingAutoLootLogic.TryPickupItemInSlot succeed to request to pickup", item.name, item.gid, LootingAutoLootLogic.CurrentWaitCmdGid)
        else
          loginfo("LootingAutoLootLogic.TryPickupItemInSlot fail to request to pickup", item.name, item.gid)
        end
      elseif not bOnlyTest then
        loginfo("LootingAutoLootLogic.TryPickupItemInSlot fail to pass check", item.name, item.gid)
        if bShowAutoLootTips then
          if slot:IsEquipableSlot() then
            Module.CommonTips:ShowSimpleTip(string.format("%s槽位中的%s未通过检查", slot:GetSlotName(), item.name))
          else
            Module.CommonTips:ShowSimpleTip(string.format("%s网格中的%s未通过检查", slot:GetSlotName(), item.name))
          end
        end
      end
      if not bOnlyTest then
        return true
      end
    end
  end
  return false
end

-- Original source @LootingAutoLootLogic.lua, lines 406-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:CheckSingleGridPrice]
LootingAutoLootLogic.CheckSingleGridPrice = function(item)
  local bResult = Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(item) * item.num / (item.length * item.width) > getField():GetAutoPickupPriceThreshold()
  if bResult and not LootingAutoLootLogic.bHasFindItemFitSingleGridPrice then
    LootingAutoLootLogic.bHasFindItemFitSingleGridPrice = true
  end
  return bResult
end

-- Original source @LootingAutoLootLogic.lua, lines 414-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:PauseAutoLoot]
LootingAutoLootLogic.PauseAutoLoot = function()
  LuaTickController:Get():RemoveTick(LootingAutoLootLogic)
  LootingAutoLootLogic.CancelWaitServerTimer()
  LootingAutoLootLogic.WaitServerTimerHandle = Timer.DelayCall(LootingConfig.MaxWaitServerSec, LootingAutoLootLogic._OnLootTimeOut)
end

-- Original source @LootingAutoLootLogic.lua, lines 420-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:ContinueAutoLoot]
LootingAutoLootLogic.ContinueAutoLoot = function()
  LootingAutoLootLogic.PickupCurrencyDeadbody = nil
  LootingAutoLootLogic.AccumulatedTime = 0
  LootingAutoLootLogic.CurrentWaitCmdGid = 0
  LootingAutoLootLogic.CurrentWaitItemGid = nil
  LootingAutoLootLogic.UpdateInterval = LootingConfig.AutoLootLootInterval
  LootingAutoLootLogic.CancelWaitServerTimer()
  LuaTickController:Get():RegisterTick(LootingAutoLootLogic)
end

-- Original source @LootingAutoLootLogic.lua, lines 430-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:CancelWaitServerTimer]
LootingAutoLootLogic.CancelWaitServerTimer = function()
  if LootingAutoLootLogic.WaitServerTimerHandle then
    Timer.CancelDelay(LootingAutoLootLogic.WaitServerTimerHandle)
    LootingAutoLootLogic.WaitServerTimerHandle = nil
  end
end

-- Original source @LootingAutoLootLogic.lua, lines 437-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:DoSomethingSafely]
LootingAutoLootLogic.DoSomethingSafely = function(func, ...)
  ItemMoveCmd.ENABLE_PREBEHAVE = false
  ItemMoveCmd.ENABLE_CHECK_FOR_AUTOLOOT = false
  ItemSlot.ENABLE_CHECK_FOR_AUTOLOOT = false
  local res = false
  trycall(function()
    res = func()
  end)
  ItemMoveCmd.ENABLE_PREBEHAVE = true
  ItemMoveCmd.ENABLE_CHECK_FOR_AUTOLOOT = true
  ItemSlot.ENABLE_CHECK_FOR_AUTOLOOT = true
  return res
end

-- Original source @LootingAutoLootLogic.lua, lines 452-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:_OnLootingItemPreMove]
LootingAutoLootLogic.OnLootingItemPreMove = function(itemMoveInfos)
  local selfSlotGroup = getServer():GetSelfSlotGroup()
  for _, itemMoveInfo in pairs(itemMoveInfos) do
    if itemMoveInfo.item.gid == LootingAutoLootLogic.CurrentWaitItemGid then
      loginfo("LootingAutoLootLogic._OnLootingItemPreMove continue batch loot")
      LootingAutoLootLogic.ContinueAutoLoot()
    end
    local itemSlot = itemMoveInfo.NewLoc and itemMoveInfo.NewLoc.ItemSlot
    if itemSlot and itemSlot:GetSlotGroup() == selfSlotGroup and itemSlot:IsEquipChestAndBagSlot() then
      local slot = Server.InventoryServer:GetSlot(itemSlot.SlotType, selfSlotGroup)
      if slot and slot:GetEquipItem() then
        loginfo(string.format("LootingAutoLootLogic._OnLootingItemPreMove slotType=%d refreshed, reset HasCheckPickupItemGid", itemSlot.SlotType))
        LootingAutoLootLogic.HasCheckPickupItemGid = {}
      end
    end
  end
  if not table.isempty(LootingAutoLootLogic.HasCheckPickupItemGid) then
    local lootObjType = getServer():GetCurrentInteractorType()
    local slotGroup
    
    local function func(slotType)
      local slot = Server.InventoryServer:GetSlot(slotType, slotGroup)
      local item = slot and slot:GetEquipItem()
      local itemGid = item and item.gid or 0
      if LootingAutoLootLogic.HasCheckPickupItemGid[itemGid] then
        local containerSlot = slot:GetContainerSlot()
        if containerSlot and containerSlot:GetItemsNum() == 0 then
          LootingAutoLootLogic.HasCheckPickupItemGid[itemGid] = nil
        end
      end
    end
    
    if lootObjType == EGamePickupType.NearbyDeadBody then
      slotGroup = ESlotGroup.DeadBody
    elseif lootObjType == EGamePickupType.DropContainer then
      slotGroup = ESlotGroup.Nearby
    end
    if slotGroup then
      func(ESlotType.ChestHanging)
      func(ESlotType.Bag)
    end
  end
end

-- Original source @LootingAutoLootLogic.lua, lines 496-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:_OnClientNotifyPickupDeadbodyCurrency]
LootingAutoLootLogic.OnClientNotifyPickupDeadbodyCurrency = function(deadBody)
  if LootingAutoLootLogic.PickupCurrencyDeadbody == deadBody then
    loginfo("LootingAutoLootLogic._OnClientNotifyPickupDeadbodyCurrency continue batch loot")
    LootingAutoLootLogic.ContinueAutoLoot()
  end
end

-- Original source @LootingAutoLootLogic.lua, lines 503-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:_OnItemMoveResult]
LootingAutoLootLogic.OnItemMoveResult = function(cmdGid, moveResult)
  if cmdGid == LootingAutoLootLogic.CurrentWaitCmdGid and moveResult ~= EItemMoveResult.EItemMoveResult_Success then
    loginfo("LootingAutoLootLogic._OnItemMoveResult continue batch loot")
    LootingAutoLootLogic.ContinueAutoLoot()
  end
end

-- Original source @LootingAutoLootLogic.lua, lines 511-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingAutoLootLogic][string:_OnLootTimeOut]
LootingAutoLootLogic.OnLootTimeOut = function()
  LootingAutoLootLogic.StopAutoLoot(LootingConfig.Loc.BreakAutoLootDueToNet)
end

return LootingAutoLootLogic
