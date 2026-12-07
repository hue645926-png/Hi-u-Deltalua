-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentMeleeWe<truncated>
-- Debug sources: @ItemDetailContentMeleeWeapon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentMeleeWe_truncated = {}

-- Original source @ItemDetailContentMeleeWeapon.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentMeleeWe<truncated>][string:Ctor]
ItemDetailContentMeleeWe_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtDamage = self:Wnd("wDamageItem_4", UIWidgetBase)
  self._wtFireRange = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtFireInterval = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
end

-- Original source @ItemDetailContentMeleeWeapon.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentMeleeWe<truncated>][string:_AddEventListener]
ItemDetailContentMeleeWe_truncated.AddEventListener = function(self)
end

-- Original source @ItemDetailContentMeleeWeapon.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentMeleeWe<truncated>][string:SetItem]
ItemDetailContentMeleeWe_truncated.SetItem = function(self, item)
  self._itemInfo = item
  self:_SetContainerDetail()
end

-- Original source @ItemDetailContentMeleeWeapon.lua, lines 45-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentMeleeWe<truncated>][string:_SetContainerDetail]
ItemDetailContentMeleeWe_truncated.SetContainerDetail = function(self)
  local meleeWeaponCfg = ItemConfigTool.GetMeleeAttributeTable(self._itemInfo.id)
  if meleeWeaponCfg then
    local fireRange = meleeWeaponCfg.FireRange
    local fireInterval = meleeWeaponCfg.FireInterval
    self._wtFireRange:SetValueText(fireRange)
    self._wtFireInterval:SetValueText(fireInterval)
  end
end

return ItemDetailContentMeleeWe_truncated
