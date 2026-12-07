-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>
-- Debug sources: @SystemSettingVehicleGyroSensitivity.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingVehicleGyroSensiti_truncated = {}

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 19-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:Ctor]
SystemSettingVehicleGyroSensiti_truncated.Ctor = function(self)
  self._wtGvehicleGyroSenGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_9", self.OnGetvehicleSenItemCount, self.OnPrecessGvehicleSenItemWidget)
  self._wtGvehicleGyroZoomGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_10", self.OnGetvehicleZoomItemCount, self.OnPrecessGvehicleZoomItemWidget)
  self._wtGvehicleGyroFireRateGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_11", self.OnGetvehicleFireRateItemCount, self.OnPrecessGvehicleFireRateItemWidget)
  self._wtHelicopterGyroSenGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_12", self.OnGetHelicopterSenItemCount, self.OnPrecessHelicopterSenItemWidget)
  self._wtHelicopterGyroZoomGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_13", self.OnGetHelicopterZoomItemCount, self.OnPrecessHelicopterZoomItemWidget)
  self._wtHelicopterGyroFireRateGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_14", self.OnGetHelicopterFireRateItemCount, self.OnPrecessHelicopterFireRateItemWidget)
  self._wtPassengerGyroSenGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_15", self.OnGetPassengerSenItemCount, self.OnPrecessPassengerSenItemWidget)
  self._wtPassengerGyroZoomGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_16", self.OnGetPassengerZoomItemCount, self.OnPrecessPassengerZoomItemWidget)
  self._wtPassengerGyroFireRateGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_17", self.OnGetPassengerFireRateItemCount, self.OnPrecessPassengerFireRateItemWidget)
  self._clientVehicleSetting = ClientVehicleSetting.Get(GetWorld())
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 40-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnShowBegin]
SystemSettingVehicleGyroSensiti_truncated.OnShowBegin = function(self)
  self:SetSensitivitySetting(true)
  self._wtGvehicleGyroSenGrid:RefreshAllItems()
  self._wtGvehicleGyroZoomGrid:RefreshAllItems()
  self._wtGvehicleGyroFireRateGrid:RefreshAllItems()
  self._wtHelicopterGyroSenGrid:RefreshAllItems()
  self._wtHelicopterGyroZoomGrid:RefreshAllItems()
  self._wtHelicopterGyroFireRateGrid:RefreshAllItems()
  self._wtPassengerGyroSenGrid:RefreshAllItems()
  self._wtPassengerGyroZoomGrid:RefreshAllItems()
  self._wtPassengerGyroFireRateGrid:RefreshAllItems()
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 53-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnShow]
SystemSettingVehicleGyroSensiti_truncated.OnShow = function(self)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 60-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:SetSensitivitySetting]
SystemSettingVehicleGyroSensiti_truncated.SetSensitivitySetting = function(self, bIsGyro)
  self._bIsGyro = bIsGyro
  self._vehicleDriverTPPSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Vehicle_Driver_TPP, bIsGyro)
  self._vehicleDriverFPPSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Vehicle_Driver_FPP, bIsGyro)
  self._vehicleDriverTPPFireSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Vehicle_Driver_TPP, bIsGyro)
  self._vehicleDriverFPPFireSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Vehicle_Driver_FPP, bIsGyro)
  self._GvehicleZoomrateNums = table.nums(self._vehicleDriverFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom)
  self._GvehicleFirerateNums = table.nums(self._vehicleDriverFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom)
  self._vehicleDriverSensitivityList = self:_GetVehicleSenSliderValue()
  self._helicopterDriverTPPSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Helicopter_Driver_TPP, bIsGyro)
  self._helicopterDriverFPPSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Helicopter_Driver_FPP, bIsGyro)
  self._helicopterDriverTPPFireSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Helicopter_Driver_TPP, bIsGyro)
  self._helicopterDriverFPPFireSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Helicopter_Driver_FPP, bIsGyro)
  self._helicopterZoomrateNums = table.nums(self._helicopterDriverFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom)
  self._helicopterFirerateNums = table.nums(self._helicopterDriverFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom)
  self._helicopterDriverSensitivityList = self:_GethelicopterSenSliderValue()
  self._vehiclePassengerWeaponFPPSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(false, EVehicleSensitivityMode.Vehicle_Weapon_Passenger_FPP, bIsGyro)
  self._vehiclePassengerWeaponFPPFireSensitivitySetting = self._clientVehicleSetting:GetVehicleSensitivityOuterSetting(true, EVehicleSensitivityMode.Vehicle_Weapon_Passenger_FPP, bIsGyro)
  self._passengerZoomrateNums = table.nums(self._vehiclePassengerWeaponFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom)
  self._passengerFirerateNums = table.nums(self._vehiclePassengerWeaponFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom)
  self._vehiclePassengerSensitivityList = self:_GetPassengerSenSliderValue()
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 90-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:_GetVehicleSenSliderValue]
SystemSettingVehicleGyroSensiti_truncated.GetVehicleSenSliderValue = function(self)
  local tab_SliderValue = {}
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehicleDriverTPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehicleDriverFPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehicleDriverFPPSensitivitySetting.BaseADSSensitivity * 100 - 0.5),
    min = 10,
    max = 400,
    addNum = 1,
    magnifyRate = 100,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehicleDriverTPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = true
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehicleDriverFPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = true
  })
  table.insert(tab_SliderValue, {
    val = self._vehicleDriverFPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor:Num() > 0 and math.ceil(self._vehicleDriverFPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor:Get(0) * 100 - 0.5) or 133,
    min = 0,
    max = 1000,
    addNum = 1,
    magnifyRate = 100,
    bIsFire = false
  })
  return tab_SliderValue
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetvehicleSenItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetvehicleSenItemCount = function(self)
  return #self._vehicleDriverSensitivityList
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 106-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessGvehicleSenItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessGvehicleSenItemWidget = function(self, index, widget)
  local txtTable = Module.SystemSetting.Config.Loc.VehicleSliderSensitity
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], self._vehicleDriverSensitivityList[index + 1].min, self._vehicleDriverSensitivityList[index + 1].max, self._vehicleDriverSensitivityList[index + 1].val, self._vehicleDriverSensitivityList[index + 1].addNum, self._vehicleDriverSensitivityList[index + 1].magnifyRate, index + 1, VehicleType.vehicle, nil, VehicleSettingLogic.ProcessVehicleSensitity, self._vehicleDriverSensitivityList[index + 1].bIsFire)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetvehicleZoomItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetvehicleZoomItemCount = function(self)
  return self._GvehicleZoomrateNums
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 136-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessGvehicleZoomItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessGvehicleZoomItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehicleDriverFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.vehicle, nil, VehicleSettingLogic.ProcessVehicleZoomRate, false)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetvehicleFireRateItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetvehicleFireRateItemCount = function(self)
  return self._GvehicleFirerateNums
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 169-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessGvehicleFireRateItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessGvehicleFireRateItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehicleDriverFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.vehicle, nil, VehicleSettingLogic.ProcessVehicleZoomRate, true)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 198-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:_GethelicopterSenSliderValue]
SystemSettingVehicleGyroSensiti_truncated.GethelicopterSenSliderValue = function(self)
  local tab_SliderValue = {}
  table.insert(tab_SliderValue, {
    val = math.ceil(self._helicopterDriverTPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._helicopterDriverFPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._helicopterDriverFPPSensitivitySetting.BaseADSSensitivity * 100 - 0.5),
    min = 10,
    max = 400,
    addNum = 1,
    magnifyRate = 100,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._helicopterDriverTPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = true
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._helicopterDriverFPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = true
  })
  table.insert(tab_SliderValue, {
    val = self._helicopterDriverFPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor:Num() > 0 and math.ceil(self._helicopterDriverFPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor:Get(0) * 100 - 0.5) or 111,
    min = 0,
    max = 1000,
    addNum = 1,
    magnifyRate = 100,
    bIsFire = false
  })
  return tab_SliderValue
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetHelicopterSenItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetHelicopterSenItemCount = function(self)
  return #self._helicopterDriverSensitivityList
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 214-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessHelicopterSenItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessHelicopterSenItemWidget = function(self, index, widget)
  local txtTable = Module.SystemSetting.Config.Loc.VehicleSliderSensitity
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], self._helicopterDriverSensitivityList[index + 1].min, self._helicopterDriverSensitivityList[index + 1].max, self._helicopterDriverSensitivityList[index + 1].val, self._helicopterDriverSensitivityList[index + 1].addNum, self._helicopterDriverSensitivityList[index + 1].magnifyRate, index + 1, VehicleType.helicopter, nil, VehicleSettingLogic.ProcessVehicleSensitity, self._helicopterDriverSensitivityList[index + 1].bIsFire)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetHelicopterZoomItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetHelicopterZoomItemCount = function(self)
  return self._helicopterZoomrateNums
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 243-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessHelicopterZoomItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessHelicopterZoomItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._helicopterDriverFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.helicopter, nil, VehicleSettingLogic.ProcessVehicleZoomRate, false)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetHelicopterFireRateItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetHelicopterFireRateItemCount = function(self)
  return self._helicopterFirerateNums
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 274-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessHelicopterFireRateItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessHelicopterFireRateItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._helicopterDriverFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.helicopter, nil, VehicleSettingLogic.ProcessVehicleZoomRate, true)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 301-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:_GetPassengerSenSliderValue]
SystemSettingVehicleGyroSensiti_truncated.GetPassengerSenSliderValue = function(self)
  local tab_SliderValue = {}
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehiclePassengerWeaponFPPSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehiclePassengerWeaponFPPSensitivitySetting.BaseADSSensitivity * 100 - 0.5),
    min = 10,
    max = 400,
    addNum = 1,
    magnifyRate = 100,
    bIsFire = false
  })
  table.insert(tab_SliderValue, {
    val = math.ceil(self._vehiclePassengerWeaponFPPFireSensitivitySetting.SensitivitySetting.CustomSensitivityFactor * 100 - 0.5),
    min = 1,
    max = 300,
    addNum = 1,
    magnifyRate = 1,
    bIsFire = true
  })
  table.insert(tab_SliderValue, {
    val = self._vehiclePassengerWeaponFPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor:Num() > 0 and math.ceil(self._vehiclePassengerWeaponFPPSensitivitySetting.SensitivitySetting.CustomZoomratedMDVFactor:Get(0) * 100 - 0.5) or 133,
    min = 0,
    max = 1000,
    addNum = 1,
    magnifyRate = 100,
    bIsFire = false
  })
  return tab_SliderValue
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetPassengerSenItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetPassengerSenItemCount = function(self)
  return #self._vehiclePassengerSensitivityList
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 314-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessPassengerSenItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessPassengerSenItemWidget = function(self, index, widget)
  local txtTable = Module.SystemSetting.Config.Loc.PassengerSliderSensitity
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], self._vehiclePassengerSensitivityList[index + 1].min, self._vehiclePassengerSensitivityList[index + 1].max, self._vehiclePassengerSensitivityList[index + 1].val, self._vehiclePassengerSensitivityList[index + 1].addNum, self._vehiclePassengerSensitivityList[index + 1].magnifyRate, index + 1, VehicleType.passenger, nil, VehicleSettingLogic.ProcessVehicleSensitity, self._vehiclePassengerSensitivityList[index + 1].bIsFire)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 338-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetPassengerZoomItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetPassengerZoomItemCount = function(self)
  return self._passengerZoomrateNums
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 342-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessPassengerZoomItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessPassengerZoomItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehiclePassengerWeaponFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.passenger, nil, VehicleSettingLogic.ProcessVehicleZoomRate, false)
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnGetPassengerFireRateItemCount]
SystemSettingVehicleGyroSensiti_truncated.OnGetPassengerFireRateItemCount = function(self)
  return self._passengerFirerateNums
end

-- Original source @SystemSettingVehicleGyroSensitivity.lua, lines 373-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleGyroSensiti<truncated>][string:OnPrecessPassengerFireRateItemWidget]
SystemSettingVehicleGyroSensiti_truncated.OnPrecessPassengerFireRateItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehiclePassengerWeaponFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.passenger, nil, VehicleSettingLogic.ProcessVehicleZoomRate, true)
end

return SystemSettingVehicleGyroSensiti_truncated
