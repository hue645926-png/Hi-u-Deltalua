-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Frontend2Game
-- Debug sources: @GameFlowState4Frontend2Game.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowState4Frontend2Game = {}

-- Original source @GameFlowState4Frontend2Game.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Frontend2Game][string:Ctor]
GameFlowState4Frontend2Game.Ctor = function(self)
end

-- Original source @GameFlowState4Frontend2Game.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Frontend2Game][string:OnEnter]
GameFlowState4Frontend2Game.OnEnter = function(self, context)
  local gameFlowType = self:GetGameFlowTypeFromContext(context)
  LuaGlobalEvents.evtOnLoadingBeforeChange:Invoke(gameFlowType, context)
  LuaGlobalEvents.evtOnLoadingFrontend2Game:Invoke(gameFlowType, context)
  LuaGlobalEvents.evtOnLoadingFrontend2GamePostProcess:Invoke(gameFlowType, context)
end

return GameFlowState4Frontend2Game
