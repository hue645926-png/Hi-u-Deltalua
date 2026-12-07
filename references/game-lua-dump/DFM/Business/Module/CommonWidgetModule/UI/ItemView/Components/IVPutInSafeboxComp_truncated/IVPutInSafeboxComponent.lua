-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVPutInSafeboxComp<truncated>
-- Debug sources: @IVPutInSafeboxComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVPutInSafeboxComp_truncated = {}

-- Original source @IVPutInSafeboxComponent.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVPutInSafeboxComp<truncated>][string:Ctor]
IVPutInSafeboxComp_truncated.Ctor = function(self)
  self._bChecked = false
  self._wtBottomLine = self:Wnd("wtBottomLine", UIImage)
end

-- Original source @IVPutInSafeboxComponent.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVPutInSafeboxComp<truncated>][string:PlayHighlightAnim]
IVPutInSafeboxComp_truncated.PlayHighlightAnim = function(self)
  self:PlayWidgetAnim(self.Anim_Highlight)
  return self.Anim_Highlight:GetEndTime()
end

-- Original source @IVPutInSafeboxComponent.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVPutInSafeboxComp<truncated>][string:OnWidgetAnimationFinished]
IVPutInSafeboxComp_truncated.OnWidgetAnimationFinished = function(self, anim)
  if anim == self.Anim_Highlight then
    self:EnableComponent(false)
  end
end

return IVPutInSafeboxComp_truncated
