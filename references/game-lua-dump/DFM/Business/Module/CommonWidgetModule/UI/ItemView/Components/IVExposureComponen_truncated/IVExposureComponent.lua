-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVExposureComponen<truncated>
-- Debug sources: @IVExposureComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVExposureComponen_truncated = {}

-- Original source @IVExposureComponent.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVExposureComponen<truncated>][string:Ctor]
IVExposureComponen_truncated.Ctor = function(self)
  self._TipsText = self:Wnd("DFTextBlock_85", UITextBlock)
end

-- Original source @IVExposureComponent.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVExposureComponen<truncated>][string:RefreshComponent]
IVExposureComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVExposureComponent.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVExposureComponen<truncated>][string:SetText]
IVExposureComponen_truncated.SetText = function(self, txt)
  self._TipsText:SetText(txt)
end

-- Original source @IVExposureComponent.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVExposureComponen<truncated>][string:PlayOnce]
IVExposureComponen_truncated.PlayOnce = function(self)
  self:PlayWidgetAnim(self.WBP_Itemview_Favorite_PlayOnce)
end

-- Original source @IVExposureComponent.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVExposureComponen<truncated>][string:PlayLoop]
IVExposureComponen_truncated.PlayLoop = function(self)
  self:PlayWidgetAnim(self.WBP_Itemview_Favorite_loop, 0)
end

-- Original source @IVExposureComponent.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVExposureComponen<truncated>][string:StopPlayAnim]
IVExposureComponen_truncated.StopPlayAnim = function(self)
  self:StopWidgetAnim(self.WBP_Itemview_Favorite_loop)
end

return IVExposureComponen_truncated
