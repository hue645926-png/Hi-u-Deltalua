-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Login
-- Debug sources: @GameFlowTransition4Login.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition4Login = {}

-- Original source @GameFlowTransition4Login.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Login][string:Ctor]
GameFlowTransition4Login.Ctor = function(self)
end

-- Original source @GameFlowTransition4Login.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Login][string:OnInitialize]
GameFlowTransition4Login.OnInitialize = function(self)
  self:AddWhiteList(EGameFlowStageType.Login)
end

return GameFlowTransition4Login
