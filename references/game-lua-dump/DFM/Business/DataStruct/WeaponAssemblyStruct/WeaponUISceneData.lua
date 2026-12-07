-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.WeaponAssemblyStruct.WeaponUISceneData
-- Debug source: @WeaponUISceneData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/WeaponAssemblyStruct/WeaponUISceneData.lua
-- Native chunk: module_bytecode/000132_WeaponUISceneData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local PartSocket = require("DFM.Business.DataStruct.WeaponAssemblyStruct.PartSocket")
local WeaponUISceneData = class("WeaponUISceneData", LuaObject)

function WeaponUISceneData:Ctor()
  self._weaponActor = nil
  self._cameraActor = nil
  self._focusSocket = nil
  self._cameraType = nil
  self._cameraDefaultPoint = nil
  self._camearFocusCenterOffset = FVector(0.0, 0.0, 0.0)
  self._cameraFocusCenterDistanceRatio = 1
end

function WeaponUISceneData:Destroy()
  self._weaponActor = nil
  self._cameraActor = nil
  self._focusSocket = nil
  self._cameraType = nil
  self._cameraDefaultPoint = nil
  self._camearFocusCenterOffset = nil
  self._cameraFocusCenterDistanceRatio = nil
end

function WeaponUISceneData:Copy(data)
  if data == nil then
    return
  end
  self._weaponActor = data:GetWeaponActor()
  self._cameraActor = data:GetCameraActor()
  self._cameraType = data:GetCameraType()
  self._cameraDefaultPoint = data:GetCameraDefaultPoint()
  self:SetFocusSocket(data:GetFocusSocket())
end

function WeaponUISceneData:CopyFocusSocket(socket)
  if socket == nil then
    self._focusSocket = nil
    return
  end
  if self._focusSocket == nil or self._focusSocket == socket then
    self._focusSocket = PartSocket:Ins()
  end
  self._focusSocket:CopyValue(socket)
end

function WeaponUISceneData:Reset()
  self._weaponActor = nil
  self._cameraActor = nil
  self._focusSocket = nil
  self._cameraType = nil
  self._cameraDefaultPoint = nil
end

function WeaponUISceneData:SetWeaponActor(actor)
  self._weaponActor = actor
end

function WeaponUISceneData:SetCameraActor(actor)
  self._cameraActor = actor
end

function WeaponUISceneData:SetFocusSocket(socket)
  if socket == nil then
    self._focusSocket = nil
    return
  end
  if self._focusSocket == nil then
    self._focusSocket = PartSocket:Ins()
  end
  self._focusSocket:CopyValue(socket)
end

function WeaponUISceneData:SetCameraType(type)
  self._cameraType = type
end

function WeaponUISceneData:SetCameraDefaultPoint(point)
  self._cameraDefaultPoint = point
end

function WeaponUISceneData:SetFocusCenterOffset(vector)
  self._camearFocusCenterOffset.X = vector[1]
  self._camearFocusCenterOffset.Y = vector[2]
  self._camearFocusCenterOffset.Z = vector[3]
end

function WeaponUISceneData:SetFocusCenterDistanceRatio(ratio)
  self._cameraFocusCenterDistanceRatio = ratio
end

function WeaponUISceneData:GetWeaponActor()
  return self._weaponActor
end

function WeaponUISceneData:GetCameraActor()
  return self._cameraActor
end

function WeaponUISceneData:GetFocusSocket()
  return self._focusSocket
end

function WeaponUISceneData:GetCameraType()
  return self._cameraType
end

function WeaponUISceneData:GetCameraDefaultPoint()
  return self._cameraDefaultPoint
end

function WeaponUISceneData:GetCameraFocusCenterOffset()
  return self._camearFocusCenterOffset
end

function WeaponUISceneData:GetCameraFocusCenterDistanceRatio()
  return self._cameraFocusCenterDistanceRatio
end

return WeaponUISceneData
