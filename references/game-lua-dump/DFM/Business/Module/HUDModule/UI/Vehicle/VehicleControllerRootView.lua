-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.Vehicle.VehicleControllerRootView
-- Debug sources: @VehicleControllerRootView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleControllerRootView = {}

-- Original source @VehicleControllerRootView.lua, lines 14-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleControllerRootView][string:Ctor]
VehicleControllerRootView.Ctor = function(self)
  self.RootPanel = self:Wnd("RootPanel", UIWidgetBase)
  local ControllerWidgetMappedInfo = {
    [0] = UIName2ID.VehicleButtonStyleControllerSubView,
    [1] = UIName2ID.VehicleSliderStyleControllerSubView,
    [2] = UIName2ID.VehicleJoystickStyleControllerSubView
  }
  self.ControllerWidgetData = VehicleControllerWidgetData:NewIns()
  self.ControllerWidgetData:Init(self.RootPanel, ControllerWidgetMappedInfo)
end

-- Original source @VehicleControllerRootView.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleControllerRootView][string:Destroy]
VehicleControllerRootView.Destroy = function(self)
  self.ControllerWidgetData:Release()
  self.ControllerWidgetData = nil
end

-- Original source @VehicleControllerRootView.lua, lines 32-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleControllerRootView][string:OnShow]
VehicleControllerRootView.OnShow = function(self)
  self:Super().OnShow(self)
  if self.ControllerWidgetData ~= nil then
    local CurrentClientVehicleSetting = ClientVehicleSetting.Get()
    local ControlStyle = CurrentClientVehicleSetting.VehicleMode
    self.ControllerWidgetData:RefreshControllerWidgets(ControlStyle)
  end
end

-- Original source @VehicleControllerRootView.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleControllerRootView][string:OnHide]
VehicleControllerRootView.OnHide = function(self)
  if self.ControllerWidgetData ~= nil then
    self.ControllerWidgetData:HideControllerWidgets()
  end
  self:Super().OnHide(self)
end

return VehicleControllerRootView
