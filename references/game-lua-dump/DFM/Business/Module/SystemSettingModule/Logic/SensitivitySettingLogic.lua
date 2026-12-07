-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic
-- Debug sources: @SensitivitySettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SensitivitySettingLogic = {}

-- Original source @SensitivitySettingLogic.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:Process_AccValueChanged]
SensitivitySettingLogic.Process_AccValueChanged = function(value, bIsNormal)
  if clientSensitivitySetting then
    clientSensitivitySetting:SetCustomCurrentDefaultAccValue(not bIsNormal, value)
    clientSensitivitySetting:SaveDataConfig()
  end
end

-- Original source @SensitivitySettingLogic.lua, lines 40-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:Process_SenslibilityValueChanged]
SensitivitySettingLogic.Process_SenslibilityValueChanged = function(value, sensitityIndex, bIsNormal)
  if clientSensitivitySetting then
    if sensitityIndex == 0 then
      clientSensitivitySetting:SetCustomCurrentDefaultSensitivity(not bIsNormal, value)
    else
      clientSensitivitySetting:SetCustomCurrentSensitivityArray(not bIsNormal, value, sensitityIndex - 1)
    end
    clientSensitivitySetting:SaveDataConfig()
  end
end

-- Original source @SensitivitySettingLogic.lua, lines 53-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:Process_GroySenslibilityValueChanged]
SensitivitySettingLogic.Process_GroySenslibilityValueChanged = function(value, sensitityIndex, bIsNormal)
  if clientSensitivitySetting then
    if sensitityIndex == 0 then
      clientSensitivitySetting:SetGyroSensitivityValue(not bIsNormal, false, 0, value)
    else
      clientSensitivitySetting:SetGyroSensitivityValue(not bIsNormal, true, sensitityIndex - 1, value)
    end
    clientSensitivitySetting:SaveDataConfig()
  end
end

-- Original source @SensitivitySettingLogic.lua, lines 64-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:Process_VehicleSenslibilityValueChanged]
SensitivitySettingLogic.Process_VehicleSenslibilityValueChanged = function(value, bIsNormal)
  if clientVehicleSetting then
    if bIsNormal == true then
      clientVehicleSetting.VehicleSensitivitySetting.SensitivitySetting.NormalRotationSensitivity = value
    else
      clientVehicleSetting.VehicleSensitivitySetting.SensitivitySetting.ZoomRotationSensitivity = value
    end
    clientVehicleSetting:SaveDataConfig()
  end
end

-- Original source @SensitivitySettingLogic.lua, lines 76-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:ProcessGlobalSensitityLevel]
SensitivitySettingLogic.ProcessGlobalSensitityLevel = function(value, index, bIsGyro)
  if not value then
    return
  end
  value = value / 100
  local funMap = {}
  if not bIsGyro then
    funMap = {
      [1] = function()
        clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomSensitivityFactor = value
      end,
      [2] = function()
        clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomZoomratedMDVFactor = {value}
      end,
      [3] = function()
        clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomVerticalSensitivityFactor = value
      end,
      [4] = function()
        clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomHorizontalSensitivityFactor = value
      end,
      [5] = function()
        clientSensitivitySetting.FireSetting.SensitivitySetting.CustomSensitivityFactor = value
      end,
      [6] = function()
        clientSensitivitySetting.FireSetting.SensitivitySetting.CustomZoomratedMDVFactor = {value}
      end,
      [7] = function()
        clientSensitivitySetting.FireSetting.SensitivitySetting.CustomVerticalSensitivityFactor = value
      end,
      [8] = function()
        clientSensitivitySetting.FireSetting.SensitivitySetting.CustomHorizontalSensitivityFactor = value
      end
    }
  else
    funMap = {
      [1] = function()
        clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomSensitivityFactor = value
      end,
      [2] = function()
        clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor = {value}
      end,
      [3] = function()
        clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomVerticalSensitivityFactor = value
      end,
      [4] = function()
        clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomHorizontalSensitivityFactor = value
      end,
      [5] = function()
        clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomSensitivityFactor = value
      end,
      [6] = function()
        clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor = {value}
      end,
      [7] = function()
        clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomVerticalSensitivityFactor = value
      end,
      [8] = function()
        clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomHorizontalSensitivityFactor = value
      end
    }
  end
  funMap[index]()
  clientSensitivitySetting:SaveDataConfig()
end

-- Original source @SensitivitySettingLogic.lua, lines 112-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:ProcessSensitityLevel]
SensitivitySettingLogic.ProcessSensitityLevel = function(rotationSensitityLevel)
  local levelNum = SensitityLevel2CategoryLevel[rotationSensitityLevel]
  if clientSensitivitySetting then
    clientSensitivitySetting.CategoryLevel_Sensitivity = levelNum
    clientSensitivitySetting:SaveDataConfig()
  end
end

-- Original source @SensitivitySettingLogic.lua, lines 122-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:ProcessGroyLevel]
SensitivitySettingLogic.ProcessGroyLevel = function(rotationGroyLevel)
  local levelNum = SensitityLevel2CategoryLevel[rotationGroyLevel]
  if clientSensitivitySetting then
    clientSensitivitySetting.CategoryLevel_GyroSensitivity = levelNum
    clientSensitivitySetting:SaveDataConfig()
  end
end

-- Original source @SensitivitySettingLogic.lua, lines 132-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:ProcessRotationSensitityMode]
SensitivitySettingLogic.ProcessRotationSensitityMode = function(rotationSensitityMode)
  if clientSensitivitySetting then
    clientSensitivitySetting.RotationSensitivityMode = rotationSensitityMode
    clientSensitivitySetting:SaveDataConfig()
  end
end

-- Original source @SensitivitySettingLogic.lua, lines 140-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SensitivitySettingLogic][string:GetSensitityLevel]
SensitivitySettingLogic.GetSensitityLevel = function()
  if clientSensitivitySetting then
    return CategoryLevel2SensitityLevel[clientSensitivitySetting.CategoryLevel_Sensitivity]
  end
end

return SensitivitySettingLogic
