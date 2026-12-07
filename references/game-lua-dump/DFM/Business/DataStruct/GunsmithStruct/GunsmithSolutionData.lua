-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionData
-- Debug source: @GunsmithSolutionData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithSolutionData.lua
-- Native chunk: module_bytecode/000057_GunsmithSolutionData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GunsmithSolutionWeaponData = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionWeaponData")
local GunsmithSolutionData = class("GunsmithSolutionData", LuaObject)

function GunsmithSolutionData:Ctor()
  self._solutions = nil
end

function GunsmithSolutionData:Destroy()
  self._solutions = nil
end

function GunsmithSolutionData:ResetSolutionData()
  self._solutions = {}
end

function GunsmithSolutionData:SetSolutionData(datas)
  for _, value in ipairs(datas) do
    local name = value.design_name
    local propinfo = value.prop
    local data_type = value.type
    local index = value.slot_index
    self:_InternalUpdateData(name, propinfo, index, data_type)
  end
end

function GunsmithSolutionData:UpdateSolutionData(name, propinfo, index, type, bIsDelete)
  self:_InternalUpdateData(name, propinfo, index, type, bIsDelete)
end

function GunsmithSolutionData:GetSolutionData(slotGroupID, weaponID)
  if self._solutions == nil then
    return nil
  end
  local container = self._solutions[slotGroupID]
  if container == nil then
    return nil
  end
  local weaponData = container[weaponID]
  if weaponData == nil then
    return nil
  end
  return weaponData:GetData()
end

function GunsmithSolutionData:_InternalUpdateData(name, propinfo, index, data_type, bIsDelete)
  if not isvalid(propinfo) then
    return
  end
  if self._solutions == nil then
    self._solutions = {}
  end
  local group = GunsmithSolutionData.Type2SlotGroup(data_type)
  local container = self._solutions[group]
  if container == nil then
    container = {}
    self._solutions[group] = container
  end
  local id = propinfo.id
  local data = container[id]
  if data == nil then
    data = GunsmithSolutionWeaponData:NewIns()
    data:SetID(id)
    container[id] = data
  end
  data:UpdateData(name, propinfo, index, group, bIsDelete)
end

function GunsmithSolutionData.Type2SlotGroup(type)
  if type == WAssemblyType.WAssemblyTypeMP then
    return ESlotGroup.MPApply
  end
  return ESlotGroup.Player
end

return GunsmithSolutionData
