-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>
-- Debug sources: @ItemDetailEquipContentBulletExDamage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentBu_truncated = {}

-- Original source @ItemDetailEquipContentBulletExDamage.lua, lines 16-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:Ctor]
ItemDetailEquipContentBu_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._targetGun = nil
  self._wAccessoryTypeText = self:Wnd("wAccessoryTypeText_1", UITextBlock)
  self._wtBasicAddition = self:Wnd("WBP_ItemDetailStreamContent_Effect", UIWidgetBase):Wnd("DFTextBlock", UITextBlock)
  self._wtArmorAddition = self:Wnd("WBP_ItemDetailStreamContent_Effect_33", UIWidgetBase):Wnd("DFTextBlock", UITextBlock)
end

-- Original source @ItemDetailEquipContentBulletExDamage.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:Reset]
ItemDetailEquipContentBu_truncated.Reset = function(self)
  self._targetGun = nil
end

-- Original source @ItemDetailEquipContentBulletExDamage.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:Destroy]
ItemDetailEquipContentBu_truncated.Destroy = function(self)
  self._weaponAttribute = nil
end

-- Original source @ItemDetailEquipContentBulletExDamage.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:SetItem]
ItemDetailEquipContentBu_truncated.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self._targetGun = exArgs.targetGun
  self:_SetDetail()
end

-- Original source @ItemDetailEquipContentBulletExDamage.lua, lines 44-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:_SetDetail]
ItemDetailEquipContentBu_truncated.SetDetail = function(self)
  local bulletFeature = self._itemInfo:GetFeature(EFeatureType.Bullet)
  if not bulletFeature then
    return
  end
  self:_SetDamageAddition()
  local weaponDesc
  if bulletFeature.specRecIds and #bulletFeature.specRecIds > 0 then
    local weaponId = bulletFeature.specRecIds[1]
    local weaponCfg = ItemConfigTool.GetItemConfigById(weaponId)
    if weaponCfg then
      weaponDesc = weaponCfg.Name
    end
  else
    weaponDesc = ItemDetailConfig.BulletType2Weapon[bulletFeature.bulletType]
  end
end

-- Original source @ItemDetailEquipContentBulletExDamage.lua, lines 63-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:_SetDamageAddition]
ItemDetailEquipContentBu_truncated.SetDamageAddition = function(self)
  local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
  local damageRate, armorDamageRate
  if ammoDataTable then
    for _, value in pairs(ammoDataTable) do
      if self._itemInfo.id == value.ItemId then
        damageRate = value.DamageRate
        armorDamageRate = value.ArmorDamageRate
        break
      end
    end
  end
  if self._targetGun then
    local weaponFeature = self._targetGun:GetFeature(EFeatureType.Weapon)
    local desc = weaponFeature:GetRawDescObj()
    if not self._weaponAttribute then
      self._weaponAttribute = FWeaponDataAttribute()
    end
    self._weaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._weaponAttribute, desc)
    local weaponDataAttr = self._weaponAttribute
    local damage, damageStr = WeaponHelperTool.GetWeaponAttDamge(weaponDataAttr)
    self._wtBasicAddition:SetText(MathUtil.GetTheSecondDecimal(damage * damageRate), self._wtBasicAddition.Detail)
    self._wtArmorAddition:SetText(MathUtil.GetTheSecondDecimal(damage * armorDamageRate), self._wtArmorAddition.Detail)
    self._wAccessoryTypeText:SetText(self._targetGun.name)
  else
    self._wtBasicAddition:SetText(MathUtil.GetTheSecondDecimal(damageRate), self._wtBasicAddition.Detail)
    self._wtArmorAddition:SetText(MathUtil.GetTheSecondDecimal(armorDamageRate), self._wtArmorAddition.Detail)
    self._wAccessoryTypeText:SetText("")
  end
end

-- Original source @ItemDetailEquipContentBulletExDamage.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentBu<truncated>][string:SetTargetGun]
ItemDetailEquipContentBu_truncated.SetTargetGun = function(self, gunItem)
  self._targetGun = gunItem
  self:_SetDamageAddition()
end

return ItemDetailEquipContentBu_truncated
