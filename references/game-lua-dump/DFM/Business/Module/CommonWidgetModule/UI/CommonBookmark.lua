-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonBookmark
-- Debug sources: @CommonBookmark.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBookmark = {}

-- Original source @CommonBookmark.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonBookmark][string:Ctor]
CommonBookmark.Ctor = function(self)
  self._wtNormalBtnImg = self:Wnd("Image_25", UIImage)
end

-- Original source @CommonBookmark.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonBookmark][string:OnInitExtraData]
CommonBookmark.OnInitExtraData = function(self, style)
  self.Style(style)
end

-- Original source @CommonBookmark.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonBookmark][string:SetImg]
CommonBookmark.SetImg = function(self, ImagePath)
  self._wtNormalBtnImg:AsyncSetImagePath(ImagePath)
end

return CommonBookmark
