-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @VideoEnhancementSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1014-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:SuperResolutionQualityDLSS][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_SuperResolutionQualityDLSS = function(value)
  return value == DFHD_SUPERRES_VALUE.DLSS
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1022-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:SuperResolutionQualityTSR][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_SuperResolutionQualityTSR = function(value)
  return value == DFHD_SUPERRES_VALUE.TSR
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1030-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:SuperResolutionQualityFSR2][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_SuperResolutionQualityFSR2 = function(value)
  return value == DFHD_SUPERRES_VALUE.FSR2
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1038-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:SuperResolutionQualityFSR3][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_SuperResolutionQualityFSR3 = function(value)
  return value == DFHD_SUPERRES_VALUE.FSR3
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1046-1048.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:SuperResolutionQualityXESS][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_SuperResolutionQualityXESS = function(value)
  return value == DFHD_SUPERRES_VALUE.XESS
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1054-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:FSR3FrameGeneration][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_FSR3FrameGeneration = function(value)
  return VideoSettingLogicHD.IsFSR3FrameGenerationSupported()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1069-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:DLSSFrameGeneration][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_DLSSFrameGeneration = function(value)
  return IsDLSSFrameGenerationSupported()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1110-1112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:NVIDIAReflexMode][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_NVIDIAReflexMode = function(value)
  return IsReflexSupported() and not value
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1119-1121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:XELL][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_XELL = function(value)
  return not value
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1127-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:XESSFrameGeneration][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_XESSFrameGeneration = function()
  return VideoSettingLogicHD._IsXESSFGAdjustable()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1135-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:XELL][number:2][number:2]
SettingRegLogicHD.RegPrerequisite_XELL__L1135_1137 = function()
  return VideoSettingLogicHD._IsXELLAdjustable()
end

return SettingRegLogicHD
