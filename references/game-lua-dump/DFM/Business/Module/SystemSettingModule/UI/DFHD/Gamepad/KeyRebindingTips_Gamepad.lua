-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.KeyRebindingTips_Gamepad
-- Debug sources: @KeyRebindingTips_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyRebindingTips_Gamepad = {}

-- Original source @KeyRebindingTips_Gamepad.lua, lines 16-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.KeyRebindingTips_Gamepad][string:Ctor]
KeyRebindingTips_Gamepad.Ctor = function(self)
  self._TipsTimerHandle = nil
  self:_BindWidget()
  if self._wtRevokeInputSummary then
    local eventProxy = SafeCallBack(self._OnRevokeBtnClick, self)
    self._wtRevokeInputSummary:SetData("RevokeBind", eventProxy)
  end
end

-- Original source @KeyRebindingTips_Gamepad.lua, lines 27-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.KeyRebindingTips_Gamepad][string:_BindWidget]
KeyRebindingTips_Gamepad.BindWidget = function(self)
  self._wtKeyIconBox = self:Wnd("_wtKeyIconBoxTip", HDKeyIconBox)
  self._wtTextTip = self:Wnd("_wtTextTip", UITextBlock)
  self._wtRevokeInputSummary = self:Wnd("_wtRevokeInputSummary", InputSummaryItemHD)
end

-- Original source @KeyRebindingTips_Gamepad.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.KeyRebindingTips_Gamepad][string:OnHide]
KeyRebindingTips_Gamepad.OnHide = function(self)
  self:_ClearTips()
end

-- Original source @KeyRebindingTips_Gamepad.lua, lines 47-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.KeyRebindingTips_Gamepad][string:InitTips]
KeyRebindingTips_Gamepad.InitTips = function(self, inputTrigger, tipsContent)
  self._inputTrigger = inputTrigger
  self._tipsContent = tipsContent
  self:_ClearTips()
  self._wtKeyIconBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if inputTrigger then
    self._wtKeyIconBox:InitByInputTrigger_Gamepad(inputTrigger, true, 0, false)
  end
  self._wtTextTip:SetText(tipsContent)
end

-- Original source @KeyRebindingTips_Gamepad.lua, lines 70-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.KeyRebindingTips_Gamepad][string:_ClearTips]
KeyRebindingTips_Gamepad.ClearTips = function(self)
end

-- Original source @KeyRebindingTips_Gamepad.lua, lines 73-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.KeyRebindingTips_Gamepad][string:_OnRevokeBtnClick]
KeyRebindingTips_Gamepad.OnRevokeBtnClick = function(self)
  if self._inputPanel then
    self._inputPanel:_OnRevokeBtnClick()
  end
end

return KeyRebindingTips_Gamepad
