-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InGameModule.Logic.InGameSubStageLogic
-- Debug sources: @InGameSubStageLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameSubStageLogic = {}

-- Original source @InGameSubStageLogic.lua, lines 9-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameSubStageLogic][string:OnEnterGameSubStageProcess]
InGameSubStageLogic.OnEnterGameSubStageProcess = function()
  local world = GetWorld()
  if not isvalid(world) then
    return
  end
  local worldComposition = world.WorldComposition
  if worldComposition then
    worldComposition:SetWorldCompositionStreamingEnable(true)
  end
  LightUtil.SetMiniWorld(false)
  local localCtrl = UGameplayStatics.GetPlayerController(world, 0)
  if localCtrl then
    local EViewTargetBlendFunction = import("EViewTargetBlendFunction")
    if localCtrl and localCtrl.ClientSinpleSetViewTargetWithBlend then
      localCtrl:ClientSinpleSetViewTargetWithBlend(localCtrl:GetPawn(), 0, EViewTargetBlendFunction.VTBlend_Linear, 0, false)
    end
  end
end

-- Original source @InGameSubStageLogic.lua, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InGameModule.Logic.InGameSubStageLogic][string:OnLeaveGameSubStageProcess]
InGameSubStageLogic.OnLeaveGameSubStageProcess = function()
  local world = GetWorld()
  if not isvalid(world) then
    return
  end
  local worldComposition = world.WorldComposition
  if worldComposition then
    worldComposition:SetWorldCompositionStreamingEnable(false)
  end
end

return InGameSubStageLogic
