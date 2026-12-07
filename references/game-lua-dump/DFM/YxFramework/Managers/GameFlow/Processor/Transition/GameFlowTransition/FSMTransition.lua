-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition
-- Debug sources: @FSMTransition.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition = {}

-- Original source @FSMTransition.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:SetTarget]
GameFlowTransition.SetTarget = function(self, target)
  self._target = target
end

-- Original source @FSMTransition.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:GetTarget]
GameFlowTransition.GetTarget = function(self)
  return self._target
end

-- Original source @FSMTransition.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition][string:GetToken]
GameFlowTransition.GetToken = function(self)
  return self._token
end

return GameFlowTransition
