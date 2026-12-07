-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindowItem
-- Debug sources: @WarehouseBatchSellWindowItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseBatchSellWindowItem = {}

-- Original source @WarehouseBatchSellWindowItem.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindowItem][string:Ctor]
WarehouseBatchSellWindowItem.Ctor = function(self)
  self.wtItemWidget = self:Wnd("wtItemView", IVTemplateBase)
  self.wtItemWidget:SetSize(130, 130)
  self.wtItemWidget:ChangeDefaultMode(Module.CommonWidget.Config.EIVItemViewMode.CommonViewItemViewE)
  self.wtPriceTxt = self:Wnd("wtPriceTxt", UITextBlock)
  self.wtItemInfoTxt = self:Wnd("wtItemInfoTxt", UITextBlock)
  self._wtValuableItemTips = self:Wnd("wtValuableItemTips", UITextBlock)
end

-- Original source @WarehouseBatchSellWindowItem.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindowItem][string:OnHide]
WarehouseBatchSellWindowItem.OnHide = function(self)
end

-- Original source @WarehouseBatchSellWindowItem.lua, lines 52-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindowItem][string:InitItem]
WarehouseBatchSellWindowItem.InitItem = function(self, itemBase, sellNums, weaponList)
  local itemConfig = ItemConfigTool.GetItemConfigById(itemBase.id)
  if itemConfig and itemConfig.bValuableItem then
    self._wtValuableItemTips:SelfHitTestInvisible()
  else
    self._wtValuableItemTips:Collapsed()
  end
  self.wtItemWidget:InitItem(itemBase)
  self.wtItemWidget:EnableComponent(EComp.BottomRightIconText, false)
  self.wtItemWidget:UnBindCustomOnClicked()
  self.wtItemInfoTxt:SetText(string.format(Module.Inventory.Config.Loc.BatchSellText, itemBase.name, sellNums))
  if itemBase:IsWeapon() then
    local price = 0
    for _, item in pairs(weaponList) do
      if item.id == itemBase.id then
        price = price + item:GetTotalMallSellPrice()
      end
    end
    local currencyIconRichTxt = string.format(ECurrencyClientType2RichIconTxtV3[Server.ShopServer:GetRecycleCurrencyTypeByItem(itemBase)], math.ceil(52), math.ceil(52)) .. " " .. MathUtil.GetNumberFormatStr(price)
    self.wtPriceTxt:SetText(currencyIconRichTxt)
  else
    self.wtPriceTxt:SetText(ShopHelperTool.GetMallPriceRichTextByItem(itemBase, sellNums, nil, nil, nil, nil, FVector2D(52, 52)))
  end
end

return WarehouseBatchSellWindowItem
