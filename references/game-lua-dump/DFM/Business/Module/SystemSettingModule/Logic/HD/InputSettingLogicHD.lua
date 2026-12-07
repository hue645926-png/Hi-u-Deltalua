-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD
-- Debug sources: @InputSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputSettingLogicHD = {}

-- Original source @InputSettingLogicHD.lua, lines 58-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetZoomDataRow].<upvalue:_GetZoomDataTable>
InputSettingLogicHD.GetZoomDataRow = function(index)
  if index == 0 then
    if not _zoomDataTable then
      _zoomDataTable = Facade.TableManager:GetTable(_zoomDataTablePath)
    end
    return _zoomDataTable
  elseif index == 1 then
    if not _vehicleZoomDataTable then
      _vehicleZoomDataTable = Facade.TableManager:GetTable(_vehicleZoomDataTablePath)
    end
    return _vehicleZoomDataTable
  elseif index == 2 then
    if not _vehicleZoomDataTable2 then
      _vehicleZoomDataTable2 = Facade.TableManager:GetTable(_vehicleZoomDataTablePath2)
    end
    return _vehicleZoomDataTable2
  elseif index == 3 then
    if not _vehicleZoomDataTable3 then
      _vehicleZoomDataTable3 = Facade.TableManager:GetTable(_vehicleZoomDataTablePath3)
    end
    return _vehicleZoomDataTable3
  elseif index == 4 then
    if not _vehicleZoomDataTable4 then
      _vehicleZoomDataTable4 = Facade.TableManager:GetTable(_vehicleZoomDataTablePath4)
    end
    return _vehicleZoomDataTable4
  end
end

-- Original source @InputSettingLogicHD.lua, lines 91-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetSortedZoomData_Gamepad].<upvalue:_GetGamepadZoomDataTable>
InputSettingLogicHD.GetSortedZoomData_Gamepad = function(index)
  if index == 0 then
    if not _gamepadZoomDataTable then
      _gamepadZoomDataTable = Facade.TableManager:GetTable(_gamepadZoomDataTablePath)
    end
    return _zoomDataTable
  elseif index == 1 then
    if not _gamepadVehicleZoomDataTable then
      _gamepadVehicleZoomDataTable = Facade.TableManager:GetTable(_gamepadVehicleZoomDataTablePath)
    end
    return _gamepadVehicleZoomDataTable
  elseif index == 2 then
    if not _gamepadVehicleZoomDataTable2 then
      _gamepadVehicleZoomDataTable2 = Facade.TableManager:GetTable(_gamepadVehicleZoomDataTablePath2)
    end
    return _gamepadVehicleZoomDataTable2
  elseif index == 3 then
    if not _gamepadVehicleZoomDataTable3 then
      _gamepadVehicleZoomDataTable3 = Facade.TableManager:GetTable(_gamepadVehicleZoomDataTablePath3)
    end
    return _gamepadVehicleZoomDataTable3
  elseif index == 4 then
    if not _gamepadVehicleZoomDataTable4 then
      _gamepadVehicleZoomDataTable4 = Facade.TableManager:GetTable(_gamepadVehicleZoomDataTablePath4)
    end
    return _gamepadVehicleZoomDataTable4
  end
end

-- Original source @InputSettingLogicHD.lua, lines 124-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetZoomDataRow]
InputSettingLogicHD.GetZoomDataRow__L124_129 = function(id, index)
  local dataTable = _GetZoomDataTable(index)
  local foundData = dataTable[id]
  assert(foundData, "Can not find setting data: " .. id)
  return foundData
end

-- Original source @InputSettingLogicHD.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_RegSceneFOVCalcOpenCameraFOVBatch>.<upvalue:_SceneFOVCalcOpenCameraFOVMobileFunc>
InputSettingLogicHD.Register = function(settingMobileObj, value)
  settingMobileObj.bSceneFOVCalcOpenCameraFOV = value
end

-- Original source @InputSettingLogicHD.lua, lines 157-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_RegSceneFOVCalcOpenCameraFOVBatch>
InputSettingLogicHD.Register__L157_164 = function(id, key)
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegMobileMapping(id, UClientBaseSetting.Get(GetGameInstance()), _SceneFOVCalcOpenCameraFOVMobileFunc)
end

-- Original source @InputSettingLogicHD.lua, lines 166-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_SideAimingControlModeSetter>
InputSettingLogicHD.Register__L166_171 = function(settingObj, key, value)
  settingObj:SetSideAimingControlMode(value)
  local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  DFHDKeySettingMgr:PreprocRows()
  DFHDKeySettingMgr:ApplyFunctionMode(DFHDKeySettingMgr.CurKMSettingRows, "SideAimingControlModeSetter")
end

-- Original source @InputSettingLogicHD.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadTriggerThresholdGetter>
InputSettingLogicHD.Register__L174_176 = function(settingObj, key)
  return settingObj[key] * 100
end

-- Original source @InputSettingLogicHD.lua, lines 177-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadTriggerThresholdSetter>
InputSettingLogicHD.Register__L177_192 = function(settingObj, key, value)
  value = value / 100
  settingObj[key] = value
  local hardcodeMinThreshold = 0.02
  if value < hardcodeMinThreshold then
    value = hardcodeMinThreshold
  end
  if key == "GamepadTriggerThresholdLeft" then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Input.Gamepad.TriggerThreshold.Left " .. value)
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Input.Gamepad.TriggerThreshold.Right " .. value)
  end
end

-- Original source @InputSettingLogicHD.lua, lines 193-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadTriggerThresholdApplyFunc>
InputSettingLogicHD.Register__L193_194 = function(settingObj, key, value)
end

-- Original source @InputSettingLogicHD.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDHorizontalValueGetter>
InputSettingLogicHD.Register__L198_200 = function(settingObj, key)
  return settingObj[key].HorizontalExtraSensitivity
end

-- Original source @InputSettingLogicHD.lua, lines 201-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDHorizontalValueSetter>
InputSettingLogicHD.Register__L201_203 = function(settingObj, key, value)
  settingObj[key].HorizontalExtraSensitivity = value
end

-- Original source @InputSettingLogicHD.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDVerticalValueGetter>
InputSettingLogicHD.Register__L207_209 = function(settingObj, key)
  return settingObj[key].VerticalExtraSensitivity
end

-- Original source @InputSettingLogicHD.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDVerticalValueSetter>
InputSettingLogicHD.Register__L210_212 = function(settingObj, key, value)
  settingObj[key].VerticalExtraSensitivity = value
end

-- Original source @InputSettingLogicHD.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDStartupTimeGetter>
InputSettingLogicHD.Register__L217_219 = function(settingObj, key)
  return settingObj[key].StarupTime
end

-- Original source @InputSettingLogicHD.lua, lines 220-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDStartupTimeSetter>
InputSettingLogicHD.Register__L220_222 = function(settingObj, key, value)
  settingObj[key].StarupTime = value
end

-- Original source @InputSettingLogicHD.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDDelayTimeGetter>
InputSettingLogicHD.Register__L227_229 = function(settingObj, key)
  return settingObj[key].DelayTime
end

-- Original source @InputSettingLogicHD.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ExtraSensitivityDataHDDelayTimeSetter>
InputSettingLogicHD.Register__L230_232 = function(settingObj, key, value)
  settingObj[key].DelayTime = value
end

-- Original source @InputSettingLogicHD.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ADSCustomGetter>
InputSettingLogicHD.Register__L236_238 = function(settingObj, key)
  return settingObj[key].bEnableGamepadADSCustom
end

-- Original source @InputSettingLogicHD.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ADSCustomSetter>
InputSettingLogicHD.Register__L239_241 = function(settingObj, key, value)
  settingObj[key].bEnableGamepadADSCustom = value
end

-- Original source @InputSettingLogicHD.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadThumbRestrictDataHDDeadZoneGetter>
InputSettingLogicHD.Register__L246_248 = function(settingObj, key)
  return settingObj[key].DeadZone
end

-- Original source @InputSettingLogicHD.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadThumbRestrictDataHDDeadZoneSetter>
InputSettingLogicHD.Register__L249_251 = function(settingObj, key, value)
  settingObj[key].DeadZone = value
end

-- Original source @InputSettingLogicHD.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadThumbRestrictDataHDMaximumThresholdGetter>
InputSettingLogicHD.Register__L256_258 = function(settingObj, key)
  return settingObj[key].MaximumThreshold
end

-- Original source @InputSettingLogicHD.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadThumbRestrictDataHDMaximumThresholdSetter>
InputSettingLogicHD.Register__L259_261 = function(settingObj, key, value)
  settingObj[key].MaximumThreshold = value
end

-- Original source @InputSettingLogicHD.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadThumbRestrictDataHDAxisZoneAssistGetter>
InputSettingLogicHD.Register__L266_268 = function(settingObj, key)
  return settingObj[key].AxisZoneAssist
end

-- Original source @InputSettingLogicHD.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadThumbRestrictDataHDAxisZoneAssistSetter>
InputSettingLogicHD.Register__L269_271 = function(settingObj, key, value)
  settingObj[key].AxisZoneAssist = value
end

-- Original source @InputSettingLogicHD.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HorizontalSensitivityFPPGetter>
InputSettingLogicHD.Register__L278_280 = function(settingObj, key)
  return settingObj[key].HorizontalSensitivityFPP
end

-- Original source @InputSettingLogicHD.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HorizontalSensitivityFPPSetter>
InputSettingLogicHD.Register__L281_283 = function(settingObj, key, value)
  settingObj[key].HorizontalSensitivityFPP = value
end

-- Original source @InputSettingLogicHD.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_VerticalSensitivityFPPGetter>
InputSettingLogicHD.Register__L288_290 = function(settingObj, key)
  return settingObj[key].VerticalSensitivityFPP
end

-- Original source @InputSettingLogicHD.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_VerticalSensitivityFPPSetter>
InputSettingLogicHD.Register__L291_293 = function(settingObj, key, value)
  settingObj[key].VerticalSensitivityFPP = value
end

-- Original source @InputSettingLogicHD.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HorizontalSensitivityTPPGetter>
InputSettingLogicHD.Register__L298_300 = function(settingObj, key)
  return settingObj[key].HorizontalSensitivityTPP
end

-- Original source @InputSettingLogicHD.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HorizontalSensitivityTPPSetter>
InputSettingLogicHD.Register__L301_303 = function(settingObj, key, value)
  settingObj[key].HorizontalSensitivityTPP = value
end

-- Original source @InputSettingLogicHD.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_VerticalSensitivityTPPGetter>
InputSettingLogicHD.Register__L308_310 = function(settingObj, key)
  return settingObj[key].VerticalSensitivityTPP
end

-- Original source @InputSettingLogicHD.lua, lines 311-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_VerticalSensitivityTPPSetter>
InputSettingLogicHD.Register__L311_313 = function(settingObj, key, value)
  settingObj[key].VerticalSensitivityTPP = value
end

-- Original source @InputSettingLogicHD.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_DriverWeaponSensitivityFPPGetter>
InputSettingLogicHD.Register__L318_320 = function(settingObj, key)
  return settingObj[key].SensitivityFPP
end

-- Original source @InputSettingLogicHD.lua, lines 322-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_DriverWeaponSensitivityFPPSetter>
InputSettingLogicHD.Register__L322_324 = function(settingObj, key, value)
  settingObj[key].SensitivityFPP = value
end

-- Original source @InputSettingLogicHD.lua, lines 330-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_DriverWeaponSensitivityTPPGetter>
InputSettingLogicHD.Register__L330_332 = function(settingObj, key)
  return settingObj[key].SensitivityTPP
end

-- Original source @InputSettingLogicHD.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_DriverWeaponSensitivityTPPSetter>
InputSettingLogicHD.Register__L334_336 = function(settingObj, key, value)
  settingObj[key].SensitivityTPP = value
end

-- Original source @InputSettingLogicHD.lua, lines 365-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HelicopterDriverWeaponAxisSensitivityGetter>
InputSettingLogicHD.Register__L365_367 = function(settingObj, key)
  return settingObj.HelicopterDriverWeaponAxisSensitivity[key]
end

-- Original source @InputSettingLogicHD.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HelicopterDriverWeaponAxisSensitivitySetter>
InputSettingLogicHD.Register__L369_371 = function(settingObj, key, value)
  settingObj.HelicopterDriverWeaponAxisSensitivity[key] = value
end

-- Original source @InputSettingLogicHD.lua, lines 373-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HelicopterDriverWeaponAxisSensitivityGamepadGetter>
InputSettingLogicHD.Register__L373_375 = function(settingObj, key)
  return settingObj.HelicopterDriverWeaponAxisSensitivityGamepad[key]
end

-- Original source @InputSettingLogicHD.lua, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_HelicopterDriverWeaponAxisSensitivityGamepadSetter>
InputSettingLogicHD.Register__L377_379 = function(settingObj, key, value)
  settingObj.HelicopterDriverWeaponAxisSensitivityGamepad[key] = value
end

-- Original source @InputSettingLogicHD.lua, lines 403-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_SensitivityMode_DriverGetter>
InputSettingLogicHD.Register__L403_405 = function(settingObj, key)
  return settingObj[key].SensitivityMode
end

-- Original source @InputSettingLogicHD.lua, lines 407-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_SensitivityMode_DriverSetter>
InputSettingLogicHD.Register__L407_409 = function(settingObj, key, value)
  settingObj[key].SensitivityMode = value
end

-- Original source @InputSettingLogicHD.lua, lines 436-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_MDV_DriverGetter>
InputSettingLogicHD.Register__L436_438 = function(settingObj, key)
  return settingObj[key].MDV
end

-- Original source @InputSettingLogicHD.lua, lines 440-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_MDV_DriverSetter>
InputSettingLogicHD.Register__L440_442 = function(settingObj, key, value)
  settingObj[key].MDV = value
end

-- Original source @InputSettingLogicHD.lua, lines 469-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_BaseADSSensitivity_DriverGetter>
InputSettingLogicHD.Register__L469_471 = function(settingObj, key)
  return settingObj[key].BaseADSSensitivity
end

-- Original source @InputSettingLogicHD.lua, lines 473-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_BaseADSSensitivity_DriverSetter>
InputSettingLogicHD.Register__L473_475 = function(settingObj, key, value)
  settingObj[key].BaseADSSensitivity = value
end

-- Original source @InputSettingLogicHD.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ActionLogicGamepadGetter>
InputSettingLogicHD.Register__L502_504 = function(settingObj, key)
  return settingObj[key]
end

-- Original source @InputSettingLogicHD.lua, lines 505-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ActionLogicGamepadSetter>
InputSettingLogicHD.Register__L505_507 = function(settingObj, key, value)
  settingObj[key] = value
end

-- Original source @InputSettingLogicHD.lua, lines 508-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ActionLogicGamepadSetterApplyFunc>
InputSettingLogicHD.Register__L508_510 = function(settingObj, key, value)
  DFMGameplayInputManager:OnSetGamePadKeyActionLogicByName(key, value)
end

-- Original source @InputSettingLogicHD.lua, lines 518-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_AutoSprintTypeGamepadSetterApplyFunc>
InputSettingLogicHD.Register__L518_520 = function(settingObj, key, value)
  DFMGameplayInputManager:OnSetGamePadAutoSprintType(value)
end

-- Original source @InputSettingLogicHD.lua, lines 528-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_SideAimTypeGamepadSetterApplyFunc>
InputSettingLogicHD.Register__L528_530 = function(settingObj, key, value)
  DFMGameplayInputManager:OnSetGamePadSideAimingControlMode(value)
end

-- Original source @InputSettingLogicHD.lua, lines 539-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_ReloadInteractModeGamepadSetterApplyFunc>
InputSettingLogicHD.Register__L539_541 = function(settingObj, key, value)
  DFMGameplayInputManager:SetGamepadReloadInteractMode(value, false)
end

-- Original source @InputSettingLogicHD.lua, lines 549-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_SuperSprintsSwitchGamepadSetterApplyFunc>
InputSettingLogicHD.Register__L549_551 = function(settingObj, key, value)
  DFMGameplayInputManager:OnSetGamePadTriggerSuperSprintType(value)
end

-- Original source @InputSettingLogicHD.lua, lines 559-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_SlideDiveTriggerGamepadSetterApplyFunc>
InputSettingLogicHD.Register__L559_561 = function(settingObj, key, value)
  DFMGameplayInputManager:OnSetGamePadSlideDiveTriggerType(value)
end

-- Original source @InputSettingLogicHD.lua, lines 582-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_JetAxisSensitivityGetter>
InputSettingLogicHD.Register__L582_584 = function(settingObj, key)
  return settingObj.JetAxisSensitivity[key]
end

-- Original source @InputSettingLogicHD.lua, lines 586-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_JetAxisSensitivitySetter>
InputSettingLogicHD.Register__L586_588 = function(settingObj, key, value)
  settingObj.JetAxisSensitivity[key] = value
end

-- Original source @InputSettingLogicHD.lua, lines 590-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_JetAxisSensitivityGamepadGetter>
InputSettingLogicHD.Register__L590_592 = function(settingObj, key)
  return settingObj.JetAxisSensitivityGamepad[key]
end

-- Original source @InputSettingLogicHD.lua, lines 594-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_JetAxisSensitivityGamepadSetter>
InputSettingLogicHD.Register__L594_596 = function(settingObj, key, value)
  settingObj.JetAxisSensitivityGamepad[key] = value
end

-- Original source @InputSettingLogicHD.lua, lines 624-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_AnalogCursorDeadZoneApplyFunc>
InputSettingLogicHD.Register__L624_630 = function(settingObj, key, value)
  value = value / 100
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUINav.AnalogCursorDeadZone " .. tostring(value))
end

-- Original source @InputSettingLogicHD.lua, lines 632-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_AnalogCursorSpeedApplyFunc>
InputSettingLogicHD.Register__L632_638 = function(settingObj, key, value)
  value = value * 300
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUINav.AnalogCursorMaxSpeed " .. tostring(value))
end

-- Original source @InputSettingLogicHD.lua, lines 640-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register].<upvalue:_GamepadRumbleApplyFunc>
InputSettingLogicHD.Register__L640_651 = function(settingObj, key, value)
  local UHapticFeedbackSubsystem = import("HapticFeedbackSubsystem")
  local HapticFeedbackSubsystem = UHapticFeedbackSubsystem.Get(GetGameInstance())
  if HapticFeedbackSubsystem == nil then
    return
  end
  if value then
    HapticFeedbackSubsystem:EnableHapticFeedback()
  else
    HapticFeedbackSubsystem:DisableHapticFeedback()
  end
end

-- Original source @InputSettingLogicHD.lua, lines 653-1547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:Register]
InputSettingLogicHD.Register__L653_1547 = function()
  SettingRegLogicHD.BeginRegSection(_sensitivitySetting)
  SettingRegLogicHD.RegPassThroughMapping("Sensitivity", "BaseSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("ADS_Sensitivty_Ratio", "BaseADSSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("MDV", "MDV")
  SettingRegLogicHD.RegPassThroughMapping("MDVSwitchingMode", "MDVSwitchingMode")
  SettingRegLogicHD.RegPassThroughMapping("SideAimingControlMode", "SideAimingControlMode")
  SettingRegLogicHD.RegSetMapping("SideAimingControlMode", _sensitivitySetting, "SideAimingControlMode", _SideAimingControlModeSetter)
  SettingRegLogicHD.RegPassThroughMapping("VerticalSensitivity", "VerticalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("HorizontalSensitivity", "HorizontalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimHorizontalSensitivity", "AimHorizontalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimVerticalSensitivity", "AimVerticalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("SensitivityMode", "SensitivityMode")
  SettingRegLogicHD.RegPassThroughMapping("bAllVerticalMMReversed", "bAllVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("bInfantryVerticalMMReversed", "bInfantryVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("bVehicleVerticalMMReversed", "bVehicleVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("bHelicopterVerticalMMReversed", "bHelicopterVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("bGunnerVerticalMMReversed", "bGunnerVerticalMMReversed")
  SettingRegLogicHD.RegPassThroughMapping("GamepadSensitivity", "BaseGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("ADS_Sensitivity_Ratio_Gamepad", "BaseGamepadADSSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("GamepadMDV", "GamepadMDV")
  SettingRegLogicHD.RegPassThroughMapping("GamepadMDVSwitchingMode", "GamepadMDVSwitchingMode")
  SettingRegLogicHD.RegPassThroughMapping("VerticalGamepadSensitivity", "VerticalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("HorizontalGamepadSensitivity", "HorizontalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimHorizontalGamepadSensitivity", "AimHorizontalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("AimVerticalGamepadSensitivity", "AimVerticalGamepadSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("GamepadSensitivityMode", "GamepadSensitivityMode")
  SettingRegLogicHD.RegPassThroughMapping("bAllVerticalMMReversedGamepad", "bAllVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("bInfantryVerticalMMReversedGamepad", "bInfantryVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("bVehicleVerticalMMReversedGamepad", "bVehicleVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("bHelicopterVerticalMMReversedGamepad", "bHelicopterVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("bGunnerVerticalMMReversedGamepad", "bGunnerVerticalMMReversedGamepad")
  SettingRegLogicHD.RegPassThroughMapping("GamepadSensitivityPresetMode", "GamepadSensitivityPresetMode")
  SettingRegLogicHD.RegPassThroughMapping("GamepadSensitivityCurveType", "GamepadSensitivityCurveType")
  SettingRegLogicHD.RegPassThroughMapping("bEnableScopeCustom", "bEnableScopeCustom")
  _RegSceneFOVCalcOpenCameraFOVBatch("bSceneFOVCalcOpenCameraFOV", "bSceneFOVCalcOpenCameraFOV")
  SettingRegLogicHD.RegEmptyMapping("MoreSensitivityGamepad")
  SettingRegLogicHD.RegJumpMapping("MoreSensitivityGamepad", function()
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDInputMoreSensitivityPanelGamepad)
  end)
  SettingRegLogicHD.RegEmptyMapping("VehicleSensitivityGamepad")
  SettingRegLogicHD.RegJumpMapping("VehicleSensitivityGamepad", function()
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDInputVehicleSensitivityPanelGamepad)
  end)
  SettingRegLogicHD.RegEmptyMapping("ReversedSensitivityGamepad")
  SettingRegLogicHD.RegJumpMapping("ReversedSensitivityGamepad", function()
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDInputReversedSensitivityPanelGamepad)
  end)
  local MMReverseIDs = {
    "bInfantryVerticalMMReversed",
    "bVehicleVerticalMMReversed",
    "bHelicopterVerticalMMReversed",
    "bGunnerVerticalMMReversed"
  }
  for _, id in ipairs(MMReverseIDs) do
    SettingRegLogicHD.RegPrerequisite(id, "bAllVerticalMMReversed", function(value)
      return not value
    end)
  end
  local GamepadMMReverseIDs = {
    "bInfantryVerticalMMReversedGamepad",
    "bVehicleVerticalMMReversedGamepad",
    "bHelicopterVerticalMMReversedGamepad",
    "bGunnerVerticalMMReversedGamepad"
  }
  for _, id in ipairs(GamepadMMReverseIDs) do
    SettingRegLogicHD.RegPrerequisite(id, "bAllVerticalMMReversedGamepad", function(value)
      return not value
    end)
  end
  SettingRegLogicHD.RegMapping("GamepadTriggerThresholdLeft", _sensitivitySetting, "GamepadTriggerThresholdLeft", _GamepadTriggerThresholdGetter, _GamepadTriggerThresholdSetter, _GamepadTriggerThresholdApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadTriggerThresholdRight", _sensitivitySetting, "GamepadTriggerThresholdRight", _GamepadTriggerThresholdGetter, _GamepadTriggerThresholdSetter, _GamepadTriggerThresholdApplyFunc)
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDHorizontalValue", _sensitivitySetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDHorizontalValueGetter, _ExtraSensitivityDataHDHorizontalValueSetter, _ExtraSensitivityDataHDHorizontalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDVerticalValue", _sensitivitySetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDVerticalValueGetter, _ExtraSensitivityDataHDVerticalValueSetter, _ExtraSensitivityDataHDVerticalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDStartTime", _sensitivitySetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDStartupTimeGetter, _ExtraSensitivityDataHDStartupTimeSetter, _ExtraSensitivityDataHDStartupTimeApplyFunc)
  SettingRegLogicHD.RegMapping("ExtraSensitivityDataHDDelayTime", _sensitivitySetting, "ExtraSensitivityDataHD", _ExtraSensitivityDataHDDelayTimeGetter, _ExtraSensitivityDataHDDelayTimeSetter, _ExtraSensitivityDataHDDelayTimeApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDHorizontalValue", _sensitivitySetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDHorizontalValueGetter, _ExtraSensitivityDataHDHorizontalValueSetter, _ExtraSensitivityDataHDHorizontalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDVerticalValue", _sensitivitySetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDVerticalValueGetter, _ExtraSensitivityDataHDVerticalValueSetter, _ExtraSensitivityDataHDVerticalValueApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDStartTime", _sensitivitySetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDStartupTimeGetter, _ExtraSensitivityDataHDStartupTimeSetter, _ExtraSensitivityDataHDStartupTimeApplyFunc)
  SettingRegLogicHD.RegMapping("ADSExtraSensitivityDataHDDelayTime", _sensitivitySetting, "ADSExtraSensitivityDataHD", _ExtraSensitivityDataHDDelayTimeGetter, _ExtraSensitivityDataHDDelayTimeSetter, _ExtraSensitivityDataHDDelayTimeApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadRightThumbDeadZone", _sensitivitySetting, "GamepadRightThumbRestrictDataHD", _GamepadThumbRestrictDataHDDeadZoneGetter, _GamepadThumbRestrictDataHDDeadZoneSetter, _GamepadThumbRestrictDataHDDeadZoneApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadRightThumbMaximumThreshold", _sensitivitySetting, "GamepadRightThumbRestrictDataHD", _GamepadThumbRestrictDataHDMaximumThresholdGetter, _GamepadThumbRestrictDataHDMaximumThresholdSetter, _GamepadThumbRestrictDataHDMaximumThresholdApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadRightThumbAxisZoneAssist", _sensitivitySetting, "GamepadRightThumbRestrictDataHD", _GamepadThumbRestrictDataHDAxisZoneAssistGetter, _GamepadThumbRestrictDataHDAxisZoneAssistSetter, _GamepadThumbRestrictDataHDAxisZoneAssistApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadLeftThumbDeadZone", _sensitivitySetting, "GamepadLeftThumbRestrictDataHD", _GamepadThumbRestrictDataHDDeadZoneGetter, _GamepadThumbRestrictDataHDDeadZoneSetter, _GamepadThumbRestrictDataHDDeadZoneApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadLeftThumbMaximumThreshold", _sensitivitySetting, "GamepadLeftThumbRestrictDataHD", _GamepadThumbRestrictDataHDMaximumThresholdGetter, _GamepadThumbRestrictDataHDMaximumThresholdSetter, _GamepadThumbRestrictDataHDMaximumThresholdApplyFunc)
  SettingRegLogicHD.RegMapping("GamepadLeftThumbAxisZoneAssist", _sensitivitySetting, "GamepadLeftThumbRestrictDataHD", _GamepadThumbRestrictDataHDAxisZoneAssistGetter, _GamepadThumbRestrictDataHDAxisZoneAssistSetter, _GamepadThumbRestrictDataHDAxisZoneAssistApplyFunc)
  SettingRegLogicHD.RegPassThroughMappingWithFunc("AnalogCursorDeadZone", "AnalogCursorDeadZone", _AnalogCursorDeadZoneApplyFunc)
  SettingRegLogicHD.RegPassThroughMappingWithFunc("AnalogCursorSpeed", "AnalogCursorSpeed", _AnalogCursorSpeedApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("GyroHorizontalSensitivity", "GyroHorizontalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("GyroVerticalSensitivity", "GyroVerticalSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("bGyroHorizontalInvert", "bGyroHorizontalInvert")
  SettingRegLogicHD.RegPassThroughMapping("bGyroVerticalInvert", "bGyroVerticalInvert")
  SettingRegLogicHD.RegPassThroughMapping("bGyroFOVSensitivityScale", "bGyroFOVSensitivityScale")
  SettingRegLogicHD.RegPassThroughMapping("GyroBaseADSSensitivity", "GyroBaseADSSensitivity")
  SettingRegLogicHD.RegPassThroughMapping("GyroMDVSwitchingMode", "GyroMDVSwitchingMode")
  SettingRegLogicHD.RegPassThroughMapping("bGyroEnableScopeCustom", "bGyroEnableScopeCustom")
  SettingRegLogicHD.RegPassThroughMapping("GyroStabilizationThreshold", "GyroStabilizationThreshold")
  SettingRegLogicHD.RegPassThroughMapping("GyroStabilizationRatio", "GyroStabilizationRatio")
  SettingRegLogicHD.BeginRegSection(_gameSetting)
  SettingRegLogicHD.RegPassThroughMappingWithFunc("bEnableGamepadRumble", "bEnableGamepadRumble", _GamepadRumbleApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bEnableLBRBtoRBRT", "bEnableLBRBtoRBRT")
  SettingRegLogicHD.RegPassThroughMapping("bEnableBreath", "bEnableBreath")
  SettingRegLogicHD.RegPassThroughMapping("bAimAssistorGamepad", "bAimAssistorGamepad")
  SettingRegLogicHD.RegPassThroughMapping("bScopeOpenAutoPeek_Gamepad", "bScopeOpenAutoPeek_Gamepad")
  SettingRegLogicHD.RegPassThroughMapping("bCanMouseTurnMelee_GamePad", "bCanMouseTurnMelee_GamePad")
  SettingRegLogicHD.RegPassThroughMapping("bSwitchWeaponsIncludingBattlefieldProps_GamePad", "bSwitchWeaponsIncludingBattlefieldProps_GamePad")
  SettingRegLogicHD.RegPassThroughMapping("PeekOpenMode_Gamepad", "PeekOpenMode_Gamepad")
  SettingRegLogicHD.RegPassThroughMapping("bEnablePS5AdaptiveTrigger", "bEnablePS5AdaptiveTrigger")
  SettingRegLogicHD.RegPrerequisite("bEnablePS5AdaptiveTrigger", nil, function(value)
    local UDFMAdaptiveTriggerManager = import("DFMAdaptiveTriggerManager")
    local Manager = UDFMAdaptiveTriggerManager.Get(GetGameInstance())
    if Manager == nil then
      return false
    end
    return Manager:IsAdaptiveTriggerDeviceConnected()
  end)
  SettingRegLogicHD.RegPassThroughMapping("bConfirmSettingDiff", "bConfirmSettingDiff")
  SettingRegLogicHD.RegPassThroughMapping("GyroActivationMode", "GyroActivationMode")
  SettingRegLogicHD.RegPassThroughMapping("GyroRotationSpace", "GyroRotationSpace")
  SettingRegLogicHD.RegPassThroughMapping("GyroResetButton", "GyroResetButton")
  SettingRegLogicHD.EndRegSection()
  SettingRegLogicHD.BeginRegSection(_vehicleSetting)
  SettingRegLogicHD.RegMapping("DriverWeaponSensitivityFPP", _vehicleSetting, "DriverWeaponSensitivity", _DriverWeaponSensitivityFPPGetter, _DriverWeaponSensitivityFPPSetter, _DriverWeaponSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("DriverWeaponSensitivityTPP", _vehicleSetting, "DriverWeaponSensitivity", _DriverWeaponSensitivityTPPGetter, _DriverWeaponSensitivityTPPSetter, _DriverWeaponSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("PassengerWeaponSensitivityTPP", _vehicleSetting, "PassengerWeaponSensitivity", _PassengerWeaponSensitivityTPPGetter, _PassengerWeaponSensitivityTPPSetter, _PassengerWeaponSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("PassengerWeaponSensitivityFPP", _vehicleSetting, "PassengerWeaponSensitivity", _PassengerWeaponSensitivityFPPGetter, _PassengerWeaponSensitivityFPPSetter, _PassengerWeaponSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("SensitivityMode_Driver", _vehicleSetting, "DriverWeaponSensitivity", _SensitivityMode_DriverGetter, _SensitivityMode_DriverSetter, _SensitivityMode_DriverApplyFunc)
  SettingRegLogicHD.RegMapping("SensitivityMode_HelicopterDriver", _vehicleSetting, "HelicopterDriverWeaponSensitivity", _SensitivityMode_HelicopterDriverGetter, _SensitivityMode_HelicopterDriverSetter, _SensitivityMode_HelicopterDriverApplyFunc)
  SettingRegLogicHD.RegMapping("SensitivityMode_Passenger", _vehicleSetting, "PassengerWeaponSensitivity", _SensitivityMode_PassengerGetter, _SensitivityMode_PassengerSetter, _SensitivityMode_PassengerApplyFunc)
  SettingRegLogicHD.RegMapping("MDV_Driver", _vehicleSetting, "DriverWeaponSensitivity", _MDV_DriverGetter, _MDV_DriverSetter, _MDV_DriverApplyFunc)
  SettingRegLogicHD.RegMapping("MDV_HelicopterDriver", _vehicleSetting, "HelicopterDriverWeaponSensitivity", _MDV_HelicopterDriverGetter, _MDV_HelicopterDriverSetter, _MDV_HelicopterDriverApplyFunc)
  SettingRegLogicHD.RegMapping("MDV_Passenger", _vehicleSetting, "PassengerWeaponSensitivity", _MDV_PassengerGetter, _MDV_PassengerSetter, _MDV_PassengerApplyFunc)
  SettingRegLogicHD.RegMapping("BaseADSSensitivity_Driver", _vehicleSetting, "DriverWeaponSensitivity", _BaseADSSensitivity_DriverGetter, _BaseADSSensitivity_DriverSetter, _BaseADSSensitivity_DriverApplyFunc)
  SettingRegLogicHD.RegMapping("BaseADSSensitivity_HelicopterDriver", _vehicleSetting, "HelicopterDriverWeaponSensitivity", _BaseADSSensitivity_HelicopterDriverGetter, _BaseADSSensitivity_HelicopterDriverSetter, _BaseADSSensitivity_HelicopterDriverApplyFunc)
  SettingRegLogicHD.RegMapping("BaseADSSensitivity_Passenger", _vehicleSetting, "PassengerWeaponSensitivity", _BaseADSSensitivity_PassengerGetter, _BaseADSSensitivity_PassengerSetter, _BaseADSSensitivity_PassengerApplyFunc)
  SettingRegLogicHD.RegMapping("DriverWeaponHorizontalSensitivityFPP_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _HorizontalSensitivityFPPGetter, _HorizontalSensitivityFPPSetter, _HorizontalSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("DriverWeaponVerticalSensitivityFPP_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _VerticalSensitivityFPPGetter, _VerticalSensitivityFPPSetter, _VerticalSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("DriverWeaponHorizontalSensitivityTPP_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _HorizontalSensitivityTPPGetter, _HorizontalSensitivityTPPSetter, _HorizontalSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("DriverWeaponVerticalSensitivityTPP_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _VerticalSensitivityTPPGetter, _VerticalSensitivityTPPSetter, _VerticalSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("PassengerWeaponHorizontalSensitivityFPP_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _HorizontalSensitivityFPPGetter, _HorizontalSensitivityFPPSetter, _HorizontalSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("PassengerWeaponVerticalSensitivityFPP_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _VerticalSensitivityFPPGetter, _VerticalSensitivityFPPSetter, _VerticalSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("PassengerWeaponHorizontalSensitivityTPP_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _HorizontalSensitivityTPPGetter, _HorizontalSensitivityTPPSetter, _HorizontalSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("PassengerWeaponVerticalSensitivityTPP_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _VerticalSensitivityTPPGetter, _VerticalSensitivityTPPSetter, _VerticalSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("DriverWeaponSensitivityFPP_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _DriverWeaponSensitivityFPPGetter, _DriverWeaponSensitivityFPPSetter, _DriverWeaponSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("DriverWeaponSensitivityTPP_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _DriverWeaponSensitivityTPPGetter, _DriverWeaponSensitivityTPPSetter, _DriverWeaponSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("HelicopterDriverWeaponSensitivityFPP_Gamepad", _vehicleSetting, "HelicopterDriverWeaponSensitivityGamepad", _HelicopterDriverWeaponSensitivityFPPGetter, _HelicopterDriverWeaponSensitivityFPPSetter, _HelicopterDriverWeaponSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("HelicopterDriverWeaponSensitivityTPP_Gamepad", _vehicleSetting, "HelicopterDriverWeaponSensitivityGamepad", _HelicopterDriverWeaponSensitivityTPPGetter, _HelicopterDriverWeaponSensitivityTPPSetter, _HelicopterDriverWeaponSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityTPPYaw", _vehicleSetting, "TPPYaw", _HelicopterDriverWeaponAxisSensitivityGetter, _HelicopterDriverWeaponAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityTPPRoll", _vehicleSetting, "TPPRoll", _HelicopterDriverWeaponAxisSensitivityGetter, _HelicopterDriverWeaponAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityTPPPitch", _vehicleSetting, "TPPPitch", _HelicopterDriverWeaponAxisSensitivityGetter, _HelicopterDriverWeaponAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityFPPYaw", _vehicleSetting, "FPPYaw", _HelicopterDriverWeaponAxisSensitivityGetter, _HelicopterDriverWeaponAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityFPPRoll", _vehicleSetting, "FPPRoll", _HelicopterDriverWeaponAxisSensitivityGetter, _HelicopterDriverWeaponAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityFPPPitch", _vehicleSetting, "FPPPitch", _HelicopterDriverWeaponAxisSensitivityGetter, _HelicopterDriverWeaponAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityTPPYawGamepad", _vehicleSetting, "TPPYaw", _HelicopterDriverWeaponAxisSensitivityGamepadGetter, _HelicopterDriverWeaponAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityTPPRollGamepad", _vehicleSetting, "TPPRoll", _HelicopterDriverWeaponAxisSensitivityGamepadGetter, _HelicopterDriverWeaponAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityTPPPitchGamepad", _vehicleSetting, "TPPPitch", _HelicopterDriverWeaponAxisSensitivityGamepadGetter, _HelicopterDriverWeaponAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityFPPYawGamepad", _vehicleSetting, "FPPYaw", _HelicopterDriverWeaponAxisSensitivityGamepadGetter, _HelicopterDriverWeaponAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityFPPRollGamepad", _vehicleSetting, "FPPRoll", _HelicopterDriverWeaponAxisSensitivityGamepadGetter, _HelicopterDriverWeaponAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("HelicopterSensitivityFPPPitchGamepad", _vehicleSetting, "FPPPitch", _HelicopterDriverWeaponAxisSensitivityGamepadGetter, _HelicopterDriverWeaponAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("PassengerWeaponSensitivityTPP_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _PassengerWeaponSensitivityTPPGetter, _PassengerWeaponSensitivityTPPSetter, _PassengerWeaponSensitivityTPPApplyFunc)
  SettingRegLogicHD.RegMapping("PassengerWeaponSensitivityFPP_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _PassengerWeaponSensitivityFPPGetter, _PassengerWeaponSensitivityFPPSetter, _PassengerWeaponSensitivityFPPApplyFunc)
  SettingRegLogicHD.RegMapping("SensitivityMode_Driver_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _SensitivityMode_DriverGetter, _SensitivityMode_DriverSetter, _SensitivityMode_DriverApplyFunc)
  SettingRegLogicHD.RegMapping("SensitivityMode_HelicopterDriver_Gamepad", _vehicleSetting, "HelicopterDriverWeaponSensitivityGamepad", _SensitivityMode_HelicopterDriverGetter, _SensitivityMode_HelicopterDriverSetter, _SensitivityMode_HelicopterDriverApplyFunc)
  SettingRegLogicHD.RegMapping("SensitivityMode_Passenger_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _SensitivityMode_PassengerGetter, _SensitivityMode_PassengerSetter, _SensitivityMode_PassengerApplyFunc)
  SettingRegLogicHD.RegMapping("MDV_Driver_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _MDV_DriverGetter, _MDV_DriverSetter, _MDV_DriverApplyFunc)
  SettingRegLogicHD.RegMapping("MDV_HelicopterDriver_Gamepad", _vehicleSetting, "HelicopterDriverWeaponSensitivityGamepad", _MDV_HelicopterDriverGetter, _MDV_HelicopterDriverSetter, _MDV_HelicopterDriverApplyFunc)
  SettingRegLogicHD.RegMapping("MDV_Passenger_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _MDV_PassengerGetter, _MDV_PassengerSetter, _MDV_PassengerApplyFunc)
  SettingRegLogicHD.RegMapping("BaseADSSensitivity_Driver_Gamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _BaseADSSensitivity_DriverGetter, _BaseADSSensitivity_DriverSetter, _BaseADSSensitivity_DriverApplyFunc)
  SettingRegLogicHD.RegMapping("BaseADSSensitivity_HelicopterDriver_Gamepad", _vehicleSetting, "HelicopterDriverWeaponSensitivityGamepad", _BaseADSSensitivity_HelicopterDriverGetter, _BaseADSSensitivity_HelicopterDriverSetter, _BaseADSSensitivity_HelicopterDriverApplyFunc)
  SettingRegLogicHD.RegMapping("BaseADSSensitivity_Passenger_Gamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _BaseADSSensitivity_PassengerGetter, _BaseADSSensitivity_PassengerSetter, _BaseADSSensitivity_PassengerApplyFunc)
  SettingRegLogicHD.RegMapping("bEnableHelicopterDriverADSCustomGamepad", _vehicleSetting, "HelicopterDriverWeaponSensitivityGamepad", _ADSCustomGetter, _ADSCustomSetter, _ADSCustomSetterApplyFunc)
  SettingRegLogicHD.RegMapping("bEnableDriverADSCustomGamepad", _vehicleSetting, "DriverWeaponSensitivityGamepad", _ADSCustomGetter, _ADSCustomSetter, _ADSCustomSetterApplyFunc)
  SettingRegLogicHD.RegMapping("bEnablePassengerADSCustomGamepad", _vehicleSetting, "PassengerWeaponSensitivityGamepad", _ADSCustomGetter, _ADSCustomSetter, _ADSCustomSetterApplyFunc)
  SettingRegLogicHD.RegMapping("JetSensitivityTPPYaw", _vehicleSetting, "TPPYaw", _JetAxisSensitivityGetter, _JetAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityTPPRoll", _vehicleSetting, "TPPRoll", _JetAxisSensitivityGetter, _JetAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityTPPPitch", _vehicleSetting, "TPPPitch", _JetAxisSensitivityGetter, _JetAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityFPPYaw", _vehicleSetting, "FPPYaw", _JetAxisSensitivityGetter, _JetAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityFPPRoll", _vehicleSetting, "FPPRoll", _JetAxisSensitivityGetter, _JetAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityFPPPitch", _vehicleSetting, "FPPPitch", _JetAxisSensitivityGetter, _JetAxisSensitivitySetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityTPPYawGamepad", _vehicleSetting, "TPPYaw", _JetAxisSensitivityGamepadGetter, _JetAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityTPPRollGamepad", _vehicleSetting, "TPPRoll", _JetAxisSensitivityGamepadGetter, _JetAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityTPPPitchGamepad", _vehicleSetting, "TPPPitch", _JetAxisSensitivityGamepadGetter, _JetAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityFPPYawGamepad", _vehicleSetting, "FPPYaw", _JetAxisSensitivityGamepadGetter, _JetAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityFPPRollGamepad", _vehicleSetting, "FPPRoll", _JetAxisSensitivityGamepadGetter, _JetAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("JetSensitivityFPPPitchGamepad", _vehicleSetting, "FPPPitch", _JetAxisSensitivityGamepadGetter, _JetAxisSensitivityGamepadSetter, nil)
  SettingRegLogicHD.RegMapping("SensitivityMode_Jet", _vehicleSetting, "JetSensitivity", _SensitivityMode_JetGetter, _SensitivityMode_JetSetter, nil)
  SettingRegLogicHD.RegMapping("MDV_Jet", _vehicleSetting, "JetSensitivity", _MDV_JetGetter, _MDV_JetSetter, nil)
  SettingRegLogicHD.RegMapping("BaseADSSensitivity_Jet", _vehicleSetting, "JetSensitivity", _BaseADSSensitivity_JetGetter, _BaseADSSensitivity_JetSetter, nil)
  SettingRegLogicHD.RegMapping("bEnableJetADSCustomGamepad", _vehicleSetting, "JetSensitivityGamepad", _ADSCustomGetter, _ADSCustomSetter, _ADSCustomSetterApplyFunc)
  SettingRegLogicHD.RegMapping("Sprint_ActionLogic_Gamepad", _gameSetting, "Sprint_ActionLogic_Gamepad", _ActionLogicGamepadGetter, _ActionLogicGamepadSetter, _ActionLogicGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("ToggleAiming_ActionLogic_Gamepad", _gameSetting, "ToggleAiming_ActionLogic_Gamepad", _ActionLogicGamepadGetter, _ActionLogicGamepadSetter, _ActionLogicGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("Rescue_ActionLogic_Gamepad", _gameSetting, "Rescue_ActionLogic_Gamepad", _ActionLogicGamepadGetter, _ActionLogicGamepadSetter, _ActionLogicGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("AbandonRescue_ActionLogic_Gamepad", _gameSetting, "AbandonRescue_ActionLogic_Gamepad", _ActionLogicGamepadGetter, _ActionLogicGamepadSetter, _ActionLogicGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("AutoSprintType_Gamepad", _gameSetting, "AutoSprintType_Gamepad", _AutoSprintTypeGamepadGetter, _AutoSprintTypeGamepadSetter, _AutoSprintTypeGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("SideAimType_Gamepad", _gameSetting, "SideAimType_Gamepad", _SideAimTypeGamepadGetter, _SideAimTypeGamepadSetter, _SideAimTypeGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("ReloadInteractMode_Gamepad", _gameSetting, "ReloadInteractMode_Gamepad", _ReloadInteractModeGamepadGetter, _ReloadInteractModeGamepadSetter, _ReloadInteractModeGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("SuperSprintsSwitch_Gamepad", _gameSetting, "SuperSprintsSwitch_Gamepad", _SuperSprintsSwitchGamepadGetter, _SuperSprintsSwitchGamepadSetter, _SuperSprintsSwitchGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("SlideDiveTrigger_Gamepad", _gameSetting, "SlideDiveTrigger_Gamepad", _SlideDiveTriggerGamepadGetter, _SlideDiveTriggerGamepadSetter, _SlideDiveTriggerGamepadSetterApplyFunc)
  SettingRegLogicHD.RegMapping("MovementTypeInBackpackUI", _gameSetting, "MovementTypeInBackpackUI", _MovementTypeInBackpackUIGetter, _MovementTypeInBackpackUISetter, _MovementTypeInBackpackUISetterApplyFunc)
  SettingRegLogicHD.RegMapping("MovementTypeInMapUI", _gameSetting, "MovementTypeInMapUI", _MovementTypeInMapUIGetter, _MovementTypeInMapUISetter, _MovementTypeInMapUISetterApplyFunc)
  SettingRegLogicHD.RegMapping("ToggleVehicleAiming_Gamepad", _gameSetting, "ToggleVehicleAiming_Gamepad", _ActionLogicGamepadGetter, _ActionLogicGamepadSetter, function(settingObj, key)
  end)
  SettingRegLogicHD.RegMapping("ToggleJetAiming_Gamepad", _gameSetting, "ToggleJetAiming_Gamepad", _ActionLogicGamepadGetter, _ActionLogicGamepadSetter, function(settingObj, key)
  end)
  SettingRegLogicHD.RegPrerequisite("bSceneFOVCalcOpenCameraFOV", "bEnableScopeCustom", function(value)
    return not value
  end)
  SettingRegLogicHD.EndRegSection()
end

-- Original source @InputSettingLogicHD.lua, lines 1549-1565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetSortedZoomData]
InputSettingLogicHD.GetSortedZoomData = function(index)
  local dataTable = _GetZoomDataTable(index)
  local _sortedZoomData = {}
  for _, row in pairs(dataTable) do
    table.insert(_sortedZoomData, row)
  end
  table.sort(_sortedZoomData, function(a, b)
    return a.ZoomRate < b.ZoomRate
  end)
  return _sortedZoomData
end

-- Original source @InputSettingLogicHD.lua, lines 1568-1584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetSortedZoomData_Gamepad]
InputSettingLogicHD.GetSortedZoomData_Gamepad__L1568_1584 = function(index)
  local dataTable = _GetGamepadZoomDataTable(index)
  _sortedGamepadZoomData = {}
  for _, row in pairs(dataTable) do
    table.insert(_sortedGamepadZoomData, row)
  end
  table.sort(_sortedGamepadZoomData, function(a, b)
    return a.ZoomRate < b.ZoomRate
  end)
  return _sortedGamepadZoomData
end

-- Original source @InputSettingLogicHD.lua, lines 1587-1637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:CheckDataTable].<upvalue:_LoadDefaultsFromDataTable>
InputSettingLogicHD.CheckDataTable = function()
  local zoomData = InputSettingLogicHD.GetSortedZoomData(0)
  _sensitivitySetting.ZoomDataHD:Clear()
  _bhdSetting.ZoomDataHD:Clear()
  for _, tmpData in ipairs(zoomData) do
    local newConfig = FWeaponZoomDataHD()
    newConfig.DefaultADSSensitivity = tmpData.DefaultADSSensitivity
    newConfig.ADSSensitivity = tmpData.DefaultADSSensitivity
    newConfig.ADSSensitivity2 = tmpData.DefaultADSSensitivity
    newConfig.ZoomRate = tmpData.ZoomRate
    _sensitivitySetting.ZoomDataHD:Add(newConfig)
    _bhdSetting.ZoomDataHD:Add(newConfig)
  end
  _sensitivitySetting.ZoomratedMDV:Clear()
  _bhdSetting.ZoomratedMDV:Clear()
  for _, tmpData in ipairs(zoomData) do
    local newConfig = FZoomratedDataHD()
    newConfig.Value = tmpData.DefaultMDV
    newConfig.ZoomRate = tmpData.ZoomRate
    _sensitivitySetting.ZoomratedMDV:Add(newConfig)
    _bhdSetting.ZoomratedMDV:Add(newConfig)
  end
  local gamepadZoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(0)
  _sensitivitySetting.GamepadZoomDataHD:Clear()
  for _, tmpData in ipairs(gamepadZoomData) do
    local newConfig = FWeaponZoomDataHD()
    newConfig.DefaultADSSensitivity = tmpData.DefaultADSSensitivity
    newConfig.ADSSensitivity = tmpData.DefaultADSSensitivity
    newConfig.ZoomRate = tmpData.ZoomRate
    _sensitivitySetting.GamepadZoomDataHD:Add(newConfig)
  end
  _sensitivitySetting.GamepadZoomratedMDV:Clear()
  for _, tmpData in ipairs(gamepadZoomData) do
    local newConfig = FZoomratedDataHD()
    newConfig.Value = tmpData.DefaultMDV
    newConfig.ZoomRate = tmpData.ZoomRate
    _sensitivitySetting.GamepadZoomratedMDV:Add(newConfig)
  end
end

-- Original source @InputSettingLogicHD.lua, lines 1639-1698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:CheckDataTable].<upvalue:_LoadVehicleDefaultsFromDataTable>
InputSettingLogicHD.CheckDataTable__L1639_1698 = function(index, bIsGamepad)
  local sensitivityMode
  if index == 1 then
    sensitivityMode = MouseSensitivityMode.EVehicleDriveWeapon
  elseif index == 2 then
    sensitivityMode = MouseSensitivityMode.EHelicopterDriveWeapon
  elseif index == 3 then
    sensitivityMode = MouseSensitivityMode.EVehicleWeapon
  elseif index == 4 then
    sensitivityMode = MouseSensitivityMode.EJet
  end
  if bIsGamepad then
    local vehicleGamepadZoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(index)
    _vehicleSetting:ClearZoomDataHD(sensitivityMode, true)
    for _, tmpData in ipairs(vehicleGamepadZoomData) do
      local newConfig = FWeaponZoomDataHD()
      newConfig.DefaultADSSensitivity = tmpData.DefaultADSSensitivity
      newConfig.DefaultADSSensitivity2 = tmpData.DefaultADSSensitivity2
      newConfig.ADSSensitivity = tmpData.DefaultADSSensitivity
      newConfig.ADSSensitivity2 = tmpData.DefaultADSSensitivity2
      newConfig.ZoomRate = tmpData.ZoomRate
      _vehicleSetting:AddZoomDataHD(sensitivityMode, newConfig, true)
    end
    _vehicleSetting:ClearZoomratedMDV(sensitivityMode, true)
    for _, tmpData in ipairs(vehicleGamepadZoomData) do
      local newConfig = FZoomratedDataHD()
      newConfig.Value = tmpData.DefaultMDV
      newConfig.ZoomRate = tmpData.ZoomRate
      _vehicleSetting:AddZoomratedMDV(sensitivityMode, newConfig, true)
    end
  else
    local vehicleZoomData = InputSettingLogicHD.GetSortedZoomData(index)
    _vehicleSetting:ClearZoomDataHD(sensitivityMode, false)
    for _, tmpData in ipairs(vehicleZoomData) do
      local newConfig = FWeaponZoomDataHD()
      newConfig.DefaultADSSensitivity = tmpData.DefaultADSSensitivity
      newConfig.DefaultADSSensitivity2 = tmpData.DefaultADSSensitivity2
      newConfig.ADSSensitivity = tmpData.DefaultADSSensitivity
      newConfig.ADSSensitivity2 = tmpData.DefaultADSSensitivity2
      newConfig.ZoomRate = tmpData.ZoomRate
      _vehicleSetting:AddZoomDataHD(sensitivityMode, newConfig, false)
    end
    _vehicleSetting:ClearZoomratedMDV(sensitivityMode, false)
    for _, tmpData in ipairs(vehicleZoomData) do
      local newConfig = FZoomratedDataHD()
      newConfig.Value = tmpData.DefaultMDV
      newConfig.ZoomRate = tmpData.ZoomRate
      _vehicleSetting:AddZoomratedMDV(sensitivityMode, newConfig, false)
    end
  end
end

-- Original source @InputSettingLogicHD.lua, lines 1701-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetPresetDatatable_Gamepad]
InputSettingLogicHD.GetPresetDatatable_Gamepad = function()
  if not _gamepadSensitivityPresetDatatable then
    _gamepadSensitivityPresetDatatable = Facade.TableManager:GetTable(_gamepadSensitivityPresetDatatablePath)
  end
  return _gamepadSensitivityPresetDatatable
end

-- Original source @InputSettingLogicHD.lua, lines 1708-1713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetBHDPresetDatatable_Gamepad]
InputSettingLogicHD.GetBHDPresetDatatable_Gamepad = function()
  if not _gamepadBHDSensitivityPresetDatatable then
    _gamepadBHDSensitivityPresetDatatable = Facade.TableManager:GetTable(_gamepadBHDSensitivityPresetDatatablePath)
  end
  return _gamepadBHDSensitivityPresetDatatable
end

-- Original source @InputSettingLogicHD.lua, lines 1716-1750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:CheckDataTable]
InputSettingLogicHD.CheckDataTable__L1716_1750 = function()
  if UClientSettingHelperHD.IsEditor() then
    local originTable = Facade.TableManager:GetDataTableManager():GetDataTable(_zoomDataTablePath)
    local guid = UDataTableSystemManagerLite.GetTableAssetGuid(originTable)
    if guid ~= _sensitivitySetting.ZoomDataTableGUID then
      _LoadDefaultsFromDataTable()
      _sensitivitySetting.ZoomDataTableGUID = guid
      _sensitivitySetting:SaveToDefault()
      _bhdSetting:SaveToDefault()
    end
    
    local function CheckVehicleData(dataTablePath, guidField, index, isGamepad)
      local origintable = Facade.TableManager:GetDataTableManager():GetDataTable(dataTablePath)
      local guid = UDataTableSystemManagerLite.GetTableAssetGuid(origintable)
      if guid ~= _vehicleSetting[guidField] then
        _LoadVehicleDefaultsFromDataTable(index, isGamepad)
        _vehicleSetting[guidField] = guid
        _vehicleSetting:SaveToDefault()
      end
    end
    
    CheckVehicleData(_vehicleZoomDataTablePath, "ZoomDataTableGUID", 1, false)
    CheckVehicleData(_vehicleZoomDataTablePath2, "ZoomDataTableGUID2", 2, false)
    CheckVehicleData(_vehicleZoomDataTablePath3, "ZoomDataTableGUID3", 3, false)
    CheckVehicleData(_vehicleZoomDataTablePath4, "ZoomDataTableGUID4", 4, false)
    CheckVehicleData(_vehicleZoomDataTablePath4, "GamepadZoomDataTableGUID", 1, true)
    CheckVehicleData(_vehicleZoomDataTablePath4, "GamepadZoomDataTableGUID2", 2, true)
    CheckVehicleData(_vehicleZoomDataTablePath4, "GamepadZoomDataTableGUID3", 3, true)
    CheckVehicleData(_vehicleZoomDataTablePath4, "GamepadZoomDataTableGUID4", 4, true)
  end
end

-- Original source @InputSettingLogicHD.lua, lines 1753-1770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetSettingID]
InputSettingLogicHD.GetSettingID = function(mode, bIsGamepad)
  if mode == MouseSensitivityMode.ENormalWeapon and bIsGamepad then
    return "GamepadSensitivityMode"
  end
  local suffix = bIsGamepad and "_Gamepad" or ""
  if mode == MouseSensitivityMode.ENormalWeapon then
    return "SensitivityMode" .. suffix
  elseif mode == MouseSensitivityMode.EVehicleDriveWeapon then
    return "SensitivityMode_Driver" .. suffix
  elseif mode == MouseSensitivityMode.EHelicopterDriveWeapon then
    return "SensitivityMode_HelicopterDriver" .. suffix
  else
    return "SensitivityMode_Passenger" .. suffix
  end
end

-- Original source @InputSettingLogicHD.lua, lines 1772-1784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetCurrentADSSubIndex]
InputSettingLogicHD.GetCurrentADSSubIndex = function(mode, bGamepad)
  local bIsGamepad = not not bGamepad
  local settingID = InputSettingLogicHD.GetSettingID(mode, bIsGamepad)
  local senMode = CommonSettingLogicHD.GetDataByID(settingID)
  if senMode == ESensitivityModeHD.MDVXADS then
    return 0
  else
    return 1
  end
end

-- Original source @InputSettingLogicHD.lua, lines 1788-1801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:SetADSSensitivity]
InputSettingLogicHD.SetADSSensitivity = function(mode, index, subIndex, value, bUsingForGamepad)
  local bIsGamepad = not not bUsingForGamepad
  if mode == MouseSensitivityMode.ENormalWeapon then
    _sensitivitySetting:SetADSSensitivityByIndex(index - 1, subIndex, value, bIsGamepad)
    SettingRegLogicHD.AddPendingSaveObj(_sensitivitySetting)
  else
    _vehicleSetting:SetADSSensitivityByIndex(mode, index - 1, subIndex, value, bIsGamepad)
    SettingRegLogicHD.AddPendingSaveObj(_vehicleSetting)
  end
  Module.SystemSetting.Config.Event.evtADSSettingValueChangedHD:Invoke()
end

-- Original source @InputSettingLogicHD.lua, lines 1803-1812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetADSSensitivity]
InputSettingLogicHD.GetADSSensitivity = function(mode, index, subIndex, bUsingForGamepad)
  local bIsGamepad = not not bUsingForGamepad
  if mode == MouseSensitivityMode.ENormalWeapon then
    return _sensitivitySetting:GetCustomADSSensitivityByIndex(index - 1, subIndex, bIsGamepad)
  else
    return _vehicleSetting:GetCustomADSSensitivityByIndex(mode, index - 1, subIndex, bIsGamepad)
  end
end

-- Original source @InputSettingLogicHD.lua, lines 1814-1851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:ResetAllADSSensitivity]
InputSettingLogicHD.ResetAllADSSensitivity = function(bUsingForGamepad)
  local bIsGamepad = not not bUsingForGamepad
  local zoomData
  if bIsGamepad then
    zoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(0)
  else
    zoomData = InputSettingLogicHD.GetSortedZoomData(0)
  end
  for i, tmpData in ipairs(zoomData) do
    _sensitivitySetting:SetADSSensitivityByIndex(i - 1, 0, tmpData.DefaultADSSensitivity, bIsGamepad)
    _sensitivitySetting:SetADSSensitivityByIndex(i - 1, 1, tmpData.DefaultADSSensitivity, bIsGamepad)
  end

  local function ResetVehicleADSSensitivity(mode, index)
    local VehicleZoomData
    if bIsGamepad then
      VehicleZoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(index)
    else
      VehicleZoomData = InputSettingLogicHD.GetSortedZoomData(index)
    end
    for i, tmpData in ipairs(VehicleZoomData) do
      _vehicleSetting:SetADSSensitivityByIndex(mode, i - 1, 0, tmpData.DefaultADSSensitivity, bIsGamepad)
      _vehicleSetting:SetADSSensitivityByIndex(mode, i - 1, 1, tmpData.DefaultADSSensitivity2, bIsGamepad)
    end
  end

  ResetVehicleADSSensitivity(MouseSensitivityMode.EVehicleDriveWeapon, 1)
  ResetVehicleADSSensitivity(MouseSensitivityMode.EHelicopterDriveWeapon, 2)
  ResetVehicleADSSensitivity(MouseSensitivityMode.EVehicleWeapon, 3)
  ResetVehicleADSSensitivity(MouseSensitivityMode.EJet, 4)
  SettingRegLogicHD.AddPendingSaveObj(_sensitivitySetting)
  SettingRegLogicHD.AddPendingSaveObj(_vehicleSetting)
  Module.SystemSetting.Config.Event.evtADSSettingValueChangedHD:Invoke()
end

-- Original source @InputSettingLogicHD.lua, lines 1853-1866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:SetZoomratedMDV]
InputSettingLogicHD.SetZoomratedMDV = function(mode, index, value, bUsingForGamepad)
  local bIsGamepad = not not bUsingForGamepad
  if mode == MouseSensitivityMode.ENormalWeapon then
    _sensitivitySetting:SetZoomratedMDVByIndex(index - 1, value, bIsGamepad)
    SettingRegLogicHD.AddPendingSaveObj(_sensitivitySetting)
  else
    _vehicleSetting:SetZoomratedMDVByIndex(mode, index - 1, value, bIsGamepad)
    SettingRegLogicHD.AddPendingSaveObj(_vehicleSetting)
  end
  Module.SystemSetting.Config.Event.evtMDVSettingValueChangedHD:Invoke()
end

-- Original source @InputSettingLogicHD.lua, lines 1868-1877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:GetZoomratedMDV]
InputSettingLogicHD.GetZoomratedMDV = function(mode, index, bUsingForGamepad)
  local bIsGamepad = not not bUsingForGamepad
  if mode == MouseSensitivityMode.ENormalWeapon then
    return _sensitivitySetting:GetZoomratedMDVByIndex(index - 1, bIsGamepad)
  else
    return _vehicleSetting:GetZoomratedMDVByIndex(mode, index - 1, bIsGamepad)
  end
end

-- Original source @InputSettingLogicHD.lua, lines 1879-1914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:ResetAllZoomratedMDV]
InputSettingLogicHD.ResetAllZoomratedMDV = function(bGamepad)
  local bIsGamepad = not not bGamepad
  local zoomData
  if bIsGamepad then
    zoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(0)
  else
    zoomData = InputSettingLogicHD.GetSortedZoomData(0)
  end
  for i, tmpData in ipairs(zoomData) do
    _sensitivitySetting:SetZoomratedMDVByIndex(i - 1, tmpData.DefaultMDV, bIsGamepad)
  end

  local function ResetVehicleZoomratedMDV(mode, index)
    local VehicleZoomData
    if bIsGamepad then
      VehicleZoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(index)
    else
      VehicleZoomData = InputSettingLogicHD.GetSortedZoomData(index)
    end
    for i, tmpData in ipairs(VehicleZoomData) do
      _vehicleSetting:SetZoomratedMDVByIndex(mode, i - 1, tmpData.DefaultMDV, bIsGamepad)
    end
  end

  ResetVehicleZoomratedMDV(MouseSensitivityMode.EVehicleDriveWeapon, 1)
  ResetVehicleZoomratedMDV(MouseSensitivityMode.EHelicopterDriveWeapon, 2)
  ResetVehicleZoomratedMDV(MouseSensitivityMode.EVehicleWeapon, 3)
  ResetVehicleZoomratedMDV(MouseSensitivityMode.EJet, 4)
  SettingRegLogicHD.AddPendingSaveObj(_sensitivitySetting)
  SettingRegLogicHD.AddPendingSaveObj(_vehicleSetting)
  Module.SystemSetting.Config.Event.evtMDVSettingValueChangedHD:Invoke()
end

-- Original source @InputSettingLogicHD.lua, lines 1916-1948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.InputSettingLogicHD][string:VerifySettings]
InputSettingLogicHD.VerifySettings = function()
  if _vehicleSetting.PassengerWeaponSensitivity.ZoomratedMDV:Num() == 0 then
    _vehicleSetting:ResetToDefault()
  end
  local datatable = InputSettingLogicHD.GetPresetDatatable_Gamepad()
  local datatableBHD = InputSettingLogicHD.GetBHDPresetDatatable_Gamepad()
  local presetType = CommonSettingLogicHD.GetDataByID("GamepadSensitivityPresetMode")
  local presetTypeBHD = CommonSettingLogicHD.GetDataByID("GamepadSensitivityPresetMode_BHD")
  if datatable ~= nil and presetType ~= nil and datatableBHD ~= nil and presetTypeBHD ~= nil then
    local setMappings = SettingRegLogicHD.GetSetMapping()
    for id, _ in pairs(setMappings) do
      local row = datatable[id]
      if row and presetType ~= EGamepadSensitivityPresetType.Custom then
        local value = row.PresetValuesV1[presetType + 1]
        CommonSettingLogicHD.SetDataByID(id, value)
      end
      local BHDRow = datatableBHD[id]
      if BHDRow and presetTypeBHD ~= EGamepadSensitivityPresetType.Custom then
        local value = _bhdSetting:GetBHDPresetValueByType(BHDRow.PresetValues, presetTypeBHD)
        CommonSettingLogicHD.SetDataByID(id, value)
      end
    end
  end
end

return InputSettingLogicHD
