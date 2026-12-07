-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>
-- Debug sources: @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputVehicleSensi_truncated = {}

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:Ctor]
SystemSettingHDInputVehicleSensi_truncated.Ctor = function(self)
  loginfo("[george]<InputPanel> Ctor()")
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.ETopBarStyleFlag.Title)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.SystemSetting.Config.Loc.HDSetting.VehicleSensitivityGamepadTitle)
  self:_BindWidget()
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 30-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_BindWidget]
SystemSettingHDInputVehicleSensi_truncated.BindWidget = function(self)
  self._wtScrollBox = self:Wnd("InputPanelScrollBox", UIWidgetBase)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtItemPanel = self._wtScrollBox
  self._wtMDVList_1 = self:Wnd("_wtMDVList_1", UILightWidget)
  self._wtADSList_1 = self:Wnd("_wtADSList_1", UILightWidget)
  self._wtMDVList_2 = self:Wnd("_wtMDVList_2", UILightWidget)
  self._wtADSList_2 = self:Wnd("_wtADSList_2", UILightWidget)
  self._wtMDVList_3 = self:Wnd("_wtMDVList_3", UILightWidget)
  self._wtADSList_3 = self:Wnd("_wtADSList_3", UILightWidget)
  self._wtMDVList_4 = self:Wnd("_wtMDVList_4", UILightWidget)
  self._wtADSList_4 = self:Wnd("_wtADSList_4", UILightWidget)
  self._wtMDV_1 = self:Wnd("_wtMDV_1", LuaUIBaseView)
  self._wtMDV_2 = self:Wnd("_wtMDV_2", LuaUIBaseView)
  self._wtMDV_3 = self:Wnd("_wtMDV_3", LuaUIBaseView)
  self._wtMDV_4 = self:Wnd("_wtMDV_4", LuaUIBaseView)
  self._MDVSettings = {
    [GamepadSensitivityMode.EVehicleDriveWeapon] = {
      self._wtMDVList_1,
      self._wtADSList_1,
      self._wtMDV_1
    },
    [GamepadSensitivityMode.EHelicopterDriveWeapon] = {
      self._wtMDVList_2,
      self._wtADSList_2,
      self._wtMDV_2
    },
    [GamepadSensitivityMode.EVehicleWeapon] = {
      self._wtMDVList_3,
      self._wtADSList_3,
      self._wtMDV_3
    },
    [GamepadSensitivityMode.EJet] = {
      self._wtMDVList_4,
      self._wtADSList_4,
      self._wtMDV_4
    }
  }
  self._wtADSCustomCheck2 = self:Wnd("_wtADSCustomCheck_1", LuaUIBaseView)
  self._wtADSCustomCheck3 = self:Wnd("_wtADSCustomCheck_2", LuaUIBaseView)
  self._wtADSCustomCheck4 = self:Wnd("_wtADSCustomCheck_3", LuaUIBaseView)
  self._wtADSCustomCheck5 = self:Wnd("_wtADSCustomCheck_4", LuaUIBaseView)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 72-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_BindBtnEvent]
SystemSettingHDInputVehicleSensi_truncated.BindBtnEvent = function(self)
  self._wtADSCustomCheck2:Event("OnStageChanged", self._OnADSCustomCheckStageChanged2, self)
  self._wtADSCustomCheck3:Event("OnStageChanged", self._OnADSCustomCheckStageChanged3, self)
  self._wtADSCustomCheck4:Event("OnStageChanged", self._OnADSCustomCheckStageChanged4, self)
  self._wtADSCustomCheck5:Event("OnStageChanged", self._OnADSCustomCheckStageChanged5, self)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 79-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:OnOpen]
SystemSettingHDInputVehicleSensi_truncated.OnOpen = function(self)
  self:_BindBtnEvent()
  self:GenerateDynamicSettings()
  local vehicleZoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(1)
  local vehicleZoomData2 = InputSettingLogicHD.GetSortedZoomData_Gamepad(2)
  local vehicleZoomData3 = InputSettingLogicHD.GetSortedZoomData_Gamepad(3)
  local vehicleZoomData4 = InputSettingLogicHD.GetSortedZoomData_Gamepad(4)
  local bUsingForGamepad = true
  for mode, lists in pairs(self._MDVSettings) do
    for j, item in ipairs(lists[1]:GetAllChildren()) do
      if mode == GamepadSensitivityMode.EVehicleDriveWeapon then
        item:Init(mode, j, vehicleZoomData[j], bUsingForGamepad)
      elseif mode == GamepadSensitivityMode.EHelicopterDriveWeapon then
        item:Init(mode, j, vehicleZoomData2[j], bUsingForGamepad)
      elseif mode == GamepadSensitivityMode.EVehicleWeapon then
        item:Init(mode, j, vehicleZoomData3[j], bUsingForGamepad)
      elseif mode == GamepadSensitivityMode.EJet then
        item:Init(mode, j, vehicleZoomData4[j], bUsingForGamepad)
      end
    end
  end
  for mode, lists in pairs(self._MDVSettings) do
    for j, item in ipairs(lists[2]:GetAllChildren()) do
      if mode == GamepadSensitivityMode.EVehicleDriveWeapon then
        item:Init(mode, j, vehicleZoomData[j], bUsingForGamepad)
      elseif mode == GamepadSensitivityMode.EHelicopterDriveWeapon then
        item:Init(mode, j, vehicleZoomData2[j], bUsingForGamepad)
      elseif mode == GamepadSensitivityMode.EVehicleWeapon then
        item:Init(mode, j, vehicleZoomData3[j], bUsingForGamepad)
      elseif mode == GamepadSensitivityMode.EJet then
        item:Init(mode, j, vehicleZoomData4[j], bUsingForGamepad)
      end
    end
  end
  self:_RefreshADSList()
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 121-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_RefreshADSList]
SystemSettingHDInputVehicleSensi_truncated.RefreshADSList = function(self, group, bEnableCustom)
  if not group then
    self:_RefreshADSList(GamepadSensitivityMode.EVehicleDriveWeapon, CommonSettingLogicHD.GetDataByID("bEnableDriverADSCustomGamepad"))
    self:_RefreshADSList(GamepadSensitivityMode.EHelicopterDriveWeapon, CommonSettingLogicHD.GetDataByID("bEnableHelicopterDriverADSCustomGamepad"))
    self:_RefreshADSList(GamepadSensitivityMode.EVehicleWeapon, CommonSettingLogicHD.GetDataByID("bEnablePassengerADSCustomGamepad"))
    self:_RefreshADSList(GamepadSensitivityMode.EJet, CommonSettingLogicHD.GetDataByID("bEnableJetADSCustomGamepad"))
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

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 142-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:GenerateDynamicSettings]
SystemSettingHDInputVehicleSensi_truncated.GenerateDynamicSettings = function(self)
  for mode, list in pairs(self._MDVSettings) do
    Facade.UIManager:RemoveSubUIByParent(self, list[2])
    Facade.UIManager:RemoveSubUIByParent(self, list[1])
    local vehicleZoomData = InputSettingLogicHD.GetSortedZoomData_Gamepad(1)
    local vehicleZoomData2 = InputSettingLogicHD.GetSortedZoomData_Gamepad(2)
    local vehicleZoomData3 = InputSettingLogicHD.GetSortedZoomData_Gamepad(3)
    local vehicleZoomData4 = InputSettingLogicHD.GetSortedZoomData_Gamepad(4)
    if mode == GamepadSensitivityMode.EVehicleDriveWeapon then
      for i, tmpData in ipairs(vehicleZoomData) do
        local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDADSItem, list[1])
      end
    elseif mode == GamepadSensitivityMode.EHelicopterDriveWeapon then
      for i, tmpData in ipairs(vehicleZoomData2) do
        local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDADSItem, list[1])
      end
    elseif mode == GamepadSensitivityMode.EVehicleWeapon then
      for i, tmpData in ipairs(vehicleZoomData3) do
        local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDADSItem, list[1])
      end
    elseif mode == GamepadSensitivityMode.EJet then
      for i, tmpData in ipairs(vehicleZoomData4) do
        local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDADSItem, list[1])
      end
    end
  end
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 170-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:OnShow]
SystemSettingHDInputVehicleSensi_truncated.OnShow = function(self)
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

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 186-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:OnShowBegin]
SystemSettingHDInputVehicleSensi_truncated.OnShowBegin = function(self)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:OnHideBegin]
SystemSettingHDInputVehicleSensi_truncated.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 193-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:OnHide]
SystemSettingHDInputVehicleSensi_truncated.OnHide = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 206-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:OnClose]
SystemSettingHDInputVehicleSensi_truncated.OnClose = function(self)
  for _, list in pairs(self._MDVSettings) do
    Facade.UIManager:ClearSubUIByParent(self, list[2])
    Facade.UIManager:ClearSubUIByParent(self, list[1])
  end
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_OnSensitivityExpandableStateChanged]
SystemSettingHDInputVehicleSensi_truncated.OnSensitivityExpandableStateChanged = function(self, bExpanded)
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 218-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_RegisterNavGroup]
SystemSettingHDInputVehicleSensi_truncated.RegisterNavGroup = function(self)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollBox, self, "Grid1D")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtScrollBox)
    self._NavGroup:SetScrollRecipient(self._wtScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 230-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_RemoveNavGroup]
SystemSettingHDInputVehicleSensi_truncated.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_OnADSCustomCheckStageChanged2]
SystemSettingHDInputVehicleSensi_truncated.OnADSCustomCheckStageChanged2 = function(self, bEnabled)
  self:_RefreshADSList(GamepadSensitivityMode.EVehicleDriveWeapon, bEnabled)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 241-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_OnADSCustomCheckStageChanged3]
SystemSettingHDInputVehicleSensi_truncated.OnADSCustomCheckStageChanged3 = function(self, bEnabled)
  self:_RefreshADSList(GamepadSensitivityMode.EHelicopterDriveWeapon, bEnabled)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_OnADSCustomCheckStageChanged4]
SystemSettingHDInputVehicleSensi_truncated.OnADSCustomCheckStageChanged4 = function(self, bEnabled)
  self:_RefreshADSList(GamepadSensitivityMode.EVehicleWeapon, bEnabled)
end

-- Original source @SystemSettingHDInputVehicleSensitivityPanelGamepad.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputVehicleSensi<truncated>][string:_OnADSCustomCheckStageChanged5]
SystemSettingHDInputVehicleSensi_truncated.OnADSCustomCheckStageChanged5 = function(self, bEnabled)
  self:_RefreshADSList(GamepadSensitivityMode.EJet, bEnabled)
end

return SystemSettingHDInputVehicleSensi_truncated
