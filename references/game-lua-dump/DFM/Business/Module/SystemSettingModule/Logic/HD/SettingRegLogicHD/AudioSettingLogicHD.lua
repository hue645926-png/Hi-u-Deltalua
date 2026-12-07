-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @AudioSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @AudioSettingLogicHD.lua, lines 330-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:CallGetterByID].<upvalue:_staticGetMapping>[string:bOpenWarTapeMode][string:getter]
SettingRegLogicHD.CallGetterByID_bOpenWarTapeMode_getter = function(settingObj, key)
  return settingObj[key]
end

-- Original source @AudioSettingLogicHD.lua, lines 334-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:TryCallBirdgeSetterByID].<upvalue:_staticSetMapping>[string:bOpenWarTapeMode][string:setter]
SettingRegLogicHD.TryCallBirdgeSetterByID_bOpenWarTapeMode_setter = function(settingObj, key, value, deviceType)
  local bOpen = value
  settingObj[key] = bOpen
end

-- Original source @AudioSettingLogicHD.lua, lines 489-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetApplyMapping].<upvalue:_staticApplyMapping>[string:Volume_MemberList][string:applyFunc]
SettingRegLogicHD.GetApplyMapping_Volume_MemberList_applyFunc = function(settingObj, key, value)
  Module.SystemSetting.Config.Event.evtSetMemberListVolume:Invoke(value)
end

-- Original source @AudioSettingLogicHD.lua, lines 509-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:AudioInputDevice][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_AudioInputDevice = function(value)
  return value ~= ESpeakingChanel.Close
end

-- Original source @AudioSettingLogicHD.lua, lines 533-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:AudioInputDevice][number:2][number:2]
SettingRegLogicHD.RegPrerequisite_AudioInputDevice__L533_539 = function()
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    return Module.GVoice:GetDeviceCount(1) > 0
  else
    return false
  end
end

-- Original source @AudioSettingLogicHD.lua, lines 545-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:AudioOutputDevice][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_AudioOutputDevice = function()
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    return 0 < Module.GVoice:GetDeviceCount(0)
  else
    return false
  end
end

return SettingRegLogicHD
