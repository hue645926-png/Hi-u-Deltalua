-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic
-- Debug sources: @VehicleSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleSettingLogic = {}

-- Original source @VehicleSettingLogic.lua, lines 22-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessVehicleMode]
VehicleSettingLogic.ProcessVehicleMode = function(vehicleMode)
  if clientVehicleSetting then
    clientVehicleSetting.VehicleMode = vehicleMode
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 30-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessJetMode]
VehicleSettingLogic.ProcessJetMode = function(JetMode)
  if clientVehicleSetting then
    clientVehicleSetting.JetMode = JetMode
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessJoyStickFollowing]
VehicleSettingLogic.ProcessJoyStickFollowing = function(bJoyStickFollowing)
  if clientVehicleSetting then
    clientVehicleSetting.bJoyStickFollowing = bJoyStickFollowing
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 45-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessWeaponVehicleMode]
VehicleSettingLogic.ProcessWeaponVehicleMode = function(vehicleMode)
  if clientVehicleSetting then
    clientVehicleSetting.WeaponVehicleMode = vehicleMode
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessDriveAngle]
VehicleSettingLogic.ProcessDriveAngle = function(driveAngle)
  if clientVehicleSetting then
    clientVehicleSetting.DriveAngle = driveAngle
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 61-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessEnableFastSwitchVehicleWeapon]
VehicleSettingLogic.ProcessEnableFastSwitchVehicleWeapon = function(operation)
  if clientVehicleSetting then
    clientVehicleSetting.SecondWeaponFireBtn = operation
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 69-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessTankCamFollow]
VehicleSettingLogic.ProcessTankCamFollow = function(isOpen)
  if clientVehicleSetting then
    clientVehicleSetting.TankCamFollow = isOpen
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessRollCameraMode]
VehicleSettingLogic.ProcessRollCameraMode = function(rollCameraMode)
  if clientVehicleSetting then
    clientVehicleSetting.RollCameraMode = rollCameraMode
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessCannonCamFollow]
VehicleSettingLogic.ProcessCannonCamFollow = function(isOpen)
  if clientVehicleSetting then
    clientVehicleSetting.CannonCamFollow = isOpen
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessAimAssistMap]
VehicleSettingLogic.ProcessAimAssistMap = function(assistType, isOpen)
  if clientVehicleSetting then
    clientVehicleSetting.VehicleAimAssistModeMap:Add(assistType, isOpen)
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessFixedWingOption]
VehicleSettingLogic.ProcessFixedWingOption = function(isOpen)
  if clientVehicleSetting then
    clientVehicleSetting.bFixedWingOption = isOpen
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessFixedWingVerticalFlip]
VehicleSettingLogic.ProcessFixedWingVerticalFlip = function(isOpen)
  if clientVehicleSetting then
    clientVehicleSetting.bFixedWingVerticalFlip = isOpen
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessVehicleCannonLockMode]
VehicleSettingLogic.ProcessVehicleCannonLockMode = function(vehicleCannonLockMode)
  if clientVehicleSetting then
    clientVehicleSetting.VehicleCannonLockMode = vehicleCannonLockMode
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessVehicleAimAssist]
VehicleSettingLogic.ProcessVehicleAimAssist = function(vehicleAimAssistMode)
  if clientVehicleSetting then
    clientVehicleSetting.VehicleAimAssistMode = vehicleAimAssistMode
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 126-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessTankDirection]
VehicleSettingLogic.ProcessTankDirection = function(isOpen)
  if clientVehicleSetting then
    clientVehicleSetting.TankDirection = isOpen
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 133-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessVehicleMusic]
VehicleSettingLogic.ProcessVehicleMusic = function(isOpen)
  if clientVehicleSetting then
    clientVehicleSetting.bVehicleMusic = isOpen
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 141-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessVehicleSensitity]
VehicleSettingLogic.ProcessVehicleSensitity = function(value, index, bIsGyro, vehicle, bIsfire)
  if not vehicle then
    return
  end
  value = value / 100
  local TPPSensitivitySetting, FPPSensitivitySetting, TPPFireSensitivitySetting, FPPFireSensitivitySetting
  local funMap = {}
  if clientVehicleSetting then
    if vehicle == VehicleType.vehicle then
      TPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Vehicle_Driver_TPP, bIsGyro)
      FPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Vehicle_Driver_FPP, bIsGyro)
      TPPFireSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Vehicle_Driver_TPP, bIsGyro)
      FPPFireSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Vehicle_Driver_FPP, bIsGyro)
    elseif vehicle == VehicleType.helicopter then
      TPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Helicopter_Driver_TPP, bIsGyro)
      FPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Helicopter_Driver_FPP, bIsGyro)
      TPPFireSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Helicopter_Driver_TPP, bIsGyro)
      FPPFireSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Helicopter_Driver_FPP, bIsGyro)
    elseif vehicle == VehicleType.passenger then
      FPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Vehicle_Weapon_Passenger_FPP, bIsGyro)
      FPPFireSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Vehicle_Weapon_Passenger_FPP, bIsGyro)
    end
    funMap = {
      [1] = function()
        if TPPSensitivitySetting then
          TPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor = value
        end
      end,
      [2] = function()
        if FPPSensitivitySetting then
          FPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor = value
        end
      end,
      [3] = function()
        if FPPSensitivitySetting then
          FPPSensitivitySetting.BaseADSSensitivity = value
        end
      end,
      [4] = function()
        if TPPFireSensitivitySetting then
          TPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor = value
        end
      end,
      [5] = function()
        if FPPFireSensitivitySetting then
          FPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor = value
        end
      end,
      [6] = function()
        if FPPSensitivitySetting then
          FPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor = {value}
        end
      end
    }
    if vehicle == VehicleType.passenger then
      funMap = {
        [1] = function()
          if FPPSensitivitySetting then
            FPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor = value
          end
        end,
        [2] = function()
          if FPPSensitivitySetting then
            FPPSensitivitySetting.BaseADSSensitivity = value
          end
        end,
        [3] = function()
          if FPPFireSensitivitySetting then
            FPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor = value
          end
        end,
        [4] = function()
          if FPPSensitivitySetting then
            FPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor = {value}
          end
        end
      }
    end
    funMap[index]()
    if not bIsGyro then
      if vehicle == VehicleType.vehicle then
        clientVehicleSetting.NormalSetting.VehicleDriverTPPSensitivitySetting = TPPSensitivitySetting
        clientVehicleSetting.NormalSetting.VehicleDriverFPPSensitivitySetting = FPPSensitivitySetting
        clientVehicleSetting.FireSetting.VehicleDriverTPPSensitivitySetting = TPPFireSensitivitySetting
        clientVehicleSetting.FireSetting.VehicleDriverFPPSensitivitySetting = FPPFireSensitivitySetting
      end
      if vehicle == VehicleType.helicopter then
        clientVehicleSetting.NormalSetting.HelicopterDriverTPPSensitivitySetting = TPPSensitivitySetting
        clientVehicleSetting.NormalSetting.HelicopterDriverFPPSensitivitySetting = FPPSensitivitySetting
        clientVehicleSetting.FireSetting.HelicopterDriverTPPSensitivitySetting = TPPFireSensitivitySetting
        clientVehicleSetting.FireSetting.HelicopterDriverFPPSensitivitySetting = FPPFireSensitivitySetting
      end
      if vehicle == VehicleType.passenger then
        clientVehicleSetting.NormalSetting.VehiclePassengerWeaponFPPSensitivitySetting = FPPSensitivitySetting
        clientVehicleSetting.FireSetting.VehiclePassengerWeaponFPPSensitivitySetting = FPPFireSensitivitySetting
      end
    else
      if vehicle == VehicleType.vehicle then
        clientVehicleSetting.NormalSetting.GyroVehicleDriverTPPSensitivitySetting = TPPSensitivitySetting
        clientVehicleSetting.NormalSetting.GyroVehicleDriverFPPSensitivitySetting = FPPSensitivitySetting
        clientVehicleSetting.FireSetting.GyroVehicleDriverTPPSensitivitySetting = TPPFireSensitivitySetting
        clientVehicleSetting.FireSetting.GyroVehicleDriverFPPSensitivitySetting = FPPFireSensitivitySetting
      end
      if vehicle == VehicleType.helicopter then
        clientVehicleSetting.NormalSetting.GyroHelicopterDriverTPPSensitivitySetting = TPPSensitivitySetting
        clientVehicleSetting.NormalSetting.GyroHelicopterDriverFPPSensitivitySetting = FPPSensitivitySetting
        clientVehicleSetting.FireSetting.GyroHelicopterDriverTPPSensitivitySetting = TPPFireSensitivitySetting
        clientVehicleSetting.FireSetting.GyroHelicopterDriverFPPSensitivitySetting = FPPFireSensitivitySetting
      end
      if vehicle == VehicleType.passenger then
        clientVehicleSetting.NormalSetting.GyroVehiclePassengerWeaponFPPSensitivitySetting = FPPSensitivitySetting
        clientVehicleSetting.FireSetting.GyroVehiclePassengerWeaponFPPSensitivitySetting = FPPFireSensitivitySetting
      end
    end
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @VehicleSettingLogic.lua, lines 272-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.VehicleSettingLogic][string:ProcessVehicleZoomRate]
VehicleSettingLogic.ProcessVehicleZoomRate = function(value, index, bIsGyro, vehicle, bIsfire)
  bIsfire = setdefault(bIsfire, false)
  local rateArray = {}
  local vehicelSensitivityMode = EVehicleSensitivityMode.NONE
  if clientVehicleSetting then
    if vehicle == VehicleType.vehicle then
      FPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(bIsfire, EVehicleSensitivityMode.Vehicle_Driver_FPP, bIsGyro)
      vehicelSensitivityMode = EVehicleSensitivityMode.Vehicle_Driver_FPP
    elseif vehicle == VehicleType.helicopter then
      FPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(bIsfire, EVehicleSensitivityMode.Helicopter_Driver_FPP, bIsGyro)
      vehicelSensitivityMode = EVehicleSensitivityMode.Helicopter_Driver_FPP
    elseif vehicle == VehicleType.passenger then
      FPPSensitivitySetting = clientVehicleSetting:GetVehicleSensitivityOuterSetting(bIsfire, EVehicleSensitivityMode.Vehicle_Weapon_Passenger_FPP, bIsGyro)
      vehicelSensitivityMode = EVehicleSensitivityMode.Vehicle_Weapon_Passenger_FPP
    end
    for idx, val in pairs(FPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom) do
      if idx == index then
        table.insert(rateArray, value)
      else
        table.insert(rateArray, val)
      end
    end
    clientVehicleSetting:SetSensitivityFactor(bIsfire, vehicelSensitivityMode, bIsGyro, -1, -1, -1, rateArray)
    clientVehicleSetting:SaveDataConfig()
  end
end

return VehicleSettingLogic
