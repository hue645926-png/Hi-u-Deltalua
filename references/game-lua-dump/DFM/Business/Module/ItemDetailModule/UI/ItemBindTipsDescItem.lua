-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemBindTipsDescItem
-- Debug sources: @ItemBindTipsDescItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemBindTipsDescItem = {}

-- Original source @ItemBindTipsDescItem.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBindTipsDescItem][string:Ctor]
ItemBindTipsDescItem.Ctor = function(self)
  self._wtDescText = self:Wnd("wDescText", UITextBlock)
end

-- Original source @ItemBindTipsDescItem.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemBindTipsDescItem][string:OnInitExtraData]
ItemBindTipsDescItem.OnInitExtraData = function(self, desc)
  self._wtDescText:SetText(desc)
end

return ItemBindTipsDescItem
