-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DisplayActionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplayActionLogic = {}

-- Original source @DisplayActionLogic.lua, lines 448-459.
-- First live path: PRIMARY.debug.registry[number:5529]
DisplayActionLogic.DisplayActionLogic = function(owner)
  if owner then
    local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
    if popController then
      local modalWidget = popController:TryGetLastPopUIModal(true)
      if modalWidget then
        return UGPUINavigationUtils.IsWidgetInParent(owner, modalWidget)
      end
    end
  end
  return false
end

return DisplayActionLogic
