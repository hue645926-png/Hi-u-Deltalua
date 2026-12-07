-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD
-- Debug sources: @DisplaySettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplaySettingLogicHD = {}

-- Original source @DisplaySettingLogicHD.lua, lines 16-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register].<upvalue:_RegHUDDisplayBatch>.<upvalue:_HUDDisplayApplyFunc>.<upvalue:_ApplyHUDDisplaySettingSwitchers>
DisplaySettingLogicHD.Register = function(panelConfigName, bEnable)
  local hud = ABaseHUD.GetHUD(GetGameInstance(), 0)
  if hud and hud.UpdatePanelSwitcherHD then
    hud:UpdatePanelSwitcherHD(true)
  end
end

-- Original source @DisplaySettingLogicHD.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register].<upvalue:_RegHUDDisplayBatch>.<upvalue:_HUDDisplayGetter>
DisplaySettingLogicHD.Register__L23_29 = function(settingObj, key)
  local bSwitcherOn = settingObj.OptionalHUDPanelSwitchers:Get(key)
  if bSwitcherOn ~= nil then
    return bSwitcherOn
  end
  return false
end

-- Original source @DisplaySettingLogicHD.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register].<upvalue:_RegHUDDisplayBatch>.<upvalue:_HUDDisplaySetter>
DisplaySettingLogicHD.Register__L31_33 = function(settingObj, key, value, panelConfigName)
  settingObj.OptionalHUDPanelSwitchers:Add(key, value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register].<upvalue:_RegHUDDisplayBatch>.<upvalue:_HUDDisplayApplyFunc>
DisplaySettingLogicHD.Register__L35_37 = function(settingObj, key, value, panelConfigName)
  _ApplyHUDDisplaySettingSwitchers(panelConfigName, value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 39-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register].<upvalue:_RegHUDDisplayBatch>
DisplaySettingLogicHD.Register__L39_51 = function(id, key, panelConfigName)
  local settingObj = _displaySetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _HUDDisplayGetter, _HUDDisplaySetter, _HUDDisplayApplyFunc, {panelConfigName})
end

-- Original source @DisplaySettingLogicHD.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register].<upvalue:HurtCloseLootPanelMobileFunc>
DisplaySettingLogicHD.Register__L53_55 = function(settingMobileObj, value)
  SolSettingLogic.ProcessCloseLootPanel(value)
end

-- Original source @DisplaySettingLogicHD.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:ApplySettingData]
DisplaySettingLogicHD.ApplySettingData = function()
end

-- Original source @DisplaySettingLogicHD.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register].<upvalue:CustomLayoutPresetApplyFunc>
DisplaySettingLogicHD.Register__L62_68 = function(settingObj, key, value)
  local AdaptProvider = UGPUIScreenAdaptProvider.Get()
  value = setdefault(value, 0)
  if AdaptProvider ~= nil then
    AdaptProvider:SetUserOverrideType(value)
  end
end

-- Original source @DisplaySettingLogicHD.lua, lines 70-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.DisplaySettingLogicHD][string:Register]
DisplaySettingLogicHD.Register__L70_157 = function()
  SettingRegLogicHD.BeginRegSection(_displaySetting)
  _RegHUDDisplayBatch("Display_PerformanceStatus", "HDPerformance", "HDPerformance")
  SettingRegLogicHD.RegPassThroughMapping("bShowNickName", "bShowNickName")
  SettingRegLogicHD.RegMobileMapping("bShowNickName", _displaySettingMobile, function(settingMobileObj, value)
    settingMobileObj.bShowNickName = value
  end, nil)
  SettingRegLogicHD.RegPassThroughMappingWithFunc("CustomLayoutPreset", "CustomLayoutPreset", CustomLayoutPresetApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bEnablePickupDetailHUD", "bEnablePickupDetailHUD")
  SettingRegLogicHD.RegPassThroughMapping("SOLMarkingRouletteStyle", "SOLMarkingRouletteStyle")
  SettingRegLogicHD.RegPassThroughMapping("bMapAutoRotateSol", "bMapAutoRotateSol")
  SettingRegLogicHD.RegMobileMapping("bMapAutoRotateSol", _displaySettingMobile, function(settingMobileObj, value)
    SolSettingLogic.ProcessMapAutoRotateSol(value)
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("bMapAutoRotateMp", "bMapAutoRotateMp")
  SettingRegLogicHD.RegMobileMapping("bMapAutoRotateMp", _displaySettingMobile, function(settingMobileObj, value)
    SolSettingLogic.ProcessMapAutoRotateMp(value)
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("InfantryVision", "InfantryVision")
  SettingRegLogicHD.RegMobileMapping("InfantryVision", _displaySettingMobile, function(settingMobileObj, value)
    SolSettingLogic.ProcessInfantryVision(value)
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("VehicleVision", "VehicleVision")
  SettingRegLogicHD.RegMobileMapping("VehicleVision", _displaySettingMobile, function(settingMobileObj, value)
    SolSettingLogic.ProcessVehicleVision(value)
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("AirPlaneVision", "AirPlaneVision")
  SettingRegLogicHD.RegMobileMapping("AirPlaneVision", _displaySettingMobile, function(settingMobileObj, value)
    SolSettingLogic.ProcessAirPlaneVision(value)
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("MpMapScale", "MpMapScale")
  SettingRegLogicHD.RegMobileMapping("MpMapScale", _displaySettingMobile, function(settingMobileObj, value)
    SolSettingLogic.ProcessMpMapScale(value)
  end, nil)
  SettingRegLogicHD.RegPassThroughMapping("ReverseMapAndScore", "ReverseMapAndScore")
  SettingRegLogicHD.RegPassThroughMapping("bSprintCloseLootPanel", "bSprintCloseLootPanel")
  SettingRegLogicHD.RegPassThroughMapping("bHurtCloseLootPanel", "bHurtCloseLootPanel")
  SettingRegLogicHD.RegMobileMapping("bHurtCloseLootPanel", nil, HurtCloseLootPanelMobileFunc, nil)
  SettingRegLogicHD.EndRegSection()
end

return DisplaySettingLogicHD
