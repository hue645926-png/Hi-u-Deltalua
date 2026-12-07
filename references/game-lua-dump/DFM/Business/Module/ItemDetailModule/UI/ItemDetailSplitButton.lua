-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton
-- Debug sources: @ItemDetailSplitButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailSplitButton = {}

-- Original source @ItemDetailSplitButton.lua, lines 18-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:Ctor]
ItemDetailSplitButton.Ctor = function(self)
  self._wtAddMinusWidget = self:Wnd("_wtAddMinusWidget", DFCommonAddDecSlider)
  self._wtAveragePrice = self:Wnd("_wtMoneyText", UITextBlock)
  self._wtCancelBtn = self:Wnd("_wtCancelBtn", DFCommonButtonOnly)
  self._wtSplitBtn = self:Wnd("_wtSplitBtn", DFCommonButtonOnly)
  self._curSliderNum = 1
end

-- Original source @ItemDetailSplitButton.lua, lines 31-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:OnInitExtraData]
ItemDetailSplitButton.OnInitExtraData = function(self, itemStruct, btnTypeList, defaultValue, bSell)
  self._itemStruct = itemStruct
  self._btnType = btnTypeList[1]
  self._bSell = bSell
  local bulletNum = 1
  if self._itemStruct and self._itemStruct.num and 1 < self._itemStruct.num then
    bulletNum = math.floor(self._itemStruct.num / 2)
  end
  self._curSliderNum = defaultValue or bulletNum
  self._wtNumText:SetText(string.format("%d/%d", self._curSliderNum, self._itemStruct.num))
  if self._btnType.bEnable == false or type(self._btnType.bEnable) == GlobalStr.FUNCTION and not self._btnType.bEnable(self._itemStruct) then
    self._wtSplitBtn:SetBtnEnable(false)
  end
  if self._btnType.fOnClick then
    self._wtSplitBtn:RemoveEvent("OnClicked")
    self._wtSplitBtn:Event("OnClicked", self._OnSplitBtnClicked, self)
  end
  if self._btnType.fOnCancelClick then
    self._wtCancelBtn:RemoveEvent("OnClicked")
    self._wtCancelBtn:Event("OnClicked", self._OnCancelBtnClicked, self)
  else
    self._wtCancelBtn:Collapsed()
  end
  if self._btnType.styleIndex then
    self._wtSplitBtn:SetBtnStyle(self._btnType.styleIndex)
  end
  if self._btnType.averagePrice and self._btnType.currencyClientType then
    local currencyClientType = MapCurrencyId2ClientType[self._btnType.currencyClientType]
    self._currencyIcon = ECurrencyClientType2RichIconTxtV2[currencyClientType]
    self._price = MathUtil.GetNumberFormatStr(self._btnType.averagePrice)
    local content = ""
    content = content .. self._currencyIcon
    content = content .. self._price
    self._wtAveragePrice:SetText(content)
  else
    self._wtAveragePrice:Collapsed()
  end
  if self._bSell then
    self._wtAveragePrice:SetText(ShopHelperTool.GetDynamicGuidePriceRichTextByItem(self._itemStruct, self._curSliderNum))
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 86-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:OnOpen]
ItemDetailSplitButton.OnOpen = function(self)
  if self._bSell then
    self._wtAddMinusWidget:InitNum(self._curSliderNum, 1, 1, self._itemStruct.num)
  else
    self._wtAddMinusWidget:InitNum(self._curSliderNum, 1, 1, self._itemStruct.num - 1)
  end
  self._wtAddMinusWidget:Event("OnAddDecSliderCurNumChanged", self._OnValueChanged, self)
end

-- Original source @ItemDetailSplitButton.lua, lines 95-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:OnShow]
ItemDetailSplitButton.OnShow = function(self)
  if self._bSell then
    self._wtAddMinusWidget:InitNum(self._curSliderNum, 1, 1, self._itemStruct.num)
  else
    self._wtAddMinusWidget:InitNum(self._curSliderNum, 1, 1, self._itemStruct.num - 1)
  end
  self:_InitBtnText()
end

-- Original source @ItemDetailSplitButton.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:OnShowBegin]
ItemDetailSplitButton.OnShowBegin = function(self)
  if IsHD() then
    self:_RegisterNavGroup()
    self:_InitShortCuts()
    self:_InitNavConfig()
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 113-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:OnHideBegin]
ItemDetailSplitButton.OnHideBegin = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
    self:_RemoveShortCuts()
    self:_RemoveNavConfig()
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:GetItem]
ItemDetailSplitButton.GetItem = function(self)
  return self._itemStruct
end

-- Original source @ItemDetailSplitButton.lua, lines 126-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_OnValueChanged]
ItemDetailSplitButton.OnValueChanged = function(self, curValue, changeNum)
  if self._curSliderNum ~= curValue then
    self._curSliderNum = curValue
    self._wtNumText:SetText(string.format("%d/%d", curValue, self._itemStruct.num))
    Module.ItemDetail.Config.evtItemDetailSilderValueChanged:Invoke(curValue, 0, self._itemStruct.num)
    self:_InitBtnText()
    if self._bSell then
      self:_UpdateCurrencyText(curValue)
    end
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_OnSplitBtnClicked]
ItemDetailSplitButton.OnSplitBtnClicked = function(self)
  self._btnType.fOnClick(self._itemStruct, self._curSliderNum)
end

-- Original source @ItemDetailSplitButton.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_OnCancelBtnClicked]
ItemDetailSplitButton.OnCancelBtnClicked = function(self)
  self._btnType.fOnCancelClick(self._itemStruct, self._curSliderNum)
end

-- Original source @ItemDetailSplitButton.lua, lines 146-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_InitBtnText]
ItemDetailSplitButton.InitBtnText = function(self)
  if type(self._btnType.txt) == GlobalStr.FUNCTION then
    local btnText = self._btnType.txt(self._itemStruct, self._curSliderNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtSplitBtn:SetMainTitle(btnText)
  elseif self._btnType.txt and self._btnType.txt ~= "" then
    local btnText = string.format(self._btnType.txt, self._curSliderNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtSplitBtn:SetMainTitle(btnText)
  end
  if type(self._btnType.txtCancel) == GlobalStr.FUNCTION then
    local btnText = self._btnType.txt(self._itemStruct, self._curSliderNum)
    if self._btnType.txtCancelStyle then
      btnText = string.format(self._btnType.txtCancelStyle, btnText)
    end
    self._wtCancelBtn:SetMainTitle(btnText)
  elseif self._btnType.txtCancel and self._btnType.txtCancel ~= "" then
    local btnText = self._btnType.txtCancel
    self._wtCancelBtn:SetMainTitle(btnText)
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 179-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:SetPrice]
ItemDetailSplitButton.SetPrice = function(self, price, currencyClientType)
  self._price = price or 0
  self._currencyType = currencyClientType or self._currencyType
  self:_UpdateCurrencyCanvas()
end

-- Original source @ItemDetailSplitButton.lua, lines 185-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_UpdateCurrencyCanvas]
ItemDetailSplitButton.UpdateCurrencyCanvas = function(self)
  if self._price then
    self._wtAveragePrice:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:_UpdateCurrencyText(self._curSliderNum or 0)
  else
    self._wtAveragePrice:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 194-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_UpdateCurrencyText]
ItemDetailSplitButton.UpdateCurrencyText = function(self, curValue)
  if self._price then
    self._wtAveragePrice:SetText(ECurrencyClientType2RichIconTxt[self._currencyType] .. MathUtil.GetNumberFormatStr(self._price * curValue))
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 201-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_RegisterNavGroup]
ItemDetailSplitButton.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  local _wtAddMinusWidget = self:Wnd("_wtAddMinusWidget", UIWidgetBase)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(_wtAddMinusWidget, self, "Hittest")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(_wtAddMinusWidget)
    self._NavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 218-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_RemoveNavGroup]
ItemDetailSplitButton.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @ItemDetailSplitButton.lua, lines 229-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_InitShortCuts]
ItemDetailSplitButton.InitShortCuts = function(self)
  if not IsHD() then
    return
  end
  if self._OnSplitBtnClicked and self._wtSplitBtn then
    self._SplitItemShortCut = self:AddInputActionBinding("CommonBar_Confirm", EInputEvent.IE_Pressed, self._OnSplitBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
    self._wtSplitBtn:SetDisplayInputAction("CommonBar_Confirm", true, nil, true)
  end
  if self._OnCancelBtnClicked and self._wtCancelBtn then
    self._ClosePanelShortCut = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._OnCancelBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
    self._wtCancelBtn:SetDisplayInputAction("Back", true, nil, true)
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 248-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_RemoveShortCuts]
ItemDetailSplitButton.RemoveShortCuts = function(self)
  if not IsHD() then
    return
  end
  if self._SplitItemShortCut then
    self:RemoveInputActionBinding(self._SplitItemShortCut)
    self._SplitItemShortCut = nil
  end
  if self._ClosePanelShortCut then
    self:RemoveInputActionBinding(self._ClosePanelShortCut)
    self._ClosePanelShortCut = nil
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 264-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_ClosePanelShortCutByShortCut]
ItemDetailSplitButton.ClosePanelShortCutByShortCut = function(self)
  if IsHD() then
    Module.ItemDetail:CloseItemSplitPanel()
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 270-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_InitNavConfig]
ItemDetailSplitButton.InitNavConfig = function(self)
  if IsHD() and not self._NavConfigTypeHandler then
    self._NavConfigTypeHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.X_Accept, self, WidgetUtil.ENavConfigPriority.UI_Pop)
  end
end

-- Original source @ItemDetailSplitButton.lua, lines 276-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSplitButton][string:_RemoveNavConfig]
ItemDetailSplitButton.RemoveNavConfig = function(self)
  if IsHD() and self._NavConfigTypeHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigTypeHandler)
    self._NavConfigTypeHandler = nil
  end
end

return ItemDetailSplitButton
