-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseDescItem
-- Debug sources: @ItemDetailContentKeyCaseDescItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentKeyCaseDescItem = {}

-- Original source @ItemDetailContentKeyCaseDescItem.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseDescItem][string:Ctor]
ItemDetailContentKeyCaseDescItem.Ctor = function(self)
  self._wtNameText = self:Wnd("wBuffNameText", UITextBlock)
  self._wtNumText = self:Wnd("wBuffNameText_1", UITextBlock)
end

-- Original source @ItemDetailContentKeyCaseDescItem.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseDescItem][string:OnInitExtraData]
ItemDetailContentKeyCaseDescItem.OnInitExtraData = function(self, descText, num)
  if descText then
    self:SetDesc(descText, num)
  end
end

-- Original source @ItemDetailContentKeyCaseDescItem.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseDescItem][string:SetDesc]
ItemDetailContentKeyCaseDescItem.SetDesc = function(self, descText, num)
  self._wtNameText:SetText(descText)
  self._wtNumText:SetText(StringUtil.PluralTextFormat(Module.ItemDetail.Config.Loc.keySpaceCapacity, {SlotNum = num}))
end

return ItemDetailContentKeyCaseDescItem
