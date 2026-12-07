-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD
-- Debug sources: @DisplaySettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingRegLogicHD = {}

-- Original source @DisplaySettingLogicHD.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bShowNickName][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bShowNickName_mobileFunc = function(settingMobileObj, value)
  settingMobileObj.bShowNickName = value
end

-- Original source @DisplaySettingLogicHD.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bMapAutoRotateSol][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bMapAutoRotateSol_mobileFunc = function(settingMobileObj, value)
  SolSettingLogic.ProcessMapAutoRotateSol(value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:bMapAutoRotateMp][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_bMapAutoRotateMp_mobileFunc = function(settingMobileObj, value)
  SolSettingLogic.ProcessMapAutoRotateMp(value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:InfantryVision][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_InfantryVision_mobileFunc = function(settingMobileObj, value)
  SolSettingLogic.ProcessInfantryVision(value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:VehicleVision][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_VehicleVision_mobileFunc = function(settingMobileObj, value)
  SolSettingLogic.ProcessVehicleVision(value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:AirPlaneVision][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_AirPlaneVision_mobileFunc = function(settingMobileObj, value)
  SolSettingLogic.ProcessAirPlaneVision(value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.SettingRegLogicHD][string:GetMobileMapping].<upvalue:_staticMobileMapping>[string:MpMapScale][string:mobileFunc]
SettingRegLogicHD.GetMobileMapping_MpMapScale_mobileFunc = function(settingMobileObj, value)
  SolSettingLogic.ProcessMpMapScale(value)
end

return SettingRegLogicHD
