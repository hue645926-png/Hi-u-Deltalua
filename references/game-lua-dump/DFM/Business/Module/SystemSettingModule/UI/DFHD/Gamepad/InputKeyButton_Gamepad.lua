-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad
-- Debug sources: @InputKeyButton_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputKeyButton_Gamepad = {}

-- Original source @InputKeyButton_Gamepad.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:Ctor]
InputKeyButton_Gamepad.Ctor = function(self)
  self:_BindWidget()
  self:_BindBtnEvent()
end

-- Original source @InputKeyButton_Gamepad.lua, lines 25-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:_BindWidget]
InputKeyButton_Gamepad.BindWidget = function(self)
  self._wtBtn = self:Wnd("_wtBtn", UIButton)
  self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  self._wtImgLine = self:Wnd("_wtImgLine", UIImage)
  self._wtHBForKeyIcon = self:Wnd("_wtHBForKeyIcon", UIWidgetBase)
  self._wtTipTxtForKeyRebinding = self:Wnd("_wtTipTxtForKeyRebinding", UITextBlock)
  self._wtImgTagForKeyRebinding = self:Wnd("_wtImgTagForKeyRebinding", UIImage)
  self._wtKeyIconBox.ForceInputType = EGPInputType.Gamepad
end

-- Original source @InputKeyButton_Gamepad.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:_BindBtnEvent]
InputKeyButton_Gamepad.BindBtnEvent = function(self)
  self._wtBtn:Event("OnClicked", self._OnClickBtn, self)
  self._wtBtn:Event("OnHovered", self._OnHoverBtn, self)
  self._wtBtn:Event("OnUnhovered", self._OnUnhoverBtn, self)
end

-- Original source @InputKeyButton_Gamepad.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:OnOpen]
InputKeyButton_Gamepad.OnOpen = function(self)
end

-- Original source @InputKeyButton_Gamepad.lua, lines 51-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:InitKeyBtn]
InputKeyButton_Gamepad.InitKeyBtn = function(self, inputTrigger, listItem)
  self.inputTrigger = inputTrigger
  self.listItem = listItem
  self._wtHBForKeyIcon:SelfHitTestInvisible()
  self._wtTipTxtForKeyRebinding:SetVisibility(ESlateVisibility.Collapsed)
  self._wtKeyIconBox:InitByInputTrigger_Gamepad(self.inputTrigger, false, 0, false)
  self._wtKeyIconBox:SetFixInputType(EGPInputType.Gamepad)
  local key1 = self.inputTrigger:GetKey1()
  if key1 and key1.KeyName == "None" then
    self._wtImgLine:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtKeyIconBox:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtImgLine:SetVisibility(ESlateVisibility.Collapsed)
    self._wtKeyIconBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  if self.inputTrigger:HasKeyRebinding() then
    self._wtImgTagForKeyRebinding:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtImgTagForKeyRebinding:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @InputKeyButton_Gamepad.lua, lines 78-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:_OnClickBtn]
InputKeyButton_Gamepad.OnClickBtn = function(self)
  local bStart = self.listItem:_OnClickKeyButton(self)
  if bStart then
    self._wtHBForKeyIcon:Collapsed()
    self._wtTipTxtForKeyRebinding:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local IMRow = self.inputTrigger:GetDefaultInputMappingData()
    if IMRow.OldInputEvent == EInputEvent.IE_Axis then
      if IMRow.ActionOrAxisName:find("MoveVehicle", 1, true) then
        self._wtTipTxtForKeyRebinding:SetText(Module.SystemSetting.Config.Loc.HDSetting.GamepadRebindTipsAxisTxt)
      else
        self._wtTipTxtForKeyRebinding:SetText(Module.SystemSetting.Config.Loc.HDSetting.GamepadRebindTipsAxisOnlyStickTxt)
      end
    else
      self._wtTipTxtForKeyRebinding:SetText(Module.SystemSetting.Config.Loc.HDSetting.GamepadRebindTipsActionTxt)
    end
  end
end

-- Original source @InputKeyButton_Gamepad.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:_OnHoverBtn]
InputKeyButton_Gamepad.OnHoverBtn = function(self)
  self.listItem:_OnHoverKeyButton(self)
end

-- Original source @InputKeyButton_Gamepad.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputKeyButton_Gamepad][string:_OnUnhoverBtn]
InputKeyButton_Gamepad.OnUnhoverBtn = function(self)
  self.listItem:_OnUnhoverKeyButton(self)
end

return InputKeyButton_Gamepad
