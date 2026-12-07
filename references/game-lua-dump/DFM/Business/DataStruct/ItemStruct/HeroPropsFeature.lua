-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.HeroPropsFeature
-- Debug source: @HeroPropsFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/HeroPropsFeature.lua
-- Native chunk: module_bytecode/000081_HeroPropsFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local FHeroItemFashionStruct = import("HeroItemFashionStruct")
local HeroPropsFeature = class("HeroPropsFeature", FeatureBase)

function HeroPropsFeature:Ctor()
  self._featureType = EFeatureType.HeroProps
  self._fashionId = ""
  self._quality = 0
  self._heroItemFashionData = nil
  self._bNeedRHI = false
end

function HeroPropsFeature:Destroy()
  self._fashionId = ""
  self._quality = 0
  self._heroItemFashionData = nil
  self._bNeedRHI = false
end

function HeroPropsFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
end

function HeroPropsFeature:SetFashionInfo(fashionId, quality)
  self._fashionId = fashionId
  self._quality = quality
  self._heroItemFashionData = FHeroItemFashionStruct(tostring(self._id), self._fashionId, self._quality)
  self._heroItemFashionData.HeroItemId = tostring(self._id)
  self._heroItemFashionData.ItemFashionId = self._fashionId
  self._heroItemFashionData.FashionQuality = self._quality
end

function HeroPropsFeature:GetFashionId()
  return self._fashionId
end

function HeroPropsFeature:GetQuality()
  return self._quality
end

function HeroPropsFeature:GetStructForRHI()
  return self._heroItemFashionData
end

function HeroPropsFeature:SetNeedRHI(bNeedRHI)
  self._bNeedRHI = bNeedRHI
end

function HeroPropsFeature:IsNeedRHI()
  return self._bNeedRHI
end

return HeroPropsFeature
