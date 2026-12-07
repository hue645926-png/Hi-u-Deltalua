-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionWeaponData
-- Debug source: @GunsmithSolutionWeaponData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithSolutionWeaponData.lua
-- Native chunk: module_bytecode/000060_GunsmithSolutionWeaponData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GunsmithSolutionPairData = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionPairData")
local GunsmithSolutionWeaponData = class("GunsmithSolutionWeaponData", LuaObject)

function GunsmithSolutionWeaponData:Ctor()
  self._id = 0
  self._solutions = {}
end

function GunsmithSolutionWeaponData:Destroy()
  self._solutions = nil
end

function GunsmithSolutionWeaponData:Reset()
  self._id = 0
  self._solutions = {}
end

function GunsmithSolutionWeaponData:SetID(id)
  self._id = id
end

function GunsmithSolutionWeaponData:UpdateData(name, propinfo, index, group, bIsDelete)
  if bIsDelete then
    self._solutions[index] = nil
    return
  end
  local data = self._solutions[index]
  if data == nil then
    data = GunsmithSolutionPairData:NewIns()
    self._solutions[index] = data
  end
  data:SetData(name, propinfo, index, group)
end

function GunsmithSolutionWeaponData:GetData()
  return self._solutions
end

return GunsmithSolutionWeaponData
