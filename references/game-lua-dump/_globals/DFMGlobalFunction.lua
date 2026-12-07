-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFMGlobalFunction.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFMGlobalFunction = {}

-- Original source @DFMGlobalFunction.lua, lines 3-6.
-- First live path: PRIMARY._G[string:GetGid]
DFMGlobalFunction.GetGid = function()
  Gid = Gid + 1
  return Gid
end

-- Original source @DFMGlobalFunction.lua, lines 11-24.
-- First live path: PRIMARY._G[string:GreaterThanBetweenUInt64s]
DFMGlobalFunction.GreaterThanBetweenUInt64s = function(a, b)
  if a == b then
    return false
  end
  if a < 0 and 0 < b then
    return true
  end
  if 0 < a and b < 0 then
    return false
  end
  return b < a
end

return DFMGlobalFunction
