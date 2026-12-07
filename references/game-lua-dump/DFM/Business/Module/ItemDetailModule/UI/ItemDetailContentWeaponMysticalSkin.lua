-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin
-- Debug sources: @ItemDetailContentWeaponMysticalSkin.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentWeaponMysticalSkin = {}

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 38-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:Ctor]
ItemDetailContentWeaponMysticalSkin.Ctor = function(self)
  self._itemInfo = nil
  self:_InternalInitWeaponMysticalSkinPropertyUI()
  self._wtExclusiveText = self:Wnd("DFTextBlock_103", UITextBlock)
  self._wtExclusiveText:SetText(ItemDetailConfig.Loc.MysticalSkinExclusive)
  self._wtExclusiveText:Collapsed()
  self._wtBluePrintEffectLabel = self:Wnd("SkinEffect", UIWidgetBase)
  self._wtBluePrintEffectTextWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  if IsHD() then
    self._ShowTipsIndex = 0
  end
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 60-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalInitWeaponMysticalSkinPropertyUI]
ItemDetailContentWeaponMysticalSkin.InternalInitWeaponMysticalSkinPropertyUI = function(self)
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
    [EWeaponMysticalSkin.SpecialType] = "WBP_ItemDetailContent_SkinItem_6"
  }
  self._wtSkinItemWidgetList = {}
  self._wtDescWidgetList = {}
  self._wtTipsCheckboxWidgetList = {}
  for i = EWeaponMysticalSkin.SerialNumber, EWeaponMysticalSkin.SpecialType do
    self:_InternalInitSkinItemUI(i, skinItemWidgetNameList[i])
  end
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 94-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalInitSkinItemUI]
ItemDetailContentWeaponMysticalSkin.InternalInitSkinItemUI = function(self, weaponMysticalSkinType, skinItemName)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:Destroy]
ItemDetailContentWeaponMysticalSkin.Destroy = function(self)
  self._wtPanelWidgetList = nil
  self._wtSkinItemWidgetList = nil
  self._wtDescWidgetList = nil
  self._wtTipsCheckboxWidgetList = nil
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:OnBtnTipsUnhoverd]
ItemDetailContentWeaponMysticalSkin.OnBtnTipsUnhoverd = function(self, weaponMysticalSkinType)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 126-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:OnBtnTipsHoverd]
ItemDetailContentWeaponMysticalSkin.OnBtnTipsHoverd = function(self, weaponMysticalSkinType)
  self:OnBtnTipsUnhoverd()
  local tipsType, tipsCheckboxWidget, panelWidget = self:_InternalGetTipsParamsByEWeaponMysticalSkin(weaponMysticalSkinType)
  if not tipsType or not isvalid(panelWidget) then
    return
  end
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(tipsType, tipsCheckboxWidget, panelWidget, true, nil, nil, 40)
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 135-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:OnBtnTipsClicked]
ItemDetailContentWeaponMysticalSkin.OnBtnTipsClicked = function(self, weaponMysticalSkinType, bChecked)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 147-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalGetTipsParamsByEWeaponMysticalSkin]
ItemDetailContentWeaponMysticalSkin.InternalGetTipsParamsByEWeaponMysticalSkin = function(self, weaponMysticalSkinType)
  local panelWidget = self._wtPanelWidgetList[weaponMysticalSkinType]
  local tipsCheckboxWidget = self._wtTipsCheckboxWidgetList[weaponMysticalSkinType]
  local bIsPanelVisible = isvalid(panelWidget) and panelWidget.IsVisible and panelWidget:IsVisible()
  if not bIsPanelVisible then
    return nil, nil, nil
  end
  return EWeaponMysticalSkinTipsType[weaponMysticalSkinType], tipsCheckboxWidget, panelWidget
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 158-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:SetItem]
ItemDetailContentWeaponMysticalSkin.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetMysticalSkinDetail()
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 163-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_SetMysticalSkinDetail]
ItemDetailContentWeaponMysticalSkin.SetMysticalSkinDetail = function(self)
  self:_SetBluePrintEffect()
  self:_SetBluePrintText()
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 170-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_SetBluePrintEffect]
ItemDetailContentWeaponMysticalSkin.SetBluePrintEffect = function(self)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 186-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_SetBluePrintText]
ItemDetailContentWeaponMysticalSkin.SetBluePrintText = function(self)
  local bIsGodSkin = self:_IsGodSkin()
  local mysticalPropInfo = self:GetMysticalPropInfo()
  if not isvalid(mysticalPropInfo) then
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 211-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:SetDefaultBluePrintTextUI]
ItemDetailContentWeaponMysticalSkin.SetDefaultBluePrintTextUI = function(self)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 229-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetDescUI]
ItemDetailContentWeaponMysticalSkin.InternalSetDescUI = function(self, panelWidget, descWidget, bIsVisible, descStr)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 244-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetSerialNumberUI]
ItemDetailContentWeaponMysticalSkin.InternalSetSerialNumberUI = function(self, mysticalPropInfo, bIsGodSkin)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 270-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetRatityUI]
ItemDetailContentWeaponMysticalSkin.InternalSetRatityUI = function(self, mysticalPropInfo, bIsGodSkin)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 286-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetWearUI]
ItemDetailContentWeaponMysticalSkin.InternalSetWearUI = function(self, mysticalPropInfo)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 311-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetKillNumUI]
ItemDetailContentWeaponMysticalSkin.InternalSetKillNumUI = function(self, mysticalPropInfo, bIsGodSkin)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 325-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetSkinFeatureUI]
ItemDetailContentWeaponMysticalSkin.InternalSetSkinFeatureUI = function(self, mysticalPropInfo)
  local materialID1, materialID2, colorID1, colorID2, specialTypeID = ItemConfigTool.GetMysticalSkinFeatureParams(mysticalPropInfo.MysticalId)
  self:_InternalSetMaterialUI(mysticalPropInfo.SkinId, materialID1, materialID2)
  self:_InternalSetColorUI(mysticalPropInfo.SkinId, colorID1, colorID2)
  self:_InternalSetSpecialTypeUI(mysticalPropInfo.SkinId, specialTypeID)
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 337-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetMaterialUI]
ItemDetailContentWeaponMysticalSkin.InternalSetMaterialUI = function(self, MysticalSkinId, materialID1, materialID2)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 374-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetColorUI]
ItemDetailContentWeaponMysticalSkin.InternalSetColorUI = function(self, MysticalSkinId, colorID1, colorID2)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 417-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_InternalSetSpecialTypeUI]
ItemDetailContentWeaponMysticalSkin.InternalSetSpecialTypeUI = function(self, MysticalSkinId, specialTypeID)
  local panelWidget = self._wtPanelWidgetList[EWeaponMysticalSkin.SpecialType]
  local descWidget = self._wtDescWidgetList[EWeaponMysticalSkin.SpecialType]
  local descStr = Module.ItemDetail.Config.Loc.MysticalSkinDefaultText
  local tipsWidget = self._wtTipsCheckboxWidgetList[EWeaponMysticalSkin.SpecialType]
  local bIsNotValid = specialTypeID == nil or specialTypeID == 0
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 444-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_IsValidString]
ItemDetailContentWeaponMysticalSkin.IsValidString = function(self, testStr)
  return testStr and string.len(testStr) > 0
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 448-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:GetMysticalPropInfo]
ItemDetailContentWeaponMysticalSkin.GetMysticalPropInfo = function(self)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 467-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:_IsGodSkin]
ItemDetailContentWeaponMysticalSkin.IsGodSkin = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.quality
  if not bIsValid then
    return false
  end
  return self._itemInfo.quality == 5
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 475-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:SetRateText]
ItemDetailContentWeaponMysticalSkin.SetRateText = function(self, rateText)
  self._wtRateDesc:SetText(rateText)
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:OnClose]
ItemDetailContentWeaponMysticalSkin.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBluePrintEffectTextWrap)
end

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 484-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:ToggleTips]
ItemDetailContentWeaponMysticalSkin.ToggleTips = function(self)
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

-- Original source @ItemDetailContentWeaponMysticalSkin.lua, lines 504-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponMysticalSkin][string:OnHideBegin]
ItemDetailContentWeaponMysticalSkin.OnHideBegin = function(self)
  if IsHD() then
    self:OnBtnTipsUnhoverd()
    self._ShowTipsIndex = 0
  end
end

return ItemDetailContentWeaponMysticalSkin
