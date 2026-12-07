-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.Vehicle.VehicleSubView
-- Debug sources: @VehicleSubView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleSubView = {}

-- Original source @VehicleSubView.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleSubView][string:Ctor]
VehicleSubView.Ctor = function(self)
  loginfo("[VehicleSubView] cppinstance : ", self.__cppinst)
end

-- Original source @VehicleSubView.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleSubView][string:OnShow]
VehicleSubView.OnShow = function(self)
  loginfo("[VehicleSubView] OnShow cppinstance : ", self.__cppinst)
  self.__cppinst:OnShow_Implementation()
end

-- Original source @VehicleSubView.lua, lines 20-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleSubView][string:OnHide]
VehicleSubView.OnHide = function(self)
  self.__cppinst:OnHide_Implementation()
  loginfo("[VehicleSubView] OnHide cppinstance : ", self.__cppinst)
end

-- Original source @VehicleSubView.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.VehicleSubView][string:Destroy]
VehicleSubView.Destroy = function(self)
  loginfo("corgizhou VehicleSubView Destroy ")
end

return VehicleSubView
