-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ArmorDamageLevel
-- Debug sources: @ItemDetail_ArmorDamageLevel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetail_ArmorDamageLevel = {}

-- Original source @ItemDetail_ArmorDamageLevel.lua, lines 12-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ArmorDamageLevel][string:Ctor]
ItemDetail_ArmorDamageLevel.Ctor = function(self)
  self.uiTipLists = {}
  self._wtDamageEffect = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtDamageEffect1 = self:Wnd("WBP_ItemDetailContent_Effect_1", UIWidgetBase)
  self._wtDamageEffect2 = self:Wnd("WBP_ItemDetailContent_Effect_2", UIWidgetBase)
  self._wtDamageEffect3 = self:Wnd("WBP_ItemDetailContent_Effect_3", UIWidgetBase)
  self._wtDamageEffect4 = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
  self._wtDamageEffect5 = self:Wnd("WBP_ItemDetailContent_Effect_5", UIWidgetBase)
  table.insert(self.uiTipLists, self._wtDamageEffect)
  table.insert(self.uiTipLists, self._wtDamageEffect1)
  table.insert(self.uiTipLists, self._wtDamageEffect2)
  table.insert(self.uiTipLists, self._wtDamageEffect3)
  table.insert(self.uiTipLists, self._wtDamageEffect4)
  table.insert(self.uiTipLists, self._wtDamageEffect5)
end

-- Original source @ItemDetail_ArmorDamageLevel.lua, lines 31-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ArmorDamageLevel][string:Refresh]
ItemDetail_ArmorDamageLevel.Refresh = function(self, tipsConfig)
  tipsConfig = tipsConfig or {}
  for index, data in ipairs(tipsConfig) do
    if self.uiTipLists[index] then
      self.uiTipLists[index]:SetDescText(data.name)
      self.uiTipLists[index]:SetValueText(data.value)
    end
  end
end

return ItemDetail_ArmorDamageLevel
