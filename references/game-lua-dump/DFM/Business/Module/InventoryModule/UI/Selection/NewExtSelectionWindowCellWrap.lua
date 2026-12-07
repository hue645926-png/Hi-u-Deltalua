-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap
-- Debug sources: @NewExtSelectionWindowCellWrap.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NewExtSelectionWindowCellWrap = {}

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 22-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:Ctor]
NewExtSelectionWindowCellWrap.Ctor = function(self)
  self._wtExtItem = self:Wnd("wtExtItem", IVShopItemTemplate)
  self._wtNoExtItemHint = self:Wnd("wtNoExtItemHint", UIWidgetBase)
  self._shopExtRoot = self:Wnd("DFCanvasPanel_105", UIWidgetBase)
  self._jumpToMerchantBtn = self:Wnd("WBP_CommonButtonV2S2_37", DFCommonButtonOnly)
  self._jumpToMerchantBtn:Event("OnClicked", self._JumptoMerchantMain, self)
  if IsHD() then
    self._jumpToMerchantBtn:SetCanbeFocusable(false)
  end
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:OnHide]
NewExtSelectionWindowCellWrap.OnHide = function(self)
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 71-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:SetAsExtItem]
NewExtSelectionWindowCellWrap.SetAsExtItem = function(self, extItem, index, bIsFirstItem)
  self._bindIndex = index
  self._wtExtItem:SelfHitTestInvisible()
  self._wtExtItem:InitItem(extItem)
  self:ShowTopLeftItemName(self.wtExtItem, extItem)
  self:ShowTopRightIcon(self.wtExtItem, extItem)
  self.wtExtItem:EnableComponent(EComp.BottomRightHb, false)
  self._wtNoExtItemHint:Collapsed()
  self._shopExtRoot:Collapsed()
  if IsHD() then
    self:SetCppValue("bIsFocusable", false)
    self:_RemoveShortCuts()
  end
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 100-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:SetAsExtShopItem]
NewExtSelectionWindowCellWrap.SetAsExtShopItem = function(self, extShopItem, index, bIsFirstItem)
  self._bindIndex = index
  self._wtExtItem:SelfHitTestInvisible()
  self._wtExtItem:InitItem(extShopItem.item)
  self:ShowTopLeftItemName(self.wtExtItem, extShopItem.item)
  self:ShowBottomRightComponent(self.wtExtItem, extShopItem)
  self._wtNoExtItemHint:Collapsed()
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:GetExtItemWidget]
NewExtSelectionWindowCellWrap.GetExtItemWidget = function(self)
  return self._wtExtItem
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 139-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:ShowTopLeftItemName]
NewExtSelectionWindowCellWrap.ShowTopLeftItemName = function(self, widget, item)
  widget:EnableComponent(EComp.TopLeftIconText, false)
  local component = widget:FindOrAdd(EComp.TopLeftNewTag, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  component:RefreshComponent()
  component:EnableComponent(true)
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 149-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:ShowTopRightIcon]
NewExtSelectionWindowCellWrap.ShowTopRightIcon = function(self, widget, item)
  local targetRightTopIndex = 0
  local bShow, targetIconPath = false, ""
  if item:IsEquipped() then
    if 0 < self._bindIndex then
      local refIndexExtItem = Server.InventoryServer:GetExtItemByIndex(self._bindIndex)
      if refIndexExtItem and refIndexExtItem == item then
        bShow = true
        targetIconPath = NewExtSelectionWindowCell.SELECTED_ICON
      else
        bShow = true
        targetIconPath = NewExtSelectionWindowCell.SELECTED_ICON_2
      end
    else
      bShow = true
      targetIconPath = NewExtSelectionWindowCell.SELECTED_ICON
    end
  else
    bShow = false
  end
  if bShow then
    local component = widget:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight, EIVCompOrder.Order1)
    component:ShowIconOnly(targetIconPath)
    widget:EnableComponent(EComp.TopRightIconText, true)
  else
    widget:EnableComponent(EComp.TopRightIconText, false)
  end
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 179-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:ShowBottomRightComponent]
NewExtSelectionWindowCellWrap.ShowBottomRightComponent = function(self, widget, shopItem)
  if shopItem:GetExchangeType() == EShopOptType.Exchange then
    local exchangePriceComp = widget:FindOrAdd(EComp.BottomRightHb, UIName2ID.IVHbComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
    Facade.UIManager:RemoveSubUIByParent(self, exchangePriceComp._wtHb)
    local costItemIdNumList = shopItem:GetCostList()
    local maxNum = 4
    local curNum = 0
    for _, costItemNumInfo in ipairs(costItemIdNumList) do
      local weakUIIns, instanceId = Module.CommonWidget:CreateIVCommonItemTemplate(self, exchangePriceComp._wtHb, nil, nil)
      local subItemUI = getfromweak(weakUIIns)
      local item = ItemBase:New(costItemNumInfo.itemId, costItemNumInfo.num)
      subItemUI:InitItem(item)
      exchangePriceComp.Slot:SetAutoSize(true)
      subItemUI:SetRootSize(72, 72)
      subItemUI:SetPadding(FMargin(0, 0, 6, 0))
      local leftIcon = subItemUI:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
      subItemUI:EnableComponent(EComp.BottomLeftIconText, false)
      local rigthNumTb = subItemUI:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
      subItemUI:EnableComponent(EComp.BottomRightIconText, false)
      curNum = curNum + 1
      if maxNum <= curNum then
        break
      end
    end
    widget:EnableComponent(EComp.BottomRightHb, true)
    widget:EnableComponent(EComp.BottomRightIconText, false)
  else
    local bEnough = shopItem:GetIsCostEnough()
    local component = widget:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight, EIVCompOrder.Order1)
    local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopItem.item.id)
    local currencyPath = ECurrencyClientType2ImgPath[currencyClientType]
    local shopBuyPrice = shopItem:GetShopPropBuyPrice()
    if currencyPath then
      component:ShowIconAndText(currencyPath, tostring(shopBuyPrice))
    end
    if bEnough then
      component:SetTextStyle(1)
    else
      component:SetTextStyle(2)
    end
    widget:EnableComponent(EComp.BottomRightIconText, true)
    widget:EnableComponent(EComp.BottomRightHb, false)
  end
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:GetBindIndex]
NewExtSelectionWindowCellWrap.GetBindIndex = function(self)
  return self._bindIndex
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 235-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:SetShopItem]
NewExtSelectionWindowCellWrap.SetShopItem = function(self)
  self._shopExtRoot:Visible()
  self._wtExtItem:Collapsed()
  if IsHD() then
    self:_InitShortCuts()
  end
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 253-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:_SetWarehouseTitle]
NewExtSelectionWindowCellWrap.SetWarehouseTitle = function(self)
  self._wtTitleRoot:SelfHitTestInvisible()
  local imagePath = "PaperSprite'/Game/UI/UIAtlas/System/Warehouse/BakedSprite/Warehouse_De_60.Warehouse_De_60'"
  self._wtTitleIcon:AsyncSetImagePath(imagePath, false)
  self._wtTitleText:SetText(InventoryConfig.Loc.ExtSelectionItemTitle_Warehouse)
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 260-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:_SetShopTitle]
NewExtSelectionWindowCellWrap.SetShopTitle = function(self)
  self._wtTitleRoot:SelfHitTestInvisible()
  local imagePath = "PaperSprite'/Game/UI/UIAtlas/System/Warehouse/BakedSprite/Warehouse_De_59.Warehouse_De_59'"
  self._wtTitleIcon:AsyncSetImagePath(imagePath, false)
  self._wtTitleText:SetText(InventoryConfig.Loc.ExtSelectionItemTitle_Shop)
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:_HideTitle]
NewExtSelectionWindowCellWrap.HideTitle = function(self)
  self._wtTitleRoot:Collapsed()
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:_JumptoMerchantMain]
NewExtSelectionWindowCellWrap.JumptoMerchantMain = function(self)
  Module.Inventory.Config.Events.evtJumpToShopMain:Invoke()
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 276-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:_InitShortCuts]
NewExtSelectionWindowCellWrap.InitShortCuts = function(self)
  if not IsHD() then
    return
  end
  if not self._JumpMerchantShortCut then
    self._JumpMerchantShortCut = self:AddInputActionBinding("ExtSelection_JumpMerchant", EInputEvent.IE_Pressed, self._JumptoMerchantMain, self, EDisplayInputActionPriority.UI_Pop)
  end
  self._jumpToMerchantBtn:SetDisplayInputAction("ExtSelection_JumpMerchant", true, nil, true)
end

-- Original source @NewExtSelectionWindowCellWrap.lua, lines 289-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCellWrap][string:_RemoveShortCuts]
NewExtSelectionWindowCellWrap.RemoveShortCuts = function(self)
  if not IsHD() then
    return
  end
  if self._JumpMerchantShortCut then
    self:RemoveInputActionBinding(self._JumpMerchantShortCut)
    self._JumpMerchantShortCut = nil
  end
end

return NewExtSelectionWindowCellWrap
