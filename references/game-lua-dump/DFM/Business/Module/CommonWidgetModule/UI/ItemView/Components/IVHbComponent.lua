-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVHbComponent
-- Debug sources: @IVHbComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVHbComponent = {}

-- Original source @IVHbComponent.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVHbComponent][string:Ctor]
IVHbComponent.Ctor = function(self)
  self._wtHb = self:Wnd("HorizontalBox_0", UIWidgetBase)
end

-- Original source @IVHbComponent.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVHbComponent][string:RefreshComponent]
IVHbComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVHbComponent.lua, lines 30-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVHbComponent][string:AddChildToHb]
IVHbComponent.AddChildToHb = function(self, wtChild)
  if self._wtHb then
    self._wtHb:AddChild(wtChild)
  end
end

-- Original source @IVHbComponent.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVHbComponent][string:ClearHbChildren]
IVHbComponent.ClearHbChildren = function(self)
  if self._wtHb then
    UILightWidget.PureClearChildren(self._wtHb)
  end
end

-- Original source @IVHbComponent.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVHbComponent][string:GetHbAllChildren]
IVHbComponent.GetHbAllChildren = function(self)
  if self._wtHb then
    return self._wtHb:GetAllChildren()
  end
end

return IVHbComponent
