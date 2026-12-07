-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments
-- Debug sources: @ItemDetailContentOrnaments.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentOrnaments = {}

-- Original source @ItemDetailContentOrnaments.lua, lines 17-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:Ctor]
ItemDetailContentOrnaments.Ctor = function(self)
  self._itemInfo = nil
  self._wtIDParent = self:Wnd("SerialNumber", UIWidgetBase)
  self._wtIDPanel = self:Wnd("WBP_ItemDetailContent_SkinItem", UIWidgetBase)
  self._wtIDText = self._wtIDPanel:Wnd("wRicochetText_3", UITextBlock)
  self._wtTipsCheckbox1 = self._wtIDPanel:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox1:Event("OnCheckedHovered", self.OnBtnTipsHoverd1, self)
    self._wtTipsCheckbox1:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox1:Event("OnUncheckedHovered", self.OnBtnTipsHoverd1, self)
    self._wtTipsCheckbox1:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox1:Event("OnCheckStateChanged", self.OnBtnTipsClicked1, self)
  end
  self._wtRateParent = self:Wnd("Rarity", UIWidgetBase)
  self._wtRatePanel = self:Wnd("WBP_ItemDetailContent_SkinItem_1", UIWidgetBase)
  self._wtRateDesc = self._wtRatePanel:Wnd("wRicochetText_3", UITextBlock)
  self._wtTipsCheckbox2 = self._wtRatePanel:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox2:Event("OnCheckedHovered", self.OnBtnTipsHoverd2, self)
    self._wtTipsCheckbox2:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox2:Event("OnUncheckedHovered", self.OnBtnTipsHoverd2, self)
    self._wtTipsCheckbox2:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox2:Event("OnCheckStateChanged", self.OnBtnTipsClicked2, self)
  end
  self._wtWearParent = self:Wnd("Wear", UIWidgetBase)
  self._wtWearPanel = self:Wnd("WBP_ItemDetailContent_SkinItem_2", UIWidgetBase)
  self._wtWearDesc = self._wtWearPanel:Wnd("wRicochetText_3", UITextBlock)
  self._wtTipsCheckbox3 = self._wtWearPanel:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox3:Event("OnCheckedHovered", self.OnBtnTipsHoverd3, self)
    self._wtTipsCheckbox3:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox3:Event("OnUncheckedHovered", self.OnBtnTipsHoverd3, self)
    self._wtTipsCheckbox3:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox3:Event("OnCheckStateChanged", self.OnBtnTipsClicked3, self)
  end
  self._wtPlaceholderOneParent = self:Wnd("CountQuantity", UIWidgetBase)
  self._wtPlaceholderOnePanel = self:Wnd("WBP_ItemDetailContent_SkinItem_3", UIWidgetBase)
  self._wtPlaceholderOneDesc = self._wtPlaceholderOnePanel:Wnd("wRicochetText_3", UITextBlock)
  self._wtTipsCheckbox4 = self._wtPlaceholderOnePanel:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox4:Event("OnCheckedHovered", self.OnBtnTipsHoverd4, self)
    self._wtTipsCheckbox4:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox4:Event("OnUncheckedHovered", self.OnBtnTipsHoverd4, self)
    self._wtTipsCheckbox4:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox4:Event("OnCheckStateChanged", self.OnBtnTipsClicked4, self)
  end
  self._wtPlaceholderTwoParent = self:Wnd("CountQuantity_1", UIWidgetBase)
  self._wtPlaceholderTwoPanel = self:Wnd("WBP_ItemDetailContent_SkinItem_4", UIWidgetBase)
  self._wtPlaceholderTwoDesc = self._wtPlaceholderTwoPanel:Wnd("wRicochetText_3", UITextBlock)
  self._wtTipsCheckbox5 = self._wtPlaceholderTwoPanel:Wnd("WBP_DFCommonCheckInstruction_2", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox5:Event("OnCheckedHovered", self.OnBtnTipsHoverd5, self)
    self._wtTipsCheckbox5:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox5:Event("OnUncheckedHovered", self.OnBtnTipsHoverd5, self)
    self._wtTipsCheckbox5:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox5:Event("OnCheckStateChanged", self.OnBtnTipsClicked5, self)
  end
  self._wtExclusiveText = self:Wnd("DFTextBlock_103", UITextBlock)
  self._wtExclusiveText:SetText(ItemDetailConfig.Loc.MysticalSkinExclusive)
  self._wtExclusiveLine = self:Wnd("Line_223", UIWidgetBase)
  if IsHD() then
    self._ShowTipsIndex = 0
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsUnhoverd]
ItemDetailContentOrnaments.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsHoverd1]
ItemDetailContentOrnaments.OnBtnTipsHoverd1 = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantID, self._wtTipsCheckbox1, self._wtIDParent, true, nil, nil, 40)
end

-- Original source @ItemDetailContentOrnaments.lua, lines 115-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsHoverd2]
ItemDetailContentOrnaments.OnBtnTipsHoverd2 = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantColor, self._wtTipsCheckbox2, self._wtRateParent, true, nil, nil, 40)
end

-- Original source @ItemDetailContentOrnaments.lua, lines 120-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsHoverd3]
ItemDetailContentOrnaments.OnBtnTipsHoverd3 = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantEffect, self._wtTipsCheckbox3, self._wtWearParent, true, nil, nil, 40)
end

-- Original source @ItemDetailContentOrnaments.lua, lines 125-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsHoverd4]
ItemDetailContentOrnaments.OnBtnTipsHoverd4 = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantPlaceholderOne, self._wtTipsCheckbox4, self._wtPlaceholderOneParent, true, nil, nil, 40)
end

-- Original source @ItemDetailContentOrnaments.lua, lines 130-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsHoverd5]
ItemDetailContentOrnaments.OnBtnTipsHoverd5 = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  if self._itemInfo and self._itemInfo.id and Module.ItemDetail.Config.ID2PendantTip[tostring(self._itemInfo.id)] then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(Module.ItemDetail.Config.ID2PendantTip[tostring(self._itemInfo.id)], self._wtTipsCheckbox5, self._wtPlaceholderTwoParent, true, nil, nil, 40)
  else
    logerror("id Error ", self._itemInfo and self._itemInfo.id or "nil")
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantPlaceholderTwo, self._wtTipsCheckbox5, self._wtPlaceholderTwoParent, true, nil, nil, 40)
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 140-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsClicked1]
ItemDetailContentOrnaments.OnBtnTipsClicked1 = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantID, self._wtTipsCheckbox1, self._wtIDParent, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsClicked2]
ItemDetailContentOrnaments.OnBtnTipsClicked2 = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantColor, self._wtTipsCheckbox2, self._wtRateParent, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsClicked3]
ItemDetailContentOrnaments.OnBtnTipsClicked3 = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantEffect, self._wtTipsCheckbox3, self._wtWearParent, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 164-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsClicked4]
ItemDetailContentOrnaments.OnBtnTipsClicked4 = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantPlaceholderOne, self._wtTipsCheckbox4, self._wtPlaceholderOneParent, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 172-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnBtnTipsClicked5]
ItemDetailContentOrnaments.OnBtnTipsClicked5 = function(self, bChecked)
  if bChecked then
    if self._itemInfo and self._itemInfo.id and Module.ItemDetail.Config.ID2PendantTip[tostring(self._itemInfo.id)] then
      self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(Module.ItemDetail.Config.ID2PendantTip[tostring(self._itemInfo.id)], self._wtTipsCheckbox5, self._wtPlaceholderTwoParent, true, nil, nil, 40)
    else
      logerror("id Error ", self._itemInfo and self._itemInfo.id or "nil")
      self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.PendantPlaceholderTwo, self._wtTipsCheckbox5, self._wtPlaceholderTwoParent, true, nil, nil, 40)
    end
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentOrnaments.lua, lines 185-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:_Reset]
ItemDetailContentOrnaments.Reset = function(self)
  self._wtTipsCheckbox1:SetIsChecked(false, false)
  self._wtTipsCheckbox2:SetIsChecked(false, false)
  self._wtTipsCheckbox3:SetIsChecked(false, false)
  self._wtTipsCheckbox4:SetIsChecked(false, false)
  self._wtTipsCheckbox5:SetIsChecked(false, false)
end

-- Original source @ItemDetailContentOrnaments.lua, lines 194-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:SetItem]
ItemDetailContentOrnaments.SetItem = function(self, item, exArgs)
  self:_Reset()
  self._itemInfo = item
  self:_SetMysticalSkinDetail()
end

-- Original source @ItemDetailContentOrnaments.lua, lines 200-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:_SetMysticalSkinDetail]
ItemDetailContentOrnaments.SetMysticalSkinDetail = function(self)
  self:_SetBluePrintText()
end

-- Original source @ItemDetailContentOrnaments.lua, lines 205-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:_SetBluePrintText]
ItemDetailContentOrnaments.SetBluePrintText = function(self)
  local isMysticalPendant = ItemHelperTool.IsMysticalPendant(self._itemInfo.id)
  if not isMysticalPendant then
    self._wtIDParent:Collapsed()
    self._wtRateParent:Collapsed()
    self._wtWearParent:Collapsed()
    self._wtPlaceholderOneParent:Collapsed()
    self._wtPlaceholderTwoParent:Collapsed()
    self._wtExclusiveText:Collapsed()
    self._wtExclusiveLine:Collapsed()
    return
  else
    self._wtRateParent:SelfHitTestInvisible()
    self._wtWearParent:SelfHitTestInvisible()
    self._wtExclusiveText:SelfHitTestInvisible()
    self._wtExclusiveLine:SelfHitTestInvisible()
  end
  local isGodSkinPlus = ItemHelperTool.GetQualityTypeById(self._itemInfo.id) == 6
  local isGodSkin = isGodSkinPlus or self._itemInfo.quality == 5
  local unique_no_text = ItemDetailConfig.Loc.MysticalSkinDefaultText
  local rateText = ItemDetailConfig.Loc.MysticalSkinDefaultText
  local wearText = ItemDetailConfig.Loc.MysticalSkinDefaultText
  local kill_cnter_text = ItemDetailConfig.Loc.MysticalSkinDefaultText
  local hide_text = ItemDetailConfig.Loc.PendantHideFeature
  local pendantDataRow = CollectionLogic.GetPendantDataRow(self._itemInfo.id)
  if pendantDataRow then
    local seasonValue = CollectionConfig.seasonId2Value[pendantDataRow.SeasonID]
    if seasonValue then
      local seasoName = CollectionConfig.ItemDetailSeasonValue2Name[seasonValue]
      if seasoName then
        self._wtExclusiveText:SetText(StringUtil.SequentialFormat(CollectionConfig.SeasoNamePrefix, seasoName))
      else
        logerror("ItemDetailContentOrnaments:_SetBluePrintText: seasonValue not in CollectionConfig.ItemDetailSeasonValue2Name! SeasonID: ", seasonValue)
      end
    else
      logerror("ItemDetailContentOrnaments:_SetBluePrintText: SeasonID not in CollectionConfig.seasonId2Value! SeasonID: ", pendantDataRow.SeasonID)
    end
  else
    logerror("ItemDetailContentOrnaments:_SetBluePrintText: id not in pendantDataRow! id: ", self._itemInfo.id)
  end
  local mystical_pendant_data
  if self._itemInfo.rawPropInfo and self._itemInfo.rawPropInfo.mystical_pendant_data then
    mystical_pendant_data = self._itemInfo.rawPropInfo.mystical_pendant_data
  end
  self._wtIDParent:SelfHitTestInvisible()
  self._wtPlaceholderOneParent:SelfHitTestInvisible()
  if self._itemInfo.quality <= 4 then
    self._wtIDParent:Collapsed()
    self._wtPlaceholderOneParent:Collapsed()
  end
  if self._itemInfo.quality <= 3 then
    self._wtWearParent:Collapsed()
  end
  if isGodSkinPlus then
    self._wtPlaceholderTwoParent:SelfHitTestInvisible()
  else
    self._wtPlaceholderTwoParent:Collapsed()
  end
  if mystical_pendant_data and mystical_pendant_data.show[1] then
    if mystical_pendant_data.unique_no ~= 0 then
      unique_no_text = tostring(mystical_pendant_data.unique_no)
      while #unique_no_text < ItemDetailConfig.PENDANT_ID_NUM do
        unique_no_text = "0" .. unique_no_text
      end
    end
    local mystical_pendant_appearanceInfo = mystical_pendant_data.show[1].appearance
    local pendantMysticalRow = ItemConfigTool.GetPendantMysticalTable(mystical_pendant_appearanceInfo.id)
    local detailInfos = {}
    if pendantMysticalRow then
      if 0 < pendantMysticalRow.DetailId01 then
        table.insert(detailInfos, ItemConfigTool.GetPendantMysticalDetailInfoTable(pendantMysticalRow.DetailId01))
      end
      if 0 < pendantMysticalRow.DetailId02 then
        table.insert(detailInfos, ItemConfigTool.GetPendantMysticalDetailInfoTable(pendantMysticalRow.DetailId02))
      end
      if 0 < pendantMysticalRow.DetailId03 then
        table.insert(detailInfos, ItemConfigTool.GetPendantMysticalDetailInfoTable(pendantMysticalRow.DetailId03))
      end
    end
    for index, mysticalPendantShowInfo in ipairs(detailInfos) do
      if mysticalPendantShowInfo.ShowType == ItemDetailConfig.MysticalPendantShowType.M_P_ShowTypeMaterial and ItemDetailConfig.EPendantColor[mysticalPendantShowInfo.Level] then
        rateText = ItemDetailConfig.EPendantColor[mysticalPendantShowInfo.Level]
      end
      if mysticalPendantShowInfo.ShowType == ItemDetailConfig.MysticalPendantShowType.M_P_ShowTypeEffect and ItemDetailConfig.EPendantEffects[mysticalPendantShowInfo.Level] then
        wearText = ItemDetailConfig.EPendantEffects[mysticalPendantShowInfo.Level]
      end
      if mysticalPendantShowInfo.ShowType == ItemDetailConfig.MysticalPendantShowType.M_P_ShowTypePattern and ItemDetailConfig.EPendantPlaceholderOne[mysticalPendantShowInfo.Level] then
        kill_cnter_text = ItemDetailConfig.EPendantPlaceholderOne[mysticalPendantShowInfo.Level]
      end
    end
  else
    hide_text = ItemDetailConfig.Loc.MysticalSkinDefaultText
  end
  self._wtIDText:SetText(unique_no_text)
  self._wtRateDesc:SetText(rateText)
  self._wtWearDesc:SetText(wearText)
  self._wtPlaceholderOneDesc:SetText(kill_cnter_text)
  self._wtPlaceholderTwoDesc:SetText(hide_text)
end

-- Original source @ItemDetailContentOrnaments.lua, lines 328-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:ToggleTips]
ItemDetailContentOrnaments.ToggleTips = function(self)
  if not IsHD() then
    return
  end
  if self._wtIDParent:IsVisible() and self._ShowTipsIndex < 1 then
    self:OnBtnTipsHoverd1()
    self._ShowTipsIndex = 1
    return
  end
  if self._wtRateParent:IsVisible() and self._ShowTipsIndex < 2 then
    self:OnBtnTipsHoverd2()
    self._ShowTipsIndex = 2
    return
  end
  if self._wtWearParent:IsVisible() and self._ShowTipsIndex < 3 then
    self:OnBtnTipsHoverd3()
    self._ShowTipsIndex = 3
    return
  end
  if self._wtPlaceholderOneParent:IsVisible() and self._ShowTipsIndex < 4 then
    self:OnBtnTipsHoverd4()
    self._ShowTipsIndex = 4
    return
  end
  self:OnBtnTipsUnhoverd()
  self._ShowTipsIndex = 0
end

-- Original source @ItemDetailContentOrnaments.lua, lines 370-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentOrnaments][string:OnHideBegin]
ItemDetailContentOrnaments.OnHideBegin = function(self)
  if IsHD() then
    self:OnBtnTipsUnhoverd()
    self._ShowTipsIndex = 0
  end
end

return ItemDetailContentOrnaments
