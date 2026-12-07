-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.Data.VehicleUIContext
-- Debug sources: @VehicleUIContext.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleUIContext = {}

-- Original source @VehicleUIContext.lua, lines 12-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:Ctor]
VehicleUIContext.Ctor = function(self)
  self._frontend = VehicleUIContextFrontend:NewIns()
  self._uiParam = nil
  self._vehicleInfo = nil
  self._focusSlotID = nil
end

-- Original source @VehicleUIContext.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:Destroy]
VehicleUIContext.Destroy = function(self)
  releaseobject(self._frontend)
  self._frontend = nil
  self._uiParam = nil
end

-- Original source @VehicleUIContext.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:SetUIParam]
VehicleUIContext.SetUIParam = function(self, uiParam)
  self._uiParam = uiParam
end

-- Original source @VehicleUIContext.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:SetItemID]
VehicleUIContext.SetItemID = function(self, itemID)
  self._uiParam:SetItemID(itemID)
end

-- Original source @VehicleUIContext.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:SetGUID]
VehicleUIContext.SetGUID = function(self, guid)
  self._uiParam:SetGUID(guid)
end

-- Original source @VehicleUIContext.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:SetVehicleInfo]
VehicleUIContext.SetVehicleInfo = function(self, vehicleInfo)
  self._vehicleInfo = vehicleInfo
end

-- Original source @VehicleUIContext.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:SetFocusSlotID]
VehicleUIContext.SetFocusSlotID = function(self, focusSlotID)
  self._focusSlotID = focusSlotID
end

-- Original source @VehicleUIContext.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:GetItemID]
VehicleUIContext.GetItemID = function(self)
  return self._uiParam:GetItemID()
end

-- Original source @VehicleUIContext.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:GetGUID]
VehicleUIContext.GetGUID = function(self)
  return self._uiParam:GetGUID()
end

-- Original source @VehicleUIContext.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:GetUIParam]
VehicleUIContext.GetUIParam = function(self)
  return self._uiParam
end

-- Original source @VehicleUIContext.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:GetFrontend]
VehicleUIContext.GetFrontend = function(self)
  return self._frontend
end

-- Original source @VehicleUIContext.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:GetVehicleFrontendContextFromFrontend]
VehicleUIContext.GetVehicleFrontendContextFromFrontend = function(self)
  return self._frontend:GetVehicleFrontendContext()
end

-- Original source @VehicleUIContext.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:GetVehicleInfo]
VehicleUIContext.GetVehicleInfo = function(self)
  return self._vehicleInfo
end

-- Original source @VehicleUIContext.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.Data.VehicleUIContext][string:GetFocusSlotID]
VehicleUIContext.GetFocusSlotID = function(self)
  return self._focusSlotID
end

return VehicleUIContext
