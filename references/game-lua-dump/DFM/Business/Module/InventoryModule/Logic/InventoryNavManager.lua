-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.Logic.InventoryNavManager
-- Debug sources: @InventoryNavManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryNavManager = {}

-- Original source @InventoryNavManager.lua, lines 24-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager].<metatable>[string:__index]
InventoryNavManager.index = function(t, key)
  local value = rawget(t, key)
  if value and value.itemSlot and value.itemSlot.SlotType == key and not hasdestroy(value) then
    return value
  else
    rawset(t, key, nil)
    return nil
  end
end

-- Original source @InventoryNavManager.lua, lines 50-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:Reset]
InventoryNavManager.Reset = function()
  logwarning("InventoryNavManager.Reset()")
  InventoryNavManager.allInvSlotView = {}
  InventoryNavManager.deadBodyView = {}
  InventoryNavManager.nearbyView = {}
  InventoryNavManager.equipNavGroup = nil
  InventoryNavManager.backpackNavGroup = nil
  InventoryNavManager.warehouseOptionTabNavGroup = nil
  InventoryNavManager.warehouseNavGroup = nil
  InventoryNavManager.deadBodyNavGroup = nil
  InventoryNavManager.litterNavGroup = nil
  InventoryNavManager.nearbyNavGroup = nil
  InventoryNavManager.discardNavGroup = nil
  InventoryNavManager.DIYPanelNavGroup = nil
  InventoryNavManager.equipPanel = nil
  InventoryNavManager.backpackPanel = nil
  InventoryNavManager.MainContainerBtn = nil
  InventoryNavManager.warehouseWithTabPanel = nil
  InventoryNavManager.warehouseTabPanel = nil
  InventoryNavManager.warehousePanel = nil
  InventoryNavManager.deadbodyPanel = nil
  InventoryNavManager.litterPanel = nil
  InventoryNavManager.DIYPanel = nil
  InventoryNavManager.defaultNavTarget = nil
  InventoryNavManager.bIsQuickCarry = false
  InventoryNavManager.bEnableScrollToItem = true
  InventoryNavManager._CurrentFocusItemView = nil
  InventoryNavManager._CurrentDragItemView = nil
  InventoryNavManager._DragEndCleanupContext = nil
  InventoryNavManager.nextTargetItem = nil
  InventoryNavManager.pickUpType = nil
  InventoryNavManager.interactors = nil
  InventoryNavManager._bPendingNearbyLitterDefaultFocus = false
  if InventoryNavManager._checkTimerHandle then
    InventoryNavManager._checkTimerHandle:Stop()
    InventoryNavManager._checkTimerHandle = nil
  end
  if InventoryNavManager._delayFocusTimerHandle then
    InventoryNavManager._delayFocusTimerHandle:Stop()
    InventoryNavManager._delayFocusTimerHandle = nil
  end
  if InventoryNavManager._litterFocusRetryTimerHandle then
    InventoryNavManager._litterFocusRetryTimerHandle:Stop()
    InventoryNavManager._litterFocusRetryTimerHandle = nil
  end
  InventoryNavManager._SimulateDropItemShortcut = nil
end

-- Original source @InventoryNavManager.lua, lines 133-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:SetCurrentDragItem]
InventoryNavManager.SetCurrentDragItem = function(targetItem)
  if targetItem == nil then
    InventoryNavManager._CurrentDragItemView = nil
    return
  end
  InventoryNavManager._CurrentDragItemView = makeweak(targetItem)
end

-- Original source @InventoryNavManager.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:GetCurrentDragItem]
InventoryNavManager.GetCurrentDragItem = function()
  return getfromweak(InventoryNavManager._CurrentDragItemView)
end

-- Original source @InventoryNavManager.lua, lines 145-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:MarkDragEndCleanupContext]
InventoryNavManager.MarkDragEndCleanupContext = function(rotateItemShortcut)
  InventoryNavManager._DragEndCleanupContext = {rotateItemShortcut = rotateItemShortcut}
end

-- Original source @InventoryNavManager.lua, lines 151-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:ConsumeDragEndCleanup]
InventoryNavManager.ConsumeDragEndCleanup = function(operation)
  local dragEndCleanupContext = InventoryNavManager._DragEndCleanupContext
  InventoryNavManager._DragEndCleanupContext = nil
  if not dragEndCleanupContext then
    return
  end
  if not IsHD() then
    InventoryNavManager.SetCurrentDragItem(nil)
    return
  end
  Module.Inventory:SetIsYMode(false)
  UDFNavigationSelectorBase.SetForceHideSelectorRoot(false)
  Module.Inventory.Config.Events.evtWarehouseEquipSlotViewOnDrop:Invoke(operation)
  Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
  Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(false)
  if WidgetUtil.IsGamepad() then
    Module.Inventory.Config.Events.evtShouldUseItemOnDraggingSummary:Invoke(false)
  end
  local rotateItemShortcut = dragEndCleanupContext.rotateItemShortcut
  if rotateItemShortcut then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:RemoveDisplayActoinBingingForHandle(rotateItemShortcut)
  end
  InventoryNavManager.SetCurrentDragItem(nil)
end

-- Original source @InventoryNavManager.lua, lines 186-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:SetCurrentFocusItemView]
InventoryNavManager.SetCurrentFocusItemView = function(targetItem)
  if targetItem == nil then
    InventoryNavManager._CurrentFocusItemView = nil
    return
  end
  InventoryNavManager._CurrentFocusItemView = makeweak(targetItem)
end

-- Original source @InventoryNavManager.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:GetCurrentFocusItemView]
InventoryNavManager.GetCurrentFocusItemView = function()
  return getfromweak(InventoryNavManager._CurrentFocusItemView)
end

-- Original source @InventoryNavManager.lua, lines 198-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:SetCurrentFocusEquipSlotView]
InventoryNavManager.SetCurrentFocusEquipSlotView = function(targetSlotView)
  if targetSlotView == nil then
    InventoryNavManager._CurrentFocusEquipSlotView = nil
    return
  end
  InventoryNavManager._CurrentFocusEquipSlotView = makeweak(targetSlotView)
end

-- Original source @InventoryNavManager.lua, lines 206-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:SetSwitchCabinetBtn]
InventoryNavManager.SetSwitchCabinetBtn = function(targetBtn)
  if targetBtn == nil then
    InventoryNavManager._SwitchCabinetBtn = nil
    return
  end
  InventoryNavManager._SwitchCabinetBtn = makeweak(targetBtn)
end

-- Original source @InventoryNavManager.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:GetCurrentSwitchCabinetBtn]
InventoryNavManager.GetCurrentSwitchCabinetBtn = function()
  return getfromweak(InventoryNavManager._SwitchCabinetBtn)
end

-- Original source @InventoryNavManager.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:GetCurrentFocusCRSpecialCabinetPanelItem]
InventoryNavManager.GetCurrentFocusCRSpecialCabinetPanelItem = function()
  return getfromweak(InventoryNavManager._CurrentFocusCRSpecialCabinetPanelItem)
end

-- Original source @InventoryNavManager.lua, lines 222-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:SetCurrentFocusCRSpecialCabinetPanelItem]
InventoryNavManager.SetCurrentFocusCRSpecialCabinetPanelItem = function(targetSlotView)
  if targetSlotView == nil then
    InventoryNavManager._CurrentFocusCRSpecialCabinetPanelItem = nil
    return
  end
  InventoryNavManager._CurrentFocusCRSpecialCabinetPanelItem = makeweak(targetSlotView)
end

-- Original source @InventoryNavManager.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:GetCurrentFocusEquipSlotView]
InventoryNavManager.GetCurrentFocusEquipSlotView = function()
  return getfromweak(InventoryNavManager._CurrentFocusEquipSlotView)
end

-- Original source @InventoryNavManager.lua, lines 241-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusToDefaultFocusPoint]
InventoryNavManager.FocusToDefaultFocusPoint = function(byItemMove)
  byItemMove = setdefault(byItemMove, false)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  local InvSlotViewType = Module.Inventory:GetInvSlotViewType()
  if (ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel()) and InventoryNavManager.DIYPanelNavGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(InventoryNavManager.DIYPanelNavGroup)
    return true
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if Module.Inventory.Field:GetIsInKeyChainManagement() then
      return false
    end
    if InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Default or InvSlotViewType == Module.Inventory.Config.EInvSlotViewType.Assembly_QuickOperation then
      local bIsRental = Server.ArmedForceServer:CheckIsRentalStatus()
      if bIsRental then
        if not InventoryNavManager.FocusFirstItemBySlotView(InventoryNavManager.allInvSlotView[ESlotType.MainContainer]) then
          InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.ChestHanging])
        end
        return true
      end
      if InventoryNavManager.allInvSlotView[ESlotType.ChestHanging] and InventoryNavManager.backpackNavGroup then
        InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.ChestHanging])
        return true
      end
    end
  else
    if byItemMove then
      InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.ChestHanging])
      return false
    end
    if InventoryNavManager.CheckIsSearchingDeadBody() then
      InventoryNavManager.FocusWithTimer(InventoryNavManager.deadBodyView[ESlotType.MainWeaponLeft], 0.25)
      return true
    else
      local TragetPanel = InventoryNavManager.CheckIsSearchinLitter()
      if TragetPanel and InventoryNavManager.litterNavGroup then
        InventoryNavManager._bPendingNearbyLitterDefaultFocus = true
        InventoryNavManager.TryFocusFirstItemInNearbyLitterWithRetry(TragetPanel)
        return true
      else
        local targetSlotView
        for i, slotView in pairs(InventoryNavManager.nearbyView) do
          if slotView and slotView.itemSlot then
            targetSlotView = slotView
            break
          end
        end
        if InventoryNavManager.nearbyView and InventoryNavManager.litterNavGroup then
          InventoryNavManager._bPendingNearbyLitterDefaultFocus = true
          InventoryNavManager.TryFocusFirstItemInNearbyLitterWithRetry(targetSlotView)
          return true
        end
      end
    end
    InventoryNavManager._bPendingNearbyLitterDefaultFocus = false
    if InventoryNavManager.allInvSlotView[ESlotType.ChestHanging] and InventoryNavManager.backpackNavGroup then
      InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.ChestHanging])
      return true
    end
  end
  logerror("InventoryNavManager.FocusToDefaultFocusPoint: failed to focus to default focus point")
  return false
end

-- Original source @InventoryNavManager.lua, lines 343-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusWithTimer]
InventoryNavManager.FocusWithTimer = function(target, overrideSec, hideAfterFocus)
  hideAfterFocus = setdefault(hideAfterFocus, false)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  InventoryNavManager.defaultNavTarget = target
  InventoryNavManager.hideAfterFocus = hideAfterFocus
  if InventoryNavManager._checkTimerHandle then
    InventoryNavManager._checkTimerHandle:Stop()
    InventoryNavManager._checkTimerHandle = nil
  end
  if overrideSec ~= nil then
    InventoryNavManager._checkTimerHandle = Timer:NewIns(overrideSec, 0)
  else
    InventoryNavManager._checkTimerHandle = Timer:NewIns(0.034, 0)
  end
  if target and target.item and target.item.name then
    loginfo("InventoryNavManager.FocusWithTimer: Set focus itemview", target, "-", target.item.name)
  else
    loginfo("InventoryNavManager.FocusWithTimer: Set focus widget", target)
  end
  InventoryNavManager._checkTimerHandle:AddListener(InventoryNavManager._TryFocusToItem, InventoryNavManager)
  InventoryNavManager._checkTimerHandle:Start()
end

-- Original source @InventoryNavManager.lua, lines 371-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusEquipSlot]
InventoryNavManager.FocusEquipSlot = function(targetSlot, overrideSec)
  if not IsHD() then
    return
  end
  if not targetSlot or not targetSlot.SlotType then
    return false
  end
  local slotView = InventoryNavManager.allInvSlotView[targetSlot.SlotType]
  if slotView then
    if overrideSec then
      InventoryNavManager.FocusWithTimer(slotView, overrideSec)
    else
      InventoryNavManager.FocusWithTimer(slotView)
    end
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 394-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusBySlotWithTimer]
InventoryNavManager.FocusBySlotWithTimer = function(targetSlot, overrideSec, delaySec)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  delaySec = delaySec or 0.034
  if InventoryNavManager._delayFocusTimerHandle then
    InventoryNavManager._delayFocusTimerHandle:Stop()
    InventoryNavManager._delayFocusTimerHandle = nil
  end

  local function delayedCall()
    if InventoryNavManager._delayFocusTimerHandle then
      InventoryNavManager._delayFocusTimerHandle:Stop()
      InventoryNavManager._delayFocusTimerHandle = nil
    end
    if targetSlot and not hasdestroy(targetSlot) then
      InventoryNavManager.FocusEquipSlot(targetSlot, overrideSec)
    end
  end

  InventoryNavManager._delayFocusTimerHandle = Timer:NewIns(delaySec, 0)
  InventoryNavManager._delayFocusTimerHandle:AddListener(delayedCall, InventoryNavManager)
  InventoryNavManager._delayFocusTimerHandle:Start()
  return true
end

-- Original source @InventoryNavManager.lua, lines 424-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusFirstItemBySlot]
InventoryNavManager.FocusFirstItemBySlot = function(inSlot)
  if not IsHD() then
    return
  end
  if not inSlot then
    return false
  end
  local GID = 0
  if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    GID = inSlot:GetFirstItem_CanPutInDIYCabinet()
  else
    GID = inSlot:GetFirstItem()
  end
  if GID ~= 0 then
    local targetItem = Server.InventoryServer:GetItemByGid(GID, inSlot:GetSlotGroup())
    local inSlotView = InventoryNavManager.allInvSlotView[inSlot]
    if targetItem and inSlotView then
      local targetItemView = inSlotView:GetNavigationItemView(targetItem)
      if targetItemView then
        InventoryNavManager.FocusWithTimer(targetItemView)
        return true
      end
    end
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 452-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusFirstItemBySlotView]
InventoryNavManager.FocusFirstItemBySlotView = function(inSlotView)
  if not IsHD() then
    return false
  end
  if not inSlotView then
    return false
  end
  local GID = 0
  if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    GID = inSlotView.itemSlot:GetFirstItem_CanPutInDIYCabinet()
  else
    GID = inSlotView.itemSlot:GetFirstItem()
  end
  if GID ~= 0 then
    local targetItem = Server.InventoryServer:GetItemByGid(GID, inSlotView.itemSlot:GetSlotGroup())
    if targetItem then
      local targetItemView = inSlotView:GetNavigationItemView(targetItem)
      if targetItemView then
        InventoryNavManager.FocusWithTimer(targetItemView)
        return true
      end
    end
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 478-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusFirstBlankItem]
InventoryNavManager.FocusFirstBlankItem = function(inSlotView)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  local FirstBlankItem = inSlotView:GetFirstBlankItem()
  if FirstBlankItem then
    InventoryNavManager.FocusWithTimer(FirstBlankItem, 0.034)
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 492-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:TryFocusFirstItemInNearbyLitterWithRetry]
InventoryNavManager.TryFocusFirstItemInNearbyLitterWithRetry = function(targetSlotView, maxRetryCount, retryInterval)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end

  local function stopRetryTimer()
    if InventoryNavManager._litterFocusRetryTimerHandle then
      InventoryNavManager._litterFocusRetryTimerHandle:Stop()
      InventoryNavManager._litterFocusRetryTimerHandle = nil
    end
  end

  local function finishAndConsumePending()
    stopRetryTimer()
    InventoryNavManager._bPendingNearbyLitterDefaultFocus = false
  end

  if not targetSlotView or hasdestroy(targetSlotView) or not targetSlotView.itemSlot then
    finishAndConsumePending()
    return false
  end
  maxRetryCount = tonumber(maxRetryCount) or 18
  if maxRetryCount < 1 then
    maxRetryCount = 1
  end
  retryInterval = tonumber(retryInterval) or 0.05
  if retryInterval <= 0 then
    retryInterval = 0.05
  end
  stopRetryTimer()
  if InventoryNavManager.FocusFirstItemBySlotView(targetSlotView) then
    finishAndConsumePending()
    return true
  end
  local retryCount = 0

  local function tryFocus()
    if not targetSlotView or hasdestroy(targetSlotView) or not targetSlotView.itemSlot then
      finishAndConsumePending()
      return
    end
    if InventoryNavManager.FocusFirstItemBySlotView(targetSlotView) then
      finishAndConsumePending()
      return
    end
    retryCount = retryCount + 1
    if retryCount >= maxRetryCount then
      local chestHangingSlotView = InventoryNavManager.allInvSlotView[ESlotType.ChestHanging]
      if chestHangingSlotView and InventoryNavManager.backpackNavGroup then
        InventoryNavManager.FocusWithTimer(chestHangingSlotView)
      else
        InventoryNavManager.FocusWithTimer(targetSlotView)
      end
      finishAndConsumePending()
    end
  end

  InventoryNavManager._litterFocusRetryTimerHandle = Timer:NewIns(retryInterval, maxRetryCount)
  InventoryNavManager._litterFocusRetryTimerHandle:AddListener(tryFocus, InventoryNavManager)
  InventoryNavManager._litterFocusRetryTimerHandle:Start()
  return true
end

-- Original source @InventoryNavManager.lua, lines 569-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:TryFocusPendingNearbyLitterDefaultFocus]
InventoryNavManager.TryFocusPendingNearbyLitterDefaultFocus = function()
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  if not InventoryNavManager._bPendingNearbyLitterDefaultFocus then
    return false
  end
  local targetSlotView = InventoryNavManager.CheckIsSearchinLitter()
  targetSlotView = targetSlotView or InventoryNavManager.CheckIsSearchingDropContainer()
  if targetSlotView and InventoryNavManager.litterNavGroup then
    local bStarted = InventoryNavManager.TryFocusFirstItemInNearbyLitterWithRetry(targetSlotView)
    if bStarted then
      InventoryNavManager._bPendingNearbyLitterDefaultFocus = false
      return true
    end
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 593-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:_TryFocusToItem]
InventoryNavManager.TryFocusToItem = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  if InventoryNavManager.defaultNavTarget ~= nil and not hasdestroy(InventoryNavManager.defaultNavTarget) then
    loginfo("InventoryNavManager:_TryFocusToItem:", InventoryNavManager.defaultNavTarget._debugName)
    if InventoryNavManager.hideAfterFocus then
      InventoryNavManager.defaultNavTarget:SetVisibility(ESlateVisibility.Visible)
    end
    WidgetUtil.SetUserFocusToWidget(InventoryNavManager.defaultNavTarget, true)
    if InventoryNavManager.hideAfterFocus then
      InventoryNavManager.defaultNavTarget:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if InventoryNavManager._checkTimerHandle then
    InventoryNavManager._checkTimerHandle:Stop()
    InventoryNavManager._checkTimerHandle = nil
  end
end

-- Original source @InventoryNavManager.lua, lines 615-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusByItem]
InventoryNavManager.FocusByItem = function(targetItem, overrideSec)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  if targetItem == nil or targetItem.InSlot == nil then
    InventoryNavManager.FocusToDefaultFocusPoint()
    return false
  end
  local SlotType = targetItem.InSlot.SlotType
  local SlotGroup = targetItem.InSlot:GetSlotGroup()
  if SlotGroup == ESlotGroup.DeadBody then
    local SlotView = InventoryNavManager.deadBodyView[SlotType]
    if SlotView then
      if targetItem.InSlot:IsEquipSlot() then
        if targetItem.InSlot:GetEquipItem() then
          InventoryNavManager.FocusWithTimer(SlotView)
        else
          logerror("InventoryNavManager:FocusByItem:Try Fouse To An Empty EquipSlot")
        end
        return true
      end
      local ItemView = SlotView:GetViewByItem(targetItem)
      if ItemView then
        InventoryNavManager.FocusWithTimer(ItemView, overrideSec)
      end
      return true
    end
  elseif SlotGroup == ESlotGroup.Nearby then
    local SlotView = InventoryNavManager.nearbyView[SlotType]
    if SlotView then
      if targetItem.InSlot:IsEquipSlot() then
        if targetItem.InSlot:GetEquipItem() then
          InventoryNavManager.FocusWithTimer(SlotView)
        else
          logerror("InventoryNavManager:FocusByItem:Try Fouse To An Empty EquipSlot")
        end
        return true
      end
      local ItemView = SlotView:GetViewByItem(targetItem)
      if ItemView then
        InventoryNavManager.FocusWithTimer(ItemView, overrideSec)
      end
      return true
    end
  else
    local SlotView = InventoryNavManager.allInvSlotView[SlotType]
    if SlotView then
      local ItemView
      if targetItem.InSlot:IsEquipSlot() then
        if targetItem.InSlot:GetEquipItem() then
          InventoryNavManager.FocusWithTimer(SlotView)
        else
          logerror("InventoryNavManager:FocusByItem:Try Fouse To An Empty EquipSlot")
        end
        return true
      end
      if ItemOperaTool.CheckRunWarehouseLogic() then
        logerror("TAPD -- InventoryNavManager.lua:163 -- Hot Fix")
        if not (SlotType < ESlotType.DepositoryStart) and not (SlotType > ESlotType.DepositoryEnd) then
          ItemView = SlotView:GetNavigationItemView(targetItem)
        else
          ItemView = SlotView:GetViewByItem(targetItem)
        end
      else
        ItemView = SlotView:GetViewByItem(targetItem)
        ItemView = ItemView or SlotView:GetNavigationItemView(targetItem)
      end
      if ItemView then
        InventoryNavManager.FocusWithTimer(ItemView, overrideSec)
      end
      return true
    end
  end
  InventoryNavManager.FocusToDefaultFocusPoint()
end

-- Original source @InventoryNavManager.lua, lines 712-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusByItemWithTimer]
InventoryNavManager.FocusByItemWithTimer = function(targetItem, overrideSec, delaySec)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  delaySec = delaySec or 0.034
  if InventoryNavManager._delayFocusTimerHandle then
    InventoryNavManager._delayFocusTimerHandle:Stop()
    InventoryNavManager._delayFocusTimerHandle = nil
  end

  local function delayedCall()
    if InventoryNavManager._delayFocusTimerHandle then
      InventoryNavManager._delayFocusTimerHandle:Stop()
      InventoryNavManager._delayFocusTimerHandle = nil
    end
    if targetItem and not hasdestroy(targetItem) then
      InventoryNavManager.FocusByItem(targetItem, overrideSec)
    end
  end

  InventoryNavManager._delayFocusTimerHandle = Timer:NewIns(delaySec, 0)
  InventoryNavManager._delayFocusTimerHandle:AddListener(delayedCall, InventoryNavManager)
  InventoryNavManager._delayFocusTimerHandle:Start()
  return true
end

-- Original source @InventoryNavManager.lua, lines 742-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsFirstBlankViewType]
InventoryNavManager.CheckIsFirstBlankViewType = function(targetSlotViewType)
  if targetSlotViewType == ESlotType.Helmet then
    return true
  end
  if targetSlotViewType == ESlotType.BreastPlate then
    return true
  end
  if targetSlotViewType == ESlotType.Pistrol then
    return true
  end
  if targetSlotViewType == ESlotType.MainWeaponLeft then
    return true
  end
  if targetSlotViewType == ESlotType.MainWeaponRight then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 790-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsNonMeleeWeaponSlot]
InventoryNavManager.CheckIsNonMeleeWeaponSlot = function(slotType)
  return slotType == ESlotType.MainWeaponLeft or slotType == ESlotType.MainWeaponRight or slotType == ESlotType.Pistrol
end

-- Original source @InventoryNavManager.lua, lines 797-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusFirstEquippedWeaponSlot]
InventoryNavManager.FocusFirstEquippedWeaponSlot = function(slotViews, slotGroup)
  if not slotViews or not slotGroup then
    return false
  end
  for _, slotType in ipairs(InventoryNavManager.WeaponFocusPriority) do
    local currentSlotView = slotViews[slotType]
    if currentSlotView then
      local currentSlot = Server.InventoryServer:GetSlot(slotType, slotGroup)
      if currentSlot and currentSlot:IsEquipSlot() and currentSlot:GetEquipItem() then
        InventoryNavManager.FocusWithTimer(currentSlotView)
        return true
      end
    end
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 818-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FoucsBackPackAfterSwitchTab]
InventoryNavManager.FoucsBackPackAfterSwitchTab = function(startItemSlot)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  local bIsInYmode = Module.Inventory.Field:GetIsYMode()
  loginfo("InventoryNavManager.FoucsBackPackAfterSwitchTab: startItemSlot: ", startItemSlot.name, "bIsInYmode: ", bIsInYmode)
  local currentSlotType = ESlotType.ChestHangingContainer
  local startGroup = startItemSlot.GetSlotGroup and startItemSlot:GetSlotGroup()
  local targetSlotViews = InventoryNavManager.allInvSlotView
  if not ItemOperaTool.CheckRunWarehouseLogic() and not InventoryNavManager.CheckIsFirstBlankViewType(startItemSlot.SlotType) then
    currentSlotType = startItemSlot.SlotType
    loginfo("InventoryNavManager.FoucsBackPackAfterSwitchTab: currentSlotType: ", currentSlotType)
  end
  while targetSlotViews[currentSlotType] or InventoryNavManager.BackpackSort[currentSlotType] do
    if targetSlotViews[currentSlotType] then
      local currentSlotView = targetSlotViews[currentSlotType]
      local currentSlot = Server.InventoryServer:GetSlot(currentSlotType, ESlotGroup.Player)
      if currentSlot:IsEquipSlot() and currentSlot:GetEquipItem() then
        InventoryNavManager.FocusWithTimer(currentSlotView)
        return true
      end
      if currentSlot:IsContainerSlot() then
        if bIsInYmode then
          loginfo("InventoryNavManager.FoucsBackPackAfterSwitchTab: FocusFirstBlankItem")
          if InventoryNavManager.FocusFirstBlankItem(currentSlotView) then
            return true
          end
        else
          loginfo("InventoryNavManager.FoucsBackPackAfterSwitchTab: FocusFirstItemBySlotView")
          if InventoryNavManager.FocusFirstItemBySlotView(currentSlotView) then
            return true
          end
        end
      end
    end
    currentSlotType = InventoryNavManager.BackpackSort[currentSlotType]
  end
  logerror("InventoryNavManager.TryFocusAfterSwitchTab:Failed target navgroup: backpack")
  return false
end

-- Original source @InventoryNavManager.lua, lines 869-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FoucsDeadBodyAfterSwitchTab]
InventoryNavManager.FoucsDeadBodyAfterSwitchTab = function(startItemSlot)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  local bIsInYmode = Module.Inventory.Field:GetIsYMode()
  loginfo("InventoryNavManager.FoucsDeadBodyAfterSwitchTab: startItemSlot: ", startItemSlot.SlotType, "bIsInYmode: ", bIsInYmode)
  if startItemSlot and InventoryNavManager.CheckIsNonMeleeWeaponSlot(startItemSlot.SlotType) and InventoryNavManager.FocusFirstEquippedWeaponSlot(InventoryNavManager.deadBodyView, ESlotGroup.DeadBody) then
    return true
  end
  local item = InventoryNavManager.GetCurrentDragItem()
  if item ~= nil then
    local itemFeatureEquipment = item and item:GetFeature(EFeatureType.Equipment)
    local isPlayerEquipment = itemFeatureEquipment and itemFeatureEquipment:IsPlayerEquipment()
    local itemFeatureWeapon = item and item:GetFeature(EFeatureType.Weapon)
    local isWeapon = itemFeatureWeapon and itemFeatureWeapon:IsWeapon()
    if isPlayerEquipment then
      if itemFeatureEquipment:IsHelmet() then
        InventoryNavManager.FocusWithTimer(InventoryNavManager.deadBodyView[ESlotType.Helmet])
        return true
      end
      if itemFeatureEquipment:IsBreastPlate() then
        InventoryNavManager.FocusWithTimer(InventoryNavManager.deadBodyView[ESlotType.BreastPlate])
        return true
      end
    end
    if isWeapon then
      InventoryNavManager.FocusWithTimer(InventoryNavManager.deadBodyView[ESlotType.MainWeaponLeft])
      return true
    end
  end
  local currentSlotType = ESlotType.ChestHangingContainer
  local startGroup = startItemSlot.GetSlotGroup and startItemSlot:GetSlotGroup()
  local targetSlotViews = InventoryNavManager.deadBodyView
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    currentSlotType = startItemSlot.SlotType
    loginfo("InventoryNavManager.FoucsDeadBodyAfterSwitchTab: currentSlotType: ", currentSlotType)
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() and startGroup == ESlotGroup.Player then
    targetSlotViews = InventoryNavManager.deadBodyView
  end
  while targetSlotViews[currentSlotType] or InventoryNavManager.BackpackSort[currentSlotType] do
    if targetSlotViews[currentSlotType] then
      local currentSlotView = targetSlotViews[currentSlotType]
      local currentSlot = Server.InventoryServer:GetSlot(currentSlotType, ESlotGroup.DeadBody)
      if currentSlot:IsEquipSlot() and currentSlot:GetEquipItem() then
        InventoryNavManager.FocusWithTimer(currentSlotView)
        return true
      end
      if currentSlot:IsContainerSlot() then
        if bIsInYmode then
          loginfo("InventoryNavManager.FoucsDeadBodyAfterSwitchTab: FocusFirstBlankItem")
          if InventoryNavManager.FocusFirstBlankItem(currentSlotView) then
            return true
          end
        else
          loginfo("InventoryNavManager.FoucsDeadBodyAfterSwitchTab: FocusFirstItemBySlotView")
          if InventoryNavManager.FocusFirstItemBySlotView(currentSlotView) then
            return true
          end
        end
      end
    end
    currentSlotType = InventoryNavManager.BackpackSort[currentSlotType]
  end
  logerror("InventoryNavManager.TryFocusAfterSwitchTab:Failed target navgroup: DeadBody")
  return false
end

-- Original source @InventoryNavManager.lua, lines 957-964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FoucsWarehouseAfterSwitchTab]
InventoryNavManager.FoucsWarehouseAfterSwitchTab = function(startItemSlot)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return false
  end
  if InventoryNavManager.warehouseNavGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(InventoryNavManager.warehouseNavGroup)
  end
end

-- Original source @InventoryNavManager.lua, lines 966-1019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FoucsEquipmentAfterSwitchTab]
InventoryNavManager.FoucsEquipmentAfterSwitchTab = function(startItemSlot)
  if not IsHD() then
    return
  end
  if startItemSlot and InventoryNavManager.CheckIsNonMeleeWeaponSlot(startItemSlot.SlotType) and InventoryNavManager.FocusFirstEquippedWeaponSlot(InventoryNavManager.allInvSlotView, ESlotGroup.Player) then
    return true
  end
  local item = InventoryNavManager.GetCurrentDragItem()
  if item ~= nil then
    local itemFeatureEquipment = item and item:GetFeature(EFeatureType.Equipment)
    local isPlayerEquipment = itemFeatureEquipment and itemFeatureEquipment:IsPlayerEquipment()
    local itemFeatureWeapon = item and item:GetFeature(EFeatureType.Weapon)
    local isWeapon = itemFeatureWeapon and itemFeatureWeapon:IsWeapon()
    if isPlayerEquipment then
      if itemFeatureEquipment:IsHelmet() then
        InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.Helmet])
        return true
      end
      if itemFeatureEquipment:IsBreastPlate() then
        InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.BreastPlate])
        return true
      end
    end
    if isWeapon then
      InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.MainWeaponLeft])
      return true
    end
  end
  local currentSlotType = ESlotType.Helmet
  while InventoryNavManager.allInvSlotView[currentSlotType] or InventoryNavManager.WeaponSort[currentSlotType] do
    if InventoryNavManager.allInvSlotView[currentSlotType] then
      local currentSlotView = InventoryNavManager.allInvSlotView[currentSlotType]
      local currentSlot = Server.InventoryServer:GetSlot(currentSlotType, ESlotGroup.Player)
      if currentSlot:IsEquipSlot() and currentSlot:GetEquipItem() then
        InventoryNavManager.FocusWithTimer(currentSlotView)
        return true
      end
    end
    currentSlotType = InventoryNavManager.WeaponSort[currentSlotType]
  end
  if InventoryNavManager.equipNavGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(InventoryNavManager.equipNavGroup)
  end
end

-- Original source @InventoryNavManager.lua, lines 1022-1095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:TryFocusAfterSwitchTab]
InventoryNavManager.TryFocusAfterSwitchTab = function(navGroup)
  local startItemView = InventoryNavManager.GetCurrentFocusItemView()
  local startEquipSlotView = InventoryNavManager.GetCurrentFocusEquipSlotView()
  if startItemView == nil and startEquipSlotView == nil then
    WidgetUtil.TryFocusDefaultWidgetByGroup(navGroup)
    return
  end
  local startItemSlot
  if startItemView ~= nil and not hasdestroy(startItemView) then
    local bUsingBlankItem = startItemView.bIsBlankItem
    if bUsingBlankItem then
      startItemSlot = startItemView.ownerItemSlot
    elseif startItemView.item and startItemView.item.InSlot then
      startItemSlot = startItemView.item.InSlot
    else
      return false
    end
  end
  if startEquipSlotView ~= nil then
    local startItemSlotType = startEquipSlotView:GetSlotType()
    local startItemSlotGroup = startEquipSlotView:GetSlotGroup()
    startItemSlot = Server.InventoryServer:GetSlot(startItemSlotType, startItemSlotGroup)
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if InventoryNavManager.CheckIsSelfBackpackNavGroup(navGroup) then
      InventoryNavManager.FoucsBackPackAfterSwitchTab(startItemSlot)
    end
    if InventoryNavManager.CheckIsWarehouseNavGroup(navGroup) then
      InventoryNavManager.FoucsWarehouseAfterSwitchTab(startItemSlot)
    end
    if InventoryNavManager.CheckIsSelfEquipmentNavGroup(navGroup) then
      InventoryNavManager.FoucsEquipmentAfterSwitchTab(startItemSlot)
    end
  elseif ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    WidgetUtil.TryFocusDefaultWidgetByGroup(navGroup)
  else
    if InventoryNavManager.CheckIsSelfBackpackNavGroup(navGroup) then
      InventoryNavManager.FoucsBackPackAfterSwitchTab(startItemSlot)
    end
    if InventoryNavManager.CheckIsDeadBodyNavGroup(navGroup) then
      if InventoryNavManager.FoucsDeadBodyAfterSwitchTab(startItemSlot) then
        return
      end
      logerror("InventoryNavManager.FoucsEquipmentAfterSwitchTab:Focus NavGroup Default Widget")
      WidgetUtil.TryFocusDefaultWidgetByGroup(navGroup)
    end
    if InventoryNavManager.CheckIsSelfEquipmentNavGroup(navGroup) then
      if InventoryNavManager.FoucsEquipmentAfterSwitchTab(startItemSlot) then
        return
      end
      logerror("InventoryNavManager.FoucsEquipmentAfterSwitchTab:Focus NavGroup Default Widget")
      WidgetUtil.TryFocusDefaultWidgetByGroup(navGroup)
    end
    if InventoryNavManager.CheckIsDiscardNavGroup(navGroup) then
      WidgetUtil.TryFocusDefaultWidgetByGroup(navGroup)
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(navGroup)
  end
end

-- Original source @InventoryNavManager.lua, lines 1099-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusToSafeBox]
InventoryNavManager.FocusToSafeBox = function(bNeedScroll)
  if not IsHD() then
    return
  end
  if bNeedScroll and InventoryNavManager.backpackPanel then
    InventoryNavManager.backpackPanel._wtMainScrollBox:ScrollToEnd()
  end
  if InventoryNavManager.allInvSlotView[ESlotType.SafeBox] and InventoryNavManager.backpackNavGroup then
    InventoryNavManager.FocusWithTimer(InventoryNavManager.allInvSlotView[ESlotType.SafeBox], 0.2)
  end
end

-- Original source @InventoryNavManager.lua, lines 1111-1116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:FocusToSwitchCabinetBtn]
InventoryNavManager.FocusToSwitchCabinetBtn = function()
  if not IsHD() then
    return
  end
  InventoryNavManager.FocusWithTimer(InventoryNavManager.GetCurrentSwitchCabinetBtn())
end

-- Original source @InventoryNavManager.lua, lines 1120-1125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsSelfEquipmentNavGroup]
InventoryNavManager.CheckIsSelfEquipmentNavGroup = function(navGroup)
  if InventoryNavManager.equipNavGroup == navGroup then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 1127-1132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsSelfBackpackNavGroup]
InventoryNavManager.CheckIsSelfBackpackNavGroup = function(navGroup)
  if InventoryNavManager.backpackNavGroup == navGroup then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 1134-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsWarehouseNavGroup]
InventoryNavManager.CheckIsWarehouseNavGroup = function(navGroup)
  if InventoryNavManager.warehouseNavGroup == navGroup then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 1141-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsDiscardNavGroup]
InventoryNavManager.CheckIsDiscardNavGroup = function(navGroup)
  if InventoryNavManager.discardNavGroup == navGroup then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 1149-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsNearbyNavGroup]
InventoryNavManager.CheckIsNearbyNavGroup = function(navGroup)
  if InventoryNavManager.nearbyNavGroup == navGroup then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 1156-1161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsDeadBodyNavGroup]
InventoryNavManager.CheckIsDeadBodyNavGroup = function(navGroup)
  if InventoryNavManager.deadBodyNavGroup == navGroup then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 1165-1173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsPlayerGroupSlotbyView]
InventoryNavManager.CheckIsPlayerGroupSlotbyView = function(slotView)
  local InSlotGroup
  if slotView.itemSlot then
    InSlotGroup = slotView.itemSlot:GetSlotGroup()
  else
    InSlotGroup = slotView._slotGroup
  end
  return InSlotGroup == ESlotGroup.Player
end

-- Original source @InventoryNavManager.lua, lines 1175-1183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsDeadbodyGroupSlotbyView]
InventoryNavManager.CheckIsDeadbodyGroupSlotbyView = function(slotView)
  local InSlotGroup
  if slotView.itemSlot then
    InSlotGroup = slotView.itemSlot:GetSlotGroup()
  else
    InSlotGroup = slotView._slotGroup
  end
  return InSlotGroup == ESlotGroup.DeadBody
end

-- Original source @InventoryNavManager.lua, lines 1185-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsNearbyGroupSlotbyView]
InventoryNavManager.CheckIsNearbyGroupSlotbyView = function(slotView)
  local InSlotGroup
  if slotView.itemSlot then
    InSlotGroup = slotView.itemSlot:GetSlotGroup()
  else
    InSlotGroup = slotView._slotGroup
  end
  return InSlotGroup == ESlotGroup.Nearby
end

-- Original source @InventoryNavManager.lua, lines 1198-1200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:SetPickUpType]
InventoryNavManager.SetPickUpType = function(pickUpType)
  InventoryNavManager.pickUpType = pickUpType
end

-- Original source @InventoryNavManager.lua, lines 1203-1205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:SetInteractors]
InventoryNavManager.SetInteractors = function(interactors)
  InventoryNavManager.interactors = interactors
end

-- Original source @InventoryNavManager.lua, lines 1207-1212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsSearchingDeadBody]
InventoryNavManager.CheckIsSearchingDeadBody = function()
  if InventoryNavManager.deadBodyView[ESlotType.MainWeaponLeft] and InventoryNavManager.deadBodyNavGroup and InventoryNavManager.pickUpType == EGamePickupType.NearbyDeadBody then
    return InventoryNavManager.deadBodyView[ESlotType.MainWeaponLeft]
  end
  return nil
end

-- Original source @InventoryNavManager.lua, lines 1215-1217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsSearchinLitter]
InventoryNavManager.CheckIsSearchinLitter = function()
  return InventoryNavManager.CheckIsSearchinContainer() or InventoryNavManager.CheckIsSearchingPickup()
end

-- Original source @InventoryNavManager.lua, lines 1219-1224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsSearchinContainer]
InventoryNavManager.CheckIsSearchinContainer = function()
  if InventoryNavManager.nearbyView[ESlotType.NearbyContainer] and InventoryNavManager.litterNavGroup and InventoryNavManager.pickUpType == EGamePickupType.SceneBox then
    return InventoryNavManager.nearbyView[ESlotType.NearbyContainer]
  end
  return nil
end

-- Original source @InventoryNavManager.lua, lines 1226-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsSearchingPickup]
InventoryNavManager.CheckIsSearchingPickup = function()
  logerror("CheckIsSearchingPickup - she2 hotfix")
  if InventoryNavManager.nearbyView[ESlotType.NearbyPickups] and InventoryNavManager.litterNavGroup and InventoryNavManager.litterPanel and InventoryNavManager.pickUpType == EGamePickupType.NearbyPickups then
    return InventoryNavManager.nearbyView[ESlotType.NearbyPickups]
  end
  return nil
end

-- Original source @InventoryNavManager.lua, lines 1234-1244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsSearchingDropContainer]
InventoryNavManager.CheckIsSearchingDropContainer = function()
  logerror("CheckIsSearchingDropContainer - she2 hotfix")
  if (InventoryNavManager.nearbyView[ESlotType.Bag] or InventoryNavManager.nearbyView[ESlotType.ChestHanging]) and InventoryNavManager.litterNavGroup and InventoryNavManager.litterPanel and InventoryNavManager.pickUpType == EGamePickupType.DropContainer then
    return InventoryNavManager.nearbyView[ESlotType.Bag] or InventoryNavManager.nearbyView[ESlotType.ChestHanging]
  end
  return nil
end

-- Original source @InventoryNavManager.lua, lines 1246-1254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:RotateDragedItem]
InventoryNavManager.RotateDragedItem = function(self)
  if not IsHD() then
    return
  end
  if Module.Inventory:GetIsYMode() == true then
    Module.CommonWidget:ToggleDragItemSpin()
  end
end

-- Original source @InventoryNavManager.lua, lines 1257-1261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:IsEnableInteractivity]
InventoryNavManager.IsEnableInteractivity = function(item)
  if item and item.slot then
    return slot.SlotType ~= ESlotType.MeleeWeapon and slot.SlotType ~= ESlotType.KeyChain and slot.SlotType ~= ESlotType.SafeBox
  end
end

-- Original source @InventoryNavManager.lua, lines 1263-1295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:RegisterSlotView]
InventoryNavManager.RegisterSlotView = function(slotView)
  loginfo("---InventoryNavManager.RegisterSlotView---")
  local InSlotGroup, InSlotType
  if slotView.itemSlot then
    InSlotGroup = slotView.itemSlot:GetSlotGroup()
    InSlotType = slotView.itemSlot.SlotType
  else
    InSlotGroup = slotView:GetSlotGroup()
    InSlotType = slotView:GetSlotType()
  end
  if InSlotGroup == nil or InSlotType == nil then
    return
  end
  loginfo("InventoryNavManager.RegisterSlotView - InSlotGroup: " .. InSlotGroup .. " InSlotType: " .. InSlotType)
  if IsHD() then
    if InSlotGroup == ESlotGroup.DeadBody then
      InventoryNavManager.deadBodyView[InSlotType] = slotView
    elseif InSlotGroup == ESlotGroup.Nearby then
      InventoryNavManager.nearbyView[InSlotType] = slotView
    else
      InventoryNavManager.allInvSlotView[InSlotType] = slotView
    end
  end
end

-- Original source @InventoryNavManager.lua, lines 1301-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:ToggleDragItemSpinByGamepad]
InventoryNavManager.ToggleDragItemSpinByGamepad = function()
  if not IsHD() then
    return
  end
  if Module.Inventory.Field:GetIsYMode() == true then
    Module.CommonWidget:ToggleDragItemSpin()
  end
end

-- Original source @InventoryNavManager.lua, lines 1311-1319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:ExitSwapItemMode]
InventoryNavManager.ExitSwapItemMode = function()
  if Module.CommonWidget:IsInSwapingItem() then
    Module.CommonWidget:SetGamepadSwapItem(false)
  end
  Module.Inventory.Config.Events.evtRemoveYModeBlankItemVisibility:Invoke()
  Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
  Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(false)
end

-- Original source @InventoryNavManager.lua, lines 1321-1334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:CheckIsInKeyManagement]
InventoryNavManager.CheckIsInKeyManagement = function()
  local focusItemView = InventoryNavManager.GetCurrentFocusItemView()
  if focusItemView == nil then
    return false
  end
  local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  local popUIInst = popController and popController:TryGetLastPopUI()
  if popUIInst and popUIInst._cname == "KeyChainManagerMain" then
    return true
  end
  return false
end

-- Original source @InventoryNavManager.lua, lines 1336-1342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:RemoveSimulateDropItemShortcut]
InventoryNavManager.RemoveSimulateDropItemShortcut = function()
  local focusItemView = InventoryNavManager.GetCurrentFocusItemView()
  if focusItemView and not hasdestroy(focusItemView) and InventoryNavManager._SimulateDropItemShortcut then
    focusItemView:RemoveInputActionBinding(InventoryNavManager._SimulateDropItemShortcut)
    InventoryNavManager._SimulateDropItemShortcut = nil
  end
end

-- Original source @InventoryNavManager.lua, lines 1344-1380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.Logic.InventoryNavManager][string:UpdateInputSummaryOnDrag]
InventoryNavManager.UpdateInputSummaryOnDrag = function(bIsDragging)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if bIsDragging then
    Module.CommonWidget:UnBindHoverViewDisplayInput()
    if InventoryNavManager.CheckIsInKeyManagement() then
      local focusItemView = InventoryNavManager.GetCurrentFocusItemView()
      if focusItemView and not hasdestroy(focusItemView) then
        if Module.CommonWidget:IsInSwapingItem() then
          InventoryNavManager._SimulateDropItemShortcut = focusItemView:AddInputActionBinding("SimulateDropItem_Gamepad", EInputEvent.IE_Pressed, WidgetUtil.StopSimulateMouseDrag, focusItemView, EDisplayInputActionPriority.UI_Pop)
        else
          InventoryNavManager._SimulateDropItemShortcut = focusItemView:AddInputActionBinding("SimulateDropItem_Gamepad_A", EInputEvent.IE_Pressed, WidgetUtil.StopSimulateMouseDrag, focusItemView, EDisplayInputActionPriority.UI_Pop)
        end
      end
    else
      local summaryList = {}
      table.insert(summaryList, {
        actionName = "WareHouseExitSwapItem",
        func = InventoryNavManager.ExitSwapItemMode,
        caller = InventoryNavManager,
        bUIOnly = false,
        bHideIcon = false
      })
      if Module.CommonWidget:IsInSwapingItem() then
        table.insert(summaryList, {
          actionName = "SimulateDropItem_Gamepad",
          func = WidgetUtil.StopSimulateMouseDrag,
          caller = InventoryNavManager,
          bUIOnly = false,
          bHideIcon = false
        })
      else
        table.insert(summaryList, {
          actionName = "SimulateDropItem_Gamepad_A",
          func = nil,
          caller = InventoryNavManager,
          bUIOnly = false,
          bHideIcon = false
        })
      end
      Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
    end
  else
    InventoryNavManager.RemoveSimulateDropItemShortcut()
    Module.CommonWidget:BindHoverViewDisplayInput()
  end
end

return InventoryNavManager
