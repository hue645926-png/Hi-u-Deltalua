-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor
-- Debug sources: @ItemDetailContentArmor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentArmor = {}

-- Original source @ItemDetailContentArmor.lua, lines 15-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:Ctor]
ItemDetailContentArmor.Ctor = function(self)
  self._itemInfo = nil
  self._armorLevel = 0
  self._bitmaskProtectionPart = 0
  self._wtCurArmorDurableText = self:Wnd("wArmorDurableText", UITextBlock)
  self._wtMaxArmorDurableText = self:Wnd("wArmorDurableText_1", UITextBlock)
  self._wtArmorProcess = self:Wnd("wProcess3", UIWidgetBase)
  self._wtBodesetLabelBtn = self:Wnd("wBodesetLabelBtn", UIWidgetBase)
  self._wtBodesetLabelWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  self._wtDefendTipsPanel = self:Wnd("WBP_ItemDetailContent_Item", UIWidgetBase)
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
  self._wtBodyArmorLevelText = self:Wnd("WBP_ItemDetailContent_Item", UIWidgetBase):Wnd("DFTextBlock_1", UITextBlock)
  self._wtPartTipsPanel = self:Wnd("wHelmetRicochetItem", UIWidgetBase)
  self._wtPartTipsCheckbox = self:Wnd("WBP_CommonButtonInstruction", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtPartTipsCheckbox:Event("OnCheckedHovered", self.OnBtnPartTipsHoverd, self)
    self._wtPartTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtPartTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnPartTipsHoverd, self)
    self._wtPartTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtPartTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnPartTipsClicked, self)
  end
  self._wtProtectivePartText = self._wtPartTipsPanel:Wnd("wRicochetText", UIWidgetBase)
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

-- Original source @ItemDetailContentArmor.lua, lines 75-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnBtnDurabilityTipsClicked]
ItemDetailContentArmor.OnBtnDurabilityTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.Durability, self._wtDurabilityTipsCheckbox, self._wtDurabilityTipsPanel, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentArmor.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnBtnDurabilityTipsHoverd]
ItemDetailContentArmor.OnBtnDurabilityTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.Durability, self._wtDurabilityTipsCheckbox, self._wtDurabilityTipsPanel, true, nil, nil, 40)
end

-- Original source @ItemDetailContentArmor.lua, lines 88-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnBtnPartTipsClicked]
ItemDetailContentArmor.OnBtnPartTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenHelmetProtectionPartTips(self._bitmaskProtectionPart, self._wtPartTipsCheckbox, self._wtPartTipsPanel, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentArmor.lua, lines 96-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnBtnPartTipsHoverd]
ItemDetailContentArmor.OnBtnPartTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenHelmetProtectionPartTips(self._bitmaskProtectionPart, self._wtPartTipsCheckbox, self._wtPartTipsPanel, 40)
end

-- Original source @ItemDetailContentArmor.lua, lines 101-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnBtnTipsClicked]
ItemDetailContentArmor.OnBtnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenHelmetProtectionTips(self._armorLevel, self._wtDefendTipsCheckbox, self._wtDefendTipsPanel, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentArmor.lua, lines 109-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnBtnTipsHoverd]
ItemDetailContentArmor.OnBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenHelmetProtectionTips(self._armorLevel, self._wtDefendTipsCheckbox, self._wtDefendTipsPanel, 40)
end

-- Original source @ItemDetailContentArmor.lua, lines 114-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnBtnTipsUnhoverd]
ItemDetailContentArmor.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentArmor.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnOpen]
ItemDetailContentArmor.OnOpen = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContentArmor.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:OnClose]
ItemDetailContentArmor.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap)
end

-- Original source @ItemDetailContentArmor.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:_AddEventListener]
ItemDetailContentArmor.AddEventListener = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemRepaireSuccess, self._OnItemRepaireSuccess, self)
end

-- Original source @ItemDetailContentArmor.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:_RemoveEventListener]
ItemDetailContentArmor.RemoveEventListener = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtItemRepaireSuccess)
end

-- Original source @ItemDetailContentArmor.lua, lines 143-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:SetItem]
ItemDetailContentArmor.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetArmorDetail()
end

-- Original source @ItemDetailContentArmor.lua, lines 149-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:_SetArmorDetail]
ItemDetailContentArmor.SetArmorDetail = function(self)
  local equipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  if not equipmentFeature then
    return
  end
  self._armorLevel = equipmentFeature.ArmorLevel
  local funcCfg
  self._wtCurArmorDurableText:SetText(equipmentFeature.curDurability)
  self._wtMaxArmorDurableText:SetText("/" .. equipmentFeature.maxDurability)
  local progressBar = self._wtArmorProcess:Wnd("wProgressBar", UIProgressBar)
  progressBar:SetPercent(equipmentFeature.curDurability / equipmentFeature.maxDurability)
  self._wtBodyArmorLevelText:SetText(string.format(ItemDetailConfig.Loc.levelText, equipmentFeature.ArmorLevel))
  if equipmentFeature.curDurability <= MathUtil.GetRoundingNum(equipmentFeature.maxDurability / 3) then
    progressBar:SetFillColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
    self._wtCurArmorDurableText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    progressBar:SetFillColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
    self._wtCurArmorDurableText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  if equipmentFeature.curDurability <= 0 then
    self._wtBodyArmorLevelText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self._wtBodyArmorLevelText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  self._wtMaxArmorDurableText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White(50%)"))
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap)
  funcCfg = ItemConfigTool.GetBodyArmorFunctionById(self._itemInfo.id)
  if funcCfg then
    local buffInfos = {}
    if funcCfg.BuffOps then
      for insertIDX, value in pairs(funcCfg.BuffOps) do
        local bHide = table.contains(ItemDetailConfig.EHideHelmetAndArmorBuffID, tostring(value.BuffId))
        if not bHide then
          local buffCfg = ItemConfigTool.GetBuffById(value.BuffId)
          if buffCfg then
            table.insert(buffInfos, {
              buffId = value.BuffId,
              buffDebuffType = buffCfg.BuffDebuffType,
              insertIDX = insertIDX
            })
          end
        else
          loginfo("ItemDetailContentArmor:_SetArmorDetail() BuffId:%s is Hide!", value.BuffId)
        end
      end
    end
    if buffInfos and 0 < #buffInfos then
      self._wtBodesetLabelBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      table.sort(buffInfos, ItemConfigTool.SortByBuffDebuffType)
      for _, buffInfo in ipairs(buffInfos) do
        local buffCfg = ItemConfigTool.GetBuffById(buffInfo.buffId)
        local extraDesc
        if buffCfg then
          if 0 < buffCfg.Duration then
            extraDesc = buffCfg.Duration .. "s"
          end
          Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, self._wtBodesetLabelWrap, nil, buffCfg, extraDesc)
        end
      end
    else
      self._wtBodesetLabelBtn:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  self:_ComparetoEquipped(equipmentFeature)
  self._wtProtectivePartText:SetText(equipmentFeature.protectionPartText)
  local armorFunctionTable = ItemConfigTool.GetBodyArmorFunctionById(self._itemInfo.id)
  local strDurability = ""
  if armorFunctionTable then
    strDurability = armorFunctionTable.DurabilityReductionRepairInGameStr or ""
    self._bitmaskProtectionPart = armorFunctionTable.BitmaskProtectionPart or ""
  end
  self._wtDurabilityText:SetText(strDurability)
  if armorFunctionTable then
    local RepairRatioText = ItemDetailLogic.GetRepairEfficTextByArmorLevel(self._itemInfo.id, equipmentFeature.ArmorLevel)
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
  else
    self._wtDurabilityTipsPanel:SelfHitTestInvisible()
    self._wtRepairRatioPanel:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailContentArmor.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:HideAllTipsBtn]
ItemDetailContentArmor.HideAllTipsBtn = function(self)
  self:_TryCallSelfWaitLoadFunc(self._HideAllTipsBtn, {})
end

-- Original source @ItemDetailContentArmor.lua, lines 287-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:_HideAllTipsBtn]
ItemDetailContentArmor.HideAllTipsBtn__L287_290 = function(self)
end

-- Original source @ItemDetailContentArmor.lua, lines 292-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:_OnItemRepaireSuccess]
ItemDetailContentArmor.OnItemRepaireSuccess = function(self, itemInfo)
  if itemInfo and itemInfo.instanceId == self._itemInfo.instanceId then
    self:_SetArmorDetail()
  end
end

-- Original source @ItemDetailContentArmor.lua, lines 298-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:_ComparetoEquipped]
ItemDetailContentArmor.ComparetoEquipped = function(self, equipmentFeature)
  local equipslot = Server.InventoryServer:GetSlot(ESlotType.BreastPlate, ESlotGroup.Player)
  local equippedment = equipslot:GetEquipItem()
  if equippedment then
    local equippedmentFeature = equippedment:GetFeature(EFeatureType.Equipment)
    if equipmentFeature.ArmorLevel > equippedmentFeature.ArmorLevel then
      Module.Inventory.Config.Events.evtShowEquipCompareIcon:Invoke(ESlotType.BreastPlate, false)
    else
      if equipmentFeature.ArmorLevel < equippedmentFeature.ArmorLevel then
        Module.Inventory.Config.Events.evtShowEquipCompareIcon:Invoke(ESlotType.BreastPlate, true)
      else
      end
    end
  else
  end
end

-- Original source @ItemDetailContentArmor.lua, lines 335-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentArmor][string:PlayInAnim]
ItemDetailContentArmor.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentArmor_in)
end

return ItemDetailContentArmor
