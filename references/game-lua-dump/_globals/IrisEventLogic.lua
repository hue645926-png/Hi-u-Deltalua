-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @IrisEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisEventLogic = {}

-- Original source @IrisEventLogic.lua, lines 33-36.
-- First live path: PRIMARY.debug.registry[number:2774]
IrisEventLogic.IrisEventLogic = function()
  logwarning("IrisEventLogic::OnIrisSafeHouseResetHUDCall")
  Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.IrisSafeHouseResetHUD)
end

return IrisEventLogic
