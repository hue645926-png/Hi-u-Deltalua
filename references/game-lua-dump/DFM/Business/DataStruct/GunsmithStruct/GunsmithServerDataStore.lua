-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GunsmithStruct.GunsmithServerDataStore
-- Debug source: @GunsmithServerDataStore.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GunsmithStruct/GunsmithServerDataStore.lua
-- Native chunk: module_bytecode/000055_GunsmithServerDataStore.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GunsmithSolutionData = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionData")
local GunsmithSkinInfoData = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithSkinInfoData")
local GunsmithLocalData4Skin = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithLocalData4Skin")
local GunsmithLocalData4Preset = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithLocalData4Preset")
local GunsmithServerDataStore = class("GunsmithServerDataStore", LuaObject)

function GunsmithServerDataStore:Ctor()
  self._solutionData = GunsmithSolutionData:NewIns()
  self._skininfoData = GunsmithSkinInfoData:NewIns()
  self._localData4Skin = GunsmithLocalData4Skin:NewIns()
  self._localData4Preset = GunsmithLocalData4Preset:NewIns()
  self._hotfixToken4Skin = Facade.DataTableHotfixManager:AddHotfixCallback("WeaponSkin/WeaponSkinDataTable", self.OnReLoadLocalDatas4Skin, self)
  self._hotfixToken4Preset = Facade.DataTableHotfixManager:AddHotfixCallback("WeaponPart/RecFunctionTable", self.OnReLoadLocalDatas4Preset, self)
end

function GunsmithServerDataStore:Destroy()
  releaseobject(self._solutionData)
  self._solutionData = nil
  releaseobject(self._skininfoData)
  self._skininfoData = nil
  releaseobject(self._localData4Skin)
  self._localData4Skin = nil
  releaseobject(self._localData4Preset)
  self._localData4Preset = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixToken4Skin)
  self._hotfixToken4Skin = nil
  Facade.DataTableHotfixManager:RemoveHotfixCallback(self._hotfixToken4Preset)
  self._hotfixToken4Preset = nil
end

function GunsmithServerDataStore:Reset()
  self._skininfoData:Reset()
  self:ResetSolutionData()
end

function GunsmithServerDataStore:LoadLocalDatas()
  self:LoadLocalDatas4Skin()
  self:LoadLocalDatas4Preset()
end

function GunsmithServerDataStore:LoadLocalDatas4Skin()
  if self._localData4Skin == nil then
    return
  end
  self._localData4Skin:ReLoad()
end

function GunsmithServerDataStore:LoadLocalDatas4Preset()
  if self._localData4Preset == nil then
    return
  end
  self._localData4Preset:ReLoad()
end

function GunsmithServerDataStore:OnReLoadLocalDatas4Skin(name)
  self:LoadLocalDatas4Skin()
end

function GunsmithServerDataStore:OnReLoadLocalDatas4Preset(name)
  logerror(" GunsmithServerDataStore:OnReLoadLocalDatas4Preset(name)", name)
  self:LoadLocalDatas4Preset()
end

function GunsmithServerDataStore:ResetSolutionData()
  self._solutionData:ResetSolutionData()
end

function GunsmithServerDataStore:SetSolutionData(datas)
  self._solutionData:SetSolutionData(datas)
end

function GunsmithServerDataStore:UpdateSolutionData(name, propinfo, index, type, bIsDelete)
  local data = self:GetSolutionData()
  return data:UpdateSolutionData(name, propinfo, index, type, bIsDelete)
end

function GunsmithServerDataStore:GetSolutionDataItems(groupID, weaponID)
  local data = self:GetSolutionData()
  return data:GetSolutionData(groupID, weaponID)
end

function GunsmithServerDataStore:GetSolutionData()
  return self._solutionData
end

function GunsmithServerDataStore:ProcessSkinInfoCounterEvent(id)
  self._skininfoData:ProcessHandleCounterEvnet(id)
end

function GunsmithServerDataStore:SetSkinInfos(infos)
  self._skininfoData:SetSkinInfos(infos)
end

function GunsmithServerDataStore:UpdateSkinInfo(info)
  self._skininfoData:UpdateSkinInfo(info, true)
end

function GunsmithServerDataStore:GetSkinInfo(skinID)
  local info = self._skininfoData:GetSkinInfo(skinID)
  return info
end

function GunsmithServerDataStore:OverrideSkinInfo2PropInfo(propinfo)
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  local skinInfo = self:GetSkinInfo(skinID)
  ItemBase.SetWeaponSkinInfo2PropInfo(propinfo, skinInfo)
end

function GunsmithServerDataStore:GetWeaponSkinIDsFromBaseWeaponID(baseWeaponID)
  if self._localData4Skin == nil then
    return nil
  end
  return self._localData4Skin:GetWeaponSkinIDsFromBaseWeaponID(baseWeaponID)
end

function GunsmithServerDataStore:GetPresetDataFromGroupID(groupID)
  if self._localData4Preset == nil then
    return nil
  end
  return self._localData4Preset:GetDatasFromGroup(groupID)
end

return GunsmithServerDataStore
