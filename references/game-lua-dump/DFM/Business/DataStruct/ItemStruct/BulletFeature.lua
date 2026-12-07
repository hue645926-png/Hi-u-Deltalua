-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.BulletFeature
-- Debug source: @BulletFeature.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/BulletFeature.lua
-- Native chunk: module_bytecode/000074_BulletFeature.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local FeatureBase = require("DFM.Business.DataStruct.ItemStruct.FeatureBase")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local BulletFeature = class("BulletFeature", FeatureBase)

function BulletFeature:Ctor()
  self._featureType = EFeatureType.Bullet
  self.buffId = nil
  self.bulletType = 1
  self.specRecIds = nil
  self.penetrateLevel = 0
end

function BulletFeature:InitFromItemId(id)
  FeatureBase.InitFromItemId(self, id)
  self:_InitFromTable(id)
  self:GetParentItem():ForceSetBindType(PropBindingType.BindingNotBind)
end

function BulletFeature:InitFromProp(propData)
  FeatureBase.InitFromProp(self, propData)
end

function BulletFeature:InitFromCppInfo(cppInfo)
  FeatureBase.InitFromCppInfo(self, cppInfo)
end

function BulletFeature:_InitFromTable(id)
  local bulletCfg = WeaponHelperTool.GetAmmoConfig(id)
  if bulletCfg then
    self.penetrateLevel = bulletCfg.PenetrateLevel
    self.buffId = bulletCfg.BuffId
    self.bulletType = bulletCfg.Type
    self.specRecIds = bulletCfg.SpecRecIds
  end
end

return BulletFeature
