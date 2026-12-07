-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedLabel
-- Debug sources: @ItemDetailEquippedLabel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquippedLabel = {}

-- Original source @ItemDetailEquippedLabel.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedLabel][string:Ctor]
ItemDetailEquippedLabel.Ctor = function(self)
  self._wtLabelName = self:Wnd("DFTextBlock", UITextBlock)
end

-- Original source @ItemDetailEquippedLabel.lua, lines 14-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailEquippedLabel][string:RefreshUI]
ItemDetailEquippedLabel.RefreshUI = function(self, labelText)
  labelText = tostring(labelText)
  self._wtLabelName:SetText(labelText)
end

return ItemDetailEquippedLabel
