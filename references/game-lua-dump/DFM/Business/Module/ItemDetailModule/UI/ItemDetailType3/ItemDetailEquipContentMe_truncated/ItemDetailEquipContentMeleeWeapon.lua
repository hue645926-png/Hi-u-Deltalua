-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentMe<truncated>
-- Debug sources: @ItemDetailEquipContentMeleeWeapon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentMe_truncated = {}

-- Original source @ItemDetailEquipContentMeleeWeapon.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentMe<truncated>][string:Ctor]
ItemDetailEquipContentMe_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtDamage = self:Wnd("WBP_ItemDetailContent_LimitGroup_5", UIWidgetBase)
  self._wtMovementSpeed = self:Wnd("WBP_ItemDetailContent_LimitGroup", UIWidgetBase)
  self._wtFireRange = self:Wnd("WBP_ItemDetailContent_Effect", UIWidgetBase)
  self._wtFireInterval = self:Wnd("WBP_ItemDetailContent_Effect_4", UIWidgetBase)
end

-- Original source @ItemDetailEquipContentMeleeWeapon.lua, lines 32-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentMe<truncated>][string:_AddEventListener]
ItemDetailEquipContentMe_truncated.AddEventListener = function(self)
end

-- Original source @ItemDetailEquipContentMeleeWeapon.lua, lines 42-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentMe<truncated>][string:SetItem]
ItemDetailEquipContentMe_truncated.SetItem = function(self, item)
  self._itemInfo = item
  local meleeWeaponDataAttribute = WeaponHelperTool.GetMeleeWeaponDataAttrByWeaponDesc(item:GetRawDescObj())
  local meleeDamage = WeaponHelperTool.GetMeleeDamage(meleeWeaponDataAttribute)
  local movementSpeed = WeaponHelperTool.GetMeleeStandRunSpeed(meleeWeaponDataAttribute)
  self._wtDamage:SetVisibility(ESlateVisibility.Visible)
  self._wtDamage:SetDescText(tostring(meleeDamage))
  self._wtDamage:SetProgress(math.clamp(meleeDamage / 100, 0, 1))
  self._wtMovementSpeed:SetVisibility(ESlateVisibility.Visible)
  self._wtMovementSpeed:SetDescText(tostring(movementSpeed))
  self._wtMovementSpeed:SetProgress(math.clamp(movementSpeed / 500, 0, 1))
  self:_SetContainerDetail()
end

-- Original source @ItemDetailEquipContentMeleeWeapon.lua, lines 58-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentMe<truncated>][string:_SetContainerDetail]
ItemDetailEquipContentMe_truncated.SetContainerDetail = function(self)
  local meleeWeaponCfg = ItemConfigTool.GetMeleeAttributeTable(self._itemInfo.id)
  if meleeWeaponCfg then
    local fireRange = meleeWeaponCfg.FireRange
    local fireInterval = meleeWeaponCfg.FireInterval
    self._wtFireRange:SetValueText(fireRange)
    self._wtFireInterval:SetValueText(fireInterval)
  end
end

return ItemDetailEquipContentMe_truncated
