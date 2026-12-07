-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent
-- Debug sources: @ItemDurabilityComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDurabilityComponent = {}

-- Original source @ItemDurabilityComponent.lua, lines 11-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent][string:SelfShouldShow]
ItemDurabilityComponent.SelfShouldShow = function(item)
  local bShouldShow = false
  if item then
    local itemFeature = item:GetFeature()
    local featureType = itemFeature:GetFeatureType()
    if featureType == EFeatureType.Equipment then
      bShouldShow = itemFeature:IsPlayerEquipment()
    elseif featureType == EFeatureType.Health then
      bShouldShow = itemFeature.isDurabilityItem
    elseif featureType == EFeatureType.WeaponPerk then
      bShouldShow = true
    end
    return bShouldShow
  end
  return bShouldShow
end

-- Original source @ItemDurabilityComponent.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent][string:Ctor]
ItemDurabilityComponent.Ctor = function(self)
  self._wtPbStamina = self:Wnd("wtDurabilityPercent", UIProgressBar)
  self._wtDurabilityText = self:Wnd("wtDurabilityText", UITextBlock)
end

-- Original source @ItemDurabilityComponent.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent][string:OnOpen]
ItemDurabilityComponent.OnOpen = function(self)
end

-- Original source @ItemDurabilityComponent.lua, lines 40-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent][string:SetItem]
ItemDurabilityComponent.SetItem = function(self, item, bForceShowPercent)
  self:_InternalSetItem(item, bForceShowPercent)
  local itemFeatureType = item:GetFeatureType()
  local bShow = false
  if itemFeatureType == EFeatureType.Equipment then
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    if equipmentFeature:IsHelmet() then
      bShow = true
      self._wtDurabilityText:SetText(string.format("<ItemView_Default>%d%%</>", equipmentFeature.headDamagesReduction))
    elseif equipmentFeature:IsBreastPlate() then
      bShow = true
      self._wtDurabilityText:SetText(string.format("<ItemView_Default>%d</>", equipmentFeature.maxArmorValue))
    else
      bShow = false
    end
  end
  if bShow then
    self:SelfHitTestInvisible()
  else
    self:Collapsed()
  end
end

-- Original source @ItemDurabilityComponent.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent][string:_InternalSetItem]
ItemDurabilityComponent.InternalSetItem = function(self, item, bForceShowPercent)
  self._wtPbStamina:Collapsed()
end

-- Original source @ItemDurabilityComponent.lua, lines 70-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent][string:_InternalSetItem_Old]
ItemDurabilityComponent.InternalSetItem_Old = function(self, item, bForceShowPercent)
  bForceShowPercent = setdefault(bForceShowPercent, false)
  if not item or not ItemDurabilityComponent.SelfShouldShow(item) then
    self:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local cur, max = 0, 0
  if featureType == EFeatureType.Equipment then
    cur, max = itemFeature:GetDurabilityValue()
  elseif featureType == EFeatureType.WeaponPerk then
    cur = itemFeature:GetDurability()
    max = itemFeature:GetMaxDurability()
  elseif featureType == EFeatureType.Health then
    cur, max = itemFeature:GetDurabilityValue()
  else
    self:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  local isLowDurability = false
  local lowDurabilityPercent = DFMGlobalConst.GetGlobalConstNumber("LowDurabilityPercent", 0.3)
  if max == 0 then
    isLowDurability = false
  else
    isLowDurability = lowDurabilityPercent >= cur / max
  end
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if item:IsEquipped() or bForceShowPercent then
    if (itemFeature.maxDurability or 0) ~= 0 then
      local percent = (itemFeature.curDurability or 0) / (itemFeature.maxDurability or 0)
      self._wtPbStamina:SetPercent(1 - percent)
      self._wtPbStamina:HitTestInvisible()
    else
      self._wtPbStamina:Collapsed()
    end
  else
    self._wtPbStamina:Collapsed()
  end
end

return ItemDurabilityComponent
