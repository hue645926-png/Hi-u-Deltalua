-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>
-- Debug sources: @IVWeaponBPComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVWeaponBPComponen_truncated = {}

-- Original source @IVWeaponBPComponent.lua, lines 23-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:Ctor]
IVWeaponBPComponen_truncated.Ctor = function(self)
  self._showStyle = nil
  self._skinID = nil
  self._wtMainText = self:Wnd("wtMainText", UITextBlock)
  self._wtMysticalText = self:Wnd("wtMainText_3", UITextBlock)
  self._wtShadingIcon = self:Wnd("wIcon", UIImage)
  self._numberofSkins = nil
end

-- Original source @IVWeaponBPComponent.lua, lines 38-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:RefreshComponent]
IVWeaponBPComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  self:SelfHitTestInvisible()
  self._wtMainText:SelfHitTestInvisible()
  self._wtShadingIcon:SelfHitTestInvisible()
  self:fRefreshFunc()
end

-- Original source @IVWeaponBPComponent.lua, lines 53-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:GetWeaponBPData]
IVWeaponBPComponen_truncated.GetWeaponBPData = function(self, skinid)
  for key, _ in pairs(self.weaponBlueprint) do
    if key == tostring(skinid) then
      return self.weaponBlueprint[skinid]
    end
  end
  logerror("This skin is not a blueprint")
  return nil
end

-- Original source @IVWeaponBPComponent.lua, lines 65-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:SetTextColorAndOpacity]
IVWeaponBPComponen_truncated.SetTextColorAndOpacity = function(self, quality)
  local skinquality = quality
  skinquality = skinquality or ItemHelperTool.GetQualityTypeById(self._skinID)
  local linearColor = ItemConfigTool.GetItemQualityLinearColor(skinquality)
  if linearColor then
    self._wtShadingIcon:SetColorAndOpacity(linearColor)
  end
  local textColor = ItemConfigTool.GetItemQualityLinearColor(1)
  self._wtMainText:SetColorAndOpacity(FSlateColor(textColor))
end

-- Original source @IVWeaponBPComponent.lua, lines 79-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:GetBrandID]
IVWeaponBPComponen_truncated.GetBrandID = function(self)
  logerror("蓝图数据未配置")
  return 0
end

-- Original source @IVWeaponBPComponent.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:GetIconPath]
IVWeaponBPComponen_truncated.GetIconPath = function(self)
  return nil
end

-- Original source @IVWeaponBPComponent.lua, lines 100-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:GetSkinName]
IVWeaponBPComponen_truncated.GetSkinName = function(self)
  local weaponBPData = WeaponHelperTool.GetWeaponBluePrintData(self._skinID)
  if weaponBPData then
    local weaponBPName = weaponBPData.BlueprintName
    local skinNameArray = string.split(weaponBPName, "-")
    local skinName
    if skinNameArray then
      skinName = skinNameArray[2] and skinNameArray[2] or weaponBPName
    end
    return skinName
  end
  return ""
end

-- Original source @IVWeaponBPComponent.lua, lines 114-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:_GetSkinName]
IVWeaponBPComponen_truncated.GetSkinName__L114_124 = function(self)
  local skinData = ItemConfigTool.GetItemConfigById(self._skinID)
  if skinData then
    if skinData.Name then
      local skinNameArray = string.split(skinData.Name, "-")
      return skinNameArray[#skinNameArray]
    end
  else
    logerror("道具表中没有id为 %d 的道具信息", self._skinID)
  end
end

-- Original source @IVWeaponBPComponent.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:SetShowStyle]
IVWeaponBPComponen_truncated.SetShowStyle = function(self, showStyle)
  self._showStyle = showStyle
end

-- Original source @IVWeaponBPComponent.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:SetWeaponSkinID]
IVWeaponBPComponen_truncated.SetWeaponSkinID = function(self, skinid)
  self._skinID = skinid
end

-- Original source @IVWeaponBPComponent.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:SetWeaponSkinsNumber]
IVWeaponBPComponen_truncated.SetWeaponSkinsNumber = function(self, number)
  self._numberofSkins = number
end

-- Original source @IVWeaponBPComponent.lua, lines 142-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:ShowIconOnly]
IVWeaponBPComponen_truncated.ShowIconOnly = function(self)
  self._wtShadingIcon:SelfHitTestInvisible()
  self._wtMainText:Collapsed()
  local imagePath = CommonWidgetConfig.DefaultWeaponBluePrintIcon
  self._wtShadingIcon:AsyncSetImagePath(imagePath)
end

-- Original source @IVWeaponBPComponent.lua, lines 151-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:ShowTextOnly]
IVWeaponBPComponen_truncated.ShowTextOnly = function(self)
  self._wtShadingIcon:Collapsed()
  self._wtMainText:SelfHitTestInvisible()
  local skinName = self:_GetSkinName() or ""
  self._wtMainText:SetText(skinName)
  self:SetTextColorAndOpacity()
end

-- Original source @IVWeaponBPComponent.lua, lines 162-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:ShowIconAndText]
IVWeaponBPComponen_truncated.ShowIconAndText = function(self)
  self._wtShadingIcon:SelfHitTestInvisible()
  self._wtMainText:SelfHitTestInvisible()
  local skinquality = ItemHelperTool.GetQualityTypeById(self._skinID)
  local itemConfig = ItemConfigTool.GetItemConfigById(self._skinID)
  if itemConfig and isvalid(itemConfig) and itemConfig.Quality ~= skinquality and itemConfig.Quality and itemConfig.Quality ~= 0 then
    skinquality = itemConfig.Quality
  end
  local iconPath = CollectionConfig.QualityIconMapping[skinquality]
  if iconPath and iconPath ~= "None" then
    self._wtShadingIcon:AsyncSetImagePath(iconPath)
  else
    self._wtShadingIcon:Collapsed()
  end
  local skinName = self:_GetSkinName() or ""
  self._wtMainText:SetText(skinName)
  self:SetTextColorAndOpacity(skinquality)
end

-- Original source @IVWeaponBPComponent.lua, lines 189-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:ShowIconAndNoEquipText]
IVWeaponBPComponen_truncated.ShowIconAndNoEquipText = function(self)
  self._wtShadingIcon:Collapsed()
  self._wtMainText:SelfHitTestInvisible()
  local imagePath = CommonWidgetConfig.DefaultWeaponBluePrintIcon
  self._wtShadingIcon:AsyncSetImagePath(imagePath)
  local txt = StringUtil.PluralTextFormat(CommonWidgetConfig.Loc.notEquipBluePrint, {
    NumOfBP = self._numberofSkins
  })
  self._wtMainText:SetText(txt)
  self:SetTextColorAndOpacity(1)
end

-- Original source @IVWeaponBPComponent.lua, lines 218-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:EquippedBpShowStyle]
IVWeaponBPComponen_truncated.EquippedBpShowStyle = function(self)
  self._wtMainText:Collapsed()
  self:SetCppValue("Type", 0)
  self:SetStyle(1)
  local iconPath = CommonWidgetConfig.DefaultWeaponBluePrintIcon
  if iconPath and iconPath ~= "None" then
    self._wtShadingIcon:SelfHitTestInvisible()
    self._wtShadingIcon:AsyncSetImagePath(iconPath)
  else
    self._wtShadingIcon:Collapsed()
    logerror("未给该枪械蓝图配置底纹")
  end
  self:SetTextColorAndOpacity()
end

-- Original source @IVWeaponBPComponent.lua, lines 236-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:GainedBpNoEquip]
IVWeaponBPComponen_truncated.GainedBpNoEquip = function(self)
  self._wtMainText:Collapsed()
  self._wtShadingIcon:SelfHitTestInvisible()
  local imagePath = CommonWidgetConfig.DefaultWeaponBluePrintIcon
  self._wtShadingIcon:AsyncSetImagePath(imagePath)
  self:SetTextColorAndOpacity(1)
  self:SetCppValue("Type", 1)
  self:SetStyle(1)
end

-- Original source @IVWeaponBPComponent.lua, lines 248-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:fRefreshFunc]
IVWeaponBPComponen_truncated.fRefreshFunc = function(self)
  if self._showStyle == ShowWeaaponBp.NameAndShading then
    self:ShowIconAndText()
  elseif self._showStyle == ShowWeaaponBp.OnlyName then
    self:ShowTextOnly()
  elseif self._showStyle == ShowWeaaponBp.ShadingAndNoEquipText then
    self:ShowIconAndNoEquipText()
  elseif self._showStyle == ShowWeaaponBp.EquippedBp then
    self:EquippedBpShowStyle()
  elseif self._showStyle == ShowWeaaponBp.GainedBp then
    self:GainedBpNoEquip()
  end
end

-- Original source @IVWeaponBPComponent.lua, lines 265-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:ResetData]
IVWeaponBPComponen_truncated.ResetData = function(self)
  self._showStyle = nil
  self._skinID = nil
  self._numberofSkins = nil
  self._wtMysticalText:Collapsed()
end

-- Original source @IVWeaponBPComponent.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:SetShowType]
IVWeaponBPComponen_truncated.SetShowType = function(self, showType)
  self:SetStyle(showType)
end

-- Original source @IVWeaponBPComponent.lua, lines 276-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVWeaponBPComponen<truncated>][string:SetMysticalInfo]
IVWeaponBPComponen_truncated.SetMysticalInfo = function(self, text)
  self._wtMysticalText:SelfHitTestInvisible()
  self._wtMysticalText:SetText(text)
end

return IVWeaponBPComponen_truncated
