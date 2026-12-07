-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.KeyFeature
-- Debug source: @KeyFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/KeyFeature.lua
-- Native chunk: module_bytecode/000085_KeyFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local KeyFeature = class("KeyFeature", FeatureBase)
local keyInfoTable = Facade.TableManager:GetTable("KeyInfo")

local function log(...)
  loginfo("[KeyFeature]", ...)
end

function KeyFeature:Ctor()
  self._featureType = EFeatureType.Key
  self.curDurability = 0
  self.maxDurability = 0
end

function KeyFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  self:InitDurabilityValue(id)
end

function KeyFeature:InitDurabilityValue(id)
  if keyInfoTable[tostring(id)] then
    self.curDurability = keyInfoTable[tostring(id)].Durability
    self.maxDurability = keyInfoTable[tostring(id)].Durability
  end
end

function KeyFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
  self.curDurability = propData.health or self.curDurability
  self.maxDurability = propData.health_max or self.maxDurability
end

function KeyFeature:InitFromCppInfo(cppInfo)
  FeatureBase.InitFromCppInfo(self, cppInfo)
  if cppInfo then
    self.curDurability = cppInfo.ItemDurability or 0
    self.maxDurability = cppInfo.ItemDurabilityMax or 0
  end
end

function KeyFeature:GetDurabilityValue()
  return self.curDurability, self.maxDurability
end

function KeyFeature:GetDurabilityCurValue()
  return self.curDurability
end

function KeyFeature:GetDurabilityMaxValue()
  return self.maxDurability
end

function KeyFeature:GetDurabilityPercent()
  if self.maxDurability == 0 then
    return 0
  else
    return self.curDurability / self.maxDurability
  end
end

function KeyFeature:IsKey()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.Key
end

return KeyFeature
