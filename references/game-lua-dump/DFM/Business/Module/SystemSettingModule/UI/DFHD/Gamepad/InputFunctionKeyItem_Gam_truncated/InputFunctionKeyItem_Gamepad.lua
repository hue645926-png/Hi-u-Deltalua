-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>
-- Debug sources: @InputFunctionKeyItem_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputFunctionKeyItem_Gam_truncated = {}

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:Ctor]
InputFunctionKeyItem_Gam_truncated.Ctor = function(self)
  self:_BindWidget()
end

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:OnShow]
InputFunctionKeyItem_Gam_truncated.OnShow = function(self)
  self._wtHoverPanel:Collapsed()
end

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 26-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:_BindWidget]
InputFunctionKeyItem_Gam_truncated.BindWidget = function(self)
  self._wtFunctionNameText = self:Wnd("_wtFunctionNameText", UITextBlock)
  self._wtKeyButton = self:Wnd("_wtKeyButton", InputKeyButton_Gamepad)
  self._wtHoverPanel = self:Wnd("_wtHoverPanel", UIWidgetBase)
end

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:InitFunctionKeyItem]
InputFunctionKeyItem_Gam_truncated.InitFunctionKeyItem = function(self, inputTrigger, inputPanel, group)
  self._inputTrigger = inputTrigger
  self.inputPanel = inputPanel
  self.group = group
  self:UpdateFunctionKeyItem()
end

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 39-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:UpdateFunctionKeyItem]
InputFunctionKeyItem_Gam_truncated.UpdateFunctionKeyItem = function(self)
  if not self._inputTrigger then
    return
  end
  local GameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
  local inputMappingRow = self._inputTrigger:GetDefaultInputMappingData()
  local RowDisplayName = GameplayInputManager:GetInputMappingRowDisplayName(inputMappingRow)
  self._wtFunctionNameText:SetText(RowDisplayName)
  self._wtKeyButton:InitKeyBtn(self._inputTrigger, self)
  self:SetEnableForKeyRebinding(true)
end

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:_OnClickKeyButton]
InputFunctionKeyItem_Gam_truncated.OnClickKeyButton = function(self, keyBtn)
  return self.inputPanel:_OnClickAnyKeyButton(self, keyBtn)
end

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:_OnHoverKeyButton]
InputFunctionKeyItem_Gam_truncated.OnHoverKeyButton = function(self, keyBtn)
  self.inputPanel:_OnHoverAnyKeyButton(self, keyBtn)
end

-- Original source @InputFunctionKeyItem_Gamepad.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.InputFunctionKeyItem_Gam<truncated>][string:_OnUnhoverKeyButton]
InputFunctionKeyItem_Gam_truncated.OnUnhoverKeyButton = function(self, keyBtn)
  self.inputPanel:_OnUnhoverAnyKeyButton(self, keyBtn)
end

return InputFunctionKeyItem_Gam_truncated
