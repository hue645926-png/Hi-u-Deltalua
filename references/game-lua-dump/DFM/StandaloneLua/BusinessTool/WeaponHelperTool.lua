-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.WeaponHelperTool
-- Debug sources: @WeaponHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponHelperTool = {}

-- Original source @WeaponHelperTool.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAttributeConfig].<upvalue:GetWeaponDataTable>
WeaponHelperTool.GetWeaponAttributeConfig = function()
  return Facade.TableManager:GetTable("WeaponBase/WeaponAttributeTable")
end

-- Original source @WeaponHelperTool.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAmmoTypeByItemId].<upvalue:GetAmmoDataTable>
WeaponHelperTool.GetAmmoTypeByItemId = function()
  return Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
end

-- Original source @WeaponHelperTool.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAttackLevelConfig].<upvalue:GetAttackLevelCorrectionTable>
WeaponHelperTool.GetAttackLevelConfig = function()
  return Facade.TableManager:GetTable("Damage/AttackLevelCorrectionTable")
end

-- Original source @WeaponHelperTool.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPoorWeaponAttDamge].<upvalue:GetPoorWeaponDataTable>
WeaponHelperTool.GetPoorWeaponAttDamge = function()
  return Facade.TableManager:GetTable("PoorWeapon/PoorWeaponTable")
end

-- Original source @WeaponHelperTool.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPoorWeaponAttDamge].<upvalue:GetPoorFunctionDataTable>
WeaponHelperTool.GetPoorWeaponAttDamge__L48_50 = function()
  return Facade.TableManager:GetTable("PoorWeapon/PoorFunctionTable")
end

-- Original source @WeaponHelperTool.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAttackerValueConfig].<upvalue:GetAttackerValueTable>
WeaponHelperTool.GetAttackerValueConfig = function()
  return Facade.TableManager:GetTable("Damage/AttackerValueTable")
end

-- Original source @WeaponHelperTool.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetDamagePointValueConfig].<upvalue:GetDamagePointValue>
WeaponHelperTool.GetDamagePointValueConfig = function()
  return Facade.TableManager:GetTable("Damage/DamagePointValue")
end

-- Original source @WeaponHelperTool.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAllEquipedWeapons].<upvalue:GetCharacter>
WeaponHelperTool.GetAllEquipedWeapons = function()
  return Facade.GameFlowManager:GetCharacter()
end

-- Original source @WeaponHelperTool.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:Reload]
WeaponHelperTool.GetWeaponWrapper_Reload = function(self)
  return self._weapon:WeaponReload()
end

-- Original source @WeaponHelperTool.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:SetWeaponGid]
WeaponHelperTool.GetWeaponWrapper_SetWeaponGid = function(self, WeaponGid)
  self._weapon = GetCharacter():GetWeaponByGuid(WeaponGid)
end

-- Original source @WeaponHelperTool.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:GetChangeClipTime]
WeaponHelperTool.GetWeaponWrapper_GetChangeClipTime = function(self)
  return self._weapon:GetChangeClipTime()
end

-- Original source @WeaponHelperTool.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:GetWeaponObject]
WeaponHelperTool.GetWeaponWrapper_GetWeaponObject = function(self)
  return self._weapon
end

-- Original source @WeaponHelperTool.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:GetGid]
WeaponHelperTool.GetWeaponWrapper_GetGid = function(self)
  return self._weapon.WeaponGuid
end

-- Original source @WeaponHelperTool.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:CanChangeClip]
WeaponHelperTool.GetWeaponWrapper_CanChangeClip = function(self)
  if not self._weapon then
    return false
  end
  return self._weapon:CanChangeClip()
end

-- Original source @WeaponHelperTool.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:GetCurAmmoCount]
WeaponHelperTool.GetWeaponWrapper_GetCurAmmoCount = function(self)
  return self._weapon:GetCurAmmoCount()
end

-- Original source @WeaponHelperTool.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper].<upvalue:WeaponWrapper>[string:GetCarriedAmmoCount]
WeaponHelperTool.GetWeaponWrapper_GetCarriedAmmoCount = function(self)
  return self._weapon:GetCarriedAmmoCount()
end

-- Original source @WeaponHelperTool.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAttributeConfig]
WeaponHelperTool.GetWeaponAttributeConfig__L107_109 = function(WeaponItemId)
  return GetWeaponDataTable():GetRowByColumn("recId", WeaponItemId)
end

-- Original source @WeaponHelperTool.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAmmoConfig]
WeaponHelperTool.GetAmmoConfig = function(AmmoItemId)
  return GetAmmoDataTable():GetRowByColumn("ItemId", AmmoItemId)
end

-- Original source @WeaponHelperTool.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAttackLevelConfig]
WeaponHelperTool.GetAttackLevelConfig__L115_117 = function(GroupId)
  return GetAttackLevelCorrectionTable():GetRowByColumn("GroupId", GroupId)
end

-- Original source @WeaponHelperTool.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAttackerValueConfig]
WeaponHelperTool.GetAttackerValueConfig__L119_121 = function(AttackerValueId)
  return GetAttackerValueTable():GetRowByColumn("AttackerValueId", AttackerValueId)
end

-- Original source @WeaponHelperTool.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetDamagePointValueConfig]
WeaponHelperTool.GetDamagePointValueConfig__L123_125 = function(AttackerValueId)
  return GetDamagePointValue():GetRowByColumn("AttackerValueId", AttackerValueId)
end

-- Original source @WeaponHelperTool.lua, lines 127-134.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapper]
WeaponHelperTool.GetWeaponWrapper = function(WeaponOrGid)
  if type(WeaponOrGid) == "table" then
    return WeaponOrGid
  end
  local Wrapper = WeaponWrapper:New(WeaponOrGid)
  Wrapper:SetWeaponGid(WeaponOrGid)
  return Wrapper
end

-- Original source @WeaponHelperTool.lua, lines 136-142.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponWrapperByItem]
WeaponHelperTool.GetWeaponWrapperByItem = function(WeaponItem)
  local WeaponGid = WeaponHelperTool.GetWeaponGid(WeaponItem)
  if WeaponGid then
    return WeaponHelperTool.GetWeaponWrapper(WeaponGid)
  end
  return nil
end

-- Original source @WeaponHelperTool.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAllEquipedWeapons]
WeaponHelperTool.GetAllEquipedWeapons__L144_146 = function()
  local Character = GetCharacter()
end

-- Original source @WeaponHelperTool.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponGid]
WeaponHelperTool.GetWeaponGid = function(WeaponItem)
  local RawPropInfo = WeaponItem.rawPropInfo
  if not RawPropInfo then
    return
  end
  return RawPropInfo.gid
end

-- Original source @WeaponHelperTool.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponItemId]
WeaponHelperTool.GetWeaponItemId = function(WeaponItem)
  local RawPropInfo = WeaponItem.rawPropInfo
  if not RawPropInfo then
    return
  end
  return RawPropInfo.id
end

-- Original source @WeaponHelperTool.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponDataAttribute]
WeaponHelperTool.GetWeaponDataAttribute = function(WeaponDataAttr, WeaponDesc)
  return UWeaponDisplayUtil.GetWeaponDataAttrByWeaponDesc(WeaponDataAttr, WeaponDesc)
end

-- Original source @WeaponHelperTool.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponDisplayAttributeValues]
WeaponHelperTool.GetWeaponDisplayAttributeValues = function(DisplayIds, WeaponDataAttribute)
  return UWeaponDisplayUtil.CalcDisplayValues(DisplayIds, WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAttributeDetailValues]
WeaponHelperTool.GetWeaponAttributeDetailValues = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.CalcAllAttributeDetailValues(WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 181-184.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponRecoliArray]
WeaponHelperTool.GetWeaponRecoliArray = function(WeaponDataAttribute, num)
  num = setdefault(num, 5)
  return UWeaponDisplayUtil.GetWeaponRecoliArray(WeaponDataAttribute, num)
end

-- Original source @WeaponHelperTool.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponDamageAtten]
WeaponHelperTool.GetWeaponDamageAtten = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.GetWeaponDamageAtten(WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 192-194.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponDataBullet]
WeaponHelperTool.GetWeaponDataBullet = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.GetWeaponDataBullet(WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 199-201.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponClipSize]
WeaponHelperTool.GetWeaponClipSize = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.CalcAttributeValue("WeaponClipAmmoCount", WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 204-210.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetCurAmmoCountInClip]
WeaponHelperTool.GetCurAmmoCountInClip = function(WeaponDesc)
  if WeaponDesc then
    return WeaponDesc:GetAmmoCountInClip()
  else
    return 0
  end
end

-- Original source @WeaponHelperTool.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMaxCarriedAmmoCount]
WeaponHelperTool.GetMaxCarriedAmmoCount = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.CalcAttributeValue("MaxCarriedAmmoCount", WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetCarriedAmmoCount]
WeaponHelperTool.GetCarriedAmmoCount = function(WeaponDesc)
  return WeaponDesc:GetCarriedAmmoCount()
end

-- Original source @WeaponHelperTool.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponFireSpeed]
WeaponHelperTool.GetWeaponFireSpeed = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.CalcAttributeValue("FireSpeed", WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAmmoType]
WeaponHelperTool.GetWeaponAmmoType = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.CalcAttributeValue("ammoType", WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 234-241.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAmmoTypeByAmmoId]
WeaponHelperTool.GetAmmoTypeByAmmoId = function(id)
  local ammoDataTable = GetAmmoDataTable()
  if ammoDataTable[id] then
    return ammoDataTable[id].type
  else
    return nil
  end
end

-- Original source @WeaponHelperTool.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAmmoTypeByItemId]
WeaponHelperTool.GetAmmoTypeByItemId__L243_245 = function(id)
  return GetAmmoDataTable():GetRowFieldByColumn("ItemId", id, "Type")
end

-- Original source @WeaponHelperTool.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAmmoCaliberByAmmoType]
WeaponHelperTool.GetAmmoCaliberByAmmoType = function(ammoType)
  return GetAmmoDataTable():GetRowFieldByColumn("Type", ammoType, "AmmoCaliber")
end

-- Original source @WeaponHelperTool.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAmmoCaliberByAmmoId]
WeaponHelperTool.GetAmmoCaliberByAmmoId = function(ammoId)
  return GetAmmoDataTable():GetRowFieldByColumn("ItemId", ammoId, "AmmoCaliber")
end

-- Original source @WeaponHelperTool.lua, lines 255-258.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponDetailValueStrById]
WeaponHelperTool.GetWeaponDetailValueStrById = function(value, attributeId)
  local attributeDetailRow = UWeaponAttributeDetailManager:Get():GetRow(attributeId)
  return WeaponHelperTool.GetWeaponDetailValueStr(value, attributeDetailRow)
end

-- Original source @WeaponHelperTool.lua, lines 260-278.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponDetailValueStr]
WeaponHelperTool.GetWeaponDetailValueStr = function(value, attributeDetailRow)
  local suffix = ""
  if attributeDetailRow.ValueType == EWeaponAttributeValueType.Percentage then
    suffix = "%"
    value = value * 100
  elseif attributeDetailRow.ValueType == EWeaponAttributeValueType.Normal then
  end
  if attributeDetailRow.RoundNum == 0 then
    value = math.round(value)
  else
    local round = 10 ^ attributeDetailRow.RoundNum
    value = math.round(value * round) / round
  end
  return tostring(value) .. attributeDetailRow.UnitName .. suffix
end

-- Original source @WeaponHelperTool.lua, lines 285-307.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAttDamge]
WeaponHelperTool.GetWeaponAttDamge = function(WeaponDataAttribute)
  local damage = UWeaponDisplayUtil.CalcAttributeDetailValue("Damage", WeaponDataAttribute)
  local damageStr = WeaponHelperTool.GetWeaponDetailValueStrById(damage, "Damage")
  return damage, damageStr
end

-- Original source @WeaponHelperTool.lua, lines 309-312.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponArmorDamge]
WeaponHelperTool.GetWeaponArmorDamge = function(WeaponDataAttribute)
  local armorDamage = UWeaponDisplayUtil.CalcAttributeDetailValue("ArmorDamage", WeaponDataAttribute)
  return armorDamage
end

-- Original source @WeaponHelperTool.lua, lines 314-328.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPoorWeaponAttDamge]
WeaponHelperTool.GetPoorWeaponAttDamge__L314_328 = function(WeaponDataAttribute, poorWeaponId)
  local damage = UWeaponDisplayUtil.CalcAttributeDetailValue("Damage", WeaponDataAttribute)
  local poorWeaponTable = GetPoorWeaponDataTable()
  local poorWeaponCfg = poorWeaponTable[poorWeaponId]
  local damageRate = 1
  if poorWeaponCfg then
    local poorFunctionTable = GetPoorFunctionDataTable()
    damageRate = poorFunctionTable[poorWeaponCfg.PoorFunctionId].DamageRate
  else
    logwarning("WeaponHelperTool.GetPoorWeaponAttDamge poorWeaponCfg is nil, poorWeaponId:", poorWeaponId)
  end
  damage = damage * damageRate
  local damageStr = WeaponHelperTool.GetWeaponDetailValueStrById(damage, "Damage")
  return damage, damageStr
end

-- Original source @WeaponHelperTool.lua, lines 332-371.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:_TryGetVariableFireRateRangeStr]
WeaponHelperTool.TryGetVariableFireRateRangeStr = function(WeaponDataAttribute, baseFireRate)
  if not WeaponDataAttribute or not WeaponDataAttribute.bEnableVariableFireRate then
    return nil
  end
  local curves = WeaponDataAttribute.VariableFireRateCurves
  local curveIndex = WeaponDataAttribute.VariableFireRateCurveIndex or 0
  local clipAmmo = UWeaponDisplayUtil.CalcAttributeDetailValue("ClipAmmo", WeaponDataAttribute) or 0
  if not curves or 0 >= curves:Num() or curveIndex >= curves:Num() then
    return nil
  end
  local softCurve = curves:Get(curveIndex)
  local floatCurvePath = FLuaHelper.SoftObjectPtrToString(softCurve)
  local curve = slua.dontCallLoadObject(floatCurvePath)
  if not curve then
    return nil
  end
  local rateAtStart = curve:GetFloatValue(0)
  local rateAtClipEnd = curve:GetFloatValue(clipAmmo)
  if not (rateAtStart and not (rateAtStart <= 0) and rateAtClipEnd) or rateAtClipEnd <= 0 then
    return nil
  end
  local minRate = baseFireRate / rateAtStart
  local maxRate = baseFireRate / rateAtClipEnd
  local formattedMin = MathUtil.GetNumberFormatStr(math.round(minRate))
  local formattedMax = MathUtil.GetNumberFormatStr(math.round(maxRate))
  local rangeStr = Module.ItemDetail.Config.Loc.weaponFireSpeedRange
  rangeStr = string.gsub(rangeStr, "%%[ds]", formattedMin, 1)
  rangeStr = string.gsub(rangeStr, "%%[ds]", formattedMax, 1)
  return rangeStr
end

-- Original source @WeaponHelperTool.lua, lines 375-388.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAttFireRate]
WeaponHelperTool.GetWeaponAttFireRate = function(WeaponDataAttribute)
  local fireRate = UWeaponDisplayUtil.CalcAttributeDetailValue("FireRate", WeaponDataAttribute)
  local rangeStr = WeaponHelperTool._TryGetVariableFireRateRangeStr(WeaponDataAttribute, fireRate)
  if rangeStr then
    return fireRate, rangeStr
  end
  local formattedFireRate = MathUtil.GetNumberFormatStr(math.round(fireRate))
  local fireRateStr = string.gsub(Module.ItemDetail.Config.Loc.weaponFireSpeed, "%%[ds]", formattedFireRate, 1)
  return fireRate, fireRateStr
end

-- Original source @WeaponHelperTool.lua, lines 390-395.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:IsDualClipMag]
WeaponHelperTool.IsDualClipMag = function(propInfo)
  if not propInfo or not WeaponAssemblyTool.HasDualClipMagByPropinfo then
    return false
  end
  return WeaponAssemblyTool.HasDualClipMagByPropinfo(propInfo)
end

-- Original source @WeaponHelperTool.lua, lines 397-405.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetDualClipMagAmmoStr]
WeaponHelperTool.GetDualClipMagAmmoStr = function(clipAmmo)
  local dualMagClipAmmo = Module.ItemDetail.Config.Loc.dualMagClipAmmo
  if not dualMagClipAmmo then
    return nil
  end
  local dualClipAmmo = math.floor((tonumber(clipAmmo) or 0) / 2)
  return string.format(dualMagClipAmmo, dualClipAmmo, dualClipAmmo)
end

-- Original source @WeaponHelperTool.lua, lines 408-415.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAttCarriedAmmoCount]
WeaponHelperTool.GetWeaponAttCarriedAmmoCount = function(WeaponDataAttribute, weaponData)
  local ClipAmmo = UWeaponDisplayUtil.CalcAttributeDetailValue("ClipAmmo", WeaponDataAttribute)
  local ClipAmmoStr = WeaponHelperTool.IsDualClipMag(weaponData) and WeaponHelperTool.GetDualClipMagAmmoStr(ClipAmmo) or nil
  ClipAmmoStr = ClipAmmoStr or WeaponHelperTool.GetWeaponDetailValueStrById(ClipAmmo, "ClipAmmo")
  return ClipAmmo, ClipAmmoStr
end

-- Original source @WeaponHelperTool.lua, lines 418-422.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAttMaxCarriedAmmo]
WeaponHelperTool.GetWeaponAttMaxCarriedAmmo = function(WeaponDataAttribute)
  local MaxCarriedAmmo = UWeaponDisplayUtil.CalcAttributeDetailValue("MaxCarriedAmmo", WeaponDataAttribute)
  local MaxCarriedAmmoStr = WeaponHelperTool.GetWeaponDetailValueStrById(MaxCarriedAmmo, "MaxCarriedAmmo")
  return MaxCarriedAmmo, MaxCarriedAmmoStr
end

-- Original source @WeaponHelperTool.lua, lines 425-427.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPenetrateLevel]
WeaponHelperTool.GetPenetrateLevel = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.CalcAttributeDetailValue("PenetrateLevel", WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 430-436.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetFlySpeed]
WeaponHelperTool.GetFlySpeed = function(WeaponDataAttribute)
  local initSpeed = UWeaponDisplayUtil.CalcAttributeDetailValue("BulletFlySpeed", WeaponDataAttribute)
  local initSpeedValue = MathUtil.GetRoundingNum(initSpeed / 100)
  local formattedInitSpeed = MathUtil.GetNumberFormatStr(initSpeedValue)
  local initSpeedStr = string.gsub(Module.ItemDetail.Config.Loc.weaponInitSpeed, "%%[ds]", formattedInitSpeed, 1)
  return initSpeedValue, initSpeedStr
end

-- Original source @WeaponHelperTool.lua, lines 439-441.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetFireMode]
WeaponHelperTool.GetFireMode = function(WeaponDataAttribute)
  return UWeaponDisplayUtil.GetFireMode(WeaponDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 444-452.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponAmmoTypeStr]
WeaponHelperTool.GetWeaponAmmoTypeStr = function(ammoType)
  local ret = GetAmmoDataTable():GetRowFieldByColumn("Type", ammoType, "ShortTypeName")
  if ret then
    return ret
  else
    loginfo("cant find ammoId by ammoType" .. ammoType)
    return NSLOCTEXT("GlobalText", "WeaponHelperTool", "无效弹药类型")
  end
end

-- Original source @WeaponHelperTool.lua, lines 454-462.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetRecIdByWeaponPresetId]
WeaponHelperTool.GetRecIdByWeaponPresetId = function(presetId)
  if not presetId then
    return nil
  end
  local row = UGunPresetTableManager.Get():GetRow(presetId)
  local recId = row and row.recId or 0
  return recId
end

-- Original source @WeaponHelperTool.lua, lines 464-508.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetProsAndConsByPartsId]
WeaponHelperTool.GetProsAndConsByPartsId = function(id)
  local info = UPartsDataTableManager.Get():GetPartDataRow(id)
  local outInfo = {}
  local buffInfo = {}
  local debuffInfo = {}
  if info then
    for idx, value in ipairs(info.ProsList) do
      local resultStr
      local params = {}
      if value.Params then
        for _, val in pairs(value.Params) do
          table.insert(params, val)
        end
        for i = #value.Params, #string.split(value.BuffText, "%") - 2 do
          table.insert(params, " ")
        end
        resultStr = string.format(value.BuffText, unpack(params))
      else
        resultStr = value.BuffText
      end
      table.insert(buffInfo, resultStr)
    end
    for idx, value in ipairs(info.ConsList) do
      local resultStr
      local params = {}
      if value.Params then
        for _, val in pairs(value.Params) do
          table.insert(params, val)
        end
        for i = #value.Params, #string.split(value.BuffText, "%") - 2 do
          table.insert(params, " ")
        end
        resultStr = string.format(value.BuffText, unpack(params))
      else
        resultStr = value.BuffText
      end
      table.insert(debuffInfo, resultStr)
    end
    outInfo.buffInfo = buffInfo
    outInfo.debuffInfo = debuffInfo
  end
  return outInfo
end

-- Original source @WeaponHelperTool.lua, lines 510-576.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetProsAndConsByPartsIdType2]
WeaponHelperTool.GetProsAndConsByPartsIdType2 = function(id)
  local info = UPartsDataTableManager.Get():GetPartDataRow(id)
  local outInfo = {}
  local buffInfo = {}
  local debuffInfo = {}
  if info then
    for idx, value in ipairs(info.ProsList) do
      local resultStr
      local params = {}
      if value.Params then
        for _, val in pairs(value.Params) do
          if string.sub(val, 1, 2) == "10" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            local partsAttri = PartsAttriNameTable[tonumber(val)]
            if partsAttri then
              val = partsAttri.AttributesName
            end
          end
          if val then
            table.insert(params, val)
          else
            log("val is nil, please check it!")
          end
        end
        for i = #value.Params, #string.split(value.BuffText, "%") - 2 do
          table.insert(params, " ")
        end
        resultStr = string.format(value.BuffText, unpack(params))
      else
        resultStr = value.BuffText
      end
      table.insert(buffInfo, resultStr)
    end
    for idx, value in ipairs(info.ConsList) do
      local resultStr
      local params = {}
      if value.Params then
        for _, val in pairs(value.Params) do
          if string.sub(val, 1, 2) == "10" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            val = PartsAttriNameTable[tonumber(val)].AttributesName
          end
          if val then
            table.insert(params, val)
          else
            log("val is nil, please check it!")
          end
        end
        for i = #value.Params, #string.split(value.BuffText, "%") - 2 do
          table.insert(params, " ")
        end
        resultStr = string.format(value.BuffText, unpack(params))
      else
        resultStr = value.BuffText
      end
      table.insert(debuffInfo, resultStr)
    end
    outInfo.buffInfo = buffInfo
    outInfo.debuffInfo = debuffInfo
  end
  return outInfo
end

-- Original source @WeaponHelperTool.lua, lines 578-672.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetProsAndConsByPartsIdType3]
WeaponHelperTool.GetProsAndConsByPartsIdType3 = function(id)
  local info = UPartsDataTableManager.Get():GetPartDataRow(id)
  local outInfo = {}
  local buffInfo = {}
  local debuffInfo = {}
  if info then
    for idx, value in ipairs(info.ProsList) do
      local resultStr
      local params = {}
      if value.Params then
        local attrDesc
        local showStr = ""
        local param = {}
        local i = 1
        for _, val in pairs(value.Params) do
          if string.sub(val, 1, 3) == "100" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            if PartsAttriNameTable[tonumber(val)] then
              attrDesc = PartsAttriNameTable[tonumber(val)].AttributesName
            else
              logerror(string.format("[WeaponHelperTool.GetProsAndConsByPartsIdType3]:PartsDataTable is there %s", val))
            end
          else
            showStr = showStr .. val
          end
        end
        param.value1 = showStr
        if attrDesc and param then
          resultStr = StringUtil.Key2StrFormat(attrDesc, param)
        end
      else
        resultStr = ""
      end
      table.insert(buffInfo, resultStr)
    end
    for idx, value in ipairs(info.ConsList) do
      local resultStr
      local params = {}
      if value.Params then
        local attrDesc
        local param = {}
        local showStr = ""
        local i = 1
        for _, val in pairs(value.Params) do
          if string.sub(val, 1, 3) == "100" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            if PartsAttriNameTable[tonumber(val)] then
              attrDesc = PartsAttriNameTable[tonumber(val)].AttributesName
            else
              logerror(string.format("[WeaponHelperTool.GetProsAndConsByPartsIdType3]:PartsDataTable is there %s", val))
            end
          else
            showStr = showStr .. val
          end
        end
        param.value1 = showStr
        if attrDesc and param then
          resultStr = StringUtil.Key2StrFormat(attrDesc, param)
        end
      else
        resultStr = ""
      end
      table.insert(debuffInfo, resultStr)
    end
    outInfo.buffInfo = buffInfo
    outInfo.debuffInfo = debuffInfo
  end
  return outInfo
end

-- Original source @WeaponHelperTool.lua, lines 675-787.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetProsAndConsByPartsIdType4]
WeaponHelperTool.GetProsAndConsByPartsIdType4 = function(id)
  local info = UPartsDataTableManager.Get():GetPartDataRow(id)
  local outInfo = {}
  local buffInfo = {}
  local debuffInfo = {}
  if info then
    for idx, value in ipairs(info.ProsList) do
      local resultStr
      local params = {}
      local num = 0
      if value.Params then
        local attrDesc
        local showStr = ""
        local param = {}
        local i = 1
        for index, val in pairs(value.Params) do
          if string.sub(val, 1, 3) == "100" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            if PartsAttriNameTable[tonumber(val)] then
              attrDesc = PartsAttriNameTable[tonumber(val)].AttributesName
            else
              logerror(string.format("[WeaponHelperTool.GetProsAndConsByPartsIdType3]:PartsDataTable is there %s", val))
            end
          elseif index == 0 then
            local tmpNum = string.sub(val, 2, 2)
            if #tmpNum ~= 0 then
              num = tonumber(tmpNum) or 0
            end
          else
            showStr = showStr .. val
          end
        end
        param.value1 = showStr
        if attrDesc and param then
          resultStr = StringUtil.Key2StrFormat(attrDesc, param)
        end
      else
        resultStr = ""
      end
      table.insert(buffInfo, {txt = resultStr, num = num})
    end
    for idx, value in ipairs(info.ConsList) do
      local resultStr
      local params = {}
      local num = 0
      if value.Params then
        local attrDesc
        local param = {}
        local showStr = ""
        local i = 1
        for index, val in pairs(value.Params) do
          if string.sub(val, 1, 3) == "100" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            if PartsAttriNameTable[tonumber(val)] then
              attrDesc = PartsAttriNameTable[tonumber(val)].AttributesName
            else
              logerror(string.format("[WeaponHelperTool.GetProsAndConsByPartsIdType3]:PartsDataTable is there %s", val))
            end
          elseif index == 0 then
            local tmpNum = string.sub(val, 2, 2)
            if #tmpNum ~= 0 then
              num = tonumber(tmpNum) or 0
            end
          else
            showStr = showStr .. val
          end
        end
        param.value1 = showStr
        if attrDesc and param then
          resultStr = StringUtil.Key2StrFormat(attrDesc, param)
        end
      else
        resultStr = ""
      end
      table.insert(debuffInfo, {txt = resultStr, num = num})
    end
    outInfo.buffInfo = buffInfo
    outInfo.debuffInfo = debuffInfo
  end
  return outInfo
end

-- Original source @WeaponHelperTool.lua, lines 790-893.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetProsAndConsByBulletId]
WeaponHelperTool.GetProsAndConsByBulletId = function(id)
  local outInfo = {}
  local buffInfo = {}
  local debuffInfo = {}
  local prosListSOL, consListSOL
  local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
  if ammoDataTable then
    local row = ammoDataTable:GetRowByColumn("ItemId", id)
    if row then
      prosListSOL = row.ProsListSOL
      consListSOL = row.ConsListSOL
    end
    if prosListSOL and consListSOL then
      for idx, value in ipairs(prosListSOL) do
        local resultStr = ""
        local num = 0
        local attrDesc
        local showStr = ""
        local param = {}
        local numStr = ""
        for index, val in pairs(value.Params) do
          if string.sub(val, 1, 3) == "100" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            if PartsAttriNameTable[tonumber(val)] then
              attrDesc = PartsAttriNameTable[tonumber(val)].AttributesName
            else
              logerror(string.format("[WeaponHelperTool.GetProsAndConsByPartsIdType3]:PartsDataTable is there %s", val))
            end
          elseif string.sub(val, 1, 3) == "200" then
            numStr = string.sub(val, 4, string.len(val))
          elseif index == 0 then
            local tmpNum = string.sub(val, 2, 2)
            if #tmpNum ~= 0 then
              num = tonumber(tmpNum) or 0
            end
          else
            showStr = showStr .. val
          end
        end
        param.value1 = showStr
        if attrDesc and param then
          resultStr = StringUtil.Key2StrFormat(attrDesc, param)
        end
        if numStr ~= "" then
          resultStr = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.BuffEffectText, numStr, resultStr)
        end
        table.insert(buffInfo, {txt = resultStr, num = num})
      end
      for idx, value in ipairs(consListSOL) do
        local resultStr = ""
        local num = 0
        local attrDesc
        local showStr = ""
        local param = {}
        local numStr = ""
        for index, val in pairs(value.Params) do
          if string.sub(val, 1, 3) == "100" then
            local PartsAttriNameTable = Facade.TableManager:GetTable("WeaponPart/PartAttribute")
            if PartsAttriNameTable[tonumber(val)] then
              attrDesc = PartsAttriNameTable[tonumber(val)].AttributesName
            else
              logerror(string.format("[WeaponHelperTool.GetProsAndConsByPartsIdType3]:PartsDataTable is there %s", val))
            end
          elseif string.sub(val, 1, 3) == "200" then
            numStr = string.sub(val, 4, string.len(val))
          elseif index == 0 then
            local tmpNum = string.sub(val, 2, 2)
            if #tmpNum ~= 0 then
              num = tonumber(tmpNum) or 0
            end
          else
            showStr = showStr .. val
          end
        end
        param.value1 = showStr
        if attrDesc and param then
          resultStr = StringUtil.Key2StrFormat(attrDesc, param)
        end
        if numStr ~= "" then
          resultStr = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.BuffEffectText, numStr, resultStr)
        end
        table.insert(debuffInfo, {txt = resultStr, num = num})
      end
    else
      logerror("WeaponHelperTool.GetProsAndConsByBulletId: id not in AmmoDataTable! id: ", id)
    end
  end
  outInfo.buffInfo = buffInfo
  outInfo.debuffInfo = debuffInfo
  return outInfo
end

-- Original source @WeaponHelperTool.lua, lines 895-914.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetDebugInfoByPartsId]
WeaponHelperTool.GetDebugInfoByPartsId = function(id)
  local info = UPartsDataTableManager.Get():GetPartDataRow(id)
  local funcList = {}
  funcList = UPartsFunctionTableManager.Get():GetFuncRows(info.FunctionId, funcList)
  local groupFuncList = {}
  for key, value in pairs(funcList) do
    local Str = string.format("%d,%s,%s,%s", value.PartFunctionType, value.Param1, value.Param2, value.Param3)
    if groupFuncList[value.RowDescription] then
      groupFuncList[value.RowDescription] = groupFuncList[value.RowDescription] .. "\n" .. Str
    else
      groupFuncList[value.RowDescription] = Str
    end
  end
  local fullStr = ""
  for index, value in ipairs(table.tolist(groupFuncList)) do
    fullStr = fullStr .. value .. "\n"
  end
  return fullStr
end

-- Original source @WeaponHelperTool.lua, lines 916-924.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetExpSourceDesc]
WeaponHelperTool.GetExpSourceDesc = function(factorType)
  local t = Facade.TableManager:GetTable("WeaponSystem/WeaponLevelFormula")
  local ret = t:GetRowFieldByColumn("FactorType", factorType, "FactorDesc")
  if ret then
    return ret
  else
    return ""
  end
end

-- Original source @WeaponHelperTool.lua, lines 928-963.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponDescriptionFromSkinID]
WeaponHelperTool.GetWeaponDescriptionFromSkinID = function(skinID)
  local itemMainType = ItemHelperTool.GetMainTypeById(skinID)
  if itemMainType ~= EItemType.WeaponSkin then
    return
  end
  local itemSubType = ItemHelperTool.GetSubTypeById(skinID)
  local presetID, weaponSkinDataTable
  if itemSubType == ItemConfig.EWeaponItemType.Melee then
    weaponSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
    presetID = weaponSkinDataTable:GetRowField(skinID, "SkinApperaranceId")
  else
    weaponSkinDataTable = WeaponHelperTool.GetWeaponSkinDataTable()
    presetID = weaponSkinDataTable:GetRowField(skinID, "BlueprintId")
  end
  if presetID == nil then
    return nil
  end
  local presetConfig = UGunPresetTableManager.Get():GetGunByItemId(presetID)
  if presetConfig == nil then
    return nil
  end
  local partIndexs = {}
  local weaponDescription
  if itemSubType == ItemConfig.EWeaponItemType.Melee then
    local meleeWeaponId = weaponSkinDataTable:GetRowField(skinID, "MeleeWeaponID")
    weaponDescription = UAssembleWeaponDataLibrary.GetWeaponDescFromWeaponID(meleeWeaponId)
  else
    weaponDescription, partIndexs = UAssembleWeaponDataLibrary.GetWeaponDescAndPartIndexsFromPreset(presetConfig, partIndexs)
  end
  if isvalid(weaponDescription) then
    weaponDescription:SetSkin(skinID, 0)
  end
  RefUtil.AddRef(weaponDescription)
  return weaponDescription, partIndexs
end

-- Original source @WeaponHelperTool.lua, lines 967-978.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetIsBlueprintSolutionFromPropinfo]
WeaponHelperTool.GetIsBlueprintSolutionFromPropinfo = function(propinfo)
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  if skinID == 0 then
    return false
  end
  local blueprintWeaponDescription = WeaponHelperTool.GetWeaponDescriptionFromSkinID(skinID)
  local inWeaponDescription = WeaponAssemblyTool.PropInfo_To_Desc(propinfo)
  local bEqual = WeaponHelperTool.CompareWeaponDescription(blueprintWeaponDescription, inWeaponDescription)
  return bEqual
end

-- Original source @WeaponHelperTool.lua, lines 982-991.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:CompareWeaponDescriptionWithPresetID]
WeaponHelperTool.CompareWeaponDescriptionWithPresetID = function(presetID, inDesctiption)
  local presetConfig = UGunPresetTableManager.Get():GetGunByItemId(presetID)
  if presetConfig == nil then
    return nil
  end
  local presetDescription = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(presetConfig)
  local bEqual = WeaponHelperTool.CompareWeaponDescription(presetDescription, inDesctiption)
  return bEqual
end

-- Original source @WeaponHelperTool.lua, lines 993-1029.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:CompareWeaponPropInfo]
WeaponHelperTool.CompareWeaponPropInfo = function(lhs, rhs)
  local function fCompareWeaponPropInfo(lPropInfo, rPropInfo)
    if lPropInfo.id ~= rPropInfo.id then
      return false
    end
    local lComponents = lPropInfo.components
    local rComponents = rPropInfo.components
    if #lComponents ~= #rComponents then
      return false
    end
    local bEqual = true
    for _, lComponent in ipairs(lComponents) do
      local lSlot = lComponent.slot
      local lProp = lComponent.prop_data
      local rComponent = table.find(rComponents, function(v, k)
        return v.slot == lSlot
      end)
      if not rComponent then
        return false
      end
      local rProp = rComponent.prop_data
      bEqual = fCompareWeaponPropInfo(lProp, rProp)
      if not bEqual then
        return false
      end
    end
    return bEqual
  end

  local bEqual = true
  bEqual = fCompareWeaponPropInfo(lhs, rhs)
  return bEqual
end

-- Original source @WeaponHelperTool.lua, lines 1033-1078.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:CompareWeaponDescription]
WeaponHelperTool.CompareWeaponDescription = function(lhs, rhs, compareType)
  if isinvalid(lhs) or isinvalid(rhs) then
    return false
  end
  compareType = setdefault(compareType, EModularWeaponDescCompare.AllCompare)
  local bResult = lhs:CompareRenderResult(rhs, compareType)
  return bResult
end

-- Original source @WeaponHelperTool.lua, lines 1082-1096.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:CompareWeaponDescriptionSkin]
WeaponHelperTool.CompareWeaponDescriptionSkin = function(lhs, rhs)
  if isinvalid(lhs) or isinvalid(rhs) then
    return false
  end
  local lSkinID = lhs:GetSkinInfo().SkinId
  local rSkinID = rhs:GetSkinInfo().SkinId
  local lFancyColorID = lhs:GetSkinInfo().FancyColorID
  local rFancyColorID = rhs:GetSkinInfo().FancyColorID
  local bEqualSkinID = lSkinID == rSkinID
  local bEqualColorID = lFancyColorID == rFancyColorID
  if bEqualSkinID and bEqualColorID then
    return true
  end
  return false
end

-- Original source @WeaponHelperTool.lua, lines 1100-1112.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponSkinIDs]
WeaponHelperTool.GetWeaponSkinIDs = function(baseWeaponID)
  local datas
  local dataStore = Server.GunsmithServer:GetDataStore()
  if dataStore ~= nil then
    datas = dataStore:GetWeaponSkinIDsFromBaseWeaponID(baseWeaponID)
  end
  local bContains = false
  if datas ~= nil then
    bContains = 0 < #datas
  end
  return bContains, datas
end

-- Original source @WeaponHelperTool.lua, lines 1114-1123.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponSkinBaseWeaponID]
WeaponHelperTool.GetWeaponSkinBaseWeaponID = function(skinID)
  local dataTable = WeaponHelperTool.GetWeaponSkinDataTable()
  local key = tostring(skinID)
  local config = dataTable[key]
  if config == nil then
    return 0
  end
  return config.BaseWeaponId
end

-- Original source @WeaponHelperTool.lua, lines 1125-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponSkinDataTable]
WeaponHelperTool.GetWeaponSkinDataTable = function()
  return Facade.TableManager:GetTable("WeaponSkin/WeaponSkinDataTable")
end

-- Original source @WeaponHelperTool.lua, lines 1129-1131.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeWeaponSkinDataTable]
WeaponHelperTool.GetMeleeWeaponSkinDataTable = function()
  return Facade.TableManager:GetTable("WeaponSkin/MeleeWeaponSkinDataTable")
end

-- Original source @WeaponHelperTool.lua, lines 1133-1135.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponBluePrintDataTable]
WeaponHelperTool.GetWeaponBluePrintDataTable = function()
  return Facade.TableManager:GetTable("WeaponBlueprintDesc")
end

-- Original source @WeaponHelperTool.lua, lines 1137-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetRecFunctionTableDataTable]
WeaponHelperTool.GetRecFunctionTableDataTable = function()
  return Facade.TableManager:GetTable("WeaponPart/RecFunctionTable")
end

-- Original source @WeaponHelperTool.lua, lines 1141-1143.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetTunePartFunctionTable]
WeaponHelperTool.GetTunePartFunctionTable = function()
  return Facade.TableManager:GetTable("WeaponPart/TunePartFunctionTable")
end

-- Original source @WeaponHelperTool.lua, lines 1145-1149.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetTunePartFunctionTableRow]
WeaponHelperTool.GetTunePartFunctionTableRow = function(id)
  local dataTable = WeaponHelperTool.GetTunePartFunctionTable()
  local row = dataTable[id]
  return row
end

-- Original source @WeaponHelperTool.lua, lines 1151-1153.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetTunePartFunctionLocIDTable]
WeaponHelperTool.GetTunePartFunctionLocIDTable = function()
  return Facade.TableManager:GetTable("WeaponPart/TunePartFunctionLocIDTable")
end

-- Original source @WeaponHelperTool.lua, lines 1155-1159.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetTunePartFunctionLocIDTableRow]
WeaponHelperTool.GetTunePartFunctionLocIDTableRow = function(id)
  local dataTable = WeaponHelperTool.GetTunePartFunctionLocIDTable()
  local row = dataTable[id]
  return row
end

-- Original source @WeaponHelperTool.lua, lines 1161-1167.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetTunePartFunctionLocIDTableRowLocation]
WeaponHelperTool.GetTunePartFunctionLocIDTableRowLocation = function(id)
  local row = WeaponHelperTool.GetTunePartFunctionLocIDTableRow(id)
  if isinvalid(row) then
    return nil
  end
  return row.Loc
end

-- Original source @WeaponHelperTool.lua, lines 1169-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponPartsDataTableRow]
WeaponHelperTool.GetWeaponPartsDataTableRow = function(id)
  local row = UPartsDataTableManager.Get():GetPartDataRow(id)
  return row
end

-- Original source @WeaponHelperTool.lua, lines 1174-1181.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPendantOpenCollection]
WeaponHelperTool.GetPendantOpenCollection = function(pendantID)
  local pendantConfig = WeaponHelperTool.GetPendantTable()
  local row = pendantConfig[pendantID]
  if isinvalid(row) then
    return false
  end
  return row.OpenCollection
end

-- Original source @WeaponHelperTool.lua, lines 1183-1190.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPendantDisplayResources]
WeaponHelperTool.GetPendantDisplayResources = function(pendantID)
  local pendantConfig = WeaponHelperTool.GetPendantTable()
  local row = pendantConfig[pendantID]
  if isinvalid(row) then
    return false
  end
  return row.DisplayResources
end

-- Original source @WeaponHelperTool.lua, lines 1192-1199.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPendantMandelBrickID]
WeaponHelperTool.GetPendantMandelBrickID = function(pendantID)
  local pendantConfig = WeaponHelperTool.GetPendantTable()
  local row = pendantConfig[pendantID]
  if isinvalid(row) then
    return false
  end
  return row.MandelBrickID
end

-- Original source @WeaponHelperTool.lua, lines 1201-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPendantSeasonID]
WeaponHelperTool.GetPendantSeasonID = function(pendantID)
  local pendantConfig = WeaponHelperTool.GetPendantTable()
  local row = pendantConfig[pendantID]
  if isinvalid(row) then
    return false
  end
  return row.SeasonID
end

-- Original source @WeaponHelperTool.lua, lines 1210-1212.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPartsFunctionDataTable]
WeaponHelperTool.GetPartsFunctionDataTable = function()
  return Facade.TableManager:GetTable("WeaponPart/PartsFunctionDataTable")
end

-- Original source @WeaponHelperTool.lua, lines 1214-1220.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponFunctionIdByItemId]
WeaponHelperTool.GetWeaponFunctionIdByItemId = function(id)
  local row = WeaponHelperTool.GetWeaponPartsDataTableRow(id)
  if isinvalid(row) then
    return nil
  end
  return row.FunctionId
end

-- Original source @WeaponHelperTool.lua, lines 1235-1240.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponFunctionID2RulesIDTab]
WeaponHelperTool.GetWeaponFunctionID2RulesIDTab = function(functionId)
  if functionID2RulesID[functionId] then
    return functionID2RulesID[functionId]
  end
  return nil
end

-- Original source @WeaponHelperTool.lua, lines 1242-1244.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:ClearFunctionID2RulesIDCache]
WeaponHelperTool.ClearFunctionID2RulesIDCache = function()
  functionID2RulesID = {}
end

-- Original source @WeaponHelperTool.lua, lines 1246-1248.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponpFunctionTableRowByFunctionId]
WeaponHelperTool.GetWeaponpFunctionTableRowByFunctionId = function(functionId)
  return WeaponHelperTool.GetPartsFunctionDataTable():GetRowByColumn("FunctionId", functionId)
end

-- Original source @WeaponHelperTool.lua, lines 1251-1260.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetWeaponBluePrintData]
WeaponHelperTool.GetWeaponBluePrintData = function(skinID)
  local dataTable = WeaponHelperTool.GetWeaponBluePrintDataTable()
  local key = tostring(skinID)
  local skinData = dataTable[key]
  if skinData == nil then
    logerror("未获取到该蓝图数据")
    return nil
  end
  return skinData
end

-- Original source @WeaponHelperTool.lua, lines 1262-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPendantTable]
WeaponHelperTool.GetPendantTable = function()
  return Facade.TableManager:GetTable("PendantDataTable")
end

-- Original source @WeaponHelperTool.lua, lines 1269-1284.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetGodPendantListBySeasonId]
WeaponHelperTool.GetGodPendantListBySeasonId = function(seasonId)
  seasonId = tonumber(seasonId)
  local pendantDataTable = WeaponHelperTool.GetPendantTable()
  local ret = {}
  if isvalid(pendantDataTable) then
    for key, pentdantDataRow in pendantDataTable:LessGCPairs() do
      if pentdantDataRow.SeasonID == seasonId and ItemHelperTool.GetQualityTypeById(pentdantDataRow.PendantId) == 6 then
        table.insert(ret, pentdantDataRow.PendantId)
      end
    end
  end
  return ret
end

-- Original source @WeaponHelperTool.lua, lines 1288-1291.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeWeaponDataAttrByWeaponDesc]
WeaponHelperTool.GetMeleeWeaponDataAttrByWeaponDesc = function(WeaponDesc)
  local WeaponMeleeDataAttribute = FWeaponMeleeDataAttribute()
  return UWeaponDisplayUtil.GetMeleeWeaponDataAttrByWeaponDesc(WeaponMeleeDataAttribute, WeaponDesc)
end

-- Original source @WeaponHelperTool.lua, lines 1294-1296.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeComboAttackID]
WeaponHelperTool.GetMeleeComboAttackID = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeComboAttackID(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1299-1301.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeDamage]
WeaponHelperTool.GetMeleeDamage = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeDamage(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1304-1306.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeComboDamages]
WeaponHelperTool.GetMeleeComboDamages = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeComboDamages(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1309-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeArmorDamage]
WeaponHelperTool.GetMeleeArmorDamage = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeArmorDamage(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1314-1316.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeArmorDamages]
WeaponHelperTool.GetMeleeArmorDamages = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeArmorDamages(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1319-1321.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeStandRunSpeed]
WeaponHelperTool.GetMeleeStandRunSpeed = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeStandRunSpeed(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1324-1326.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeAttackDistance]
WeaponHelperTool.GetMeleeAttackDistance = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeAttackDistance(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1329-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeAttackSpeed]
WeaponHelperTool.GetMeleeAttackSpeed = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeAttackSpeed(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1334-1336.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeAtkspeed]
WeaponHelperTool.GetMeleeAtkspeed = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeAtkspeed(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1339-1341.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeStandSprintSpeed]
WeaponHelperTool.GetMeleeStandSprintSpeed = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeStandSprintSpeed(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1344-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeArmorLevel]
WeaponHelperTool.GetMeleeArmorLevel = function(WeaponMeleeDataAttribute)
  return UWeaponAttributeDetailMethods.GetMeleeArmorLevel(WeaponMeleeDataAttribute)
end

-- Original source @WeaponHelperTool.lua, lines 1349-1377.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAmmoListForWeapon]
WeaponHelperTool.GetAmmoListForWeapon = function(weaponItemId)
  local ammoList = {}
  local ammoMgr = UAmmoDataManager.Get()
  local ammoDataTable = Facade.TableManager:GetTable("WeaponPart/AmmoDataTable")
  for _, row in pairs(ammoDataTable) do
    local itemSubType = ItemHelperTool.GetSubTypeById(row.ItemId)
    if 9 < itemSubType and ammoMgr:IsMatchWeapon(weaponItemId, row.ItemId) then
      table.insert(ammoList, row.ItemId)
    end
  end
  table.sort(ammoList, function(lhs, rhs)
    local lConfig = ItemConfigTool.GetItemConfigById(lhs)
    local rConfig = ItemConfigTool.GetItemConfigById(rhs)
    if not lConfig or not rConfig then
      logerror("[WeaponHelperTool] GetAmmoListForWeapon error, lhs-itemID = %s", tostring(lhs))
      logerror("[WeaponHelperTool] GetAmmoListForWeapon error, rhs-itemID = %s", tostring(rhs))
    end
    if lConfig.Quality ~= rConfig.Quality then
      return lConfig.Quality < rConfig.Quality
    end
    return lhs < rhs
  end)
  return ammoList
end

-- Original source @WeaponHelperTool.lua, lines 1380-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetBulletApplyWeapon]
WeaponHelperTool.GetBulletApplyWeapon = function(bulletId)
  local weaponIds = {}
  local AmmoRow = WeaponHelperTool.GetAmmoConfig(bulletId)
  if AmmoRow then
    local WeaponAttributeTable = Facade.TableManager:GetTable("WeaponBase/WeaponAttributeTable")
    for k, Row in pairs(WeaponAttributeTable) do
      if Row.AmmoType == AmmoRow.Type then
        table.insert(weaponIds, Row.RecId)
      end
    end
  end
  return weaponIds
end

-- Original source @WeaponHelperTool.lua, lines 1459-1461.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetAllPendantPartIDs]
WeaponHelperTool.GetAllPendantPartIDs = function()
  return UPartsDataTableManager.Get():GetAllPendantPartIDs()
end

-- Original source @WeaponHelperTool.lua, lines 1463-1465.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetSuggestionPresetConfigByItemID]
WeaponHelperTool.GetSuggestionPresetConfigByItemID = function(weaponItemID)
  return USuggestionPresetTableManager.Get():GetRow(weaponItemID)
end

-- Original source @WeaponHelperTool.lua, lines 1467-1469.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPartSocketsUIAudioConfigBySocketID]
WeaponHelperTool.GetPartSocketsUIAudioConfigBySocketID = function(socketID)
  return UPartSocketsUIAudioTableManager.Get():GetRow(socketID)
end

-- Original source @WeaponHelperTool.lua, lines 1471-1480.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetUIAudioBySocketID]
WeaponHelperTool.GetUIAudioBySocketID = function(socketID, bInstall)
  local partSocketsUIAudioConfig = WeaponHelperTool.GetPartSocketsUIAudioConfigBySocketID(socketID)
  if isinvalid(partSocketsUIAudioConfig) then
    return nil
  end
  if bInstall then
    return partSocketsUIAudioConfig.InstallUIAudio
  end
  return partSocketsUIAudioConfig.UninstallUIAudio
end

-- Original source @WeaponHelperTool.lua, lines 1482-1484.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetPartsFilterConfigByID]
WeaponHelperTool.GetPartsFilterConfigByID = function(ID)
  return UPartsFilterTableManager.Get():GetRow(ID)
end

-- Original source @WeaponHelperTool.lua, lines 1486-1492.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetFilterDisplayNameByID]
WeaponHelperTool.GetFilterDisplayNameByID = function(ID)
  local partFilterConfig = WeaponHelperTool.GetPartsFilterConfigByID(ID)
  if isinvalid(partFilterConfig) then
    return nil
  end
  return partFilterConfig.FilterDisplayName
end

-- Original source @WeaponHelperTool.lua, lines 1495-1506.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetBannedSlotIDByPartID]
WeaponHelperTool.GetBannedSlotIDByPartID = function(partID)
  local weaponPartsTable = Facade.TableManager:GetTable("WeaponPart/PartsDataTable")
  local partRow = weaponPartsTable and weaponPartsTable:GetRowByColumn("ItemId", partID)
  if partRow and not string.isempty(partRow.BannedSlotIds) then
    local bannedInfos = string.split(partRow.BannedSlotIds, ";")
    if bannedInfos then
      local slotIDs = string.split(bannedInfos[1], ",")
      local weaponIDs = string.split(bannedInfos[2], ",")
      return slotIDs, weaponIDs
    end
  end
end

-- Original source @WeaponHelperTool.lua, lines 1508-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:IsShowMeleeWeaponSkinLevel]
WeaponHelperTool.IsShowMeleeWeaponSkinLevel = function(meleeWeaponSkinID)
  local level = WeaponHelperTool.GetMeleeWeaponSkinLevel(meleeWeaponSkinID)
  local bIsShow = level and 1 <= level
  return bIsShow, level
end

-- Original source @WeaponHelperTool.lua, lines 1514-1541.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeWeaponSkinLevelByMeleeWeaponID]
WeaponHelperTool.GetMeleeWeaponSkinLevelByMeleeWeaponID = function(inMeleeWeaponID)
  local itemMainType = ItemHelperTool.GetMainTypeById(inMeleeWeaponID)
  local itemSubType = ItemHelperTool.GetSubTypeById(inMeleeWeaponID)
  local bIsMeleeWeapon = itemMainType == EItemType.Receiver and itemSubType == ItemConfig.EWeaponItemType.Melee
  if not bIsMeleeWeapon then
    logerror("WeaponHelperTool.GetMeleeWeaponSkinLevel -- inMeleeWeaponID : ", inMeleeWeaponID, "is not Melee Weapon")
    return -1
  end
  local meleeSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
  local bIsValid = isvalid(meleeSkinDataTable)
  if not bIsValid then
    logerror("WeaponHelperTool.GetMeleeWeaponSkinLevelByMeleeWeaponID -- meleeSkinDataTable is error!!!")
    return -1
  end
  for meleeWeaponSkinID, row in pairs(meleeSkinDataTable) do
    local meleeWeaponID = tonumber(row.MeleeWeaponID)
    if meleeWeaponID == inMeleeWeaponID then
      local seriesID = tonumber(row.SeriesID)
      local bIsSeries = seriesID and seriesID ~= 0
      if not bIsSeries then
        return -1
      end
      local level = tonumber(row.LevelID)
      return level
    end
  end
  return -1
end

-- Original source @WeaponHelperTool.lua, lines 1543-1571.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.WeaponHelperTool][string:GetMeleeWeaponSkinLevel]
WeaponHelperTool.GetMeleeWeaponSkinLevel = function(meleeWeaponSkinID)
  local itemMainType = ItemHelperTool.GetMainTypeById(meleeWeaponSkinID)
  local itemSubType = ItemHelperTool.GetSubTypeById(meleeWeaponSkinID)
  local bIsMeleeWeaponSkinID = itemMainType == EItemType.WeaponSkin and itemSubType == ItemConfig.EWeaponItemType.Melee
  if not bIsMeleeWeaponSkinID then
    local bIsMeleeWeapon = itemMainType == EItemType.Receiver and itemSubType == ItemConfig.EWeaponItemType.Melee
    if bIsMeleeWeapon then
      return WeaponHelperTool.GetMeleeWeaponSkinLevelByMeleeWeaponID(meleeWeaponSkinID)
    end
    logerror("WeaponHelperTool.GetMeleeWeaponSkinLevel -- meleeWeaponSkinID : ", meleeWeaponSkinID, "is not Melee Skin")
    return -1
  end
  local meleeSkinDataTable = WeaponHelperTool.GetMeleeWeaponSkinDataTable()
  local bIsValid = isvalid(meleeSkinDataTable)
  if not bIsValid then
    logerror("WeaponHelperTool.GetMeleeWeaponSkinLevel -- meleeSkinDataTable is error!!!")
    return -1
  end
  local seriesID = meleeSkinDataTable:GetRowField(meleeWeaponSkinID, "SeriesID")
  seriesID = tonumber(seriesID)
  local bIsSeries = seriesID and seriesID ~= 0
  if not bIsSeries then
    return -1
  end
  local levelID = meleeSkinDataTable:GetRowField(meleeWeaponSkinID, "LevelID")
  return tonumber(levelID)
end

return WeaponHelperTool
