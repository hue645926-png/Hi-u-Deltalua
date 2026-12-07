-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>
-- Debug sources: @SystemSettingHDInputReversedSensitivityPanelGamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputReversedSens_truncated = {}

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:Ctor]
SystemSettingHDInputReversedSens_truncated.Ctor = function(self)
  loginfo("[george]<InputPanel> Ctor()")
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.ETopBarStyleFlag.Title)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.SystemSetting.Config.Loc.HDSetting.ReversedSensitivityGamepadTitle)
  self:_BindWidget()
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 30-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:_BindWidget]
SystemSettingHDInputReversedSens_truncated.BindWidget = function(self)
  self._wtScrollBox = self:Wnd("InputPanelScrollBox", UIWidgetBase)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtItemPanel = self:Wnd("wtItemPanel", UILightWidget)
  self._wtReverseAll = self:Wnd("_wtReverseAll", LuaUIBaseView)
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:_BindBtnEvent]
SystemSettingHDInputReversedSens_truncated.BindBtnEvent = function(self)
  self:AddLuaEvent(self._wtReverseAll.evtOnStateChanged, self._OnReverseAllStateChanged, self)
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:OnOpen]
SystemSettingHDInputReversedSens_truncated.OnOpen = function(self)
  self:_BindBtnEvent()
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 52-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:_OnReverseAllStateChanged]
SystemSettingHDInputReversedSens_truncated.OnReverseAllStateChanged = function(self, bEnable)
  if bEnable then
    local subIDs = {
      "bInfantryVerticalMMReversedGamepad",
      "bVehicleVerticalMMReversedGamepad",
      "bHelicopterVerticalMMReversedGamepad",
      "bGunnerVerticalMMReversedGamepad"
    }
    local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
    for _, id in ipairs(subIDs) do
      CommonSettingLogicHD.SetDataByIDImmediately(id, true)
      local item = curItems[id]
      if not hasdestroy(item) then
        item:ReloadSetting()
      end
    end
  end
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 73-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:OnShow]
SystemSettingHDInputReversedSens_truncated.OnShow = function(self)
  Module.CommonBar:SetBottomBarTempInputSummaryList({
    {
      actionName = "Setting_Confirm_Gamepad",
      func = nil,
      caller = nil,
      bUIOnly = true
    }
  }, false)
  self:_RegisterNavGroup()
  Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:OnHideBegin]
SystemSettingHDInputReversedSens_truncated.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 95-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:OnHide]
SystemSettingHDInputReversedSens_truncated.OnHide = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:OnClose]
SystemSettingHDInputReversedSens_truncated.OnClose = function(self)
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 113-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:_RegisterNavGroup]
SystemSettingHDInputReversedSens_truncated.RegisterNavGroup = function(self)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollBox, self, "Grid1D")
  end
  self._NavGroup:AddNavWidgetToArray(self._wtScrollBox)
  self._NavGroup:SetScrollRecipient(self._wtScrollBox)
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
end

-- Original source @SystemSettingHDInputReversedSensitivityPanelGamepad.lua, lines 123-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputReversedSens<truncated>][string:_RemoveNavGroup]
SystemSettingHDInputReversedSens_truncated.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

return SystemSettingHDInputReversedSens_truncated
