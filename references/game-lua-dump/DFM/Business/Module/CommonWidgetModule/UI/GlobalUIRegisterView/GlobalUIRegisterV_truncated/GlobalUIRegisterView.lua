-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.GlobalUIRegisterView.GlobalUIRegisterV<truncated>
-- Debug sources: @GlobalUIRegisterView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GlobalUIRegisterV_truncated = {}

-- Original source @GlobalUIRegisterView.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.GlobalUIRegisterView.GlobalUIRegisterV<truncated>][string:Ctor]
GlobalUIRegisterV_truncated.Ctor = function(self)
  self._wt_Canvas_Root = UDFCanvasPanel()
  self._wt_Canvas_Root:SetVisibility(ESlateVisibility.Hidden)
end

-- Original source @GlobalUIRegisterView.lua, lines 15-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.GlobalUIRegisterView.GlobalUIRegisterV<truncated>][string:Destroy]
GlobalUIRegisterV_truncated.Destroy = function(self)
end

-- Original source @GlobalUIRegisterView.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.GlobalUIRegisterView.GlobalUIRegisterV<truncated>][string:GetCanvasRoot]
GlobalUIRegisterV_truncated.GetCanvasRoot = function(self)
  return self._wt_Canvas_Root
end

return GlobalUIRegisterV_truncated
