-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView
-- Debug sources: @WarehouseEquipSlotView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseEquipSlotView = {}

-- Original source @WarehouseEquipSlotView.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnDrop].<upvalue:log>
WarehouseEquipSlotView.OnDrop = function(...)
  loginfo("[WarehouseEquipSlotView]", ...)
end

-- Original source @WarehouseEquipSlotView.lua, lines 50-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:Ctor]
WarehouseEquipSlotView.Ctor = function(self)
  self._slotType = self.Bp_SlotType
  self._slotGroup = self.BP_SlotGroup
  if self._slotGroup == ESlotGroup.None then
    self._slotGroup = ESlotGroup.Player
  end
  if self._slotGroup == ESlotGroup.Player then
    if Module.Looting:IsCreatingUIForCollectionRoom() then
      self._slotGroup = ESlotGroup.CollectionRoom
    elseif ItemOperaTool.CheckRunSolChallengeMode() then
      self._slotGroup = ESlotGroup.SOLChallenge
    end
  end
  self.item = nil
  self._updateFrame = -1
  self.bUseDotLine = false
  self._wtBgImg = self:Wnd("wtBgImg", UIWidgetBase)
  self._wtEmptyIconRoot = self:Wnd("wtEmptyIconRoot", UIWidgetBase)
  self._wtHighlight = self:Wnd("wtHighlight", CommonItemHighlight)
  self._canvasPanel = self:Wnd("wtRootCanvas", UIWidgetBase)
  self._wtForGuide = self:Wnd("wtForGuide", UIWidgetBase)
  self._namedSlot_ItemView = self:Wnd("NamedSlot_ItemView", UIWidgetBase)
  self:_InitSetup()
  self._repairHint = nil
  self._fPostItemRefresh = nil
  self._bItemViewBackToPool = false
  self._bAsyncLoadSubUI = false
  self._subUIIns = nil
  self._subUIHandle = nil
  self._bindScrollBox = nil
  self._boxHeight = 0
  self._remainTryGetScrollBoxHeightTimes = InventoryConfig.DefaultRemainTryGetScrollBoxHeightTimes
  self._cachedScrollOffset = nil
  self._cachedSlotHeight = nil
  self._timeToRemoveTick = 0
  self._bNeedToScroll = false
  self:AddLuaEvent(Server.LootingServer.Events.evtLootObjInitData, self._OnLootObjInitData, self)
end

-- Original source @WarehouseEquipSlotView.lua, lines 111-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnShowBegin]
WarehouseEquipSlotView.OnShowBegin = function(self)
  loginfo("WarehouseEquipSlotView:OnShowBegin", self._slotGroup, self._slotType)
  Module.CommonWidget:RegisterCommonDragDrop(self)
  Module.CommonWidget:InitCommonDragConfig(self, self._slotType)
  self:AddListeners()
  if IsHD() then
    self:_EnableInputTypeChangedHandle(true)
    self._bItemPutOut = false
  end
  local bItemViewBackToPool = ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() or self._bItemViewBackToPool
  self:SetItemViewBackToPool(bItemViewBackToPool)
  self:_EmptySlotShowMask(false)
  self:RefreshView()
end

-- Original source @WarehouseEquipSlotView.lua, lines 131-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnHide]
WarehouseEquipSlotView.OnHide = function(self)
  loginfo("WarehouseEquipSlotView:OnHide", self._slotGroup, self._slotType)
  Module.CommonWidget:UnregisterCommonDragDrop(self)
  self:RemoveAllLuaEvent()
  self:AddLuaEvent(Server.LootingServer.Events.evtLootObjInitData, self._OnLootObjInitData, self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Remove(self._OnNotifyResolutionResized, self)
  Module.Inventory.Field:CleanMissionItemArray()
  self:HideDragHint(true)
  if IsHD() then
    self:_EnableInputTypeChangedHandle(false)
    self._bItemPutOut = false
  end
  self._cachedScrollOffset = nil
  LuaTickController:Get():RemoveTick(self)
  self._timeToRemoveTick = 0
end

-- Original source @WarehouseEquipSlotView.lua, lines 152-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnClose]
WarehouseEquipSlotView.OnClose = function(self)
  loginfo("WarehouseEquipSlotView:OnClose", self._slotGroup, self._slotType)
  self:FreeMainItemView()
  if self._subUIIns then
    Facade.UIManager:CloseUI(self._subUIIns)
  elseif self._subUIHandle then
    Facade.UIManager:CloseUIByHandle(self._subUIHandle)
  end
  self._subUIIns = nil
  self._subUIHandle = nil
end

-- Original source @WarehouseEquipSlotView.lua, lines 164-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:AddListeners]
WarehouseEquipSlotView.AddListeners = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtInventoryFetchFinished, self._OnInventoryFetchFinished, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtScrollBoxStartScroll, self._OnScrollBoxStartScroll, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtChangeSafeBoxState, self._OnChangeSafeBoxState, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtEnterSellMode, self._EmptySlotShowMask, self)
  self:Event("OnFocusReceivedEvent", self._OnFocusReceived, self)
  self:Event("OnFocusLostEvent", self._OnFocusLost, self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
end

-- Original source @WarehouseEquipSlotView.lua, lines 177-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnNativeOnMouseButtonUp]
WarehouseEquipSlotView.OnNativeOnMouseButtonUp = function(self, inGeometry, inGestureEvent)
  if Module.ItemDetail:GetUserScrolledInGap() then
    return
  end
  if ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
    local slot = self:_GetSelfSlot()
    local equipItem = slot and slot:GetEquipItem()
    local wtMainItem = self:GetMainItemView()
    if equipItem and wtMainItem and equipItem == wtMainItem.item and slot and (slot.SlotType == ESlotType.SafeBox or slot.SlotType == ESlotType.KeyChain) and ItemOperaTool.bInSettlement then
      loginfo("WarehouseEquipSlotView:OnNativeOnMouseButtonUp wtMainItem:OnClicked()", equipItem.name, equipItem.gid)
      wtMainItem:OnClicked()
      return
    end
  end
  local item = ItemOperaTool.GetCurrentSingleClickMoveItem()
  if item then
    ItemOperaTool.DoEquipItem(item, self:_GetSelfSlot(), true)
    ItemOperaTool.DoSelectItem(nil, false)
    LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_SingleClick)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 206-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:AddNavBlankItem]
WarehouseEquipSlotView.AddNavBlankItem = function(self)
  Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(true, self)
end

-- Original source @WarehouseEquipSlotView.lua, lines 212-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnDrop]
WarehouseEquipSlotView.OnDrop__L212_287 = function(self, inGeometry, inDragDropEvent, operation)
  Module.Inventory.Config.Events.evtWarehouseEquipSlotViewOnDrop:Invoke(operation)
  Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
  Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(false)
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemViewPreciseDrag)
  local slot = self:_GetSelfSlot()
  local dragItemView = operation.DefaultDragVisual
  local item = dragItemView and dragItemView.item or nil
  if not item then
    log("WarehouseEquipSlotView - dragItemView no exit item")
    return
  end
  log("OnDrop", slot.SlotType, slot:GetSlotGroup(), item.name)
  local fastEquipCheckResult = Module.Inventory:CommonOnDropForFastEquip(operation, slot, 0, 0, 1)
  if fastEquipCheckResult ~= InventoryConfig.EFastEquipCheckResult.NoFastEquip then
    return
  end
  local loadAmmoResult = Module.Inventory:CommonOnDropForBullet(operation, slot, 0, 0, 1)
  if loadAmmoResult ~= ELoadAmmoResult.NoLoadAmmoLogic then
    return
  end
  if slot and item then
    local equipItem = slot:GetEquipItem()
    local healthFeature = item:GetFeature(EFeatureType.Health)
    if slot:IsEquipContainerSlot() and equipItem then
      if slot:IsEquipSafeBoxAndKeyChain() then
        local equipmentFeature = equipItem:GetFeature()
        if equipmentFeature:GetExpiredStatus() then
          Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.ExpiredTips)
          return
        end
        if slot:GetContainerSlotType() == item.InSlot.SlotType and not slot:TryFindLocationForItem(item) then
          return
        end
      end
      if slot:CheckItemFitSlot(item) then
        ItemOperaTool.DoEquipItem(item, slot, true)
      else
        local refContainerSlotType = slot:GetContainerSlotType()
        local refContainerSlot = Server.InventoryServer:GetSlot(refContainerSlotType, slot:GetSlotGroup())
        if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, refContainerSlot) then
          ItemOperaTool.DoPlaceContainerItems(item, refContainerSlot, true)
        else
          ItemOperaTool.DoCarryItem(item, refContainerSlot, true)
        end
      end
    elseif equipItem and healthFeature and healthFeature:IsArmorMedicine() and not Facade.GameFlowManager:CheckIsInFrontEnd() then
      local bDragItemTypeMatch = InventoryLogic.CheckDragItemType(item.id, equipItem)
      local bEquipmentItemNeedRepair = InventoryLogic.CheckItemDurability(equipItem)
      if bDragItemTypeMatch and bEquipmentItemNeedRepair then
        Module.Looting:DoReqUseItem(item)
      elseif not bDragItemTypeMatch then
        Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.TypeDifferent)
      elseif not bEquipmentItemNeedRepair then
        Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.DurabilityRepair)
      end
    elseif slot:IsEquipableSlot() then
      ItemOperaTool.DoEquipItem(item, slot, true)
    end
    if IsHD() then
      Module.CommonWidget:BeginToFocusItemView(item)
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 292-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:RefreshView]
WarehouseEquipSlotView.RefreshView = function(self)
  if self._slotGroup == ESlotGroup.Player or self._slotGroup == ESlotGroup.SOLChallenge then
    if ItemOperaTool.CheckRunSolChallengeMode() then
      self._slotGroup = ESlotGroup.SOLChallenge
    else
      self._slotGroup = ESlotGroup.Player
    end
  end
  loginfo("WarehouseEquipSlotView:RefreshView", self._slotGroup, self._slotType)
  self:CheckHideCurrentItemView()
  if not self.frameTaskId then
    self.frameTaskId = Facade.LuaFramingManager:RegisterFrameTask(self._InternalRefreshView, self, nil, nil, EFrameTaskPriority.Medium)
  end
  InventoryNavManager.RegisterSlotView(self)
end

-- Original source @WarehouseEquipSlotView.lua, lines 318-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_InternalRefreshView]
WarehouseEquipSlotView.InternalRefreshView = function(self)
  loginfo("WarehouseEquipSlotView:_InternalRefreshView", self._slotGroup, self._slotType)
  self.frameTaskId = nil
  local selfSlot = self:_GetSelfSlot()
  if selfSlot then
    self.item = selfSlot:GetEquipItem()
    self:_OnRefreshSlot(self.item)
    self:_CheckBulletSlotVisible()
    self:SetSafeBoxState()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 331-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:SetSafeBoxState]
WarehouseEquipSlotView.SetSafeBoxState = function(self)
  local selfSlot = self:_GetSelfSlot()
  if selfSlot then
    local equipItem = selfSlot:GetEquipItem()
    local equipmentFeature = equipItem and equipItem:GetFeature()
    local bExpire = equipmentFeature and equipmentFeature._expireTimes and equipmentFeature:GetExpiredStatus()
    local wtMainItem = self:GetMainItemView()
    if not wtMainItem then
      return
    end
    if bExpire then
      wtMainItem:FindOrAdd(EComp.ExpireMask, UIName2ID.IVContainerExpiredComponent, EIVSlotPos.MaskLayer, EIVCompOrder.MaskLayerOrder)
      wtMainItem:EnableComponent(EComp.ExpireMask, true)
    else
      wtMainItem:EnableComponent(EComp.ExpireMask, false)
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:GetSlotType]
WarehouseEquipSlotView.GetSlotType = function(self)
  return self._slotType
end

-- Original source @WarehouseEquipSlotView.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:GetSlotGroup]
WarehouseEquipSlotView.GetSlotGroup = function(self)
  return self._slotGroup
end

-- Original source @WarehouseEquipSlotView.lua, lines 369-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:InitServerSlot]
WarehouseEquipSlotView.InitServerSlot = function(self, slotType, groupId)
  if groupId == ESlotGroup.Player and Module.Looting:IsCreatingUIForCollectionRoom() then
    groupId = ESlotGroup.CollectionRoom
  end
  self._slotType = slotType
  self._slotGroup = groupId
end

-- Original source @WarehouseEquipSlotView.lua, lines 379-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:InitGroup]
WarehouseEquipSlotView.InitGroup = function(self, groupId)
  if groupId == ESlotGroup.Player and Module.Looting:IsCreatingUIForCollectionRoom() then
    groupId = ESlotGroup.CollectionRoom
  end
  self._slotGroup = groupId
end

-- Original source @WarehouseEquipSlotView.lua, lines 388-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:InitSlotType]
WarehouseEquipSlotView.InitSlotType = function(self, slotType)
  self._slotType = slotType
end

-- Original source @WarehouseEquipSlotView.lua, lines 392-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:GetEquipItem]
WarehouseEquipSlotView.GetEquipItem = function(self)
  local slot = self:_GetSelfSlot()
  if slot then
    return slot:GetEquipItem()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 400-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:GetMainItemView]
WarehouseEquipSlotView.GetMainItemView = function(self, bCreateIfNotExist, createCallback)
  bCreateIfNotExist = setdefault(bCreateIfNotExist, false)
  if self._subUIIns then
    return self._subUIIns
  end
  local wtMainItem = self._namedSlot_ItemView:GetChildAt(0)
  if not wtMainItem and bCreateIfNotExist then
    if self._bAsyncLoadSubUI then
      if not self._subUIHandle then
        local function fLoadFinCallback(self, wtMainItem)
          logerror("WarehouseEquipSlotView:GetMainItemView load IVWarehouseTemplate finished", self._slotGroup, self._slotType, self, wtMainItem)
          
          self._subUIIns = wtMainItem
          self._namedSlot_ItemView:AddChild(wtMainItem)
          self:_InitMainItem(wtMainItem)
          if createCallback then
            createCallback(self, wtMainItem)
          end
        end
        
        logerror("WarehouseEquipSlotView:GetMainItemView load IVWarehouseTemplate start", self._slotGroup, self._slotType, self, wtMainItem)
        self._subUIHandle = Facade.UIManager:AsyncCreateSubUI(UIName2ID.IVWarehouseTemplate, fLoadFinCallback, self)
      end
    else
      wtMainItem = Module.CommonWidget:ObtainWarehouseIVFromPool()
      self._namedSlot_ItemView:AddChild(wtMainItem)
      self:_InitMainItem(wtMainItem)
      if createCallback then
        createCallback(self, wtMainItem)
      end
    end
  end
  return wtMainItem
end

-- Original source @WarehouseEquipSlotView.lua, lines 434-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:FreeMainItemView]
WarehouseEquipSlotView.FreeMainItemView = function(self)
  loginfo("WarehouseEquipSlotView:FreeMainItemView", self._slotGroup, self._slotType)
  local wtMainItem = self:GetMainItemView()
  if wtMainItem and wtMainItem.Collapsed then
    wtMainItem:Collapsed()
    if not self._bAsyncLoadSubUI and self._bItemViewBackToPool and self:IsInRecycleMode() then
      self:_UnInitMainItem()
      self._namedSlot_ItemView:RemoveChild(wtMainItem)
      Module.CommonWidget:FreeWarehouseIVToPool(wtMainItem)
    else
      wtMainItem:InitItem(nil)
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 449-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:SetItemViewBackToPool]
WarehouseEquipSlotView.SetItemViewBackToPool = function(self, bItemViewBackToPool)
  self._bItemViewBackToPool = bItemViewBackToPool
end

-- Original source @WarehouseEquipSlotView.lua, lines 454-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:GetHighlightView]
WarehouseEquipSlotView.GetHighlightView = function(self)
  return self._wtHighlight
end

-- Original source @WarehouseEquipSlotView.lua, lines 458-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:SetAsyncLoadSubUI]
WarehouseEquipSlotView.SetAsyncLoadSubUI = function(self, bAsync)
  self._bAsyncLoadSubUI = bAsync
end

-- Original source @WarehouseEquipSlotView.lua, lines 465-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_GetSelfSlot]
WarehouseEquipSlotView.GetSelfSlot = function(self)
  return Server.InventoryServer:GetSlot(self._slotType, self._slotGroup)
end

-- Original source @WarehouseEquipSlotView.lua, lines 470-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_InitMainItem].<upvalue:fPostRefreshHD>
WarehouseEquipSlotView.InitMainItem = function(itemView)
  local item = itemView.item
  local slot = item and item.InSlot
  if ItemOperaTool.CheckRunWarehouseLogic then
    return
  end
  local bShowTopLeftIconText = slot and slot:GetSlotGroup() ~= ESlotGroup.Player and slot:IsMainWeaponSlot()
  itemView:EnableComponent(EComp.TopLeftIconText, bShowTopLeftIconText)
end

-- Original source @WarehouseEquipSlotView.lua, lines 485-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_InitMainItem]
WarehouseEquipSlotView.InitMainItem__L485_495 = function(self, wtMainItem)
  if wtMainItem then
    wtMainItem:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.WHEquipmentItemView)
    wtMainItem:SetOrRecoverType(true)
    if self._fPostItemRefresh then
      wtMainItem:BindPostRefreshFunc(self._fPostItemRefresh)
    elseif IsHD() then
      wtMainItem:BindPostRefreshFunc(fPostRefreshHD)
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 497-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_UnInitMainItem]
WarehouseEquipSlotView.UnInitMainItem = function(self)
  local wtMainItem = self:GetMainItemView()
  if wtMainItem then
    wtMainItem:ChangeDefaultMode(CommonWidgetConfig.EIVItemViewMode.CommonSlotItemView)
    wtMainItem:SetOrRecoverType(false)
    wtMainItem:BindPostRefreshFunc(nil)
    wtMainItem:InitItem(nil)
    wtMainItem:EnableComponent(EComp.ExpireMask, false)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 508-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_InitSetup]
WarehouseEquipSlotView.InitSetup = function(self)
  self:SetCppValue("DragMode", Module.CommonWidget:GetDefaultDragMode())
  self:SetCppValue("bIgnoreFirstSample", false)
  self:SetCppValue("DragThreshold", 20)
  local maxDragPointSampleNum = Module.CommonWidget:GetMaxDragPointSampleNum()
  self:SetCppValue("MaxDragPointSampleNum", maxDragPointSampleNum)
  local dragAngle = Module.CommonWidget:GetDragAngle()
  self:SetCppValue("DragAngle", dragAngle)
end

-- Original source @WarehouseEquipSlotView.lua, lines 523-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnItemMove]
WarehouseEquipSlotView.OnItemMove = function(self, moveItemInfo)
  if not moveItemInfo or not moveItemInfo.item then
    return
  end
  local oldLoc = moveItemInfo.OldLoc
  local newLoc = moveItemInfo.NewLoc
  local itemSlot = moveItemInfo.item.InSlot
  local selfSlot = self:_GetSelfSlot()
  if not selfSlot then
    return
  end
  local reason = moveItemInfo.Reason
  local bSelfUpdate = selfSlot == itemSlot
  local bPutIn = newLoc and reason ~= PropChangeType.Modify and moveItemInfo.bInternalMove == false and (selfSlot == newLoc.ItemSlot or selfSlot == Server.InventoryServer:GetRefContainerItemSlot(newLoc.ItemSlot))
  local bPutOut = oldLoc and (selfSlot == oldLoc.ItemSlot or selfSlot == Server.InventoryServer:GetRefContainerItemSlot(oldLoc.ItemSlot))
  if bSelfUpdate or bPutIn or bPutOut then
    loginfo("WarehouseEquipSlotView:_OnItemMove", self._slotGroup, self._slotType)
    if IsHD() and WidgetUtil.IsGamepad() and bPutOut == true and (reason == PropChangeType.Del or reason == PropChangeType.Move) then
      self._bItemPutOut = true
    end
    self:RefreshView()
    if bSelfUpdate then
      local bDelayHighlight = Module.CommonWidget:CheckDelayHighLight(moveItemInfo.item)
      local lastModifyReason = moveItemInfo.item:GetLastModifyReason()
      if not bDelayHighlight then
        if ItemOperaTool.CheckRunWarehouseLogic() then
          self._wtHighlight:PlayItemHighlight(true)
        elseif (reason ~= PropChangeType.Modify or lastModifyReason ~= EItemInfoUpdatedReason.SearchState) and (lastModifyReason ~= EItemInfoUpdatedReason.WeaponDesc or moveItemInfo.item.modifyTimeStamp >= Module.Looting:GetOpenBagTime() + 0.2) then
          self._wtHighlight:PlayItemHighlight(true)
        end
      end
      if moveItemInfo.bNeedScrollTo then
        if self:IsInRecycleMode() then
          self._bNeedToScroll = true
          loginfo("WarehouseEquipSlotView:_OnItemMove Equipment moved into slot and needs scrolling - ", moveItemInfo.item.name)
          Facade.LuaFramingManager:RegisterFrameTask(function()
            loginfo("WarehouseEquipSlotView:_OnItemMove ScrollWidgetIntoView - ", self, "  ", self._bindScrollBox)
            self._bindScrollBox:ScrollWidgetIntoView(self, true, EDescendantScrollDestination.IntoView)
            Module.CommonWidget.Config.Events.evtScrollBoxStartScroll:Invoke(self._bindScrollBox)
          end, self)
        elseif self._bindScrollBox then
          self._bindScrollBox:ScrollWidgetIntoView(self, true, EDescendantScrollDestination.IntoView)
          Module.CommonWidget.Config.Events.evtScrollBoxStartScroll:Invoke(self._bindScrollBox)
        end
      end
    elseif bPutIn then
      self._wtHighlight:PlayItemHighlight(true)
    end
  end
  if oldLoc and oldLoc.ItemSlot:IsMainWeaponSlot() or newLoc and newLoc.ItemSlot:IsMainWeaponSlot() then
    self:_CheckBulletSlotVisible()
  end
  if oldLoc and Module.CommonWidget:GetItemOperMode() == EItemOperaMode.SellMode then
    self:_EmptySlotShowMask(true)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 603-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnBeforeOpenBagPanel]
WarehouseEquipSlotView.OnBeforeOpenBagPanel = function(self, slotGroup)
  if slotGroup ~= nil and slotGroup == self._slotGroup then
    self:RefreshView()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 609-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnInventoryFetchFinished]
WarehouseEquipSlotView.OnInventoryFetchFinished = function(self)
  self:RefreshView()
end

-- Original source @WarehouseEquipSlotView.lua, lines 615-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnRefreshSlot]
WarehouseEquipSlotView.OnRefreshSlot = function(self, item)
  local type = StyleIndex.NotEquippedDotted
  if item then
    loginfo("WarehouseEquipSlotView:_OnRefreshSlot", self._slotGroup, self._slotType, item.name, item.gid)
    
    local function callback(self, wtMainItem)
      wtMainItem:Visible()
      wtMainItem:InitItem(item)
    end
    
    local wtMainItem = self:GetMainItemView(true, callback)
    if wtMainItem then
      callback(self, wtMainItem)
    end
    if self._wtBgImg then
      self._wtBgImg:Collapsed()
    end
    self._wtEmptyIconRoot:Collapsed()
    self:_CheckShowKeyIconTextInHD()
    self:_CheckShowTwoLineTextInMobile()
    local itemQuality = item.quality
    local selfSlot = self:_GetSelfSlot()
    if IsHD() then
      type = selfSlot and selfSlot:IsEquipContainerSlot() and 0 < itemQuality and StyleIndex.SepcialType or StyleIndex.Equipped
    else
      type = selfSlot and selfSlot:IsEquipment() and 0 < itemQuality and StyleIndex.SepcialType or StyleIndex.Equipped
    end
    if IsHD() then
      if self._bIsFocusable ~= nil then
        self:SetCppValue("bIsFocusable", self._bIsFocusable)
      else
        self:SetCppValue("bIsFocusable", false)
      end
      self:SetCppValue("bHandleClick", false)
      self:SetCppValue("bHandleClickR", false)
      self:SetCppValue("bHandleClickMid", false)
      local bInKeyChainManagement = Module.Inventory and Module.Inventory.CheckIsInKeyChainManagement and Module.Inventory:CheckIsInKeyChainManagement() or false
      local bBlockAutoFocusByAutoLootAndDetailPop = Module.Looting and Module.Looting.IsInAutoLootState and Module.Looting:IsInAutoLootState() and Module.ItemDetail and Module.ItemDetail.GetPopCount and 0 < Module.ItemDetail:GetPopCount()
      if bInKeyChainManagement == false and not bBlockAutoFocusByAutoLootAndDetailPop and Module.CommonWidget:IsInTryFocusItemView() == true then
        local curSelecteSwapItem = Module.CommonWidget:GetWaitToFocusItem()
        if curSelecteSwapItem == item then
          WidgetUtil.SetUserFocusToWidget(wtMainItem, true)
          Module.CommonWidget:StopFocusItemView()
        end
      end
    end
  else
    loginfo("WarehouseEquipSlotView:_OnRefreshSlot", self._slotGroup, self._slotType, item)
    if self._wtBgImg then
      self._wtBgImg:SelfHitTestInvisible()
    end
    self:FreeMainItemView()
    self._wtEmptyIconRoot:SelfHitTestInvisible()
    self:_CheckShowKeyIconTextInHD(true)
    self:_CheckShowTwoLineTextInMobile(true)
    if self.bUseDotLine then
      type = StyleIndex.NotEquippedDotted
    else
      type = StyleIndex.NotEquippedLined
    end
    if IsHD() then
      if self._bIsFocusable ~= nil then
        self:SetCppValue("bIsFocusable", self._bIsFocusable)
      else
        self:SetCppValue("bIsFocusable", true)
      end
      self:SetCppValue("bHandleClick", true)
      self:SetCppValue("bHandleClickR", true)
      self:SetCppValue("bHandleClickMid", true)
      if self._bItemPutOut == true then
        if not Module.Looting:IsInAutoLootState() then
        end
        self._bItemPutOut = false
      end
    end
  end
  self:SetCppValue("Type", type)
  self:BP_SetType()
end

-- Original source @WarehouseEquipSlotView.lua, lines 712-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:SetIsFocusable]
WarehouseEquipSlotView.SetIsFocusable = function(self, bIsFocusable)
  self._bIsFocusable = bIsFocusable
end

-- Original source @WarehouseEquipSlotView.lua, lines 716-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_CheckBulletSlotVisible]
WarehouseEquipSlotView.CheckBulletSlotVisible = function(self)
  local slot = self:_GetSelfSlot()
  if not slot then
    return
  end
  if slot.SlotType == ESlotType.BulletLeft then
    local leftWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, self._slotGroup)
    if leftWeaponSlot:GetEquipItem() then
      self:Visible()
    else
      self:Collapsed()
    end
  elseif slot.SlotType == ESlotType.BulletRight then
    local rightWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, self._slotGroup)
    if rightWeaponSlot:GetEquipItem() then
      self:Visible()
    else
      self:Collapsed()
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 739-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:RefreshSize]
WarehouseEquipSlotView.RefreshSize = function(self)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self)
  if canvasSlot then
    ULuaExtension.MemOpt_SetCanvasPosAndSize(canvasSlot, 0, 0, ItemConfig.DefaultItemViewSize, ItemConfig.DefaultItemViewSize)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 749-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:RefreshDragHint]
WarehouseEquipSlotView.RefreshDragHint = function(self, dragDropInfo, bIsDragEnter)
  if CommonWidgetConfig.bEnableHighlightFraming then
    Facade.LuaFramingManager:RegisterFrameTask(self.RefreshDragHint_Internal, self, {dragDropInfo, bIsDragEnter}, nil, EFrameTaskPriority.Medium)
    return
  end
  self:RefreshDragHint_Internal(dragDropInfo, bIsDragEnter)
end

-- Original source @WarehouseEquipSlotView.lua, lines 757-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:RefreshDragHint_Internal]
WarehouseEquipSlotView.RefreshDragHint_Internal = function(self, dragDropInfo, bIsDragEnter)
  local slot = self:_GetSelfSlot()
  if not slot then
    return
  end
  local bNeedPermanentHighLight = self:CheckNeedPermanentHighLight()
  local bNeedSnapHighLight = self:CheckNeedSnapHighLight()
  local navAreaSlot = self._wtHighlight:RefreshDragHintStatus(dragDropInfo, slot, bIsDragEnter, bNeedPermanentHighLight, bNeedSnapHighLight)
  if bIsDragEnter then
    self:HideEquipPanelNabHL()
    if self:CheckItemIsMatch(dragDropInfo) then
      Module.Inventory.Config.Events.evtNavTabHightLight:Invoke(true, slot)
    end
  end
  self:_SpecialHightLightLogic(true)
  if bIsDragEnter and self.item and not ItemOperaTool.CheckRunWarehouseLogic() then
    self:_ShowRepairHint(dragDropInfo, slot)
  end
  return navAreaSlot
end

-- Original source @WarehouseEquipSlotView.lua, lines 781-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:CheckNeedPermanentHighLight]
WarehouseEquipSlotView.CheckNeedPermanentHighLight = function(self)
  local slot = self:_GetSelfSlot()
  if not slot then
    return
  end
  local equipItem = slot:GetEquipItem()
  local dragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
  if not equipItem and dragDropInfo and table.contains(dragDropInfo.allAvailableSlots, slot) then
    return true
  end
  return false
end

-- Original source @WarehouseEquipSlotView.lua, lines 795-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:CheckNeedSnapHighLight]
WarehouseEquipSlotView.CheckNeedSnapHighLight = function(self)
  if IsHD() then
    return false
  end
  local slot = self:_GetSelfSlot()
  if not slot then
    return false
  end
  local dragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
  if dragDropInfo and dragDropInfo.defaultTargetSlot == slot then
    return true
  end
  return false
end

-- Original source @WarehouseEquipSlotView.lua, lines 811-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:CheckItemIsMatch]
WarehouseEquipSlotView.CheckItemIsMatch = function(self, dragDropInfo)
  local slot = self:_GetSelfSlot()
  if not slot then
    return
  end
  local bValid = false
  local refContainerSlotType = slot:GetContainerSlotType()
  local refContainerSlot = Server.InventoryServer:GetSlot(refContainerSlotType, slotGroup)
  bValid = dragDropInfo and (table.contains(dragDropInfo.allAvailableSlots, refContainerSlot) or table.contains(dragDropInfo.allAvailableSlots, slot))
  return bValid
end

-- Original source @WarehouseEquipSlotView.lua, lines 824-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:HideDragHint]
WarehouseEquipSlotView.HideDragHint = function(self, bForce)
  if CommonWidgetConfig.bEnableHighlightFraming then
    Facade.LuaFramingManager:RegisterFrameTask(self.HideDragHint_Internal, self, {bForce}, nil, EFrameTaskPriority.Medium)
    return
  end
  self:HideDragHint_Internal(bForce)
end

-- Original source @WarehouseEquipSlotView.lua, lines 832-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:HideDragHint_Internal]
WarehouseEquipSlotView.HideDragHint_Internal = function(self, bForce)
  if not bForce and self:CheckNeedPermanentHighLight() then
    if self._wtHighlight then
      self._wtHighlight:SelfHitTestInvisible()
      self._wtHighlight:SetPutInValid()
    end
    return
  end
  local slot = self:_GetSelfSlot()
  if slot then
    local equipItem = slot:GetEquipItem()
    local ItemView = Module.CommonWidget:GetAssignedItemView(equipItem)
    if equipItem and ItemView then
      if ItemView:IsSetInValidHighLight() then
        ItemView:ToggleHighlightComponent(false)
      elseif ItemView:IsInPermanentHighLight() then
        ItemView:ToggleHighlightComponent(true, true)
      else
        ItemView:ToggleHighlightComponent(false)
      end
    end
  end
  if self._wtHighlight and self._wtHighlight.Collapsed then
    self._wtHighlight:Collapsed()
  end
  if self._repairHint and self._repairHint.Collapsed then
    self._repairHint:Collapsed()
  end
  self:_AddClickHintTips(false)
  self:_SpecialHightLightLogic(false)
end

-- Original source @WarehouseEquipSlotView.lua, lines 865-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:HideEquipPanelNabHL]
WarehouseEquipSlotView.HideEquipPanelNabHL = function(self)
  local slot = self:_GetSelfSlot()
  if slot and slot:IsEquipSlot() then
    Module.Inventory.Config.Events.evtNavTabHightLight:Invoke(false, slot)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 873-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_ShowRepairHint]
WarehouseEquipSlotView.ShowRepairHint = function(self, dragDropInfo, slot)
  if slot:IsEquipmentSlot() then
    local healthFeature = dragDropInfo.item:GetFeature(EFeatureType.Health)
    if healthFeature and healthFeature:IsArmorMedicine() then
      if self._repairHint then
        self._repairHint:RefreshRepairHint(self.item, dragDropInfo.item)
        self._repairHint:Visible()
      else
        local newTabWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemviewRepair, self._canvasPanel, nil, self.item, dragDropInfo.item)
        local newTab = getfromweak(newTabWeakIns)
        if newTab then
          local commonAnchors = FAnchors()
          commonAnchors.Minimum = FVector2D(0, 0)
          commonAnchors.Maximum = FVector2D(1, 1)
          local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(newTab)
          slot:SetAnchors(commonAnchors)
          slot:SetOffsets(FMargin(0, 0, 0, 0))
          slot:SetZOrder(20)
          self._repairHint = newTab
        end
      end
      self._wtHighlight:Collapsed()
      self:GetMainItemView():ToggleHighlightComponent(false)
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 902-920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_SpecialHightLightLogic]
WarehouseEquipSlotView.SpecialHightLightLogic = function(self, bInVisible)
  local wtMainItem = self:GetMainItemView()
  if not wtMainItem then
    return
  end
  local equipSlot = self:CDDL_GetSlot()
  if equipSlot and Server.ArmedForceServer:CheckIsRentalStatus() and Server.ArmedForceServer:IsRentalReferenceSlot(equipSlot.SlotType) then
    wtMainItem:ToggleHighlightComponent(bInVisible, false, false)
  end
  local equippedItem = equipSlot and equipSlot:GetEquipItem()
  local equipmentFeature = equippedItem and equippedItem:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsKeyChain() or equipmentFeature:IsSafeBox()) and equipmentFeature:GetExpiredStatus() then
    wtMainItem:ToggleHighlightComponent(true, false, false)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 922-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:CDDL_GetSlot]
WarehouseEquipSlotView.CDDL_GetSlot = function(self)
  return self:_GetSelfSlot()
end

-- Original source @WarehouseEquipSlotView.lua, lines 926-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:ConditionalUpdateWhenItemDrag]
WarehouseEquipSlotView.ConditionalUpdateWhenItemDrag = function(self, item, bDragStart, bShowFailAnim, bSimulateDrag)
  if CommonWidgetConfig.bEnableHighlightFraming then
    Facade.LuaFramingManager:RegisterFrameTask(self.ConditionalUpdateWhenItemDrag_Internal, self, {
      item,
      bDragStart,
      bShowFailAnim,
      bSimulateDrag
    }, nil, EFrameTaskPriority.Medium)
    return
  end
  self:ConditionalUpdateWhenItemDrag_Internal(item, bDragStart, bShowFailAnim, bSimulateDrag)
end

-- Original source @WarehouseEquipSlotView.lua, lines 934-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:ConditionalUpdateWhenItemDrag_Internal]
WarehouseEquipSlotView.ConditionalUpdateWhenItemDrag_Internal = function(self, item, bDragStart, bShowFailAnim, bSimulateDrag)
  local slot = self:_GetSelfSlot()
  if slot and item then
    local equipItem = slot:GetEquipItem()
    if not equipItem and self:CheckNeedPermanentHighLight() then
      if self._wtHighlight then
        if bDragStart then
          if self._wtHighlight.SelfHitTestInvisible then
            self._wtHighlight:SelfHitTestInvisible()
          end
          if self._wtHighlight.SetPutInValid then
            self._wtHighlight:SetPutInValid()
          end
        elseif self._wtHighlight.Collapsed then
          self._wtHighlight:Collapsed()
        end
      end
      if bDragStart then
        self:_AddClickHintTips(bSimulateDrag)
      end
    end
    if item == equipItem and Module.CommonWidget:GetCurDragDropInfo() and not Module.CommonWidget:GetCurDragDropInfo().bSimulation then
      if bDragStart then
        self:_HideAllWidgetsExceptMainIcon()
      else
        self:RefreshView()
      end
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 969-975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:BindPostRefreshFunc]
WarehouseEquipSlotView.BindPostRefreshFunc = function(self, fPostItemRefresh)
  self._fPostItemRefresh = fPostItemRefresh
  local wtMainItem = self:GetMainItemView()
  if wtMainItem then
    wtMainItem:BindPostRefreshFunc(self._fPostItemRefresh)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 980-1036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_CheckShowKeyIconTextInHD]
WarehouseEquipSlotView.CheckShowKeyIconTextInHD = function(self, bForceHideNameOnDrag)
  if not IsHD() then
    return
  end
  bForceHideNameOnDrag = setdefault(bForceHideNameOnDrag, false)
  if not self._wtKeyIconText and (self._slotType == ESlotType.MainWeaponLeft or self._slotType == ESlotType.MainWeaponRight) then
    local rootCanvas = self:Wnd("wtRootCanvas", UIWidgetBase)
    local keyIconWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.HDWHEquipKeyIconBoxText, rootCanvas)
    local keyIconIns = getfromweak(keyIconWeakIns)
    if keyIconIns then
      self._wtKeyIconText = keyIconIns
      UIUtil.SetWidgetToParent_Full(self._wtKeyIconText, rootCanvas)
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtKeyIconText)
      canvasSlot:SetZOrder(15)
    end
  end
  local slot = self:_GetSelfSlot()
  local item = slot:GetEquipItem()
  if self._wtKeyIconText and self._slotType == ESlotType.MainWeaponLeft then
    self._wtKeyIconText:SelfHitTestInvisible()
    if bForceHideNameOnDrag then
      self._wtKeyIconText:SetWeaponSlotActionData(ACTION_NAME_SWITCH_TO_WEAPON_1, nil, nil)
    else
      self._wtKeyIconText:SetWeaponSlotActionData(ACTION_NAME_SWITCH_TO_WEAPON_1, item and item.shortName, item and item.shortNameSec)
    end
  else
    if self._wtKeyIconText and self._slotType == ESlotType.MainWeaponRight then
      self._wtKeyIconText:SelfHitTestInvisible()
      if bForceHideNameOnDrag then
        self._wtKeyIconText:SetWeaponSlotActionData(ACTION_NAME_SWITCH_TO_WEAPON_2, nil, nil)
      else
        self._wtKeyIconText:SetWeaponSlotActionData(ACTION_NAME_SWITCH_TO_WEAPON_2, item and item.shortName, item and item.shortNameSec)
      end
    else
    end
  end
  if self._wtKeyIconText and self._wtKeyIconText._wtKeyIcon then
    self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1038-1077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_CheckShowTwoLineTextInMobile]
WarehouseEquipSlotView.CheckShowTwoLineTextInMobile = function(self, bForceHideNameOnDrag)
  if IsHD() then
    return
  end
  bForceHideNameOnDrag = setdefault(bForceHideNameOnDrag, false)
  if not self._wtKeyIconText and (self._slotType == ESlotType.MainWeaponLeft or self._slotType == ESlotType.MainWeaponRight) then
    local rootCanvas = self:Wnd("wtRootCanvas", UIWidgetBase)
    local keyIconWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WHEquipKeyIconBoxText, rootCanvas)
    local keyIconIns = getfromweak(keyIconWeakIns)
    if keyIconIns then
      self._wtKeyIconText = keyIconIns
      UIUtil.SetWidgetToParent_Full(self._wtKeyIconText, rootCanvas)
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtKeyIconText)
      canvasSlot:SetZOrder(15)
    end
  end
  if self._wtKeyIconText and (self._slotType == ESlotType.MainWeaponLeft or self._slotType == ESlotType.MainWeaponRight) then
    self._wtKeyIconText:SelfHitTestInvisible()
    if bForceHideNameOnDrag then
      if not hasdestroy(self._wtKeyIconText) then
        self._wtKeyIconText:SetWeaponSlotTopLeftText(nil, nil)
      end
    else
      local slot = self:_GetSelfSlot()
      local item = slot:GetEquipItem()
      self._wtKeyIconText:SetWeaponSlotTopLeftText(item and item.shortName, item and item.shortNameSec)
    end
  elseif self._wtKeyIconText then
    self._wtKeyIconText:Collapsed()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1080-1084.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_HideAllWidgetsExceptMainIcon]
WarehouseEquipSlotView.HideAllWidgetsExceptMainIcon = function(self)
  if self._wtKeyIconText then
    self._wtKeyIconText:Collapsed()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1086-1105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_AddClickHintTips]
WarehouseEquipSlotView.AddClickHintTips = function(self, bAdd)
  if bAdd then
    local uiIns, uiInsId = Facade.UIManager:AddSubUI(self, UIName2ID.IVTipMaskComponent, self._canvasPanel)
    local clickHintIns = getfromweak(uiIns)
    self.hintInsId = uiInsId
    if clickHintIns then
      local hintCanvas = UWidgetLayoutLibrary.SlotAsCanvasSlot(clickHintIns)
      local commonAnchor = FAnchors()
      local commonOffset = FMargin(0, 0, 0, 0)
      commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
      commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
      hintCanvas:SetAnchors(commonAnchor)
      hintCanvas:SetOffsets(commonOffset)
      clickHintIns:SetTipText(InventoryConfig.Loc.Click2Equip)
      clickHintIns:Visible()
    end
  else
    Facade.UIManager:RemoveSubUI(self, UIName2ID.IVTipMaskComponent, self.hintInsId)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1109-1123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_EnableInputTypeChangedHandle]
WarehouseEquipSlotView.EnableInputTypeChangedHandle = function(self, bEnable)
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

-- Original source @WarehouseEquipSlotView.lua, lines 1124-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_HandleInputTypeChanged]
WarehouseEquipSlotView.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.MouseAndKeyboard then
    if self._wtKeyIconText and self._wtKeyIconText._wtKeyIcon then
      self._wtKeyIconText._wtKeyIcon:SelfHitTestInvisible()
      self._wtKeyIconText._wtKeyIcon:InitAllKeyIcons()
    end
  elseif self._wtKeyIconText and self._wtKeyIconText._wtKeyIcon then
    self._wtKeyIconText._wtKeyIcon:Collapsed()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1148-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:BindScrollBox]
WarehouseEquipSlotView.BindScrollBox = function(self, scrollBox)
  if self._bindScrollBox ~= scrollBox then
    if self._bindScrollBox then
      self._bindScrollBox.OnUserScrolled:Remove(self.OnSlotScroll, self)
      self._bindScrollBox.OnScrollEnd:Remove(self.OnScrollEnd, self)
    end
    self._bindScrollBox = scrollBox
    if self._bindScrollBox then
      self._bindScrollBox.OnUserScrolled:Add(self.OnSlotScroll, self)
      self._bindScrollBox.OnScrollEnd:Add(self.OnScrollEnd, self)
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1162-1168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:UnBindScrollBox]
WarehouseEquipSlotView.UnBindScrollBox = function(self)
  if self._bindScrollBox then
    self._bindScrollBox.OnUserScrolled:Remove(self.OnSlotScroll, self)
    self._bindScrollBox.OnScrollEnd:Remove(self.OnScrollEnd, self)
  end
  self._bindScrollBox = nil
end

-- Original source @WarehouseEquipSlotView.lua, lines 1170-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnScrollEnd]
WarehouseEquipSlotView.OnScrollEnd = function(self)
  if not self:IsInRecycleMode() then
    return
  end
  self._bNeedToScroll = false
  self:OnSlotScroll_Internal()
end

-- Original source @WarehouseEquipSlotView.lua, lines 1178-1183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnSlotScroll]
WarehouseEquipSlotView.OnSlotScroll = function(self, destOffset)
  if not self:IsInRecycleMode() then
    return
  end
  LuaTickController:Get():RegisterTick(self)
end

-- Original source @WarehouseEquipSlotView.lua, lines 1185-1190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:CancelGetScrollBoxHeight]
WarehouseEquipSlotView.CancelGetScrollBoxHeight = function(self)
  if self._getScrollBoxHeightHandle then
    Timer.CancelDelay(self._getScrollBoxHeightHandle)
    self._getScrollBoxHeightHandle = nil
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1192-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:TryGetScrollBoxHeight]
WarehouseEquipSlotView.TryGetScrollBoxHeight = function(self, bForce)
  bForce = setdefault(bForce, false)
  if not self:IsInRecycleMode() then
    return
  end
  if bForce then
    self:CancelGetScrollBoxHeight()
  else
    if self._boxHeight > 0 then
      return
    end
    if self._getScrollBoxHeightHandle then
      return
    end
  end
  self._getScrollBoxHeightHandle = Timer.DelayCall(LuaGlobalConst.TIMER_DURACTION_FOR_ONE_FLAME, self.GetScrollBoxHeight, self)
end

-- Original source @WarehouseEquipSlotView.lua, lines 1210-1233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:GetScrollBoxHeight]
WarehouseEquipSlotView.GetScrollBoxHeight = function(self)
  if not self:IsInRecycleMode() then
    return
  end
  local previousBoxHeight = self._boxHeight
  self._boxHeight = self:GetRealtimeScrollBoxHeight()
  self:CancelGetScrollBoxHeight()
  if self._boxHeight <= 0 then
    if 0 < self._remainTryGetScrollBoxHeightTimes then
      self._remainTryGetScrollBoxHeightTimes = self._remainTryGetScrollBoxHeightTimes - 1
      loginfo("WarehouseEquipSlotView:GetScrollBoxHeight fail to get self._boxHeight, remain", self._remainTryGetScrollBoxHeightTimes, "times, try again.", self._slotGroup, self._slotType)
      self:TryGetScrollBoxHeight()
    else
      loginfo("WarehouseEquipSlotView:GetScrollBoxHeight fail to get self._boxHeight, remain", self._remainTryGetScrollBoxHeightTimes, "times, not try.", self._slotGroup, self._slotType)
    end
  else
    self._remainTryGetScrollBoxHeightTimes = InventoryConfig.DefaultRemainTryGetScrollBoxHeightTimes
    loginfo("WarehouseEquipSlotView:GetScrollBoxHeight succeed to get self._boxHeight =", self._boxHeight, self._slotGroup, self._slotType)
    if previousBoxHeight ~= self._boxHeight then
      self:OnSlotScroll()
    end
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1235-1270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:OnSlotScroll_Internal]
WarehouseEquipSlotView.OnSlotScroll_Internal = function(self)
  if not self:IsInRecycleMode() then
    logwarning("WarehouseEquipSlotView:OnSlotScroll_Internal self:IsInRecycleMode() == false")
    return
  end
  if self._boxHeight <= 0 then
    logwarning("WarehouseEquipSlotView:OnSlotScroll_Internal TryGetScrollBoxHeight because self._boxHeight<=0", self._slotGroup, self._slotType)
    self:TryGetScrollBoxHeight()
    return
  end
  local realtimeBoxHeight = self:GetRealtimeScrollBoxHeight()
  if realtimeBoxHeight ~= self._boxHeight then
    logwarning(string.format("WarehouseEquipSlotView:OnSlotScroll_Internal group=%s type=%s self._boxHeight changed from %f to %f", tostring(self._slotGroup), tostring(self._slotType), self._boxHeight, realtimeBoxHeight))
    self._boxHeight = realtimeBoxHeight
  end
  local selfSlot = self:_GetSelfSlot()
  local item = selfSlot and selfSlot:GetEquipItem()
  if not item then
    return
  end
  local destOffset = self._bindScrollBox:GetScrollOffset()
  local bToShow, size, viewportTop, viewportBottom = self:IsItemViewShouldShow(destOffset)
  local wtMainItem = self:GetMainItemView()
  if bToShow then
    if not wtMainItem then
      self:RefreshView()
    end
  elseif not self._bNeedToScroll and wtMainItem then
    self:FreeMainItemView()
  end
  loginfo("WarehouseEquipSlotView:OnSlotScroll_Internal", self._slotGroup, self._slotType, math.floor(destOffset), size, math.floor(viewportTop), math.floor(viewportBottom), bToShow and "show" or "hide")
end

-- Original source @WarehouseEquipSlotView.lua, lines 1272-1288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:IsItemViewShouldShow]
WarehouseEquipSlotView.IsItemViewShouldShow = function(self, destOffset, tolerance)
  tolerance = setdefault(tolerance, ItemConfig.DefaultItemViewSize / 2)
  local relativeOffset
  local curOffset = self._bindScrollBox:GetScrollOffset()
  local selfGeometry = self:GetCachedGeometry()
  local size = selfGeometry.Size
  local x, y = ULuaExtension.MemOpt_GetRelativeOffset(self._bindScrollBox, self, 0, 0)
  relativeOffset = y
  if destOffset then
    relativeOffset = relativeOffset + destOffset - curOffset
  end
  local viewportTop = relativeOffset - tolerance
  local viewportBottom = relativeOffset + self:GetRealtimeScrollBoxHeight() + tolerance
  return not size:IsNearlyZero(0.01) and viewportTop <= size.Y and 0 <= viewportBottom, size.Y, viewportTop, viewportBottom
end

-- Original source @WarehouseEquipSlotView.lua, lines 1290-1295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:GetRealtimeScrollBoxHeight]
WarehouseEquipSlotView.GetRealtimeScrollBoxHeight = function(self)
  if not self:IsInRecycleMode() then
    return 0
  end
  return self._bindScrollBox:GetBoxHeight()
end

-- Original source @WarehouseEquipSlotView.lua, lines 1297-1300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:IsInRecycleMode]
WarehouseEquipSlotView.IsInRecycleMode = function(self)
  return InventoryConfig.bEnableScrollDispatch and InventoryConfig.bEnableEquipSlotScrollDispatch and self._bindScrollBox ~= nil
end

-- Original source @WarehouseEquipSlotView.lua, lines 1302-1306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnNotifyResolutionResized]
WarehouseEquipSlotView.OnNotifyResolutionResized = function(self)
  if self:IsInRecycleMode() then
    self:TryGetScrollBoxHeight(true)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1308-1334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:Update]
WarehouseEquipSlotView.Update = function(self)
  if not self:IsInRecycleMode() then
    LuaTickController:Get():RemoveTick(self)
    return
  end
  local currentOffset = self._bindScrollBox:GetScrollOffset()
  if self._cachedScrollOffset == currentOffset then
    if self._timeToRemoveTick <= 0 then
      self._timeToRemoveTick = TimeUtil.GetCurrentTimeMillis() + 1
    elseif TimeUtil.GetCurrentTimeMillis() >= self._timeToRemoveTick then
      LuaTickController:Get():RemoveTick(self)
      self:OnScrollEnd()
      self._bRefreshAllItemView = false
      self._timeToRemoveTick = 0
    end
  else
    self._timeToRemoveTick = 0
  end
  self._cachedScrollOffset = currentOffset
  self:OnSlotScroll_Internal()
  if self._cachedScrollOffset == currentOffset then
    self._bRefreshAllItemView = false
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1336-1340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnChangeSafeBoxState]
WarehouseEquipSlotView.OnChangeSafeBoxState = function(self)
  if self:IsInRecycleMode() and ItemOperaTool.CheckRunWarehouseLogic() then
    self:TryGetScrollBoxHeight(true)
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1342-1347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnScrollBoxStartScroll]
WarehouseEquipSlotView.OnScrollBoxStartScroll = function(self, scrollBox)
  if self:IsInRecycleMode() and self._bindScrollBox == scrollBox then
    self:OnSlotScroll()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1349-1369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:CheckHideCurrentItemView]
WarehouseEquipSlotView.CheckHideCurrentItemView = function(self)
  local wtMainItem = self:GetMainItemView()
  if wtMainItem and wtMainItem.item and self:_GetSelfSlot() and self:_GetSelfSlot():GetEquipItem() ~= wtMainItem.item then
    wtMainItem:Collapsed()
    if self._wtBgImg then
      self._wtBgImg:SelfHitTestInvisible()
    end
    self._wtEmptyIconRoot:SelfHitTestInvisible()
    if self._wtKeyIconText then
      self._wtKeyIconText:Collapsed()
    end
    local type
    if self.bUseDotLine then
      type = StyleIndex.NotEquippedDotted
    else
      type = StyleIndex.NotEquippedLined
    end
    self:SetCppValue("Type", type)
    self:BP_SetType()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1371-1383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnLootObjInitData]
WarehouseEquipSlotView.OnLootObjInitData = function(self, GamePickupType)
  if GamePickupType == EGamePickupType.NearbyDeadBody then
    if self._slotGroup == ESlotGroup.DeadBody then
      loginfo("WarehouseEquipSlotView:_OnLootObjInitData", self._slotGroup, self._slotType)
      self:CheckHideCurrentItemView()
    end
  elseif (GamePickupType == EGamePickupType.DropContainer or GamePickupType == EGamePickupType.SceneBox) and self._slotGroup == ESlotGroup.Nearby then
    loginfo("WarehouseEquipSlotView:_OnLootObjInitData", self._slotGroup, self._slotType)
    self:CheckHideCurrentItemView()
  end
end

-- Original source @WarehouseEquipSlotView.lua, lines 1385-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnFocusReceived]
WarehouseEquipSlotView.OnFocusReceived = function(self)
  if not IsHD() then
    return
  end
  InventoryNavManager.SetCurrentFocusEquipSlotView(self)
  loginfo("---InventoryNavManager:Set Start Item as: ", self._slotType, "---")
end

-- Original source @WarehouseEquipSlotView.lua, lines 1394-1401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_OnFocusLost]
WarehouseEquipSlotView.OnFocusLost = function(self)
  if not IsHD() then
    return
  end
  InventoryNavManager.SetCurrentFocusEquipSlotView(nil)
  loginfo("---InventoryNavManager:Set Start Item as:  nil (BlankItem Focus Lost) ---")
end

-- Original source @WarehouseEquipSlotView.lua, lines 1404-1427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseEquipSlotView][string:_EmptySlotShowMask]
WarehouseEquipSlotView.EmptySlotShowMask = function(self, bEnterSellMode)
  local selfSlot = self:_GetSelfSlot()
  local item = selfSlot and selfSlot:GetEquipItem()
  if not item then
    Facade.UIManager:ClearSubUIByParent(self, self._wtForGuide)
    if bEnterSellMode then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.IVGreyMask, self._wtForGuide)
      if weakUIIns and instanceID then
        local geryMask = getfromweak(weakUIIns)
        if geryMask then
          local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(geryMask)
          if canvasSlot then
            local commonAnchor = FAnchors()
            commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
            commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
            canvasSlot:SetAnchors(commonAnchor)
            canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
          end
          geryMask:Visible()
        end
      end
    end
  end
end

return WarehouseEquipSlotView
