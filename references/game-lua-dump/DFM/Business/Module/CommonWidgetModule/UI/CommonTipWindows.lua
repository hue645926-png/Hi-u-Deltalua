-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTipWindows
-- Debug sources: @CommonTipWindows.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipWindows = {}

-- Original source @CommonTipWindows.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipWindows][string:Ctor]
CommonTipWindows.Ctor = function(self)
  self._wtTitle = self:Wnd("wTextBlock_124", UITextBlock)
  self._wtSubTitle = self:Wnd("_wtSubTitle", UITextBlock)
end

-- Original source @CommonTipWindows.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipWindows][string:SetTitle]
CommonTipWindows.SetTitle = function(self, title)
  self._wtTitle:SetText(title)
end

-- Original source @CommonTipWindows.lua, lines 20-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipWindows][string:SetSubTitle]
CommonTipWindows.SetSubTitle = function(self, title)
  if title then
    self._wtSubTitle:SetText(title)
    self._wtSubTitle:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtSubTitle:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return CommonTipWindows
