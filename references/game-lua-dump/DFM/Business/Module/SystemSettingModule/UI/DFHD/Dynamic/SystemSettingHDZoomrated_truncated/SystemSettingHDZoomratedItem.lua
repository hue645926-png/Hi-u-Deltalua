-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDZoomrated<truncated>
-- Debug sources: @SystemSettingHDZoomratedItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDZoomrated_truncated = {}

-- Original source @SystemSettingHDZoomratedItem.lua, lines 25-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDZoomrated<truncated>][string:Ctor]
SystemSettingHDZoomrated_truncated.Ctor = function(self)
  self:SetCppValue("BpEnableNumInput", true)
  self:SetCppValue("BPGoldIconVisi", false)
  self:SetCppValue("BPSoundIconVisi", false)
  self._wtSlider = self:Wnd("Slider", UILightWidget)
  self._wtDefaultLine = self._wtSlider:Wnd("DFImage_Line", UIImage)
  self._wtEditableText = self._wtSlider:Wnd("DFEditableTextBox", UIWidgetBase)
  self._wtText = self._wtSlider:Wnd("TextValue", UIWidgetBase)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 36-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDZoomrated<truncated>][string:OnOpen]
SystemSettingHDZoomrated_truncated.OnOpen = function(self)
  self:Event("OnSliderValueChanged", self._OnValueChanged, self)
  self:Event("OnSliderMouseCaptureEnd", self._OnMouseCaptureEnd, self)
  self:Event("OnConfirmValue", self._OnConfirmValue, self)
  self._wtSlider:Event("OnEditableTextChanged", self._OnEditableTextChanged, self)
  self._wtSlider:Event("OnEditableTextCommited", self._OnEditableTextCommited, self)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 92-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDZoomrated<truncated>][string:OnShow]
SystemSettingHDZoomrated_truncated.OnShow = function(self)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDZoomrated<truncated>][string:ReloadSetting]
SystemSettingHDZoomrated_truncated.ReloadSetting = function(self)
  self:_InitConfig()
end

return SystemSettingHDZoomrated_truncated
