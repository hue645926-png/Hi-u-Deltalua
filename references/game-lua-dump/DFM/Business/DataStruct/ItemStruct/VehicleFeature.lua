-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.VehicleFeature
-- Debug source: @VehicleFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/VehicleFeature.lua
-- Native chunk: module_bytecode/000087_VehicleFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local VehicleFeature = class("VehicleFeature", FeatureBase)

function VehicleFeature:Ctor()
  self._featureType = EFeatureType.Vehicle
  self._vehicleInfo = nil
end

function VehicleFeature:Destroy()
  self._vehicleInfo = nil
end

function VehicleFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  self:GetParentItem():ForceSetBindType(PropBindingType.BindingNotBind)
end

function VehicleFeature:SetVehicleInfo(vehicleInfo)
  self._vehicleInfo = vehicleInfo
end

function VehicleFeature:GetVehicleInfo()
  return self._vehicleInfo
end

function VehicleFeature:GetFeatureType()
  return self._featureType
end

function VehicleFeature:IsVehicleSkin()
  local itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  return itemMainType == EItemType.VehicleSkin
end

return VehicleFeature
