-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithLocalData4Preset
-- Debug source: @GunsmithLocalData4Preset.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithLocalData4Preset.lua
-- Native chunk: module_bytecode/000051_GunsmithLocalData4Preset.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local GunsmithPresetData = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithPresetData")
local GunsmithLocalData4Preset = class("GunsmithLocalData4Preset", LuaObject)

function GunsmithLocalData4Preset:Ctor()
  self._groupID2Datas = {}
end

function GunsmithLocalData4Preset:Destroy()
  self._groupID2Datas = nil
end

function GunsmithLocalData4Preset:ReLoad()
  self._groupID2Datas = {}
  local dataStore = WeaponHelperTool.GetRecFunctionTableDataTable()
  if isinvalid(dataStore) then
    return
  end
  for key, value in pairs(dataStore) do
    self:_AddData(value)
  end
end

function GunsmithLocalData4Preset:GetDatasFromGroup(groupID)
  local groupData = self._groupID2Datas[groupID]
  return groupData
end

function GunsmithLocalData4Preset:_AddData(config)
  if isinvalid(config) then
    return
  end
  local id = config.RecFunctionId
  local groupID = ItemHelperTool.GetSubTypeById(id)
  local groupData = self._groupID2Datas[groupID]
  if groupData == nil then
    groupData = {}
    self._groupID2Datas[groupID] = groupData
  end
  local presetData = GunsmithPresetData:NewIns()
  table.insert(groupData, presetData)
  presetData:SetID(id)
  presetData:SetPresetID4SOL(config.DefaultPreset)
  presetData:SetPresetID4MP(config.MPDefaultPreset)
  presetData:SetIsBaseWeapon(config.IsBaseWeapon)
end

return GunsmithLocalData4Preset
