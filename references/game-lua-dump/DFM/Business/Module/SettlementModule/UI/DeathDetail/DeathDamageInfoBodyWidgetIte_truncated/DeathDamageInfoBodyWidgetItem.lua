-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoBodyWidgetIte<truncated>
-- Debug sources: @DeathDamageInfoBodyWidgetItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeathDamageInfoBodyWidgetIte_truncated = {}

-- Original source @DeathDamageInfoBodyWidgetItem.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoBodyWidgetIte<truncated>][string:Ctor]
DeathDamageInfoBodyWidgetIte_truncated.Ctor = function(self)
end

-- Original source @DeathDamageInfoBodyWidgetItem.lua, lines 13-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoBodyWidgetIte<truncated>][string:SetStyle]
DeathDamageInfoBodyWidgetIte_truncated.SetStyle = function(self, bLastDamage)
  if bLastDamage == self.bLastDamage then
    return
  end
  if bLastDamage then
    self:BP_Set_Type(1)
  else
    self:BP_Set_Type(0)
  end
  self.bLastDamage = bLastDamage
end

-- Original source @DeathDamageInfoBodyWidgetItem.lua, lines 27-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoBodyWidgetIte<truncated>][string:SetProtected]
DeathDamageInfoBodyWidgetIte_truncated.SetProtected = function(self, bProtected)
  if bProtected then
    self.WBP_SettlementFeedback:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self.WBP_SettlementFeedback:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return DeathDamageInfoBodyWidgetIte_truncated
