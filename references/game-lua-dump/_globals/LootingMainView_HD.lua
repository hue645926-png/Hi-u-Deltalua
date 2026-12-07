-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LootingMainView_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingMainView_HD = {}

-- Original source @LootingMainView_HD.lua, lines 1802-1808.
-- First live path: PRIMARY.debug.registry[number:6521]
LootingMainView_HD.LootingMainView_HD = function(self)
  self:_DisableDynamicNavConfig()
  self:_DisableShoulderTips()
  self:ShowLeftShoulderTips(true)
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  self:_DisableShowTips()
end

-- Original source @LootingMainView_HD.lua, lines 1811-1816.
-- First live path: PRIMARY.debug.registry[number:6567]
LootingMainView_HD.LootingMainView_HD__L1811_1816 = function(self)
  self:_DisableDynamicNavConfig()
  self:_DisableShoulderTips()
  self:ShowMidShoulderTips(true)
  self:_EnableShowTips()
end

-- Original source @LootingMainView_HD.lua, lines 1819-1824.
-- First live path: PRIMARY.debug.registry[number:6573]
LootingMainView_HD.LootingMainView_HD__L1819_1824 = function(self)
  self:_DisableDynamicNavConfig()
  self:_DisableShoulderTips()
  self:ShowRightShoulderTips(true)
  self:_DisableShowTips()
end

return LootingMainView_HD
