-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>
-- Debug sources: @SystemSettingHDInputMoreSensitivityPanelGamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputMoreSensitiv_truncated = {}

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:Ctor]
SystemSettingHDInputMoreSensitiv_truncated.Ctor = function(self)
  loginfo("[george]<InputPanel> Ctor()")
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.ETopBarStyleFlag.Title)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.SystemSetting.Config.Loc.HDSetting.MoreSensitivityGamepadTitle)
  self:_BindWidget()
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 30-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_BindWidget]
SystemSettingHDInputMoreSensitiv_truncated.BindWidget = function(self)
  self._wtScrollBox = self:Wnd("InputPanelScrollBox", UIWidgetBase)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtItemPanel = self:Wnd("wtItemPanel", UILightWidget)
  self._wtMDVList = self:Wnd("_wtMDVList", UILightWidget)
  self._wtADSList = self:Wnd("_wtADSList", UILightWidget)
  self._wtMDV = self:Wnd("_wtMDV", LuaUIBaseView)
  self._MDVSettings = {
    [GamepadSensitivityMode.ENormalWeapon] = {
      self._wtMDVList,
      self._wtADSList,
      self._wtMDV
    }
  }
  self._wtADSCustomCheck = self:Wnd("_wtADSCustomCheck", LuaUIBaseView)
  local _wtBaseSensitivity = self:Wnd("WBP_SetUpComponent_SplitBtn", LuaUIBaseView)
  if _wtBaseSensitivity then
    _wtBaseSensitivity:Collapsed()
  end
  local _wtADSBaseSensitivity = self:Wnd("WBP_SetUpComponent_SplitBtn_1", LuaUIBaseView)
  if _wtBaseSensitivity then
    _wtADSBaseSensitivity:Collapsed()
  end
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 66-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_BindBtnEvent]
SystemSettingHDInputMoreSensitiv_truncated.BindBtnEvent = function(self)
  self._wtADSCustomCheck:Event("OnStageChanged", self._OnADSCustomCheckStageChanged, self)
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 72-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:OnOpen]
SystemSettingHDInputMoreSensitiv_truncated.OnOpen = function(self)
  self:_BindBtnEvent()
  self:GenerateDynamicSettings()
  local zoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(0)
  local bUsingForGamepad = true
  for mode, lists in pairs(self._MDVSettings) do
    for j, item in ipairs(lists[1]:GetAllChildren()) do
      if mode == GamepadSensitivityMode.ENormalWeapon then
        item:Init(mode, j, zoomData[j], bUsingForGamepad)
      end
    end
  end
  for mode, lists in pairs(self._MDVSettings) do
    for j, item in ipairs(lists[2]:GetAllChildren()) do
      if mode == GamepadSensitivityMode.ENormalWeapon then
        item:Init(mode, j, zoomData[j], bUsingForGamepad)
      end
    end
  end
  self:_RefreshADSList()
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 100-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_RefreshADSList]
SystemSettingHDInputMoreSensitiv_truncated.RefreshADSList = function(self, group, bEnableCustom)
  if not group then
    self:_RefreshADSList(GamepadSensitivityMode.ENormalWeapon, CommonSettingLogicHD.GetDataByID("bEnableScopeCustom"))
    return
  end
  if bEnableCustom then
    self._MDVSettings[group][1]:SelfHitTestInvisible()
    self._MDVSettings[group][2]:Collapsed()
    self._MDVSettings[group][3]:Collapsed()
  else
    self._MDVSettings[group][1]:Collapsed()
    self._MDVSettings[group][2]:Collapsed()
    self._MDVSettings[group][3]:Collapsed()
  end
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 121-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:GenerateDynamicSettings]
SystemSettingHDInputMoreSensitiv_truncated.GenerateDynamicSettings = function(self)
  for mode, list in pairs(self._MDVSettings) do
    Facade.UIManager:RemoveSubUIByParent(self, list[2])
    Facade.UIManager:RemoveSubUIByParent(self, list[1])
    local zoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(0)
    if mode == GamepadSensitivityMode.ENormalWeapon then
      for i, tmpData in ipairs(zoomData) do
        local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDADSItem, list[1])
      end
    end
  end
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 134-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:OnShow]
SystemSettingHDInputMoreSensitiv_truncated.OnShow = function(self)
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

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 151-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:OnShowBegin]
SystemSettingHDInputMoreSensitiv_truncated.OnShowBegin = function(self)
  self:_OnADSCustomCheckStageChanged(CommonSettingLogicHD.GetDataByID("bEnableScopeCustom"))
  self:RefreshVisibilitySensitivityFromPreset(CommonSettingLogicHD.GetDataByID("GamepadSensitivityPresetMode"))
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:OnHideBegin]
SystemSettingHDInputMoreSensitiv_truncated.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 160-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:OnHide]
SystemSettingHDInputMoreSensitiv_truncated.OnHide = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 173-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:OnClose]
SystemSettingHDInputMoreSensitiv_truncated.OnClose = function(self)
  for _, list in pairs(self._MDVSettings) do
    Facade.UIManager:ClearSubUIByParent(self, list[2])
    Facade.UIManager:ClearSubUIByParent(self, list[1])
  end
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_OnSensitivityExpandableStateChanged]
SystemSettingHDInputMoreSensitiv_truncated.OnSensitivityExpandableStateChanged = function(self, bExpanded)
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 185-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_RegisterNavGroup]
SystemSettingHDInputMoreSensitiv_truncated.RegisterNavGroup = function(self)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollBox, self, "Grid1D")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtScrollBox)
    self._NavGroup:SetScrollRecipient(self._wtScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 197-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_RemoveNavGroup]
SystemSettingHDInputMoreSensitiv_truncated.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 204-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:LoadSensitivityFromPreset]
SystemSettingHDInputMoreSensitiv_truncated.LoadSensitivityFromPreset = function(self, presetType)
  local bUsePreset = presetType ~= EGamepadSensitivityPresetType.Custom
  local datatable = InputSettingLogicHD.GetPresetDatatable_Gamepad()
  if not datatable then
    return
  end
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  for id, item in pairs(curItems) do
    local row = datatable[id]
    if row and not hasdestroy(item) then
      if bUsePreset then
        local value = row.PresetValuesV1[presetType + 1]
        CommonSettingLogicHD.SetDataByID(id, value)
        item:ReloadSetting()
      end
      if bUsePreset then
        item:Collapsed()
      else
        item:SelfHitTestInvisible()
      end
    end
  end
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 232-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:RefreshVisibilitySensitivityFromPreset]
SystemSettingHDInputMoreSensitiv_truncated.RefreshVisibilitySensitivityFromPreset = function(self, presetType)
  local bUsePreset = presetType ~= EGamepadSensitivityPresetType.Custom
  local datatable = InputSettingLogicHD.GetPresetDatatable_Gamepad()
  if not datatable then
    return
  end
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  for id, item in pairs(curItems) do
    local row = datatable[id]
    if row and not hasdestroy(item) then
      if bUsePreset then
        item:Collapsed()
      else
        item:SelfHitTestInvisible()
      end
    end
  end
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 253-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_OnSensitivityModePresetChanged]
SystemSettingHDInputMoreSensitiv_truncated.OnSensitivityModePresetChanged = function(self, presetType)
  self:LoadSensitivityFromPreset(presetType)
end

-- Original source @SystemSettingHDInputMoreSensitivityPanelGamepad.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputMoreSensitiv<truncated>][string:_OnADSCustomCheckStageChanged]
SystemSettingHDInputMoreSensitiv_truncated.OnADSCustomCheckStageChanged = function(self, bEnabled)
  self:_RefreshADSList(GamepadSensitivityMode.ENormalWeapon, bEnabled)
end

return SystemSettingHDInputMoreSensitiv_truncated
