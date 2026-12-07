-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AssemblyHDQuickOperationMainView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyHDQuickOperationMainView = {}

-- Original source @AssemblyHDQuickOperationMainView.lua, lines 2220-2230.
-- First live path: PRIMARY.debug.registry[number:5602]
AssemblyHDQuickOperationMainView.AssemblyHDQuickOperationMainView = function(self)
  self:_DisableDynamicNavConfig()
  if Module.CommonWidget:GetIsDragging() then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  else
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  end
end

return AssemblyHDQuickOperationMainView
