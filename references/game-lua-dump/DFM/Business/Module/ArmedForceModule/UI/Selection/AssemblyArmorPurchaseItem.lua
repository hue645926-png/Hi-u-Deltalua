-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem
-- Debug sources: @AssemblyArmorPurchaseItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyArmorPurchaseItem = {}

-- Original source @AssemblyArmorPurchaseItem.lua, lines 11-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:Ctor]
AssemblyArmorPurchaseItem.Ctor = function(self)
  self._item = nil
  self._index = 0
  self._wtTitle = self:Wnd("DFTextBlock_172", UITextBlock)
  self._wtDurability = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtPrice = self:Wnd("DFRichTextBlock_68", UITextBlock)
  self._wtSelected = self:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  self._wtButton = self:Wnd("DFButton_0", UIButton)
  self._wtButton:Event("OnClicked", self._OnClicked, self)
  self._wtDefaultText = self:Wnd("DFTextBlock_101", UITextBlock)
  self._wtDFCommonCheckPrefDurability = self:Wnd("WBP_DFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtDFCommonCheckPrefDurability:Event("OnCheckStateChanged", self._OnCheckPrefDurabilityCheckStateChanged, self)
  self._refreshPrefDurabilityCallback = nil
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:OnHide]
AssemblyArmorPurchaseItem.OnHide = function(self)
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:OnShowBegin]
AssemblyArmorPurchaseItem.OnShowBegin = function(self)
  if Server.ArmedForceServer:GetCurSlotGroupId() == ESlotGroup.OutFit then
    self._wtDefaultText:Collapsed()
    self._wtDFCommonCheckPrefDurability:Collapsed()
  else
    self._wtDefaultText:SelfHitTestInvisible()
    self._wtDFCommonCheckPrefDurability:SelfHitTestInvisible()
  end
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 59-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:InitWidget]
AssemblyArmorPurchaseItem.InitWidget = function(self, item, index, bSelected, bPrefDurability, refreshPrefDurabilityCallback)
  self._item = item
  self._index = index
  self._wtDFCommonCheckPrefDurability:SetIsChecked(bPrefDurability)
  self._refreshPrefDurabilityCallback = refreshPrefDurabilityCallback
  self._wtTitle:SetText(Module.ArmedForce.Config.Loc.ArmorGrade[self._index])
  self:RefreshPrice()
  self:RefreshDurability()
  self:SetSelected(bSelected)
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 70-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:RefreshDurability]
AssemblyArmorPurchaseItem.RefreshDurability = function(self)
  local durability = Server.AuctionServer:GetArmorDurability(self._item.id, self._index)
  self._wtDurability:SetText(durability .. "/" .. durability)
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 75-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:RefreshPrice]
AssemblyArmorPurchaseItem.RefreshPrice = function(self)
  local groupID = Server.ArmedForceServer:GetCurSlotGroupId()
  if groupID == ESlotGroup.OutFit then
    self._wtPrice:Collapsed()
  else
    self._wtPrice:SelfHitTestInvisible()
    local cheapBuyChannel, minPrice, currencyClientType = Module.ComparePrice:SimpleComparePrice(self._item.id, self._index)
    local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
    self._minPrice = minPrice or 0
    local priceStr = CurrencyHelperTool.GetCurrencyNumFormatStr(self._minPrice, CurrencyHelperTool.EKMThousandsType.None)
    local priceIconText = ECurrencyClientType2RichIconTxtV2[currencyClientType]
    local priceTxt = Module.ArmedForce.Config.Loc.SoldOutText
    if self._minPrice > 0 then
      if currencyNum < self._minPrice then
        priceTxt = string.format(Module.ArmedForce.Config.Loc.BuyLimitedPriceBtnText, priceIconText, priceStr)
      else
        local param = {currencyIconTxt = priceIconText, buyPriceStr = priceStr}
        priceTxt = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.BuyPriceBtnText, param)
      end
    end
    self._wtPrice:SetText(priceTxt)
  end
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:SetSelected]
AssemblyArmorPurchaseItem.SetSelected = function(self, bSelected)
  if bSelected then
    self._wtSelected:SelfHitTestInvisible()
  else
    self._wtSelected:Collapsed()
  end
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:GetIndex]
AssemblyArmorPurchaseItem.GetIndex = function(self)
  return self._index
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:SetIsChecked]
AssemblyArmorPurchaseItem.SetIsChecked = function(self, bChecked)
  self._wtDFCommonCheckPrefDurability:SetIsChecked(bChecked)
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 127-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:_OnClicked]
AssemblyArmorPurchaseItem.OnClicked = function(self)
  Module.ArmedForce.Config.evtOnSelectedArmorIndexChanged:Invoke(self._index)
  if self._minPrice == 0 then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PleaseSelectAgain)
  end
end

-- Original source @AssemblyArmorPurchaseItem.lua, lines 134-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseItem][string:_OnCheckPrefDurabilityCheckStateChanged]
AssemblyArmorPurchaseItem.OnCheckPrefDurabilityCheckStateChanged = function(self, isChecked)
  if self._refreshPrefDurabilityCallback then
    self._refreshPrefDurabilityCallback(self, isChecked)
  end
end

return AssemblyArmorPurchaseItem
