-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.VehicleStruct.VehicleUIParam
-- Debug source: @VehicleUIParam.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/VehicleStruct/VehicleUIParam.lua
-- Native chunk: module_bytecode/000128_VehicleUIParam.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local VehicleUIParam = class("VehicleUIParam", LuaObject)

function VehicleUIParam:Ctor()
  self._itemID = 0
  self._guid = 0
  self._userVehicleInfo = nil
end

function VehicleUIParam:Destroy()
  self._itemID = nil
  self._guid = nil
  self._userVehicleInfo = nil
end

function VehicleUIParam.SetFromItemIDAndGUID(itemID, guid)
  local uiParam = VehicleUIParam:NewIns()
  uiParam:SetItemID(itemID)
  uiParam:SetGUID(guid)
  return uiParam
end

function VehicleUIParam.SetFromItemBase(itemBase)
  local uiParam = VehicleUIParam:NewIns()
  if isinvalid(itemBase) then
    return uiParam
  end
  local itemID = itemBase.id
  local guid = itemBase.gid
  uiParam:SetItemID(itemID)
  uiParam:SetGUID(guid)
  return uiParam
end

function VehicleUIParam.SetFromUserPropInfo(vehicleInfo)
  local uiParam = VehicleUIParam:NewIns()
  if isinvalid(vehicleInfo) then
    return uiParam
  end
  uiParam:SetUserVehicleInfo(vehicleInfo)
  return uiParam
end

function VehicleUIParam.Default()
  local uiParam = VehicleUIParam:NewIns()
  return uiParam
end

function VehicleUIParam:SetItemID(itemID)
  self._itemID = itemID
end

function VehicleUIParam:SetGUID(guid)
  self._guid = guid
end

function VehicleUIParam:SetItemBase(itemBase)
  self:SetUserVehicleInfo(nil)
  local itemID = 0
  local guid = 0
  if isvalid(itemBase) then
    itemID = itemBase.id
    guid = itemBase.gid
  end
  self:SetItemID(itemID)
  self:SetGUID(guid)
end

function VehicleUIParam:SetUserVehicleInfo(vehicleInfo)
  self._userVehicleInfo = vehicleInfo
  local itemID = 0
  if isvalid(vehicleInfo) then
    itemID = vehicleInfo.id
  end
  self:SetItemID(itemID)
end

function VehicleUIParam:GetItemID()
  return self._itemID
end

function VehicleUIParam:GetGUID()
  return self._guid
end

function VehicleUIParam:GetUserVehicleInfo()
  return self._userVehicleInfo
end

return VehicleUIParam
