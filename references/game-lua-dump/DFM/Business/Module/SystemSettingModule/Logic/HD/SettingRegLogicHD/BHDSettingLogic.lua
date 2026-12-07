-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @BHDSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @BHDSettingLogic.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:MicrophoneButtonType_BHD][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_MicrophoneButtonType_BHD = function(value)
  return value ~= ESpeakingChanel.Close
end

-- Original source @BHDSettingLogic.lua, lines 391-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:AudioInputDevice_BHD][number:2][number:2]
SettingRegLogicHD.RegPrerequisite_AudioInputDevice_BHD = function()
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    return Module.GVoice:GetDeviceCount(1) > 0
  else
    return false
  end
end

return SettingRegLogicHD
