-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ResScalingUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResScalingUtil = {}

-- Original source @ResScalingUtil.lua, lines 13-18.
-- First live path: PRIMARY._G[string:ResScalingUtil][string:ConvertMbFromByte]
ResScalingUtil.ResScalingUtil_ConvertMbFromByte = function(byteData)
  if type(byteData) == "number" then
    return byteData / (OrdinalNum * OrdinalNum)
  end
  return 0
end

-- Original source @ResScalingUtil.lua, lines 20-25.
-- First live path: PRIMARY._G[string:ResScalingUtil][string:ConvertByteFromMb]
ResScalingUtil.ResScalingUtil_ConvertByteFromMb = function(mbData)
  if type(mbData) == "number" then
    return mbData * (OrdinalNum * OrdinalNum)
  end
  return 0
end

return ResScalingUtil
