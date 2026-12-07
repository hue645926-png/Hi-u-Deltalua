-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MossAIHead.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossAIHead = {}

-- Original source @MossAIHead.lua, lines 22-26.
-- First live path: PRIMARY.debug.registry[number:24557]
MossAIHead.MossAIHead = function(self)
  if self._fClickCallback and self._caller then
    self._fClickCallback(self._caller, self._mossAI)
  end
end

return MossAIHead
