-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionPairData
-- Debug source: @GunsmithSolutionPairData.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithSolutionPairData.lua
-- Native chunk: module_bytecode/000058_GunsmithSolutionPairData.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GunsmithSolutionPairData = class("GunsmithSolutionPairData", LuaObject)

function GunsmithSolutionPairData:Ctor()
  self._name = nil
  self._index = 0
  self._slotGourp = ESlotGroup.None
  self._propinfo = nil
end

function GunsmithSolutionPairData:Destroy()
  self._name = nil
  self._propinfo = nil
end

function GunsmithSolutionPairData:SetData(name, propinfo, index, group)
  self._name = name
  self._propinfo = propinfo
  self._index = index
  self._slotGourp = group
end

function GunsmithSolutionPairData:GetData()
  return self._name, self._propinfo, self._index, self._slotGourp
end

return GunsmithSolutionPairData
