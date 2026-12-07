-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem
-- Debug sources: @ItemWeaponBluePrintItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemWeaponBluePrintItem = {}

-- Original source @ItemWeaponBluePrintItem.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:Ctor]
ItemWeaponBluePrintItem.Ctor = function(self)
  self.wIcon = self:Wnd("wIcon", UIImage)
  self.wtMainText = self:Wnd("wtMainText", UITextBlock)
end

-- Original source @ItemWeaponBluePrintItem.lua, lines 21-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:OnInitExtraData]
ItemWeaponBluePrintItem.OnInitExtraData = function(self)
end

-- Original source @ItemWeaponBluePrintItem.lua, lines 24-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:UpdateBPInfo]
ItemWeaponBluePrintItem.UpdateBPInfo = function(self, item)
  if not item then
    return
  end
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  local isWeaponBP = weaponFeature:IsEquipWeaponBP()
  local skinId = weaponFeature:GetSkinId()
  self.wtMainText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.wIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local qualityColor
  if skinId ~= 0 then
    self.wtMainText:SetText(self:_GetSkinName(skinId))
    qualityColor = ItemConfigTool.GetItemQualityLinearColor(self:_GetWeaponBPData(skinId).quality)
  else
    self.wtMainText:SetVisibility(ESlateVisibility.Collapsed)
    self.wIcon:SetVisibility(ESlateVisibility.Collapsed)
    self:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.wIcon:AsyncSetImagePath(self:_GetIconPath(skinId))
  if qualityColor then
    self.wIcon:SetColorAndOpacity(qualityColor)
    self.wtMainText:SetColorAndOpacity(FSlateColor(qualityColor))
  end
end

-- Original source @ItemWeaponBluePrintItem.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:_GetBattlePositionID]
ItemWeaponBluePrintItem.GetBattlePositionID = function(self, skinId)
  logerror("蓝图数据未配置")
  return 0
end

-- Original source @ItemWeaponBluePrintItem.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:_GetIconPath]
ItemWeaponBluePrintItem.GetIconPath = function(self, skinId)
  return nil
end

-- Original source @ItemWeaponBluePrintItem.lua, lines 106-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:_GetSkinName]
ItemWeaponBluePrintItem.GetSkinName = function(self, skinId)
  local skinName = ItemConfigTool.GetItemConfigById(skinId).Name
  if skinName then
    local skinNameArray = string.split(skinName, "-")
    return skinNameArray[#skinNameArray]
  end
end

-- Original source @ItemWeaponBluePrintItem.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:_GetWeaponBPData]
ItemWeaponBluePrintItem.GetWeaponBPData = function(self, skinId)
  return Server.CollectionServer:GetWeaponSkinIfOwned(skinId)
end

-- Original source @ItemWeaponBluePrintItem.lua, lines 130-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemWeaponBluePrintItem][string:_GetWeaponBPCfg]
ItemWeaponBluePrintItem.GetWeaponBPCfg = function(self, skinid)
  for key, _ in pairs(WeaponBlueprintDesc) do
    if key == tostring(skinid) then
      return WeaponBlueprintDesc[skinid]
    end
  end
  logerror("This skin is not a blueprint")
  return nil
end

return ItemWeaponBluePrintItem
