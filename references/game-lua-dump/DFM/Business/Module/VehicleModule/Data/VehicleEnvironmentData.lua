-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Data.VehicleEnvironmentData
-- Debug sources: @VehicleEnvironmentData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleEnvironmentData = {}

-- Original source @VehicleEnvironmentData.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleEnvironmentData][string:Reset]
VehicleEnvironmentData.Reset = function(self)
  self._vehicleActor = nil
  self._cameraActor = nil
end

-- Original source @VehicleEnvironmentData.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleEnvironmentData][string:SetVehicleActor]
VehicleEnvironmentData.SetVehicleActor = function(self, vehicleActor)
  self._vehicleActor = vehicleActor
end

-- Original source @VehicleEnvironmentData.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleEnvironmentData][string:SetCameraActor]
VehicleEnvironmentData.SetCameraActor = function(self, cameraActor)
  self._cameraActor = cameraActor
end

-- Original source @VehicleEnvironmentData.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleEnvironmentData][string:GetVehicleActor]
VehicleEnvironmentData.GetVehicleActor = function(self)
  return self._vehicleActor
end

-- Original source @VehicleEnvironmentData.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleEnvironmentData][string:GetCameraActor]
VehicleEnvironmentData.GetCameraActor = function(self)
  return self._cameraActor
end

return VehicleEnvironmentData
