-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDTrigg<truncated>
-- Debug sources: @SystemSettingHDTriggerThresholdDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDTrigg_truncated = {}

-- Original source @SystemSettingHDTriggerThresholdDesc.lua, lines 12-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDTrigg<truncated>][string:Ctor]
SystemSettingHDTrigg_truncated.Ctor = function(self)
  self._wtTitleText = self:Wnd("_wtTitleText", UITextBlock)
  self._wtText1 = self:Wnd("_wtText1", UITextBlock)
  self._wtText1:SetText("")
  self._wtLeftValue = self:Wnd("DFSlider_0", UIWidgetBase)
  self._wtRightValue = self:Wnd("DFSlider", UIWidgetBase)
end

-- Original source @SystemSettingHDTriggerThresholdDesc.lua, lines 21-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDTrigg<truncated>][string:OnInitContent]
SystemSettingHDTrigg_truncated.OnInitContent = function(self, data)
  local bLeft = data.id == "GamepadTriggerThresholdLeft"
  self:BP_SetHighLight(bLeft, not bLeft)
  self._wtTitleText:SelfHitTestInvisible()
  self._wtTitleText:SetText(data.title)
  self._wtText1:SelfHitTestInvisible()
  self._wtText1:SetText(data.descText)
  self:_UpdateValue()
end

-- Original source @SystemSettingHDTriggerThresholdDesc.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDTrigg<truncated>][string:OnReleaseContent]
SystemSettingHDTrigg_truncated.OnReleaseContent = function(self)
  self._wtTitleText:SetText("")
  self._wtText1:SetText("")
end

-- Original source @SystemSettingHDTriggerThresholdDesc.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDTrigg<truncated>][string:OnValueUpdate]
SystemSettingHDTrigg_truncated.OnValueUpdate = function(self, id, value)
  self:_UpdateValue()
end

-- Original source @SystemSettingHDTriggerThresholdDesc.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDTrigg<truncated>][string:_UpdateValue]
SystemSettingHDTrigg_truncated.UpdateValue = function(self)
  local thresholdLeft = CommonSettingLogicHD.GetDataByID("GamepadTriggerThresholdLeft") * 0.01
  local thresholdRight = CommonSettingLogicHD.GetDataByID("GamepadTriggerThresholdRight") * 0.01
  self:SetStyle(thresholdLeft, thresholdRight)
end

return SystemSettingHDTrigg_truncated
