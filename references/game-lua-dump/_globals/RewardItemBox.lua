-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @RewardItemBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardItemBox = {}

-- Original source @RewardItemBox.lua, lines 87-92.
-- First live path: PRIMARY.debug.registry[number:7][number:12727][string:_additionalClickCallback].<upvalue:callback>
RewardItemBox.additionalClickCallback = function(self, bSelected, itemWidget)
  if itemWidget and itemWidget.SetWeaponBulletUnEquipVisible then
    itemWidget:SetWeaponBulletUnEquipVisible(false)
  end
  self:SetSelected(bSelected)
end

return RewardItemBox
