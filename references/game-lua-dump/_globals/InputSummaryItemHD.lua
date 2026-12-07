-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @InputSummaryItemHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputSummaryItemHD = {}

-- Original source @InputSummaryItemHD.lua, lines 55-59.
-- First live path: PRIMARY.debug.registry[number:23483]
InputSummaryItemHD.InputSummaryItemHD = function(self)
  if self.eventProxy then
    self.eventProxy()
  end
end

return InputSummaryItemHD
