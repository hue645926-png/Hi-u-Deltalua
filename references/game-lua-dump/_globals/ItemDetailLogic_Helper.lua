-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ItemDetailLogic_Helper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailLogic_Helper = {}

-- Original source @ItemDetailLogic_Helper.lua, lines 23-25.
-- First live path: PRIMARY.debug.registry[number:20262].<upvalue:log>
ItemDetailLogic_Helper.log = function(...)
  loginfo("[Catcherzhu] [ItemDetailLogic] ", ...)
end

-- Original source @ItemDetailLogic_Helper.lua, lines 1872-1880.
-- First live path: PRIMARY.debug.registry[number:20262]
ItemDetailLogic_Helper.ItemDetailLogic_Helper = function(value)
  if not ItemOperaTool.bIsInCollectionRoom and Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    return
  end
  log("OnInteractionPanelVisibilityChanged:", value)
  if value == 0 then
    Module.ItemDetail:CloseAllPopUI()
  end
end

return ItemDetailLogic_Helper
