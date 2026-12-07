-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Fronte<truncated>
-- Debug sources: @GameFlowTransition4Frontend.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition4Fronte_truncated = {}

-- Original source @GameFlowTransition4Frontend.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Fronte<truncated>][string:Ctor]
GameFlowTransition4Fronte_truncated.Ctor = function(self)
end

-- Original source @GameFlowTransition4Frontend.lua, lines 18-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Fronte<truncated>][string:OnInitialize]
GameFlowTransition4Fronte_truncated.OnInitialize = function(self)
  self:AddWhiteList(EGameFlowStageType.Lobby)
  self:AddWhiteList(EGameFlowStageType.SafeHouse)
  self:AddWhiteList(EGameFlowStageType.ModeHall)
  self:AddWhiteList(EGameFlowStageType.LobbyBHD)
  self:AddWhiteList(EGameFlowStageType.LobbySOLChallenge)
end

return GameFlowTransition4Fronte_truncated
