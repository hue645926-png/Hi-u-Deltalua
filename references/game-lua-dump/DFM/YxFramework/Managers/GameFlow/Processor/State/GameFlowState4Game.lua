-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game
-- Debug sources: @GameFlowState4Game.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowState4Game = {}

-- Original source @GameFlowState4Game.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game][string:Ctor]
GameFlowState4Game.Ctor = function(self)
end

-- Original source @GameFlowState4Game.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Game][string:OnEnter]
GameFlowState4Game.OnEnter = function(self, context)
  LuaGlobalEvents.evtGameFlowState4GameEnter:Invoke()
end

return GameFlowState4Game
