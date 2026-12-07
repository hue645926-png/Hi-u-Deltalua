-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Login2<truncated>
-- Debug sources: @GameFlowTransition4Login2Frontend.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameFlowTransition4Login2_truncated = {}

-- Original source @GameFlowTransition4Login2Frontend.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Login2<truncated>][string:Ctor]
GameFlowTransition4Login2_truncated.Ctor = function(self)
end

-- Original source @GameFlowTransition4Login2Frontend.lua, lines 18-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.Processor.Transition.GameFlowTransition4Login2<truncated>][string:OnInitialize]
GameFlowTransition4Login2_truncated.OnInitialize = function(self)
  self:AddWhiteList(EGameFlowStageType.LoginToLobby)
  self:AddWhiteList(EGameFlowStageType.LoginToModeHall)
  self:AddWhiteList(EGameFlowStageType.LoginToBattleField)
  self:AddWhiteList(EGameFlowStageType.LoginToSafeHouse)
  self:AddWhiteList(EGameFlowStageType.LoginToLobbyBHD)
  self:AddWhiteList(EGameFlowStageType.LoginToIntro)
end

return GameFlowTransition4Login2_truncated
