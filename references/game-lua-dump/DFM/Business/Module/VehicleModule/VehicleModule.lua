-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.VehicleModule
-- Debug sources: @VehicleModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleModule = {}

-- Original source @VehicleModule.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OnInitModule]
VehicleModule.OnInitModule = function(self)
end

-- Original source @VehicleModule.lua, lines 39-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OnSubStageChangeLeave]
VehicleModule.OnSubStageChangeLeave = function(self, preSubStageType)
  if preSubStageType ~= ESubStage.HallVehicle then
    return
  end
  self:RemoveLuaEvent(Facade.UIManager.Events.evtPostProcessStackUIChanged, self)
  self:_OnProcessModuleLeave()
end

-- Original source @VehicleModule.lua, lines 48-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OnSubStageChangeEnter]
VehicleModule.OnSubStageChangeEnter = function(self, curSubStageType)
  if curSubStageType ~= ESubStage.HallVehicle then
    return
  end
  self:AddLuaEvent(Facade.UIManager.Events.evtPostProcessStackUIChanged, self._OnProcessModuleEnter, self)
end

-- Original source @VehicleModule.lua, lines 55-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OnGameFlowChangeLeave]
VehicleModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @VehicleModule.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OnLoadingLogin2Frontend]
VehicleModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  VehiclePreloadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @VehicleModule.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OnLoadingGame2Frontend]
VehicleModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  VehiclePreloadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @VehicleModule.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OnLoadingFrontend2Game]
VehicleModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  VehiclePreloadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @VehicleModule.lua, lines 77-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OpenStackUIWithParam]
VehicleModule.OpenStackUIWithParam = function(self, uiID, uiParam)
  local bColudChangeVehicle = VehicleUIContextLogic.IsCouldChangeVehicle(uiParam)
  if not bColudChangeVehicle then
    return
  end
  Facade.UIManager:AsyncShowUI(uiID, nil, nil, uiParam)
end

-- Original source @VehicleModule.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OpenMainUI]
VehicleModule.OpenMainUI = function(self, uiParam)
  VehicleMainLogic.OpenMainUI(uiParam)
end

-- Original source @VehicleModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:OpenInspectorMainUI]
VehicleModule.OpenInspectorMainUI = function(self, uiParam)
  VehicleInspectorLogic.OpenMainUI(uiParam)
end

-- Original source @VehicleModule.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:SetParentRootByActorId]
VehicleModule.SetParentRootByActorId = function(self, iActorId)
  VehicleUIContextLogic.SetParentRootByActorId(iActorId)
end

-- Original source @VehicleModule.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:LoadVehicleFromSkinID]
VehicleModule.LoadVehicleFromSkinID = function(self, iItemID, iActorId)
  VehicleUIContextLogic.LoadVehicleFromSkinID(iItemID, iActorId)
end

-- Original source @VehicleModule.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:ProcessDisposeByActorID]
VehicleModule.ProcessDisposeByActorID = function(self, iActorId)
  VehicleUIContextLogic.ProcessDisposeByActorID(iActorId)
end

-- Original source @VehicleModule.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:LoadStandardVehicleFromVehicleID]
VehicleModule.LoadStandardVehicleFromVehicleID = function(self, iVehicleID, iActorId)
  VehicleUIContextLogic.LoadStandardVehicleFromVehicleID(iVehicleID, iActorId)
end

-- Original source @VehicleModule.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:IsCouldChangeVehicleByPak]
VehicleModule.IsCouldChangeVehicleByPak = function(self, bDownloadPak)
  return VehicleUIContextLogic.IsCouldChangeVehicleByPak(bDownloadPak)
end

-- Original source @VehicleModule.lua, lines 119-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:IsDownloadedVehiclePak]
VehicleModule.IsDownloadedVehiclePak = function(self, vehicleItemID, bIsDefaultDownLoaded)
  bIsDefaultDownLoaded = setdefault(bIsDefaultDownLoaded, true)
  local mainType = ItemHelperTool.GetMainTypeById(vehicleItemID)
  local bIsVehicle = mainType == EItemType.Vehicle
  local bIsVehicleSkin = mainType == EItemType.VehicleSkin
  if not bIsVehicle and not bIsVehicleSkin then
    return bIsDefaultDownLoaded
  end
  local pakCategory
  if bIsVehicle then
    pakCategory = Module.ExpansionPackCoordinator:GetDownloadCategary(vehicleItemID)
  elseif bIsVehicleSkin then
    pakCategory = Module.ExpansionPackCoordinator:GetDownloadCategary(vehicleItemID)
  end
  local bIsDownLoaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(pakCategory)
  return bIsDownLoaded
end

-- Original source @VehicleModule.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:_OnProcessModuleEnter]
VehicleModule.OnProcessModuleEnter = function(self)
  VehicleEnvironmentLogic.Enable()
end

-- Original source @VehicleModule.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:_OnProcessModuleLeave]
VehicleModule.OnProcessModuleLeave = function(self)
  VehicleEnvironmentLogic.Disable()
end

-- Original source @VehicleModule.lua, lines 150-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleModule][string:SetQualityEnv]
VehicleModule.SetQualityEnv = function(self, id)
  local quality = ItemHelperTool.GetQualityTypeById(id)
  local data = EVehicleQualityColor[quality]
  if data then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "SetScalarParameterValue", "MandeerEmissiveIntensity", data.Brightness)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "SetVectorParameterValue", "MandeerEmissiveColor", data.Color)
    if IsHD() and data.Light then
      LightUtil.ActiveLightGroup(data.Light)
    end
  end
end

return VehicleModule
