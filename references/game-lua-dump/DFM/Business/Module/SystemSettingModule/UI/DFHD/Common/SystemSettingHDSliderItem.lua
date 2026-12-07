-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem
-- Debug sources: @SystemSettingHDSliderItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDSliderItem = {}

-- Original source @SystemSettingHDSliderItem.lua, lines 23-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:Ctor]
SystemSettingHDSliderItem.Ctor = function(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self._wtSlider = self:Wnd("Slider", UILightWidget)
  self._wtDefaultLine = self._wtSlider:Wnd("DFImage_Line", UIImage)
  self._wtRightButton = self._wtSlider:Wnd("Button_0", DFButtonOnly)
  if self._wtRightButton then
    self._wtRightButton:SetCppValue("IsFocusable", false)
    self:Event("OnMouseEnterEvent", self._EnableGamepadFeature, self)
    self:Event("OnMouseLeaveEvent", self._DisableGamepadFeature, self)
  end
  self._wtFocusSlider = self._wtSlider:Wnd("Slider_167", UIWidgetBase)
  self._wtEditableText = self._wtSlider:Wnd("DFEditableTextBox", UIWidgetBase)
  self._wtText = self._wtSlider:Wnd("TextValue", UIWidgetBase)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 43-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:OnOpen]
SystemSettingHDSliderItem.OnOpen = function(self)
  SystemSettingHDBaseItem.OnOpen(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self:Event("OnSliderValueChanged", self._OnValueChanged, self)
  self:Event("OnSliderMouseCaptureEnd", self._OnMouseCaptureEnd, self)
  self:Event("OnConfirmValue", self._OnConfirmValue, self)
  self._wtSlider:Event("OnEditableTextChanged", self._OnEditableTextChanged, self)
  self._wtSlider:Event("OnEditableTextCommited", self._OnEditableTextCommited, self)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 56-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:OnShowBegin]
SystemSettingHDSliderItem.OnShowBegin = function(self)
  SystemSettingHDBaseItem.OnShowBegin(self)
  if not CommonSettingLogicHD.IsValidID(self.ID) then
    return
  end
  self:_InitConfig()
  if self._wtSlider.BpEnableNumInput then
    if not self._hInputTypeChanged then
      self._hInputTypeChanged = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    end
    self:_OnInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 71-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_InitConfig]
SystemSettingHDSliderItem.InitConfig = function(self)
  self._constrainData = CommonSettingLogicHD.GetSliderContrainByID(self.ID)
  local prePostData = CommonSettingLogicHD.GetPrePostfixDataByID(self.ID)
  self._prefix = tostring(prePostData.prefix)
  self._postfix = tostring(prePostData.postfix)
  self:BP_SetSliderMinMax(self._constrainData.min, self._constrainData.max)
  local realSlider = self._wtSlider:Wnd("Slider_167", UIWidgetBase)
  if realSlider then
    realSlider:SetStepSize(self._constrainData.stepSize)
    realSlider:SetAccelerationAmount(self._constrainData.accelerationAmount)
    realSlider:SetMaxStepSize(self._constrainData.maxStepSize)
  end
  local value = CommonSettingLogicHD.GetDataByID(self.ID)
  if value > self._constrainData.max or value < self._constrainData.min then
    local row = SettingDataTableLogicHD.GetDataTableRow(self.ID)
    if row.InputType ~= ESystemSettingInputTypeHD.Volume then
      value = CommonSettingLogicHD.GetDefaultDataByID(self.ID)
    end
  end
  self:_SetValue(self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision))
  VRamSettingLogicHD.UpdateSliderEstimatedVRamUsage(self.ID, self._lastConfirmedValue)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 101-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:OnShow]
SystemSettingHDSliderItem.OnShow = function(self)
  if CommonSettingLogicHD.IsValidID(self.ID) then
    local defaultValue = CommonSettingLogicHD.GetDefaultDataByID(self.ID)
    local offset = self.BPSliderLength * (defaultValue - self._constrainData.min) / (self._constrainData.max - self._constrainData.min)
    self._wtDefaultLine:SetRenderTranslation(FVector2D(offset, 0))
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 111-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:OnHideBegin]
SystemSettingHDSliderItem.OnHideBegin = function(self)
  SystemSettingHDBaseItem.OnHideBegin(self)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
  if self._hInputTypeChanged then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._hInputTypeChanged)
    self._hInputTypeChanged = nil
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:OnReloadSetting]
SystemSettingHDSliderItem.OnReloadSetting = function(self)
  self:_InitConfig()
end

-- Original source @SystemSettingHDSliderItem.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:DisableItem]
SystemSettingHDSliderItem.DisableItem = function(self, bDisable)
  SystemSettingHDBaseItem.DisableItem(self, bDisable)
  if self._wtFocusSlider then
    self._wtFocusSlider:SetIsEnabled(not bDisable)
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 137-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_RoundValueByPrecision]
SystemSettingHDSliderItem.RoundValueByPrecision = function(self, rawValue, precision)
  if 0 < precision then
    rawValue = rawValue + 10 ^ (-(precision + 2))
  end
  local bMinus = rawValue < 0
  rawValue = math.abs(rawValue)
  if precision == 0 then
    local value = math.floor(rawValue)
    if bMinus then
      value = value * -1
    end
    return value
  end
  local mult = 10 ^ precision
  local value = math.floor(rawValue * mult + 1.0E-5) / mult
  if bMinus then
    value = value * -1
  end
  return value
end

-- Original source @SystemSettingHDSliderItem.lua, lines 165-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_SetTextValue]
SystemSettingHDSliderItem.SetTextValue = function(self, value)
  local textValue = MathUtil.GetNumberFormatStr(value, self._constrainData.decimalPrecision)
  if self._wtSlider.BpEnableNumInput then
    textValue = string.format("%." .. tostring(self._constrainData.decimalPrecision) .. "f", value)
  end
  self._lastValidTextInput = self._prefix .. textValue .. self._postfix
  self:BP_SetText(self._lastValidTextInput)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_SetSliderValue]
SystemSettingHDSliderItem.SetSliderValue = function(self, value)
  self:BP_SetSliderValue(value)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 179-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_SetValue]
SystemSettingHDSliderItem.SetValue = function(self, value)
  self._lastConfirmedValue = value
  self:_SetSliderValue(value)
  self:_SetTextValue(math.abs(value))
end

-- Original source @SystemSettingHDSliderItem.lua, lines 185-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_OnValueChanged]
SystemSettingHDSliderItem.OnValueChanged = function(self, value)
  if WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad or WidgetUtil.GetCurrentInputType() == EGPInputType.MouseAndKeyboard or self._bRespondOnDragging then
    self:_OnConfirmValue(value)
  else
    self._lastConfirmedValue = self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision)
    self:_SetTextValue(math.abs(self._lastConfirmedValue))
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:SetRespondOnDragging]
SystemSettingHDSliderItem.SetRespondOnDragging = function(self, bRespond)
  self._bRespondOnDragging = bRespond
end

-- Original source @SystemSettingHDSliderItem.lua, lines 199-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_OnMouseCaptureEnd]
SystemSettingHDSliderItem.OnMouseCaptureEnd = function(self)
  self:_SetValue(self._lastConfirmedValue)
  CommonSettingLogicHD.SetDataByID(self.ID, self._lastConfirmedValue)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 204-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_OnConfirmValue]
SystemSettingHDSliderItem.OnConfirmValue = function(self, value)
  self:_SetValue(self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision))
  VRamSettingLogicHD.UpdateSliderEstimatedVRamUsage(self.ID, self._lastConfirmedValue)
  CommonSettingLogicHD.SetDataByID(self.ID, self._lastConfirmedValue)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 210-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_GetValueTextFromRawText]
SystemSettingHDSliderItem.GetValueTextFromRawText = function(self, text)
  text = tostring(text)
  if not string.isempty(self._prefix) and (not self.BpEnableNumInput or string.starts_with(text, self._prefix)) then
    text = string.sub(text, #self._prefix + 1, -1)
  end
  if not string.isempty(self._postfix) and (not self.BpEnableNumInput or string.ends_with(text, self._postfix)) then
    text = string.sub(text, 1, -(1 + #self._postfix))
  end
  return string.trim(text)
end

-- Original source @SystemSettingHDSliderItem.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:CheckTextInputValidNum]
SystemSettingHDSliderItem.CheckTextInputValidNum = function(self, text)
  return tonumber(tostring(self:_GetValueTextFromRawText(text)))
end

-- Original source @SystemSettingHDSliderItem.lua, lines 225-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_OnEditableTextChanged]
SystemSettingHDSliderItem.OnEditableTextChanged = function(self, text)
  local value = self:CheckTextInputValidNum(text)
  if value then
    self._lastValidTextInput = text
  else
    local textToCheck = text and tostring(text) or ""
    if string.starts_with(textToCheck, "+") or string.starts_with(textToCheck, "-") then
      textToCheck = string.sub(textToCheck, 2)
    end
    if textToCheck == "" or textToCheck == "." then
      self._lastValidTextInput = text
    else
      self:BP_SetText(self._lastValidTextInput)
    end
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 245-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_OnEditableTextCommited]
SystemSettingHDSliderItem.OnEditableTextCommited = function(self, text, commitMethod)
  local value = self:CheckTextInputValidNum(text)
  if value then
    self:_SetValue(MathUtil.Clamp(self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision), self._constrainData.min, self._constrainData.max))
    CommonSettingLogicHD.SetDataByID(self.ID, self._lastConfirmedValue)
  else
    self:_SetTextValue(self._lastConfirmedValue)
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 258-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_EnableGamepadFeature]
SystemSettingHDSliderItem.EnableGamepadFeature = function(self)
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  if self._wtRightButton and UGPUserInterfaceUtil.IsWidgetRealyVisible(self._wtRightButton) and not self._SelectInputActionHandle then
    self._SelectInputActionHandle = self:AddInputActionBinding("Select_Gamepad", EInputEvent.IE_Pressed, self._SwitchMuteState, self, EDisplayInputActionPriority.UI_Stack)
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 272-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_DisableGamepadFeature]
SystemSettingHDSliderItem.DisableGamepadFeature = function(self)
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  if self._SelectInputActionHandle then
    self:RemoveInputActionBinding(self._SelectInputActionHandle)
    self._SelectInputActionHandle = nil
  end
end

-- Original source @SystemSettingHDSliderItem.lua, lines 294-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.SystemSettingHDSliderItem][string:_SwitchMuteState]
SystemSettingHDSliderItem.SwitchMuteState = function(self)
  if self._wtSlider then
    self._wtSlider:BP_SwitchMuteState()
  end
end

return SystemSettingHDSliderItem
