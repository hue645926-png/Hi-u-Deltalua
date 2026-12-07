-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem
-- Debug sources: @SystemSettingHDZoomratedItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDADSItem = {}

-- Original source @SystemSettingHDZoomratedItem.lua, lines 46-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:Init]
SystemSettingHDADSItem.Init = function(self, mode, index, zoomData, bGamepadItem)
  self.mode = mode
  self.index = index
  self.zoomData = zoomData
  self.bUsingForGamepad = bGamepadItem
  self:BP_SetTitle(zoomData.Desc)
  self:_InitConfig()
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 61-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_InitConfig]
SystemSettingHDADSItem.InitConfig = function(self)
  self._constrainData = self:OnGetConstrainData()
  self._prefix = ""
  self._postfix = ""
  self:BP_SetSliderMinMax(self._constrainData.min, self._constrainData.max)
  local realSlider = self._wtSlider:Wnd("Slider_167", UIWidgetBase)
  if realSlider then
    realSlider:SetStepSize(self._constrainData.stepSize)
  end
  local value = self:OnGetValue()
  self:_SetValue(self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision))
  local defaultValue = self:OnGetDefaultValue()
  local offset = self.BPSliderLength * (defaultValue - self._constrainData.min) / (self._constrainData.max - self._constrainData.min)
  self._wtDefaultLine:SetRenderTranslation(FVector2D(offset, 0))
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 95-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:OnShowBegin]
SystemSettingHDADSItem.OnShowBegin = function(self)
  if self._wtSlider.BpEnableNumInput then
    if not self._hInputTypeChanged then
      self._hInputTypeChanged = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    end
    self:_OnInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 104-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:OnHideBegin]
SystemSettingHDADSItem.OnHideBegin = function(self)
  if self._hInputTypeChanged then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._hInputTypeChanged)
    self._hInputTypeChanged = nil
  end
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 115-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_RoundValueByPrecision]
SystemSettingHDADSItem.RoundValueByPrecision = function(self, rawValue, precision)
  if 0 < precision then
    rawValue = rawValue + 10 ^ (-(precision + 2))
  end
  local bMinus = rawValue < 0
  rawValue = math.abs(rawValue)
  if precision == 0 then
    return math.floor(rawValue)
  end
  local mult = 10 ^ precision
  local value = math.floor(rawValue * mult + 1.0E-5) / mult
  if bMinus then
    value = value * -1
  end
  return value
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 138-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_SetTextValue]
SystemSettingHDADSItem.SetTextValue = function(self, value)
  local textValue = MathUtil.GetNumberFormatStr(value, self._constrainData.decimalPrecision)
  if self._wtSlider.BpEnableNumInput then
    textValue = string.format("%." .. tostring(self._constrainData.decimalPrecision) .. "f", value)
  end
  self._lastValidTextInput = self._prefix .. textValue .. self._postfix
  self:BP_SetText(self._lastValidTextInput)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_SetSliderValue]
SystemSettingHDADSItem.SetSliderValue = function(self, value)
  self:BP_SetSliderValue(value)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 151-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_SetValue]
SystemSettingHDADSItem.SetValue = function(self, value)
  self._lastConfirmedValue = value
  self:_SetSliderValue(value)
  self:_SetTextValue(math.abs(value))
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 157-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_OnValueChanged]
SystemSettingHDADSItem.OnValueChanged = function(self, value)
  self._lastConfirmedValue = self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision)
  self:_SetTextValue(math.abs(self._lastConfirmedValue))
  self:OnSetValue(self._lastConfirmedValue)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 164-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_OnMouseCaptureEnd]
SystemSettingHDADSItem.OnMouseCaptureEnd = function(self)
  self:_SetValue(self._lastConfirmedValue)
  self:OnSetValue(self._lastConfirmedValue)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 170-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_OnConfirmValue]
SystemSettingHDADSItem.OnConfirmValue = function(self, value)
  self:_SetValue(self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision))
  self:OnSetValue(self._lastConfirmedValue)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 176-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_GetValueTextFromRawText]
SystemSettingHDADSItem.GetValueTextFromRawText = function(self, text)
  text = tostring(text)
  if not string.isempty(self._prefix) and (not self.BpEnableNumInput or string.starts_with(text, self._prefix)) then
    text = string.sub(text, #self._prefix + 1, -1)
  end
  if not string.isempty(self._postfix) and (not self.BpEnableNumInput or string.ends_with(text, self._postfix)) then
    text = string.sub(text, 1, -(1 + #self._postfix))
  end
  return string.trim(text)
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:CheckTextInputValidNum]
SystemSettingHDADSItem.CheckTextInputValidNum = function(self, text)
  return tonumber(tostring(self:_GetValueTextFromRawText(text)))
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 191-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_OnEditableTextChanged]
SystemSettingHDADSItem.OnEditableTextChanged = function(self, text)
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

-- Original source @SystemSettingHDZoomratedItem.lua, lines 211-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_OnEditableTextCommited]
SystemSettingHDADSItem.OnEditableTextCommited = function(self, text, commitMethod)
  local value = self:CheckTextInputValidNum(text)
  if value then
    self:_SetValue(MathUtil.Clamp(self:_RoundValueByPrecision(value, self._constrainData.decimalPrecision), self._constrainData.min, self._constrainData.max))
    self:OnSetValue(self._lastConfirmedValue)
  else
    self:_SetTextValue(self._lastConfirmedValue)
  end
end

-- Original source @SystemSettingHDZoomratedItem.lua, lines 224-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDADSItem][string:_OnInputTypeChanged]
SystemSettingHDADSItem.OnInputTypeChanged = function(self, inputType)
  if self._wtSlider.BpEnableNumInput then
    if inputType == EGPInputType.Gamepad then
      self._wtEditableText:Collapsed()
      self._wtText:SelfHitTestInvisible()
    else
      self._wtEditableText:Visible()
      self._wtText:Collapsed()
    end
  end
end

return SystemSettingHDADSItem
