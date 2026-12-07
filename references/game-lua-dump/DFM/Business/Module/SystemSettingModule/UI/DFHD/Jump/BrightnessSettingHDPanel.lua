-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel
-- Debug sources: @BrightnessSettingHDPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BrightnessSettingHDPanel = {}

-- Original source @BrightnessSettingHDPanel.lua, lines 17-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:Ctor]
BrightnessSettingHDPanel.Ctor = function(self)
  if not Module.SystemSetting:IsValidIDHD(BrightnessSettingID) then
    return
  end
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.ETopBarStyleFlag.None)
  local _wtCommonButtonV1S1 = self:Wnd("wtCommonButtonV1S1", LuaUIBaseView)
  _wtCommonButtonV1S1:Collapsed()
  self._wtTextTooLow = self:Wnd("Text_TooLow", UITextBlock)
  self._wtTextTooHigh = self:Wnd("Text_TooHigh", UITextBlock)
  self:Event("OnSliderValueChanged", self._OnValueChanged, self)
  self:Event("OnSliderMouseCaptureEnd", self._OnMouseCaptureEnd, self)
  self._skipSetting = false
  self._row = nil
  self._decimalPrecision = 0
  self:_InitConfig()
  self._wtDFSlider_109 = self:Wnd("DFSlider_109", UIWidgetBase)
end

-- Original source @BrightnessSettingHDPanel.lua, lines 43-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:_InitConfig]
BrightnessSettingHDPanel.InitConfig = function(self)
  self._row = Module.SystemSetting:GetSettingDataRowHD(BrightnessSettingID)
  if self._row.InputType == ESystemSettingInputTypeHD.IntValue then
    self._decimalPrecision = 0
  else
    self._decimalPrecision = self._row.DecimalPrecision
  end
  self:BP_SetSliderMinMax(self._row.Min, self._row.Max)
  self._lastValue = Module.SystemSetting:GetDataByIDHD(BrightnessSettingID)
  self._lastValue = self:_RoundValueByPrecision(self._lastValue, self._decimalPrecision)
  self:_SetValue(self._lastValue)
  Module.SystemSetting:SetDataByIDHD(BrightnessSettingID, self._lastValue)
end

-- Original source @BrightnessSettingHDPanel.lua, lines 59-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:_ThreadholdTip]
BrightnessSettingHDPanel.ThreadholdTip = function(self, value)
  if value >= Module.SystemSetting.Config.EVideoBrightnessHD.High and value < self._row.Max then
    self._wtTextTooHigh:SelfHitTestInvisible()
    self._wtTextTooLow:Collapsed()
  elseif value <= Module.SystemSetting.Config.EVideoBrightnessHD.Low and value > self._row.Min then
    self._wtTextTooLow:SelfHitTestInvisible()
    self._wtTextTooHigh:Collapsed()
  else
    self._wtTextTooHigh:Collapsed()
    self._wtTextTooLow:Collapsed()
  end
end

-- Original source @BrightnessSettingHDPanel.lua, lines 72-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:_SetValue]
BrightnessSettingHDPanel.SetValue = function(self, value)
  self:BP_SetSliderValue(value)
  self:BP_SetBrightness(value)
  self:_ThreadholdTip(value)
end

-- Original source @BrightnessSettingHDPanel.lua, lines 78-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:_OnValueChanged]
BrightnessSettingHDPanel.OnValueChanged = function(self, value)
  if not self._skipSetting then
    self._lastValue = self:_RoundValueByPrecision(value, self._decimalPrecision)
    self:BP_SetBrightness(self._lastValue)
    self:_ThreadholdTip(value)
    Module.SystemSetting:SetDataByIDHD(BrightnessSettingID, self._lastValue)
  end
end

-- Original source @BrightnessSettingHDPanel.lua, lines 88-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:_OnMouseCaptureEnd]
BrightnessSettingHDPanel.OnMouseCaptureEnd = function(self)
  self._lastValue = self:_RoundValueByPrecision(self:BP_GetSliderValue(), self._decimalPrecision)
  self._skipSetting = true
  self:_SetValue(self._lastValue)
  self._skipSetting = false
end

-- Original source @BrightnessSettingHDPanel.lua, lines 95-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:_RoundValueByPrecision]
BrightnessSettingHDPanel.RoundValueByPrecision = function(self, rawValue, precision)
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

-- Original source @BrightnessSettingHDPanel.lua, lines 123-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:OnOpen]
BrightnessSettingHDPanel.OnOpen = function(self)
end

-- Original source @BrightnessSettingHDPanel.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:OnClose]
BrightnessSettingHDPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @BrightnessSettingHDPanel.lua, lines 135-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:OnShowBegin]
BrightnessSettingHDPanel.OnShowBegin = function(self)
  Module.SystemSetting.Config.Event.evtSettingBrightnessShowHD:Invoke()
  if IsHD() then
    self._wtDFSlider_109:SetEnableSliderCycle(false)
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtDFSlider_109, self, "Hittest")
    end
    self._wtNavGroup:AddNavWidgetToArray(self._wtDFSlider_109)
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
  end
end

-- Original source @BrightnessSettingHDPanel.lua, lines 155-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Jump.BrightnessSettingHDPanel][string:OnHide]
BrightnessSettingHDPanel.OnHide = function(self)
  Module.SystemSetting.Config.Event.evtSettingBrightnessHideHD:Invoke()
  if IsHD() then
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
  end
end

return BrightnessSettingHDPanel
