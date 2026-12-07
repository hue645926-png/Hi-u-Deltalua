-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Logic.VehiclePreloadLogic
-- Debug sources: @VehiclePreLoadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehiclePreloadLogic = {}

-- Original source @VehiclePreLoadLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehiclePreloadLogic][string:OnLoadingGame2FrontendProcess]
VehiclePreloadLogic.OnLoadingGame2FrontendProcess = function()
  VehiclePreloadLogic.OnLoadingToFrontEndProcess()
end

-- Original source @VehiclePreLoadLogic.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehiclePreloadLogic][string:OnLoadingToFrontEndProcess]
VehiclePreloadLogic.OnLoadingToFrontEndProcess = function()
  local list = {
    UIName2ID.VehicleMainView,
    UIName2ID.VehiclePartMainView,
    UIName2ID.VehicleSkinMainView
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(list)
end

-- Original source @VehiclePreLoadLogic.lua, lines 28-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Logic.VehiclePreloadLogic][string:OnLoadingFrontend2GameProcess]
VehiclePreloadLogic.OnLoadingFrontend2GameProcess = function()
  local vehicleFrontendSubsystemInst = VehicleUIContextLogic.GetUVehicleFrontendSubsystem()
  local bIsValid = isvalid(vehicleFrontendSubsystemInst)
  if not bIsValid then
    logerror("VehiclePreloadLogic.OnLoadingFrontend2GameProcess vehicleFrontendSubsystemInst is nil")
    return
  end
  vehicleFrontendSubsystemInst:ProcessDispose()
end

return VehiclePreloadLogic
