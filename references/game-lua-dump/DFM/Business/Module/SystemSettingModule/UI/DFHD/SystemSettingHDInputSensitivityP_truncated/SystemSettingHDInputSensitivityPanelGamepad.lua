-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>
-- Debug sources: @SystemSettingHDInputSensitivityPanelGamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputSensitivityP_truncated = {}

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:Ctor]
SystemSettingHDInputSensitivityP_truncated.Ctor = function(self)
  loginfo("[george]<InputPanel> Ctor()")
  self:_BindWidget()
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 28-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:_BindWidget]
SystemSettingHDInputSensitivityP_truncated.BindWidget = function(self)
  self._wtScrollBox = self:Wnd("InputPanelScrollBox", UIWidgetBase)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtItemPanel = self:Wnd("wtItemPanel", UILightWidget)
  self._wtCheckAdaptiveTrigger = self:Wnd("WBP_Check_AdaptiveTrigger", LuaUIBaseView)
  if IsXboxSeries() then
    self._wtCheckAdaptiveTrigger:Collapsed()
  else
    self._wtCheckAdaptiveTrigger:Visible()
  end
  self._wtSensitivityPresetMode = self:Wnd("_wtSensitivityPresetMode", LuaUIBaseView)
  local listToRespondOnDragging = {
    "_wtGamepadLeftThumbDeadZone",
    "_wtGamepadLeftThumbMaximumThreshold",
    "_wtGamepadRightThumbDeadZone",
    "_wtGamepadRightThumbMaximumThreshold",
    "_wtGamepadTriggerThresholdLeft",
    "_wtGamepadTriggerThresholdRight"
  }
  for _, wtName in ipairs(listToRespondOnDragging) do
    local widget = self:Wnd(wtName, LuaUIBaseView)
    if widget then
      widget:SetRespondOnDragging(true)
    end
  end
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:_BindBtnEvent]
SystemSettingHDInputSensitivityP_truncated.BindBtnEvent = function(self)
  self:AddLuaEvent(self._wtSensitivityPresetMode.evtOnOptionChanged, self._OnSensitivityModePresetChanged, self)
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 71-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:OnOpen]
SystemSettingHDInputSensitivityP_truncated.OnOpen = function(self)
  self:_BindBtnEvent()
  self:LoadSensitivityFromPreset(CommonSettingLogicHD.GetDataByID("GamepadSensitivityPresetMode"))
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 77-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:OnShow]
SystemSettingHDInputSensitivityP_truncated.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  if not IsConsole() then
    local list = {
      {
        actionName = "Setting_Confirm_Gamepad",
        func = nil,
        caller = nil,
        bUIOnly = true
      },
      {
        actionName = "ResetInput",
        func = self._OnClickResetBtn,
        caller = self
      }
    }
    local globalList = Module.SystemSetting.Field:GetGlobalSummaryList()
    for _, v in ipairs(globalList) do
      table.insert(list, v)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
  end
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.InputSetting_Gamepad then
    if IsConsole() then
      Module.CommonBar:SetBottomBarTempInputSummaryList({
        {
          actionName = "Setting_Confirm_Gamepad",
          func = nil,
          caller = nil,
          bUIOnly = true
        },
        {
          actionName = "ResetInput",
          func = self._OnClickResetBtn,
          caller = self
        }
      }, false)
    end
    self:_RegisterNavGroup()
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
    CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
  end
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:OnHideBegin]
SystemSettingHDInputSensitivityP_truncated.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 123-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:OnHide]
SystemSettingHDInputSensitivityP_truncated.OnHide = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 136-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:OnClose]
SystemSettingHDInputSensitivityP_truncated.OnClose = function(self)
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:_OnSensitivityExpandableStateChanged]
SystemSettingHDInputSensitivityP_truncated.OnSensitivityExpandableStateChanged = function(self, bExpanded)
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 143-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:_OnClickResetBtn]
SystemSettingHDInputSensitivityP_truncated.OnClickResetBtn = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
    
    local collapsedSettings = {
      "GamepadSensitivityCurveType",
      "GamepadSensitivityPresetMode",
      "GamepadSensitivity",
      "HorizontalGamepadSensitivity",
      "VerticalGamepadSensitivity",
      "ExtraSensitivityDataHDHorizontalValue",
      "ExtraSensitivityDataHDVerticalValue",
      "ExtraSensitivityDataHDStartTime",
      "ExtraSensitivityDataHDDelayTime",
      "ADS_Sensitivity_Ratio_Gamepad",
      "AimHorizontalGamepadSensitivity",
      "AimVerticalGamepadSensitivity",
      "ADSExtraSensitivityDataHDHorizontalValue",
      "ADSExtraSensitivityDataHDVerticalValue",
      "ADSExtraSensitivityDataHDStartTime",
      "ADSExtraSensitivityDataHDDelayTime",
      "GamepadMDVSwitchingMode",
      "bSceneFOVCalcOpenCameraFOV",
      "GamepadSensitivityMode",
      "bEnableScopeCustom",
      "GamepadMDV",
      "DriverWeaponHorizontalSensitivityFPP_Gamepad",
      "DriverWeaponHorizontalSensitivityTPP_Gamepad",
      "DriverWeaponVerticalSensitivityTPP_Gamepad",
      "BaseADSSensitivity_Driver_Gamepad",
      "SensitivityMode_Driver_Gamepad",
      "bEnableDriverADSCustomGamepad",
      "MDV_Driver_Gamepad",
      "HelicopterSensitivityTPPYawGamepad",
      "HelicopterSensitivityTPPRollGamepad",
      "HelicopterSensitivityTPPPitchGamepad",
      "HelicopterSensitivityFPPYawGamepad",
      "HelicopterSensitivityFPPRollGamepad",
      "HelicopterSensitivityFPPPitchGamepad",
      "BaseADSSensitivity_HelicopterDriver_Gamepad",
      "SensitivityMode_HelicopterDriver_Gamepad",
      "bEnableHelicopterDriverADSCustomGamepad",
      "MDV_HelicopterDriver_Gamepad",
      "JetSensitivityTPPRollGamepad",
      "JetSensitivityTPPYawGamepad",
      "JetSensitivityTPPPitchGamepad",
      "JetSensitivityFPPRollGamepad",
      "JetSensitivityFPPYawGamepad",
      "JetSensitivityFPPPitchGamepad",
      "bEnableJetADSCustomGamepad",
      "MDV_HelicopterDriver_Gamepad",
      "PassengerWeaponHorizontalSensitivityFPP_Gamepad",
      "PassengerWeaponVerticalSensitivityFPP_Gamepad",
      "PassengerWeaponHorizontalSensitivityTPP_Gamepad",
      "PassengerWeaponVerticalSensitivityTPP_Gamepad",
      "PassengerWeaponSensitivityTPP_Gamepad",
      "BaseADSSensitivity_Passenger_Gamepad",
      "SensitivityMode_Passenger_Gamepad",
      "bEnablePassengerADSCustomGamepad",
      "MDV_Passenger_Gamepad",
      "bAllVerticalMMReversedGamepad",
      "bInfantryVerticalMMReversedGamepad",
      "bVehicleVerticalMMReversedGamepad",
      "bHelicopterVerticalMMReversedGamepad",
      "bGunnerVerticalMMReversedGamepad"
    }
    SettingLogicHD.ResetSettings(collapsedSettings)
    InputSettingLogicHD.ResetAllADSSensitivity(true)
  end

  local contentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetGamepadInputSensitivityTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(contentTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 234-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:_RegisterNavGroup]
SystemSettingHDInputSensitivityP_truncated.RegisterNavGroup = function(self)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollBox, self, "Grid1D")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtScrollBox)
    self._NavGroup:SetScrollRecipient(self._wtScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 246-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:_RemoveNavGroup]
SystemSettingHDInputSensitivityP_truncated.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 253-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:LoadSensitivityFromPreset]
SystemSettingHDInputSensitivityP_truncated.LoadSensitivityFromPreset = function(self, presetType)
  local bUsePreset = presetType ~= EGamepadSensitivityPresetType.Custom
  local datatable = InputSettingLogicHD.GetPresetDatatable_Gamepad()
  if not datatable then
    return
  end
  if bUsePreset then
    for id, row in pairs(datatable) do
      local value = row.PresetValuesV1[presetType + 1]
      if CommonSettingLogicHD.IsValidID(id) then
        CommonSettingLogicHD.SetDataByID(id, value)
      end
    end
  end
end

-- Original source @SystemSettingHDInputSensitivityPanelGamepad.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputSensitivityP<truncated>][string:_OnSensitivityModePresetChanged]
SystemSettingHDInputSensitivityP_truncated.OnSensitivityModePresetChanged = function(self, presetType)
  self:LoadSensitivityFromPreset(presetType)
end

return SystemSettingHDInputSensitivityP_truncated
