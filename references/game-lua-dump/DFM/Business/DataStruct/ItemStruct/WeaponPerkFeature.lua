-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.WeaponPerkFeature
-- Debug source: @WeaponPerkFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/WeaponPerkFeature.lua
-- Native chunk: module_bytecode/000089_WeaponPerkFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local WeaponPerkFeature = class("WeaponPerkFeature", FeatureBase)
WeaponPerkFeature.mapPerkGid2Id = {}

function WeaponPerkFeature.GetPerkIdByGid(gid)
  return WeaponPerkFeature.mapPerkGid2Id[gid]
end

local function log(...)
  loginfo("[WeaponPerkFeature]", ...)
end

function WeaponPerkFeature:Ctor()
  self._featureType = EFeatureType.WeaponPerk
  self._penetrate = 0
  self._curDurability = 0
  self._maxDurability = 0
  self._bindWeaponGid = nil
end

function WeaponPerkFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  local perkInfo = ItemConfigTool.GetWeaponPerkInfoById(id)
  if perkInfo then
    self._penetrate = perkInfo.ArmorPenetrate or 0
    self._curDurability = perkInfo.Duability or 0
    self._maxDurability = perkInfo.Duability or 0
  end
end

function WeaponPerkFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
  self._curDurability = propData.health
  self._maxDurability = propData.health_max
  self:_CacheGid2IdMapping(self._gid, self._id)
end

function WeaponPerkFeature:InitFromCppInfo(cppInfo)
  FeatureBase.InitFromCppInfo(self, cppInfo)
  self._curDurability = cppInfo.ItemDurability
  self._maxDurability = cppInfo.ItemDurabilityMax
  self:_CacheGid2IdMapping(self._gid, self._id)
end

function WeaponPerkFeature:InitFromCppPerkInfo(cppPerkInfo)
  self._id = cppPerkInfo.ItemId
  self._gid = cppPerkInfo.Gid
  self:InitFromItemId(self._id)
  self._curDurability = cppPerkInfo.Duability
  self:_CacheGid2IdMapping(self._gid, self._id)
end

function WeaponPerkFeature:InitFromPropPerkInfo(propPerkInfo)
  self._id = propPerkInfo.id
  self._gid = propPerkInfo.gid
  self._curDurability = propPerkInfo.health
  self._maxDurability = propPerkInfo.health_max
  self:_CacheGid2IdMapping(self._gid, self._id)
end

function WeaponPerkFeature:BindWeapon(weaponGid)
  self._bindWeaponGid = weaponGid
end

function WeaponPerkFeature:GetBindWeaponGid()
  return self._bindWeaponGid
end

function WeaponPerkFeature:IsPerkOnWeapon()
  return self._bindWeaponGid ~= nil
end

function WeaponPerkFeature:GetPenetration()
  return self._penetrate
end

function WeaponPerkFeature:GetDurability()
  return self._curDurability
end

function WeaponPerkFeature:GetMaxDurability()
  return self._maxDurability
end

function WeaponPerkFeature:_CacheGid2IdMapping(gid, id)
  WeaponPerkFeature.mapPerkGid2Id[gid] = id
end

return WeaponPerkFeature
