-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair
-- Debug sources: @ItemViewRepair.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewRepair = {}

-- Original source @ItemViewRepair.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:Ctor]
ItemViewRepair.Ctor = function(self)
  self._item = nil
  self._dragItem = nil
  self._bCanRepairState = nil
end

-- Original source @ItemViewRepair.lua, lines 20-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:OnInitExtraData]
ItemViewRepair.OnInitExtraData = function(self, item, dragItem)
  self._item = item
  self._dragItem = dragItem
  if self:_CheckDragItemType() and self:_CheckItemDurability() then
    self:_SetStyle(1)
    self._bCanRepairState = true
  else
    self:_SetStyle(0)
    self._bCanRepairState = false
  end
end

-- Original source @ItemViewRepair.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:EnableComponent]
ItemViewRepair.EnableComponent = function(self, bEnable)
  IVComponentBase.EnableComponent(self, bEnable)
end

-- Original source @ItemViewRepair.lua, lines 40-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:RefreshComponent]
ItemViewRepair.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  if not Module.CommonWidget.Field._bShowDurability then
    self:Collapsed()
    return
  end
  self:Collapsed()
  local equipmentFeature = self._item:GetFeature(EFeatureType.Equipment)
  local adapterFeature = self._item:GetFeature(EFeatureType.Adapter)
  local weawponFeature = self._item:GetFeature(EFeatureType.Weapon)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    self.cur = equipmentFeature.curDurability
    self.max = equipmentFeature.maxDurability
    self:SetText(1)
  elseif weawponFeature then
    weawponFeature:ForEachPropInfo(function(propInfo)
      local itemBase = ItemBase:New(propInfo.id)
      itemBase:SetRawPropInfo(propInfo)
      local adapterFeature = itemBase:GetFeature(EFeatureType.Adapter)
      if adapterFeature then
        local beforeAttackInfo = adapterFeature:GetBeforAttackerInfo()
        if beforeAttackInfo then
          self.beforeLevel = beforeAttackInfo.level
        end
        local nowAttackInfo = adapterFeature:GetAttackerInfo()
        if nowAttackInfo and beforeAttackInfo then
          self.cur = nowAttackInfo.durabilty
          self.max = nowAttackInfo.maxDurabilty
          self.level = nowAttackInfo.level
          self.weaponAdapterItem = itemBase
          self:SetText(3)
        end
      end
    end)
  end
end

-- Original source @ItemViewRepair.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:_SetStyle]
ItemViewRepair.SetStyle = function(self, styleIndex)
  self:SetType(styleIndex)
end

-- Original source @ItemViewRepair.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:_CheckDragItemType]
ItemViewRepair.CheckDragItemType = function(self)
  return Module.Inventory:CheckDragItemType(self._dragItem.id, self._item)
end

-- Original source @ItemViewRepair.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:_CheckItemDurability]
ItemViewRepair.CheckItemDurability = function(self)
  return Module.Inventory:CheckItemDurability(self._item)
end

-- Original source @ItemViewRepair.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:RefreshRepairHint]
ItemViewRepair.RefreshRepairHint = function(self, item, dragItem)
  self:OnInitExtraData(item, dragItem)
end

-- Original source @ItemViewRepair.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewRepair][string:GetIsCanRepair]
ItemViewRepair.GetIsCanRepair = function(self)
  return self._bCanRepairState
end

return ItemViewRepair
