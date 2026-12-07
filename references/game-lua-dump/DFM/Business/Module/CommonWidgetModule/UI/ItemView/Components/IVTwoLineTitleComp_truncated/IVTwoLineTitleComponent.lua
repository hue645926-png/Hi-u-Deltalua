-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTwoLineTitleComp<truncated>
-- Debug sources: @IVTwoLineTitleComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVTwoLineTitleComp_truncated = {}

-- Original source @IVTwoLineTitleComponent.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTwoLineTitleComp<truncated>][string:Ctor]
IVTwoLineTitleComp_truncated.Ctor = function(self)
  self._wtMainText = self:Wnd("wtMainText", UITextBlock)
  self._wtMainText_1 = self:Wnd("wtMainText_1", UITextBlock)
end

-- Original source @IVTwoLineTitleComponent.lua, lines 24-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTwoLineTitleComp<truncated>][string:SetTwoLineText]
IVTwoLineTitleComp_truncated.SetTwoLineText = function(self, shortName, shortNameSec)
  self._wtMainText:SelfHitTestInvisible()
  self._wtMainText:SetText(shortName)
  if not string.isempty(shortNameSec) then
    self._wtMainText_1:SetText(shortNameSec)
    self._wtMainText_1:SelfHitTestInvisible()
  else
    self._wtMainText_1:Collapsed()
  end
end

return IVTwoLineTitleComp_truncated
