-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse
-- Debug sources: @Warehouse.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Warehouse = {}

-- Original source @Warehouse.lua, lines 29-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:Ctor]
Warehouse.Ctor = function(self)
  self._bInGridMode = true
  self._curShowDepositId = ESlotType.MainContainer
  self._curSortClassId = eDepositSortClass.weapon
  self._curItemList = {}
  self._curSelectedPos = -1
  self._lastSelectedPos = -1
  self._wtGridRoot = self:Wnd("wtGridRoot", UIWidgetBase)
  self._wtDepositScrollBox = self:Wnd("wtDepositScrollBox", UIScrollBox)
  Module.Inventory:InitItemScrollBoxParams(self._wtDepositScrollBox)
  self._wtDepositScrollBox:Event("OnUserScrolled", self._OnUserScrolled, self)
  self._wtDepositSlotView = self:Wnd("wtDepositSlotView", InvSlotView)
  self._wtDepositSlotView.bUseGlobalPool = false
  self._wtDepositSlotView:InitServerSlot(ESlotType.MainContainer)
  if InventoryConfig.bEnablePreCreate then
    self._wtDepositSlotView:PreloadItemViews()
  end
  self._wtFilterIcon = self:Wnd("wtFilterIcon", UIImage)
  self._wtFilterText = self:Wnd("wtFilterText", UITextBlock)
  self._wtFilterNum = self:Wnd("wtFilterNum", UITextBlock)
  self._wtshadow = self:Wnd("touyin", UIImage)
  self._wtWarehouseTitleBar = self:Wnd("wtWarehouseTitleBar", UIImage)
  self._wtWarehouseIcon = self:Wnd("wtWarehouseIcon", UIImage)
  self._upMaskSlot = self:Wnd("DFNamedSlot_UpMask", UIWidgetBase)
  self._upMaskSlot:Collapsed()
  self._downMaskSlot = self:Wnd("DFNamedSlot_DownMask", UIWidgetBase)
  self._downMaskSlot:Collapsed()
  self._jumpBlackSitePanel = self:Wnd("wtJumpBlackPanel", UIWidgetBase)
  self._jumpBlackSiteBtn = self:Wnd("jumpBlackSiteBtn", DFCommonButtonOnly)
  self._jumpBlackSiteBtn:Event("OnClicked", self.JumpBlackSiteBtn, self)
  self._jumpBlackSiteBtn.wtCommonBtn.ButtonInternal:Event("OnFocusReceivedEvent", self.OnFucusReceivedJumpBlackSiteBtn, self)
  self._jumpBlackSiteBtn.wtCommonBtn.ButtonInternal:Event("OnFocusLostEvent", self.OnFocusLostJumpBlackSiteBtn, self)
  if IsHD() and self._jumpBlackSiteBtn and self._jumpBlackSiteBtn:GetKeyIconWidget() then
    self._jumpBlackSiteBtn:GetKeyIconWidget():Collapsed()
  end
  self._jumpBlackSiteBtn:SetMainTitle(Module.Inventory.Config.Loc.LevelupWarehouseToUnlockMoreExtSlots_ConfirmBtnText)
  self._wtExtensionVIPpanel = self:Wnd("wtExtensionVIPpanel", UINamedSlot)
end

-- Original source @Warehouse.lua, lines 92-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:Destroy]
Warehouse.Destroy = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
end

-- Original source @Warehouse.lua, lines 102-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:OnOpen]
Warehouse.OnOpen = function(self)
  self._wtDepositSlotView:BindScrollBox(self._wtDepositScrollBox)
  if not IsHD() then
    self:_CreateAutoScrollWidget()
  end
end

-- Original source @Warehouse.lua, lines 111-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:OnClose]
Warehouse.OnClose = function(self)
  if self._buttonDownHandle then
    self._jumpBlackSiteBtn:RemoveEvent("OnFocusReceivedEvent")
    self._jumpBlackSiteBtn:RemoveEvent("OnFocusLostEvent")
    UIUtil.RemoveScrollBoxClickStopScroll(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
  Facade.UIManager:ClearAllSubUI(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
end

-- Original source @Warehouse.lua, lines 126-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:OnShow]
Warehouse.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.Reward.Config.Events.evtChooseInventoryReward, self._OnOpenBlindBoxSuccess, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtWidgetIntoView, self.WidgetScrollIntoView, self)
  if self._autoScrollWidget then
    self._autoScrollWidget:EnableComponent(true)
  end
  if DFHD_LUA == 1 then
  else
    self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragStart, self._ShowScrollWidget, self)
    self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDrop, self._HideScrollWidget, self)
    self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragCancelled, self._HideScrollWidget, self)
  end
  Module.Inventory.Field:SetCurDepositId(self._curShowDepositId)
  self._buttonDownHandle = UIUtil.AddScrollBoxClickStopScroll(self._wtDepositScrollBox, self)
end

-- Original source @Warehouse.lua, lines 148-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:OnHide]
Warehouse.OnHide = function(self)
  self:RemoveAllLuaEvent()
  Module.Inventory.Field:SetCurDepositId(ESlotType.MainContainer)
  if self._buttonDownHandle then
    UIUtil.RemoveScrollBoxClickStopScroll(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
  if IsHD() then
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  else
    self:_HideScrollWidget()
    if self._autoScrollWidget then
      self._autoScrollWidget:EnableComponent(false)
    end
  end
end

-- Original source @Warehouse.lua, lines 188-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:ShowInGridMode]
Warehouse.ShowInGridMode = function(self, depositId, item)
  self._curShowDepositId = depositId or self._curShowDepositId
  Module.Inventory.Field:SetCurDepositId(self._curShowDepositId)
  self._bInGridMode = true
  self._bInMultiSellMode = false
  self._wtGridRoot:SelfHitTestInvisible()
  local bDepositChange = self._wtDepositSlotView.itemSlot.SlotType ~= self._curShowDepositId
  self._wtDepositSlotView:InitServerSlot(self._curShowDepositId, ESlotGroup.Player)
  InventoryNavManager.RegisterSlotView(self._wtDepositSlotView)
  self._wtDepositSlotView:RefreshView()
  self:_RefreshDepositCapacity()
  self:_RefreshJumpPanelState()
  if bDepositChange then
    Timer.DelayCall(0.1, self._ScrollToItem, self, item)
    Timer.DelayCall(0.1, self._UpdateScrollBoxOffset, self)
  else
    self:_ScrollToItem(item)
  end
end

-- Original source @Warehouse.lua, lines 215-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_ScrollToItem]
Warehouse.ScrollToItem = function(self, item)
  if item then
    self._wtDepositSlotView:ScrollToItem(item)
  end
end

-- Original source @Warehouse.lua, lines 221-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_UpdateScrollBoxOffset]
Warehouse.UpdateScrollBoxOffset = function(self)
  if not IsHD() then
    self._autoScrollWidget:UpdateCacheMaxOffset()
  end
end

-- Original source @Warehouse.lua, lines 227-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_SetScrollBarOvert]
Warehouse.SetScrollBarOvert = function(self)
  local offset = self._wtDepositScrollBox:GetScrollOffset()
  local scrollBoxSize = self._wtDepositScrollBox:GetCachedGeometry():GetLocalSize()
  local slotViewSize = self._wtDepositSlotView:GetCachedGeometry():GetLocalSize()
  if 0 < offset or 0 < slotViewSize.Y - scrollBoxSize.Y then
    self._wtDepositScrollBox:SetScrollBarVisibility(ESlateVisibility.Visible)
  else
    self._wtDepositScrollBox:SetScrollBarVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @Warehouse.lua, lines 239-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:ShowInListMode]
Warehouse.ShowInListMode = function(self, sortClassId)
  if not self._wtFilterScrollGridBox then
    return
  end
  self._curSortClassId = sortClassId or self._curSortClassId
  self._lastSelectedPos = self._curSelectedPos
  self._curSelectedPos = 0
  self._bInGridMode = false
  self._wtGridRoot:Hidden()
  local sortClassRow = InventoryLogic.GetSortClassRowById(self._curSortClassId)
  local sortClassName = sortClassRow.ClassName
  if sortClassName then
    self._wtFilterText:SelfHitTestInvisible()
    local finalFilterStr = string.format(InventoryConfig.Loc.WarehouseFilterTitle_Prefix, sortClassName)
    self._wtFilterText:SetText(finalFilterStr)
  else
    self._wtFilterText:Collapsed()
  end
  self:_GetItemListData()
  self:_RefreshFilterTitle()
  self._wtFilterScrollGridBox:RefreshVisibleItems()
end

-- Original source @Warehouse.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:IsInGridMode]
Warehouse.IsInGridMode = function(self)
  return self._bInGridMode
end

-- Original source @Warehouse.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:IsInListMode]
Warehouse.IsInListMode = function(self)
  return not self._bInGridMode
end

-- Original source @Warehouse.lua, lines 276-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SortWarehouse]
Warehouse.SortWarehouse = function(self)
  if self._bInGridMode then
    Server.InventoryServer:DoSortSlots({
      self:GetCurrentShowDepositId()
    })
  end
end

-- Original source @Warehouse.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:GetWarehouseSlotView]
Warehouse.GetWarehouseSlotView = function(self)
  return self._wtDepositSlotView
end

-- Original source @Warehouse.lua, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:GetCurrentShowDepositId]
Warehouse.GetCurrentShowDepositId = function(self)
  return self._curShowDepositId
end

-- Original source @Warehouse.lua, lines 290-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SetInMultiSellMode]
Warehouse.SetInMultiSellMode = function(self, bInMultiSellMode)
  self._bInMultiSellMode = bInMultiSellMode
  self:_RefreshDepositTitle()
end

-- Original source @Warehouse.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:PlayInAnim]
Warehouse.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.In_Anim)
end

-- Original source @Warehouse.lua, lines 299-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SetJumpPanelInteraction]
Warehouse.SetJumpPanelInteraction = function(self, bShowPanel)
  if self._jumpBlackSitePanel:GetVisibility() == ESlateVisibility.Collapsed then
    return
  elseif bShowPanel then
    self._jumpBlackSitePanel:Visible()
  else
    self._jumpBlackSitePanel:HitTestInvisible()
  end
end

-- Original source @Warehouse.lua, lines 312-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SetSellGridHeight]
Warehouse.SetSellGridHeight = function(self, bInSellMode)
  local scrollBoxCanvas = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtDepositScrollBox)
  local scrollBoxSize = scrollBoxCanvas:GetSize()
  if bInSellMode then
    scrollBoxCanvas:SetSize(FVector2D(scrollBoxSize.X, 84))
  else
    scrollBoxCanvas:SetSize(FVector2D(scrollBoxSize.X, 2))
  end
end

-- Original source @Warehouse.lua, lines 330-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_CreateAutoScrollWidget]
Warehouse.CreateAutoScrollWidget = function(self)
  local newTabWeakIns, newTab
  newTabWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseDragDropMask, self._upMaskSlot)
  newTab = getfromweak(newTabWeakIns)
  if newTab then
    self._wtUpMask = newTab
    self._wtUpMask:SetRenderOpacity(0)
  end
  newTabWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseDragDropMask, self._downMaskSlot)
  newTab = getfromweak(newTabWeakIns)
  if newTab then
    self._wtDownMask = newTab
    self._wtDownMask:SetRenderOpacity(0)
  end
  self:_InitAutoScrollWidget()
  self:_InitScrollWidgetVisibility()
end

-- Original source @Warehouse.lua, lines 351-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_InitAutoScrollWidget]
Warehouse.InitAutoScrollWidget = function(self)
  local param = {}
  param.upMask = self._wtUpMask
  param.downMask = self._wtDownMask
  param.scrollSpeed = DFMGlobalConst.GetDepositConstNumber("AutoScrollSpeed", InventoryConfig.AUTO_SCROLL_SPEED)
  param.bindScrollBox = self._wtDepositScrollBox
  param.scrollCaller = self
  self._autoScrollWidget = Module.CommonWidget:CreateScrollComponent(param, self)
  local LootingConfig = Module.Looting.Config
  self._autoScrollWidget:SetConstantAccelerationMode(LootingConfig.SCROLL_ACCELERATION, LootingConfig.SCROLL_MIN_SPEED, LootingConfig.SCROLL_MAX_SPEED)
  self._autoScrollWidget:EnableComponent(true)
end

-- Original source @Warehouse.lua, lines 374-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_InitScrollWidgetVisibility]
Warehouse.InitScrollWidgetVisibility = function(self)
  local function fOnDragEnterUp()
    if self._wtUpMask:GetRenderOpacity() > 0 then
      return
    end
    self._wtUpMask:SetType(1)
    self._wtUpMask:SetRenderOpacity(1)
    InventoryConfig.Events.evtAutoScrollVisible:Invoke(true, false)
  end

  local function fOnDragLeaveUp()
    self._wtUpMask:SetRenderOpacity(0)
    InventoryConfig.Events.evtAutoScrollVisible:Invoke(true, true)
  end

  local function fOnDropUp()
    self._wtUpShadow:Collapsed()
    InventoryConfig.Events.evtAutoScrollVisible:Invoke(true, true)
  end

  local function fOnDragEnterDown()
    if self._wtDownMask:GetRenderOpacity() > 0 then
      return
    end
    self._wtDownMask:SetType(1)
    self._wtDownMask:SetRenderOpacity(1)
    InventoryConfig.Events.evtAutoScrollVisible:Invoke(false, false)
  end

  local function fOnDragLeaveDown()
    self._wtDownMask:SetRenderOpacity(0)
    InventoryConfig.Events.evtAutoScrollVisible:Invoke(false, true)
  end

  local function fOnDropDown()
    self._wtDownShadow:Collapsed()
    InventoryConfig.Events.evtAutoScrollVisible:Invoke(false, true)
  end

  self._wtUpShadow = self:Wnd("wtUpShadow", CommonDragDropMask)
  self._wtUpShadow:SelfHitTestInvisible()
  self._wtUpShadow:BindDragEnter(fOnDragEnterUp)
  self._wtUpShadow:BindDragLeave(fOnDragLeaveUp)
  self._wtUpShadow:BindDrop(fOnDropUp)
  self._wtDownShadow = self:Wnd("wtDownShadow", CommonDragDropMask)
  self._wtDownShadow:SelfHitTestInvisible()
  self._wtDownShadow:BindDragEnter(fOnDragEnterDown)
  self._wtDownShadow:BindDragLeave(fOnDragLeaveDown)
  self._wtDownShadow:BindDrop(fOnDropDown)
end

-- Original source @Warehouse.lua, lines 422-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_ShowScrollWidget]
Warehouse.ShowScrollWidget = function(self)
  self._upMaskSlot:Visible()
  self._downMaskSlot:Visible()
  self._wtUpShadow:Visible()
  self._wtDownShadow:Visible()
end

-- Original source @Warehouse.lua, lines 429-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_HideScrollWidget]
Warehouse.HideScrollWidget = function(self)
  self._upMaskSlot:Collapsed()
  self._downMaskSlot:Collapsed()
  self._wtUpShadow:Collapsed()
  self._wtDownShadow:Collapsed()
end

-- Original source @Warehouse.lua, lines 436-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_StopScrollWidget]
Warehouse.StopScrollWidget = function(self)
  self._wtUpShadow:Collapsed()
  self._wtDownShadow:Collapsed()
end

-- Original source @Warehouse.lua, lines 446-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_GetItemListData]
Warehouse.GetItemListData = function(self)
  local filterFunc = InventoryLogic.GetFilterFunctionBySortClassId(self._curSortClassId)
  self._curItemList = {}
  for _, item in Server.InventoryServer:GetItemsIterator() do
    if item:IsInDepository() and (not filterFunc or filterFunc(item)) then
      table.insert(self._curItemList, item)
    end
  end
  table.sort(self._curItemList, ItemSortTool.SortSelectionDeposItem)
end

-- Original source @Warehouse.lua, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_OnGetListItemCount]
Warehouse.OnGetListItemCount = function(self)
  return #self._curItemList
end

-- Original source @Warehouse.lua, lines 464-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_OnProcessListItemWidget]
Warehouse.OnProcessListItemWidget = function(self, position, itemWidget)
  local itemData = self._curItemList[position + 1]
  if itemData then
    itemWidget:InitItem(itemData)
    
    local function fOnCellSelected(ins)
      if self._curSelectedPos ~= position then
        self._lastSelectedPos = self._curSelectedPos
        self._curSelectedPos = position
        self._wtFilterScrollGridBox:RefreshItem(self._curSelectedPos)
        if self._lastSelectedPos ~= -1 then
          self._wtFilterScrollGridBox:RefreshItem(self._lastSelectedPos)
        end
      end
    end
    
    itemWidget:BindCellClickDelegate(fOnCellSelected)
    if position == self._curSelectedPos then
      itemWidget:SetSelected(true)
    else
      itemWidget:SetSelected(false)
    end
  end
end

-- Original source @Warehouse.lua, lines 491-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_RefreshDepositCapacity]
Warehouse.RefreshDepositCapacity = function(self)
  local curShowDepositSlot = Server.InventoryServer:GetSlot(self._curShowDepositId)
  local curDurability = curShowDepositSlot:GetUsedCapacity()
  local maxDurability = curShowDepositSlot:GetTotalCapacity()
end

-- Original source @Warehouse.lua, lines 499-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_RefreshFilterTitle]
Warehouse.RefreshFilterTitle = function(self)
  self._wtFilterNum:SetText(tostring(#self._curItemList))
end

-- Original source @Warehouse.lua, lines 503-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_RefreshDepositTitle]
Warehouse.RefreshDepositTitle = function(self)
  if self._bInMultiSellMode then
  elseif self._curShowDepositId == ESlotType.MainContainer then
    InventoryConfig.Events.evtWarehouseChangeTitle:Invoke(InventoryConfig.Loc.WarehouseDepositoryTitle)
  else
    local extSlotId = Server.InventoryServer:GetExtIdByDepositId(self._curShowDepositId)
    local extSlot = Server.InventoryServer:GetSlot(extSlotId)
    local extItem = extSlot:GetEquipItem()
    ensure(extItem)
    InventoryConfig.Events.evtWarehouseChangeTitle:Invoke(extItem.name)
  end
end

-- Original source @Warehouse.lua, lines 530-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_RefreshVIPExtView]
Warehouse.RefreshVIPExtView = function(self)
  local extItem
  if self._curShowDepositId == ESlotType.VipDepositContainer then
    local extSlot = Server.InventoryServer:GetSlot(ESlotType.ExtensionVIP)
    extItem = extSlot and extSlot:GetEquipItem()
  end
  if extItem then
    local bExpire = ItemBaseTool.GetItemExpiredState(extItem)
    self._wtDepositSlotView:ShowGreyMask(bExpire, true)
    self:SetExtensionVIPState(true, extItem)
  else
    self._wtDepositSlotView:ShowGreyMask(false)
    self:SetExtensionVIPState(false)
  end
end

-- Original source @Warehouse.lua, lines 546-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_RefreshJumpPanelState]
Warehouse.RefreshJumpPanelState = function(self)
  local curStackUi = Facade.UIManager:GetCurrentStackUI()
  if self._curShowDepositId == ESlotType.MainContainer and curStackUi and curStackUi.UINavID == UIName2ID.WarehouseMain then
    self._jumpBlackSitePanel:SelfHitTestInvisible()
    if Module.CommonWidget:GetItemOperMode() == EItemOperaMode.SellMode then
      self._jumpBlackSitePanel:HitTestInvisible()
    end
    if ItemOperaTool.CheckRunSolChallengeMode() then
      self._jumpBlackSitePanel:Collapsed()
    end
  else
    self._jumpBlackSitePanel:Collapsed()
  end
end

-- Original source @Warehouse.lua, lines 564-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_OnItemMove]
Warehouse.OnItemMove = function(self, itemMoveInfo, changeNum)
  self:_RefreshDepositCapacity()
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  local item = itemMoveInfo.item
  if not self._bInGridMode then
    local filterFunc = InventoryLogic.GetFilterFunctionBySortClassId(self._curSortClassId)
    if (not filterFunc or filterFunc(item)) and (oldLoc and oldLoc.ItemSlot:IsDepositorySlot() or newLoc and newLoc.ItemSlot:IsDepositorySlot()) then
      self:_GetItemListData()
      self._wtFilterScrollGridBox:RefreshVisibleItems()
      self:_RefreshFilterTitle()
    end
  end
  if itemMoveInfo.bNeedScrollTo then
    self._wtDepositSlotView:ScrollToItem(item)
  end
end

-- Original source @Warehouse.lua, lines 595-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_OnOpenBlindBoxSuccess]
Warehouse.OnOpenBlindBoxSuccess = function(self, itemList)
  if itemList[1] then
    local allItemsViews = self._wtDepositSlotView:GetAllItemViews()
    for _, itemView in pairs(allItemsViews) do
      if itemView and itemView.item and itemView.item.gid == itemList[1].gid and not Module.CommonWidget:CheckItemSingleSelect(itemView.item) then
        local function fOnWarehouseDetailPanelLoaded(panel)
          if panel then
            panel:SetCancelItemSelectionWhenClose(true)
            
            if not Module.ItemDetail:CanOpenFoldDetail() then
              panel:SetHideInDraging(true)
            end
          end
        end
        
        Module.CommonWidget:SingleSelectItem(itemView.item, true)
        Module.ItemDetail:OpenItemDetailPanel(itemView.item, itemView, false, true, nil, nil, fOnWarehouseDetailPanelLoaded, nil, nil, nil)
        return
      end
    end
  end
end

-- Original source @Warehouse.lua, lines 620-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_OnUserScrolled]
Warehouse.OnUserScrolled = function(self, curoffset)
  if self._bDisableScroll and self._lockOffset then
    self._wtDepositScrollBox:SetScrollOffset(self._lockOffset)
  end
  if curoffset >= self._wtDepositScrollBox:GetScrollOffsetOfEnd() then
    self._wtshadow:Collapsed()
  else
    self._wtshadow:SelfHitTestInvisible()
  end
end

-- Original source @Warehouse.lua, lines 631-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SetScrollEnable]
Warehouse.SetScrollEnable = function(self, bEnable)
  self._lockOffset = self._wtDepositScrollBox:GetScrollOffset()
  self._bDisableScroll = not bEnable
end

-- Original source @Warehouse.lua, lines 636-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:WidgetScrollIntoView]
Warehouse.WidgetScrollIntoView = function(self, widget)
  self._wtDepositScrollBox:ScrollWidgetIntoView(widget, true, EDescendantScrollDestination.IntoView)
end

-- Original source @Warehouse.lua, lines 640-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:JumpBlackSiteBtn]
Warehouse.JumpBlackSiteBtn = function(self)
  Module.BlackSite:Jump(EBlackSiteDeviceName2Id.Warehouse, true, true, nil)
end

-- Original source @Warehouse.lua, lines 644-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:OnFucusReceivedJumpBlackSiteBtn]
Warehouse.OnFucusReceivedJumpBlackSiteBtn = function(self)
  if IsHD() then
    self._wtDepositScrollBox:ScrollToEnd()
    local CurrentSlot = Server.InventoryServer:GetSlot(self._curShowDepositId)
    Module.Inventory.Field:SetNavStartItemview(nil, true, 9, 51, CurrentSlot)
  end
end

-- Original source @Warehouse.lua, lines 660-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:OnFocusLostJumpBlackSiteBtn]
Warehouse.OnFocusLostJumpBlackSiteBtn = function(self)
  if IsHD() then
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  end
end

-- Original source @Warehouse.lua, lines 666-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SetExtensionVIPState].<upvalue:JumpToLockVipExtItem>
Warehouse.SetExtensionVIPState = function()
  if Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleBattlePass) then
    Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain)
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.BPLockTxt)
  end
end

-- Original source @Warehouse.lua, lines 674-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SetExtensionVIPState].<upvalue:TransferAllItemsInVIPExt>
Warehouse.SetExtensionVIPState__L674_714 = function(depositId)
  local items2Transfer = {}
  local targetSlot = Server.InventoryServer:GetSlot(depositId)
  local insideItems = targetSlot:GetItems()
  for _, item in ipairs(insideItems) do
    table.insert(items2Transfer, item)
  end
  if #items2Transfer == 0 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseNothing2Transfer)
    InventoryConfig.Events.evtWareHouseTransferEnd:Invoke()
    return
  end
  Module.Inventory.Config.Events.evtSaveExpansionNum:Invoke()
  local toDepositIds = Server.InventoryServer:GetAllDepositIds()
  local isTransferSeccess
  ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.ClearBag
  for _, item in ipairs(items2Transfer) do
    for _, depositId in pairs(toDepositIds) do
      local otherDepositSlot = Server.InventoryServer:GetSlot(depositId)
      if ItemOperaTool.DoPlaceItem(item, otherDepositSlot, false) then
        isTransferSeccess = true
      end
    end
  end
  if not isTransferSeccess then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.InventorySpaceLacking)
  end

  local function fTransferCallback(res)
    if res.result == 0 then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllSuccess)
      Module.Inventory.Config.Events.evtCompareExpansionNum:Invoke()
    else
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllFail)
    end
    InventoryConfig.Events.evtWareHouseTransferEnd:Invoke(res)
  end

  Server.InventoryServer:SyncInventoryChanged(fTransferCallback, {allow_partly = true, is_transfer_all = true})
end

-- Original source @Warehouse.lua, lines 716-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:SetExtensionVIPState]
Warehouse.SetExtensionVIPState__L716_753 = function(self, bShowPanel, extItem)
  if bShowPanel then
    self._wtExtensionVIPpanel:Visible()
    if not self._maskPanel then
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ContainerMask, self._wtExtensionVIPpanel, nil, extItem)
      self._maskPanel = getfromweak(weakIns)
    end
    if ItemOperaTool.bInSettlement then
      self._maskPanel:HideLeftBtn()
    end
    self._maskPanel:Visible()
    local maskType, maskTitle
    if extItem.expireTimesTamp == 0 then
      maskType = InventoryConfig.EContainerMaskType.JumpState
      maskTitle = string.format(Module.Inventory.Config.Loc.ItemUnLockText, extItem.name)
      self._maskPanel:BindUnLockBtn(SafeCallBack(JumpToLockVipExtItem, nil))
      self._maskPanel:SetGotoUnlockBtnTitle(Module.BlackSite.Config.Loc.BlackSiteGoToUnlock)
    elseif ItemBaseTool.GetItemExpiredState(extItem) then
      maskType = InventoryConfig.EContainerMaskType.ExpiredStatus
      maskTitle = string.format(Module.Inventory.Config.Loc.ExpiredMaskTips, extItem.name)
      self._maskPanel:BindLeftBtn(SafeCallBack(JumpToLockVipExtItem, nil))
      self._maskPanel:BindRightBtn(function()
        TransferAllItemsInVIPExt(self._curShowDepositId)
      end)
      self._maskPanel:SetLeftBtnTitle(Module.Inventory.Config.Loc.RenalTxt)
      self._maskPanel:SetRightBtnTitle(Module.Inventory.Config.Loc.TransferAll)
    else
      maskType = InventoryConfig.EContainerMaskType.NormalState
      maskTitle = extItem.name
      self._maskPanel:SetExpiredTime(CommonWidgetLogic.GetRemainTime(extItem.expireTimesTamp))
    end
    self._maskPanel:InitWidgetPanel(maskType, maskTitle)
  else
    self._wtExtensionVIPpanel:Collapsed()
  end
end

-- Original source @Warehouse.lua, lines 756-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:TryFocusToFirstItem]
Warehouse.TryFocusToFirstItem = function(self)
  if not WidgetUtil.IsGamepad() then
    return
  end
  local CurrentSlot = Server.InventoryServer:GetSlot(self._curShowDepositId)
  if CurrentSlot then
    local GID = CurrentSlot:GetFirstItem()
    if GID ~= 0 then
      local targetItem = Server.InventoryServer:GetItemByGid(GID)
      if targetItem then
        local slotView = self._wtDepositSlotView
        if slotView then
          targetItemView = slotView:GetNavigationItemView(targetItem)
          if targetItemView then
            if self._checkTimerHandle then
              self._checkTimerHandle:Start()
              return
            end
            InventoryConfig.Events.evtCreateWarehouseNavgroupOnly:Invoke()
            self._checkTimerHandle = Timer:NewIns(0.02, 0)
            self._checkTimerHandle:AddListener(self._TryFocusToFirstItem, self)
            self._checkTimerHandle:Start()
            WidgetUtil.SetUserFocusToWidget(targetItemView, true)
            return true
          end
        end
      end
    else
      InventoryConfig.Events.evtSellModeFocusFirstItemFailed:Invoke()
    end
  end
  return false
end

-- Original source @Warehouse.lua, lines 792-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:_TryFocusToFirstItem]
Warehouse.TryFocusToFirstItem__L792_800 = function(self)
  if targetItemView ~= nil then
    WidgetUtil.SetUserFocusToWidget(targetItemView, true)
  end
  if self._checkTimerHandle then
    self._checkTimerHandle:Stop()
    self._checkTimerHandle = nil
  end
end

-- Original source @Warehouse.lua, lines 803-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:GetIsInMultiSellMode]
Warehouse.GetIsInMultiSellMode = function(self)
  return self._bInMultiSellMode
end

-- Original source @Warehouse.lua, lines 808-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.Warehouse][string:TryStartMultiSell]
Warehouse.TryStartMultiSell = function(self)
end

return Warehouse
