-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.Vehicle.TankControllerRootView
-- Debug sources: @TankControllerRootView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TankControllerRootView = {}

-- Original source @TankControllerRootView.lua, lines 14-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.TankControllerRootView][string:Ctor]
TankControllerRootView.Ctor = function(self)
  self.RootPanel = self:Wnd("RootPanel", UIWidgetBase)
  local ControllerWidgetMappedInfo = {
    [0] = UIName2ID.WeaponVehicleButtonStyleControllerSubView,
    [1] = UIName2ID.WeaponVehicleGliderStyleControllerSubView,
    [2] = UIName2ID.VehicleTankJoystickSubView
  }
  self.ControllerWidgetData = VehicleControllerWidgetData:NewIns()
  self.ControllerWidgetData:Init(self.RootPanel, ControllerWidgetMappedInfo)
end

-- Original source @TankControllerRootView.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.TankControllerRootView][string:Destroy]
TankControllerRootView.Destroy = function(self)
  self.ControllerWidgetData:Release()
  self.ControllerWidgetData = nil
end

-- Original source @TankControllerRootView.lua, lines 32-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.TankControllerRootView][string:OnShow]
TankControllerRootView.OnShow = function(self)
  self:Super().OnShow(self)
  if self.ControllerWidgetData ~= nil then
    local CurrentClientVehicleSetting = ClientVehicleSetting.Get()
    local ControlStyle = CurrentClientVehicleSetting.VehicleMode
    self.ControllerWidgetData:RefreshControllerWidgets(ControlStyle)
  end
end

-- Original source @TankControllerRootView.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.TankControllerRootView][string:OnHide]
TankControllerRootView.OnHide = function(self)
  if self.ControllerWidgetData ~= nil then
    self.ControllerWidgetData:HideControllerWidgets()
  end
  self:Super().OnHide(self)
end

return TankControllerRootView
