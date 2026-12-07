-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint
-- Debug sources: @WarehouseTopHint.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseTopHint = {}

-- Original source @WarehouseTopHint.lua, lines 14-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:Ctor]
WarehouseTopHint.Ctor = function(self)
  self._curProcessItem = nil
  self._bShow = false
  self._fConfirmCallback = nil
  self._showDuration = WarehouseTopHint.DEFAULT_SHOW_DURATION
  self._wtCanvas = self:Wnd("wtMultiSelectSubPanel", UIWidgetBase)
  self._wtHintText = self:Wnd("wtHintText", UITextBlock)
  self._wtConfirmBtn = self:Wnd("wtConfirmBtn", UIButton)
  self._wtConfirmBtn:Event("OnClicked", self._OnConfirmBtnClicked, self)
end

-- Original source @WarehouseTopHint.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:OnClose]
WarehouseTopHint.OnClose = function(self)
  self:_ReleaseDelayHandle()
  Module.CommonBar:SetCurrencyVisible(true)
end

-- Original source @WarehouseTopHint.lua, lines 40-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:InitTopHint]
WarehouseTopHint.InitTopHint = function(self, hintText, btnText, btnCallback, showDuration)
  self._wtHintText:SetText(hintText)
  if self._wtConfirmBtn and self._wtConfirmBtn.BPSetText then
    self._wtConfirmBtn:BPSetText(btnText)
  end
  self._fConfirmCallback = btnCallback
  self._showDuration = showDuration or WarehouseTopHint.DEFAULT_SHOW_DURATION
  self:_RefreshView()
end

-- Original source @WarehouseTopHint.lua, lines 52-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:SetLength]
WarehouseTopHint.SetLength = function(self, length)
  local canvasSlot = self._wtCanvas.Slot
  if canvasSlot then
    local size = canvasSlot:GetSize()
    size.X = length
    canvasSlot:SetSize(size)
  end
end

-- Original source @WarehouseTopHint.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:AnimHide]
WarehouseTopHint.AnimHide = function(self)
  self:_CloseSelf()
end

-- Original source @WarehouseTopHint.lua, lines 65-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:_RefreshView]
WarehouseTopHint.RefreshView = function(self)
  self:_ReleaseDelayHandle()
  self:StopAllAnimations()
  Module.CommonBar:SetCurrencyVisible(false)
  self._bShow = true
  self:SelfHitTestInvisible()
  self._delayCloseHandle = Timer.DelayCall(self._showDuration, self._CloseSelf, self)
end

-- Original source @WarehouseTopHint.lua, lines 77-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:_CloseSelf]
WarehouseTopHint.CloseSelf = function(self)
  if self._bShow then
    self._bShow = false
    self:_ReleaseDelayHandle()
    self._delayHideAnimHandle = Timer.DelayCall(0.2, self._OnHideAnimFinished, self)
  end
end

-- Original source @WarehouseTopHint.lua, lines 89-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:_OnHideAnimFinished]
WarehouseTopHint.OnHideAnimFinished = function(self)
  Module.CommonBar:SetCurrencyVisible(true)
  self:Collapsed()
end

-- Original source @WarehouseTopHint.lua, lines 94-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:_ReleaseDelayHandle]
WarehouseTopHint.ReleaseDelayHandle = function(self)
  if self._delayCloseHandle then
    Timer.CancelDelay(self._delayCloseHandle)
    self._delayCloseHandle = nil
  end
  if self._delayHideAnimHandle then
    Timer.CancelDelay(self._delayHideAnimHandle)
    self._delayHideAnimHandle = nil
  end
end

-- Original source @WarehouseTopHint.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseTopHint][string:_OnConfirmBtnClicked]
WarehouseTopHint.OnConfirmBtnClicked = function(self)
  if self._fConfirmCallback then
    self._fConfirmCallback()
  end
  self:_CloseSelf()
end

return WarehouseTopHint
