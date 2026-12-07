-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>
-- Debug sources: @DisplayInputPresetItem_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplayInputPresetItem_G_truncated = {}

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:Ctor]
DisplayInputPresetItem_G_truncated.Ctor = function(self)
  self:_BindWidget()
end

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 23-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:_BindWidget]
DisplayInputPresetItem_G_truncated.BindWidget = function(self)
  self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  self._wtKeyIconBox:SetFixInputType(EGPInputType.Gamepad)
end

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:OnShow]
DisplayInputPresetItem_G_truncated.OnShow = function(self)
  self:DisplayEmptyInput(self.GamepadKey.KeyName)
end

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 38-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:OnHide]
DisplayInputPresetItem_G_truncated.OnHide = function(self)
end

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:InitItem]
DisplayInputPresetItem_G_truncated.InitItem = function(self, displayInputPreset)
  self._displayInputPreset = displayInputPreset
  self:DisplayEmptyInput(self.GamepadKey.KeyName)
  self:DisplayText(Module.SystemSetting.Config.Loc.HDSetting.EmptyInputActionOrAxis)
end

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 53-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:IsDisplayKeyNameMatch]
DisplayInputPresetItem_G_truncated.IsDisplayKeyNameMatch = function(self, keyNameMatching)
  if (self.GamepadKey.KeyName == "Gamepad_LeftTrigger" or self.GamepadKey.KeyName == "Gamepad_LeftTriggerAxis") and (keyNameMatching == "Gamepad_LeftTrigger" or keyNameMatching == "Gamepad_LeftTriggerAxis") then
    return true
  end
  if (self.GamepadKey.KeyName == "Gamepad_RightTrigger" or self.GamepadKey.KeyName == "Gamepad_RightTriggerAxis") and (keyNameMatching == "Gamepad_RightTrigger" or keyNameMatching == "Gamepad_RightTriggerAxis") then
    return true
  end
  return self.GamepadKey.KeyName == keyNameMatching
end

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 68-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:DisplayInput]
DisplayInputPresetItem_G_truncated.DisplayInput = function(self, inputTrigger)
  local inputMappingRow = inputTrigger:GetDefaultInputMappingData()
  local gameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
  local RowDisplayName = gameplayInputManager:GetInputMappingRowDisplayName(inputMappingRow)
  self:SetType(1)
  if RowDisplayName == "" then
    RowDisplayName = Module.SystemSetting.Config.Loc.HDSetting.EmptyInputActionOrAxis
  end
  self:DisplayText(RowDisplayName)
  if self._wtKeyIconBox then
    if self.GamepadKey.KeyName == "Gamepad_LeftX" or self.GamepadKey.KeyName == "Gamepad_LeftY" then
      self._wtKeyIconBox:InitByKeyNames({
        self.GamepadKey.KeyName
      }, -1, 0)
    elseif self.GamepadKey.KeyName == "Gamepad_RightX" or self.GamepadKey.KeyName == "Gamepad_RightY" then
      self._wtKeyIconBox:InitByKeyNames({
        self.GamepadKey.KeyName
      }, -1, 0)
    else
      self._wtKeyIconBox:InitByInputTrigger_Gamepad(inputTrigger, true, 0, false)
    end
  end
end

-- Original source @DisplayInputPresetItem_Gamepad.lua, lines 92-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPresetItem_G<truncated>][string:DisplayInputByMappingRow]
DisplayInputPresetItem_G_truncated.DisplayInputByMappingRow = function(self, row, bDiff)
  local inputMappingRow = row
  local gameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
  local RowDisplayName = gameplayInputManager:GetInputMappingRowDisplayName(inputMappingRow)
  if RowDisplayName == "" then
    RowDisplayName = Module.SystemSetting.Config.Loc.HDSetting.EmptyInputActionOrAxis
  end
  if bDiff then
    self:SetType(5)
  else
    self:SetType(1)
  end
  self:DisplayText(RowDisplayName)
  if self._wtKeyIconBox then
    if self.GamepadKey.KeyName == "Gamepad_LeftX" or self.GamepadKey.KeyName == "Gamepad_LeftY" then
      self._wtKeyIconBox:InitByKeyNames({
        self.GamepadKey.KeyName
      }, -1, 0)
    elseif self.GamepadKey.KeyName == "Gamepad_RightX" or self.GamepadKey.KeyName == "Gamepad_RightY" then
      self._wtKeyIconBox:InitByKeyNames({
        self.GamepadKey.KeyName
      }, -1, 0)
    else
      local key1 = row.Key1
      local key2 = row.Key2
      local keyNames
      if key2.KeyName == "None" then
        keyNames = {
          key1.KeyName
        }
      else
        keyNames = {
          key1.KeyName,
          key2.KeyName
        }
      end
      self._wtKeyIconBox:InitByKeyNames(keyNames, 0)
    end
  end
end

return DisplayInputPresetItem_G_truncated
