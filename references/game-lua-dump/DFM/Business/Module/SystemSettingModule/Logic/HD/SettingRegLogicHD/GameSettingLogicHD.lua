-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @GameSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @GameSettingLogicHD.lua, lines 448-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:TryCallBirdgeSetterByID].<upvalue:_staticSetMapping>[string:bUseCustomCrossHair][string:setter]
SettingRegLogicHD.TryCallBirdgeSetterByID_bUseCustomCrossHair_setter = function(settingObj, key, value)
  settingObj[key] = value == 1 or value == true
end

-- Original source @GameSettingLogicHD.lua, lines 465-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bUseCustomCrossHair][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bUseCustomCrossHair_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bUseCustomCrossHair = value == 1 or value == true
end

-- Original source @GameSettingLogicHD.lua, lines 475-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bHideCustomCrossHairWhenRunning][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bHideCustomCrossHairWhenRunning_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bHideCustomCrossHairWhenRunning = value
end

-- Original source @GameSettingLogicHD.lua, lines 488-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairStyle][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairStyle_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairStyle = value
end

-- Original source @GameSettingLogicHD.lua, lines 501-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bShowCustomCrossHairMoveDelta][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bShowCustomCrossHairMoveDelta_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bShowCustomCrossHairMoveDelta = value
end

-- Original source @GameSettingLogicHD.lua, lines 521-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:MoveDeltaCustomCrossHairFactor][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_MoveDeltaCustomCrossHairFactor_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.MoveDeltaCustomCrossHairFactor = value
end

-- Original source @GameSettingLogicHD.lua, lines 548-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bShowCustomCrossHairFireDelta][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bShowCustomCrossHairFireDelta_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bShowCustomCrossHairFireDelta = value
end

-- Original source @GameSettingLogicHD.lua, lines 553-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:bShowCustomCrossHairFireDelta][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_bShowCustomCrossHairFireDelta = function(value)
  return value == ECrosshairStyle.Dynamic
end

-- Original source @GameSettingLogicHD.lua, lines 568-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:FireDeltaCustomCrossHairFactor][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_FireDeltaCustomCrossHairFactor_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.FireDeltaCustomCrossHairFactor = value
end

-- Original source @GameSettingLogicHD.lua, lines 595-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bAffectedByWeapon][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bAffectedByWeapon_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bAffectedByWeapon = value
end

-- Original source @GameSettingLogicHD.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairCategory][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairCategory_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairCategory = value
end

-- Original source @GameSettingLogicHD.lua, lines 630-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairColor][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairColor_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairColor = value
end

-- Original source @GameSettingLogicHD.lua, lines 643-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairOuterLength][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairOuterLength_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairOuterLength = value
end

-- Original source @GameSettingLogicHD.lua, lines 656-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairOuterThickness][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairOuterThickness_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairOuterThickness = value
end

-- Original source @GameSettingLogicHD.lua, lines 669-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairOuterSpacing][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairOuterSpacing_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairOuterSpacing = value
end

-- Original source @GameSettingLogicHD.lua, lines 682-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairOuterOpacity][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairOuterOpacity_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairOuterOpacity = value
end

-- Original source @GameSettingLogicHD.lua, lines 695-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bCustomCrossHairOutline][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bCustomCrossHairOutline_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bCustomCrossHairOutline = value
end

-- Original source @GameSettingLogicHD.lua, lines 708-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairOutlineThickness][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairOutlineThickness_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairOutlineThickness = value
end

-- Original source @GameSettingLogicHD.lua, lines 728-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bCustomCrossHairCenterPoint][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bCustomCrossHairCenterPoint_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bCustomCrossHairCenterPoint = value
end

-- Original source @GameSettingLogicHD.lua, lines 741-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairCenterPointOpacity][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairCenterPointOpacity_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairCenterPointOpacity = value
end

-- Original source @GameSettingLogicHD.lua, lines 746-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:RegPrerequisite].<upvalue:_staticPrerequisites>[string:CustomCrossHairCenterPointOpacity][number:1][number:2]
SettingRegLogicHD.RegPrerequisite_CustomCrossHairCenterPointOpacity = function(value)
  return value
end

-- Original source @GameSettingLogicHD.lua, lines 761-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:CustomCrossHairCenterPointThickness][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_CustomCrossHairCenterPointThickness_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.CustomCrossHairCenterPointThickness = value
end

-- Original source @GameSettingLogicHD.lua, lines 781-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bUseCustomCrossHairForAbilityItem][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bUseCustomCrossHairForAbilityItem_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bUseCustomCrossHairForAbilityItem = value
end

return SettingRegLogicHD
