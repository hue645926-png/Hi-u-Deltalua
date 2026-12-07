-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Loading2Frontend
-- Debug sources: @GameFlowState4Loading2Frontend.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowState4Loading2Frontend = {}

-- Original source @GameFlowState4Loading2Frontend.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Loading2Frontend][string:Ctor]
GameFlowState4Loading2Frontend.Ctor = function(self)
end

-- Original source @GameFlowState4Loading2Frontend.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Loading2Frontend][string:OnEnter]
GameFlowState4Loading2Frontend.OnEnter = function(self, context)
  local gameFlowType = self:GetGameFlowTypeFromContext(context)
  LuaGlobalEvents.evtOnLoadingBeforeChange:Invoke(gameFlowType, context)
  LuaGlobalEvents.evtGameFlowState4Loading2Frontend:Invoke()
  LuaGlobalEvents.evtGameFlowState4Loading2FrontendPostProcess:Invoke()
end

return GameFlowState4Loading2Frontend
