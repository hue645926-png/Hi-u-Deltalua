-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>
-- Debug sources: @PlayerReturnModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnMilestoneP_truncated = {}

-- Original source @PlayerReturnModule_OS.lua, lines 272-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.MainPanel.Tasks.PlayerReturnMilestoneP<truncated>][string:_OnChooseFinalReward]
PlayerReturnMilestoneP_truncated.OnChooseFinalReward = function(self)
  ReflowTraceStack("Milestone.ChooseFinalReward")
  return _origChooseFinalReward(self)
end

return PlayerReturnMilestoneP_truncated
