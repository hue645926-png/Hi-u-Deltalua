-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectNumCompone<truncated>
-- Debug sources: @IVSelectNumComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVSelectNumCompone_truncated = {}

-- Original source @IVSelectNumComponent.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectNumCompone<truncated>][string:Ctor]
IVSelectNumCompone_truncated.Ctor = function(self)
  self._wtNum = self:Wnd("DFTextBlock_73", UITextBlock)
  self:SetDefaultVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @IVSelectNumComponent.lua, lines 24-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectNumCompone<truncated>][string:RefreshComponent]
IVSelectNumCompone_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVSelectNumComponent.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVSelectNumCompone<truncated>][string:SetNum]
IVSelectNumCompone_truncated.SetNum = function(self, num)
  self._wtNum:SetText(num)
end

return IVSelectNumCompone_truncated
