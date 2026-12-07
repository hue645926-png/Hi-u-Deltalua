-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD
-- Debug sources: @LootingKeyMapping_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingKeyMapping_HD = {}

-- Original source @LootingKeyMapping_HD.lua, lines 30-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:Ctor]
LootingKeyMapping_HD.Ctor = function(self)
  self.defaultKeyBindings = {}
  self.mapCfg2KeyIconWidgets = {}
  self.currentShowKeyBindings = {}
  self.currentHoverItem = nil
  self._wtMainContainer = self:Wnd("wtMainContainer", UIWidgetBase)
  if IsHD() then
    self.bIsItemDragStart = false
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:OnOpen]
LootingKeyMapping_HD.OnOpen = function(self)
  self:_InitDefaultKeyBinding()
  self:_InitDefaultKeyIconWidgets()
  self:RefreshView()
end

-- Original source @LootingKeyMapping_HD.lua, lines 56-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:OnShow]
LootingKeyMapping_HD.OnShow = function(self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtIVMouseEnter, self._OnIVMouseEnter, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtIVMouseLeave, self._OnIVMouseLeave, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:_ForceRefreshIconBox()
  self:_EnableInputTypeChangedHandle(true)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemPopViewOpened, self.RefreshView, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDrop, self)
  self:_EnableSimulatedMouseDragEvent(true)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemBindLongPressedAction, self.BindIconWidgetHolding, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemUnBindLongPressedAction, self.UnBindIconWidgetHolding, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalHoverItemViewUseAnim, self._OnGlobalHoverItemViewUseAnim, self)
end

-- Original source @LootingKeyMapping_HD.lua, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:OnHide]
LootingKeyMapping_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:_EnableInputTypeChangedHandle(false)
  self:_EnableSimulatedMouseDragEvent(false)
end

-- Original source @LootingKeyMapping_HD.lua, lines 85-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:OnClose]
LootingKeyMapping_HD.OnClose = function(self)
  Facade.UIManager:ClearAllSubUI(self)
  Timer.CancelDelay(self._OnEnterRefreshHandle)
end

-- Original source @LootingKeyMapping_HD.lua, lines 93-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:RefreshView]
LootingKeyMapping_HD.RefreshView = function(self)
  for _, config in ipairs(self.defaultKeyBindings) do
    local bValid = true
    for condition in pairs(config.Conditions) do
      if not self:_CheckEachCondition(condition) then
        bValid = false
        break
      end
    end
    local widget = self.mapCfg2KeyIconWidgets[config]
    if widget and iscppvalid(widget) then
      if bValid then
        widget:SelfHitTestInvisible()
      else
        widget:Collapsed()
      end
    end
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 117-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:HideAllKeys]
LootingKeyMapping_HD.HideAllKeys = function(self)
  for _, config in ipairs(self.defaultKeyBindings) do
    local widget = self.mapCfg2KeyIconWidgets[config]
    if widget and iscppvalid(widget) then
      widget:Collapsed()
    end
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 129-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_InitDefaultKeyBinding]
LootingKeyMapping_HD.InitDefaultKeyBinding = function(self)
  local tb = Facade.TableManager:GetTable("LootingKeyBinding")
  local list, orders = {}, {}
  for k, config in pairs(tb) do
    local order = tonumber(k)
    if order and config.bEnabled then
      table.insert(list, config)
      orders[config] = order
    end
  end

  local function fCompare(a, b)
    return orders[a] > orders[b]
  end

  table.sort(list, fCompare)
  self.defaultKeyBindings = list
end

-- Original source @LootingKeyMapping_HD.lua, lines 147-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_InitDefaultKeyIconWidgets]
LootingKeyMapping_HD.InitDefaultKeyIconWidgets = function(self)
  for _, config in ipairs(self.defaultKeyBindings) do
    local child = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBoxText, self._wtMainContainer)
    child = getfromweak(child)
    child:SetType(1)
    if config.bDisplayInput then
      child:SetDisplayActionData(config.ActionOrAxisName)
    else
      child:SetInputActionData(config.ActionOrAxisName, config.RightText)
    end
    if not string.isempty(config.LeftText) then
      child:ShowPreText(true, config.LeftText)
    end
    local slot = UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(child)
    if slot then
      slot:SetPadding(KEY_BINDING_DEFAULT_PADDING)
    end
    self.mapCfg2KeyIconWidgets[config] = child
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 206-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_CheckEachCondition]
LootingKeyMapping_HD.CheckEachCondition = function(self, condition)
  local item = self.currentHoverItem
  local slot = item and item.InSlot
  if condition == ELootingKeyCondition.CheckHover then
    return item ~= nil
  elseif condition == ELootingKeyCondition.CheckHoverItemMarked then
    if item then
      local slotType = slot and slot.SlotType
      if slotType and LootingConfig.SlotsNotAllowMark[slotType] ~= true then
        return LootingMarkItemLogic.CheckItemMarkedByPlayer(item.gid)
      end
      return false
    else
      return false
    end
  elseif condition == ELootingKeyCondition.CheckHoverItemNotMarked then
    if item then
      local slotType = slot and slot.SlotType
      if slotType and LootingConfig.SlotsNotAllowMark[slotType] ~= true then
        return not LootingMarkItemLogic.CheckItemMarkedByPlayer(item.gid)
      end
      return false
    else
      return false
    end
  elseif condition == ELootingKeyCondition.CheckHoverItemNotFromPlayer then
    if item then
      if slot then
        return slot:GetSlotGroup() ~= ESlotGroup.Player
      else
        return false
      end
    else
      return false
    end
  elseif condition == ELootingKeyCondition.CheckIsLootingView then
    return Server.LootingServer:GetCurrentSelectorData() ~= nil
  elseif condition == ELootingKeyCondition.CheckCanDiscard then
    if slot then
      if slot.SlotType == ESlotType.NearbyPickups then
        return false
      end
      if ItemOperaTool.bIsInCollectionRoom then
        return InventoryConfig.SlotsAllowOperateInCollectionRoom[slot.SlotType]
      end
      return LootingConfig.SlotsNotAllowOperate[slot.SlotType] ~= true
    end
    return false
  elseif condition == ELootingKeyCondition.CheckItemCanBeMoved then
    if item and slot then
      local slotType = slot.SlotType
      if slotType then
        if ItemOperaTool.bIsInCollectionRoom then
          return InventoryConfig.SlotsAllowOperateInCollectionRoom[slotType]
        elseif ItemOperaTool.CheckRunWarehouseLogic() then
          return InventoryConfig.SlotsNotAllowOperate[slotType] ~= true
        else
          return LootingConfig.SlotsNotAllowOperate[slotType] ~= true
        end
      else
        return false
      end
    end
  elseif condition == ELootingKeyCondition.CheckItemCanBeEquipped then
    if item and slot and (item:GetFeature(EFeatureType.Equipment) or item:GetFeature(EFeatureType.Weapon)) then
      if slot:GetSlotGroup() ~= ESlotGroup.Player then
        return true
      end
      if not item:IsEquipped() or slot.SlotType == ESlotType.MainWeaponRight then
        return true
      end
    end
  elseif condition == ELootingKeyCondition.CheckIsGamepadInput then
    local curInputType = UGPInputHelper.GetCurrentInputType(self)
    return curInputType == EGPInputType.Gamepad
  elseif condition == ELootingKeyCondition.CheckIsKeyboardInput then
    local curInputType = UGPInputHelper.GetCurrentInputType(self)
    return curInputType == EGPInputType.MouseAndKeyboard
  elseif condition == ELootingKeyCondition.CheckOpenedItemPopView then
    return Module.CommonWidget:GetOpenedPopItemView() ~= nil
  elseif condition == ELootingKeyCondition.CheckItemDragStart then
    return self.bIsItemDragStart
  elseif condition == ELootingKeyCondition.CheckIsOnSimulatedMouseDragging then
    return WidgetUtil.IsOnSimulatedMouseDraging()
  elseif condition == ELootingKeyCondition.CheckIsStopSimulatedMouseDrag then
    return WidgetUtil.IsStopSimulatedMouseDrag()
  elseif condition == ELootingKeyCondition.CheckItemCanBeUsed then
    if item then
      return Module.CommonWidget:IsItemEnableUse(item)
    end
  elseif condition == ELootingKeyCondition.CheckHoverItemNotUseIn then
    if item == nil then
      if self.LastHoverItem == nil or self.LastHoverItem:IsInUsing() == false then
        return true
      end
    elseif item:IsInUsing() == false then
      return true
    end
  elseif condition == ELootingKeyCondition.CheckItemCanBeDirectlyEquipped then
    if ItemOperaTool.bIsInCollectionRoom then
      return false
    end
    if item and slot then
      local itemNeedTransferType = Module.CommonWidget:GetItemNeedTransferType(item)
      return itemNeedTransferType == Module.CommonWidget.Config.EItemTransferType.FastEquipOrReplace
    end
  elseif condition == ELootingKeyCondition.CheckItemCanUsePlaceSubMenu then
    if item and slot then
      local itemNeedTransferType = Module.CommonWidget:GetItemNeedTransferType(item)
      return itemNeedTransferType == Module.CommonWidget.Config.EItemTransferType.TransferItemPanel
    end
  elseif condition == ELootingKeyCondition.CheckNoItemPopViewOpen then
    return Module.CommonWidget:GetOpenedPopItemView() == nil
  elseif condition == ELootingKeyCondition.CheckNotInCollectionRoom then
    return not ItemOperaTool.bIsInCollectionRoom
  elseif condition == ELootingKeyCondition.CheckItemAllowedOperateInCollectionRoom then
    if ItemOperaTool.bIsInCollectionRoom then
      local slotType = slot and slot.SlotType
      if slotType then
        return InventoryConfig.SlotsAllowOperateInCollectionRoom[slotType]
      end
    end
    return true
  elseif condition == ELootingKeyCondition.CheckItemIsAbleToSplit then
    if item and slot then
      return item:IsBullet()
    end
  elseif condition == ELootingKeyCondition.CheckIsInteractivity then
    if item and slot then
      return slot.SlotType ~= ESlotType.MeleeWeapon and slot.SlotType ~= ESlotType.KeyChain
    end
  elseif condition == ELootingKeyCondition.CheckIsAbleToDrag then
    if item and slot then
      return slot.SlotType ~= ESlotType.KeyChainContainer
    end
  elseif condition == ELootingKeyCondition.CheckCanEquipByGamepadHoldX then
    if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
      return false
    end
    local bIsEquipment = false
    local bIsWeapon = false
    if item == nil then
      return false
    end
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    if equipmentFeature ~= nil and (equipmentFeature:IsHelmet() or equipmentFeature:IsChestHanging() or equipmentFeature:IsBag() or equipmentFeature:IsBreastPlate()) then
      bIsEquipment = true
    end
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature ~= nil then
      bIsWeapon = true
    end
    if not bIsEquipment and not bIsWeapon then
      return false
    end
    if item:IsEquippedByPlayer() then
      return false
    end
    return true
  end
  return false
end

-- Original source @LootingKeyMapping_HD.lua, lines 380-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_OnIVMouseEnter]
LootingKeyMapping_HD.OnIVMouseEnter = function(self, itemView)
  self._OnEnterRefreshHandle = Timer.DelayCall(0.1, function()
    if itemView.item then
      self.currentHoverItem = itemView.item
      self:RefreshView()
    end
  end)
end

-- Original source @LootingKeyMapping_HD.lua, lines 389-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_OnIVMouseLeave]
LootingKeyMapping_HD.OnIVMouseLeave = function(self, itemView)
  if self.currentHoverItem == itemView.item then
    self.currentHoverItem = nil
    self:RefreshView()
  end
  Timer.CancelDelay(self._OnEnterRefreshHandle)
end

-- Original source @LootingKeyMapping_HD.lua, lines 398-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_OnItemMove]
LootingKeyMapping_HD.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  if self.currentHoverItem == item then
    self.currentHoverItem = nil
    if IsHD() and WidgetUtil.IsGamepad() then
      self.LastHoverItem = item
    end
    self:RefreshView()
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 414-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_ForceRefreshIconBox]
LootingKeyMapping_HD.ForceRefreshIconBox = function(self)
  if not IsHD() then
    return
  end
  for config, KeyIconWidget in pairs(self.mapCfg2KeyIconWidgets) do
    if config.bDisplayInput then
      KeyIconWidget:SetDisplayActionData(config.ActionOrAxisName)
    else
      KeyIconWidget:SetInputActionData(config.ActionOrAxisName, config.RightText)
    end
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 429-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_EnableInputTypeChangedHandle]
LootingKeyMapping_HD.EnableInputTypeChangedHandle = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
  elseif self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 446-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_HandleInputTypeChanged]
LootingKeyMapping_HD.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  self:_ForceRefreshIconBox()
  self:RefreshView()
end

-- Original source @LootingKeyMapping_HD.lua, lines 455-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_EnableSimulatedMouseDragEvent]
LootingKeyMapping_HD.EnableSimulatedMouseDragEvent = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._OnNotifySimulatedMouseDragHandle then
      self._OnNotifySimulatedMouseDragHandle = WidgetUtil.BindSimulatedMouseDragEvent(self._OnSimulatedMouseDragByGamepad, self)
    end
  elseif self._OnNotifySimulatedMouseDragHandle then
    WidgetUtil.UnBindSimulatedMouseDragEvent(self._OnNotifySimulatedMouseDragHandle)
    self._OnNotifySimulatedMouseDragHandle = nil
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 472-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_OnSimulatedMouseDragByGamepad]
LootingKeyMapping_HD.OnSimulatedMouseDragByGamepad = function(self, bIsDraging)
  if not IsHD() or WidgetUtil:IsGamepad() == false then
    return
  end
  if bIsDraging == false then
    self.bIsItemDragStart = false
  end
  self:RefreshView()
end

-- Original source @LootingKeyMapping_HD.lua, lines 486-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_OnGlobalItemDragStart]
LootingKeyMapping_HD.OnGlobalItemDragStart = function(self, dragDropInfo, operation)
  if not IsHD() then
    return
  end
  self.bIsItemDragStart = true
  self:RefreshView()
end

-- Original source @LootingKeyMapping_HD.lua, lines 503-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_OnGlobalItemDrop]
LootingKeyMapping_HD.OnGlobalItemDrop = function(self)
  if not IsHD() then
    return
  end
  self.bIsItemDragStart = false
end

-- Original source @LootingKeyMapping_HD.lua, lines 511-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:GetIconWidgetByAction]
LootingKeyMapping_HD.GetIconWidgetByAction = function(self, actionName)
  if actionName == nil then
    return nil
  end
  for _, config in ipairs(self.defaultKeyBindings) do
    if config.ActionOrAxisName == actionName then
      return self.mapCfg2KeyIconWidgets[config]
    end
  end
  return nil
end

-- Original source @LootingKeyMapping_HD.lua, lines 525-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:BindIconWidgetHolding]
LootingKeyMapping_HD.BindIconWidgetHolding = function(self, actionName, bDisplayIpnut, actionHandle)
  if actionName == nil or actionHandle == nil then
    return
  end
  if bDisplayIpnut == true then
    local targetIconWidget = self:GetIconWidgetByAction(actionName)
    if targetIconWidget and targetIconWidget.SetLongPressBindingByInputMonitor then
      targetIconWidget:SetLongPressBindingByInputMonitor(actionHandle)
    end
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 538-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:UnBindIconWidgetHolding]
LootingKeyMapping_HD.UnBindIconWidgetHolding = function(self, actionName, bDisplayIpnut)
  if actionName == nil then
    return
  end
  if bDisplayIpnut == true then
    local targetIconWidget = self:GetIconWidgetByAction(actionName)
    if targetIconWidget and targetIconWidget.HideLongPressKeyIconState then
      targetIconWidget:HideLongPressKeyIconState()
    end
  end
end

-- Original source @LootingKeyMapping_HD.lua, lines 551-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingKeyMapping_HD][string:_OnGlobalHoverItemViewUseAnim]
LootingKeyMapping_HD.OnGlobalHoverItemViewUseAnim = function(self, bHover, item)
  if not IsHD() then
    return
  end
  if bHover == false then
    self.LastHoverItem = nil
  end
  self:RefreshView()
end

return LootingKeyMapping_HD
