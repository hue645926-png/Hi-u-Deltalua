-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @BattlePassSettlementBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassSettlementBase = {}

-- Original source @BattlePassSettlementBase.lua, lines 889-896.
-- First live path: PRIMARY.debug.registry[number:24474]
BattlePassSettlementBase.BattlePassSettlementBase = function(self, mouseEvent)
  local screenPosition = mouseEvent:GetScreenSpacePosition()
  local seasonDescBtnGeometry = self._wtExpBonusTipsCheckBox:GetCachedGeometry()
  local isUnderSeasonDescBtn = USlateBlueprintLibrary.IsUnderLocation(seasonDescBtnGeometry, screenPosition)
  if not isUnderSeasonDescBtn then
    self:HideExpBonusTips()
  end
end

return BattlePassSettlementBase
