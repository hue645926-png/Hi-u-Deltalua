-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.DiscoveryModule.DiscoveryModule
-- Debug sources: @DiscoveryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DiscoveryModule = {}

-- Original source @DiscoveryModule.lua, lines 11-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscoveryModule.DiscoveryModule][string:OnGameFlowChangeEnter]
DiscoveryModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Discovery then
    loginfo("[ GameFlow Debug ] *******  DiscoveryModule:OnGameFlowChangeEnter-----------DiscoveryStage")
    DiscoveryLogic.OnEnterDiscoveryProcess()
  end
end

-- Original source @DiscoveryModule.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.DiscoveryModule.DiscoveryModule][string:OnGameFlowChangeLeave]
DiscoveryModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Discovery then
    loginfo("[ GameFlow Debug ] *******  DiscoveryModule:OnGameFlowChangeLeave-----------DiscoveryStage")
  end
end

return DiscoveryModule
