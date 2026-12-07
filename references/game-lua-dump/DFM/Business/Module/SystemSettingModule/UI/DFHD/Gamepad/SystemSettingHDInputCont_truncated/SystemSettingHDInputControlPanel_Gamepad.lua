-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>
-- Debug sources: @SystemSettingHDInputControlPanel_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputCont_truncated = {}

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:Ctor]
SystemSettingHDInputCont_truncated.Ctor = function(self)
  self:_BindEvent()
  self.InputPresetRows = {}
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 29-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:_BindWidget]
SystemSettingHDInputCont_truncated.BindWidget = function(self)
  self._wtDescRootPanel = self:Wnd("_wtDescRootPanel", UILightWidget)
  self._wtDropDownItemForAimMode = self:Wnd("_wtDropDownItemForAimMode", UIWidgetBase)
  self._wtDropDownItemForSideAimControl = self:Wnd("_wtDropDownItemForSideAimControl", UIWidgetBase)
  self._wTInteractionTriggeringMethod = self:Wnd("_wTInteractionTriggeringMethod", UIWidgetBase)
  self._wtLBRBtoRBRTCheck = self:Wnd("_wtLBRBtoRBRTCheck", UILightWidget)
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:_BindEvent]
SystemSettingHDInputCont_truncated.BindEvent = function(self)
  self:AddLuaEvent(self._wtDropDownItemForAimMode.evtOnOptionChanged, self._OnAimModeChanged, self)
  self:AddLuaEvent(self._wtDropDownItemForSideAimControl.evtOnOptionChanged, self._OnSideAimControlModeChanged, self)
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:OnOpen]
SystemSettingHDInputCont_truncated.OnOpen = function(self)
  self:_BindWidget()
  self.GameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 51-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:OnShow]
SystemSettingHDInputCont_truncated.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.InputSetting_Gamepad then
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
    if IsConsole() then
      self:_RegisterNavGroup()
    end
  end
  if not IsConsole() then
    self:_RegisterNavGroup()
  end
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:OnShowBegin]
SystemSettingHDInputCont_truncated.OnShowBegin = function(self)
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:OnHide]
SystemSettingHDInputCont_truncated.OnHide = function(self)
  self:_RemoveNavGroup()
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:_OnAimModeChanged]
SystemSettingHDInputCont_truncated.OnAimModeChanged = function(self, index)
  local GamePadSideAimingControlMode = CommonSettingLogicHD.GetDataByID("SideAimType_Gamepad")
  if 0 < GamePadSideAimingControlMode then
    CommonSettingLogicHD.SetDataByID("SideAimType_Gamepad", index + 1)
    self._wtDropDownItemForSideAimControl:ReloadSetting()
  end
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 93-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:_OnSideAimControlModeChanged]
SystemSettingHDInputCont_truncated.OnSideAimControlModeChanged = function(self, index)
  if 0 < index then
    CommonSettingLogicHD.SetDataByID("ToggleAiming_ActionLogic_Gamepad", index - 1)
    self._wtDropDownItemForAimMode:ReloadSetting()
  end
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 101-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:_RegisterNavGroup]
SystemSettingHDInputCont_truncated.RegisterNavGroup = function(self)
  local _wtScrollBox = self:Wnd("_wtScrollBoxForPanel", LuaUIBaseView)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(_wtScrollBox, self, "Hittest")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(_wtScrollBox)
    self._NavGroup:SetScrollRecipient(_wtScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
  local list = {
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

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 121-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:_RemoveNavGroup]
SystemSettingHDInputCont_truncated.RemoveNavGroup = function(self)
  WidgetUtil.RemoveNavigationGroup(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDInputControlPanel_Gamepad.lua, lines 130-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputCont<truncated>][string:_OnClickResetBtn]
SystemSettingHDInputCont_truncated.OnClickResetBtn = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
  end

  local contentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetControlSettingTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(contentTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

return SystemSettingHDInputCont_truncated
