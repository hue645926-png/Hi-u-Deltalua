-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.RewardFeature
-- Debug source: @RewardFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/RewardFeature.lua
-- Native chunk: module_bytecode/000086_RewardFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local RewardFeature = class("RewardFeature", FeatureBase)

function RewardFeature:Ctor()
  self._featureType = EFeatureType.Reward
end

function RewardFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
end

function RewardFeature:IsBlindBox()
  return self._itemSubType == EGiftType.BlindBoxGift
end

function RewardFeature:IsRandomGift()
  return self._itemSubType == EGiftType.RandomGift
end

function RewardFeature:IsUndecipheredBrick()
  return ItemHelperTool.GetThirdTypeById(self._id) == EMandelBrickType.UndecipheredBrick
end

function RewardFeature:IsUnableDecipherBrick()
  return ItemHelperTool.GetThirdTypeById(self._id) == EMandelBrickType.UnableDecipherBrick
end

function RewardFeature:IsDecipheredBrick()
  return ItemHelperTool.GetThirdTypeById(self._id) == EMandelBrickType.DecipheredBrick
end

function RewardFeature:IsSpecialBrick()
  return ItemHelperTool.GetThirdTypeById(self._id) == EMandelBrickType.SpecialBrick
end

return RewardFeature
