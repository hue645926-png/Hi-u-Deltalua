-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonWidgetLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonWidgetLogic = {}

-- Original source @CommonWidgetLogic.lua, lines 99-103.
-- First live path: PRIMARY.debug.registry[number:22689]
CommonWidgetLogic.CommonWidgetLogic = function(buttonID)
  if 0 < buttonID then
    LogAnalysisTool.SignButtonClicked(buttonID)
  end
end

return CommonWidgetLogic
