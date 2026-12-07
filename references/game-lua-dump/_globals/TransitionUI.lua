-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TransitionUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TransitionUI = {}

-- Original source @TransitionUI.lua, lines 95-105.
-- First live path: PRIMARY._G[string:__DebugOnly_TransitionReasonName]
TransitionUI.DebugOnly_TransitionReasonName = function(eTransitionChangeReason)
  if eTransitionChangeReason == ETransitionChangeReason.FrameRoot then
    return "ETransitionChangeReason.FrameRoot"
  end
  if eTransitionChangeReason == ETransitionChangeReason.ProcessSleeping then
    return "ETransitionChangeReason.ProcessSleeping"
  end
  if eTransitionChangeReason == ETransitionChangeReason.ProtoWaiting then
    return "ETransitionChangeReason.ProtoWaiting"
  end
  if eTransitionChangeReason == ETransitionChangeReason.BatchOperating then
    return "ETransitionChangeReason.BatchOperating"
  end
  if eTransitionChangeReason == ETransitionChangeReason.AssetLoading then
    return "ETransitionChangeReason.AssetLoading"
  end
  if eTransitionChangeReason == ETransitionChangeReason.UIProducing then
    return "ETransitionChangeReason.UIProducing"
  end
  if eTransitionChangeReason == ETransitionChangeReason.AnimPlaying then
    return "ETransitionChangeReason.AnimPlaying"
  end
  if eTransitionChangeReason == ETransitionChangeReason.BusinessPending then
    return "ETransitionChangeReason.BusinessPending"
  end
  return tostring(eTransitionChangeReason)
end

return TransitionUI
