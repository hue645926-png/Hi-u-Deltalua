-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>
-- Debug sources: @SystemSettingHDPlayerVolumeItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDPlayerVol_truncated = {}

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 21-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:Ctor]
SystemSettingHDPlayerVol_truncated.Ctor = function(self)
  self:SetCppValue("BpEnableNumInput", false)
  self:SetCppValue("BPGoldIconVisi", false)
  self:SetCppValue("BPSoundIconVisi", true)
  self._wtSlider = self:Wnd("Slider", UILightWidget)
  self._wtSoundButton = self._wtSlider:Wnd("Button_0", DFButtonOnly)
  if self._wtSoundButton then
    self._wtSoundButton:SetCppValue("IsFocusable", false)
  end
  self._wtDefaultLine = self._wtSlider:Wnd("DFImage_Line", UIImage)
  self._preValue = 0
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 35-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnOpen]
SystemSettingHDPlayerVol_truncated.OnOpen = function(self)
  self:Event("OnSliderValueChanged", self._OnValueChanged, self)
  self:Event("OnSliderMouseCaptureEnd", self._OnMouseCaptureEnd, self)
  self:Event("OnConfirmValue", self._OnConfirmValue, self)
  if self._wtSoundButton then
    self:Event("OnMouseEnterEvent", self._EnableGamepadFeature, self)
    self:Event("OnMouseLeaveEvent", self._DisableGamepadFeature, self)
  end
  self._wtSlider:Event("OnEditableTextChanged", self._OnEditableTextChanged, self)
  self._wtSlider:Event("OnEditableTextCommited", self._OnEditableTextCommited, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtOnMuteAllMember, self.OnMuteMember, self)
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 48-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:Init]
SystemSettingHDPlayerVol_truncated.Init = function(self, memberInfo)
  self.playerID = memberInfo.playerId
  self:BP_SetTitle(memberInfo.playerName)
  self:_InitConfig()
  local defaultValue = 100
  self._wtSlider.DefaultValue = defaultValue
  local offset = self.BPSliderLength * (defaultValue - self._constrainData.min) / (self._constrainData.max - self._constrainData.min)
  self._wtDefaultLine:SetRenderTranslation(FVector2D(offset, 0))
  if Module.GVoice.Field:IsMuteAll_PC() then
    self:OnMuteMember(true)
  end
  if IsPS5Family() then
    local function callback(PS5OnlineId)
      self:BP_SetTitle(PS5OnlineId)
    end
    
    local playerID = ULuautils.GetUInt64StrToInt64(memberInfo.playerId)
    Module.Social:AsyncGetPS5OnlineIdByUID(playerID, callback, self)
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 79-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_InitConfig]
SystemSettingHDPlayerVol_truncated.InitConfig = function(self)
  self._constrainData = self:OnGetConstrainData()
  self._prefix = ""
  self._postfix = ""
  self:BP_SetSliderMinMax(self._constrainData.min, self._constrainData.max)
  local value = self:OnGetValue()
  self:_SetValue(self._RoundValueByPrecision(value, self._constrainData.decimalPrecision))
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 94-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnGetConstrainData]
SystemSettingHDPlayerVol_truncated.OnGetConstrainData = function(self)
  return {
    min = _minSlider,
    max = _maxSlider,
    decimalPrecision = 0
  }
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 102-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnShowBegin]
SystemSettingHDPlayerVol_truncated.OnShowBegin = function(self)
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnClose]
SystemSettingHDPlayerVol_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:ReloadSetting]
SystemSettingHDPlayerVol_truncated.ReloadSetting = function(self)
  self:_InitConfig()
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 116-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_RoundValueByPrecision]
SystemSettingHDPlayerVol_truncated.RoundValueByPrecision = function(rawValue, precision)
  if 0 < precision then
    rawValue = rawValue + 10 ^ (-(precision + 2))
  end
  local bMinus = rawValue < 0
  rawValue = math.abs(rawValue)
  if precision == 0 then
    local value = math.round(rawValue)
    if bMinus then
      value = value * -1
    end
    return value
  end
  local mult = 10 ^ precision
  local value = math.round(rawValue * mult + 1.0E-5) / mult
  if bMinus then
    value = value * -1
  end
  return value
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 143-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_SetTextValue]
SystemSettingHDPlayerVol_truncated.SetTextValue = function(self, value)
  local textValue = MathUtil.GetNumberFormatStr(value, self._constrainData.decimalPrecision)
  if self._wtSlider.BpEnableNumInput then
    textValue = string.format("%." .. tostring(self._constrainData.decimalPrecision) .. "f", value)
  end
  self._lastValidTextInput = self._prefix .. textValue .. self._postfix
  self:BP_SetText(self._lastValidTextInput)
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_SetSliderValue]
SystemSettingHDPlayerVol_truncated.SetSliderValue = function(self, value)
  self:BP_SetSliderValue(value)
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_SetValue]
SystemSettingHDPlayerVol_truncated.SetValue = function(self, value)
  self._lastConfirmedValue = value
  self:_SetSliderValue(value)
  self:_SetTextValue(math.abs(value))
  self:OnSetValue(self._lastConfirmedValue)
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 163-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_OnValueChanged]
SystemSettingHDPlayerVol_truncated.OnValueChanged = function(self, value)
  if WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
    self:_OnConfirmValue(value)
  else
    self._lastConfirmedValue = self._RoundValueByPrecision(value, self._constrainData.decimalPrecision)
    self:_SetTextValue(math.abs(self._lastConfirmedValue))
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 174-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_OnMouseCaptureEnd]
SystemSettingHDPlayerVol_truncated.OnMouseCaptureEnd = function(self)
  self:_SetValue(self._lastConfirmedValue)
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 179-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_OnConfirmValue]
SystemSettingHDPlayerVol_truncated.OnConfirmValue = function(self, value)
  self:_SetValue(self._RoundValueByPrecision(value, self._constrainData.decimalPrecision))
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 186-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnHideBegin]
SystemSettingHDPlayerVol_truncated.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 192-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_GetValueTextFromRawText]
SystemSettingHDPlayerVol_truncated.GetValueTextFromRawText = function(self, text)
  text = tostring(text)
  if not string.isempty(self._prefix) and (not self.BpEnableNumInput or string.starts_with(text, self._prefix)) then
    text = string.sub(text, #self._prefix + 1, -1)
  end
  if not string.isempty(self._postfix) and (not self.BpEnableNumInput or string.ends_with(text, self._postfix)) then
    text = string.sub(text, 1, -(1 + #self._postfix))
  end
  return string.trim(text)
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:CheckTextInputValidNum]
SystemSettingHDPlayerVol_truncated.CheckTextInputValidNum = function(self, text)
  return tonumber(tostring(self:_GetValueTextFromRawText(text)))
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 207-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_OnEditableTextChanged]
SystemSettingHDPlayerVol_truncated.OnEditableTextChanged = function(self, text)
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

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 227-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_OnEditableTextCommited]
SystemSettingHDPlayerVol_truncated.OnEditableTextCommited = function(self, text, commitMethod)
  local value = self:CheckTextInputValidNum(text)
  if value then
    self:_SetValue(MathUtil.Clamp(self._RoundValueByPrecision(value, self._constrainData.decimalPrecision), self._constrainData.min, self._constrainData.max))
  else
    self:_SetTextValue(self._lastConfirmedValue)
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 236-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnSetValue]
SystemSettingHDPlayerVol_truncated.OnSetValue = function(self, value)
  value = self._RoundValueByPrecision(value * 100 / _maxSlider, self._constrainData.decimalPrecision)
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    Module.GVoice:SetRoomMemberVolume(self.playerID, value)
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 243-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnGetValue]
SystemSettingHDPlayerVol_truncated.OnGetValue = function(self)
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    local value = Module.GVoice:GetRoomMemberVolume(self.playerID)
    value = self._RoundValueByPrecision(value * _maxSlider / 100, self._constrainData.decimalPrecision)
    return value
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 251-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:DisableItem]
SystemSettingHDPlayerVol_truncated.DisableItem = function(self, bDisable)
  self:SetCppValue("Disabled", bDisable)
  self:SetDisabled()
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 256-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:OnMuteMember]
SystemSettingHDPlayerVol_truncated.OnMuteMember = function(self, isMute)
  if isMute then
    self._preValue = self:OnGetValue()
  elseif self._preValue <= 0 then
    self._preValue = _playerDefaultVal
  end
  if self.playerID then
    self._wtSlider:Sound_Stop(isMute)
    self:_SetValue(isMute and 0 or self._preValue)
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 271-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_OnSoundButtonOpenAndClose]
SystemSettingHDPlayerVol_truncated.OnSoundButtonOpenAndClose = function(self)
  if self.playerID and not Module.GVoice.Field:IsMuteAll_PC() and self._wtSlider then
    self._wtSlider:BP_SwitchMuteState()
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 281-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_EnableGamepadFeature]
SystemSettingHDPlayerVol_truncated.EnableGamepadFeature = function(self)
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  if self._wtSoundButton and UGPUserInterfaceUtil.IsWidgetRealyVisible(self._wtSoundButton) and not self._SelectInputActionHandle then
    self._SelectInputActionHandle = self:AddInputActionBinding("Select_Gamepad", EInputEvent.IE_Pressed, self._OnSoundButtonOpenAndClose, self, EDisplayInputActionPriority.UI_Stack)
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 295-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:_DisableGamepadFeature]
SystemSettingHDPlayerVol_truncated.DisableGamepadFeature = function(self)
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  if self._SelectInputActionHandle then
    self:RemoveInputActionBinding(self._SelectInputActionHandle)
    self._SelectInputActionHandle = nil
  end
end

-- Original source @SystemSettingHDPlayerVolumeItem.lua, lines 305-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDPlayerVol<truncated>][string:GetPS5OnlineIdByOpenId]
SystemSettingHDPlayerVol_truncated.GetPS5OnlineIdByOpenId = function(self, openId)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      local PS5OnlineId = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(openId)
      if not string.isempty(PS5OnlineId) then
        logerror("SystemSettingHDPlayerVolumeItem:GetPS5OnlineIdByOpenId, Return the OnlineId", PS5OnlineId)
        return PS5OnlineId
      end
    end
  end
  return nil
end

return SystemSettingHDPlayerVol_truncated
