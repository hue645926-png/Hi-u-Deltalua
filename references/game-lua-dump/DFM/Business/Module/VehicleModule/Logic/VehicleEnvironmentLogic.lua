-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Logic.VehicleEnvironmentLogic
-- Debug sources: @VehicleEnvironmentLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleEnvironmentLogic = {}

-- Original source @VehicleEnvironmentLogic.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleEnvironmentLogic][string:Enable]
VehicleEnvironmentLogic.Enable = function()
  Module.Vehicle:ProcessDisposeByActorID(1)
end

-- Original source @VehicleEnvironmentLogic.lua, lines 15-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleEnvironmentLogic][string:Disable]
VehicleEnvironmentLogic.Disable = function()
  VehicleEnvironmentLogic.DisposeFrontendActor()
  VehicleEnvironmentLogic.EnvironmentDataReset()
end

-- Original source @VehicleEnvironmentLogic.lua, lines 20-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleEnvironmentLogic][string:DisposeFrontendActor]
VehicleEnvironmentLogic.DisposeFrontendActor = function()
  local vehicleFrontendSubsystemInst = VehicleEnvironmentLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    logerror("VehicleEnvironmentLogic.DisposeFrontendActor vehicleFrontendSubsystemInst is nil")
    return
  end
  vehicleFrontendSubsystemInst:DisposeFrontendActor()
end

-- Original source @VehicleEnvironmentLogic.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleEnvironmentLogic][string:EnvironmentDataReset]
VehicleEnvironmentLogic.EnvironmentDataReset = function()
  local enviromentData = VehicleEnvironmentLogic.GetEnvironmentData()
  enviromentData:Reset()
end

-- Original source @VehicleEnvironmentLogic.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleEnvironmentLogic][string:GetUVehicleFrontendSubsystem]
VehicleEnvironmentLogic.GetUVehicleFrontendSubsystem = function()
  return UVehicleFrontendSubsystem.Get()
end

-- Original source @VehicleEnvironmentLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleEnvironmentLogic][string:GetEnvironmentData]
VehicleEnvironmentLogic.GetEnvironmentData = function()
  return Module.Vehicle.Field:GetEnvironmentData()
end

return VehicleEnvironmentLogic
