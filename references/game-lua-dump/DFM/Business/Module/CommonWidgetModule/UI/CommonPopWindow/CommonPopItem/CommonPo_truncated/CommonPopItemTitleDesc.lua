-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>
-- Debug sources: @CommonPopItemTitleDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPo_truncated = {}

-- Original source @CommonPopItemTitleDesc.lua, lines 8-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>][string:Ctor]
CommonPo_truncated.Ctor = function(self)
  self._wtTbTitle = self:Wnd("DFTextBlock_ItemTitle", UITextBlock)
  self._wtTbDesc = self:Wnd("DFTextBlock_ItemDesc", UITextBlock)
end

-- Original source @CommonPopItemTitleDesc.lua, lines 15-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindow.CommonPopItem.CommonPo<truncated>][string:SetData]
CommonPo_truncated.SetData = function(self, itemDescData)
  self._wtTbTitle:SetText(itemDescData.titleText or "")
  self._wtTbDesc:SetText(itemDescData.descText or "")
end

return CommonPo_truncated
