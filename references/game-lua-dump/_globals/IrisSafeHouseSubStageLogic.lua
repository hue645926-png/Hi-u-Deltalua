-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @IrisSafeHouseSubStageLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseSubStageLogic = {}

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 54-56.
-- First live path: PRIMARY.debug.registry[number:2775].<upvalue:log>
IrisSafeHouseSubStageLogic.log = function(...)
  loginfo("IrisSafeHouseSubStageLogic", ...)
end

-- Original source @IrisSafeHouseSubStageLogic.lua, lines 401-411.
-- First live path: PRIMARY.debug.registry[number:2775]
IrisSafeHouseSubStageLogic.IrisSafeHouseSubStageLogic = function(world)
  local worldName = UKismetSystemLibrary.GetObjectName(world)
  if worldName == "Iris_Entry" then
    local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if table.contains(IrisSafeHouseConfig.GameFlows2DisableWorldComposition, currentGameFlow) then
      log("UpdateEnableWorldCompositionAtWorldInit trigger disable world composition", worldName, currentGameFlow)
      IrisSafeHouseSubStageLogic.UpdateEnableWorldComposition(false)
    end
  else
  end
end

return IrisSafeHouseSubStageLogic
