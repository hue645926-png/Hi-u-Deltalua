-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SafeHouseInteractorCommonView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeHouseInteractorCommonView = {}

-- Original source @SafeHouseInteractorCommonView.lua, lines 133-144.
-- First live path: PRIMARY.debug.registry[number:24545]
SafeHouseInteractorCommonView.SafeHouseInteractorCommonView = function(self)
  if self:_ShouldBlockInPreviewRoom() then
    self:_ApplyPreviewRoomBlock()
    return
  end
  local operatingOperator = Module.IrisSafeHouse.Field:GetOperatingOperator()
  local operators = Module.IrisSafeHouse.Field:GetOperators()
  logerror("[v_dzhanshen] SafeHouseInteractorCommonView:_StartInteract")
  if isvalid(operators[operatingOperator]) then
    operatingOperator:StartInteract()
  end
end

return SafeHouseInteractorCommonView
