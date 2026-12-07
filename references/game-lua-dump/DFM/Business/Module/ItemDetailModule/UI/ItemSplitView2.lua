-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2
-- Debug sources: @ItemSplitView2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSplitView2 = {}

-- Original source @ItemSplitView2.lua, lines 15-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:Ctor]
ItemSplitView2.Ctor = function(self)
  self._wtAddMinusWidget = self:Wnd("_wtAddMinusWidget", DFCommonAddDecSlider)
  self._wtCancelBtn = self:Wnd("_wtCancelBtn", DFCommonButtonOnly)
  self._wtSplitBtn = self:Wnd("_wtSplitBtn", DFCommonButtonOnly)
  self._wtSplitBtn:Event("OnClicked", self._OnSplitBtnClicked, self)
  self._wtCancelBtn:Event("OnClicked", self._OnCancelBtnClicked, self)
  self._splitBtnCallBack = nil
  self._cancelBtnCallBack = nil
  self._callbackCaller = nil
  self._itemStruct = nil
  self._tradeMode = nil
  self._price = nil
  self._currencyType = ECurrencyClientType.OnlyUnBind
  self._fPriceGetFunc = nil
  self._curSliderNum = 1
  self._maxSliderNum = 1
end

-- Original source @ItemSplitView2.lua, lines 36-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:OnInitExtraData]
ItemSplitView2.OnInitExtraData = function(self, itemStruct, tradeMode, curSliderNum)
  self._tradeMode = tradeMode
  self._itemStruct = itemStruct
  if self._itemStruct then
    self._curSliderNum = curSliderNum or math.modf(self._itemStruct.num / 2)
    self._maxSliderNum = self._itemStruct.num
    self:InitView(self._itemStruct.num, self._curSliderNum)
  else
    self._curSliderNum = 1
    self._maxSliderNum = 1
    self:InitView(1, self._curSliderNum)
  end
  self._wtNumText:SetText(string.format("%d/%d", self._curSliderNum, self._maxSliderNum))
  self:_UpdateCurrencyCanvas()
  local ItemDetailLoc = Module.ItemDetail.Config.Loc
end

-- Original source @ItemSplitView2.lua, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:OnOpen]
ItemSplitView2.OnOpen = function(self)
  self._wtAddMinusWidget:InitNum(self._curSliderNum, 1, 1, self._maxSliderNum)
  self._wtAddMinusWidget:Event("OnAddDecSliderCurNumChanged", self._OnValueChanged, self)
end

-- Original source @ItemSplitView2.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:OnShowBegin]
ItemSplitView2.OnShowBegin = function(self)
  if IsHD() then
    self:_RegisterNavGroup()
    self:_InitShortCuts()
    self:_InitNavConfig()
  end
end

-- Original source @ItemSplitView2.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:OnHideBegin]
ItemSplitView2.OnHideBegin = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
    self:_RemoveShortCuts()
    self:_RemoveNavConfig()
  end
end

-- Original source @ItemSplitView2.lua, lines 77-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_UpdateCurrencyCanvas]
ItemSplitView2.UpdateCurrencyCanvas = function(self)
  if self._tradeMode or self._price or self._fPriceGetFunc then
    self._wtMoneyText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:_UpdateCurrencyText(self._wtAddMinusWidget:GetCurNum())
  else
    self._wtMoneyText:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemSplitView2.lua, lines 86-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_UpdateCurrencyText]
ItemSplitView2.UpdateCurrencyText = function(self, curValue)
  if self._tradeMode and self._tradeMode == ETradeMode.Sell then
    self._wtMoneyText:SetText(ShopHelperTool.GetDynamicGuidePriceRichTextByItem(self._itemStruct, curValue))
  else
  end
  if self._price then
    self._wtMoneyText:SetText(ECurrencyClientType2RichIconTxt[self._currencyType] .. MathUtil.GetNumberFormatStr(self._price * curValue))
  end
  if self._fPriceGetFunc then
    self._wtMoneyText:SetText(self._fPriceGetFunc(self._itemStruct, curValue))
  end
end

-- Original source @ItemSplitView2.lua, lines 103-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_OnCancelBtnClicked]
ItemSplitView2.OnCancelBtnClicked = function(self)
  if self._cancelBtnCallBack then
    if self._callbackCaller then
      self._cancelBtnCallBack(self._callbackCaller, self._wtAddMinusWidget:GetCurNum())
    else
      self._cancelBtnCallBack(self._wtAddMinusWidget:GetCurNum())
    end
  end
  Facade.UIManager:CloseUI(self)
  Module.ItemDetail.Config.evtOnSellOrSplitCloseClicked:Invoke()
end

-- Original source @ItemSplitView2.lua, lines 115-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_OnSplitBtnClicked]
ItemSplitView2.OnSplitBtnClicked = function(self)
  if self._splitBtnCallBack then
    if self._callbackCaller then
      self._splitBtnCallBack(self._callbackCaller, self._wtAddMinusWidget:GetCurNum())
    else
      self._splitBtnCallBack(self._wtAddMinusWidget:GetCurNum())
    end
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @ItemSplitView2.lua, lines 126-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_OnValueChanged]
ItemSplitView2.OnValueChanged = function(self, curValue, changeNum)
  if self._curSliderNum ~= curValue then
    self._curSliderNum = curValue
    self._wtNumText:SetText(string.format("%d/%d", curValue, self._maxSliderNum))
    self:_UpdateCurrencyText(curValue)
  end
end

-- Original source @ItemSplitView2.lua, lines 138-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:SetPrice]
ItemSplitView2.SetPrice = function(self, price, currencyClientType)
  self._price = price or 0
  self._currencyType = currencyClientType or self._currencyType
  self:_UpdateCurrencyCanvas()
end

-- Original source @ItemSplitView2.lua, lines 146-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:SetPriceGetFunc]
ItemSplitView2.SetPriceGetFunc = function(self, fPriceGetFunc)
  self._fPriceGetFunc = fPriceGetFunc
  self:_UpdateCurrencyCanvas()
end

-- Original source @ItemSplitView2.lua, lines 152-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:SetBtnText]
ItemSplitView2.SetBtnText = function(self, leftBtnText, rightBtnText)
  if leftBtnText then
    self._wtSplitBtn:SetMainTitle(leftBtnText)
  end
  if rightBtnText then
    self._wtCancelBtn:SetMainTitle(rightBtnText)
  end
end

-- Original source @ItemSplitView2.lua, lines 162-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:BindBtnCallBack]
ItemSplitView2.BindBtnCallBack = function(self, fSplitBtnCallBack, fCancelBtnCallBack, caller)
  self._splitBtnCallBack = fSplitBtnCallBack
  self._cancelBtnCallBack = fCancelBtnCallBack
  self._callbackCaller = caller
end

-- Original source @ItemSplitView2.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:InitView]
ItemSplitView2.InitView = function(self, maxNum, startNum, fSplitBtnCallBack, fCancelBtnCallBack, caller)
  self:BindBtnCallBack(fSplitBtnCallBack, fCancelBtnCallBack, caller)
end

-- Original source @ItemSplitView2.lua, lines 174-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_RegisterNavGroup]
ItemSplitView2.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  local _wtAddMinusWidget = self:Wnd("_wtAddMinusWidget", UIWidgetBase)
  self._NavGroup = WidgetUtil.RegisterNavigationGroup(_wtAddMinusWidget, self, "Hittest")
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(_wtAddMinusWidget)
    self._NavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @ItemSplitView2.lua, lines 189-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_RemoveNavGroup]
ItemSplitView2.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @ItemSplitView2.lua, lines 200-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_InitShortCuts]
ItemSplitView2.InitShortCuts = function(self)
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

-- Original source @ItemSplitView2.lua, lines 219-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_RemoveShortCuts]
ItemSplitView2.RemoveShortCuts = function(self)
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

-- Original source @ItemSplitView2.lua, lines 235-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_ClosePanelShortCutByShortCut]
ItemSplitView2.ClosePanelShortCutByShortCut = function(self)
  if IsHD() then
    Module.ItemDetail:CloseItemSplitPanel()
  end
end

-- Original source @ItemSplitView2.lua, lines 241-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_InitNavConfig]
ItemSplitView2.InitNavConfig = function(self)
  if IsHD() and not self._NavConfigTypeHandler then
    self._NavConfigTypeHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.X_Accept, self)
  end
end

-- Original source @ItemSplitView2.lua, lines 247-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitView2][string:_RemoveNavConfig]
ItemSplitView2.RemoveNavConfig = function(self)
  if IsHD() and self._NavConfigTypeHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigTypeHandler)
    self._NavConfigTypeHandler = nil
  end
end

return ItemSplitView2
