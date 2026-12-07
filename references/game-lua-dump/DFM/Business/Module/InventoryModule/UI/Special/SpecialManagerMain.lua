-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain
-- Debug sources: @SpecialManagerMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SpecialManagerMain = {}

-- Original source @SpecialManagerMain.lua, lines 18-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:Ctor]
SpecialManagerMain.Ctor = function(self)
  self._wtMainWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtMainWindow:BindCloseCallBack(fCallbackIns)
  self._wtEquipSlotView_1 = self:Wnd("EquipSlotView_1", WarehouseEquipSlotView)
  self._wtEquipSlotView_2 = self:Wnd("EquipSlotView_2", WarehouseEquipSlotView)
  self._wtEquipSlotView_3 = self:Wnd("EquipSlotView_3", WarehouseEquipSlotView)
  self._wtSpecialGridTitil = self:Wnd("wtSpecialSubViewTitle", UITextBlock)
  self._wtSpecialGrid = self:Wnd("wtSpecialGrid", UIWidgetBase)
  self._wtSpecialItemWaterScrollView = UIUtil.WndWaterfallScrollBox(self, "wtSpecialItemWaterScrollView", self._OnGetCabinetCount, self._OnProcessCabinetWidget)
  self._wtEmptySlot = self:Wnd("EmptySlot", UIWidgetBase)
  self._cellsContainer = self:Wnd("CellContainer", UIWidgetBase)
  self._UsefulSpecials = {}
  self._tabWidget = {}
  self._multiTilingImgs = {}
  self._multilOutlineImgs = {}
  self._curBindSubIndex = 0
  self._curSelectedTabIndex = 0
  self:InitEquipSlot()
end

-- Original source @SpecialManagerMain.lua, lines 55-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:OnShow]
SpecialManagerMain.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMoved, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  self:_RefreshWidget()
  Module.CommonWidget:SetAutoSnapEnabled(false)
  if IsHD() then
    self:_RegisterSpecialManagerNavGroup()
  end
  Module.Inventory.Field:SetIsInKeyChainManagement(true)
end

-- Original source @SpecialManagerMain.lua, lines 69-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:OnHide]
SpecialManagerMain.OnHide = function(self)
  Module.Inventory.Field:SetIsInKeyChainManagement(false)
  if IsHD() then
    self:_RemoveNavGroup()
    Module.CommonWidget:SetGamepadSwapItem(false)
  end
  Module.CommonWidget:SetAutoSnapEnabled(true)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  self._tabWidget = {}
end

-- Original source @SpecialManagerMain.lua, lines 82-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:OnHideBegin]
SpecialManagerMain.OnHideBegin = function(self)
end

-- Original source @SpecialManagerMain.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_OnCloseBtnClick]
SpecialManagerMain.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SpecialManagerMain.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:OnNavBack]
SpecialManagerMain.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

-- Original source @SpecialManagerMain.lua, lines 100-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_RefreshWidget]
SpecialManagerMain.RefreshWidget = function(self)
  self._wtEquipSlotView_1:RefreshSize()
  self._wtEquipSlotView_2:RefreshSize()
  self._wtEquipSlotView_3:RefreshSize()
  self:_RefreshGridPanel()
  self:_RefreshWaterFall()
end

-- Original source @SpecialManagerMain.lua, lines 108-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_RefreshWaterFall]
SpecialManagerMain.RefreshWaterFall = function(self)
  local function fCanPutInSpecialSlot(item)
    if not item then
      return false
    end
    for _, specialSlotType in ipairs(SpecialPropsSlots) do
      local specialSlot = Server.InventoryServer:GetSlot(specialSlotType)
      if specialSlot and specialSlot:CheckItemFitSlot(item) then
        return true
      end
    end
    return false
  end

  self._UsefulSpecials = Server.InventoryServer:GetItemsByCondition(fCanPutInSpecialSlot)
  table.sort(self._UsefulSpecials, function(lhs, rhs)
    if lhs.id ~= rhs.id then
      return lhs.id < rhs.id
    end
    return lhs.gid < rhs.gid
  end)
  self._firstSpecialItemWidget = nil
  if table.isempty(self._UsefulSpecials) then
    self._wtEmptySlot:SelfHitTestInvisible()
    self._wtSpecialItemWaterScrollView:Collapsed()
    Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptySlot)
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtEmptySlot)
    local emptyBg = getfromweak(weakUIIns)
    if emptyBg then
      emptyBg:Visible()
      emptyBg:BP_SetText(Module.Inventory.Config.Loc.NoSpecialCanPutIn)
      emptyBg:BP_SetTypeWithParam(1)
      emptyBg:PlayWidgetAnimAt(emptyBg.WBP_Common_NoAnything_in, emptyBg.WBP_Common_NoAnything_in:GetEndTime())
    end
  else
    self._wtEmptySlot:Collapsed()
    self._wtSpecialItemWaterScrollView:Visible()
    self._wtSpecialItemWaterScrollView:RefreshAllItems()
  end
end

-- Original source @SpecialManagerMain.lua, lines 154-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_OnItemMoved]
SpecialManagerMain.OnItemMoved = function(self, itemMoveInfo)
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  if oldLoc and oldLoc.ItemSlot.SlotType == ESlotType.SpecialContainer and oldLoc.SubIndex == self._curBindSubIndex or newLoc and newLoc.ItemSlot.SlotType == ESlotType.SpecialContainer and newLoc.SubIndex == self._curBindSubIndex or newLoc and newLoc.ItemSlot.SlotType == ESlotType.Special then
    self:_CreateMainTabList()
    self:_RefreshSpecialSlotView(self._curSelectedTabIndex)
    self:_RefreshUsefulSpecialPanel(self._curSelectedTabIndex)
  end
end

-- Original source @SpecialManagerMain.lua, lines 172-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_OnRelayConnected]
SpecialManagerMain.OnRelayConnected = function(self)
  self:_OnCloseBtnClick()
end

-- Original source @SpecialManagerMain.lua, lines 177-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:InitEquipSlot]
SpecialManagerMain.InitEquipSlot = function(self)
  local selfSlotGroup = Server.LootingServer:GetSelfSlotGroup()
  if Module.Looting:IsCreatingUIForCollectionRoom() then
    selfSlotGroup = ESlotGroup.CollectionRoom
  end
  self._wtEquipSlotView_1:InitServerSlot(ESlotType.Special_Item_1, selfSlotGroup)
  self._wtEquipSlotView_2:InitServerSlot(ESlotType.Special_Item_2, selfSlotGroup)
  self._wtEquipSlotView_3:InitServerSlot(ESlotType.Special_Item_3, selfSlotGroup)
end

-- Original source @SpecialManagerMain.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_OnGetCabinetCount]
SpecialManagerMain.OnGetCabinetCount = function(self)
  return #self._UsefulSpecials
end

-- Original source @SpecialManagerMain.lua, lines 197-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_OnProcessCabinetWidget]
SpecialManagerMain.OnProcessCabinetWidget = function(self, position, itemWidget)
  itemWidget:InitWidget(self._UsefulSpecials[position], Module.Inventory.Config.EManageItemType.SpecialProps)
  if self._specialsPanelNavGroup then
    self._specialsPanelNavGroup:AddNavWidgetToArray(itemWidget)
  end
  if position == 1 then
    self._firstSpecialItemWidget = itemWidget
  end
end

-- Original source @SpecialManagerMain.lua, lines 208-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_RefreshGridPanel]
SpecialManagerMain.RefreshGridPanel = function(self)
  for _, tilingImg in ipairs(self._multiTilingImgs) do
    tilingImg:Collapsed()
  end
  for _, outlineImg in ipairs(self._multilOutlineImgs) do
    outlineImg:Collapsed()
  end
  local startX, startY = 0, 0
  if not IsHD() and not ItemOperaTool.CheckRunWarehouseLogic() then
    loginfo("SpecialManagerMain:_UpdateBgTexData", startX, startY)
    local tilingImg = self._multiTilingImgs[1]
    tilingImg = tilingImg or self:_CreateTilingImg()
    self:_SetTilingImg(tilingImg, startX, startY, #SpecialPropsSlots, 1)
    local outlineImg = self._multilOutlineImgs[1]
    outlineImg = outlineImg or self:_CreateOutlineImg()
    self:_SetOutlineImg(outlineImg, startX, startY, #SpecialPropsSlots, 1)
  else
    for index, slotType in ipairs(SpecialPropsSlots) do
      loginfo("SpecialManagerMain:_UpdateBgTexData", index, startX, startY, slotType)
      local tilingImg = self._multiTilingImgs[index]
      tilingImg = tilingImg or self:_CreateTilingImg()
      self:_SetTilingImg(tilingImg, startX, startY, 1, 1)
      local outlineImg = self._multilOutlineImgs[index]
      outlineImg = outlineImg or self:_CreateOutlineImg()
      self:_SetOutlineImg(outlineImg, startX, startY, 1, 1)
      startX = startX + ItemConfig.DefaultItemViewSize + ItemConfig.DefaultSlotSpaceHalfPadding * 2
    end
  end
end

-- Original source @SpecialManagerMain.lua, lines 251-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_CreateTilingImg]
SpecialManagerMain.CreateTilingImg = function(self)
  local tilingImg = UDFImage()
  tilingImg:SetBrushFromMaterial(self.TilingMaterial, false)
  self._cellsContainer:AddChild(tilingImg)
  self._multiTilingImgs[#self._multiTilingImgs + 1] = tilingImg
  return tilingImg
end

-- Original source @SpecialManagerMain.lua, lines 260-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_SetTilingImg]
SpecialManagerMain.SetTilingImg = function(self, tilingImg, absX, absY, length, height)
  tilingImg:SelfHitTestInvisible()
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(tilingImg)
  canvasSlot:SetZOrder(InvSlotView.BackgroundZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height) * ItemConfig.DefaultItemViewSize)
  local tilingMaterial = tilingImg:GetDynamicMaterial()
  local margin = 0.01
  tilingMaterial:SetScalarParameterValue("MultiplierX", length + margin)
  tilingMaterial:SetScalarParameterValue("MultiplierY", height + margin)
end

-- Original source @SpecialManagerMain.lua, lines 274-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_CreateOutlineImg]
SpecialManagerMain.CreateOutlineImg = function(self)
  local outlineImg = USplineAreaWidget()
  self._cellsContainer:AddChild(outlineImg)
  self._multilOutlineImgs[#self._multilOutlineImgs + 1] = outlineImg
  return outlineImg
end

-- Original source @SpecialManagerMain.lua, lines 282-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_SetOutlineImg]
SpecialManagerMain.SetOutlineImg = function(self, outlineImg, absX, absY, length, height)
  outlineImg:SelfHitTestInvisible()
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(outlineImg)
  canvasSlot:SetZOrder(InvSlotView.OutlineZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height) * ItemConfig.DefaultItemViewSize)
  ULuaExtension.InitSplineAreaWidgetForSlotView(outlineImg, InvSlotView.SPLINE_THICKNESS, InvSlotView.SPLINE_COLOR)
end

-- Original source @SpecialManagerMain.lua, lines 300-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_RegisterSpecialManagerNavGroup]
SpecialManagerMain.RegisterSpecialManagerNavGroup = function(self)
  self._specialSlotViewNavGroup = WidgetUtil.RegisterNavigationGroup(self._cellsContainer, self, "Hittest")
  if self._specialSlotViewNavGroup then
    self._specialSlotViewNavGroup:AddNavWidgetToArray(self._wtEquipSlotView_1)
    self._specialSlotViewNavGroup:AddNavWidgetToArray(self._wtEquipSlotView_2)
    self._specialSlotViewNavGroup:AddNavWidgetToArray(self._wtEquipSlotView_3)
    WidgetUtil.BindCustomBoundaryNavRule(self._specialSlotViewNavGroup, self._SpecialSlotViewBoundaryRule, self)
    local equipBoxNavStrategy = self._specialSlotViewNavGroup:GetOwnerNavStrategy()
    if equipBoxNavStrategy then
      equipBoxNavStrategy:SetHitPadding(5.0)
    end
  end
  self._specialsPanelNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtSpecialItemWaterScrollView, self, "Hittest")
  if self._specialsPanelNavGroup then
    self._specialsPanelNavGroup:SetScrollRecipient(self._wtSpecialItemWaterScrollView)
    WidgetUtil.BindCustomBoundaryNavRule(self._specialsPanelNavGroup, self._SpecialsPanelBoundaryRule, self)
  end
  self._curFocusedSpecialSlotView = self._wtEquipSlotView_1
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._specialSlotViewGroup1)
end

-- Original source @SpecialManagerMain.lua, lines 328-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_RemoveNavGroup]
SpecialManagerMain.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.RemoveNavigationGroup(self)
  self._specialSlotViewNavGroup = nil
  self._specialsPanelNavGroup = nil
  self._curFocusedSpecialSlotView = nil
  self._firstSpecialItemWidget = nil
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

-- Original source @SpecialManagerMain.lua, lines 344-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_SpecialSlotViewBoundaryRule]
SpecialManagerMain.SpecialSlotViewBoundaryRule = function(self, direction)
  if direction == EUINavigation.Right then
    if self._specialSlotViewNavGroup then
      local lastFocus = self._specialSlotViewNavGroup:GetLastFocusUWidget()
      if lastFocus then
        self._curFocusedSpecialSlotView = lastFocus
      end
    end
    if not table.isempty(self._UsefulSpecials) then
      return self._firstSpecialItemWidget
    end
  end
  return nil
end

-- Original source @SpecialManagerMain.lua, lines 361-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Special.SpecialManagerMain][string:_SpecialsPanelBoundaryRule]
SpecialManagerMain.SpecialsPanelBoundaryRule = function(self, direction)
  if direction == EUINavigation.Left then
    return self._curFocusedSpecialSlotView or self._wtEquipSlotView_1
  end
  return nil
end

return SpecialManagerMain
