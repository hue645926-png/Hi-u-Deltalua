-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDJoyst<truncated>
-- Debug sources: @SystemSettingHDJoystickDeadZoneDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDJoyst_truncated = {}

-- Original source @SystemSettingHDJoystickDeadZoneDesc.lua, lines 12-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDJoyst<truncated>][string:Ctor]
SystemSettingHDJoyst_truncated.Ctor = function(self)
  self._wtTextTitle = self:Wnd("_wtTitleText", UITextBlock)
  self._wtText = self:Wnd("_wtText1", UITextBlock)
  self._wtText:SetText("")
end

-- Original source @SystemSettingHDJoystickDeadZoneDesc.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDJoyst<truncated>][string:OnInitContent]
SystemSettingHDJoyst_truncated.OnInitContent = function(self, data)
  local bLeft = data.id == "GamepadLeftThumbDeadZone" or data.id == "GamepadLeftThumbMaximumThreshold"
  self:BP_SetHighLight(bLeft, not bLeft)
  self._wtTextTitle:SelfHitTestInvisible()
  self._wtTextTitle:SetText(data.title)
  self._wtText:SelfHitTestInvisible()
  self._wtText:SetText(data.descText)
  self:_UpdateValue()
end

-- Original source @SystemSettingHDJoystickDeadZoneDesc.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDJoyst<truncated>][string:OnReleaseContent]
SystemSettingHDJoyst_truncated.OnReleaseContent = function(self)
  self._wtTextTitle:SetText("")
  self._wtText:SetText("")
end

-- Original source @SystemSettingHDJoystickDeadZoneDesc.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDJoyst<truncated>][string:OnValueUpdate]
SystemSettingHDJoyst_truncated.OnValueUpdate = function(self, id, value)
  self:_UpdateValue()
end

-- Original source @SystemSettingHDJoystickDeadZoneDesc.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.Desc.SystemSettingHDJoyst<truncated>][string:_UpdateValue]
SystemSettingHDJoyst_truncated.UpdateValue = function(self)
  local lDeadZone = 1 - CommonSettingLogicHD.GetDataByID("GamepadLeftThumbDeadZone") * 0.01
  local lThreshold = CommonSettingLogicHD.GetDataByID("GamepadLeftThumbMaximumThreshold") * 0.01
  local rDeadZone = 1 - CommonSettingLogicHD.GetDataByID("GamepadRightThumbDeadZone") * 0.01
  local rThreshold = CommonSettingLogicHD.GetDataByID("GamepadRightThumbMaximumThreshold") * 0.01
  self:SetStyle(lThreshold, lDeadZone, rThreshold, rDeadZone)
end

return SystemSettingHDJoyst_truncated
