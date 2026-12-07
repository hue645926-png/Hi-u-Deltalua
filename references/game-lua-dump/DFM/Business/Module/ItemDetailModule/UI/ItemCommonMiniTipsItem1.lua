-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTipsItem1
-- Debug sources: @ItemCommonMiniTipsItem1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemCommonMiniTipsItem1 = {}

-- Original source @ItemCommonMiniTipsItem1.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTipsItem1][string:Ctor]
ItemCommonMiniTipsItem1.Ctor = function(self)
  self._wtDescText = self:Wnd("wDescText", UITextBlock)
end

-- Original source @ItemCommonMiniTipsItem1.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTipsItem1][string:OnInitExtraData]
ItemCommonMiniTipsItem1.OnInitExtraData = function(self, desc)
  self._wtDescText:SetText(desc)
end

-- Original source @ItemCommonMiniTipsItem1.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTipsItem1][string:SetText]
ItemCommonMiniTipsItem1.SetText = function(self, text)
  self._wtDescText:SetText(text)
end

return ItemCommonMiniTipsItem1
