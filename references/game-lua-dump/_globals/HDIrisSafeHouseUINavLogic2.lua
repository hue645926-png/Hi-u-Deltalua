-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @HDIrisSafeHouseUINavLogic2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDIrisSafeHouseUINavLogic2 = {}

-- Original source @HDIrisSafeHouseUINavLogic2.lua, lines 456-460.
-- First live path: PRIMARY._G[string:Module][string:CommonBar][string:Field][string:_primaryTabNavActions][number:1][string:func]
HDIrisSafeHouseUINavLogic2.Field_primaryTabNavActions_func = function()
  loginfo("OnToggle3DSafeHouse Enter3DSafeHouse")
  LogAnalysisTool.SignButtonClicked(10030011)
  IrisSafeHouseSubStageLogic.Enter3DSafeHouse()
end

return HDIrisSafeHouseUINavLogic2
