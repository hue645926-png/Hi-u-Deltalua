-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipMaskComponent
-- Debug sources: @IVTipMaskComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVTipMaskComponent = {}

-- Original source @IVTipMaskComponent.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipMaskComponent][string:Ctor]
IVTipMaskComponent.Ctor = function(self)
  self._wtRootCanvas = self:Wnd("wtRootCanvas", UIWidgetBase)
  self._wtTipText = self:Wnd("wtTipText", UITextBlock)
end

-- Original source @IVTipMaskComponent.lua, lines 26-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipMaskComponent][string:RefreshComponent]
IVTipMaskComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  self:Collapsed()
end

-- Original source @IVTipMaskComponent.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipMaskComponent][string:SetTipText]
IVTipMaskComponent.SetTipText = function(self, txt)
  self._wtTipText:SetText(txt)
end

-- Original source @IVTipMaskComponent.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipMaskComponent][string:PlayTipOnce]
IVTipMaskComponent.PlayTipOnce = function(self, txt)
  if txt then
    self:SetTipText(txt)
  end
  self:PlayWidgetAnim(self.In_Anim)
  return self.In_Anim:GetEndTime()
end

-- Original source @IVTipMaskComponent.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTipMaskComponent][string:SetTipColor]
IVTipMaskComponent.SetTipColor = function(self, color)
  self._wtTipText:SetColorAndOpacity(color)
end

return IVTipMaskComponent
