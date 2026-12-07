-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTipItem
-- Debug sources: @CommonDragDescTipItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDragDescTipItem = {}

-- Original source @CommonDragDescTipItem.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTipItem][string:Ctor]
CommonDragDescTipItem.Ctor = function(self)
  self._wtTextBlock = self:Wnd("DFRichTextBlock_90", UITextBlock)
  self._wtSizeBox = self:Wnd("DFSizeBox_145", UISizeBox)
  self._wtSizeBox:SetMaxDesiredWidth(CommonWidgetConfig.DragDescTipMaxWidth)
end

-- Original source @CommonDragDescTipItem.lua, lines 17-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.CommonDragDescTipItem][string:RefreshView]
CommonDragDescTipItem.RefreshView = function(self, item, tipType)
  self:SetType(CommonWidgetConfig.DragDescTipType2ImageType[tipType] or 0)
  self._wtTextBlock:SetText(CommonWidgetLogic.GetDragDescTipItemText(item, tipType))
  if self._wtTextBlock:GetDesiredSize().X > CommonWidgetConfig.DragDescTipMaxWidth then
    self._wtTextBlock:SetTextOverflowAutoEllipse(ETextOverflowPolicy.Ellipsis)
  else
    self._wtTextBlock:SetTextOverflowAutoEllipse(ETextOverflowPolicy.Default)
  end
end

return CommonDragDescTipItem
