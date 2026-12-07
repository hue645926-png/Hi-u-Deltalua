-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipCell
-- Debug sources: @SelectionEquipCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionEquipCell = {}

-- Original source @SelectionEquipCell.lua, lines 17-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipCell][string:Ctor]
SelectionEquipCell.Ctor = function(self)
  self._wtQualityIcon = self:Wnd("W_Quality", UIWidgetBase):Wnd("LeftBottomAngle", UIImage)
  self._wtItemIcon = self:Wnd("W_ItemIcon", UIImage)
  self._wtCanvasRoot = self:Wnd("CanvasPanel_274", UIWidgetBase)
  self._wtTbItemName = self:Wnd("W_ItemName", UITextBlock)
  self._wtUsingTip = self:Wnd("W_UsingTip", UIWidgetBase)
  self._wtImgSelected = self:Wnd("W_SelectedIcon", UIWidgetBase)
  self._wtLabelMark = self:Wnd("wtLabelMark", UIImage)
  self._markStatusComponent = ItemMarkStatusComponent:New(self._wtLabelMark)
end

-- Original source @SelectionEquipCell.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipCell][string:OnOpen]
SelectionEquipCell.OnOpen = function(self)
  self:AddPriceUI()
end

-- Original source @SelectionEquipCell.lua, lines 33-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipCell][string:OnClose]
SelectionEquipCell.OnClose = function(self)
  if self.currenctCell then
    Facade.UIManager:CloseUI(self.currenctCell)
    self.currenctCell = nil
  end
end

-- Original source @SelectionEquipCell.lua, lines 41-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipCell][string:InitByItem]
SelectionEquipCell.InitByItem = function(self, item)
  local qualityImgPath = ItemConfig.MapQuality2Image[item.quality]
  qualityImgPath = qualityImgPath or ItemConfig.MapQuality2Image[1]
  self._wtQualityIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtQualityIcon:AsyncSetImagePath(qualityImgPath)
  self._wtTbItemName:SetText(item.name)
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
  local inSlot = item.InSlot
  if item:IsAdapterInGun() or inSlot and inSlot:IsEquipableSlot() then
    self._wtUsingTip:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtUsingTip:SetVisibility(ESlateVisibility.Collapsed)
  end
  local num, currencyClientType, currencyId = Server.ShopServer:GetShopBuyPriceByItem(item)
  self.currenctCell:SetCurrencyInfoById(currencyId, num)
  local curView = Facade.UIManager:GetCurrentStackUI()
  if Server.InventoryServer:GetEditMode() == EEditMode.Preset or curView and curView.UINavID == UIName2ID.ContainerMainPanel then
    self.currenctCell:SelfHitTestInvisible()
  else
    self.currenctCell:Collapsed()
  end
  self._markStatusComponent:SetItemInfo(item.id)
end

-- Original source @SelectionEquipCell.lua, lines 72-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipCell][string:AddPriceUI]
SelectionEquipCell.AddPriceUI = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtCanvasRoot)
  local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CurrencyIconNum, self._wtCanvasRoot)
  local currenctCell = getfromweak(weakUIIns)
  local itemAnchor = FAnchors()
  itemAnchor.Minimum = FVector2D(1, 1)
  itemAnchor.Maximum = FVector2D(1, 1)
  currenctCell.Slot:SetAnchors(itemAnchor)
  currenctCell.Slot:SetAlignment(FVector2D(1, 1))
  currenctCell.Slot:SetPosition(FVector2D(0, 0))
  self.currenctCell = currenctCell
  self.currenctCell:Collapsed()
end

-- Original source @SelectionEquipCell.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipCell][string:SetSelected]
SelectionEquipCell.SetSelected = function(self, bSelected)
  if bSelected then
    self._wtImgSelected:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtImgSelected:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return SelectionEquipCell
