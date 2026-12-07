-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>
-- Debug sources: @ItemDetailEquipContentArmor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentAr_truncated = {}

-- Original source @ItemDetailEquipContentArmor.lua, lines 18-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:Ctor]
ItemDetailEquipContentAr_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._armorLevel = 0
  self._instanceId = 0
  self._wtDurabilityText = self:Wnd("wArmorDurableText", UITextBlock)
  self._wtDurabilityTextMax = self:Wnd("wArmorDurableText_1", UITextBlock)
  self._wtArmorProcess = self:Wnd("WBP_Durability", UIWidgetBase)
  self._wtBodesetLabelBtn = self:Wnd("wBodesetLabelBtn", UIWidgetBase)
  self._wtBodesetLabelWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  self._wtBodesetLabelBtn_1 = self:Wnd("wHeadsetLabelBtn_1", UIWidgetBase)
  self._wtBodesetLabelWrap_1 = self:Wnd("wBuffWrapVerticalBox_1", UIWidgetBase)
  self._wtBodesetLabelBtn_2 = self:Wnd("wHeadsetLabelBtn_2", UIWidgetBase)
  self._wtBodesetLabelWrap_2 = self:Wnd("wBuffWrapVerticalBox_2", UIWidgetBase)
  self._wtDefenseLevePanel = self:Wnd("WBP_Durability", UIWidgetBase)
  self._wtDefenseTipsCheckbox = self:Wnd("WBP_CommonButtonInstruction", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtDefenseTipsCheckbox:Event("OnCheckedHovered", self.OnBtnDefenseTipsHoverd, self)
    self._wtDefenseTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtDefenseTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnDefenseTipsHoverd, self)
    self._wtDefenseTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtDefenseTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnDefenseTipsClicked, self)
  end
  self._wtDefenseLeveText = self:Wnd("wRicochetText", UITextBlock)
  self._wtProtectivePartText = self:Wnd("wProtectivePartText", UITextBlock)
  self._wtProtectivePartTitle = self:Wnd("wHelmetRicochetItem", UIWidgetBase):Wnd("TextBlock_328", UITextBlock)
  self._wtBaseProtectivePartItem = self:Wnd("wHelmetRicochetItem_1", UIWidgetBase)
  self._wtBaseProtectivePartText = self:Wnd("wProtectivePartText_1", UITextBlock)
  self._wtBaseProtectivePartTitle = self._wtBaseProtectivePartItem:Wnd("TextBlock_328", UITextBlock)
  self._wtDurabilityTipsPanel = self:Wnd("Durability", UIWidgetBase)
  self._wtDurabilityTipsCheckbox = self:Wnd("WBP_CommonButtonInstruction_1", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtDurabilityTipsCheckbox:Event("OnCheckedHovered", self.OnBtnDurabilityTipsHoverd, self)
    self._wtDurabilityTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtDurabilityTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnDurabilityTipsHoverd, self)
    self._wtDurabilityTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtDurabilityTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnDurabilityTipsClicked, self)
  end
  self._wtDurability2 = self:Wnd("wRicochetText_1", UITextBlock)
  self._wtRepairRatioPanel = self:Wnd("WBP_ItemDetailContent_Item", UIWidgetBase)
  self._wtRepairRatioPanel:SelfHitTestInvisible()
  self._wtRepairRatioText = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtWeightPanel = self:Wnd("WBP_ItemDetailContent_Item_1", UIWidgetBase)
  self._wtWeightText = self:Wnd("DFTextBlock", UITextBlock)
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnBtnDefenseTipsHoverd]
ItemDetailEquipContentAr_truncated.OnBtnDefenseTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenHelmetProtectionTips(self._armorLevel, self._wtDefenseTipsCheckbox, self._wtDefenseLevePanel, 40)
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 91-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnBtnDefenseTipsClicked]
ItemDetailEquipContentAr_truncated.OnBtnDefenseTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenHelmetProtectionTips(self._armorLevel, self._wtDefenseTipsCheckbox, self._wtDefenseLevePanel, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnBtnDurabilityTipsHoverd]
ItemDetailEquipContentAr_truncated.OnBtnDurabilityTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.Durability, self._wtDurabilityTipsCheckbox, self._wtDurabilityTipsPanel, true, nil, nil, 40)
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 104-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnBtnDurabilityTipsClicked]
ItemDetailEquipContentAr_truncated.OnBtnDurabilityTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.Durability, self._wtDurabilityTipsCheckbox, self._wtDurabilityTipsPanel, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnBtnTipsUnhoverd]
ItemDetailEquipContentAr_truncated.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnShow]
ItemDetailEquipContentAr_truncated.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 123-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnHide]
ItemDetailEquipContentAr_truncated.OnHide = function(self)
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 137-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:SetItem]
ItemDetailEquipContentAr_truncated.SetItem = function(self, item)
  self._itemInfo = item
  local EquipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  self._instanceId = 0
  self:_SetArmorDetail()
  self:_InternalUpdateBaseProtectionUI()
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 145-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:_SetArmorDetail]
ItemDetailEquipContentAr_truncated.SetArmorDetail = function(self)
  local EquipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  self._armorLevel = EquipmentFeature.ArmorLevel
  local funcCfg
  local progressBar = self._wtArmorProcess:Wnd("wProgressBar", UIProgressBar)
  if EquipmentFeature.curDurability == nil then
    self._wtDurabilityText:SetText("∞")
    progressBar:SetPercent(1)
  else
    self._wtDurabilityText:SetText(EquipmentFeature.curDurability)
    self._wtDurabilityTextMax:SetText("/" .. EquipmentFeature.maxDurability)
    progressBar:SetPercent(EquipmentFeature.curDurability / EquipmentFeature.maxDurability)
  end
  self._wtDefenseLeveText:SetText(string.format(ItemDetailConfig.Loc.levelText, EquipmentFeature.ArmorLevel))
  local isBreastPlate = EquipmentFeature._itemSubType == EEquipmentType.BreastPlate
  local strDurability = ""
  if isBreastPlate then
    self._wtProtectivePartTitle:SetText(ItemDetailConfig.Loc.ProtectionPart)
    funcCfg = ItemConfigTool.GetBodyArmorFunctionById(self._itemInfo.id)
    if funcCfg then
      strDurability = funcCfg.DurabilityReductionRepairInGameStr or ""
      local RepairRatioText = ItemDetailLogic.GetRepairEfficTextByArmorLevel(self._itemInfo.id, EquipmentFeature.ArmorLevel)
      if RepairRatioText then
        self._wtRepairRatioText:SetText(RepairRatioText)
      else
        self._wtRepairRatioText:SetText(funcCfg.RepairRatioInGame)
      end
    end
  else
    local bIsHelmet = EquipmentFeature._itemSubType == EEquipmentType.Helmet
    if bIsHelmet then
      self._wtProtectivePartTitle:SetText(ItemDetailConfig.Loc.AbnormalProtection)
    else
      self._wtProtectivePartTitle:SetText(ItemDetailConfig.Loc.ProtectionPart2)
    end
    funcCfg = ItemConfigTool.GetHelmetArmorFunctionById(self._itemInfo.id)
    if funcCfg then
      strDurability = funcCfg.DurabilityReductionRepairInGameStr or ""
      local RepairRatioText = ItemDetailLogic.GetRepairEfficTextByHelmetLevel(self._itemInfo.id, EquipmentFeature.ArmorLevel)
      if RepairRatioText then
        self._wtRepairRatioText:SetText(RepairRatioText)
      else
        self._wtRepairRatioText:SetText(funcCfg.RepairRatioInGame)
      end
    end
  end
  self._wtDurability2:SetText(strDurability)
  if self._itemInfo.weight < 0.1 then
    self._wtWeightText:SetText(ItemDetailConfig.Loc.weigthMin)
  else
    self._wtWeightText:SetText(StringUtil.Key2StrFormat(ItemDetailConfig.Loc.weigth, {
      weight = MathUtil.GetNumberFormatStr(self._itemInfo.weight, 2)
    }))
  end
  self._wtWeightPanel:SetVisibility(self._itemInfo.weight == 0 and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  if EquipmentFeature.curDurability <= MathUtil.GetRoundingNum(EquipmentFeature.maxDurability / 3) then
    self._wtDurabilityText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self._wtDurabilityText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  if EquipmentFeature.curDurability <= 0 then
    self._wtDefenseLeveText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self._wtDefenseLeveText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  self._wtDurabilityTextMax:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  self._wtProtectivePartText:SetText(EquipmentFeature.protectionPartText)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap_1)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap_2)
  if funcCfg then
    local buffInfos1 = {}
    local buffInfos2 = {}
    local buffInfos3 = {}
    if funcCfg.BuffOps then
      for insertIDX, value in pairs(funcCfg.BuffOps) do
        local buffCfg = ItemConfigTool.GetBuffById(value.BuffId)
        if buffCfg then
          local strBuffId = tostring(value.BuffId)
          local buffSubType = string.sub(strBuffId, 1, 3)
          local isType2 = buffSubType == "902"
          local isType3 = buffSubType == "903"
          local isType1 = not isType2 and not isType3 and buffSubType ~= "905"
          if isBreastPlate then
            isType1 = true
          end
          if isType1 then
            table.insert(buffInfos1, {
              buffId = value.BuffId,
              buffDebuffType = buffCfg.BuffDebuffType,
              insertIDX = insertIDX
            })
          elseif isType2 then
            table.insert(buffInfos2, {
              buffId = value.BuffId,
              buffDebuffType = buffCfg.BuffDebuffType,
              insertIDX = insertIDX
            })
          elseif isType3 then
            table.insert(buffInfos3, {
              buffId = value.BuffId,
              buffDebuffType = buffCfg.BuffDebuffType,
              insertIDX = insertIDX
            })
          else
            loginfo("ItemDetailEquipContentArmor:_SetArmorDetail() BuffId:%s is Hide!", value.BuffId)
          end
        end
      end
    end
    self:_internalUpdateBuff(buffInfos1, self._wtBodesetLabelBtn, self._wtBodesetLabelWrap)
    self:_internalUpdateBuff(buffInfos2, self._wtBodesetLabelBtn_1, self._wtBodesetLabelWrap_1)
    self:_internalUpdateBuff(buffInfos3, self._wtBodesetLabelBtn_2, self._wtBodesetLabelWrap_2)
  end
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 295-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:_InternalUpdateBaseProtectionUI]
ItemDetailEquipContentAr_truncated.InternalUpdateBaseProtectionUI = function(self)
  local EquipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  local baseProtectionPartText = tostring(EquipmentFeature.baseProtectionPartText)
  local bIsShow = baseProtectionPartText and string.len(baseProtectionPartText) > 0
  self._wtBaseProtectivePartItem:SetActive(bIsShow)
  if not bIsShow then
    return
  end
  self._wtBaseProtectivePartTitle:SetText(ItemDetailConfig.Loc.HelmetProtectionPart)
  self._wtBaseProtectivePartText:SetText(EquipmentFeature.baseProtectionPartText)
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 309-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:_internalUpdateBuff]
ItemDetailEquipContentAr_truncated.internalUpdateBuff = function(self, buffInfos, buffPanel, buffWrap)
  if buffInfos and 0 < #buffInfos then
    buffPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    table.sort(buffInfos, ItemConfigTool.SortByBuffDebuffType)
    for _, buffInfo in ipairs(buffInfos) do
      local buffCfg = ItemConfigTool.GetBuffById(buffInfo.buffId)
      local extraDesc
      if buffCfg then
        if 0 < buffCfg.Duration then
          extraDesc = buffCfg.Duration .. "s"
        end
        self._instanceId = self._instanceId + 1
        local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, buffWrap, self._instanceId, buffCfg, extraDesc)
        local uiIns = getfromweak(weakUIIns)
        if uiIns then
          uiIns:SelfHitTestInvisible()
        end
      end
    end
  else
    buffPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailEquipContentArmor.lua, lines 333-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentAr<truncated>][string:OnClose]
ItemDetailEquipContentAr_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap_1)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap_2)
end

return ItemDetailEquipContentAr_truncated
