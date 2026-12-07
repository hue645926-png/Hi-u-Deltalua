-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Idle
-- Debug sources: @GameFlowTransition4Idle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition4Idle = {}

-- Original source @GameFlowTransition4Idle.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Idle][string:Ctor]
GameFlowTransition4Idle.Ctor = function(self)
end

-- Original source @GameFlowTransition4Idle.lua, lines 20-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Idle][string:IsTrigger]
GameFlowTransition4Idle.IsTrigger = function(self, context)
  if context == nil then
    return
  end
  local reason = context:GetReason()
  if reason == EGameFlowDefine.EGameFlowUpdateReason.Leave then
    return true
  end
  return false
end

return GameFlowTransition4Idle
