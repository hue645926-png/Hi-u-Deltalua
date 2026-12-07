-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.CommonNPCLogic
-- Debug sources: @NPCLogicBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonNPCLogic = {}

-- Original source @NPCLogicBase.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.CommonNPCLogic][string:OnBeginPlay]
CommonNPCLogic.OnBeginPlay = function(this)
end

-- Original source @NPCLogicBase.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.CommonNPCLogic][string:OnEndPlay]
CommonNPCLogic.OnEndPlay = function()
end

-- Original source @NPCLogicBase.lua, lines 17-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.CommonNPCLogic][string:OnNPCInteract]
CommonNPCLogic.OnNPCInteract = function(wrapper)
end

-- Original source @NPCLogicBase.lua, lines 21-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.CommonNPCLogic][string:GetHudPanelByName]
CommonNPCLogic.GetHudPanelByName = function(name)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if not hudLayerController then
    return nil
  end
  return hudLayerController:GetHudByName(name)
end

-- Original source @NPCLogicBase.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.CommonNPCLogic][string:GetDeployPointPanelHandler]
CommonNPCLogic.GetDeployPointPanelHandler = function()
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if not hudLayerController then
    return nil
  end
  return hudLayerController:GetHudByName("DeployPointPanel")
end

-- Original source @NPCLogicBase.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.NPCLogics.CommonNPCLogic][string:AddMarker]
CommonNPCLogic.AddMarker = function(self, DeployPointPanel)
end

return CommonNPCLogic
