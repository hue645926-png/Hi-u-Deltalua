-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSellPriceCompone<truncated>
-- Debug sources: @IVSellPriceComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVSellPriceCompone_truncated = {}

-- Original source @IVSellPriceComponent.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSellPriceCompone<truncated>][string:Ctor]
IVSellPriceCompone_truncated.Ctor = function(self)
  self._wtStackNum = self:Wnd("wtStackNum", UITextBlock)
  self._wtPriceValue = self:Wnd("wtPriceValue", UITextBlock)
end

-- Original source @IVSellPriceComponent.lua, lines 26-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSellPriceCompone<truncated>][string:RefreshComponent]
IVSellPriceCompone_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  local priceStr = self:SetRichText(self._item)
  self._wtPriceValue:SetText(priceStr)
  if self._item.num > 1 then
    self._wtStackNum:SelfHitTestInvisible()
    self._wtStackNum:SetText(string.format("(%d)", self._item.num))
  else
    self._wtStackNum:Collapsed()
  end
end

-- Original source @IVSellPriceComponent.lua, lines 46-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSellPriceCompone<truncated>][string:SetRichText]
IVSellPriceCompone_truncated.SetRichText = function(self, item)
  local itemPriceStr = ShopHelperTool._GetShortNumStr(item:GetTotalMallSellPrice())
  local currencyIconRichTxt
  local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  if ECurrencyClientType2RichIconTxt[currencyClientType] then
    currencyIconRichTxt = ECurrencyClientType2RichIconTxt[currencyClientType] .. itemPriceStr
  else
    currencyIconRichTxt = ECurrencyClientType2RichIconTxt[ECurrencyClientType.OnlyUnBind] .. itemPriceStr
  end
  return currencyIconRichTxt
end

return IVSellPriceCompone_truncated
