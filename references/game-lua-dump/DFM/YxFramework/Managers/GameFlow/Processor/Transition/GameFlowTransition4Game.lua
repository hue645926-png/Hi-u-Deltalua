-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Game
-- Debug sources: @GameFlowTransition4Game.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition4Game = {}

-- Original source @GameFlowTransition4Game.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Game][string:Ctor]
GameFlowTransition4Game.Ctor = function(self)
end

-- Original source @GameFlowTransition4Game.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Game][string:OnInitialize]
GameFlowTransition4Game.OnInitialize = function(self)
  self:AddWhiteList(EGameFlowStageType.Game)
end

return GameFlowTransition4Game
