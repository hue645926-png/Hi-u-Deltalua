-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ListContent
-- Debug sources: @ItemDetailContent_ListContent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContent_ListContent = {}

-- Original source @ItemDetailContent_ListContent.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ListContent][string:Ctor]
ItemDetailContent_ListContent.Ctor = function(self)
  self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", UIWidgetBase)
  self._wtDFTextBlock = self:Wnd("DFTextBlock_79", UITextBlock)
end

-- Original source @ItemDetailContent_ListContent.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ListContent][string:SetData]
ItemDetailContent_ListContent.SetData = function(self, actionName, tipsText)
  self._wtKeyIconBox:InitByDisplayInputActionName(actionName, true, 0.0, false)
  self._wtDFTextBlock:SetText(tipsText)
end

return ItemDetailContent_ListContent
