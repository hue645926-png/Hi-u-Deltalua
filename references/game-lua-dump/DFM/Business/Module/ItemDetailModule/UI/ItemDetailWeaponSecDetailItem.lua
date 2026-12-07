-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem
-- Debug sources: @ItemDetailWeaponSecDetailItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailWeaponSecDetailItem = {}

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 16-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:Ctor]
ItemDetailWeaponSecDetailItem.Ctor = function(self)
  self._wtTextTitle = self:Wnd("wtTextTitle", UITextBlock)
  self.wtDescText = self:Wnd("wtDesc", UITextBlock)
  self.wtPercentPrg = self:Wnd("Image_149_Fx_1", UIImage)
  self.wtSlider = self:Wnd("DFSlider_59", UIWidgetBase)
  self.wtSlider:SetMinValue(0)
  self.wtSlider:SetMaxValue(100)
  self.wtProBar = self:Wnd("DFProgressBar_73", UIProgressBar)
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 26-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:OnOpen]
ItemDetailWeaponSecDetailItem.OnOpen = function(self)
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:OnClose]
ItemDetailWeaponSecDetailItem.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetTitleText]
ItemDetailWeaponSecDetailItem.SetTitleText = function(self, title)
  self._wtTextTitle:SetText(title)
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetDescText]
ItemDetailWeaponSecDetailItem.SetDescText = function(self, desc)
  self.wtDescText:SetText(desc)
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetCurProgress]
ItemDetailWeaponSecDetailItem.SetCurProgress = function(self, percent)
  self.wtProBar:SetPercent(0)
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 45-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetProgress]
ItemDetailWeaponSecDetailItem.SetProgress = function(self, percent, percentDown)
  self:StopAnimation(self.WBP_ItemDetailContent_LimitGroup_loop_Red)
  self:StopAnimation(self.WBP_ItemDetailContent_LimitGroup_loop_Green)
  percent = setdefault(percent, 0)
  percent = math.min(math.max(percent, 0), 100)
  percentDown = setdefault(percentDown, percent)
  percentDown = math.min(math.max(percentDown, 0), 1)
  self.wtPercentPrg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local mat = self.wtPercentPrg:GetDynamicMaterial()
  if mat then
    mat:SetVectorParameterValue("Color_Slider", FLinearColor(1.0, 1.0, 1.0, 0.0))
    mat:SetScalarParameterValue("Progress_Slider_Width", 0)
    mat:SetScalarParameterValue("UseProgressSlider", 0)
    mat:SetScalarParameterValue("Progress", percent)
    mat:SetScalarParameterValue("Progress_Down", percentDown)
    if percent < percentDown then
      mat:SetVectorParameterValue("Color_Down", Facade.ColorManager:GetLinerColorByRowName("C005"))
    else
      mat:SetScalarParameterValue("Progress", percentDown)
      mat:SetScalarParameterValue("Progress_Down", percent)
      mat:SetVectorParameterValue("Color_Down", Facade.ColorManager:GetLinerColor("LightNegative"))
    end
  else
    logerror("mat is nil, Check the image for brush parameters: Image_149_Fx_1")
  end
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 74-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetCompareProgress]
ItemDetailWeaponSecDetailItem.SetCompareProgress = function(self, percent, percentDown)
  self:StopAnimation(self.WBP_ItemDetailContent_LimitGroup_loop_Red)
  self:StopAnimation(self.WBP_ItemDetailContent_LimitGroup_loop_Green)
  percent = setdefault(percent, 0)
  percent = math.min(math.max(percent, 0), 100)
  percentDown = setdefault(percentDown, percent)
  percentDown = math.min(math.max(percentDown, 0), 1)
  self.wtPercentPrg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local mat = self.wtPercentPrg:GetDynamicMaterial()
  if mat then
    mat:SetScalarParameterValue("Progress", percent)
    mat:SetScalarParameterValue("Progress_Down", percentDown)
    mat:SetScalarParameterValue("EmissionWidth", 25)
    if percent < percentDown then
      self:PlayAnimation(self.WBP_ItemDetailContent_LimitGroup_loop_Green, 0, 0, EUMGSequencePlayMode.Forward, 0.5, false)
      mat:SetVectorParameterValue("Color_Down", Facade.ColorManager:GetLinerColorByRowName("C005"))
      mat:SetVectorParameterValue("Color_Slider", Facade.ColorManager:GetLinerColorByRowName("C005"))
      mat:SetScalarParameterValue("Progress_Slider_Min", percent)
      mat:SetScalarParameterValue("Progress_Slider_Width", percentDown - percent)
    elseif percent > percentDown then
      self:PlayAnimation(self.WBP_ItemDetailContent_LimitGroup_loop_Red, 0, 0, EUMGSequencePlayMode.Forward, 0.5, false)
      mat:SetScalarParameterValue("Progress", percentDown)
      mat:SetScalarParameterValue("Progress_Down", percent)
      mat:SetVectorParameterValue("Color_Down", Facade.ColorManager:GetLinerColor("LightNegative"))
      mat:SetVectorParameterValue("Color_Slider", Facade.ColorManager:GetLinerColor("LightNegative"))
      mat:SetScalarParameterValue("Progress_Slider_Min", percentDown)
      mat:SetScalarParameterValue("Progress_Slider_Width", percent - percentDown)
    else
      mat:SetVectorParameterValue("Color_Slider", FLinearColor(1.0, 1.0, 1.0, 0.0))
    end
  else
    logerror("mat is nil, Check the image for brush parameters: Image_149_Fx_1")
  end
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 116-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetSliderScope]
ItemDetailWeaponSecDetailItem.SetSliderScope = function(self, minValue, maxValue)
  self.wtSlider:SetMinValue(minValue)
  self.wtSlider:SetMaxValue(maxValue)
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 121-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetSliderNum]
ItemDetailWeaponSecDetailItem.SetSliderNum = function(self, curNum)
  if curNum then
    self.wtSlider:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtSlider:SetValue(curNum)
  else
    self.wtSlider:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetSliderVisible]
ItemDetailWeaponSecDetailItem.SetSliderVisible = function(self, bVisible)
  self.wtSlider:SetVisibility(bVisible)
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 134-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:SetAttrDiffValue]
ItemDetailWeaponSecDetailItem.SetAttrDiffValue = function(self, preValue, Value, recId)
  recId = recId or 0
  preValue = preValue or 0
  Value = Value or 0
  local bShotgun = recId ~= 0 and ItemHelperTool.GetSubTypeById(recId) == ItemConfig.EWeaponItemType.Shotgun
  local diff = preValue - Value
  local diffValueText
  if diff < 0 then
    local param = {
      attrValue = tostring(math.round(preValue)),
      changeValue = tostring(math.round(diff))
    }
    if bShotgun then
      param.attrValue = param.attrValue .. "*" .. WeaponAssemblyTool.GetProjectileNumPerShot(recId)
    end
    diffValueText = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.attributeDiff, param)
    self.wtDescText:SetText(diffValueText)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self.wtDescText, "C004")
  elseif 0 < diff then
    local param = {
      attrValue = tostring(math.round(preValue)),
      changeValue = "+" .. tostring(math.round(diff))
    }
    if bShotgun then
      param.attrValue = param.attrValue .. "*" .. WeaponAssemblyTool.GetProjectileNumPerShot(recId)
    end
    diffValueText = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.attributeDiff, param)
    self.wtDescText:SetText(diffValueText)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self.wtDescText, "C005")
  else
    if bShotgun then
      self.wtDescText:SetText(tostring(math.round(preValue)) .. "*" .. WeaponAssemblyTool.GetProjectileNumPerShot(recId))
    else
      self.wtDescText:SetText(tostring(math.round(preValue)))
    end
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self.wtDescText, "C000")
  end
end

-- Original source @ItemDetailWeaponSecDetailItem.lua, lines 173-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailWeaponSecDetailItem][string:ResetProgress]
ItemDetailWeaponSecDetailItem.ResetProgress = function(self)
  self.wtPercentPrg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local mat = self.wtPercentPrg:GetDynamicMaterial()
  if mat then
    mat:SetVectorParameterValue("Color", Facade.ColorManager:GetLinerColorByRowName("C003"))
  else
    logerror("mat is nil, Check the image for brush parameters: Image_149_Fx_1")
  end
end

return ItemDetailWeaponSecDetailItem
