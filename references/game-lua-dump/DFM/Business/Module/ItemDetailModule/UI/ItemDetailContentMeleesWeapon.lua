-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon
-- Debug sources: @ItemDetailContentMeleesWeapon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentMeleesWeapon = {}

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 17-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:Ctor]
ItemDetailContentMeleesWeapon.Ctor = function(self)
  self._itemInfo = nil
  self._wtMeleeWeaponLevelPanel = self:Wnd("WBP_ItemDetailContent_Item_8", UIWidgetBase)
  self._wtMeleeWeaponLevelItem = self._wtMeleeWeaponLevelPanel:Wnd("WBP_ItemDetailContent_SkinItem", UIWidgetBase)
  self._wtMeleeWeaponLevel = self._wtMeleeWeaponLevelItem:Wnd("wRicochetText_3", UITextBlock)
  self._wtMeleeWeaponLevelTipsCheckbox = self._wtMeleeWeaponLevelItem:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnCheckedHovered", self.OnLevelTipsHoverd, self)
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnCheckedUnhovered", self.OnLevelTipsUnhoverd, self)
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnUncheckedHovered", self.OnLevelTipsHoverd, self)
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnUncheckedUnhovered", self.OnLevelTipsUnhoverd, self)
  else
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnCheckStateChanged", self.OnLevelTipsClicked, self)
  end
  self._wtDamagePanel = self:Wnd("WBP_ItemDetailContent_Item", UIWidgetBase)
  self._wtDamage = self:Wnd("DFTextBlock_65", UITextBlock)
  self._wtArmorDamagePanel = self:Wnd("WBP_ItemDetailContent_Item_7", UIWidgetBase)
  self._wtArmorDamage = self:Wnd("DFTextBlock_6", UITextBlock)
  self._wtPiercingLevelPanel = self:Wnd("WBP_ItemDetailContent_Item_3", UIWidgetBase)
  self._wtPiercingLevel = self:Wnd("DFTextBlock_2", UITextBlock)
  self._wtHeadRatePanel = self:Wnd("WBP_ItemDetailContent_Item_5", UIWidgetBase)
  self._wtHeadRate = self:Wnd("DFTextBlock_4", UITextBlock)
  self._wtHeadRateTipsCheckbox = self:Wnd("WBP_CommonButtonInstruction", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtHeadRateTipsCheckbox:Event("OnCheckedHovered", self.OnTipsHoverd, self)
    self._wtHeadRateTipsCheckbox:Event("OnCheckedUnhovered", self.OnTipsUnhoverd, self)
    self._wtHeadRateTipsCheckbox:Event("OnUncheckedHovered", self.OnTipsHoverd, self)
    self._wtHeadRateTipsCheckbox:Event("OnUncheckedUnhovered", self.OnTipsUnhoverd, self)
  else
    self._wtHeadRateTipsCheckbox:Event("OnCheckStateChanged", self.OnTipsClicked, self)
  end
  self._wtRunMoevSpeedPanel = self:Wnd("WBP_ItemDetailContent_Item_1", UIWidgetBase)
  self._wtRunMoevSpeed = self:Wnd("DFTextBlock", UITextBlock)
  self._wtWalkMoevSpeedPanel = self:Wnd("WBP_ItemDetailContent_Item_2", UIWidgetBase)
  self._wtWalkMoevSpeed = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtAtkSpeedPanel = self:Wnd("WBP_ItemDetailContent_Item_4", UIWidgetBase)
  self._wtAtkSpeed = self:Wnd("DFTextBlock_3", UITextBlock)
  self._wtAtkRangePanel = self:Wnd("WBP_ItemDetailContent_Item_6", UIWidgetBase)
  self._wtAtkRange = self:Wnd("DFTextBlock_5", UITextBlock)
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 89-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:_AddEventListener]
ItemDetailContentMeleesWeapon.AddEventListener = function(self)
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 98-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:OnLevelTipsHoverd]
ItemDetailContentMeleesWeapon.OnLevelTipsHoverd = function(self, bChecked)
  self:OnTipsUnhoverd()
  local tipsType = self:_InternalGetMeleeWeaponTipsType()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(tipsType, self._wtMeleeWeaponLevelTipsCheckbox, self._wtMeleeWeaponLevelPanel, true, nil, nil, 40)
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 111-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:OnLevelTipsClicked]
ItemDetailContentMeleesWeapon.OnLevelTipsClicked = function(self, bChecked)
  if bChecked then
    local tipsType = self:_InternalGetMeleeWeaponTipsType()
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(tipsType, self._wtMeleeWeaponLevelTipsCheckbox, self._wtMeleeWeaponLevelPanel, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 121-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:SetItem]
ItemDetailContentMeleesWeapon.SetItem = function(self, item)
  self._itemInfo = item
  self:_SetMeleeWeaponLevelUI()
  local meleeWeaponDataAttribute = WeaponHelperTool.GetMeleeWeaponDataAttrByWeaponDesc(item:GetRawDescObj())
  local meleeDamages = WeaponHelperTool.GetMeleeComboDamages(meleeWeaponDataAttribute)
  local meleeArmorDamages = WeaponHelperTool.GetMeleeArmorDamages(meleeWeaponDataAttribute)
  local StrDamage = ""
  local StrArmorDamage = ""
  local StrPiercingLevel = ""
  local StrHeadRate = ""
  local StrRunMoevSpeed = MathUtil.GetNumberFormatStr(MathUtil.GetPreciseDecimal(WeaponHelperTool.GetMeleeStandSprintSpeed(meleeWeaponDataAttribute) / 100, 1))
  local StrWalkMoevSpeed = MathUtil.GetNumberFormatStr(MathUtil.GetPreciseDecimal(WeaponHelperTool.GetMeleeStandRunSpeed(meleeWeaponDataAttribute) / 100, 1))
  local StrAtkSpeed = ""
  local StrAtkRange = ""
  local TmpStrVaule = ""
  self._title = ItemDetailConfig.Loc.HeadDamageLevel.Text
  self._tipsConfig = {}
  local strHeadDamageLevel1 = ""
  local strHeadDamageLevel2 = ""
  local strHeadDamageLevel3 = ""
  local strHeadDamageLevel4 = ""
  local strHeadDamageLevel5 = ""
  local strHeadDamageLevel6 = ""
  self._tipsConfig[1] = {
    name = ItemDetailConfig.Loc.HeadDamageLevel.Level_1,
    value = ""
  }
  self._tipsConfig[2] = {
    name = ItemDetailConfig.Loc.HeadDamageLevel.Level_2,
    value = ""
  }
  self._tipsConfig[3] = {
    name = ItemDetailConfig.Loc.HeadDamageLevel.Level_3,
    value = ""
  }
  self._tipsConfig[4] = {
    name = ItemDetailConfig.Loc.HeadDamageLevel.Level_4,
    value = ""
  }
  self._tipsConfig[5] = {
    name = ItemDetailConfig.Loc.HeadDamageLevel.Level_5,
    value = ""
  }
  self._tipsConfig[6] = {
    name = ItemDetailConfig.Loc.HeadDamageLevel.Level_6,
    value = ""
  }
  for index, value in ipairs(meleeDamages) do
    TmpStrVaule = MathUtil.GetNumberFormatStr(value)
    TmpStrVaule = string.gsub(TmpStrVaule, "%.0+$", "")
    StrDamage = self:_InternalGetDamageText(StrDamage, TmpStrVaule)
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode ~= EArmedForceMode.MP then
    for index, value in ipairs(meleeArmorDamages) do
      TmpStrVaule = MathUtil.GetNumberFormatStr(value)
      TmpStrVaule = string.gsub(TmpStrVaule, "%.0+$", "")
      StrArmorDamage = self:_InternalGetDamageText(StrArmorDamage, TmpStrVaule)
    end
    local meleeComboAttackIDs = WeaponHelperTool.GetMeleeComboAttackID(meleeWeaponDataAttribute)
    local damagePointValueConfig = Facade.TableManager:GetTable("Damage/DamagePointValue") or {}
    local damagePointValueRow
    for _, attackID in ipairs(meleeComboAttackIDs) do
      damagePointValueRow = damagePointValueConfig[attackID]
      if damagePointValueRow then
        TmpStrVaule = MathUtil.GetNumberFormatStr(damagePointValueRow.PenetrateLevel)
        StrPiercingLevel = self:_InternalGetDamageText(StrPiercingLevel, TmpStrVaule)
        TmpStrVaule = MathUtil.GetNumberFormatStr(MathUtil.GetPreciseDecimal(damagePointValueRow.HeadDamageRate, 1))
        TmpStrVaule = string.gsub(TmpStrVaule, "%.0+$", "")
        StrHeadRate = self:_InternalGetDamageText(StrHeadRate, TmpStrVaule)
        local AttackLevelCorrection = AttackLevelDetailCorrectionMgr:GetRowByGroupId(damagePointValueRow.AttackLevelDetailGroup)
        if AttackLevelCorrection then
          TmpStrVaule = string.format("%.2f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level1.HPDifferenceParam, 2))
          TmpStrVaule = MathUtil.GetNumberFormatStr(TmpStrVaule)
          strHeadDamageLevel1 = self:_InternalGetDamageText(strHeadDamageLevel1, TmpStrVaule)
          TmpStrVaule = string.format("%.2f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level2.HPDifferenceParam, 2))
          TmpStrVaule = MathUtil.GetNumberFormatStr(TmpStrVaule)
          strHeadDamageLevel2 = self:_InternalGetDamageText(strHeadDamageLevel2, TmpStrVaule)
          TmpStrVaule = string.format("%.2f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level3.HPDifferenceParam, 2))
          TmpStrVaule = MathUtil.GetNumberFormatStr(TmpStrVaule)
          strHeadDamageLevel3 = self:_InternalGetDamageText(strHeadDamageLevel3, TmpStrVaule)
          TmpStrVaule = string.format("%.2f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level4.HPDifferenceParam, 2))
          TmpStrVaule = MathUtil.GetNumberFormatStr(TmpStrVaule)
          strHeadDamageLevel4 = self:_InternalGetDamageText(strHeadDamageLevel4, TmpStrVaule)
          TmpStrVaule = string.format("%.2f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level5.HPDifferenceParam, 2))
          TmpStrVaule = MathUtil.GetNumberFormatStr(TmpStrVaule)
          strHeadDamageLevel5 = self:_InternalGetDamageText(strHeadDamageLevel5, TmpStrVaule)
          TmpStrVaule = string.format("%.2f", MathUtil.GetPreciseDecimal(AttackLevelCorrection.Level6.HPDifferenceParam, 2))
          TmpStrVaule = MathUtil.GetNumberFormatStr(TmpStrVaule)
          strHeadDamageLevel6 = self:_InternalGetDamageText(strHeadDamageLevel6, TmpStrVaule)
        else
          logerror("ItemDetailContentMeleesWeapon:SetItem AttackLevelDetailGroup not in AttackLevelCorrection! AttackLevelDetailGroup ", damagePointValueRow.AttackLevelDetailGroup)
        end
      else
        logerror("ItemDetailContentMeleesWeapon:SetItem attackID not in DamagePointValue! attackID ", attackID)
      end
    end
    self._tipsConfig[1].value = strHeadDamageLevel1
    self._tipsConfig[2].value = strHeadDamageLevel2
    self._tipsConfig[3].value = strHeadDamageLevel3
    self._tipsConfig[4].value = strHeadDamageLevel4
    self._tipsConfig[5].value = strHeadDamageLevel5
    self._tipsConfig[6].value = strHeadDamageLevel6
    self._wtArmorDamage:SetText(self:ProcessSameValue(StrArmorDamage))
    self._wtPiercingLevel:SetText(self:ProcessSameValue(StrPiercingLevel))
    self._wtHeadRate:SetText(self:ProcessSameValue(StrHeadRate))
  else
    self._wtArmorDamagePanel:Collapsed()
    self._wtPiercingLevelPanel:Collapsed()
    self._wtHeadRatePanel:Collapsed()
  end
  local data = ItemConfigTool.GetMeleeAttributeTable(self._itemInfo.id)
  if data then
    StrAtkRange = data.AtkRange
    StrAtkSpeed = data.Atkspeed
  end
  self._wtDamage:SetText(StrDamage)
  self._wtRunMoevSpeed:SetText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, StrRunMoevSpeed))
  self._wtWalkMoevSpeed:SetText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MPerSecond, StrWalkMoevSpeed))
  self._wtAtkSpeed:SetText(StrAtkSpeed)
  self._wtAtkRange:SetText(StrAtkRange)
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 252-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:_InternalGetDamageText]
ItemDetailContentMeleesWeapon.InternalGetDamageText = function(self, leftDamageValue, TmpStrValue)
  if leftDamageValue ~= "" then
    local damageSeparatorTable = {}
    damageSeparatorTable.Damage1 = leftDamageValue
    damageSeparatorTable.Separator = ItemDetailConfig.Loc.DamageSeparator
    damageSeparatorTable.Damage2 = TmpStrValue
    leftDamageValue = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.DamageSeparatorLink, damageSeparatorTable)
  else
    local damageSeparatorInitTable = {}
    damageSeparatorInitTable.Damage1 = TmpStrValue
    leftDamageValue = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.DamageSeparatorInit, damageSeparatorInitTable)
  end
  return leftDamageValue
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 267-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:_InternalGetMeleeWeaponTipsType]
ItemDetailContentMeleesWeapon.InternalGetMeleeWeaponTipsType = function(self)
  local bShow, level = self:_InternalIsShowMeleeWeaponLevel()
  if not bShow then
    return ETipsType.MeleeWeaponLevel_1
  end
  if level == 1 then
    return ETipsType.MeleeWeaponLevel_1
  elseif level == 2 then
    return ETipsType.MeleeWeaponLevel_2
  elseif level == 3 then
    return ETipsType.MeleeWeaponLevel_3
  elseif level == 4 then
    return ETipsType.MeleeWeaponLevel_4
  end
  logerror("ItemDetailContentWeaponSkin:_InternalGetMeleeWeaponTipsType --- error level: ", level)
  return ETipsType.MeleeWeaponLevel_1
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 285-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:_SetMeleeWeaponLevelUI]
ItemDetailContentMeleesWeapon.SetMeleeWeaponLevelUI = function(self)
  local bShow, level = self:_InternalIsShowMeleeWeaponLevel()
  self._wtMeleeWeaponLevelPanel:SetActive(bShow)
  if not bShow then
    return
  end
  self._wtMeleeWeaponLevel:SetText(level)
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 294-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:_InternalIsShowMeleeWeaponLevel]
ItemDetailContentMeleesWeapon.InternalIsShowMeleeWeaponLevel = function(self)
  local skinID = self:GetMeleeSkinID()
  return WeaponHelperTool.IsShowMeleeWeaponSkinLevel(skinID)
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:GetMeleeSkinID]
ItemDetailContentMeleesWeapon.GetMeleeSkinID = function(self)
  return self._itemInfo.id
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 303-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:OnTipsHoverd]
ItemDetailContentMeleesWeapon.OnTipsHoverd = function(self, bChecked)
  self:OnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenArmorDamageLevelTips(self._wtHeadRateTipsCheckbox, self._wtHeadRatePanel, 40, self._tipsConfig, self._title)
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 308-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:OnTipsUnhoverd]
ItemDetailContentMeleesWeapon.OnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 315-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:OnTipsClicked]
ItemDetailContentMeleesWeapon.OnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenArmorDamageLevelTips(self._wtHeadRateTipsCheckbox, self._wtHeadRatePanel, 40, self._tipsConfig, self._title)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentMeleesWeapon.lua, lines 323-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMeleesWeapon][string:ProcessSameValue]
ItemDetailContentMeleesWeapon.ProcessSameValue = function(self, processStr)
  local matchIdList = string.split(processStr or "", tostring(ItemDetailConfig.Loc.DamageSeparator))
  local tmpV
  for k, v in pairs(matchIdList or {}) do
    if not tmpV then
      tmpV = v
    elseif tmpV ~= v then
      return processStr
    end
  end
  return tostring(tmpV)
end

return ItemDetailContentMeleesWeapon
