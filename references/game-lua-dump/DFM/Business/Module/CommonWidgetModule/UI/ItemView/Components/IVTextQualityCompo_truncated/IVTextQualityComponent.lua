-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>
-- Debug sources: @IVTextQualityComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVTextQualityCompo_truncated = {}

-- Original source @IVTextQualityComponent.lua, lines 16-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:Ctor]
IVTextQualityCompo_truncated.Ctor = function(self)
  self._wtMainPanel = self:Wnd("wtMainPanel", UIWidgetBase)
  self._wtMainText = self:Wnd("wtMainText", UITextBlock)
  self._qualityComp = self:Wnd("WBP_SlotCompName", IVComponentBase)
  self._horizonBox = self:Wnd("HorizontalBox", UIWidgetBase)
  self._verticalBox = self:Wnd("VerticalBox", UIWidgetBase)
  self._wtSecText = self:Wnd("wtSecText", UITextBlock)
  self.setBaseName = false
  self._bCrossoverLabel = false
end

-- Original source @IVTextQualityComponent.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:OnClose]
IVTextQualityCompo_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._horizonBox)
end

-- Original source @IVTextQualityComponent.lua, lines 34-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:RefreshComponent]
IVTextQualityCompo_truncated.RefreshComponent = function(self)
  self:_RefreshItemQuality()
  self:_RefreshItemName()
  self:SetLinkageType()
  self:SetEllipsis(false)
end

-- Original source @IVTextQualityComponent.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:GetCompSize]
IVTextQualityCompo_truncated.GetCompSize = function(self)
  if isvalid(self._horizonBox) then
    return self._horizonBox:GetDesiredSize()
  end
end

-- Original source @IVTextQualityComponent.lua, lines 55-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:SetEllipsis]
IVTextQualityCompo_truncated.SetEllipsis = function(self, bEllipsis)
  if bEllipsis then
    self._wtMainText:SetTextOverflowAutoEllipse(ETextOverflowPolicy.SingleWordsEllipsis)
  else
    self._wtMainText:SetTextOverflowAutoEllipse(ETextOverflowPolicy.Default)
  end
end

-- Original source @IVTextQualityComponent.lua, lines 70-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:SetMainTxt]
IVTextQualityCompo_truncated.SetMainTxt = function(self, Text)
  local txt = Text and Text or ""
  if self._wtMainText then
    self._wtMainText:SetText(txt)
  end
end

-- Original source @IVTextQualityComponent.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:SetMainTxtOnly]
IVTextQualityCompo_truncated.SetMainTxtOnly = function(self, Text)
  self._qualityComp:Collapsed()
  local txt = Text and Text or ""
  if self._wtMainText then
    self._wtMainText:SetText(txt)
  end
end

-- Original source @IVTextQualityComponent.lua, lines 91-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:_RefreshItemQuality]
IVTextQualityCompo_truncated.RefreshItemQuality = function(self)
  if not self._qualityComp then
    return
  end
  if self.setBaseName or not self._item then
    self._qualityComp:Collapsed()
    return
  end
  local bInMp = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
  if bInMp then
    local itemFeature = self._item and self._item:GetFeature()
    local isWeapon = itemFeature and itemFeature.IsWeapon and itemFeature:IsWeapon()
    local isAdapter = itemFeature and itemFeature.IsAdapter and itemFeature:IsAdapter()
    local isVehicle = self._item and self._item:GetFeature(EFeatureType.Vehicle)
    if isAdapter or isVehicle and not isVehicle:IsVehicleSkin() then
      self._qualityComp:Collapsed()
      return
    end
  end
  if self:IsSpecialQuality() then
    local quality = self:_GetMysticalQuality() and self:_GetMysticalQuality() or self._item.quality
    self._qualityComp:SetCppValue("BpType", quality)
    self._qualityComp:BP_SetType()
    self._qualityComp:SelfHitTestInvisible()
  else
    self._qualityComp:Collapsed()
  end
end

-- Original source @IVTextQualityComponent.lua, lines 120-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:_RefreshItemName]
IVTextQualityCompo_truncated.RefreshItemName = function(self)
  if not self._wtMainText or not self._item then
    return
  end
  local mysticalName = self:_GetMysticalName()
  local txt = mysticalName and mysticalName or self._item.name
  self._wtMainText:SetText(txt)
end

-- Original source @IVTextQualityComponent.lua, lines 130-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:_GetMysticalName]
IVTextQualityCompo_truncated.GetMysticalName = function(self)
  local itemFeatureType = self._item and self._item:GetFeatureType()
  local itemFeature = self._item and self._item:GetFeature()
  local mysticalName = self._item and self._item.name
  if self.setBaseName then
    if itemFeatureType and itemFeatureType == EFeatureType.Weapon then
    elseif itemFeature and itemFeature.IsPendant and itemFeature:IsPendant() then
      mysticalName = self:_GetMysticalPendantName()
    end
  else
    if itemFeatureType and itemFeatureType == EFeatureType.Weapon then
      mysticalName = self:_GetMysticalSkinName()
    elseif itemFeature and itemFeature.IsPendant and itemFeature:IsPendant() then
      mysticalName = self:_GetMysticalPendantName()
    elseif self._item:IsMPHeroItemSkin() then
      local skinID = self._item.GetWeaponSkinIDFromPropInfo(self._item:GetMPHeroItemSkinRawPropInfo())
      mysticalName = ItemConfigTool.GetItemConfigById(skinID).Name
    end
    return mysticalName
  end
end

-- Original source @IVTextQualityComponent.lua, lines 152-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:_GetMysticalSkinName]
IVTextQualityCompo_truncated.GetMysticalSkinName = function(self)
  local itemNameTxt
  local weaponFeature = self._item and self._item:GetFeature(EFeatureType.Weapon)
  local mysticalPropInfo
  if weaponFeature and (weaponFeature:IsWeapon() or weaponFeature:IsWeaponSkin()) then
    local weaponDesc = self._item:GetRawDescObj()
    mysticalPropInfo = weaponDesc and weaponDesc:GetSkinInfo()
    if mysticalPropInfo and mysticalPropInfo.SkinId ~= 0 then
      local itemInfo = ItemConfigTool.GetItemConfigById(mysticalPropInfo.SkinId)
      if not string.isempty(mysticalPropInfo.CustomName) then
        itemNameTxt = mysticalPropInfo.CustomName
      else
        itemNameTxt = itemInfo and itemInfo.Name or ""
      end
    end
  end
  return itemNameTxt
end

-- Original source @IVTextQualityComponent.lua, lines 172-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:_GetMysticalPendantName]
IVTextQualityCompo_truncated.GetMysticalPendantName = function(self)
  local itemNameTxt, mysticalPendantPropInfo
  local itemFeature = self._item and self._item:GetFeature(EFeatureType.Adapter)
  if itemFeature and itemFeature:IsPendant() then
    mysticalPendantPropInfo = self._item and self._item.rawPropInfo and self._item.rawPropInfo.mystical_pendant_data
  else
    loginfo("当前道具不是挂饰")
    return
  end
  itemNameTxt = self._item.name
  if mysticalPendantPropInfo and not string.isempty(mysticalPendantPropInfo.custom_name) then
    itemNameTxt = mysticalPendantPropInfo.custom_name
  end
  return itemNameTxt
end

-- Original source @IVTextQualityComponent.lua, lines 192-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:_GetMysticalQuality]
IVTextQualityCompo_truncated.GetMysticalQuality = function(self)
  local itemQuality
  local weaponFeature = self._item and self._item:GetFeature(EFeatureType.Weapon)
  local mysticalPropInfo
  if weaponFeature and (weaponFeature:IsWeapon() or weaponFeature:IsWeaponSkin()) then
    local weaponDesc = self._item:GetRawDescObj()
    mysticalPropInfo = weaponDesc and weaponDesc:GetSkinInfo()
    if mysticalPropInfo and mysticalPropInfo.SkinId ~= 0 then
      local itemInfo = ItemConfigTool.GetItemConfigById(mysticalPropInfo.SkinId)
      itemQuality = itemInfo and itemInfo.quality or nil
    end
  elseif self._item:IsMPHeroItemSkin() then
    local skinID = self._item.GetWeaponSkinIDFromPropInfo(self._item.rawPropInfo)
    itemQuality = ItemConfigTool.GetItemConfigById(skinID).Quality
  end
  return itemQuality
end

-- Original source @IVTextQualityComponent.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:SetBaseWeaponName]
IVTextQualityCompo_truncated.SetBaseWeaponName = function(self, state)
  self.setBaseName = state
end

-- Original source @IVTextQualityComponent.lua, lines 215-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:SetQualityColor]
IVTextQualityCompo_truncated.SetQualityColor = function(self, color)
  if not hasdestroy(self._qualityComp) then
    self._qualityComp:Visible()
  end
  local quality = self._qualityComp and self._qualityComp:Wnd("Quality", UIWidgetBase)
  if quality then
    quality:SetColorAndOpacity(color)
  end
end

-- Original source @IVTextQualityComponent.lua, lines 225-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:SetLinkageType]
IVTextQualityCompo_truncated.SetLinkageType = function(self)
  if not self._item then
    return
  end
  local mysticalID
  local weaponFeature = self._item and self._item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and (weaponFeature:IsWeapon() or weaponFeature:IsWeaponSkin()) then
    local weaponDesc = self._item:GetRawDescObj()
    mysticalID = weaponDesc and weaponDesc:GetSkinInfo().SkinId
  end
  local itemThemeIDRow = ThemeHelperTool.TryGetItemThemeIDRow(tostring(mysticalID or self._item.id))
  if itemThemeIDRow then
    local mysticalQuality = self:_GetMysticalQuality()
    local quality = mysticalQuality and mysticalQuality or self._item.quality
    Facade.UIManager:RemoveSubUIByParent(self, self._horizonBox)
    local CrossoverLabel = Facade.UIManager:AddSubUI(self, UIName2ID.IVCrossoverLabelComponent, self._horizonBox)
    local crossoverLabelIns = getfromweak(CrossoverLabel)
    if crossoverLabelIns then
      crossoverLabelIns:BPSetType(quality - 1)
      self._bCrossoverLabel = true
    end
    self._horizonBox:AddChild(self._wtMainPanel)
    local mainPanelSlot = UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(self._wtMainPanel)
    mainPanelSlot:SetSize(FSlateChildSize(ESlateSizeRule.Fill))
  elseif self._bCrossoverLabel then
    Facade.UIManager:RemoveSubUIByParent(self, self._horizonBox)
    self._horizonBox:AddChild(self._wtMainPanel)
    self._bCrossoverLabel = false
  end
end

-- Original source @IVTextQualityComponent.lua, lines 261-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:ClearLinkageType]
IVTextQualityCompo_truncated.ClearLinkageType = function(self)
  if self._bCrossoverLabel then
    Facade.UIManager:RemoveSubUIByParent(self, self._horizonBox)
    self._horizonBox:AddChild(self._wtMainPanel)
    self._bCrossoverLabel = false
  end
end

-- Original source @IVTextQualityComponent.lua, lines 269-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:SetSecondText]
IVTextQualityCompo_truncated.SetSecondText = function(self, bShow, secTxt)
  local text = setdefault(secTxt, "")
  self._wtSecText:SetVisibility(bShow and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
  self._wtSecText:SetText(text)
end

-- Original source @IVTextQualityComponent.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVTextQualityCompo<truncated>][string:AddSecondText]
IVTextQualityCompo_truncated.AddSecondText = function(self)
end

return IVTextQualityCompo_truncated
