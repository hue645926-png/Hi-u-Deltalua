-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.AdapterFeature
-- Debug source: @AdapterFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/AdapterFeature.lua
-- Native chunk: module_bytecode/000073_AdapterFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local UPartsDataTableManager = import("PartsDataTableManager")
local ULuaExtension = import("LuaExtension")
local UAttackAdapterFunctionManager = import("AttackAdapterFunctionManager")
local AdapterFeature = class("AdapterFeature", FeatureBase)

function AdapterFeature:Ctor()
  self._featureType = EFeatureType.Adapter
  self.rootGid = 0
  self.bAdapterInGun = false
  self.bCanFastEquip = false
  self.socketId = 0
  self._styleInfos = {}
  self._styleRuleId = 0
  self._durability = 0
  self._maxDurability = 0
end

function AdapterFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  local adapterInfo = ItemConfigTool.GetItemConfigById(id)
  if adapterInfo then
    self.bCanFastEquip = adapterInfo.bCanFastEquip
  end
  self._styleInfos = {}
  local partDataRow = UPartsDataTableManager.Get():GetRow(id)
  self._styleRuleId = partDataRow.StyleRuleId
  local attacterCfg = UAttackAdapterFunctionManager.Get():GetRow(self._id)
  self._durability = attacterCfg.MaxDurability
  self._maxDurability = attacterCfg.MaxDurability
  self.rootGid = 0
  self.rootid = 0
end

function AdapterFeature:InitFromProp(propData)
  self._styleInfos = {}
  FeatureBase.InitFromProp(self, propData)
  if propData.weapon then
    local stylesInfo = propData.weapon.equipped_styles
    if table.nums(stylesInfo) <= 0 then
      local partDataRow = UPartsDataTableManager.Get():GetRow(self._id)
      self._styleRuleId = partDataRow.StyleRuleId
    else
      self._styleInfos = stylesInfo
    end
  end
  if propData.health and 0 < propData.health then
    self._durability = propData.health
    self._maxDurability = propData.health_max
  end
end

function AdapterFeature:InitFromCustom(styleIds, durability)
  self._durability = durability
  self._styleInfos = {}
end

function AdapterFeature:IsAmmo()
  return self._itemSubType == ItemConfig.EAdapterItemType.Ammo
end

function AdapterFeature:IsAdapter()
  return self._itemMainType == EItemType.Adapter and self._itemSubType ~= ItemConfig.EAdapterItemType.Ammo and self._itemSubType ~= ItemConfig.EAdapterItemType.Pendant
end

function AdapterFeature:IsPendant()
  return self._itemMainType == EItemType.Adapter and self._itemSubType == ItemConfig.EAdapterItemType.Pendant
end

function AdapterFeature:IsAttackerAdpater()
  return self._itemSubType == ItemConfig.EAdapterItemType.Attacker
end

function AdapterFeature:SetAdapterData(rootItem, socketId)
  self.rootGid = rootItem.gid
  self.rootid = rootItem.id
  self.bAdapterInGun = true
  self.socketId = socketId
end

function AdapterFeature:SetAdapterDataByGun(gun, socketId)
  self.rootGid = gun.Gid
  self.rootid = gun.Rec
  self.bAdapterInGun = true
  self.socketId = socketId
end

function AdapterFeature:SetAdapterDataFromPropInfo(weaponPropInfo, socketId)
  self.rootGid = weaponPropInfo.gid
  self.rootid = weaponPropInfo.id
  self.bAdapterInGun = true
  self.socketId = socketId
end

function AdapterFeature:IsAdapterInGun()
  return self.rootGid ~= 0
end

function AdapterFeature:GetRootGid()
  return self.rootGid
end

function AdapterFeature:GetStyleInfos()
  return self._styleInfos
end

function AdapterFeature:GetStyleIds()
  local styleIds = {}
  return styleIds
end

function AdapterFeature:GetStyleRuleId()
  return self._styleRuleId
end

function AdapterFeature:GetBeforAttackerInfo()
  if not self:IsAttackerAdpater() then
    return nil
  end
  local attackInfo
  attackInfo = UAttackAdapterFunctionManager.Get():GetAttackerInfo(self._id, self._durability + 1)
  local table = {
    durabilty = attackInfo.DisplayDurability,
    level = attackInfo.Level,
    maxDurabilty = attackInfo.MaxDurability - attackInfo.MinDurability + 1
  }
  return table
end

function AdapterFeature:GetAttackerInfo()
  if not self:IsAttackerAdpater() then
    return nil
  end
  local attackInfo
  attackInfo = UAttackAdapterFunctionManager.Get():GetAttackerInfo(self._id, self._durability)
  local table = {
    durabilty = attackInfo.DisplayDurability,
    level = attackInfo.Level,
    maxDurabilty = attackInfo.MaxDurability - attackInfo.MinDurability + 1
  }
  return table
end

function AdapterFeature:GetDurabilityValue()
  return self._durability, self._maxDurability
end

return AdapterFeature
