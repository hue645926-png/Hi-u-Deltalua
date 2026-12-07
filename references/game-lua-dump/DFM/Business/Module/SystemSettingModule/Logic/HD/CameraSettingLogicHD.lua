-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.CameraSettingLogicHD
-- Debug sources: @CameraSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CameraSettingLogicHD = {}

-- Original source @CameraSettingLogicHD.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.CameraSettingLogicHD][string:Register]
CameraSettingLogicHD.Register = function()
  SettingRegLogicHD.BeginRegSection(_cameraSetting)
  SettingRegLogicHD.RegPassThroughMapping("FPP_FOV", "FPPViewRange")
  SettingRegLogicHD.EndRegSection()
end

return CameraSettingLogicHD
