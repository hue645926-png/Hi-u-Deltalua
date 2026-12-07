-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.PathOfGrowthItem
-- Debug sources: @PathOfGrowthItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PathOfGrowthItem = {}

-- Original source @PathOfGrowthItem.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItem][string:Ctor]
PathOfGrowthItem.Ctor = function(self)
  self._wtItemView = self:Wnd("wtItemView", GunUnlockGrowthRoadListItem)
  self._wtItemTypeTxt = self:Wnd("wtItemTypeTxt", UITextBlock)
  self._wtItemNameBg = self:Wnd("wtItemNameBg", UIImage)
  self._wtItemNameTxt = self:Wnd("wtItemNameTxt", UITextBlock)
end

-- Original source @PathOfGrowthItem.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItem][string:OnInitExtraData]
PathOfGrowthItem.OnInitExtraData = function(self, itemData, bIsUnlocked)
  self._itemData = itemData
  self._bIsUnlocked = bIsUnlocked or false
end

-- Original source @PathOfGrowthItem.lua, lines 22-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItem][string:OnShowBegin]
PathOfGrowthItem.OnShowBegin = function(self)
  if self._itemData then
    if IsHD() then
      self._wtItemView:SetItemSize(369, 369)
    else
      self._wtItemView:SetItemSize(278, 278)
    end
    self._wtItemView:SetPropIcon(self._itemData)
    if self._itemData.iconType == 1 then
      self._wtItemTypeTxt:SetText(self._itemData.itemType)
      self._wtItemNameTxt:SetText(self._itemData.itemName)
    else
      self._wtItemTypeTxt:SetText(Module.Reward.Config.Loc.Item)
      self._wtItemNameTxt:SetText(self._itemData.itemName)
    end
    if self._itemData.isEmpty == true then
      self._wtItemNameBg:Collapsed()
    else
      self._wtItemNameBg:Visible()
    end
  end
  self._wtItemView:IsUnLock(self:IsUnLockedBySOL(self._itemData) or self._bIsUnlocked)
  self._wtItemView:IsChecked(false)
end

-- Original source @PathOfGrowthItem.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItem][string:SetIsUnLock]
PathOfGrowthItem.SetIsUnLock = function(self, bIsUnlocked)
  self._wtItemView:IsUnLock(self:IsUnLockedBySOL(self._itemData) or bIsUnlocked)
end

-- Original source @PathOfGrowthItem.lua, lines 52-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItem][string:IsUnLockedBySOL]
PathOfGrowthItem.IsUnLockedBySOL = function(self, itemData)
  if itemData == nil or itemData.battleType ~= 2 then
    return false
  end
  local item = itemData.itemData
  if item == nil or item.GetFeature == nil then
    return false
  end
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local weapon = Server.InventoryServer:GetItemsById(tonumber(item.id), ESlotGroup.MPApply)
    if weapon and 0 < #weapon then
      return true
    end
  end
  return false
end

-- Original source @PathOfGrowthItem.lua, lines 73-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthItem][string:OnShow]
PathOfGrowthItem.OnShow = function(self)
end

return PathOfGrowthItem
