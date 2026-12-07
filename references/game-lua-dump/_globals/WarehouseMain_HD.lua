-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @WarehouseMain_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseMain_HD = {}

-- Original source @WarehouseMain_HD.lua, lines 1442-1454.
-- First live path: PRIMARY.debug.registry[number:7931]
WarehouseMain_HD.WarehouseMain_HD = function(self)
  self:_DisableDynamicNavConfig()
  self:_DisableShoulderTips()
  self._wtEquipPanel:ShowShoulderTips(true)
  self._wtWarehousePanel:OnFocusTab(false)
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  self:_DisableShowTips()
end

-- Original source @WarehouseMain_HD.lua, lines 1456-1473.
-- First live path: PRIMARY.debug.registry[number:7935]
WarehouseMain_HD.WarehouseMain_HD__L1456_1473 = function(self)
  self:_DisableDynamicNavConfig()
  self:_DisableShoulderTips()
  self._wtEquipPanel:ShowShoulderTipsInEquipValue(true)
  if Module.CommonWidget:GetIsDragging() or self._wtWarehousePanel._wtWarehouse:GetIsInMultiSellMode() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  end
  self._wtWarehousePanel:OnFocusTab(false)
  self:_EnableShowTips()
end

-- Original source @WarehouseMain_HD.lua, lines 1475-1481.
-- First live path: PRIMARY.debug.registry[number:7941]
WarehouseMain_HD.WarehouseMain_HD__L1475_1481 = function(self)
  self:_DisableDynamicNavConfig()
  self:_DisableShoulderTips()
  self._wtWarehousePanel:OnFocusTab(true)
  self:_DisableShowTips()
end

-- Original source @WarehouseMain_HD.lua, lines 1483-1508.
-- First live path: PRIMARY.debug.registry[number:7945]
WarehouseMain_HD.WarehouseMain_HD__L1483_1508 = function(self)
  self:_DisableDynamicNavConfig()
  self:_DisableShoulderTips()
  self:ShowShoulderTips(true)
  self._wtWarehousePanel:OnFocusTab(false)
  if Module.CommonWidget:IsInMultiSelectedMode() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  elseif Module.CommonWidget:GetIsDragging() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  end
  self:_DisableShowTips()
end

return WarehouseMain_HD
