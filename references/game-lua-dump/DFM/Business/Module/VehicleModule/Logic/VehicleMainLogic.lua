-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Logic.VehicleMainLogic
-- Debug sources: @VehicleMainLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleMainLogic = {}

-- Original source @VehicleMainLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehicleMainLogic][string:OpenMainUI]
VehicleMainLogic.OpenMainUI = function(uiParam)
  Module.Vehicle:OpenStackUIWithParam(UIName2ID.VehicleMainView, uiParam)
end

return VehicleMainLogic
