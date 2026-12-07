-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell
-- Debug sources: @NewExtSelectionWindowCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NewExtSelectionWindowCell = {}

-- Original source @NewExtSelectionWindowCell.lua, lines 20-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:Ctor]
NewExtSelectionWindowCell.Ctor = function(self)
  self._item = nil
  self._shopItem = nil
  self._bindIndex = 0
  self._wtPriceRoot = self:Wnd("wtPriceRoot", UIWidgetBase)
  self._wtCurrencyIcon = self:Wnd("wtCurrencyIcon", UIImage)
  self._wtPriceText = self:Wnd("wtPriceText", UITextBlock)
  self._wtExchangeIcon = self:Wnd("wtExchangeIcon", UIImage)
  self._wtMainBtn = self:Wnd("wtMainBtn", UIButton)
  self._wtMainBtn:Event("OnClicked", self._OnMainBtnClick, self)
  self._wtTopLeftText = self:Wnd("wtTopLeftText", UITextBlock)
  self._wtIconItem = self:Wnd("wtIconItemBp", UIWidgetBase):Wnd("ItemIcon", UIWidgetBase)
  self._wtQualityBp = self:Wnd("wtQualityBp", ItemViewQualitySubView)
  self._wtSelectedRoot = self:Wnd("wtSelectedRoot", UIWidgetBase)
  self._wtTopRightIcon = self:Wnd("wtTopRightIcon", UIImage)
end

-- Original source @NewExtSelectionWindowCell.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:OnHide]
NewExtSelectionWindowCell.OnHide = function(self)
end

-- Original source @NewExtSelectionWindowCell.lua, lines 70-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:InitByItem]
NewExtSelectionWindowCell.InitByItem = function(self, item, index)
  index = setdefault(index, 0)
  self._item = item
  self._shopItem = nil
  self._bindIndex = index
  self:SetCppValue("IsSelect", false)
  self:SetCppValue("IsShop", false)
  self._wtPriceRoot:Collapsed()
  self._wtExchangeIcon:Collapsed()
  self:_CommonInitByItem(item)
  self:_RefreshItemEquipState()
  self:Style()
end

-- Original source @NewExtSelectionWindowCell.lua, lines 88-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:InitByShopItem]
NewExtSelectionWindowCell.InitByShopItem = function(self, shopItem, index)
  index = setdefault(index, 0)
  self._item = nil
  self._shopItem = shopItem
  self._bindIndex = index
  if shopItem:GetExchangeType() == EShopOptType.Exchange then
    self._wtPriceRoot:Collapsed()
    self._wtExchangeIcon:SelfHitTestInvisible()
    local bValid = shopItem:GetIsSufficient() and shopItem:GetIsCostEnough()
    self:SetCppValue("BpCanExchange", bValid)
  else
    self._wtPriceRoot:SelfHitTestInvisible()
    self._wtExchangeIcon:Collapsed()
    local shopBuyPrice = self._shopItem:GetShopPropBuyPrice()
    self._wtPriceText:SetText(tostring(shopBuyPrice))
    local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopItem.item.id)
    local currencyPath = ECurrencyClientType2ImgPath[currencyClientType]
    if currencyPath then
      self._wtCurrencyIcon:AsyncSetImagePath(currencyPath, false)
    end
  end
  self:SetCppValue("IsSelect", false)
  self:SetCppValue("IsShop", true)
  self:_RefreshItemEquipState()
  self:Style()
  self:_CommonInitByItem(shopItem.item)
end

-- Original source @NewExtSelectionWindowCell.lua, lines 125-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:SetSelected]
NewExtSelectionWindowCell.SetSelected = function(self, bSelected)
  self:SetCppValue("IsSelect", bSelected)
  self:Style()
end

-- Original source @NewExtSelectionWindowCell.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:BindClickCallback]
NewExtSelectionWindowCell.BindClickCallback = function(self, callback, caller)
  self._clickCallback = CreateCallBack(callback, caller)
end

-- Original source @NewExtSelectionWindowCell.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:HasBindClickCallback]
NewExtSelectionWindowCell.HasBindClickCallback = function(self)
  return self._clickCallback ~= nil
end

-- Original source @NewExtSelectionWindowCell.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:GetItem]
NewExtSelectionWindowCell.GetItem = function(self)
  return self._item
end

-- Original source @NewExtSelectionWindowCell.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:GetShopItem]
NewExtSelectionWindowCell.GetShopItem = function(self)
  return self._shopItem
end

-- Original source @NewExtSelectionWindowCell.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:GetBindIndex]
NewExtSelectionWindowCell.GetBindIndex = function(self)
  return self._bindIndex
end

-- Original source @NewExtSelectionWindowCell.lua, lines 158-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:_CommonInitByItem]
NewExtSelectionWindowCell.CommonInitByItem = function(self, item)
  RuntimeIconTool.SetItemIcon(item, self._wtIconItem)
  self._wtTopLeftText:SetText(item.name)
  self._wtQualityBp:RefreshByItem(item)
end

-- Original source @NewExtSelectionWindowCell.lua, lines 164-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:_RefreshItemEquipState]
NewExtSelectionWindowCell.RefreshItemEquipState = function(self)
  local targetRightTopIndex = 0
  local bShow, targetIconPath = false, ""
  if self._item then
    if self._item:IsEquipped() then
      if 0 < self._bindIndex then
        local refIndexExtItem = Server.InventoryServer:GetExtItemByIndex(self._bindIndex)
        if refIndexExtItem and refIndexExtItem == self._item then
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
  else
    bShow = false
  end
  if bShow then
    self._wtTopRightIcon:SelfHitTestInvisible()
    self._wtTopRightIcon:AsyncSetImagePath(targetIconPath)
  else
    self._wtTopRightIcon:Collapsed()
  end
end

-- Original source @NewExtSelectionWindowCell.lua, lines 197-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindowCell][string:_OnMainBtnClick]
NewExtSelectionWindowCell.OnMainBtnClick = function(self)
  if self._clickCallback then
    self._clickCallback(self)
  end
end

return NewExtSelectionWindowCell
