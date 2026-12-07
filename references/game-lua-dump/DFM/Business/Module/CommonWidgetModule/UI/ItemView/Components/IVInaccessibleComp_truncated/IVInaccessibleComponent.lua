-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVInaccessibleComp<truncated>
-- Debug sources: @IVInaccessibleComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVInaccessibleComp_truncated = {}

-- Original source @IVInaccessibleComponent.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVInaccessibleComp<truncated>][string:Ctor]
IVInaccessibleComp_truncated.Ctor = function(self)
  self._TipsText = self:Wnd("DFTextBlock_70", UITextBlock)
end

-- Original source @IVInaccessibleComponent.lua, lines 23-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVInaccessibleComp<truncated>][string:RefreshComponent]
IVInaccessibleComp_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVInaccessibleComponent.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVInaccessibleComp<truncated>][string:SetText]
IVInaccessibleComp_truncated.SetText = function(self, txt)
  self._TipsText:SetText(txt)
end

-- Original source @IVInaccessibleComponent.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVInaccessibleComp<truncated>][string:PlayOnce]
IVInaccessibleComp_truncated.PlayOnce = function(self)
  self:PlayWidgetAnim(self.NewAnimation)
end

return IVInaccessibleComp_truncated
