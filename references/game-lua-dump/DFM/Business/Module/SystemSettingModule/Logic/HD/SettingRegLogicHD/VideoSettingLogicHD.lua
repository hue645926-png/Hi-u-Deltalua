-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @VideoSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @VideoSettingLogicHD.lua, lines 2121-2123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:Resolution][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_Resolution = function(value)
  return value ~= 1
end

-- Original source @VideoSettingLogicHD.lua, lines 2129-2131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:RefreshRate][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_RefreshRate = function(value)
  return value == EWindowMode.Fullscreen
end

-- Original source @VideoSettingLogicHD.lua, lines 2159-2161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:RenderScale][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_RenderScale = function(value)
  return value == DFHD_SUPERRES_VALUE.None
end

-- Original source @VideoSettingLogicHD.lua, lines 2169-2171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:ReflectionQuality][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_ReflectionQuality = function(value)
  return value ~= 0
end

-- Original source @VideoSettingLogicHD.lua, lines 2185-2187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:ShadowMapResolution][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_ShadowMapResolution = function(value)
  return value ~= 2
end

-- Original source @VideoSettingLogicHD.lua, lines 2201-2203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:RayTracingEnabled][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_RayTracingEnabled = function()
  return IsRayTracingSupported()
end

-- Original source @VideoSettingLogicHD.lua, lines 2225-2227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:RayTracingReflections][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_RayTracingReflections = function(value)
  return value and IsRayTracingSupported() and UAdvancedVideoSetting:IsRayTracingRealEnabled()
end

-- Original source @VideoSettingLogicHD.lua, lines 2275-2277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:MaxFPSBackground][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_MaxFPSBackground = function(value)
  return value == false
end

-- Original source @VideoSettingLogicHD.lua, lines 2300-2302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:MaxFPSBackground][number:2][number:2]
SettingRegLogicHD.RegPrerequisite_MaxFPSBackground__L2300_2302 = function()
  return not VideoSettingLogicHD.AnyFrameGenerationEnabled()
end

-- Original source @VideoSettingLogicHD.lua, lines 2310-2312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:ArtStyle][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_ArtStyle = function(value)
  return false
end

-- Original source @VideoSettingLogicHD.lua, lines 2318-2320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:LowMemoryMode][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_LowMemoryMode = function(value)
  return VideoSettingLogicHD.IsLowMemoryModeSupported()
end

-- Original source @VideoSettingLogicHD.lua, lines 2326-2328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:bScopeUseRT][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_bScopeUseRT = function(value)
  return VideoSettingLogicHD.ScopeUseRTSupported()
end

return SettingRegLogicHD
