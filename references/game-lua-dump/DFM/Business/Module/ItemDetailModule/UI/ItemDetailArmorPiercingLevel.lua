-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercingLevel
-- Debug sources: @ItemDetailArmorPiercingLevel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailArmorPiercingLevel = {}

-- Original source @ItemDetailArmorPiercingLevel.lua, lines 12-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercingLevel][string:Ctor]
ItemDetailArmorPiercingLevel.Ctor = function(self)
  self._wtPiercingLevellist = {}
  self._wtLevelText = self:Wnd("wLevel_2", UITextBlock)
  self._wtLevelText:HitTestInvisible()
  self._wtBgImage = self:Wnd("wBgImage", UIImage)
  self._wtPiercingLevel1 = self:Wnd("WBP_ItemDetailContent_ArmorPiercingLevel_item", UIWidgetBase)
  self._wtPiercingLevel2 = self:Wnd("WBP_ItemDetailContent_ArmorPiercingLevel_item_450", UIWidgetBase)
  self._wtPiercingLevel3 = self:Wnd("WBP_ItemDetailContent_ArmorPiercingLevel_item_684", UIWidgetBase)
  self._wtPiercingLevel4 = self:Wnd("WBP_ItemDetailContent_ArmorPiercingLevel_item_865", UIWidgetBase)
  self._wtPiercingLevel5 = self:Wnd("WBP_ItemDetailContent_ArmorPiercingLevel_item_1116", UIWidgetBase)
  self._wtPiercingLevel6 = self:Wnd("WBP_ItemDetailContent_ArmorPiercingLevel_item_1260", UIWidgetBase)
  self._wtPiercingLevellist = {
    self._wtPiercingLevel1,
    self._wtPiercingLevel2,
    self._wtPiercingLevel3,
    self._wtPiercingLevel4,
    self._wtPiercingLevel5,
    self._wtPiercingLevel6
  }
  self._piercingLevel = 0
  self:SetBgVisible(false)
end

-- Original source @ItemDetailArmorPiercingLevel.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercingLevel][string:OnInitExtraData]
ItemDetailArmorPiercingLevel.OnInitExtraData = function(self)
end

-- Original source @ItemDetailArmorPiercingLevel.lua, lines 43-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercingLevel][string:SetPiercingLevel]
ItemDetailArmorPiercingLevel.SetPiercingLevel = function(self, piercingLevel)
  self:SetType(piercingLevel - 1)
  self._piercingLevel = piercingLevel
  for level, widget in ipairs(self._wtPiercingLevellist) do
    if piercingLevel > level + 1 or 6 < piercingLevel then
      widget:SetType(0, tostring(level))
    elseif piercingLevel < level then
      widget:SetType(2, tostring(level))
    else
      widget:SetType(1, tostring(level))
    end
  end
end

-- Original source @ItemDetailArmorPiercingLevel.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercingLevel][string:SetBgVisible]
ItemDetailArmorPiercingLevel.SetBgVisible = function(self, bShow)
  if bShow then
    self._wtBgImage:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtBgImage:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return ItemDetailArmorPiercingLevel
