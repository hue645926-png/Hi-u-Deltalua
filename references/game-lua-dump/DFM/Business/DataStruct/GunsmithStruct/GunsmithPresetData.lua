-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithPresetData
-- Debug source: @GunsmithPresetData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithPresetData.lua
-- Native chunk: module_bytecode/000053_GunsmithPresetData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GunsmithPresetData = class("GunsmithPresetData", LuaObject)

function GunsmithPresetData:Ctor()
  self._id = 0
  self._presetID4SOL = 0
  self._presetID4MP = 0
  self._isBaseWeapon = false
end

function GunsmithPresetData:Destroy()
  self._id = 0
  self._presetID4SOL = 0
  self._presetID4MP = 0
end

function GunsmithPresetData:SetID(id)
  self._id = id
end

function GunsmithPresetData:SetPresetID4SOL(id)
  self._presetID4SOL = id
end

function GunsmithPresetData:SetPresetID4MP(id)
  self._presetID4MP = id
end

function GunsmithPresetData:SetIsBaseWeapon(bIsBaseWeapon)
  self._isBaseWeapon = bIsBaseWeapon
end

function GunsmithPresetData:GetID()
  return self._id
end

function GunsmithPresetData:GetPresetID4SOL()
  return self._presetID4SOL
end

function GunsmithPresetData:GetPresetID4MP()
  return self._presetID4MP
end

function GunsmithPresetData:GetIsBaseWeapon()
  return self._isBaseWeapon
end

return GunsmithPresetData
