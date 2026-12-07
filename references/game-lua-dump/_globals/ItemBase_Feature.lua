-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ItemBase_Feature.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemBase_Feature = {}

-- Original source @ItemBase_Feature.lua, lines 25-71.
-- First live path: PRIMARY._G[string:ItemBase][string:_InitFeatureById]
ItemBase_Feature.ItemBase_InitFeatureById = function(self, id)
  local itemMainType = ItemHelperTool.GetMainTypeById(id)
  local itemSubType = ItemHelperTool.GetSubTypeById(id)
  local keyBoxUnlockItemSubType = 11
  local targetFeatureClass
  if itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver or itemMainType == EItemType.PoorWeapon or itemMainType == EItemType.WeaponSkin then
    targetFeatureClass = WeaponFeature
  elseif itemMainType == EItemType.ExtendItem and itemSubType == keyBoxUnlockItemSubType then
    targetFeatureClass = KeyBoxUnlockItemFeature
  elseif itemMainType == EItemType.Equipment or itemMainType == EItemType.ExtendItem and itemSubType ~= keyBoxUnlockItemSubType then
    targetFeatureClass = EquipmentFeature
  elseif itemMainType == EItemType.Medicine then
    targetFeatureClass = HealthFeature
  elseif itemMainType == EItemType.Hero then
    targetFeatureClass = HeroFeature
  elseif itemMainType == EItemType.GadgetItem then
    targetFeatureClass = GadgetFeature
  elseif itemMainType == EItemType.SkillItem then
    targetFeatureClass = GadgetFeature
  elseif itemMainType == EItemType.Gift then
    targetFeatureClass = RewardFeature
  elseif itemMainType == EItemType.Adapter then
    targetFeatureClass = AdapterFeature
  elseif itemMainType == EItemType.WeaponPerk then
    targetFeatureClass = WeaponPerkFeature
  elseif itemMainType == EItemType.CollectableItem and itemSubType == ECollectableType.Key then
    targetFeatureClass = KeyFeature
  elseif itemMainType == EItemType.Bullet then
    targetFeatureClass = BulletFeature
  elseif itemMainType == EItemType.Vehicle or itemMainType == EItemType.VehicleAdapter or itemMainType == EItemType.VehicleSkin then
    targetFeatureClass = VehicleFeature
  elseif itemMainType == EItemType.HeroAccessory and itemSubType == EHeroAccessroy.SoldierProp then
    targetFeatureClass = HeroPropsFeature
  else
    targetFeatureClass = DefaultFeature
  end
  self._feature = targetFeatureClass:NewIns()
  self._feature:SetParentItem(self)
  self._feature:InitFromItemId(id)
  self.bUseRenderTexture = self:_GetbUseRenderTexture(itemMainType)
  self:CreateMPHeroItemSkinRawPropInfo()
end

-- Original source @ItemBase_Feature.lua, lines 74-76.
-- First live path: PRIMARY._G[string:ItemBase][string:_InitFeatureByProp]
ItemBase_Feature.ItemBase_InitFeatureByProp = function(self, propData)
  self._feature:InitFromProp(propData)
end

-- Original source @ItemBase_Feature.lua, lines 78-80.
-- First live path: PRIMARY._G[string:ItemBase][string:_InitFeatureByCppInfo]
ItemBase_Feature.ItemBase_InitFeatureByCppInfo = function(self, cppInfo)
  self._feature:InitFromCppInfo(cppInfo)
end

-- Original source @ItemBase_Feature.lua, lines 87-98.
-- First live path: PRIMARY._G[string:ItemBase][string:GetFeature]
ItemBase_Feature.ItemBase_GetFeature = function(self, featureType)
  if featureType == nil then
    return self._feature
  end
  if self._feature and self._feature:GetFeatureType() == featureType then
    return self._feature
  else
  end
  return nil
end

-- Original source @ItemBase_Feature.lua, lines 104-110.
-- First live path: PRIMARY._G[string:ItemBase][string:GetFeatureType]
ItemBase_Feature.ItemBase_GetFeatureType = function(self)
  if self._feature then
    return self._feature:GetFeatureType()
  end
  return EFeatureType.None
end

-- Original source @ItemBase_Feature.lua, lines 112-114.
-- First live path: PRIMARY._G[string:ItemBase][string:RefreshIsUseRenderTexture]
ItemBase_Feature.ItemBase_RefreshIsUseRenderTexture = function(self)
  self.bUseRenderTexture = self:_GetbUseRenderTexture(ItemHelperTool.GetMainTypeById(self._id))
end

-- Original source @ItemBase_Feature.lua, lines 116-149.
-- First live path: PRIMARY._G[string:ItemBase][string:_GetbUseRenderTexture]
ItemBase_Feature.ItemBase_GetbUseRenderTexture = function(self, itemType)
  if self._feature.IsWeapon and self._feature:IsWeapon() then
    return true
  end
  if self._feature.IsAdapter and self._feature:IsAdapter() then
    return true
  end
  if self._feature.IsPendant and self._feature:IsPendant() then
    return true
  end
  if itemType == EItemType.WeaponSkin then
    return true
  end
  local heroPropsFeature = self:GetFeature(EFeatureType.HeroProps)
  if heroPropsFeature and heroPropsFeature:IsNeedRHI() then
    return true
  end
  if itemType == EItemType.Vehicle or itemType == EItemType.VehicleAdapter or itemType == EItemType.VehicleSkin then
    return true
  end
  return false
end

-- Original source @ItemBase_Feature.lua, lines 152-162.
-- First live path: PRIMARY._G[string:ItemBase][string:IsUseRenderTexture]
ItemBase_Feature.ItemBase_IsUseRenderTexture = function(self)
  if self.bUseRenderTexture == true then
    return true
  end
  if self:IsMPHeroItem() then
    return true
  end
  return false
end

-- Original source @ItemBase_Feature.lua, lines 164-183.
-- First live path: PRIMARY._G[string:ItemBase][string:CreateMPHeroItemSkinRawPropInfo]
ItemBase_Feature.ItemBase_CreateMPHeroItemSkinRawPropInfo = function(self)
  if self:IsMPHeroItem() then
    local baseArmedPropId = self.id
    local armedSkinDataRow = Facade.TableManager:GetRowByKey("ArmProp/ArmedPropSkinDataTable", tostring(self.id))
    local isSkin = false
    if armedSkinDataRow then
      baseArmedPropId = armedSkinDataRow.BaseArmedPropID
      isSkin = true
    end
    local equipItem = Server.InventoryServer:GetMPItemByID(baseArmedPropId)
    if not equipItem then
      logerror("ItemBase:CreateMPHeroItemSkinRawPropInfo equipItem is nil, baseArmedPropId: " .. tostring(baseArmedPropId) .. ", isSkin: " .. tostring(isSkin))
      return
    end
    self._MPHeroItemSkinRawPropInfo = clone(equipItem:GetRawPropInfo())
    if self._MPHeroItemSkinRawPropInfo and self._MPHeroItemSkinRawPropInfo.weapon then
      self._MPHeroItemSkinRawPropInfo.weapon.skin_id = isSkin and self.id or 0
    end
  end
end

return ItemBase_Feature
