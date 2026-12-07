-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend
-- Debug sources: @GameFlowState.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowState4Game2Frontend = {}

-- Original source @GameFlowState.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:OnExit]
GameFlowState4Game2Frontend.OnExit = function(self, context)
end

-- Original source @GameFlowState.lua, lines 25-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:GetGameFlowTypeFromContext]
GameFlowState4Game2Frontend.GetGameFlowTypeFromContext = function(self, context)
  if context == nil then
    return EGameFlowDefine.EGameFlowState.Idle
  end
  return context:GetGameFlowType()
end

-- Original source @GameFlowState.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game2Frontend][string:_GetStateName]
GameFlowState4Game2Frontend.GetStateName = function(self)
  return EGameFlowDefine.ID2EGameFlowState(self._token)
end

return GameFlowState4Game2Frontend
