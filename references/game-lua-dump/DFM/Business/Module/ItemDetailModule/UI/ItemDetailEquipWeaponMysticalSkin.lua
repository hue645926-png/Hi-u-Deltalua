-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin
-- Debug sources: @ItemDetailEquipWeaponMysticalSkin.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipWeaponMysticalSkin = {}

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 41-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:Ctor]
ItemDetailEquipWeaponMysticalSkin.Ctor = function(self)
  self._itemInfo = nil
  self:_InternalInitWeaponMysticalSkinPropertyUI()
  self._wtExclusiveText = self:Wnd("DFTextBlock_103", UITextBlock)
  self._wtExclusiveText:SetText(ItemDetailConfig.Loc.MysticalSkinExclusive)
  self._wtExclusiveText:Collapsed()
  self._wtSkinNumText = self:Wnd("DFTextBlock", UITextBlock)
  self._wtSkinNumText:Collapsed()
  self._wtSkinNumLine = self:Wnd("Line_0", UIWidgetBase)
  self._wtSkinNumLine:Collapsed()
  self._wtBluePrintEffectLabel = self:Wnd("SkinEffect", UIWidgetBase)
  self._wtBluePrintEffectTextWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  if IsHD() then
    self._ShowTipsIndex = 0
  end
  self._wtThemePanel = self:Wnd("Crossover", UIWidgetBase)
  self._wtThemeParent = self._wtThemePanel:Wnd("WBP_ItemDetailContent_CrossoverTag", UIWidgetBase)
  if self._wtThemeParent then
    self._wtThemeIcon = self._wtThemeParent:Wnd("DFImage_18", UIImage)
    self._wtThemeTxt = self._wtThemeParent:Wnd("DFTextBlock_29", TextBlock)
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 77-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalInitWeaponMysticalSkinPropertyUI]
ItemDetailEquipWeaponMysticalSkin.InternalInitWeaponMysticalSkinPropertyUI = function(self)
  local panelWidgetNameList = {
    [EWeaponMysticalSkin.SerialNumber] = "SerialNumber",
    [EWeaponMysticalSkin.Rarity] = "Rarity",
    [EWeaponMysticalSkin.Wear] = "Wear",
    [EWeaponMysticalSkin.KillNum] = "CountQuantity",
    [EWeaponMysticalSkin.Material] = "Material",
    [EWeaponMysticalSkin.Color] = "Color",
    [EWeaponMysticalSkin.SpecialType] = "Classification"
  }
  self._wtPanelWidgetList = {}
  for i = EWeaponMysticalSkin.SerialNumber, EWeaponMysticalSkin.SpecialType do
    self._wtPanelWidgetList[i] = self:Wnd(panelWidgetNameList[i], UIWidgetBase)
  end
  local skinItemWidgetNameList = {
    [EWeaponMysticalSkin.SerialNumber] = "WBP_ItemDetailContent_SkinItem",
    [EWeaponMysticalSkin.Rarity] = "WBP_ItemDetailContent_SkinItem_1",
    [EWeaponMysticalSkin.Wear] = "WBP_ItemDetailContent_SkinItem_2",
    [EWeaponMysticalSkin.KillNum] = "WBP_ItemDetailContent_SkinItem_3",
    [EWeaponMysticalSkin.Material] = "WBP_ItemDetailContent_SkinItem_4",
    [EWeaponMysticalSkin.Color] = "WBP_ItemDetailContent_SkinItem_5",
    [EWeaponMysticalSkin.SpecialType] = "WBP_ItemDetailContent_SkinItem_7"
  }
  self._wtSkinItemWidgetList = {}
  self._wtDescWidgetList = {}
  self._wtTipsCheckboxWidgetList = {}
  for i = EWeaponMysticalSkin.SerialNumber, EWeaponMysticalSkin.SpecialType do
    self:_InternalInitSkinItemUI(i, skinItemWidgetNameList[i])
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 111-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalInitSkinItemUI]
ItemDetailEquipWeaponMysticalSkin.InternalInitSkinItemUI = function(self, weaponMysticalSkinType, skinItemName)
  local skinItemWidget = self:Wnd(skinItemName, UIWidgetBase)
  local descWidget = skinItemWidget:Wnd("wRicochetText_3", UITextBlock)
  local tipsCheckboxWidget = skinItemWidget:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    tipsCheckboxWidget:Event("OnCheckedHovered", self.OnBtnTipsHoverd, self, weaponMysticalSkinType)
    tipsCheckboxWidget:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self, weaponMysticalSkinType)
    tipsCheckboxWidget:Event("OnUncheckedHovered", self.OnBtnTipsHoverd, self, weaponMysticalSkinType)
    tipsCheckboxWidget:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self, weaponMysticalSkinType)
  else
    tipsCheckboxWidget:Event("OnCheckStateChanged", self.OnBtnTipsClicked, self, weaponMysticalSkinType)
  end
  self._wtSkinItemWidgetList[weaponMysticalSkinType] = skinItemWidget
  self._wtDescWidgetList[weaponMysticalSkinType] = descWidget
  self._wtTipsCheckboxWidgetList[weaponMysticalSkinType] = tipsCheckboxWidget
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:Destroy]
ItemDetailEquipWeaponMysticalSkin.Destroy = function(self)
  self._wtPanelWidgetList = nil
  self._wtSkinItemWidgetList = nil
  self._wtDescWidgetList = nil
  self._wtTipsCheckboxWidgetList = nil
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 136-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:OnBtnTipsUnhoverd]
ItemDetailEquipWeaponMysticalSkin.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 143-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:OnBtnTipsHoverd]
ItemDetailEquipWeaponMysticalSkin.OnBtnTipsHoverd = function(self, weaponMysticalSkinType)
  self:OnBtnTipsUnhoverd()
  local tipsType, tipsCheckboxWidget, panelWidget = self:_InternalGetTipsParamsByEWeaponMysticalSkin(weaponMysticalSkinType)
  if not tipsType or not isvalid(panelWidget) then
    return
  end
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(tipsType, tipsCheckboxWidget, panelWidget, true, nil, nil, 40)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 152-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:OnBtnTipsClicked]
ItemDetailEquipWeaponMysticalSkin.OnBtnTipsClicked = function(self, weaponMysticalSkinType, bChecked)
  if bChecked then
    local tipsType, tipsCheckboxWidget, panelWidget = self:_InternalGetTipsParamsByEWeaponMysticalSkin(weaponMysticalSkinType)
    if not tipsType or not isvalid(panelWidget) then
      return
    end
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(tipsType, tipsCheckboxWidget, panelWidget, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 164-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalGetTipsParamsByEWeaponMysticalSkin]
ItemDetailEquipWeaponMysticalSkin.InternalGetTipsParamsByEWeaponMysticalSkin = function(self, weaponMysticalSkinType)
  local panelWidget = self._wtPanelWidgetList[weaponMysticalSkinType]
  local tipsCheckboxWidget = self._wtTipsCheckboxWidgetList[weaponMysticalSkinType]
  local bIsPanelVisible = isvalid(panelWidget) and panelWidget.IsVisible and panelWidget:IsVisible()
  if not bIsPanelVisible then
    return nil, nil, nil
  end
  return EWeaponMysticalSkinTipsType[weaponMysticalSkinType], tipsCheckboxWidget, panelWidget
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 175-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:SetItem]
ItemDetailEquipWeaponMysticalSkin.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetMysticalSkinDetail()
  self._wtThemePanel:Collapsed()
  local themeID = ThemeHelperTool.TryGetItemMapThemeID(self._itemInfo.id)
  if themeID and self._wtThemeParent and UGPUserInterfaceUtil.IsThemeIDValid(themeID) and ItemDetailConfig.themeInfoList[themeID] then
    self._wtThemeIcon:AsyncSetImagePath(ItemDetailConfig.themeInfoList[themeID].ThemeIcon)
    self._wtThemeTxt:SetText(ItemDetailConfig.themeInfoList[themeID].ThemeTxt)
    self._wtThemePanel:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 191-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_SetMysticalSkinDetail]
ItemDetailEquipWeaponMysticalSkin.SetMysticalSkinDetail = function(self)
  self:_SetBluePrintEffect()
  self:_SetBluePrintText()
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 199-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_SetBluePrintEffect]
ItemDetailEquipWeaponMysticalSkin.SetBluePrintEffect = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBluePrintEffectTextWrap)
  self._wtBluePrintEffectLabel:SetVisibility(ESlateVisibility.Collapsed)
  local weaponSkinData = WeaponHelperTool.GetWeaponSkinDataTable()
  if weaponSkinData and weaponSkinData[self._itemInfo.id] and weaponSkinData[self._itemInfo.id].EffectsDes then
    local skinEffect = weaponSkinData[self._itemInfo.id].EffectsDes
    if 0 < #skinEffect then
      self._wtBluePrintEffectLabel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      for _, effectDes in pairs(skinEffect) do
        Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailDesc, self._wtBluePrintEffectTextWrap, nil, effectDes, true)
      end
    end
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 215-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_SetBluePrintText]
ItemDetailEquipWeaponMysticalSkin.SetBluePrintText = function(self)
  local bIsGodSkin = self:_IsGodSkin()
  local mysticalPropInfo = self:GetMysticalPropInfo()
  if not isvalid(mysticalPropInfo) then
    self:SetDefaultBluePrintTextUI()
    return
  end
  local bIsOwned = isvalid(self._itemInfo) and self._itemInfo.gid and self._itemInfo.gid ~= 0
  if not bIsOwned then
    self:SetDefaultBluePrintTextUI()
    return
  end
  local bHasWear = mysticalPropInfo.Wear and mysticalPropInfo.Wear ~= 0
  self:_InternalSetSerialNumberUI(mysticalPropInfo, bIsGodSkin)
  self:_InternalSetRatityUI(mysticalPropInfo, bIsGodSkin)
  if bHasWear then
    self:_InternalSetWearUI(mysticalPropInfo)
  else
    local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.Wear]
    local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.Wear]
    self:_InternalSetDescUI(panelWidget, descWidget, true, Module.ItemDetail.Config.Loc.MysticalSkinDefaultText)
  end
  self:_InternalSetKillNumUI(mysticalPropInfo)
  self:_InternalSetSkinFeatureUI(mysticalPropInfo)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 246-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:SetDefaultBluePrintTextUI]
ItemDetailEquipWeaponMysticalSkin.SetDefaultBluePrintTextUI = function(self)
  local bIsGodSkin = self:_IsGodSkin()
  local defaultVisibleSet = {
    [EWeaponMysticalSkin.SerialNumber] = bIsGodSkin,
    [EWeaponMysticalSkin.Rarity] = bIsGodSkin,
    [EWeaponMysticalSkin.Wear] = bIsGodSkin
  }
  for i = EWeaponMysticalSkin.SerialNumber, EWeaponMysticalSkin.SpecialType do
    local panelWidget = self._wtPanelWidgetList[i]
    local descWidget = self._wtDescWidgetList[i]
    local bIsVisible = defaultVisibleSet[i] or false
    local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
    self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 264-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetDescUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetDescUI = function(self, panelWidget, descWidget, bIsVisible, descStr)
  local bIsValid = isvalid(panelWidget) and panelWidget.SelfHitTestInvisible and panelWidget.Collapsed and isvalid(descWidget) and descWidget.SetText
  if not bIsValid then
    return
  end
  if not bIsVisible then
    panelWidget:Collapsed()
    return
  end
  descStr = setdefault(descStr, Module.ItemDetail.Config.Loc.MysticalSkinDefaultText)
  descWidget:SetText(descStr)
  panelWidget:SelfHitTestInvisible()
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 279-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetSerialNumberUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetSerialNumberUI = function(self, mysticalPropInfo, bIsGodSkin)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.SerialNumber]
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.SerialNumber]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local bIsVisible = bIsGodSkin and mysticalPropInfo.UniqueNumber ~= nil
  if not bIsVisible then
    self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
    return
  end
  if mysticalPropInfo.UniqueNumber == 0 then
    self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
    return
  end
  local serialNumberTable = {}
  serialNumberTable.MysticalIDLength = Module.ItemDetail.Config.MYSTICAL_ID_NUM
  descStr = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.MysticalSkinSerialNumberValue, serialNumberTable)
  descStr = string.format(descStr, mysticalPropInfo.UniqueNumber)
  if mysticalPropInfo.SourceType == 2 then
    descStr = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.MysticalSkinTestIDPrefix, descStr)
  end
  self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 305-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetRatityUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetRatityUI = function(self, mysticalPropInfo, bIsGodSkin)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.Rarity]
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.Rarity]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local bIsVisible = bIsGodSkin
  if not bIsVisible then
    self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
    return
  end
  local ratityID = ItemConfigTool.GetItemRatityID(mysticalPropInfo.MysticalId)
  if Module.Inventory.Config.MysticalSkinRarityTxtMapping[ratityID] then
    descStr = Module.Inventory.Config.MysticalSkinRarityTxtMapping[ratityID]
  end
  self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 321-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetWearUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetWearUI = function(self, mysticalPropInfo)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.Wear]
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.Wear]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local bIsVisible = true
  if mysticalPropInfo.Wear == 0 then
    self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
    return
  end
  local wearScale = ItemConfigTool.GetMysticalWearRate()
  local wearScaleDec = #tostring(wearScale) - 1
  local wearTable = {}
  wearTable.left = wearScaleDec
  local wear = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.MysticalSkinWearLeftValue, wearTable)
  wear = string.format(wear, mysticalPropInfo.Wear / wearScale)
  descStr = ItemConfigTool.GetMysticalWearConfig(mysticalPropInfo.Wear) or ""
  descStr = string.format(Module.ItemDetail.Config.Loc.MysticalSkinWearWithValue, descStr, wear)
  self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 346-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetKillNumUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetKillNumUI = function(self, mysticalPropInfo, bIsGodSkin)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.KillNum]
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.KillNum]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local bIsVisible = ItemConfigTool.GetItembHasKillCnter(mysticalPropInfo.MysticalId)
  if not bIsVisible then
    self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
    return
  end
  descStr = tostring(mysticalPropInfo.KillCnt)
  self:_InternalSetDescUI(panelWidget, descWidget, bIsVisible, descStr)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 360-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetSkinFeatureUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetSkinFeatureUI = function(self, mysticalPropInfo)
  local materialID1, materialID2, colorID1, colorID2, specialTypeID = ItemConfigTool.GetMysticalSkinFeatureParams(mysticalPropInfo.MysticalId)
  self:_InternalSetMaterialUI(mysticalPropInfo.SkinId, materialID1, materialID2)
  self:_InternalSetColorUI(mysticalPropInfo.SkinId, colorID1, colorID2)
  self:_InternalSetSpecialTypeUI(mysticalPropInfo.SkinId, specialTypeID)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 372-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetMaterialUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetMaterialUI = function(self, MysticalSkinId, materialID1, materialID2)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.Material]
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.Material]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local bIsNotValid = (materialID1 == nil or materialID1 == 0) and (materialID2 == nil or materialID2 == 0)
  if bIsNotValid then
    self:_InternalSetDescUI(panelWidget, descWidget, false, descStr)
    return
  end
  local materialStr1, materialStr2
  if materialID1 then
    materialStr1 = Module.Market:GetMysticalSkinFeatureDesc(MysticalSkinId, EMysticalSkinFeatureType.MaterialId, materialID1)
  end
  if materialID2 then
    materialStr2 = Module.Market:GetMysticalSkinFeatureDesc(MysticalSkinId, EMysticalSkinFeatureType.MaterialId, materialID2)
  end
  local bIsValid1 = self:_IsValidString(materialStr1)
  local bIsValid2 = self:_IsValidString(materialStr2)
  if bIsValid1 and bIsValid2 then
    if materialStr1 == materialStr2 then
      descStr = materialStr1
    else
      descStr = string.format(Module.ItemDetail.Config.Loc.MysticalSkinFeatureText, materialStr1, materialStr2)
    end
  elseif bIsValid1 then
    descStr = materialStr1
  elseif bIsValid2 then
    descStr = materialStr2
  end
  self:_InternalSetDescUI(panelWidget, descWidget, true, descStr)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 409-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetColorUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetColorUI = function(self, MysticalSkinId, colorID1, colorID2)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.Color]
  if isvalid(panelWidget) and panelWidget.Collapsed then
    panelWidget:Collapsed()
  end
  do return end
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.Color]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local bIsNotValid = (colorID1 == nil or colorID1 == 0) and (colorID2 == nil or colorID2 == 0)
  if bIsNotValid then
    self:_InternalSetDescUI(panelWidget, descWidget, false, descStr)
    return
  end
  local colorStr1, colorStr2
  if colorID1 then
    colorStr1 = Module.Market:GetMysticalSkinFeatureDesc(MysticalSkinId, EMysticalSkinFeatureType.ColorId, colorID1)
  end
  if colorID2 then
    colorStr2 = Module.Market:GetMysticalSkinFeatureDesc(MysticalSkinId, EMysticalSkinFeatureType.ColorId, colorID2)
  end
  local bIsValid1 = self:_IsValidString(colorStr1)
  local bIsValid2 = self:_IsValidString(colorStr2)
  if bIsValid1 and bIsValid2 then
    if colorStr1 == colorStr2 then
      descStr = colorStr1
    else
      descStr = string.format(Module.ItemDetail.Config.Loc.MysticalSkinFeatureText, colorStr1, colorStr2)
    end
  elseif bIsValid1 then
    descStr = colorStr1
  elseif bIsValid2 then
    descStr = colorStr2
  end
  self:_InternalSetDescUI(panelWidget, descWidget, true, descStr)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 452-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_InternalSetSpecialTypeUI]
ItemDetailEquipWeaponMysticalSkin.InternalSetSpecialTypeUI = function(self, MysticalSkinId, specialTypeID)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.SpecialType]
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.SpecialType]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local bIsNotValid = specialTypeID == nil or specialTypeID == 0
  local tipsWidget = self._wtTipsCheckboxWidgetList[EWeaponMysticalSkin.SpecialType]
  if bIsNotValid then
    self:_InternalSetDescUI(panelWidget, descWidget, false, descStr)
    if isvalid(tipsWidget) then
      tipsWidget:Collapsed()
    end
    return
  end
  local specialTypeStr = Module.Market:GetMysticalSkinFeatureDesc(MysticalSkinId, EMysticalSkinFeatureType.SpecialTypeId, specialTypeID)
  local bIsValid = self:_IsValidString(specialTypeStr)
  if bIsValid then
    descStr = specialTypeStr
  end
  self:_InternalSetDescUI(panelWidget, descWidget, true, descStr)
  if isvalid(tipsWidget) then
    tipsWidget:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 481-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_IsValidString]
ItemDetailEquipWeaponMysticalSkin.IsValidString = function(self, testStr)
  return testStr and string.len(testStr) > 0
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 485-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:GetMysticalPropInfo]
ItemDetailEquipWeaponMysticalSkin.GetMysticalPropInfo = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.GetRawPropInfo and self._itemInfo.GetRawDescObj
  if not bIsValid then
    return nil
  end
  local propInfo = self._itemInfo:GetRawPropInfo()
  local desc = self._itemInfo:GetRawDescObj()
  local bIsValidDesc = isvalid(desc)
  bIsValid = isvalid(propInfo) and isvalid(propInfo.mystical_skin_data) and bIsValidDesc
  if not bIsValid then
    return
  end
  WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(desc, propInfo)
  return desc:GetSkinInfo()
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 504-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:_IsGodSkin]
ItemDetailEquipWeaponMysticalSkin.IsGodSkin = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.quality
  if not bIsValid then
    return false
  end
  return self._itemInfo.quality == 5
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 512-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:SetRateText]
ItemDetailEquipWeaponMysticalSkin.SetRateText = function(self, rateText)
  self._wtRateDesc:SetText(rateText)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 516-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:OnClose]
ItemDetailEquipWeaponMysticalSkin.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBluePrintEffectTextWrap)
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 520-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:SetShowSkinNum]
ItemDetailEquipWeaponMysticalSkin.SetShowSkinNum = function(self, bShow)
  self._wtSkinNumText:Collapsed()
  self._wtSkinNumLine:Collapsed()
  if bShow and self._itemInfo.rawPropInfo and self._itemInfo.rawPropInfo.mystical_skin_data then
    local mysticalPropInfo = self._itemInfo.rawPropInfo.mystical_skin_data
    local showNum = Server.CollectionServer:GetWeaponSkinInstanceNum(self._itemInfo.id)
    self._wtSkinNumText:SetText(string.format(Module.ItemDetail.Config.Loc.MysticalSkinSkinNum, showNum))
    self._wtSkinNumText:SelfHitTestInvisible()
    self._wtSkinNumLine:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 534-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:SetShowkillCnt]
ItemDetailEquipWeaponMysticalSkin.SetShowkillCnt = function(self, bShow)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.KillNum]
  if bShow then
    panelWidget:SelfHitTestInvisible()
  else
    panelWidget:Collapsed()
  end
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 544-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:ToggleTips]
ItemDetailEquipWeaponMysticalSkin.ToggleTips = function(self)
  if not IsHD() then
    return
  end
  for i = EWeaponMysticalSkin.SerialNumber, EWeaponMysticalSkin.SpecialType do
    local panelWidget = self._wtPanelWidgetList[i]
    local bIsVisible = isvalid(panelWidget) and panelWidget.IsVisible and panelWidget:IsVisible()
    local bIsValidIndex = i > self._ShowTipsIndex
    if bIsVisible and bIsValidIndex then
      self:OnBtnTipsHoverd(i)
      self._ShowTipsIndex = i
      return
    end
  end
  self:OnBtnTipsUnhoverd()
  self._ShowTipsIndex = 0
end

-- Original source @ItemDetailEquipWeaponMysticalSkin.lua, lines 564-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailEquipWeaponMysticalSkin][string:OnHideBegin]
ItemDetailEquipWeaponMysticalSkin.OnHideBegin = function(self)
  if IsHD() then
    self:OnBtnTipsUnhoverd()
    self._ShowTipsIndex = 0
  end
end

return ItemDetailEquipWeaponMysticalSkin
