-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>
-- Debug sources: @SystemSettingHDInputGyroscopePanel_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputGyro_truncated = {}

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:_BindWidget]
SystemSettingHDInputGyro_truncated.BindWidget = function(self)
  self._wtDescRootPanel = self:Wnd("_wtDescRootPanel", UILightWidget)
end

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:OnOpen]
SystemSettingHDInputGyro_truncated.OnOpen = function(self)
  self:_BindWidget()
end

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 25-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:OnShow]
SystemSettingHDInputGyro_truncated.OnShow = function(self)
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

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:OnShowBegin]
SystemSettingHDInputGyro_truncated.OnShowBegin = function(self)
end

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:OnHide]
SystemSettingHDInputGyro_truncated.OnHide = function(self)
  self:_RemoveNavGroup()
end

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 58-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:_RegisterNavGroup]
SystemSettingHDInputGyro_truncated.RegisterNavGroup = function(self)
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

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 77-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:_RemoveNavGroup]
SystemSettingHDInputGyro_truncated.RemoveNavGroup = function(self)
  WidgetUtil.RemoveNavigationGroup(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDInputGyroscopePanel_Gamepad.lua, lines 86-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputGyro<truncated>][string:_OnClickResetBtn]
SystemSettingHDInputGyro_truncated.OnClickResetBtn = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
  end

  local contentTxt = NSLOCTEXT("SystemSettingModule", "Lua_SystemSetting_HDSetting_ResetGyroscopeSetting", "确认重置所有<customstyle color=\"Color_Highlight01\">陀螺仪设置</>吗？")
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(contentTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

return SystemSettingHDInputGyro_truncated
