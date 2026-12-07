-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect
-- Debug sources: @ItemDetailContentEffect.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentEffect = {}

-- Original source @ItemDetailContentEffect.lua, lines 12-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:Ctor]
ItemDetailContentEffect.Ctor = function(self)
  self._uiType = 0
  self._wtEffectDesc = self:Wnd("DFTextBlock_58", UITextBlock)
  self._wtEffectValue = self:Wnd("DFTextBlock", UITextBlock)
  self._wtTipsCheckbox = self:Wnd("wtCommonCheckInstruction", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox:Event("OnCheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnTipsClicked, self)
  end
end

-- Original source @ItemDetailContentEffect.lua, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:InitTipData]
ItemDetailContentEffect.InitTipData = function(self, uiType, tipsConfig, title)
  self._uiType = uiType
  self._tipsConfig = tipsConfig or {}
  self._title = title
end

-- Original source @ItemDetailContentEffect.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:OnBtnTipsHoverd]
ItemDetailContentEffect.OnBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  if self._uiType == ItemDetailConfig.EWeaponTipsUIType.BulletDamageLevel then
    self._handle = Module.ItemDetail:OpenArmorDamageLevelTips(self._wtTipsCheckbox, self, 40, self._tipsConfig, self._title)
  end
end

-- Original source @ItemDetailContentEffect.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:OnBtnTipsUnhoverd]
ItemDetailContentEffect.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentEffect.lua, lines 48-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:OnBtnTipsClicked]
ItemDetailContentEffect.OnBtnTipsClicked = function(self, bChecked)
  if bChecked then
    if self._uiType == ItemDetailConfig.EWeaponTipsUIType.BulletDamageLevel then
      self._handle = Module.ItemDetail:OpenArmorDamageLevelTips(self._wtTipsCheckbox, self, 40, self._tipsConfig, self._title)
    end
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentEffect.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:SetDescText]
ItemDetailContentEffect.SetDescText = function(self, desc)
  self:SetText(desc)
end

-- Original source @ItemDetailContentEffect.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:SetValueText]
ItemDetailContentEffect.SetValueText = function(self, value)
  self._wtEffectValue:SetText(value)
end

-- Original source @ItemDetailContentEffect.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:SetDiffImgState]
ItemDetailContentEffect.SetDiffImgState = function(self, state)
  self.wtDiffImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible and state or ESlateVisibility.Collapsed)
end

-- Original source @ItemDetailContentEffect.lua, lines 70-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentEffect][string:SetAttrDiffValue]
ItemDetailContentEffect.SetAttrDiffValue = function(self, preValue, Value)
  local diff = preValue - Value
  local diffValueText
  if diff < 0 then
    local param = {
      attrValue = tostring(math.round(preValue)),
      changeValue = tostring(math.round(diff))
    }
    diffValueText = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.attributeDiff, param)
    self._wtEffectValue:SetText(diffValueText)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtEffectValue, "C004")
  elseif 0 < diff then
    local param = {
      attrValue = tostring(math.round(preValue)),
      changeValue = "+" .. tostring(math.round(diff))
    }
    diffValueText = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.attributeDiff, param)
    self._wtEffectValue:SetText(diffValueText)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtEffectValue, "C005")
  else
    self._wtEffectValue:SetText(tostring(math.round(preValue)))
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtEffectValue, "C000")
  end
end

return ItemDetailContentEffect
