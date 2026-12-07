-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoItem
-- Debug sources: @ItemProbabilityInfoItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemProbabilityInfoItem = {}

-- Original source @ItemProbabilityInfoItem.lua, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoItem][string:Ctor]
ItemProbabilityInfoItem.Ctor = function(self)
  self._wtItemView = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtItemNameText = self:Wnd("_wtItemNameText", UITextBlock)
  self._wtItemProbabilityText = self:Wnd("_wtItemProbabilityText", UITextBlock)
end

-- Original source @ItemProbabilityInfoItem.lua, lines 18-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoItem][string:SetInfo]
ItemProbabilityInfoItem.SetInfo = function(self, info)
  if info == nil then
    logerror(" ItemProbabilityInfoItem OnInitExtraData : info is nil")
    return
  end
  self._wtItemView:SetCppValue("bHandleClick", false)
  local item = ItemBase:NewIns(info.itemId)
  self._wtItemView:InitItem(item)
  self._wtItemNameText:SetText(item.name)
  local rate = string.format("%0.2f", info.weight * 100)
  self._wtItemProbabilityText:SetText(rate .. "%")
end

return ItemProbabilityInfoItem
