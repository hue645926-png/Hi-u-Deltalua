-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Data.VehicleUIContextFrontend
-- Debug sources: @VehicleUIContextFrontend.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleUIContextFrontend = {}

-- Original source @VehicleUIContextFrontend.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContextFrontend][string:Ctor]
VehicleUIContextFrontend.Ctor = function(self)
  self._vehicleContext = nil
end

-- Original source @VehicleUIContextFrontend.lua, lines 20-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContextFrontend][string:SetVehicleFrontendContext]
VehicleUIContextFrontend.SetVehicleFrontendContext = function(self, vehicleInfo)
  if isinvalid(vehicleInfo) then
    VehicleHelperTool.ClearTree(self._vehicleContext)
    return
  end
  self._vehicleContext = VehicleHelperTool.Vehicle_To_Context(vehicleInfo, self._vehicleContext)
end

-- Original source @VehicleUIContextFrontend.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContextFrontend][string:GetVehicleFrontendContext]
VehicleUIContextFrontend.GetVehicleFrontendContext = function(self)
  return self._vehicleContext
end

return VehicleUIContextFrontend
