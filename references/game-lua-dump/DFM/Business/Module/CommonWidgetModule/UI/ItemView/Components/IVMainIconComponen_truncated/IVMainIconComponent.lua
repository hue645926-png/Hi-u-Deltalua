-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>
-- Debug sources: @IVMainIconComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVMainIconComponen_truncated = {}

-- Original source @IVMainIconComponent.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:IsSmallGuns].<upvalue:log>
IVMainIconComponen_truncated.IsSmallGuns = function(...)
  loginfo("[IVMainIconComponent]", ...)
end

-- Original source @IVMainIconComponent.lua, lines 29-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:Ctor]
IVMainIconComponen_truncated.Ctor = function(self)
  self._bChecked = false
  self._slotParent = nil
  self._bMatchSize = false
  self.iconPadding = FMargin()
  self.fxWidget = nil
  self.UseOriginalSkin = false
  self._wtMainIcon = self:Wnd("wtMainIcon", UIImage)
  self._wtScaleBox = self:Wnd("wtScaleBox", UIWidgetBase)
  self._IconDynamicMaterial = self._wtMainIcon:GetDynamicMaterial()
  self.RTIParamData = FRTIParamData()
  self:_AddEventListeners()
end

-- Original source @IVMainIconComponent.lua, lines 46-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:Destroy]
IVMainIconComponen_truncated.Destroy = function(self)
  self._IconDynamicMaterial = nil
  self:_RemoveEventListeners()
end

-- Original source @IVMainIconComponent.lua, lines 51-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_AddEventListeners]
IVMainIconComponen_truncated.AddEventListeners = function(self)
  local bOpenDebug = self:_InternalEnableDebug()
  if bOpenDebug then
    self:AddLuaEvent(Module.GM.Config.evtToggleDebugWeaponIconInfo, self.OpenWeaponDebugClick, self)
  end
  self._wtMainIcon.OnIconRotate45:Add(CreateCPlusCallBack(self.OnIconRotate45, self))
end

-- Original source @IVMainIconComponent.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_RemoveEventListeners]
IVMainIconComponen_truncated.RemoveEventListeners = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @IVMainIconComponent.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:OnShow]
IVMainIconComponen_truncated.OnShow = function(self)
  self._wtMainIcon:SetRenderOpacity(1)
  self:OpenWeaponDebugClick(G_GUNSMITH.DEBUG_WEAPON_ITEMBASE)
end

-- Original source @IVMainIconComponent.lua, lines 69-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_GetFXWidget]
IVMainIconComponen_truncated.GetFXWidget = function(self)
  if not self.fxWidget then
    local fxWidget
    local poolNum = #IVMainIconComponent.FXWidgets
    if 0 < poolNum then
      fxWidget = IVMainIconComponent.FXWidgets[poolNum]
      IVMainIconComponent.FXWidgets[poolNum] = nil
    else
      fxWidget = UWidgetBlueprintLibrary.Create(self, self.FXBPClass, nil)
    end
    UIUtil.AddWidgetToParent_Full(fxWidget, self.wtRootCanvas)
    self.fxWidget = fxWidget
  end
  return self.fxWidget
end

-- Original source @IVMainIconComponent.lua, lines 92-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_ReleaseFXWidget]
IVMainIconComponen_truncated.ReleaseFXWidget = function(self)
  if not self.fxWidget then
    return
  end
  self.fxWidget:RemoveFromParent()
  table.insert(IVMainIconComponent.FXWidgets, self.fxWidget)
  self.fxWidget = nil
end

-- Original source @IVMainIconComponent.lua, lines 101-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_PlayWidgetAnimWithFX]
IVMainIconComponen_truncated.PlayWidgetAnimWithFX = function(self, animName)
  self:PlayWidgetAnim(self[animName], 1, EUMGSequencePlayMode.Forward, 1, true)
  local fxWidget = self:_GetFXWidget()
  if fxWidget then
    fxWidget.wtScaleBox_FX01.Slot:SetOffsets(self.iconPadding)
    if self._item then
      RuntimeIconTool.SetItemIcon(self._item, fxWidget.wtMainIcon_FX01)
    end
    fxWidget:PlayAnimation(fxWidget[animName], 0, 1, EUMGSequencePlayMode.Forward, 1, true)
  end
end

-- Original source @IVMainIconComponent.lua, lines 116-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:GetActualIconImg]
IVMainIconComponen_truncated.GetActualIconImg = function(self)
  return self._wtMainIcon
end

-- Original source @IVMainIconComponent.lua, lines 129-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:OnAnimFinished]
IVMainIconComponen_truncated.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Itemview_Image_in_low or anim == self.WBP_Itemview_Image_in_high or anim == self.selected then
    local icon = self:GetActualIconImg()
  end
  self:_ReleaseFXWidget()
end

-- Original source @IVMainIconComponent.lua, lines 140-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:BindItem]
IVMainIconComponen_truncated.BindItem = function(self, item)
  if item ~= self._item then
    self:StopAllAnimations()
    self:_ReleaseFXWidget()
  end
  IVComponentBase.BindItem(self, item)
  if self._item then
    local icon = self:GetActualIconImg()
    icon:SetRotated(self:_ShouldRotated())
  end
end

-- Original source @IVMainIconComponent.lua, lines 152-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:OnLoseItem]
IVMainIconComponen_truncated.OnLoseItem = function(self)
  self:StopAllAnimations()
  self:_ReleaseFXWidget()
  self:SetEmptyIcon()
end

-- Original source @IVMainIconComponent.lua, lines 158-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:RefreshComponent]
IVMainIconComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  local icon = self:GetActualIconImg()
  self._wtMainIcon:SetVisibility(icon == self._wtMainIcon and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  icon:SetRotated(self:_ShouldRotated())
  self:SetConfigOffsets()
  if self.UseOriginalSkin then
    self.RTIParamData.bIsHandleWeaponSkinStaticIcon = false
    self.RTIParamData.Rotate45Type = 0
  end
  local bUseSafeBoxSkinID = false
  if self._item and self._item.InSlot and self._item.InSlot.SlotType == ESlotType.SafeBox then
    local safeBoxSkinID
    if ItemOperaTool.CheckRunWarehouseLogic() then
      safeBoxSkinID = Server.CollectionServer.safeboxInfoEquiped
    else
      safeBoxSkinID = Module.Looting:GetSafeBoxSkinID()
    end
    if safeBoxSkinID ~= 0 and tonumber(self._item.id) % 10 == 4 then
      local itemAsset = ItemConfigTool.GetItemAssetById(safeBoxSkinID)
      if itemAsset then
        bUseSafeBoxSkinID = true
        RuntimeIconTool.SetStaticIcon(itemAsset.ItemIconPath, icon, self.RTIParamData)
      end
    end
  end
  if not bUseSafeBoxSkinID then
    self.RTIParamData.bIsFoldedIcon = ItemOperaTool.CheckUseFoldedIcon(self._item, nil, self:IsWHItemView())
    RuntimeIconTool.SetItemIcon(self._item, icon, self.RTIParamData)
  end
  self:_ReleaseFXWidget()
  self._wtMainIcon:SetRenderOpacity(1)
  self:OpenWeaponDebugClick(G_GUNSMITH.DEBUG_WEAPON_ITEMBASE)
end

-- Original source @IVMainIconComponent.lua, lines 205-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetEmptyIcon]
IVMainIconComponen_truncated.SetEmptyIcon = function(self)
  local icon = self:GetActualIconImg()
  RuntimeIconTool.ClearDFMImage(icon)
end

-- Original source @IVMainIconComponent.lua, lines 210-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:OnUpdateComponentFromItemID]
IVMainIconComponen_truncated.OnUpdateComponentFromItemID = function(self, itemID)
  local iconPath = ItemConfigTool.GetItemIconFromID(itemID)
  if iconPath == nil then
    return
  end
  RuntimeIconTool.SetStaticIcon(iconPath, self._item)
end

-- Original source @IVMainIconComponent.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:PreloadForSearchAnim]
IVMainIconComponen_truncated.PreloadForSearchAnim = function(self)
  self:RefreshComponent()
end

-- Original source @IVMainIconComponent.lua, lines 228-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:PlaySearchDoneAnim]
IVMainIconComponen_truncated.PlaySearchDoneAnim = function(self)
  if not self._item then
    return
  end
  self:StopAllAnimations()
  self:_PlayWidgetAnimWithFX("WBP_LootShowAnim")
end

-- Original source @IVMainIconComponent.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetParentSlot]
IVMainIconComponen_truncated.SetParentSlot = function(self, Parent)
  self._slotParent = Parent
end

-- Original source @IVMainIconComponent.lua, lines 243-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetRenderScale]
IVMainIconComponen_truncated.SetRenderScale = function(self, scale)
  self._wtMainIcon:SetRenderScale(scale)
end

-- Original source @IVMainIconComponent.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetItemIconMatchSize]
IVMainIconComponen_truncated.SetItemIconMatchSize = function(self, bMatchSize)
  self._bMatchSize = bMatchSize
end

-- Original source @IVMainIconComponent.lua, lines 252-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetItemIcon]
IVMainIconComponen_truncated.SetItemIcon = function(self)
  local icon = self:GetActualIconImg()
  RuntimeIconTool.SetItemIcon(self._item, icon, self.RTIParamData)
end

-- Original source @IVMainIconComponent.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:PlayLootAnim]
IVMainIconComponen_truncated.PlayLootAnim = function(self)
  self:_PlayWidgetAnimWithFX("Anima_looting")
end

-- Original source @IVMainIconComponent.lua, lines 261-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:PlaySelectedAnim]
IVMainIconComponen_truncated.PlaySelectedAnim = function(self)
end

-- Original source @IVMainIconComponent.lua, lines 267-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:IsFirearms]
IVMainIconComponen_truncated.IsFirearms = function(self, itemTagID)
  if itemTagID == 10 or itemTagID == 18 or itemTagID == 28 then
    return true
  else
    return false
  end
end

-- Original source @IVMainIconComponent.lua, lines 274-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:IsSmallGuns]
IVMainIconComponen_truncated.IsSmallGuns__L274_287 = function(self, itemID)
  local tempItemIDtostring = tostring(itemID)
  local subItemID = string.sub(tempItemIDtostring, 3, 4)
  if self._item then
    log("itemNameTest = ", self._item.name, "itemID = ", self._item.id, "tempItemIDtostring = ", tempItemIDtostring, "subItemID = ", subItemID)
  end
  if subItemID == "07" or subItemID == "10" then
    return true
  else
    return false
  end
end

-- Original source @IVMainIconComponent.lua, lines 290-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:ContainerMode]
IVMainIconComponen_truncated.ContainerMode = function(self)
  local id = self._item.id
  local idtest = string.sub(tostring(id), 1, 2)
  if self:IsFirearms(tonumber(idtest)) then
    if self:IsSmallGuns(self._item.id) then
      return EIVItemContainer.SpecialContainer
    else
      return EIVItemContainer.LargeContainer
    end
  elseif tonumber(idtest) == 13 then
    return EIVItemContainer.SpecialContainer
  else
    return EIVItemContainer.SmallContainer
  end
end

-- Original source @IVMainIconComponent.lua, lines 315-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetConfigOffsets]
IVMainIconComponen_truncated.SetConfigOffsets = function(self)
  if not self._item then
    return
  end
  local isVehicle = self._item and self._item:GetFeature(EFeatureType.Vehicle)
  local weaponFeature = self._item:GetFeature(EFeatureType.Weapon)
  local isWeapon = weaponFeature and weaponFeature:IsWeapon() and not weaponFeature:IsMeleeWeapon() and self._item.itemSubType ~= ItemConfig.EWeaponItemType.Pistol
  local isWeaponSkin = self._item.itemMainType == EItemType.WeaponSkin and self._item.itemSubType ~= ItemConfig.EWeaponItemType.Melee and self._item.itemSubType ~= ItemConfig.EWeaponItemType.Pistol
  if isVehicle then
    self.iconPadding = FMargin(0, 0, 0, 0)
  else
    self.iconPadding = Module.CommonWidget.Field:GetOffsetConfigData(self._itemview, self:ContainerMode())
  end
  if self._wtMainIcon:IsRotate45() then
    self.iconPadding = FMargin(0, 0, 0, 0)
  end
  local wtMainIconSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtScaleBox)
  wtMainIconSlot:SetOffsets(self.iconPadding)
end

-- Original source @IVMainIconComponent.lua, lines 342-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:OnIconRotate45]
IVMainIconComponen_truncated.OnIconRotate45 = function(self, bIsRotate45)
  self:SetConfigOffsets()
end

-- Original source @IVMainIconComponent.lua, lines 346-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:UpdateMainIconFromGPModularWeaponDesc]
IVMainIconComponen_truncated.UpdateMainIconFromGPModularWeaponDesc = function(self, description)
  if isinvalid(description) then
    return
  end
  self._wtMainIcon:SetActive(true)
  RuntimeIconTool.SetIconByDesc(description, self._wtMainIcon)
  local mode
  local getWeaponFromDesc = description and description:GetAllParts() and description:GetAllParts()[1]
  if not getWeaponFromDesc then
    log("desc is wrong")
    return
  end
  if self:IsSmallGuns(getWeaponFromDesc.ItemId) then
    mode = EIVItemContainer.SpecialContainer
  else
    mode = EIVItemContainer.LargeContainer
  end
  self:SetOffsets(Module.CommonWidget.Field:GetOffsetConfigData(self._itemview, mode))
end

-- Original source @IVMainIconComponent.lua, lines 370-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetOffsets]
IVMainIconComponen_truncated.SetOffsets = function(self, Offset)
  local wtMainIconSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtScaleBox)
  wtMainIconSlot:SetOffsets(Offset)
end

-- Original source @IVMainIconComponent.lua, lines 375-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:GetItemViewSize]
IVMainIconComponen_truncated.GetItemViewSize = function(self, width, height)
  self._parentWidgetWidth = self._parentWidget.wtRootSizeBox.WidthOverride
  self._parentWidgetHeight = self._parentWidget.wtRootSizeBox.HeightOverride
end

-- Original source @IVMainIconComponent.lua, lines 380-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetIconFromPath]
IVMainIconComponen_truncated.SetIconFromPath = function(self, iconPath)
  local softPath = FSoftObjectPath()
  softPath:SetPath(iconPath)
  local icon = self:GetActualIconImg()
  RuntimeIconTool.SetStaticIcon(softPath, icon)
end

-- Original source @IVMainIconComponent.lua, lines 390-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetIconOffset]
IVMainIconComponen_truncated.SetIconOffset = function(self, fMarginOfffset)
  local wtMainIconSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtScaleBox)
  wtMainIconSlot:SetOffsets(fMarginOfffset)
end

-- Original source @IVMainIconComponent.lua, lines 395-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetUseOriginalSkin]
IVMainIconComponen_truncated.SetUseOriginalSkin = function(self)
  self.UseOriginalSkin = true
end

-- Original source @IVMainIconComponent.lua, lines 399-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:SetScaleBoxStretch]
IVMainIconComponen_truncated.SetScaleBoxStretch = function(self, EStretch)
  if self._wtScaleBox and EStretch then
    self._wtScaleBox:SetStretch(EStretch)
  end
end

-- Original source @IVMainIconComponent.lua, lines 411-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_ShouldRotated]
IVMainIconComponen_truncated.ShouldRotated = function(self)
  if self._slotParent then
    local itemLoc = self._slotParent:GetItemLocation(self._item)
    if itemLoc then
      return itemLoc.bRotated
    else
      return self._item:IsRotated()
    end
  else
    return false
  end
end

-- Original source @IVMainIconComponent.lua, lines 428-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:OpenWeaponDebugClick]
IVMainIconComponen_truncated.OpenWeaponDebugClick = function(self, bEnable)
  local bOpenDebug = self:_InternalEnableDebug()
  if not bOpenDebug then
    logerror("[Catcherzhu] -- IVMainIconComponent:OpenWeaponDebugClick -- Not Debug --- bOpenDebug: ", bOpenDebug)
    return
  end
  local bIsWeapon = self:_InternalIsWeapon()
  if not bIsWeapon then
    return
  end
  local visibility = self:GetVisibility()
  if not bEnable then
    self:SetDefaultVisibility(visibility)
    self:SetCppValue("bHandleClick", false)
    self:SetCppValue("bPreciseClick", false)
    logerror("[Catcherzhu] -- IVMainIconComponent:OpenWeaponDebugClick -- CloseDebug self._item: ", self._item)
    return
  end
  local bIsVisible = visibility == ESlateVisibility.Visible
  if bIsVisible then
    return
  end

  function self.OnClicked()
    Module.Gunsmith:OpenDebugItemBaseUI(self._item)
  end

  self:Visible()
  self:SetCppValue("bHandleClick", true)
  self:SetCppValue("bPreciseClick", true)
end

-- Original source @IVMainIconComponent.lua, lines 467-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_InternalIsWeapon]
IVMainIconComponen_truncated.InternalIsWeapon = function(self)
  local bIsValid = isvalid(self._item) and self._item.id and self._item.id ~= 0
  if not bIsValid then
    return false
  end
  local itemID = self._item.id
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsMPHeroItemSkin = ItemHelperTool.IsMPHeroItemSkinId(itemID)
  local bIsWeapon = itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver
  local bIsWeaponSkin = itemMainType == EItemType.WeaponSkin
  return bIsWeapon or bIsWeaponSkin and not bIsMPHeroItemSkin
end

-- Original source @IVMainIconComponent.lua, lines 480-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponen<truncated>][string:_InternalEnableDebug]
IVMainIconComponen_truncated.InternalEnableDebug = function(self)
  return IsInEditor() or not VersionUtil.IsShipping()
end

return IVMainIconComponen_truncated
