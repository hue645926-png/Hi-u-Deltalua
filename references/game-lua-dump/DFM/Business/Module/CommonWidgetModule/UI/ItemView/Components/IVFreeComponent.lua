-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVFreeComponent
-- Debug sources: @IVFreeComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVFreeComponent = {}

-- Original source @IVFreeComponent.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVFreeComponent][string:Ctor]
IVFreeComponent.Ctor = function(self)
  self._wtText = self:Wnd("DFTextBlock_39", UIWidgetBase)
end

-- Original source @IVFreeComponent.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVFreeComponent][string:RefreshComponent]
IVFreeComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVFreeComponent.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVFreeComponent][string:SetText]
IVFreeComponent.SetText = function(self, txt)
  self._wtText:SetText(txt)
end

return IVFreeComponent
