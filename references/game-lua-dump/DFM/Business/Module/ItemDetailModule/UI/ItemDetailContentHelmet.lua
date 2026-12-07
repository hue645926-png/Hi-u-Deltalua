-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet
-- Debug sources: @ItemDetailContentHelmet.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentHelmet = {}

-- Original source @ItemDetailContentHelmet.lua, lines 16-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:Ctor]
ItemDetailContentHelmet.Ctor = function(self)
  self._itemInfo = nil
  self._armorLevel = 0
  self._protectionPart = 0
  self._instanceId = 0
  self._wtArmorDurableText = self:Wnd("wArmorDurableText", UITextBlock)
  self._wtArmorDurableTextMax = self:Wnd("wArmorDurableText_1", UITextBlock)
  self._wtArmorProcess = self:Wnd("wProcess3", UIWidgetBase)
  self._wtBodesetLabelBtn = self:Wnd("wHeadsetLabelBtn", UIWidgetBase)
  self._wtBodesetLabelBtn_1 = self:Wnd("wHeadsetLabelBtn_1", UIWidgetBase)
  self._wtBodesetLabelBtn_2 = self:Wnd("wHeadsetLabelBtn_2", UIWidgetBase)
  self._wtBodesetLabelWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  self._wtBodesetLabelWrap_1 = self:Wnd("wBuffWrapVerticalBox_1", UIWidgetBase)
  self._wtBodesetLabelWrap_2 = self:Wnd("wBuffWrapVerticalBox_2", UIWidgetBase)
  self._wtProtectPartPanel = self:Wnd("wHelmetRicochetItem", UIWidgetBase)
  self._wtProtectPartText = self:Wnd("wRicochetText", UITextBlock)
  self._wtProtectivePartTitle = self._wtProtectPartPanel:Wnd("TextBlock_328", UITextBlock)
  self._wtBaseProtectPartPanel = self:Wnd("wHelmetRicochetItem_1", UIWidgetBase)
  self._wtBaseProtectivePartText = self:Wnd("wRicochetText_2", UITextBlock)
  self._wtBaseProtectivePartTitle = self._wtBaseProtectPartPanel:Wnd("TextBlock_328", UITextBlock)
  self._wtDefendTipsPanel = self:Wnd("wHelmetDamagesReductionItem", UIWidgetBase)
  self._wtDefendTipsPanel:SelfHitTestInvisible()
  self._wtDefendTipsCheckbox = self:Wnd("WBP_CommonButtonInstruction_64", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtDefendTipsCheckbox:Event("OnCheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtDefendTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtDefendTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtDefendTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtDefendTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnTipsClicked, self)
  end
  self._wtHelmetLevelText = self._wtDefendTipsPanel:Wnd("DFTextBlock_1", UITextBlock)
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
  self._wtDurabilityText = self:Wnd("wRicochetText_1", UITextBlock)
  self._wtRepairRatioPanel = self:Wnd("WBP_ItemDetailContent_Item_1", UIWidgetBase)
  self._wtRepairRatioText = self:Wnd("DFTextBlock", UITextBlock)
end

-- Original source @ItemDetailContentHelmet.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnBtnDurabilityTipsClicked]
ItemDetailContentHelmet.OnBtnDurabilityTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.Durability, self._wtDurabilityTipsCheckbox, self._wtDurabilityTipsPanel, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentHelmet.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnBtnDurabilityTipsHoverd]
ItemDetailContentHelmet.OnBtnDurabilityTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.Durability, self._wtDurabilityTipsCheckbox, self._wtDurabilityTipsPanel, true, nil, nil, 40)
end

-- Original source @ItemDetailContentHelmet.lua, lines 99-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnBtnTipsClicked]
ItemDetailContentHelmet.OnBtnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenHelmetProtectionTips(self._armorLevel, self._wtDefendTipsCheckbox, self._wtDefendTipsPanel, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentHelmet.lua, lines 107-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnBtnTipsHoverd]
ItemDetailContentHelmet.OnBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenHelmetProtectionTips(self._armorLevel, self._wtDefendTipsCheckbox, self._wtDefendTipsPanel, 40)
end

-- Original source @ItemDetailContentHelmet.lua, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnBtnTipsUnhoverd]
ItemDetailContentHelmet.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentHelmet.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnShow]
ItemDetailContentHelmet.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContentHelmet.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnHide]
ItemDetailContentHelmet.OnHide = function(self)
  self:_RemoveEventListener()
end

-- Original source @ItemDetailContentHelmet.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_AddEventListener]
ItemDetailContentHelmet.AddEventListener = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemRepaireSuccess, self._OnItemRepaireSuccess, self)
end

-- Original source @ItemDetailContentHelmet.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_RemoveEventListener]
ItemDetailContentHelmet.RemoveEventListener = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtItemRepaireSuccess)
end

-- Original source @ItemDetailContentHelmet.lua, lines 140-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:SetItem]
ItemDetailContentHelmet.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self._instanceId = 0
  self:_SetArmorDetail()
  self:_InternalUpdateBaseProtectionUI()
end

-- Original source @ItemDetailContentHelmet.lua, lines 148-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_SetArmorDetail]
ItemDetailContentHelmet.SetArmorDetail = function(self)
  local equipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  if not equipmentFeature then
    logerror("equipmentFeature is nil! itemId:", self._itemInfo and self._itemInfo.id or 0)
    return
  end
  self._armorLevel = equipmentFeature.ArmorLevel
  local funcCfg
  self._wtArmorDurableText:SetText(equipmentFeature.curDurability)
  self._wtArmorDurableTextMax:SetText("/" .. equipmentFeature.maxDurability)
  local progressBar = self._wtArmorProcess:Wnd("wProgressBar", UIProgressBar)
  progressBar:SetPercent(equipmentFeature.curDurability / equipmentFeature.maxDurability)
  local bIsHelmet = equipmentFeature._itemSubType == EEquipmentType.Helmet
  local bIsBreastPlate = equipmentFeature._itemSubType == EEquipmentType.BreastPlate
  if bIsHelmet then
    self._wtProtectivePartTitle:SetText(ItemDetailConfig.Loc.AbnormalProtection)
  elseif bIsBreastPlate then
    self._wtProtectivePartTitle:SetText(ItemDetailConfig.Loc.ProtectionPart)
  else
    self._wtProtectivePartTitle:SetText(ItemDetailConfig.Loc.ProtectionPart2)
  end
  self._wtProtectPartText:SetText(equipmentFeature.protectionPartText)
  self._wtHelmetLevelText:SetText(string.format(ItemDetailConfig.Loc.levelText, equipmentFeature.ArmorLevel))
  if equipmentFeature.curDurability <= MathUtil.GetRoundingNum(equipmentFeature.maxDurability / 3) then
    self._wtArmorDurableText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
    progressBar:SetFillColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
  else
    self._wtArmorDurableText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
    progressBar:SetFillColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
  end
  if 0 >= equipmentFeature.curDurability then
    self._wtHelmetLevelText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self._wtHelmetLevelText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  self._wtArmorDurableTextMax:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White(50%)"))
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap_1)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap_2)
  funcCfg = ItemConfigTool.GetHelmetArmorFunctionById(self._itemInfo.id)
  if funcCfg then
    self._protectionPart = funcCfg.ProtectionPart or 0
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
            loginfo("ItemDetailContentHelmet:_SetArmorDetail() BuffId:%s is Hide!", value.BuffId)
          end
        end
      end
    end
    self:_internalUpdateBuff(buffInfos1, self._wtBodesetLabelBtn, self._wtBodesetLabelWrap)
    self:_internalUpdateBuff(buffInfos2, self._wtBodesetLabelBtn_1, self._wtBodesetLabelWrap_1)
    self:_internalUpdateBuff(buffInfos3, self._wtBodesetLabelBtn_2, self._wtBodesetLabelWrap_2)
  end
  self:_ComparetoEquipped(equipmentFeature)
  local armorFunctionTable = ItemConfigTool.GetHelmetArmorFunctionById(self._itemInfo.id)
  local strDurability = ""
  if armorFunctionTable then
    strDurability = armorFunctionTable.DurabilityReductionRepairInGameStr or ""
  end
  self._wtDurabilityText:SetText(strDurability)
  if armorFunctionTable then
    local RepairRatioText = ItemDetailLogic.GetRepairEfficTextByHelmetLevel(self._itemInfo.id, equipmentFeature.ArmorLevel)
    if RepairRatioText then
      self._wtRepairRatioText:SetText(RepairRatioText)
    else
      self._wtRepairRatioText:SetText(armorFunctionTable.RepairRatioInGame)
    end
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    self._wtDurabilityTipsPanel:Collapsed()
    self._wtRepairRatioPanel:Collapsed()
    self._wtProtectPartPanel:Collapsed()
  else
    self._wtDurabilityTipsPanel:SelfHitTestInvisible()
    self._wtRepairRatioPanel:SelfHitTestInvisible()
    self._wtProtectPartPanel:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailContentHelmet.lua, lines 306-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_InternalUpdateBaseProtectionUI]
ItemDetailContentHelmet.InternalUpdateBaseProtectionUI = function(self)
  local equipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  if not equipmentFeature then
    logerror("equipmentFeature is nil! itemId:", self._itemInfo and self._itemInfo.id or 0)
    self._wtBaseProtectPartPanel:SetActive(false)
    return
  end
  local baseProtectionPartText = tostring(equipmentFeature.baseProtectionPartText)
  local bIsShow = baseProtectionPartText and 0 < string.len(baseProtectionPartText)
  self._wtBaseProtectPartPanel:SetActive(bIsShow)
  if not bIsShow then
    return
  end
  self._wtBaseProtectivePartTitle:SetText(ItemDetailConfig.Loc.HelmetProtectionPart)
  self._wtBaseProtectivePartText:SetText(equipmentFeature.baseProtectionPartText)
end

-- Original source @ItemDetailContentHelmet.lua, lines 325-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_internalUpdateBuff]
ItemDetailContentHelmet.internalUpdateBuff = function(self, buffInfos, buffPanel, buffWrap)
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
        Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, buffWrap, self._instanceId, buffCfg, extraDesc)
      end
    end
  else
    buffPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContentHelmet.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:HideAllTipsBtn]
ItemDetailContentHelmet.HideAllTipsBtn = function(self)
  self:_TryCallSelfWaitLoadFunc(self._HideAllTipsBtn, {})
end

-- Original source @ItemDetailContentHelmet.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_HideAllTipsBtn]
ItemDetailContentHelmet.HideAllTipsBtn__L349_351 = function(self)
end

-- Original source @ItemDetailContentHelmet.lua, lines 353-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_OnItemRepaireSuccess]
ItemDetailContentHelmet.OnItemRepaireSuccess = function(self, itemInfo)
  if itemInfo and itemInfo.instanceId == self._itemInfo.instanceId then
    self:_SetArmorDetail()
  end
end

-- Original source @ItemDetailContentHelmet.lua, lines 359-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:_ComparetoEquipped]
ItemDetailContentHelmet.ComparetoEquipped = function(self, equipmentFeature)
  local equipslot = Server.InventoryServer:GetSlot(ESlotType.Helmet, ESlotGroup.Player)
  local equippedment = equipslot:GetEquipItem()
  if equippedment then
    local equippedmentFeature = equippedment:GetFeature(EFeatureType.Equipment)
    if equipmentFeature.ArmorLevel > equippedmentFeature.ArmorLevel then
      Module.Inventory.Config.Events.evtShowEquipCompareIcon:Invoke(ESlotType.Helmet, false)
    else
      if equipmentFeature.ArmorLevel < equippedmentFeature.ArmorLevel then
        Module.Inventory.Config.Events.evtShowEquipCompareIcon:Invoke(ESlotType.Helmet, true)
      else
      end
    end
  else
  end
end

-- Original source @ItemDetailContentHelmet.lua, lines 385-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:PlayInAnim]
ItemDetailContentHelmet.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentArmor_in)
end

-- Original source @ItemDetailContentHelmet.lua, lines 389-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentHelmet][string:OnClose]
ItemDetailContentHelmet.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap_1)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap_2)
end

return ItemDetailContentHelmet
