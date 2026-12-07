-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>
-- Debug sources: @SubSecondWeaponDetailShootingAccuracy.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubSecondWeaponDetail_truncated = {}

-- Original source @SubSecondWeaponDetailShootingAccuracy.lua, lines 19-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Ctor]
SubSecondWeaponDetail_truncated.Ctor = function(self)
  self._wtDesc = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtExtDesc = self:Wnd("DFTextBlock_175", UITextBlock)
  self._wtWaistSpreadPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_0", UIWidgetBase)
  self._wtWaistShotPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C", UIWidgetBase)
  self._ratio = 80
  self._wtYellowImg = self:Wnd("DFImage_3", UIImage)
  self._wtGreenImg = self:Wnd("DFImage_4", UIImage)
  self._wtRedImg = self:Wnd("DFImage_5", UIImage)
  self._wtWaistItem = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Attribute", UIWidgetBase)
end

-- Original source @SubSecondWeaponDetailShootingAccuracy.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Destroy]
SubSecondWeaponDetail_truncated.Destroy = function(self)
  self._lhsWeaponAttribute = nil
  self._rhsWeaponAttribute = nil
end

-- Original source @SubSecondWeaponDetailShootingAccuracy.lua, lines 49-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:UpdateItem]
SubSecondWeaponDetail_truncated.UpdateItem = function(self, item, bPreview, bSinglePumpFireMode)
  self._itemInfo = item
  self._bPreview = bPreview
  self._bSinglePumpFireMode = bSinglePumpFireMode
  if not self._lhsWeaponAttribute then
    self._lhsWeaponAttribute = FWeaponDataAttribute()
  end
  if not self._rhsWeaponAttribute then
    self._rhsWeaponAttribute = FWeaponDataAttribute()
  end
  local leftWeaponDesc, rightWeaponDesc, slateNegative, slatePositive, rowItem, weaponRecId
  if self._bPreview then
    leftWeaponDesc = GunsmithUIContextLogic.GetWeaponDescription4Backup()
    self:SetFireType(leftWeaponDesc)
    self._lhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._lhsWeaponAttribute, leftWeaponDesc)
    rightWeaponDesc = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
    self:SetFireType(rightWeaponDesc)
    self._rhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._rhsWeaponAttribute, rightWeaponDesc)
    weaponRecId = self._rhsWeaponAttribute.RecId
    rowItem = WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId(weaponRecId)
    local mainType = ItemHelperTool.GetMainTypeById(weaponRecId)
    if mainType == EItemType.Weapon and not rowItem then
      rowItem = ItemBase:New(weaponRecId)
    end
    local bIsValid = isvalid(rowItem)
    if bIsValid then
      local rowWeaponDesc = rowItem:GetRawDescObj()
      self:SetFireType(rowWeaponDesc)
    end
    self._wtExtDesc:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
    weaponRecId = weaponFeature:GetWeaponRecId()
    local leftItem
    local leftItemId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(weaponRecId, nil, true)
    local mainType = ItemHelperTool.GetMainTypeById(weaponRecId)
    if mainType == EItemType.Weapon and (not leftItemId or leftItemId == 0) then
      leftItem = ItemBase:New(weaponRecId)
    else
      leftItem = ItemBase:New(leftItemId)
    end
    rowItem = leftItem
    leftWeaponDesc = leftItem:GetRawDescObj()
    self:SetFireType(leftWeaponDesc)
    self._lhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._lhsWeaponAttribute, leftWeaponDesc)
    rightWeaponDesc = item:GetRawDescObj()
    self:SetFireType(rightWeaponDesc)
    self._rhsWeaponAttribute = WeaponHelperTool.GetWeaponDataAttribute(self._rhsWeaponAttribute, rightWeaponDesc)
    self._wtExtDesc:SetVisibility(ESlateVisibility.Collapsed)
    slateNegative = Facade.ColorManager:GetSlateColor("Basic_White(80%)")
    slatePositive = Facade.ColorManager:GetSlateColor("Basic_White(80%)")
  end
  local leftWeaponDataAttr = self._lhsWeaponAttribute
  local rightWeaponDataAttr = self._rhsWeaponAttribute
  local leftSpreadSize = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("WaistSpreadSize", leftWeaponDataAttr), 2) or 1
  local rightSpreadSize = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("WaistSpreadSize", rightWeaponDataAttr), 2) or 1
  self._wtWaistSpreadPanel:SetItemStyle(leftSpreadSize, rightSpreadSize, true, slateNegative, slatePositive)
  self._wtWaistSpreadPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.DegreeText, MathUtil.GetNumberFormatStr(leftSpreadSize)))
  self._wtWaistSpreadPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.DegreeText, MathUtil.GetNumberFormatStr(rightSpreadSize)))
  local LuaDisplaySpreadFactor = UWeaponDisplayUtil.CalcAttributeValue("LuaDisplaySpreadFactor", leftWeaponDataAttr)
  local LuaDisplaySpreadUIFactor = UWeaponDisplayUtil.CalcAttributeValue("LuaDisplaySpreadUIFactor", leftWeaponDataAttr) / 1.25
  self._wtGreenImg.Slot:SetSize(FVector2D(rightSpreadSize * self._ratio * LuaDisplaySpreadUIFactor, rightSpreadSize * self._ratio * LuaDisplaySpreadUIFactor))
  self._wtYellowImg.Slot:SetSize(FVector2D(rightSpreadSize * self._ratio * LuaDisplaySpreadFactor * LuaDisplaySpreadUIFactor, rightSpreadSize * self._ratio * LuaDisplaySpreadFactor * LuaDisplaySpreadUIFactor))
  local leftShotPerShot = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("WaistSpreadDeltaMax", leftWeaponDataAttr), 2) or 1
  local rightShotPerShot = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("WaistSpreadDeltaMax", rightWeaponDataAttr), 2) or 1
  self._wtWaistShotPanel:SetItemStyle(leftShotPerShot, rightShotPerShot, true, slateNegative, slatePositive)
  self._wtWaistShotPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.DegreeText, MathUtil.GetNumberFormatStr(leftShotPerShot)))
  self._wtWaistShotPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.DegreeText, MathUtil.GetNumberFormatStr(rightShotPerShot)))
  self._wtRedImg.Slot:SetSize(FVector2D(rightShotPerShot * self._ratio * LuaDisplaySpreadUIFactor, rightShotPerShot * self._ratio * LuaDisplaySpreadUIFactor))
  local text = ""
  local tipsCfg = ItemDetailLogic.GetWeaponTipsConfig(ItemDetailConfig.EWeaponDetailTipsType.ShotAccuracy)
  if tipsCfg then
    local title = tipsCfg.Title
    if 0 < tipsCfg.Texts:Num() then
      text = tipsCfg.Texts:Get(0)
    end
    self._wtDesc:SetText(text)
  end
  self._additionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(leftWeaponDesc)
  self._namalAdditionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(rightWeaponDesc)
  self._rowAdditionalInfo = UWeaponBlueprintLibrary.GetItemDetailValue(rowItem:GetRawDescObj())
  for index, value in pairs(self._additionalInfo) do
    local postVaule = self._namalAdditionalInfo:Get(index)
    local rowValue = self._rowAdditionalInfo:Get(index)
    if index == 0 then
    elseif index == 1 then
    elseif index == 2 then
    elseif index == 3 then
    elseif index == 4 then
      self._wtWaistItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtWaistItem:SetAttrDiffValue(postVaule, value)
      self._wtWaistItem:SetCompareProgress(value / 100, postVaule / 100)
      self._wtWaistItem:SetSliderNum(rowValue)
      self._wtWaistItem:SetCurProgress(postVaule / 100)
    elseif index == 5 then
    elseif index == 6 then
    end
  end
end

-- Original source @SubSecondWeaponDetailShootingAccuracy.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetFireType]
SubSecondWeaponDetail_truncated.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self._bSinglePumpFireMode
  if bSinglePumpFireMode == nil then
    bSinglePumpFireMode = false
  end
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @SubSecondWeaponDetailShootingAccuracy.lua, lines 205-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnInitExtraData]
SubSecondWeaponDetail_truncated.OnInitExtraData = function(self)
end

return SubSecondWeaponDetail_truncated
