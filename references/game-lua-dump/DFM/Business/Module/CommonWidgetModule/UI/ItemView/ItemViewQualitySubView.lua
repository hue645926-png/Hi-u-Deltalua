-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewQualitySubView
-- Debug sources: @ItemViewQualitySubView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewQualitySubView = {}

-- Original source @ItemViewQualitySubView.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewQualitySubView][string:Ctor]
ItemViewQualitySubView.Ctor = function(self)
  self._wtArrowIcon = self:Wnd("wtArrowIcon", UIImage)
  self._wtBottomIcon = self:Wnd("LeftBottomAngle", UIImage)
end

-- Original source @ItemViewQualitySubView.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewQualitySubView][string:RefreshByQuality]
ItemViewQualitySubView.RefreshByQuality = function(self, quality)
  ItemConfigTool.SetQualityColorByQuality(self._wtArrowIcon, quality)
  ItemConfigTool.SetQualityColorByQuality(self._wtBottomIcon, quality)
end

-- Original source @ItemViewQualitySubView.lua, lines 27-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewQualitySubView][string:RefreshByItem]
ItemViewQualitySubView.RefreshByItem = function(self, item)
  if item then
    local quality = item.quality
    self:RefreshByQuality(quality)
  else
    self:RefreshByQuality(0)
  end
end

-- Original source @ItemViewQualitySubView.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewQualitySubView][string:ForceSetColor]
ItemViewQualitySubView.ForceSetColor = function(self, linearColor)
  if linearColor then
    self._wtArrowIcon:SetColorAndOpacity(linearColor)
    self._wtBottomIcon:SetColorAndOpacity(linearColor)
  end
end

return ItemViewQualitySubView
