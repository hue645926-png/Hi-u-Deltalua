-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecompositionCom<truncated>
-- Debug sources: @IVDecompositionComp.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVDecompositionCom_truncated = {}

-- Original source @IVDecompositionComp.lua, lines 14-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecompositionCom<truncated>][string:Ctor]
IVDecompositionCom_truncated.Ctor = function(self)
  self._wtTipsIcon = self:Wnd("wtTipsIcon", UIImage)
  self._wtTipsIconText = self:Wnd("wtTipsIconText", UITextBlock)
end

-- Original source @IVDecompositionComp.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecompositionCom<truncated>][string:RefreshComponent]
IVDecompositionCom_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVDecompositionComp.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecompositionCom<truncated>][string:SetTopBottomIcon]
IVDecompositionCom_truncated.SetTopBottomIcon = function(self, iconPath)
  self._wtTipsIcon:AsyncSetImagePath(iconPath, false)
end

-- Original source @IVDecompositionComp.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVDecompositionCom<truncated>][string:SetRichText]
IVDecompositionCom_truncated.SetRichText = function(self, txt)
  self._wtTipsIconText:SetText(txt)
end

return IVDecompositionCom_truncated
