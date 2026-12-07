-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonBarInputLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarInputLogic = {}

-- Original source @CommonBarInputLogic.lua, lines 38-40.
-- First live path: PRIMARY._G[string:gBackConfirmWindowShow]
CommonBarInputLogic.gBackConfirmWindowShow = function(bBackConfirmWindowShow)
end

-- Original source @CommonBarInputLogic.lua, lines 43-45.
-- First live path: PRIMARY._G[string:gForceSetMemoryGuardedMB]
CommonBarInputLogic.gForceSetMemoryGuardedMB = function(memoryGuardedMB)
  memoryGuardedMBForceSet = tonumber(memoryGuardedMB)
end

return CommonBarInputLogic
