-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithLocalData4Skin
-- Debug source: @GunsmithLocalData4Skin.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithLocalData4Skin.lua
-- Native chunk: module_bytecode/000052_GunsmithLocalData4Skin.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local GunsmithLocalData4Skin = class("GunsmithLocalData4Skin", LuaObject)

function GunsmithLocalData4Skin:Ctor()
  self._map = {}
end

function GunsmithLocalData4Skin:Destroy()
  self._map = {}
end

function GunsmithLocalData4Skin:ReLoad()
  local dataTable = WeaponHelperTool.GetWeaponSkinDataTable()
  self._map = {}
  for key, value in dataTable:LessGCPairs() do
    self:_AddData2Map(key, value)
  end
end

function GunsmithLocalData4Skin:GetWeaponSkinIDsFromBaseWeaponID(weaponID)
  return self._map[weaponID]
end

function GunsmithLocalData4Skin:_AddData2Map(id, skinData)
  local bShow = skinData.OpenCollection
  if not bShow then
    return
  end
  local configBaseWeaponID = skinData.BaseWeaponId
  local list = self:GetWeaponSkinIDsFromBaseWeaponID(configBaseWeaponID)
  if list == nil then
    list = {}
    self._map[configBaseWeaponID] = list
  end
  local skinID = tonumber(id)
  table.insert(list, skinID)
end

return GunsmithLocalData4Skin
