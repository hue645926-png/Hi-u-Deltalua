-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVIconComponent
-- Debug sources: @IVIconComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVIconComponent = {}

-- Original source @IVIconComponent.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVIconComponent][string:Ctor]
IVIconComponent.Ctor = function(self)
  self._iconStyle = CommonWidgetConfig.EIVIconTextStyle.None
  self._wtMainIcon = self:Wnd("wtMainIcon", UIImage)
  self:_GenerateStyleFunctionMapping()
end

-- Original source @IVIconComponent.lua, lines 28-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVIconComponent][string:RefreshComponent]
IVIconComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  local fRefreshFunc = self:_GetStyleRefreshFunction(self._textStyle)
  if not fRefreshFunc then
    self:Collapsed()
    return
  end
  self:SelfHitTestInvisible()
  fRefreshFunc(self)
end

-- Original source @IVIconComponent.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVIconComponent][string:SetTextStyle]
IVIconComponent.SetTextStyle = function(self, style)
  self._iconStyle = style
end

-- Original source @IVIconComponent.lua, lines 58-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVIconComponent][string:_GenerateStyleFunctionMapping]
IVIconComponent.GenerateStyleFunctionMapping = function(self)
  self._styleFuncMapping = {}
end

-- Original source @IVIconComponent.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVIconComponent][string:_GetStyleRefreshFunction]
IVIconComponent.GetStyleRefreshFunction = function(self, style)
  return self._styleFuncMapping[style]
end

-- Original source @IVIconComponent.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVIconComponent][string:_RefreshInContainer]
IVIconComponent.RefreshInContainer = function(self)
end

return IVIconComponent
