-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutHelicopter
-- Debug sources: @VehicleLayoutHelicopter.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleLayoutHelicopter = {}

-- Original source @VehicleLayoutHelicopter.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutHelicopter][string:Ctor]
VehicleLayoutHelicopter.Ctor = function(self)
  self._wtThrottleSliderButton = self:Wnd("ThrottleSliderButton", UIWidgetBase)
  self._wtLeftVehicleJoystick = self:Wnd("LeftVehicleJoystick", UIWidgetBase)
  self._wtRightVehicleJoystick = self:Wnd("RightVehicleJoystick", UIWidgetBase)
  self._wtFlyModeBtn = self:Wnd("FlyModeBtn", UIWidgetBase)
  self._wtDragBtnHighOutputCancel = self:Wnd("SpeedUpBtn", UIWidgetBase)
end

-- Original source @VehicleLayoutHelicopter.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutHelicopter][string:OnOpen]
VehicleLayoutHelicopter.OnOpen = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtChangeVehicleTypeInCustom, self.OnChangeVehicleTypeInCustom, self)
  self._wtThrottleSliderButton:Collapsed()
  self._wtLeftVehicleJoystick:Collapsed()
  self._wtRightVehicleJoystick:Collapsed()
  self._wtFlyModeBtn:Collapsed()
  self._wtDragBtnHighOutputCancel:Collapsed()
end

-- Original source @VehicleLayoutHelicopter.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutHelicopter][string:OnClose]
VehicleLayoutHelicopter.OnClose = function(self)
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtChangeVehicleTypeInCustom, self)
end

-- Original source @VehicleLayoutHelicopter.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutHelicopter][string:OnChangeVehicleTypeInCustom]
VehicleLayoutHelicopter.OnChangeVehicleTypeInCustom = function(self)
  self._wtThrottleSliderButton:Collapsed()
  self._wtLeftVehicleJoystick:Collapsed()
  self._wtRightVehicleJoystick:Collapsed()
  self._wtFlyModeBtn:Collapsed()
  self._wtDragBtnHighOutputCancel:Collapsed()
end

return VehicleLayoutHelicopter
