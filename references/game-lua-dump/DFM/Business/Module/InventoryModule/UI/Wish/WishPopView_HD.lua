-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD
-- Debug sources: @WishPopView_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WishPopView_HD = {}

-- Original source @WishPopView_HD.lua, lines 9-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:Ctor]
WishPopView_HD.Ctor = function(self)
  self._wtCloseBtn = self:Wnd("Button_89", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._CloseSelf, self)
  self._wtSortByTimeWB = self:Wnd("WBP_CommonFilterBtn", UIWidgetBase)
  self._wtSortByTimeWB:SetText(Module.Inventory.Config.Loc.WishTimeSortFilterBtnTitle)
  self._wtSortByTimeWB:Set_Type(1)
  self._wtSortByTimeBtn = self._wtSortByTimeWB:Wnd("DFButton_Filter", UIButton)
  self._wtSortByTimeBtn:Event("OnClicked", self._OnClickedSortByTimeBtn, self)
  self._wtSortByNumWB = self:Wnd("WBP_CommonFilterBtn_1", UIWidgetBase)
  self._wtSortByNumWB:SetText(Module.Inventory.Config.Loc.WishNumSortFilterBtnTitle)
  self._wtSortByNumWB:Set_Type(0)
  self._wtSortByNumBtn = self._wtSortByNumWB:Wnd("DFButton_Filter", UIButton)
  self._wtSortByNumBtn:Event("OnClicked", self._OnClickedSortByNumBtn, self)
  self._wtNothingWB = self:Wnd("wtNothingWB", UIWidgetBase)
  self._wtNothingTextBlock = self._wtNothingWB:Wnd("RichTextBlock_50", UITextBlock)
  self._wtWishListNumTxt = self:Wnd("TextBlock", UITextBlock)
  self._wtWishListScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_61", self._OnGetWishListCount, self._OnProcessItemWidget)
  self._wtShowTipsWindowsParent = self:Wnd("alignWidget", UIWidgetBase)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMarkStatusChanged, self._RefreshWishList, self)
  self:AddLuaEvent(Module.Reward.Config.Events.evtOpenCollectionDetailPage, self._SetSelfVisible, self)
end

-- Original source @WishPopView_HD.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:OnOpen]
WishPopView_HD.OnOpen = function(self)
  self._wtNothingTextBlock:SetText(Module.Inventory.Config.Loc.NoWishItemAtTheMoment)
  Module.Inventory.Field:SetWishSortIndex(Module.Inventory.Config.EWishSortType.TimeDesc)
  self:_RefreshWishList(true)
end

-- Original source @WishPopView_HD.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:OnInitExtraData]
WishPopView_HD.OnInitExtraData = function(self, parentWidget)
end

-- Original source @WishPopView_HD.lua, lines 49-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_OnClickedSortByTimeBtn]
WishPopView_HD.OnClickedSortByTimeBtn = function(self)
  if self._wtSortByTimeWB.Type == 0 then
    self._wtSortByNumWB:Set_Type(0)
  end
  self._wtSortByTimeWB:Set_Type(self._wtSortByTimeWB.Type == 1 and 2 or 1)
  Module.Inventory.Field:SetWishSortIndex(self._wtSortByTimeWB.Type == 1 and Module.Inventory.Config.EWishSortType.TimeDesc or Module.Inventory.Config.EWishSortType.TimeAsc)
  self:_RefreshWishList()
end

-- Original source @WishPopView_HD.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_OnClickedSortByNumBtn]
WishPopView_HD.OnClickedSortByNumBtn = function(self)
  if self._wtSortByNumWB.Type == 0 then
    self._wtSortByTimeWB:Set_Type(0)
  end
  self._wtSortByNumWB:Set_Type(self._wtSortByNumWB.Type == 1 and 2 or 1)
  Module.Inventory.Field:SetWishSortIndex(self._wtSortByNumWB.Type == 1 and Module.Inventory.Config.EWishSortType.NumAsc or Module.Inventory.Config.EWishSortType.NumDesc)
  self:_RefreshWishList()
end

-- Original source @WishPopView_HD.lua, lines 67-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_RefreshWishList]
WishPopView_HD.RefreshWishList = function(self, bFresh)
  self._wishList = Module.Inventory:GetWishList(Module.Inventory.Field:GetWishSortIndex())
  if bFresh then
    self._wtWishListNumTxt:SetText(#self._wishList .. "/" .. 50)
  end
  self._wtWishListScrollGridBox:RefreshAllItems()
  if #self._wishList == 0 then
    self._wtNothingWB:Visible()
  else
    self._wtNothingWB:Collapsed()
  end
end

-- Original source @WishPopView_HD.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_OnGetWishListCount]
WishPopView_HD.OnGetWishListCount = function(self)
  return #self._wishList
end

-- Original source @WishPopView_HD.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_OnProcessItemWidget]
WishPopView_HD.OnProcessItemWidget = function(self, index, widget)
  widget:RefreshView(self._wishList[index + 1], self._wtShowTipsWindowsParent)
end

-- Original source @WishPopView_HD.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_CloseSelf]
WishPopView_HD.CloseSelf = function(self)
  local isExistTipsUI = Module.ItemDetail:IsExistTipsUI()
  if not isExistTipsUI then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @WishPopView_HD.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:OnNavBack]
WishPopView_HD.OnNavBack = function(self)
  self:_CloseSelf()
  return true
end

-- Original source @WishPopView_HD.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:OnClose]
WishPopView_HD.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @WishPopView_HD.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_SetSelfVisible]
WishPopView_HD.SetSelfVisible = function(self, openCollectionWeaponSkinDetailPage, eType)
  if openCollectionWeaponSkinDetailPage then
    self:Hide(true)
  else
    self:Show(false)
  end
end

-- Original source @WishPopView_HD.lua, lines 116-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Wish.WishPopView_HD][string:_UpdateDetailViewPosition]
WishPopView_HD.UpdateDetailViewPosition = function(self, parentWidget)
  if parentWidget == nil then
    return
  end
  deltaSpacing = setdefault(deltaSpacing, 0)
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local detailViewY, weaponAttrOffset
  if self._itemStruct:IsComplexItem() then
    detailViewY = 60
  else
    detailViewY = 120
  end
  if DFHD_LUA == 1 then
    local uiSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(self._wtItemDetailView)
    uiSlot:SetSize(FSlateChildSize(ESlateSizeRule.Fill))
    self._wtDetailViewPos, self._detailViewAlignment, self._newHeight = Module.ItemDetail:GetNewTipsPosType2(self, self._wtItemDetailPanel, parentWidget, nil, true, nil, PC_SCALE, 60, 60)
    self._oldHeight = MIN_DESIRED_HEIGHT
    self._beginUpdateTime = TimeUtil.GetCurrentTimeMillis()
  else
    self._wtDetailViewPos, self._detailViewAlignment = Module.ItemDetail:GetNewTipsPos(self, self._wtItemDetailPanel, parentWidget, nil, nil, nil, nil, self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main)
    self._wtDetailViewPos = FVector2D(self._wtDetailViewPos.X + deltaSpacing * (1 - self._detailViewAlignment.X * 2), detailViewY)
  end
  self._wtItemDetailPanel.Slot:SetAlignment(self._detailViewAlignment)
  self._wtItemDetailPanel:SetRenderTransformPivot(self._detailViewAlignment)
  self._wtItemDetailPanel.Slot:SetPosition(self._wtDetailViewPos)
  self._wtItemDetailPanel:SetRenderOpacity(1)
  if self._detailViewAlignment.X == 1 then
    weaponAttrOffset = FVector2D(self._wtDetailViewPos.X - self._wtItemDetailPanel.WidthOverride * self._wtItemDetailPanel.RenderTransform.Scale.X, detailViewY)
  else
    weaponAttrOffset = FVector2D(self._wtDetailViewPos.X + self._wtItemDetailPanel.WidthOverride * self._wtItemDetailPanel.RenderTransform.Scale.X, detailViewY)
  end
  self._wtItemDetailView:SetWeaponAttrOffset(weaponAttrOffset, FVector2D(self._detailViewAlignment.X, 0))
  self._oriPanelPos = self._wtDetailViewPos
  local panelHeight = viewportLocalSize.Y - detailViewY - localSafePadding.Y
  local bottomOffset = 196
  local titleHeight = 96
  local middleHeight = 388
  if DFHD_LUA == 1 then
  else
    self._wtItemDetailPanel:SetMaxDesiredHeight(panelHeight)
  end
  self._wtItemDetailView:SetContentHeight(panelHeight - titleHeight - middleHeight - bottomOffset, panelHeight - bottomOffset)
end

return WishPopView_HD
