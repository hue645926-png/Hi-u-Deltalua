-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InputMonitor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputMonitor = {}

-- Original source @InputMonitor.lua, lines 107-118.
-- First live path: PRIMARY._G[string:__DebugOnly_InputChangeReasonName]
InputMonitor.DebugOnly_InputChangeReasonName = function(eInputChangeReason)
  if eInputChangeReason == EInputChangeReason.FrameRoot then
    return "EInputChangeReason.FrameRoot"
  end
  if eInputChangeReason == EInputChangeReason.ProcessSleeping then
    return "EInputChangeReason.ProcessSleeping"
  end
  if eInputChangeReason == EInputChangeReason.ProtoWaiting then
    return "EInputChangeReason.ProtoWaiting"
  end
  if eInputChangeReason == EInputChangeReason.BatchOperating then
    return "EInputChangeReason.BatchOperating"
  end
  if eInputChangeReason == EInputChangeReason.AssetLoading then
    return "EInputChangeReason.AssetLoading"
  end
  if eInputChangeReason == EInputChangeReason.UIProducing then
    return "EInputChangeReason.UIProducing"
  end
  if eInputChangeReason == EInputChangeReason.AnimPlaying then
    return "EInputChangeReason.AnimPlaying"
  end
  if eInputChangeReason == EInputChangeReason.BusinessPending then
    return "EInputChangeReason.BusinessPending"
  end
  return tostring(eInputChangeReason)
end

return InputMonitor
