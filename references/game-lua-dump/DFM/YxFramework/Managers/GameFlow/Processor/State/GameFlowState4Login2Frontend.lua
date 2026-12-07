-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Login2Frontend
-- Debug sources: @GameFlowState4Login2Frontend.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowState4Login2Frontend = {}

-- Original source @GameFlowState4Login2Frontend.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Login2Frontend][string:Ctor]
GameFlowState4Login2Frontend.Ctor = function(self)
end

-- Original source @GameFlowState4Login2Frontend.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.State.GameFlowState4Login2Frontend][string:OnEnter]
GameFlowState4Login2Frontend.OnEnter = function(self, context)
  self:Super().OnEnter(self, context)
  LuaGlobalEvents.evtOnLoadingLogin2Frontend:Invoke(context:GetGameFlowType(), context)
end

return GameFlowState4Login2Frontend
