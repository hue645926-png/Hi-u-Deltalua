-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemSelection.InvSelectionCell
-- Debug sources: @InvSelectionCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InvSelectionCell = {}

-- Original source @InvSelectionCell.lua, lines 17-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvSelectionCell][string:Ctor]
InvSelectionCell.Ctor = function(self)
  self._wtQualityIcon = self:Wnd("W_Quality", UIWidgetBase):Wnd("LeftBottomAngle", UIImage)
  self._wtItemIcon = self:Wnd("W_ItemIcon", UIImage)
  self._wtCanvasRoot = self:Wnd("wtCanvasRoot", UIWidgetBase)
  self._wtTbItemName = self:Wnd("W_ItemName", UITextBlock)
  self._wtUsingTip = self:Wnd("W_UsingTip", UIWidgetBase)
  self._wtImgSelected = self:Wnd("W_SelectedIcon", UIWidgetBase)
  self._wtLabelMark = self:Wnd("wtLabelMark", UIImage)
  self._markStatusComponent = ItemMarkStatusComponent:New(self._wtLabelMark)
end

-- Original source @InvSelectionCell.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvSelectionCell][string:OnOpen]
InvSelectionCell.OnOpen = function(self)
  self:AddPriceUI()
end

-- Original source @InvSelectionCell.lua, lines 33-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvSelectionCell][string:OnClose]
InvSelectionCell.OnClose = function(self)
  if self._currenctCell then
    Facade.UIManager:CloseUI(self._currenctCell)
    self._currenctCell = nil
  end
end

-- Original source @InvSelectionCell.lua, lines 41-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvSelectionCell][string:InitByItem]
InvSelectionCell.InitByItem = function(self, item)
  local qualityImgPath = ItemConfig.MapQuality2Image[item.quality]
  qualityImgPath = qualityImgPath or ItemConfig.MapQuality2Image[1]
  self._wtQualityIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtQualityIcon:AsyncSetImagePath(qualityImgPath)
  self._wtTbItemName:SetText(item.name)
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
  local inSlot = item.InSlot
  local bShowUsingTip = item:IsAdapterInGun() or inSlot and inSlot:IsEquipableSlot()
  if not bShowUsingTip then
    local weaponPerkFeature = item:GetFeature(EFeatureType.WeaponPerk)
    if weaponPerkFeature and weaponPerkFeature:IsPerkOnWeapon() then
      bShowUsingTip = true
    end
  end
  if bShowUsingTip then
    self._wtUsingTip:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtUsingTip:SetVisibility(ESlateVisibility.Collapsed)
  end
  local num, currencyClientType, currencyId = Server.ShopServer:GetShopBuyPriceByItem(item)
  if self._currenctCell then
    self._currenctCell:SetCurrencyInfoById(currencyId, num)
    local curView = Facade.UIManager:GetCurrentStackUI()
    if Server.InventoryServer:GetEditMode() == EEditMode.Preset or curView and curView.UINavID == UIName2ID.ContainerMainPanel then
      self._currenctCell:SelfHitTestInvisible()
    else
      self._currenctCell:Collapsed()
    end
  end
  self._markStatusComponent:SetItemInfo(item.id)
end

-- Original source @InvSelectionCell.lua, lines 82-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvSelectionCell][string:AddPriceUI]
InvSelectionCell.AddPriceUI = function(self)
  local cellWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.CurrencyIconNum, self._wtCanvasRoot)
  local currenctCell = getfromweak(cellWeakIns)
  if currenctCell then
    local itemAnchor = FAnchors()
    itemAnchor.Minimum = FVector2D(1, 1)
    itemAnchor.Maximum = FVector2D(1, 1)
    currenctCell.Slot:SetAnchors(itemAnchor)
    currenctCell.Slot:SetAlignment(FVector2D(1, 1))
    currenctCell.Slot:SetPosition(FVector2D(0, 0))
    self._currenctCell = currenctCell
    self._currenctCell:Collapsed()
  end
end

-- Original source @InvSelectionCell.lua, lines 97-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvSelectionCell][string:SetSelected]
InvSelectionCell.SetSelected = function(self, bSelected)
  if bSelected then
    self._wtImgSelected:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtImgSelected:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return InvSelectionCell
