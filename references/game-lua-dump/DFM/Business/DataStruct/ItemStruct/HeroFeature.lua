-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.HeroFeature
-- Debug source: @HeroFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/HeroFeature.lua
-- Native chunk: module_bytecode/000080_HeroFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ArmedForceDataTable = Facade.TableManager:GetTable("ArmedForceData")
local HeroFeature = class("HeroFeature", FeatureBase)

function HeroFeature:Ctor()
  self._featureType = EFeatureType.Hero
end

function HeroFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
end

function HeroFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  self:_InitFromHeroTable(id)
end

function HeroFeature:_InitFromHeroTable(id)
  local heroInfo = ItemConfigTool.GetHeroInfoById(id)
  if heroInfo then
    self.armedForceId = heroInfo.ArmedForceId
    self.armedForceInfo = ArmedForceDataTable[tostring(self.armedForceId)]
  else
    logbox("英雄id:", id, "不存在于英雄表中，请检查表格")
  end
end

function HeroFeature:IsHeroItem()
  return self._itemMainType == EItemType.Hero
end

function HeroFeature:GetArmId()
  return self.armedForceId
end

return HeroFeature
