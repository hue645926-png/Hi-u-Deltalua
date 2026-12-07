-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIManager_RuleLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_RuleLogic = {}

-- Original source @UIManager_RuleLogic.lua, lines 280-291.
-- First live path: PRIMARY._G[string:__DebugOnly_LayerRuleChangeReasonName]
UIManager_RuleLogic.DebugOnly_LayerRuleChangeReasonName = function(eLayerRuleChangeReason)
  if eLayerRuleChangeReason == ELayerRuleChangeReason.Superuser then
    return "ELayerRuleChangeReason.Superuser"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.ProcessSleeping then
    return "ELayerRuleChangeReason.ProcessSleeping"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.ProtoWaiting then
    return "ELayerRuleChangeReason.ProtoWaiting"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.GMCommand then
    return "ELayerRuleChangeReason.GMCommand"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.GuideProcessing then
    return "ELayerRuleChangeReason.GuideProcessing"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.StackPush then
    return "ELayerRuleChangeReason.StackPush"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.StackPop then
    return "ELayerRuleChangeReason.StackPop"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.PopFullScreen then
    return "ELayerRuleChangeReason.PopFullScreen"
  end
  if eLayerRuleChangeReason == ELayerRuleChangeReason.BusinessPending then
    return "ELayerRuleChangeReason.BusinessPending"
  end
  return tostring(eLayerRuleChangeReason)
end

return UIManager_RuleLogic
