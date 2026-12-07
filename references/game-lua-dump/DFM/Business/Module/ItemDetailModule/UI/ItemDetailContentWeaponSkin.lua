-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin
-- Debug sources: @ItemDetailContentWeaponSkin.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentWeaponSkin = {}

-- Original source @ItemDetailContentWeaponSkin.lua, lines 19-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:Ctor]
ItemDetailContentWeaponSkin.Ctor = function(self)
  self._itemInfo = nil
  self._wtMeleeWeaponLevelPanel = self:Wnd("WBP_ContentStreamlineCutter", UIWidgetBase)
  self._wtMeleeWeaponLevelItem = self._wtMeleeWeaponLevelPanel:Wnd("WBP_ItemDetailContent_SkinItem", UIWidgetBase)
  self._wtMeleeWeaponLevel = self._wtMeleeWeaponLevelItem:Wnd("wRicochetText_3", UITextBlock)
  self._wtMeleeWeaponLevelTipsCheckbox = self._wtMeleeWeaponLevelItem:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnCheckedHovered", self.OnTipsHoverd, self)
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnCheckedUnhovered", self.OnTipsUnhoverd, self)
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnUncheckedHovered", self.OnTipsHoverd, self)
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnUncheckedUnhovered", self.OnTipsUnhoverd, self)
  else
    self._wtMeleeWeaponLevelTipsCheckbox:Event("OnCheckStateChanged", self.OnTipsClicked, self)
  end
  self._wtWeaponAdaptsContent = self:Wnd("wWeaponAdaptsContent", UIWidgetBase)
  self._wtWeaponAdaptsContent:Collapsed()
  self._wtWeaponAdaptsWrapBox = self:Wnd("wBuffWrapVerticalBox_1", UIWidgetBase)
  self._wtWeaponAdaptsWrapBox:Collapsed()
  self._wtBluePrintEffectLabel = self:Wnd("wHeadsetLabelBtn", UIWidgetBase)
  self._wtBluePrintEffectTextWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  self._wtCollectionItemDescPanel1 = self:Wnd("wBuffWrapVerticalBox_1", UIWidgetBase)
  self._wtCollectionItemDescPanel1:Collapsed()
  self._wtThemePanel = self:Wnd("Crossover", UIWidgetBase)
  self._wtThemeParent = self._wtThemePanel:Wnd("WBP_ItemDetailContent_CrossoverTag", UIWidgetBase)
  if self._wtThemeParent then
    self._wtThemeIcon = self._wtThemeParent:Wnd("DFImage_18", UIImage)
    self._wtThemeTxt = self._wtThemeParent:Wnd("DFTextBlock_29", TextBlock)
  end
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:OnTipsHoverd]
ItemDetailContentWeaponSkin.OnTipsHoverd = function(self, bChecked)
  self:OnTipsUnhoverd()
  local tipsType = self:_InternalGetMeleeWeaponTipsType()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(tipsType, self._wtMeleeWeaponLevelTipsCheckbox, self._wtMeleeWeaponLevelPanel, true, nil, nil, 40)
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 62-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:OnTipsUnhoverd]
ItemDetailContentWeaponSkin.OnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 69-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:OnTipsClicked]
ItemDetailContentWeaponSkin.OnTipsClicked = function(self, bChecked)
  if bChecked then
    local tipsType = self:_InternalGetMeleeWeaponTipsType()
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(tipsType, self._wtMeleeWeaponLevelTipsCheckbox, self._wtMeleeWeaponLevelPanel, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 79-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:SetItem]
ItemDetailContentWeaponSkin.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetMeleeWeaponLevelUI()
  self:_SetCollectionWeaponDetail()
  self._wtThemePanel:Collapsed()
  local themeID = ThemeHelperTool.TryGetItemMapThemeID(self._itemInfo.id)
  if themeID and self._wtThemeParent and UGPUserInterfaceUtil.IsThemeIDValid(themeID) and ItemDetailConfig.themeInfoList[themeID] then
    self._wtThemeIcon:AsyncSetImagePath(ItemDetailConfig.themeInfoList[themeID].ThemeIcon)
    self._wtThemeTxt:SetText(ItemDetailConfig.themeInfoList[themeID].ThemeTxt)
    self._wtThemePanel:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:_SetCollectionWeaponDetail]
ItemDetailContentWeaponSkin.SetCollectionWeaponDetail = function(self)
  self:_SetBluePrintEffect()
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 102-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:_SetBluePrintEffect]
ItemDetailContentWeaponSkin.SetBluePrintEffect = function(self)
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

-- Original source @ItemDetailContentWeaponSkin.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:OnClose]
ItemDetailContentWeaponSkin.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBluePrintEffectTextWrap)
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 122-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:_InternalGetMeleeWeaponTipsType]
ItemDetailContentWeaponSkin.InternalGetMeleeWeaponTipsType = function(self)
  local bShow, level = self:_InternalIsShowMeleeWeaponLevel()
  if not bShow then
    return ETipsType.MeleeWeaponLevel_1
  end
  if level == 1 then
    return ETipsType.MeleeWeaponLevel_1
  elseif level == 2 then
    return ETipsType.MeleeWeaponLevel_2
  elseif level == 3 then
    return ETipsType.MeleeWeaponLevel_3
  elseif level == 4 then
    return ETipsType.MeleeWeaponLevel_4
  end
  logerror("ItemDetailContentWeaponSkin:_InternalGetMeleeWeaponTipsType --- error level: ", level)
  return ETipsType.MeleeWeaponLevel_1
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 140-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:_SetMeleeWeaponLevelUI]
ItemDetailContentWeaponSkin.SetMeleeWeaponLevelUI = function(self)
  local bShow, level = self:_InternalIsShowMeleeWeaponLevel()
  self._wtMeleeWeaponLevelPanel:SetActive(bShow)
  if not bShow then
    return
  end
  self._wtMeleeWeaponLevel:SetText(level)
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:_InternalIsShowMeleeWeaponLevel]
ItemDetailContentWeaponSkin.InternalIsShowMeleeWeaponLevel = function(self)
  local skinID = self:GetMeleeSkinID()
  return WeaponHelperTool.IsShowMeleeWeaponSkinLevel(skinID)
end

-- Original source @ItemDetailContentWeaponSkin.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentWeaponSkin][string:GetMeleeSkinID]
ItemDetailContentWeaponSkin.GetMeleeSkinID = function(self)
  return self._itemInfo.id
end

return ItemDetailContentWeaponSkin
