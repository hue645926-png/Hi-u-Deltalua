-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider
-- Debug sources: @SettingSlider.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingSlider = {}

-- Original source @SettingSlider.lua, lines 17-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:Ctor]
SettingSlider.Ctor = function(self)
  self._clientSensitivitySetting = clientSensitivitySetting.Get(GetWorld())
  self._clientVolumeSetting = ClientVolumeSetting.Get(GetWorld())
  self._wtSlider = self:Wnd("Slider", UIWidgetBase)
  self._wtDecSlider = self._wtSlider:Wnd("WBP_AddDecSlider", DFCommonAddDecSlider)
  self._wtBubbleSlot = self._wtDecSlider:Wnd("DFBubbleNamedSlot", UIWidgetBase)
  self._wtDescBtn = self:Wnd("wtDescBtn", UIWidgetBase)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_58", self.ShowTips, self.CloseTips)
  self._wtTxtValue = self:Wnd("DFRichTextBlock_66", UITextBlock)
  self._changeNum = 1
  self._sensitityIndex = -1
  self._bIsAccSlider = true
  self._bIsNormal = false
  self._bIsGroy = false
  self._name = nil
  self._lastValue = 0
  self._sliderValue = nil
  self:SetSettingDesByName()
  self._initOpen = false
  self._canSendEvt = false
  self._isFormat = false
  self._addNum = 1
  self._isVehicleWeapon = false
  self._isFirstOpen = true
end

-- Original source @SettingSlider.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnInitExtraData]
SettingSlider.OnInitExtraData = function(self)
  self._wtDecSlider:EnableShowBubble()
end

-- Original source @SettingSlider.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:SetIsGroy]
SettingSlider.SetIsGroy = function(self, bIsGroy)
  self._bIsGroy = bIsGroy
end

-- Original source @SettingSlider.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:SetIsVehicleWeapon]
SettingSlider.SetIsVehicleWeapon = function(self, bIsVehicleWeapon)
  self._isVehicleWeapon = bIsVehicleWeapon
end

-- Original source @SettingSlider.lua, lines 72-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:UpdateValue]
SettingSlider.UpdateValue = function(self, value)
  value = math.clamp(value, self._min, self._max)
  local num = math.ceil(value - 0.5)
  self._sliderValue = num
  self._wtTxtValue:SetText(self._name .. "：" .. tostring(num))
  self._wtDecSlider:ChangeCurNum(num)
end

-- Original source @SettingSlider.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:UpdateMaxValue]
SettingSlider.UpdateMaxValue = function(self, maxValue)
  self._max = maxValue
end

-- Original source @SettingSlider.lua, lines 85-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnOpen]
SettingSlider.OnOpen = function(self)
  if self._initOpen and self._max > 0 then
    self._wtDecSlider:InitNum(self._value, self._addNum, self._min, self._max)
  end
  self._wtDecSlider:EnableShowBubble()
end

-- Original source @SettingSlider.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnShow]
SettingSlider.OnShow = function(self)
end

-- Original source @SettingSlider.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:UpdateNum]
SettingSlider.UpdateNum = function(self, curValue, maxValue)
  self._canSendEvt = false
  self._wtDecSlider:InitNum(curValue, self._addNum, self._min, maxValue)
end

-- Original source @SettingSlider.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:SetNumberFormat]
SettingSlider.SetNumberFormat = function(self, isNumberFormat)
  self._isNumberFormat = isNumberFormat
end

-- Original source @SettingSlider.lua, lines 105-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:InitSettingSlider]
SettingSlider.InitSettingSlider = function(self, min, max, value, settingFunc, endSettingFunc, isFormat, addNum)
  self._name = self.BpTitle
  self._min = min
  self._max = max
  self._value = math.ceil(value - 0.5)
  self._initOpen = true
  self._settingFunc = settingFunc
  self._endSettingFunc = endSettingFunc
  if addNum then
    self._addNum = addNum
  end
  if self._max > 0 then
    self._wtDecSlider:InitNum(self._value, self._addNum, self._min, self._max)
  end
  if isFormat then
    self._isFormat = isFormat
  end
  if self._isFormat then
    if self._isNumberFormat then
      local s = MathUtil.GetTheThreePositionGradingMethod(self._value)
      self._wtTxtValue:SetText(string.format(self._name, s))
    else
      self._wtTxtValue:SetText(string.format(self._name, self._value))
    end
  else
    self._wtTxtValue:SetText(self._name .. "：" .. self._value)
  end
  if self._isFirstOpen then
    self._wtDecSlider:Event("OnAddDecSliderCurNumChanged", self.OnExchangeNumChanged, self)
    self._wtDecSlider:Event("OnAddDecSliderMouseCaptureEnd", self.OnExchangeNumEnd, self)
    self._isFirstOpen = false
  end
end

-- Original source @SettingSlider.lua, lines 142-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnExchangeNumChanged]
SettingSlider.OnExchangeNumChanged = function(self, value)
  self._sliderValue = math.ceil(value - 0.5)
  local num = tostring(math.ceil(value - 0.5))
  if self._isFormat then
    if self._isNumberFormat then
      local s = MathUtil.GetTheThreePositionGradingMethod(self._sliderValue)
      self._wtTxtValue:SetText(string.format(self._name, s))
    else
      self._wtTxtValue:SetText(string.format(self._name, num))
    end
  else
    self._wtTxtValue:SetText(self._name .. "：" .. num)
  end
  if self._settingFunc then
    self._value = value
    self._settingFunc(value)
  end
  Module.SystemSetting.Config.Event.evtSettingSliderValueChange:Invoke()
  self._wtDecSlider:ShowBubbleWithTxt(num)
end

-- Original source @SettingSlider.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnExchangeNumEnd]
SettingSlider.OnExchangeNumEnd = function(self, value)
  if self._endSettingFunc then
    self._endSettingFunc(value)
  end
end

-- Original source @SettingSlider.lua, lines 178-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:InitFloatSettingSlider]
SettingSlider.InitFloatSettingSlider = function(self, min, max, value, settingFunc, endSettingFunc, isFormat, addNum, factor)
  self._name = self.BpTitle
  self._min = min
  self._max = max
  assert(factor ~= 0 and (factor == 1 or factor % 10 == 0), "factor must not be zero and must be a multiple of 10")
  self._factor = setdefault(factor, 1)
  self._value = math.ceil(value * self._factor - 0.5)
  self._initOpen = true
  self._settingFunc = settingFunc
  self._endSettingFunc = endSettingFunc
  if addNum then
    assert(addNum == math.floor(addNum))
    self._addNum = math.floor(addNum)
  end
  if self._max > 0 then
    assert(self._min == math.floor(self._min))
    assert(self._max == math.floor(self._max))
    self._wtDecSlider:InitNum(self._value, self._addNum, self._min, self._max)
  end
  if isFormat then
    self._isFormat = isFormat
  end
  local displayValue = self:_FormatDisplayValue(value)
  if self._isFormat then
    self._wtTxtValue:SetText(string.format(self._name, displayValue))
  else
    self._wtTxtValue:SetText(self._name .. "：" .. displayValue)
  end
  if self._isFirstOpen then
    self._wtDecSlider:Event("OnAddDecSliderCurNumChanged", self.OnExchangeNumChangedFloat, self)
    self._wtDecSlider:Event("OnAddDecSliderMouseCaptureEnd", self.OnExchangeNumEndFloat, self)
    self._isFirstOpen = false
  end
end

-- Original source @SettingSlider.lua, lines 218-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_FormatDisplayValue]
SettingSlider.FormatDisplayValue = function(self, value)
  local decimalPlaces = 0
  local tempFactor = self._factor
  while 1 < tempFactor do
    decimalPlaces = decimalPlaces + 1
    tempFactor = tempFactor / 10
  end
  return string.format("%." .. tostring(decimalPlaces) .. "f", value)
end

-- Original source @SettingSlider.lua, lines 229-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnExchangeNumChangedFloat]
SettingSlider.OnExchangeNumChangedFloat = function(self, value)
  self._sliderValue = math.ceil(value - 0.5)
  local actualValue = self._sliderValue / self._factor
  local displayValue = self:_FormatDisplayValue(actualValue)
  if self._isFormat then
    self._wtTxtValue:SetText(string.format(self._name, displayValue))
  else
    self._wtTxtValue:SetText(self._name .. "：" .. displayValue)
  end
  if self._settingFunc then
    self._value = value
    self._settingFunc(actualValue)
  end
  Module.SystemSetting.Config.Event.evtSettingSliderValueChange:Invoke()
  self._wtDecSlider:ShowBubbleWithTxt(displayValue)
end

-- Original source @SettingSlider.lua, lines 247-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnExchangeNumEndFloat]
SettingSlider.OnExchangeNumEndFloat = function(self, value)
  if self._endSettingFunc then
    self._endSettingFunc(value / self._factor)
  end
end

-- Original source @SettingSlider.lua, lines 256-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:SetInfo]
SettingSlider.SetInfo = function(self, bIsAccSlider, bIsNormal, index)
  self._bIsAccSlider = bIsAccSlider
  self._bIsNormal = bIsNormal
  self._sensitityIndex = index
end

-- Original source @SettingSlider.lua, lines 262-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:InitSlider]
SettingSlider.InitSlider = function(self, name, min, max, initOpen, value, bIsAccSlider, bIsNormal, index)
  name = setdefault(name, Module.SystemSetting.Config.Loc.unSetText)
  self._name = name
  self._min = min
  self._max = max
  self._value = value
  self._initOpen = initOpen
  self._bIsAccSlider = bIsAccSlider
  self._bIsNormal = bIsNormal
  if index then
    self._sensitityIndex = index
  end
  if self._max > 0 then
    self._wtDecSlider:InitNum(self._value, 1, self._min, self._max)
  end
  self._wtTxtValue:SetText(name .. "：" .. math.ceil(value - 0.5))
  if self._isFirstOpen then
    self._wtDecSlider:Event("OnAddDecSliderCurNumChanged", self._OnSliderValueChanged, self)
    self._wtDecSlider:Event("OnAddDecSliderMouseCaptureEnd", self.OnExchangeNumEnd, self)
    self._isFirstOpen = false
  end
end

-- Original source @SettingSlider.lua, lines 290-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_OnSliderValueChanged]
SettingSlider.OnSliderValueChanged = function(self, value)
  local num = tostring(math.ceil(value - 0.5))
  self._wtTxtValue:SetText(self._name .. "：" .. math.ceil(num))
  if self._isVehicleWeapon then
    SensitivitySettingLogic.Process_VehicleSenslibilityValueChanged(value, self._bIsNormal)
    Module.SystemSetting.Config.Event.evtSliderValueChange:Invoke()
    return
  end
  if not self._bIsGroy then
    if self._bIsAccSlider then
      SensitivitySettingLogic.Process_AccValueChanged(value, self._bIsNormal)
    else
      SensitivitySettingLogic.Process_SenslibilityValueChanged(value, self._sensitityIndex, self._bIsNormal)
    end
  else
    SensitivitySettingLogic.Process_GroySenslibilityValueChanged(value, self._sensitityIndex, self._bIsNormal)
  end
  Module.SystemSetting.Config.Event.evtSensitityValueChange:Invoke()
  self._wtDecSlider:ShowBubbleWithTxt(num)
end

-- Original source @SettingSlider.lua, lines 315-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:InitGlobalSensitivitySlider]
SettingSlider.InitGlobalSensitivitySlider = function(self, name, min, max, value, addNum, magnifyRate, index, vehicleType, descStr, fCallback, bIsfire)
  loginfo("ISNewVer")
  name = setdefault(name, Module.SystemSetting.Config.Loc.unSetText)
  value = math.ceil(value - 0.5)
  self._name = name
  self._min = min
  self._max = max
  self._value = value
  self._magnifyRate = magnifyRate
  self._index = index
  self._addNum = addNum
  self._vehicleType = vehicleType
  self.DescStr = descStr
  self._fCallback = fCallback
  self._bIsfire = bIsfire
  if self._max > 0 then
    self._wtDecSlider:InitNum(self._value, self._addNum, self._min, self._max)
  end
  if value / self._magnifyRate % 1 == 0 then
    self._wtTxtValue:SetText(self._name .. "：" .. math.ceil(self._value / self._magnifyRate - 0.5))
  else
    self._wtTxtValue:SetText(self._name .. "：" .. self._value / self._magnifyRate)
  end
  self:SetSettingDesByName()
  if self._isFirstOpen then
    self._wtDecSlider:Event("OnAddDecSliderCurNumChanged", self._OnGlobalSensitivitySliderValueChanged, self)
    self._wtDecSlider:Event("OnAddDecSliderMouseCaptureEnd", self.OnExchangeNumEnd, self)
    self._isFirstOpen = false
  end
end

-- Original source @SettingSlider.lua, lines 347-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_OnGlobalSensitivitySliderValueChanged]
SettingSlider.OnGlobalSensitivitySliderValueChanged = function(self, value)
  if value / self._magnifyRate % 1 == 0 then
    self._wtTxtValue:SetText(self._name .. "：" .. math.ceil(value / self._magnifyRate - 0.5))
  else
    self._wtTxtValue:SetText(self._name .. "：" .. value / self._magnifyRate)
  end
  if self._fCallback then
    self._fCallback(value, self._index, self._bIsGroy, self._vehicleType, self._bIsfire)
  end
  if not self._vehicleType then
    Module.SystemSetting.Config.Event.evtSensitityValueChange:Invoke()
  end
  self._wtDecSlider:ShowBubbleWithTxt(value / self._magnifyRate)
end

-- Original source @SettingSlider.lua, lines 366-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:InitSliderDynamic]
SettingSlider.InitSliderDynamic = function(self, displayName, min, max, value, step, settingFunc)
  self._name = displayName
  self._min = min
  self._max = max
  self._value = math.ceil(value)
  self._addNum = step
  self.DescStr = descStr
  self._settingFunc = settingFunc
  if self._max > 0 then
    self._wtDecSlider:InitNum(self._value, self._addNum, self._min, self._max)
  end
  self._wtTxtValue:SetText(self._name .. "：" .. self._value)
  if self._isFirstOpen then
    self._wtDecSlider:Event("OnAddDecSliderCurNumChanged", self.OnExchangeNumChanged, self)
    self._wtDecSlider:Event("OnAddDecSliderMouseCaptureEnd", self.OnExchangeNumEnd, self)
    self._isFirstOpen = false
  end
end

-- Original source @SettingSlider.lua, lines 389-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:BindMouseEndCallBack]
SettingSlider.BindMouseEndCallBack = function(self, callerIns, caller)
end

-- Original source @SettingSlider.lua, lines 395-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:InitVolumeSlider]
SettingSlider.InitVolumeSlider = function(self, value, settingFunc)
  self._wtSlider:Wnd("Button_0", UIButton):RemoveEvent("OnClicked")
  self._min = MIN_VOLUME
  self._max = MAX_VOLUME
  self._value = math.ceil(value)
  self._name = self.BpTitle
  self._settingFunc = settingFunc
  if self._max > 0 then
    self._wtDecSlider:InitNum(self._value, 1, self._min, self._max)
  end
  if self._isFirstOpen then
    self._wtDecSlider:Event("OnAddDecSliderCurNumChanged", self._OnSoundSliderValueChanged, self)
    self._wtDecSlider.wtDFCommonAddDecSlider:Event("OnAddDecSliderMouseCaptureEnd", self.OnExchangeNumEnd, self)
    self._isFirstOpen = false
  end
  self._initOpen = true
  self._wtTxtValue:SetText(self._name .. "：" .. self._value)
  if not self._soundButtonHandle then
    self._soundButtonHandle = self._wtSlider:Wnd("Button_0", UIButton):Event("OnClicked", self._OnSoundButtonOpenAndClose, self)
  end
  self._wtSlider:Sound_Stop(value <= MIN_VOLUME)
  if 0 < value then
    self._lastValue = value
  end
end

-- Original source @SettingSlider.lua, lines 422-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_OnSoundSliderValueChanged]
SettingSlider.OnSoundSliderValueChanged = function(self, value)
  local num = tostring(math.ceil(value - 0.5))
  self._wtTxtValue:SetText(self._name .. "：" .. num)
  self:_SetSoundSetting(value)
  self._wtSlider:Sound_Stop(value == MIN_VOLUME)
  if 0 < value then
    self._lastValue = value
  end
  self._wtDecSlider:ShowBubbleWithTxt(num)
end

-- Original source @SettingSlider.lua, lines 433-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_OnSoundButtonOpenAndClose]
SettingSlider.OnSoundButtonOpenAndClose = function(self)
  local value = self._wtDecSlider:GetCurNum()
  if value == MIN_VOLUME then
    self._wtSlider:Sound_Stop(false)
    if self._lastValue == 0 then
      self:_SetSoundSetting(DEFAULT_VOLUME)
      self:UpdateValue(DEFAULT_VOLUME)
    else
      self:_SetSoundSetting(self._lastValue)
      self:UpdateValue(self._lastValue)
    end
  else
    self._wtSlider:Sound_Stop(true)
    self:_SetSoundSetting(MIN_VOLUME)
    self:UpdateValue(MIN_VOLUME)
  end
end

-- Original source @SettingSlider.lua, lines 451-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_SetSoundSetting]
SettingSlider.SetSoundSetting = function(self, value)
  if self._settingFunc then
    self._value = value
    self._settingFunc(value)
  end
end

-- Original source @SettingSlider.lua, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:SetIsEnabled]
SettingSlider.SetIsEnabled = function(self, isEable)
  self._wtSlider:SetIsEnabled(isEable)
end

-- Original source @SettingSlider.lua, lines 464-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:SetSettingDesByName]
SettingSlider.SetSettingDesByName = function(self)
  if self.DescStr then
    self._desc = Module.SystemSetting.Field:GetDetailDesc(self.DescStr)
    if self._desc then
      self._wtDescBtn:Visible()
    end
  end
end

-- Original source @SettingSlider.lua, lines 475-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_OnTipUnShow]
SettingSlider.OnTipUnShow = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtDFTipsAnchor)
    self._tipHandle = nil
  end
end

-- Original source @SettingSlider.lua, lines 483-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:_OnCheckStateChanged]
SettingSlider.OnCheckStateChanged = function(self, bChecked)
  if not bChecked then
    self:_OnTipUnShow()
    return
  end
  if self.DescStr and self.DescStr ~= "" then
    self._desc = Module.SystemSetting.Field:GetDetailDesc(tostring(self.DescStr))
  end
  local datas = {}
  if self._desc.Desc ~= "" then
    table.insert(datas, {
      textContent = self._desc
    })
  end
  self._tipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self._desc.Desc, self._wtDFTipsAnchor)
end

-- Original source @SettingSlider.lua, lines 500-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:ShowTips]
SettingSlider.ShowTips = function(self)
  if self.DescStr and self.DescStr ~= "" then
    self._desc = Module.SystemSetting.Field:GetDetailDesc(tostring(self.DescStr))
  end
  local datas = {}
  if self._desc.Desc ~= "" then
    table.insert(datas, {
      textContent = self._desc
    })
  end
  self._tipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self._desc.Desc, self._wtDFTipsAnchor)
end

-- Original source @SettingSlider.lua, lines 513-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:CloseTips]
SettingSlider.CloseTips = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtTipAnchor)
    self._tipHandle = nil
  end
end

-- Original source @SettingSlider.lua, lines 525-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingSlider][string:OnHide]
SettingSlider.OnHide = function(self)
  self:_OnTipUnShow()
  self._OnMouseButtonDownEventHandle = nil
  self._soundButtonHandle = nil
end

return SettingSlider
