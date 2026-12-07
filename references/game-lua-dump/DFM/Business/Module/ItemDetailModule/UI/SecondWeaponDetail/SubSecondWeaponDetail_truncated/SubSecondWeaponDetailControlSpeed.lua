-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>
-- Debug sources: @SubSecondWeaponDetailControlSpeed.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubSecondWeaponDetail_truncated = {}

-- Original source @SubSecondWeaponDetailControlSpeed.lua, lines 19-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Ctor]
SubSecondWeaponDetail_truncated.Ctor = function(self)
  self._wtDesc = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtExtDesc = self:Wnd("DFTextBlock_175", UITextBlock)
  self._wtAimTimePanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_0", UIWidgetBase)
  self._wtSprintPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_1", UIWidgetBase)
  self._wtAimMovePanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_2", UIWidgetBase)
  self._wtStandRunPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_3", UIWidgetBase)
  self._wtStandSprintPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_4", UIWidgetBase)
  self._wtReloadPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_5", UIWidgetBase)
  self._wtEmptyReloadPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_6", UIWidgetBase)
  self._wtUnEquipPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_8", UIWidgetBase)
  self._wtEquipPanel = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_RecoilControlItem_C_7", UIWidgetBase)
  self._wtHandlingItem = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Attribute", UIWidgetBase)
end

-- Original source @SubSecondWeaponDetailControlSpeed.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Destroy]
SubSecondWeaponDetail_truncated.Destroy = function(self)
  self._lhsWeaponAttribute = nil
  self._rhsWeaponAttribute = nil
end

-- Original source @SubSecondWeaponDetailControlSpeed.lua, lines 61-234.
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
  local leftAimingOnAnimTime = math.floor(UWeaponDisplayUtil.CalcAttributeValue("AimingOnAnimTime", leftWeaponDataAttr) * 1000) or 1
  local rightAimingOnAnimTime = math.floor(UWeaponDisplayUtil.CalcAttributeValue("AimingOnAnimTime", rightWeaponDataAttr) * 1000) or 1
  self._wtAimTimePanel:SetItemStyle(leftAimingOnAnimTime, rightAimingOnAnimTime, true, slateNegative, slatePositive)
  self._wtAimTimePanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MSText, MathUtil.GetNumberFormatStr(leftAimingOnAnimTime)))
  self._wtAimTimePanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MSText, MathUtil.GetNumberFormatStr(rightAimingOnAnimTime)))
  local leftSprintToFire = math.floor(UWeaponDisplayUtil.CalcAttributeDetailValue("SprintToFire", leftWeaponDataAttr) * 1000) or 1
  local rightSprintToFire = math.floor(UWeaponDisplayUtil.CalcAttributeDetailValue("SprintToFire", rightWeaponDataAttr) * 1000) or 1
  self._wtSprintPanel:SetItemStyle(leftSprintToFire, rightSprintToFire, true, slateNegative, slatePositive)
  self._wtSprintPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MSText, MathUtil.GetNumberFormatStr(leftSprintToFire)))
  self._wtSprintPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MSText, MathUtil.GetNumberFormatStr(rightSprintToFire)))
  local leftAimMoveSpeed = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimMoveSpeed", leftWeaponDataAttr) / 100, 3) or 1
  local rightAimMoveSpeed = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("AimMoveSpeed", rightWeaponDataAttr) / 100, 3) or 1
  self._wtAimMovePanel:SetItemStyle(leftAimMoveSpeed, rightAimMoveSpeed, false, slateNegative, slatePositive)
  self._wtAimMovePanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, MathUtil.GetNumberFormatStr(leftAimMoveSpeed)))
  self._wtAimMovePanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, MathUtil.GetNumberFormatStr(rightAimMoveSpeed)))
  local leftStandRunSpeed = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("StandRunSpeed", leftWeaponDataAttr) / 100, 3) or 1
  local rightStandRunSpeed = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("StandRunSpeed", rightWeaponDataAttr) / 100, 3) or 1
  self._wtStandRunPanel:SetItemStyle(leftStandRunSpeed, rightStandRunSpeed, false, slateNegative, slatePositive)
  self._wtStandRunPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, MathUtil.GetNumberFormatStr(leftStandRunSpeed)))
  self._wtStandRunPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, MathUtil.GetNumberFormatStr(rightStandRunSpeed)))
  local leftStandSprintSpeed = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("StandSprintSpeed", leftWeaponDataAttr) / 100, 3) or 1
  local rightStandSprintSpeed = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeValue("StandSprintSpeed", rightWeaponDataAttr) / 100, 3) or 1
  self._wtStandSprintPanel:SetItemStyle(leftStandSprintSpeed, rightStandSprintSpeed, false, slateNegative, slatePositive)
  self._wtStandSprintPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, MathUtil.GetNumberFormatStr(leftStandSprintSpeed)))
  self._wtStandSprintPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, MathUtil.GetNumberFormatStr(rightStandSprintSpeed)))
  local leftReloadTime = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeDetailValue("ReloadTime", leftWeaponDataAttr), 3) or 1
  local rightReloadTime = MathUtil.GetPreciseDecimal(UWeaponDisplayUtil.CalcAttributeDetailValue("ReloadTime", rightWeaponDataAttr), 3) or 1
  self._wtReloadPanel:SetItemStyle(leftReloadTime, rightReloadTime, true, slateNegative, slatePositive)
  self._wtReloadPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(leftReloadTime)))
  self._wtReloadPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(rightReloadTime)))
  local leftEmptyReloadTime = MathUtil.GetPreciseDecimal(leftWeaponDataAttr.ChangeClipTimeWhenEmpty, 3) or 1
  local rightEmptyReloadTime = MathUtil.GetPreciseDecimal(rightWeaponDataAttr.ChangeClipTimeWhenEmpty, 3) or 1
  self._wtEmptyReloadPanel:SetItemStyle(leftEmptyReloadTime, rightEmptyReloadTime, true, slateNegative, slatePositive)
  self._wtEmptyReloadPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(leftEmptyReloadTime)))
  self._wtEmptyReloadPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(rightEmptyReloadTime)))
  local leftUnEquipTime = MathUtil.GetPreciseDecimal(leftWeaponDataAttr.UnEquipTime, 3) or 1
  local rightUnEquipTime = MathUtil.GetPreciseDecimal(rightWeaponDataAttr.UnEquipTime, 3) or 1
  self._wtUnEquipPanel:SetItemStyle(leftUnEquipTime, rightUnEquipTime, true, slateNegative, slatePositive)
  self._wtUnEquipPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(leftUnEquipTime)))
  self._wtUnEquipPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(rightUnEquipTime)))
  local leftEquipTime = MathUtil.GetPreciseDecimal(leftWeaponDataAttr.EquipTime, 3) or 1
  local rightEquipTime = MathUtil.GetPreciseDecimal(rightWeaponDataAttr.EquipTime, 3) or 1
  self._wtEquipPanel:SetItemStyle(leftEquipTime, rightEquipTime, true, slateNegative, slatePositive)
  self._wtEquipPanel:SetPreValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(leftEquipTime)))
  self._wtEquipPanel:SetPostValueText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.TimeOfSecond, MathUtil.GetNumberFormatStr(rightEquipTime)))
  local text = ""
  local tipsCfg = ItemDetailLogic.GetWeaponTipsConfig(ItemDetailConfig.EWeaponDetailTipsType.ControlSpeed)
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
    elseif index == 5 then
      self._wtHandlingItem:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtHandlingItem:SetAttrDiffValue(postVaule, value)
      self._wtHandlingItem:SetCompareProgress(value / 100, postVaule / 100)
      self._wtHandlingItem:SetSliderNum(rowValue)
      self._wtHandlingItem:SetCurProgress(postVaule / 100)
    elseif index == 6 then
    end
  end
end

-- Original source @SubSecondWeaponDetailControlSpeed.lua, lines 236-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetFireType]
SubSecondWeaponDetail_truncated.SetFireType = function(self, weaponDesc)
  local bSinglePumpFireMode = self._bSinglePumpFireMode
  if bSinglePumpFireMode == nil then
    bSinglePumpFireMode = false
  end
  ItemDetailLogic.SetFireType(weaponDesc, bSinglePumpFireMode)
end

-- Original source @SubSecondWeaponDetailControlSpeed.lua, lines 258-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnInitExtraData]
SubSecondWeaponDetail_truncated.OnInitExtraData = function(self)
end

return SubSecondWeaponDetail_truncated
