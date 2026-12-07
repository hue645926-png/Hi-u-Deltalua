-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVShowDefaultUsing<truncated>
-- Debug sources: @IVShowDefaultUsingComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVShowDefaultUsing_truncated = {}

-- Original source @IVShowDefaultUsingComponent.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVShowDefaultUsing<truncated>][string:Ctor]
IVShowDefaultUsing_truncated.Ctor = function(self)
  self._wtTipText = self:Wnd("wt_Text", UITextBlock)
  self._wtMainIcon = self:Wnd("wtMainIcon", UIImage)
end

-- Original source @IVShowDefaultUsingComponent.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVShowDefaultUsing<truncated>][string:SetNameText]
IVShowDefaultUsing_truncated.SetNameText = function(self, txt)
  self._wtTipText:SelfHitTestInvisible()
  self._wtTipText:SetText(txt)
end

-- Original source @IVShowDefaultUsingComponent.lua, lines 35-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVShowDefaultUsing<truncated>][string:SetMainIcon]
IVShowDefaultUsing_truncated.SetMainIcon = function(self, bShow, iconPath)
  if bShow then
    self._wtMainIcon:AsyncSetImagePath(iconPath, false)
    self._wtMainIcon:SelfHitTestInvisible()
  else
    self._wtMainIcon:Collapsed()
  end
end

-- Original source @IVShowDefaultUsingComponent.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVShowDefaultUsing<truncated>][string:SetOnlyMainIcon]
IVShowDefaultUsing_truncated.SetOnlyMainIcon = function(self, bShow, iconPath)
  if bShow then
    self._wtMainIcon:AsyncSetImagePath(iconPath, false)
    self._wtMainIcon:SelfHitTestInvisible()
    self._wtTipText:Collapsed()
  else
    self._wtMainIcon:Collapsed()
  end
end

return IVShowDefaultUsing_truncated
