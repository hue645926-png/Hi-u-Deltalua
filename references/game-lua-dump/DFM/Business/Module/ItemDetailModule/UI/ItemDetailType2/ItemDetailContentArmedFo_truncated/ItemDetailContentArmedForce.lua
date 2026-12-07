-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmedFo<truncated>
-- Debug sources: @ItemDetailContentArmedForce.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentArmedFo_truncated = {}

-- Original source @ItemDetailContentArmedForce.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmedFo<truncated>][string:Ctor]
ItemDetailContentArmedFo_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtDamage = self:Wnd("wDamageItem_4", UIWidgetBase)
  self._wtFireRange = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtFireInterval = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
end

-- Original source @ItemDetailContentArmedForce.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmedFo<truncated>][string:_AddEventListener]
ItemDetailContentArmedFo_truncated.AddEventListener = function(self)
end

-- Original source @ItemDetailContentArmedForce.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmedFo<truncated>][string:SetItem]
ItemDetailContentArmedFo_truncated.SetItem = function(self, item)
  self._itemInfo = item
  self:_SetContainerDetail()
end

-- Original source @ItemDetailContentArmedForce.lua, lines 45-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmedFo<truncated>][string:_SetContainerDetail]
ItemDetailContentArmedFo_truncated.SetContainerDetail = function(self)
  local meleeWeaponCfg = ItemConfigTool.GetMeleeAttributeTable(self._itemInfo.id)
  if meleeWeaponCfg then
    local fireRange = meleeWeaponCfg.FireRange
    local fireInterval = meleeWeaponCfg.FireInterval
    self._wtFireRange:SetValueText(fireRange)
    self._wtFireInterval:SetValueText(fireInterval)
  end
end

return ItemDetailContentArmedFo_truncated
