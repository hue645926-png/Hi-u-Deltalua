-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView
-- Debug sources: @BasePerkView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BasePerkView = {}

-- Original source @BasePerkView.lua, lines 21-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:Ctor]
BasePerkView.Ctor = function(self)
  self.item = nil
  self._refWeapon = nil
  self._refPerkInfo = nil
  self._bShowDurabilityPercentOnly = true
  self._wtRootSizeBox = self:Wnd("wtRootSizeBox", UIWidgetBase)
  self._wtRootCanvasPanel = self:Wnd("wtRootCanvasPanel", UIWidgetBase)
  self._wtEquippedRoot = self:Wnd("wtEquippedRoot", UIWidgetBase)
  self._wtEmptyRoot = self:Wnd("wtEmptyRoot", UIWidgetBase)
  self._wtDurability = self:Wnd("wtDurabilityBP", ItemDurabilityComponent)
  self._wtQualityBP = self:Wnd("wtQualityBP", UIWidgetBase)
  self._wtQualityIcon = self._wtQualityBP:Wnd("LeftBottomAngle", UIImage)
  self._wtPerkIconBP = self:Wnd("wtPerkIconBP", UIWidgetBase)
  self._wtPerkIcon = self._wtPerkIconBP:Wnd("ItemIcon", UIImage)
  self._wtDragValidHint = nil
  self._wtDragInValidHint = nil
end

-- Original source @BasePerkView.lua, lines 51-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:OnDragDetected]
BasePerkView.OnDragDetected = function(self, inGeometry, inDragDropEvent, operation)
  if not self.item then
    return
  end
  local previewItem = Module.CommonWidget:GetOrCreateDragItemView()
  local geometry = self:GetCachedGeometry()
  local viewSize = geometry:GetLocalSize()
  previewItem:SetItem(self.item, viewSize.X, viewSize.Y)
  operation.WidgetReference = self
  operation.DefaultDragVisual = previewItem
end

-- Original source @BasePerkView.lua, lines 68-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:OnDrop]
BasePerkView.OnDrop = function(self, inGeometry, inDragDropEvent, operation)
  self:_HideDragHint()
  if not self._refWeapon then
    return
  end
  local dragItemView = operation.DefaultDragVisual
  local item = dragItemView.item or dragItemView.item
  local perkFeature = item:GetFeature(EFeatureType.WeaponPerk)
  if not perkFeature then
    return
  end
  ItemOperaTool.EquipPerk2Weapon(perkFeature, self._refWeapon)
end

-- Original source @BasePerkView.lua, lines 87-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:OnDragEnter]
BasePerkView.OnDragEnter = function(self, inGeometry, inDragDropEvent, operation)
  if not self._refWeapon then
    self:_ShowDragInvalidHint()
    return
  end
  local dragItemView = operation.DefaultDragVisual
  local item = dragItemView.item or dragItemView.item
  local perkFeature = item:GetFeature(EFeatureType.WeaponPerk)
  if not perkFeature then
    self:_ShowDragInvalidHint()
    return
  end
  self:_ShowDragValidHint()
end

-- Original source @BasePerkView.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:OnDragLeave]
BasePerkView.OnDragLeave = function(self, inDragDropEvent, operation)
  self:_HideDragHint()
end

-- Original source @BasePerkView.lua, lines 117-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:SetPerkViewByWeapon]
BasePerkView.SetPerkViewByWeapon = function(self, weaponItem)
  self._refWeapon = weaponItem
  if weaponItem then
    local weaponFeature = weaponItem:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:HasPerk() then
      local perkInfo = weaponFeature:GetPerkInfo()
      self._refPerkInfo = perkInfo
      local tmpPerkItem = ItemBaseTool.BuildPerkItemFromWeapon(self._refWeapon)
      self.item = tmpPerkItem
      self:_SetPerkEquipped(perkInfo)
    else
      self._refPerkInfo = nil
      self.item = nil
      self:_SetPerkEmpty()
    end
  else
    self._refPerkInfo = nil
    self.item = nil
    self:_SetPerkEmpty()
  end
end

-- Original source @BasePerkView.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:SetShowDurabilityPercentOnly]
BasePerkView.SetShowDurabilityPercentOnly = function(self, bShowDurabilityPercentOnly)
  self._bShowDurabilityPercentOnly = bShowDurabilityPercentOnly
end

-- Original source @BasePerkView.lua, lines 149-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:SetOverrideSize]
BasePerkView.SetOverrideSize = function(self, length, height)
  if length then
    self._wtRootSizeBox:SetWidthOverride(length)
  else
    self._wtRootSizeBox:ClearWidthOverride()
  end
  if height then
    self._wtRootSizeBox:SetHeightOverride(height)
  else
    self._wtRootSizeBox:ClearHeightOverride()
  end
end

-- Original source @BasePerkView.lua, lines 171-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:_SetPerkEquipped]
BasePerkView.SetPerkEquipped = function(self, perkInfo)
  self._wtEquippedRoot:SelfHitTestInvisible()
  self._wtEmptyRoot:Collapsed()
  local perkId = perkInfo:GetItemId()
  local perkConfig = ItemConfigTool.GetItemConfigById(perkId)
  if perkConfig then
    local quality = perkConfig.Quality
    ItemConfigTool.SetQualityColorByQuality(self._wtQualityIcon, quality)
  end
  local itemAssetRow = ItemConfigTool.GetItemAssetById(perkId)
  if itemAssetRow then
    local iconPath = itemAssetRow.ItemIconPath
    RuntimeIconTool.SetStaticIcon(iconPath, self._wtPerkIcon)
  end
  self._wtDurability:SetItem(self.item, self._bShowDurabilityPercentOnly)
end

-- Original source @BasePerkView.lua, lines 191-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:_SetPerkEmpty]
BasePerkView.SetPerkEmpty = function(self)
  self._wtEquippedRoot:Collapsed()
  self._wtEmptyRoot:SelfHitTestInvisible()
end

-- Original source @BasePerkView.lua, lines 196-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:_ShowDragValidHint]
BasePerkView.ShowDragValidHint = function(self)
  self:_HideDragHint()
  if not self._wtDragValidHint then
    self._wtDragValidHint = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.CommonValidBox)
    UIUtil.AddWidgetToParent_Full(self._wtDragValidHint, self._wtRootCanvasPanel)
  end
  self._wtDragValidHint:SelfHitTestInvisible()
end

-- Original source @BasePerkView.lua, lines 206-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:_ShowDragInvalidHint]
BasePerkView.ShowDragInvalidHint = function(self)
  self:_HideDragHint()
  if not self._wtDragInValidHint then
    self._wtDragInValidHint = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.CommonInValidBox)
    UIUtil.AddWidgetToParent_Full(self._wtDragInValidHint, self._wtRootCanvasPanel)
  end
  self._wtDragInValidHint:SelfHitTestInvisible()
end

-- Original source @BasePerkView.lua, lines 216-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.PerkView.BasePerkView][string:_HideDragHint]
BasePerkView.HideDragHint = function(self)
  if self._wtDragValidHint then
    self._wtDragValidHint:Collapsed()
  end
  if self._wtDragInValidHint then
    self._wtDragInValidHint:Collapsed()
  end
end

return BasePerkView
