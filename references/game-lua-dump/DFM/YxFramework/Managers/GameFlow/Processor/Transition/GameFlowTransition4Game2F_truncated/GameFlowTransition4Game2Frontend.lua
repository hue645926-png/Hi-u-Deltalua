-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Game2F<truncated>
-- Debug sources: @GameFlowTransition4Game2Frontend.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition4Game2F_truncated = {}

-- Original source @GameFlowTransition4Game2Frontend.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Game2F<truncated>][string:Ctor]
GameFlowTransition4Game2F_truncated.Ctor = function(self)
end

-- Original source @GameFlowTransition4Game2Frontend.lua, lines 18-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Game2F<truncated>][string:OnInitialize]
GameFlowTransition4Game2F_truncated.OnInitialize = function(self)
  self:AddWhiteList(EGameFlowStageType.GameToLobby)
  self:AddWhiteList(EGameFlowStageType.BattleFieldToSafeHouse)
  self:AddWhiteList(EGameFlowStageType.GameToSafeHouse)
  self:AddWhiteList(EGameFlowStageType.IntroToSafeHouse)
  self:AddWhiteList(EGameFlowStageType.GameToLobbyBHD)
  self:AddWhiteList(EGameFlowStageType.GameToLobbySOLChallenge)
end

return GameFlowTransition4Game2F_truncated
