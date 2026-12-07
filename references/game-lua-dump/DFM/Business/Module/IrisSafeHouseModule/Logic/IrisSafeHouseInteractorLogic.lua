-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseInteractorLogic
-- Debug sources: @IrisSafeHouseInteractorLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseInteractorLogic = {}

-- Original source @IrisSafeHouseInteractorLogic.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseInteractorLogic][string:AddListener]
IrisSafeHouseInteractorLogic.AddListener = function()
  Logic.RemoveListener()
  Module.IrisSafeHouse.Config.evtSafeHouseInteractorCreate:AddListener(Logic._OnSafeHouseInteractorCreate)
  Module.IrisSafeHouse.Config.evtSafeHouseInteractorDestroy:AddListener(Logic._OnSafeHouseInteractorDestroy)
  Facade.UIManager.Events.evtHUDUICreated:AddListener(Logic._OnHUDUICreated)
end

-- Original source @IrisSafeHouseInteractorLogic.lua, lines 16-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseInteractorLogic][string:RemoveListener]
IrisSafeHouseInteractorLogic.RemoveListener = function()
  Module.IrisSafeHouse.Config.evtSafeHouseInteractorCreate:RemoveListener(Logic._OnSafeHouseInteractorCreate)
  Module.IrisSafeHouse.Config.evtSafeHouseInteractorDestroy:RemoveListener(Logic._OnSafeHouseInteractorDestroy)
  Facade.UIManager.Events.evtHUDUICreated:RemoveListener(Logic._OnHUDUICreated)
end

-- Original source @IrisSafeHouseInteractorLogic.lua, lines 22-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseInteractorLogic][string:_OnSafeHouseInteractorCreate]
IrisSafeHouseInteractorLogic.OnSafeHouseInteractorCreate = function(interactorCmp)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if not hudLayerController then
    return
  end
  local markPanel = hudLayerController:GetHudByName("DeployPointPanel")
  if markPanel then
    interactorCmp:AddMarker(markPanel)
  end
end

-- Original source @IrisSafeHouseInteractorLogic.lua, lines 33-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseInteractorLogic][string:_OnSafeHouseInteractorDestroy]
IrisSafeHouseInteractorLogic.OnSafeHouseInteractorDestroy = function(interactorCmp)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if not hudLayerController then
    return
  end
  local markPanel = hudLayerController:GetHudByName("DeployPointPanel")
  if markPanel then
    interactorCmp:RemoveMarker(markPanel)
  end
end

-- Original source @IrisSafeHouseInteractorLogic.lua, lines 44-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseInteractorLogic][string:_OnHUDUICreated]
IrisSafeHouseInteractorLogic.OnHUDUICreated = function(hudName, uiIns)
  if hudName == "DeployPointPanel" then
    local interactors = Module.IrisSafeHouse.Field:GetInteractors()
    for interactorCmp, _ in pairs(interactors) do
      interactorCmp:AddMarker(uiIns)
    end
  end
end

return IrisSafeHouseInteractorLogic
