-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD
-- Debug sources: @WarehouseTopHint_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseTopHint_HD = {}

-- Original source @WarehouseTopHint_HD.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:Ctor]
WarehouseTopHint_HD.Ctor = function(self)
  self._curProcessItem = nil
  self._bShow = false
  self._fConfirmCallback = nil
  self._showDuration = WarehouseTopHint_HD.DEFAULT_SHOW_DURATION
  self._wtHintText = self:Wnd("wtHintText", UITextBlock)
  self._wtConfirmBtn = self:Wnd("wtConfirmBtn", InputSummaryItemHD)
end

-- Original source @WarehouseTopHint_HD.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:OnClose]
WarehouseTopHint_HD.OnClose = function(self)
  self:_ReleaseDelayHandle()
  self:_UnInitShortCutEvent()
end

-- Original source @WarehouseTopHint_HD.lua, lines 41-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:_InitShortCutEvent]
WarehouseTopHint_HD.InitShortCutEvent = function(self)
  self._ConfirmBtnClicked = self:AddInputActionBinding("WHSelectAll", EInputEvent.IE_Pressed, self._OnConfirmBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
end

-- Original source @WarehouseTopHint_HD.lua, lines 51-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:_UnInitShortCutEvent]
WarehouseTopHint_HD.UnInitShortCutEvent = function(self)
  if self._ConfirmBtnClicked then
    self:RemoveInputActionBinding(self._ConfirmBtnClicked)
    self._ConfirmBtnClicked = nil
  end
end

-- Original source @WarehouseTopHint_HD.lua, lines 61-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:InitTopHint]
WarehouseTopHint_HD.InitTopHint = function(self, hintText, btnText, btnCallback, showDuration)
  self._wtHintText:SetText(hintText)
  self._fConfirmCallback = btnCallback
  self._wtConfirmBtn:SetData("WHSelectAll", CreateCallBack(self._OnConfirmBtnClicked, self), false)
  self._showDuration = showDuration or WarehouseTopHint_HD.DEFAULT_SHOW_DURATION
  self:_RefreshView()
end

-- Original source @WarehouseTopHint_HD.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:AnimHide]
WarehouseTopHint_HD.AnimHide = function(self)
  self:_CloseSelf()
end

-- Original source @WarehouseTopHint_HD.lua, lines 74-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:_RefreshView]
WarehouseTopHint_HD.RefreshView = function(self)
  self:_ReleaseDelayHandle()
  self:_UnInitShortCutEvent()
  self:SelfHitTestInvisible()
  self._bShow = true
  self:PlayWidgetAnim(self.WBP_Warehouse_SelectSub_Pc_in)
  self._delayCloseHandle = Timer.DelayCall(self._showDuration, self._CloseSelf, self)
  self:_InitShortCutEvent()
end

-- Original source @WarehouseTopHint_HD.lua, lines 86-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:_CloseSelf]
WarehouseTopHint_HD.CloseSelf = function(self)
  if self._bShow then
    self._bShow = false
    self:_ReleaseDelayHandle()
    if self:IsValid() then
      self:PlayWidgetAnim(self.WBP_Warehouse_SelectSub_Pc_out)
      local animTime = self.WBP_Warehouse_SelectSub_Pc_out:GetEndTime() - self.WBP_Warehouse_SelectSub_Pc_out:GetStartTime()
      self._delayHideAnimHandle = Timer.DelayCall(animTime, function()
        if self:IsValid() then
          self:_OnHideAnimFinished()
        end
      end)
    end
  end
  self:_UnInitShortCutEvent()
end

-- Original source @WarehouseTopHint_HD.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:_OnHideAnimFinished]
WarehouseTopHint_HD.OnHideAnimFinished = function(self)
  if self:IsValid() then
    self:Collapsed()
  end
end

-- Original source @WarehouseTopHint_HD.lua, lines 110-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:_ReleaseDelayHandle]
WarehouseTopHint_HD.ReleaseDelayHandle = function(self)
  if self._delayCloseHandle then
    Timer.CancelDelay(self._delayCloseHandle)
    self._delayCloseHandle = nil
  end
  if self._delayHideAnimHandle then
    Timer.CancelDelay(self._delayHideAnimHandle)
    self._delayHideAnimHandle = nil
  end
end

-- Original source @WarehouseTopHint_HD.lua, lines 121-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseTopHint_HD][string:_OnConfirmBtnClicked]
WarehouseTopHint_HD.OnConfirmBtnClicked = function(self)
  if self._fConfirmCallback then
    self._fConfirmCallback()
  end
  self:_CloseSelf()
end

return WarehouseTopHint_HD
