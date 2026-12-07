-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity
-- Debug sources: @SystemSettingVehicleSensitivity.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingVehicleSensitivity = {}

-- Original source @SystemSettingVehicleSensitivity.lua, lines 19-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:Ctor]
SystemSettingVehicleSensitivity.Ctor = function(self)
  self._wtGvehicleSenGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox", self.OnGetvehicleSenItemCount, self.OnPrecessGvehicleSenItemWidget)
  self._wtGvehicleZoomGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_1", self.OnGetvehicleZoomItemCount, self.OnPrecessGvehicleZoomItemWidget)
  self._wtGvehicleFireRateGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_2", self.OnGetvehicleFireRateItemCount, self.OnPrecessGvehicleFireRateItemWidget)
  self._wtHelicopterSenGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_3", self.OnGetHelicopterSenItemCount, self.OnPrecessHelicopterSenItemWidget)
  self._wtHelicopterZoomGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_4", self.OnGetHelicopterZoomItemCount, self.OnPrecessHelicopterZoomItemWidget)
  self._wtHelicopterFireRateGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_5", self.OnGetHelicopterFireRateItemCount, self.OnPrecessHelicopterFireRateItemWidget)
  self._wtPassengerSenGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_6", self.OnGetPassengerSenItemCount, self.OnPrecessPassengerSenItemWidget)
  self._wtPassengerZoomGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_7", self.OnGetPassengerZoomItemCount, self.OnPrecessPassengerZoomItemWidget)
  self._wtPassengerFireRateGrid = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_8", self.OnGetPassengerFireRateItemCount, self.OnPrecessPassengerFireRateItemWidget)
  self._clientVehicleSetting = ClientVehicleSetting.Get(GetWorld())
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 42-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnShowBegin]
SystemSettingVehicleSensitivity.OnShowBegin = function(self)
  self:SetSensitivitySetting(false)
  self._wtGvehicleSenGrid:RefreshAllItems()
  self._wtGvehicleZoomGrid:RefreshAllItems()
  self._wtGvehicleFireRateGrid:RefreshAllItems()
  self._wtHelicopterSenGrid:RefreshAllItems()
  self._wtHelicopterZoomGrid:RefreshAllItems()
  self._wtHelicopterFireRateGrid:RefreshAllItems()
  self._wtPassengerSenGrid:RefreshAllItems()
  self._wtPassengerZoomGrid:RefreshAllItems()
  self._wtPassengerFireRateGrid:RefreshAllItems()
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnShow]
SystemSettingVehicleSensitivity.OnShow = function(self)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 65-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:SetSensitivitySetting]
SystemSettingVehicleSensitivity.SetSensitivitySetting = function(self, bIsGyro)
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

-- Original source @SystemSettingVehicleSensitivity.lua, lines 95-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:_GetVehicleSenSliderValue]
SystemSettingVehicleSensitivity.GetVehicleSenSliderValue = function(self)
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

-- Original source @SystemSettingVehicleSensitivity.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetvehicleSenItemCount]
SystemSettingVehicleSensitivity.OnGetvehicleSenItemCount = function(self)
  return #self._vehicleDriverSensitivityList
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 111-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessGvehicleSenItemWidget]
SystemSettingVehicleSensitivity.OnPrecessGvehicleSenItemWidget = function(self, index, widget)
  local txtTable = Module.SystemSetting.Config.Loc.VehicleSliderSensitity
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], self._vehicleDriverSensitivityList[index + 1].min, self._vehicleDriverSensitivityList[index + 1].max, self._vehicleDriverSensitivityList[index + 1].val, self._vehicleDriverSensitivityList[index + 1].addNum, self._vehicleDriverSensitivityList[index + 1].magnifyRate, index + 1, VehicleType.vehicle, nil, VehicleSettingLogic.ProcessVehicleSensitity, self._vehicleDriverSensitivityList[index + 1].bIsFire)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetvehicleZoomItemCount]
SystemSettingVehicleSensitivity.OnGetvehicleZoomItemCount = function(self)
  return self._GvehicleZoomrateNums
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 141-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessGvehicleZoomItemWidget]
SystemSettingVehicleSensitivity.OnPrecessGvehicleZoomItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehicleDriverFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.vehicle, nil, VehicleSettingLogic.ProcessVehicleZoomRate, false)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetvehicleFireRateItemCount]
SystemSettingVehicleSensitivity.OnGetvehicleFireRateItemCount = function(self)
  return self._GvehicleFirerateNums
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 174-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessGvehicleFireRateItemWidget]
SystemSettingVehicleSensitivity.OnPrecessGvehicleFireRateItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehicleDriverFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.vehicle, nil, VehicleSettingLogic.ProcessVehicleZoomRate, true)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 203-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:_GethelicopterSenSliderValue]
SystemSettingVehicleSensitivity.GethelicopterSenSliderValue = function(self)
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

-- Original source @SystemSettingVehicleSensitivity.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetHelicopterSenItemCount]
SystemSettingVehicleSensitivity.OnGetHelicopterSenItemCount = function(self)
  return #self._helicopterDriverSensitivityList
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 219-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessHelicopterSenItemWidget]
SystemSettingVehicleSensitivity.OnPrecessHelicopterSenItemWidget = function(self, index, widget)
  local txtTable = Module.SystemSetting.Config.Loc.VehicleSliderSensitity
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], self._helicopterDriverSensitivityList[index + 1].min, self._helicopterDriverSensitivityList[index + 1].max, self._helicopterDriverSensitivityList[index + 1].val, self._helicopterDriverSensitivityList[index + 1].addNum, self._helicopterDriverSensitivityList[index + 1].magnifyRate, index + 1, VehicleType.helicopter, nil, VehicleSettingLogic.ProcessVehicleSensitity, self._helicopterDriverSensitivityList[index + 1].bIsFire)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetHelicopterZoomItemCount]
SystemSettingVehicleSensitivity.OnGetHelicopterZoomItemCount = function(self)
  return self._helicopterZoomrateNums
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 248-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessHelicopterZoomItemWidget]
SystemSettingVehicleSensitivity.OnPrecessHelicopterZoomItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._helicopterDriverFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.helicopter, nil, VehicleSettingLogic.ProcessVehicleZoomRate, false)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetHelicopterFireRateItemCount]
SystemSettingVehicleSensitivity.OnGetHelicopterFireRateItemCount = function(self)
  return self._helicopterFirerateNums
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 279-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessHelicopterFireRateItemWidget]
SystemSettingVehicleSensitivity.OnPrecessHelicopterFireRateItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._helicopterDriverFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.helicopter, nil, VehicleSettingLogic.ProcessVehicleZoomRate, true)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 306-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:_GetPassengerSenSliderValue]
SystemSettingVehicleSensitivity.GetPassengerSenSliderValue = function(self)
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

-- Original source @SystemSettingVehicleSensitivity.lua, lines 315-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetPassengerSenItemCount]
SystemSettingVehicleSensitivity.OnGetPassengerSenItemCount = function(self)
  return #self._vehiclePassengerSensitivityList
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 319-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessPassengerSenItemWidget]
SystemSettingVehicleSensitivity.OnPrecessPassengerSenItemWidget = function(self, index, widget)
  local txtTable = Module.SystemSetting.Config.Loc.PassengerSliderSensitity
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], self._vehiclePassengerSensitivityList[index + 1].min, self._vehiclePassengerSensitivityList[index + 1].max, self._vehiclePassengerSensitivityList[index + 1].val, self._vehiclePassengerSensitivityList[index + 1].addNum, self._vehiclePassengerSensitivityList[index + 1].magnifyRate, index + 1, VehicleType.passenger, nil, VehicleSettingLogic.ProcessVehicleSensitity, self._vehiclePassengerSensitivityList[index + 1].bIsFire)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetPassengerZoomItemCount]
SystemSettingVehicleSensitivity.OnGetPassengerZoomItemCount = function(self)
  return self._passengerZoomrateNums
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 347-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessPassengerZoomItemWidget]
SystemSettingVehicleSensitivity.OnPrecessPassengerZoomItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehiclePassengerWeaponFPPSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.passenger, nil, VehicleSettingLogic.ProcessVehicleZoomRate, false)
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnGetPassengerFireRateItemCount]
SystemSettingVehicleSensitivity.OnGetPassengerFireRateItemCount = function(self)
  return self._passengerFirerateNums
end

-- Original source @SystemSettingVehicleSensitivity.lua, lines 378-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleSensitivity][string:OnPrecessPassengerFireRateItemWidget]
SystemSettingVehicleSensitivity.OnPrecessPassengerFireRateItemWidget = function(self, index, widget)
  if 4 <= index then
    return
  end
  local txtTable = Module.SystemSetting.Config.Loc.VehicleRate
  widget:SetIsGroy(self._bIsGyro)
  widget:InitGlobalSensitivitySlider(txtTable[index + 1], 1, 300, self._vehiclePassengerWeaponFPPFireSensitivitySetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(index), 1, 1, index, VehicleType.passenger, nil, VehicleSettingLogic.ProcessVehicleZoomRate, true)
end

return SystemSettingVehicleSensitivity
