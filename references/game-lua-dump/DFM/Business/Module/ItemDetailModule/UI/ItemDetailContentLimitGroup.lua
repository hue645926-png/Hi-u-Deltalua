-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup
-- Debug sources: @ItemDetailContentLimitGroup.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentLimitGroup = {}

-- Original source @ItemDetailContentLimitGroup.lua, lines 16-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:Ctor]
ItemDetailContentLimitGroup.Ctor = function(self)
  self.wtDiffImg = self:Wnd("wDiffImage", UIImage)
  self._wtTextTitle = self:Wnd("wtTextTitle", UITextBlock)
  self.wtDescText = self:Wnd("wtDesc", UITextBlock)
  self.wtPercentPrg = self:Wnd("Image_149_Fx_1", UIImage)
  self.wtSlider = self:Wnd("DFSlider_59", UIWidgetBase)
  self.wtSlider:SetMinValue(0)
  self.wtSlider:SetMaxValue(100)
  self:SetDiffImgState(false)
  self._wtDesc_1 = self:Wnd("wtDesc_1", UITextBlock)
  self._attributeType = nil
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:OnOpen]
ItemDetailContentLimitGroup.OnOpen = function(self)
  self:AddLuaEvent(ItemDetailConfig.evtItemDetailTipsClose, self.TipsIsClose, self)
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:OnClose]
ItemDetailContentLimitGroup.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 38-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:OnBtnTipsUnhoverd]
ItemDetailContentLimitGroup.OnBtnTipsUnhoverd = function(self)
  if not self._attributeType then
    loginfo("ItemDetailContentLimitGroup:OnBtnTipsUnhoverd self._attributeType is nil, Please Call ItemDetailContentLimitGroup:SetAttributeType")
    return
  end
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
    self:TipsIsClose(true)
  end
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 50-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:OnBtnTipsHoverd]
ItemDetailContentLimitGroup.OnBtnTipsHoverd = function(self)
  if not self._attributeType then
    loginfo("ItemDetailContentLimitGroup:OnBtnTipsHoverd self._attributeType is nil, Please Call ItemDetailContentLimitGroup:SetAttributeType")
    return
  end
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenWeaponEffectTips(self, self, 40, self._attributeType)
  self:PlayAnim(true)
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetTitleText]
ItemDetailContentLimitGroup.SetTitleText = function(self, title)
  self._wtTextTitle:SetText(title)
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetDescText]
ItemDetailContentLimitGroup.SetDescText = function(self, desc)
  self.wtDescText:SetText(desc)
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 74-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:PlayAnim]
ItemDetailContentLimitGroup.PlayAnim = function(self, bPlay)
  if bPlay then
    self:PlayWidgetAnim(self.WBP_ItemDetailContent_LimitGroup_loop_White, 0)
    self._isPlayAnim = true
  else
    self:StopWidgetAnim(self.WBP_ItemDetailContent_LimitGroup_loop_White)
    self._isPlayAnim = false
  end
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 84-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:TipsIsClose]
ItemDetailContentLimitGroup.TipsIsClose = function(self, bClose)
  if self._isPlayAnim and self.wtPercentPrg and self.wtPercentPrg.GetDynamicMaterial then
    self:PlayAnim(false)
    local mat = self.wtPercentPrg:GetDynamicMaterial()
    if mat then
      mat:SetVectorParameterValue("Color", Facade.ColorManager:GetLinerColorByRowName("C003"))
    else
      logerror("mat is nil, Check the image for brush parameters: Image_149_Fx_1")
    end
  end
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 98-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetAttributeType]
ItemDetailContentLimitGroup.SetAttributeType = function(self, type)
  self._attributeType = type
  local tipsCfg = ItemDetailLogic.GetTipsConfig(self._attributeType)
  if tipsCfg then
    self._wtTextTitle:SetText(tipsCfg.Title)
    if IsHD() then
      if not self._wtDFTipsAnchor then
        self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_115", self.OnBtnTipsHoverd, self.OnBtnTipsUnhoverd)
      end
      self._wtDFTipsAnchor:Visible()
    else
      self:Wnd("DFTipsAnchor_115"):Collapsed()
    end
  else
    logerror("ItemDetailContentLimitGroup:SetAttributeType tipsCfg is nil, self._attributeType:", self._attributeType)
    self:Wnd("DFTipsAnchor_115"):Collapsed()
  end
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetDiffImgState]
ItemDetailContentLimitGroup.SetDiffImgState = function(self, state)
  self.wtDiffImg:SetVisibility(ESlateVisibility.SelfHitTestInvisible and state or ESlateVisibility.Collapsed)
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 121-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetProgress]
ItemDetailContentLimitGroup.SetProgress = function(self, percent, percentDown)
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

-- Original source @ItemDetailContentLimitGroup.lua, lines 150-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetCompareProgress]
ItemDetailContentLimitGroup.SetCompareProgress = function(self, percent, percentDown)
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

-- Original source @ItemDetailContentLimitGroup.lua, lines 192-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetSliderScope]
ItemDetailContentLimitGroup.SetSliderScope = function(self, minValue, maxValue)
  self.wtSlider:SetMinValue(minValue)
  self.wtSlider:SetMaxValue(maxValue)
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 197-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetSliderNum]
ItemDetailContentLimitGroup.SetSliderNum = function(self, curNum)
  if curNum then
    self.wtSlider:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtSlider:SetValue(curNum)
  else
    self.wtSlider:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetSliderVisible]
ItemDetailContentLimitGroup.SetSliderVisible = function(self, bVisible)
  self.wtSlider:SetVisibility(bVisible)
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 210-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:SetAttrDiffValue]
ItemDetailContentLimitGroup.SetAttrDiffValue = function(self, preValue, Value, recId, unitStr)
  preValue = math.round(preValue)
  Value = math.round(Value)
  recId = recId or 0
  unitStr = unitStr or "{0}"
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
    diffValueText = StringUtil.SequentialFormat(unitStr, diffValueText)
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
    diffValueText = StringUtil.SequentialFormat(unitStr, diffValueText)
    self.wtDescText:SetText(diffValueText)
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self.wtDescText, "C005")
  else
    if bShotgun then
      diffValueText = tostring(math.round(preValue)) .. "*" .. WeaponAssemblyTool.GetProjectileNumPerShot(recId)
      diffValueText = StringUtil.SequentialFormat(unitStr, diffValueText)
      self.wtDescText:SetText(diffValueText)
    else
      diffValueText = tostring(math.round(preValue))
      diffValueText = StringUtil.SequentialFormat(unitStr, diffValueText)
      self.wtDescText:SetText(diffValueText)
    end
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self.wtDescText, "C000")
  end
end

-- Original source @ItemDetailContentLimitGroup.lua, lines 256-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentLimitGroup][string:ResetProgress]
ItemDetailContentLimitGroup.ResetProgress = function(self)
  self.wtPercentPrg:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local mat = self.wtPercentPrg:GetDynamicMaterial()
  if mat then
    mat:SetVectorParameterValue("Color", Facade.ColorManager:GetLinerColorByRowName("C003"))
  else
    logerror("mat is nil, Check the image for brush parameters: Image_149_Fx_1")
  end
end

return ItemDetailContentLimitGroup
