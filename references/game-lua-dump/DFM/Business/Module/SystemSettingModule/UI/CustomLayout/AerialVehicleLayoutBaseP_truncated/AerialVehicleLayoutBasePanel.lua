-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.AerialVehicleLayoutBaseP<truncated>
-- Debug sources: @AerialVehicleLayoutBasePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AerialVehicleLayoutBaseP_truncated = {}

-- Original source @AerialVehicleLayoutBasePanel.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.AerialVehicleLayoutBaseP<truncated>][string:Ctor]
AerialVehicleLayoutBaseP_truncated.Ctor = function(self)
  self._wtJoystickMoveButton = self:Wnd("VehicleJoystickMoveButton", UIWidgetBase)
  self._wtThrottleSliderButton = self:Wnd("ThrottleSliderButton", UIWidgetBase)
  self._wtVehicleSkillBtn3 = self:Wnd("VehicleSkillBtn_3", UIWidgetBase)
  self._wtLeftVehicleJoystick = self:Wnd("LeftVehicleJoystick", UIWidgetBase)
  self._wtRightVehicleJoystick = self:Wnd("RightVehicleJoystick", UIWidgetBase)
end

-- Original source @AerialVehicleLayoutBasePanel.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.AerialVehicleLayoutBaseP<truncated>][string:OnInitExtraData]
AerialVehicleLayoutBaseP_truncated.OnInitExtraData = function(self, layoutKey)
  self.mLayoutKey = layoutKey
  self:SwitchLayout()
end

-- Original source @AerialVehicleLayoutBasePanel.lua, lines 24-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.AerialVehicleLayoutBaseP<truncated>][string:SwitchLayout]
AerialVehicleLayoutBaseP_truncated.SwitchLayout = function(self)
  self._wtThrottleSliderButton:Collapsed()
  self._wtLeftVehicleJoystick:Collapsed()
  self._wtRightVehicleJoystick:Collapsed()
  self._wtVehicleSkillBtn3:Collapsed()
  if self.mLayoutKey == EJetVehicleMode.Glider then
    self._curLayoutName = EJetVehicleMode.Glider
    self._wtThrottleSliderButton:Visible()
  else
    if self.mLayoutKey == EJetVehicleMode.JoyStick then
      self._curLayoutName = EJetVehicleMode.JoyStick
      self._wtThrottleSliderButton:Visible()
      self._wtLeftVehicleJoystick:Visible()
      self._wtRightVehicleJoystick:Visible()
    else
    end
  end
end

return AerialVehicleLayoutBaseP_truncated
