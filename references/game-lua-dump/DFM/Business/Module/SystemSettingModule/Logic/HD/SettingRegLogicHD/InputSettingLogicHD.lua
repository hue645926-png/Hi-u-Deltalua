-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @InputSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @InputSettingLogicHD.lua, lines 708-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:IsJumpMapping].<upvalue:_staticJumpMappings>[string:MoreSensitivityGamepad]
SettingRegLogicHD.IsJumpMapping_MoreSensitivityGamepad = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDInputMoreSensitivityPanelGamepad)
end

-- Original source @InputSettingLogicHD.lua, lines 713-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:IsJumpMapping].<upvalue:_staticJumpMappings>[string:VehicleSensitivityGamepad]
SettingRegLogicHD.IsJumpMapping_VehicleSensitivityGamepad = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDInputVehicleSensitivityPanelGamepad)
end

-- Original source @InputSettingLogicHD.lua, lines 718-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:IsJumpMapping].<upvalue:_staticJumpMappings>[string:ReversedSensitivityGamepad]
SettingRegLogicHD.IsJumpMapping_ReversedSensitivityGamepad = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDInputReversedSensitivityPanelGamepad)
end

-- Original source @InputSettingLogicHD.lua, lines 733-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:bVehicleVerticalMMReversed][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_bVehicleVerticalMMReversed = function(value)
  return not value
end

-- Original source @InputSettingLogicHD.lua, lines 939-947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:bEnablePS5AdaptiveTrigger][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_bEnablePS5AdaptiveTrigger = function(value)
  local UDFMAdaptiveTriggerManager = import("DFMAdaptiveTriggerManager")
  local Manager = UDFMAdaptiveTriggerManager.Get(GetGameInstance())
  if Manager == nil then
    return false
  end
  return Manager:IsAdaptiveTriggerDeviceConnected()
end

-- Original source @InputSettingLogicHD.lua, lines 1532-1532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetApplyMapping].<upvalue:_staticApplyMapping>[string:ToggleVehicleAiming_Gamepad][string:applyFunc]
SettingRegLogicHD.GetApplyMapping_ToggleVehicleAiming_Gamepad_applyFunc = function(settingObj, key)
end

return SettingRegLogicHD
