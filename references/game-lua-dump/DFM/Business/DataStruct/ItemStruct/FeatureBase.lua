-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.FeatureBase
-- Debug source: @FeatureBase.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/FeatureBase.lua
-- Native chunk: module_bytecode/000077_FeatureBase.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local FeatureBase = class("FeatureBase", LuaObject)
EFeatureType = {
  None = 0,
  Default = 1,
  Weapon = 2,
  Equipment = 3,
  Health = 4,
  Hero = 5,
  Reward = 6,
  Adapter = 7,
  WeaponPerk = 8,
  Key = 9,
  KeyBoxUnlockItem = 10,
  GadgetItem = 11,
  Bullet = 12,
  Vehicle = 13,
  HeroProps = 14
}

local function log(...)
  loginfo("[FeatureBase]", ...)
end

function FeatureBase:Ctor()
  self._featureType = EFeatureType.None
  self._id = 0
  self._gid = 0
  self._itemMainType = 0
  self._itemSubType = 0
  self._rawPropInfo = nil
  self._rawCppInfo = nil
  self._parentItem = nil
end

function FeatureBase:SetParentItem(item)
  self._parentItem = item
  self._gid = item.gid
end

function FeatureBase:InitFromItemId(id)
  self._id = id
  self._rawPropInfo = nil
  self._itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  self._itemSubType = ItemHelperTool.GetSubTypeById(self._id)
end

function FeatureBase:InitFromProp(propData)
  self._id = propData.id
  self._rawPropInfo = propData
  self._itemMainType = ItemHelperTool.GetMainTypeById(self._id)
  self._itemSubType = ItemHelperTool.GetSubTypeById(self._id)
end

function FeatureBase:InitFromCppInfo(cppInfo)
  self._rawCppInfo = cppInfo
  self._gid = cppInfo.ItemGid
end

function FeatureBase:GetFeatureType()
  return self._featureType
end

function FeatureBase:GetItemId()
  return self._id
end

function FeatureBase:GetGid()
  return self._gid
end

function FeatureBase:GetParentItem()
  return self._parentItem
end

return FeatureBase
