-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>
-- Debug sources: @SubSecondWeaponDetailBaseDamage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubSecondWeaponDetail_truncated = {}

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 21-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Ctor]
SubSecondWeaponDetail_truncated.Ctor = function(self)
  self._wtDesc = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtAttentPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_DRM_C_0", UIWidgetBase)
  self._wtAttentImage = self._wtAttentPanel:Wnd("WBP_ItemDetail_WeaponAttenImg", SubSecondWeaponDetailDamageAttenView)
  self._wtInterval1 = self._wtAttentPanel:Wnd("DFTextBlock_4", UITextBlock)
  self._wtInterval2 = self._wtAttentPanel:Wnd("DFTextBlock_5", UITextBlock)
  self._wtInterval3 = self._wtAttentPanel:Wnd("DFTextBlock_6", UITextBlock)
  self._wtInterval4 = self._wtAttentPanel:Wnd("DFTextBlock_7", UITextBlock)
  self._wtInterval5 = self._wtAttentPanel:Wnd("DFTextBlock_8", UITextBlock)
  self._wtDamageSite1 = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C", UIWidgetBase):Wnd("Injure", UITextBlock)
  self._wtDamageSite2 = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_1", UIWidgetBase):Wnd("Injure", UITextBlock)
  self._wtDamageSite3 = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_2", UIWidgetBase):Wnd("Injure", UITextBlock)
  self._wtDamageSite4 = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_3", UIWidgetBase):Wnd("Injure", UITextBlock)
  self._wtDamageSite5 = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_4", UIWidgetBase):Wnd("Injure", UITextBlock)
  self._wtDamageSite6 = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_5", UIWidgetBase):Wnd("Injure", UITextBlock)
  self._wtDamageSite7 = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_6", UIWidgetBase):Wnd("Injure", UITextBlock)
  self.BPDamageShowDistance = setdefault(self.BPDamageShowDistance, 10000)
  self.BpDamageScaleY = setdefault(self.BpDamageScaleY, 1)
  self._wtHarmItem = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Attribute_C_2", UIWidgetBase)
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetShow]
SubSecondWeaponDetail_truncated.SetShow = function(self, bShow)
  self._wtAttentImage:SetShow(bShow)
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Destroy]
SubSecondWeaponDetail_truncated.Destroy = function(self)
  self._weaponAttribute = nil
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 59-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:UpdateItem]
SubSecondWeaponDetail_truncated.UpdateItem = function(self, item, bPreview, bSinglePumpFireMode)
  self._itemInfo = item
  self._bPreview = bPreview
  self._bSinglePumpFireMode = bSinglePumpFireMode
  if not self._weaponAttribute then
    self._weaponAttribute = FWeaponDataAttribute()
  end
  local weaponDesc
  if self._bPreview then
    weaponDesc = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  else
    weaponDesc = item:GetRawDescObj()
  end
  self:SetFireType(weaponDesc)
  self._weaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._weaponAttribute, weaponDesc)
  local weaponDataAttr = self._weaponAttribute
  self:InitDamageSiteRate(weaponDataAttr)
  self:InitDamageDistanceView(weaponDataAttr)
  local text = ""
  local tipsCfg = ItemDetailLogic.GetWeaponTipsConfig(ItemDetailConfig.EWeaponDetailTipsType.BaseDamage)
  if tipsCfg then
    local title = tipsCfg.Title
    if tipsCfg.Texts:Num() > 0 then
      text = tipsCfg.Texts:Get(0)
    end
    self._wtDesc:SetText(text)
  end
  local curBulletId = 0
  if weaponDesc then
    curBulletId = weaponDesc:GetCurrentAmmoItemId()
  end
  local weaponID = weaponDataAttr.RecId
  local itemTable = ItemConfigTool.GetItemConfigById(weaponID)
  local damage, StrHarmValue = WeaponHelperTool.GetWeaponAttDamge(weaponDataAttr)
  local strProjectileNum
  if itemTable and ItemHelperTool.GetSubTypeById(weaponID) == ItemConfig.EWeaponItemType.Shotgun then
    if curBulletId ~= 0 then
      local AmmoConfig = WeaponHelperTool.GetAmmoConfig(curBulletId)
      if AmmoConfig and AmmoConfig.ProjectileNum > 1 then
        local StrVaule = tostring(AmmoConfig.ProjectileNum)
        StrVaule = string.gsub(StrVaule, "%.0+$", "")
        strProjectileNum = StrVaule
        StrHarmValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrHarmValue, strProjectileNum)
      end
    else
      strProjectileNum = WeaponAssemblyTool.GetProjectileNumPerShot(weaponDataAttr.recId)
      StrHarmValue = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.NumMultiNum, StrHarmValue, strProjectileNum)
    end
  end
  self._wtHarmItem:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtHarmItem:SetDescText(StrHarmValue)
  self._wtHarmItem:SetProgress(math.clamp(damage / 100, 0, 1))
  self._wtHarmItem:SetSliderNum(damage)
  self._wtHarmItem:SetCurProgress(damage / 100)
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 127-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:InitDamageSiteRate]
SubSecondWeaponDetail_truncated.InitDamageSiteRate = function(self, weaponDataAttr)
  local HeadDamageRate = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("HeadDamageRate", weaponDataAttr), 3)
  local ThoraxDamageRate = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("ThoraxDamageRate", weaponDataAttr), 3)
  local ThoraxUpperDamageRate = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("ThoraxUpperDamageRate", weaponDataAttr), 3)
  local LegDamageRate = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("LegDamageRate", weaponDataAttr), 3)
  local LegUpperDamageRate = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("LegUpperDamageRate", weaponDataAttr), 3)
  local ArmDamageRate = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("ArmDamageRate", weaponDataAttr), 3)
  local ArmUpperDamageRate = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("ArmUpperDamageRate", weaponDataAttr), 3)
  local Damege = WeaponHelperTool.GetWeaponAttDamge(weaponDataAttr)
  local HeadDamage = HeadDamageRate * Damege
  local ThoraxDamage = ThoraxDamageRate * Damege
  local ThoraxUpperDamage = ThoraxUpperDamageRate * Damege
  local LegDamage = LegDamageRate * Damege
  local LegUpperDamage = LegUpperDamageRate * Damege
  local ArmDamage = ArmDamageRate * Damege
  local ArmUpperDamage = ArmUpperDamageRate * Damege
  self._wtDamageSite1:SetText(StringUtil.SequentialFormat("{0}", math.floor(ArmUpperDamage)))
  self._wtDamageSite2:SetText(StringUtil.SequentialFormat("{0}", math.floor(ThoraxDamage)))
  self._wtDamageSite3:SetText(StringUtil.SequentialFormat("{0}", math.floor(ThoraxUpperDamage)))
  self._wtDamageSite4:SetText(StringUtil.SequentialFormat("{0}", math.floor(LegUpperDamage)))
  self._wtDamageSite5:SetText(StringUtil.SequentialFormat("{0}", math.floor(ArmDamage)))
  self._wtDamageSite6:SetText(StringUtil.SequentialFormat("{0}", math.floor(LegDamage)))
  self._wtDamageSite7:SetText(StringUtil.SequentialFormat("{0}", math.floor(HeadDamage)))
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 157-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:InitDamageDistanceView]
SubSecondWeaponDetail_truncated.InitDamageDistanceView = function(self, weaponDataAttr)
  local damageAttens = WeaponHelperTool.GetWeaponDamageAtten(weaponDataAttr)
  local bulletData = WeaponHelperTool.GetWeaponDataBullet(weaponDataAttr)
  local Interval1 = 0
  local Interval2 = 2500
  local Interval3 = 5000
  local Interval4 = 7500
  local Interval5 = 10000
  if bulletData.AttenShowDistances:Num() > 3 then
    Interval2 = bulletData.AttenShowDistances:Get(0)
    Interval3 = bulletData.AttenShowDistances:Get(1)
    Interval4 = bulletData.AttenShowDistances:Get(2)
    Interval5 = bulletData.AttenShowDistances:Get(3)
  end
  self.BPDamageShowDistance = Interval5
  local maxShowDistance = self.BPDamageShowDistance
  local maxDistance = bulletData.MaxDistance
  local width = self._wtAttentImage.Slot:GetSize().X
  local height = self._wtAttentImage.Slot:GetSize().Y
  local scaleX = 1 / maxShowDistance * width
  local scaleY = 1 * height * self.BpDamageScaleY
  local points = {}
  local maxValue = 1
  local minValue = 0
  local lastValue = 1

  local function MakePoint(x, y)
    if x > maxDistance then
      loginfo("SubSecondWeaponDetailBaseDamage:InitDamageDistanceView MaxDistance or Distance error!")
      x = maxDistance
    end
    if x > maxShowDistance then
      x = maxShowDistance
    end
    return FVector2D(x * scaleX, (1 - y) * scaleY)
  end

  table.insert(points, MakePoint(0, maxValue))
  table.insert(points, MakePoint(bulletData.ValidDistance, maxValue))
  if bulletData.ValidDistance < self.BPDamageShowDistance then
    for index = 0, damageAttens:Num() - 1 do
      local atten = damageAttens:Get(index)
      if atten.BlendMode == EDamageAttenBlendMode.BlendMode_Dest then
        if index == 0 then
          local prevpoint = MakePoint(bulletData.ValidDistance, atten.DamageRate)
          table.insert(points, prevpoint)
        else
          local prevAtten = damageAttens:Get(index - 1)
          local prevpoint = MakePoint(prevAtten.Distance, atten.DamageRate)
          table.insert(points, prevpoint)
        end
        local point = MakePoint(atten.Distance, atten.DamageRate)
        table.insert(points, point)
        lastValue = atten.DamageRate
        if maxShowDistance <= atten.Distance then
          break
        end
      elseif atten.BlendMode == EDamageAttenBlendMode.BlendMode_LinearLerp then
      end
    end
  end
  if maxShowDistance > maxDistance then
    table.insert(points, MakePoint(maxDistance, lastValue))
    table.insert(points, MakePoint(maxDistance, minValue))
    if 0 < minValue then
      table.insert(points, MakePoint(maxShowDistance, minValue))
    end
  else
    table.insert(points, MakePoint(maxShowDistance, lastValue))
  end
  self._wtAttentImage:SetupPoints(points)
  self._wtInterval1:SetText(tostring(Interval1))
  self._wtInterval2:SetText(string.format("%d", Interval2 / 100))
  self._wtInterval3:SetText(string.format("%d", Interval3 / 100))
  self._wtInterval4:SetText(string.format("%d", Interval4 / 100))
  self._wtInterval5:SetText(string.format(ItemDetailConfig.Loc.weaponRange2, maxShowDistance / 100))
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 275-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnHide]
SubSecondWeaponDetail_truncated.OnHide = function(self)
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 281-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:CalcWeaponHarm]
SubSecondWeaponDetail_truncated.CalcWeaponHarm = function(self, damageValue, armorDamageValue)
  local curBulletId
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:GetRawDescObj() then
    curBulletId = weaponFeature:GetRawDescObj():GetCurrentAmmoItemId()
  else
    return damageValue, armorDamageValue
  end
  local harmValue = damageValue
  local armorDamageValue = armorDamageValue
  if curBulletId ~= 0 then
    local bulletCfg = WeaponHelperTool.GetAmmoConfig(curBulletId)
    if bulletCfg then
      harmValue = harmValue * bulletCfg.DamageRate
      armorDamageValue = armorDamageValue * bulletCfg.ArmorDamageRate
    end
  end
  return math.round(harmValue), math.round(armorDamageValue)
end

-- Original source @SubSecondWeaponDetailBaseDamage.lua, lines 304-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetFireType]
SubSecondWeaponDetail_truncated.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self._bSinglePumpFireMode
  if bSinglePumpFireMode == nil then
    bSinglePumpFireMode = false
  end
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

return SubSecondWeaponDetail_truncated
