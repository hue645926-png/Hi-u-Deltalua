-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.DefaultFeature
-- Debug source: @DefaultFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/DefaultFeature.lua
-- Native chunk: module_bytecode/000075_DefaultFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local DefaultFeature = class("DefaultFeature", FeatureBase)

local function log(...)
  loginfo("[DefaultFeature]", ...)
end

local function xxww_(...)
  loginfo("[xxww] ", ...)
end

function DefaultFeature:Ctor()
  self._featureType = EFeatureType.Default
end

function DefaultFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
end

function DefaultFeature:IsArchiveItem()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.Archive
end

function DefaultFeature:IsPlayerArchiveItem()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.Archive and ItemHelperTool.GetThirdTypeById(self._id) == 4
end

function DefaultFeature:IsGoldNest()
  return self._id == 15200000123
end

function DefaultFeature:IsRedEnvelope()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.Activity and ItemHelperTool.GetThirdTypeById(self._id) == EActivityType.RedEnvelope
end

function DefaultFeature:IsHongBao()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.Activity and ItemHelperTool.GetThirdTypeById(self._id) == EActivityType.Hongbao
end

function DefaultFeature:IsThrowWeapon()
  return self._itemMainType == EItemType.ThrowWeapon
end

function DefaultFeature:IsCurrency()
  return self._itemMainType == EItemType.Token and self._itemSubType == ETokenType.Currency or self._itemMainType == EItemType.ActivityItem
end

function DefaultFeature:IsToken()
  return self._itemMainType == EItemType.Token
end

function DefaultFeature:IsFootball()
  return self._id == 15200000184 or self._id == 15200000185 or self._id == 15200000195
end

function DefaultFeature:CanSignature4Football()
  return self._id == 15200000185
end

function DefaultFeature:IsDeployVehicle()
  return self._id == 15200000201
end

function DefaultFeature:IsPokerBoxItem()
  return self._id == 15209500055
end

function DefaultFeature:IsPaper()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.Activity and ItemHelperTool.GetThirdTypeById(self._id) == EActivityType.Paper
end

function DefaultFeature:IsNarrativeProps()
  xxww_("DefaultFeature:IsNarrativeProps", self:GetParentItem().bIsCheck)
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.NarrativeProps and self:GetParentItem().bIsCheck
end

function DefaultFeature:IsTreasureMap()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.TreasureMap
end

function DefaultFeature:IsKey()
  return self._itemMainType == EItemType.CollectableItem and self._itemSubType == ECollectableType.Key
end

function DefaultFeature:IsCollectableItem()
  return self._itemMainType == EItemType.CollectableItem
end

function DefaultFeature:IsCollecionItem()
  return self._itemMainType == EItemType.CollectionProp or self._itemMainType == EItemType.WeaponSkin
end

function DefaultFeature:IsBluePrintItem()
  return self._itemMainType == EItemType.WeaponSkin
end

return DefaultFeature
