-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD
-- Debug sources: @WarehouseSellSubPanel_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseSellSubPanel_HD = {}

-- Original source @WarehouseSellSubPanel_HD.lua, lines 18-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:Ctor]
WarehouseSellSubPanel_HD.Ctor = function(self)
  self._fConfirmCallBack = nil
  self._fCancelCallback = nil
  self._wtConfirmSellBtn = self:Wnd("wtConfirmSellBtn", DFCommonButtonOnly)
  self._wtConfirmSellBtn:Event("OnClicked", self._OnConfirmBtnClicked, self)
  if IsHD() then
    self._wtConfirmSellBtn:SetDisplayInputAction("WareHouseSellItem", true, nil, true)
  end
  self._wtIsSelectionText = self:Wnd("wtSellHintText_1", UITextBlock)
  self._wtIsSelectionText:SetText(Module.Inventory.Config.Loc.SelectedSellItem)
  self._wtSellHintText = self:Wnd("wtSellHintText", UITextBlock)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 45-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:_InitShortCutEvent]
WarehouseSellSubPanel_HD.InitShortCutEvent = function(self)
  self._CancelSellShortCut = self:AddInputActionBinding("Exit_Sell", EInputEvent.IE_Pressed, self._OnCancelBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:_UnInitShortCutEvent]
WarehouseSellSubPanel_HD.UnInitShortCutEvent = function(self)
  if self._CancelSellShortCut then
    self:RemoveInputActionBinding(self._CancelSellShortCut)
    self._CancelSellShortCut = nil
  end
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:BindConfirmBtnCallBack]
WarehouseSellSubPanel_HD.BindConfirmBtnCallBack = function(self, fConfirmCallBack, caller)
  self._fConfirmCallback = CreateCallBack(fConfirmCallBack, caller)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:BindCancelBtnCallBack]
WarehouseSellSubPanel_HD.BindCancelBtnCallBack = function(self, fCancelCallBack, caller)
  self._fCancelCallback = CreateCallBack(fCancelCallBack, caller)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 75-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:_OnConfirmBtnClicked]
WarehouseSellSubPanel_HD.OnConfirmBtnClicked = function(self)
  if self._fConfirmCallback then
    self._fConfirmCallback()
  end
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 81-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:_OnCancelBtnClicked]
WarehouseSellSubPanel_HD.OnCancelBtnClicked = function(self)
  if self._fCancelCallback then
    self._fCancelCallback()
  end
  self:_UnInitShortCutEvent()
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 89-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:IsSelectionItem]
WarehouseSellSubPanel_HD.IsSelectionItem = function(self, bSelected)
  if bSelected then
    self._wtConfirmSellBtn:SelfHitTestInvisible()
    self._wtSellHintText:SelfHitTestInvisible()
    self._wtIsSelectionText:Collapsed()
  else
    self._wtConfirmSellBtn:Collapsed()
    self._wtSellHintText:Collapsed()
    self._wtIsSelectionText:SelfHitTestInvisible()
  end
  self:_OnSetInputSummary(bSelected)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 105-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:RefreshSellPrices]
WarehouseSellSubPanel_HD.RefreshSellPrices = function(self, totalPrice)
  local currencyType = ItemOperaTool.CheckRunSolChallengeMode() and Module.Inventory.Config.Loc.SellSOLChallengePriceText or Module.Inventory.Config.Loc.SellPriceText
  local totalPriceTxt = currencyType .. MathUtil.GetNumberFormatStr(totalPrice)
  self._wtSellHintText:SetText(totalPriceTxt)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:RefreshSubPanel]
WarehouseSellSubPanel_HD.RefreshSubPanel = function(self)
  self:_InitShortCutEvent()
  self._wtCancelSellBtn:SetData("Exit_Sell", CreateCallBack(self._OnCancelBtnClicked, self), false)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:BindSetInputSummaryCallBack]
WarehouseSellSubPanel_HD.BindSetInputSummaryCallBack = function(self, fInputSummaryCall, caller)
  self._fSetInputSummaryCallBack = CreateCallBack(fInputSummaryCall, caller)
end

-- Original source @WarehouseSellSubPanel_HD.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseSellSubPanel_HD][string:_OnSetInputSummary]
WarehouseSellSubPanel_HD.OnSetInputSummary = function(self, bSelected)
  if self._fSetInputSummaryCallBack then
    self._fSetInputSummaryCallBack(bSelected)
  end
end

return WarehouseSellSubPanel_HD
