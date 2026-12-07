-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleBasePanel
-- Debug sources: @SystemSettingVehicleBasePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingVehicleBasePanel = {}

-- Original source @SystemSettingVehicleBasePanel.lua, lines 10-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleBasePanel][string:Ctor]
SystemSettingVehicleBasePanel.Ctor = function(self)
  self._wtScrollBox = self:Wnd("ScrollBox_206", UIWidgetBase)
  self._wtRootPanel = self:Wnd("wtRootPanel", UIWidgetBase)
  self._wtGroupTab = self:Wnd("wtGroupBox", UIWidgetBase)
  self._wtGroupTab:Event("OnTabIndexChanged", self._GroupClick, self)
  self._uiNavIDList = {
    UIName2ID.SystemSettingVehicleControl,
    UIName2ID.SystemSettingVehicleSensitivity,
    UIName2ID.SystemSettingVehicleGyroSensitivity
  }
  Facade.UIManager:RegSwitchSubUI(self, self._uiNavIDList)
  local uiIns = Facade.UIManager:SwitchSubUIByIndex(self, 1, self._wtRootPanel)
  local widget = getfromweak(uiIns)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
  if canvasSlot then
    canvasSlot:SetAutoSize(true)
  end
end

-- Original source @SystemSettingVehicleBasePanel.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleBasePanel][string:OnOpen]
SystemSettingVehicleBasePanel.OnOpen = function(self)
end

-- Original source @SystemSettingVehicleBasePanel.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleBasePanel][string:OnShowBegin]
SystemSettingVehicleBasePanel.OnShowBegin = function(self)
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
end

-- Original source @SystemSettingVehicleBasePanel.lua, lines 42-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleBasePanel][string:OnActivate]
SystemSettingVehicleBasePanel.OnActivate = function(self)
  Facade.UIManager:RegSwitchSubUI(self, self._uiNavIDList)
  if self._index then
    Facade.UIManager:SwitchSubUIByIndex(self, self._index, self._wtRootPanel)
  else
    Facade.UIManager:SwitchSubUIByIndex(self, 1, self._wtRootPanel)
  end
end

-- Original source @SystemSettingVehicleBasePanel.lua, lines 56-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleBasePanel][string:_GroupClick]
SystemSettingVehicleBasePanel.GroupClick = function(self, index)
  self._index = index + 1
  local uiIns = Facade.UIManager:SwitchSubUIByIndex(self, self._index, self._wtRootPanel)
  local widget = getfromweak(uiIns)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
  if canvasSlot then
    canvasSlot:SetAutoSize(true)
  end
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
  self:PlayAnimation(self.WBP_SetUp_Vehicle_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

return SystemSettingVehicleBasePanel
