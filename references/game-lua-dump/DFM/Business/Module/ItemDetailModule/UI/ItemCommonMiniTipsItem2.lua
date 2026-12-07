-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTipsItem2
-- Debug sources: @ItemCommonMiniTipsItem2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemCommonMiniTipsItem2 = {}

-- Original source @ItemCommonMiniTipsItem2.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTipsItem2][string:Ctor]
ItemCommonMiniTipsItem2.Ctor = function(self)
  self._wtDescText = self:Wnd("wDescText", UITextBlock)
  self._wtNumDescText = self:Wnd("wNumDescText", UITextBlock)
end

-- Original source @ItemCommonMiniTipsItem2.lua, lines 15-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemCommonMiniTipsItem2][string:OnInitExtraData]
ItemCommonMiniTipsItem2.OnInitExtraData = function(self, desc, numDesc)
  self._wtDescText:SetText(desc)
  self._wtNumDescText:SetText(numDesc)
end

return ItemCommonMiniTipsItem2
