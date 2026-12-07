-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmor
-- Debug sources: @ItemDetailContentArmor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentArmor = {}

-- Original source @ItemDetailContentArmor.lua, lines 16-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmor][string:Ctor]
ItemDetailContentArmor.Ctor = function(self)
  self._itemInfo = nil
  self._wtBodyArmorValueItem = self:Wnd("wBodyArmorValueItem", UIWidgetBase)
  self._wtBodyArmorValueItem:SetVisibility(ESlateVisibility.Collapsed)
  self._wtDurabilityText = self:Wnd("wDurabilityText", UITextBlock)
  self._wtDurabilityTextMax = self:Wnd("wDurabilityText_1", UITextBlock)
  self._wtArmorDefenseWidget = self:Wnd("ArmorValue", UIWidgetBase)
  self._wtDefenseLevelWidget = self:Wnd("WBP_DefenseLevel", UIWidgetBase)
  self._wtDefenseText = self._wtArmorDefenseWidget:Wnd("wValueText", UITextBlock)
  self._wtDefenseLevelText = self._wtDefenseLevelWidget:Wnd("wValueText", UITextBlock)
  self._wtBodesetLabelBtn = self:Wnd("wBodesetLabelBtn", UIWidgetBase)
  self._wtBodesetLabelWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  self._wtProtectivePartText = self:Wnd("wRicochetText", UITextBlock)
end

-- Original source @ItemDetailContentArmor.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmor][string:OnShow]
ItemDetailContentArmor.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailContentArmor.lua, lines 49-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmor][string:OnHide]
ItemDetailContentArmor.OnHide = function(self)
end

-- Original source @ItemDetailContentArmor.lua, lines 63-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmor][string:SetItem]
ItemDetailContentArmor.SetItem = function(self, item)
  self._itemInfo = item
  local EquipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  self:_SetArmorDetail()
end

-- Original source @ItemDetailContentArmor.lua, lines 76-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmor][string:_SetArmorDetail]
ItemDetailContentArmor.SetArmorDetail = function(self)
  local EquipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  local funcCfg
  if EquipmentFeature.curDurability == nil then
    self._wtDurabilityText:SetText("∞")
  else
    self._wtDurabilityText:SetText(EquipmentFeature.curDurability)
    self._wtDurabilityTextMax:SetText("/" .. EquipmentFeature.maxDurability)
  end
  self._wtDefenseLevelText:SetText(string.format("LV.%d", EquipmentFeature.ArmorLevel))
  if EquipmentFeature._itemSubType == EEquipmentType.BreastPlate then
    self._wtArmorDefenseWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtDefenseText:SetText(EquipmentFeature.maxArmorValue)
    funcCfg = ItemConfigTool.GetBodyArmorFunctionById(self._itemInfo.id)
  else
    self._wtArmorDefenseWidget:SetVisibility(ESlateVisibility.Collapsed)
    funcCfg = ItemConfigTool.GetHelmetArmorFunctionById(self._itemInfo.id)
  end
  if EquipmentFeature.curDurability <= MathUtil.GetRoundingNum(EquipmentFeature.maxDurability / 3) then
    self._wtDurabilityText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
    self._wtDefenseText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self._wtDurabilityText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
    self._wtDefenseText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  if EquipmentFeature.curDurability <= 0 then
    self._wtDefenseLevelText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
  else
    self._wtDefenseLevelText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  end
  self._wtDurabilityTextMax:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  self._wtProtectivePartText:SetText(EquipmentFeature.protectionPartText)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBodesetLabelWrap)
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
end

-- Original source @ItemDetailContentArmor.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentArmor][string:OnClose]
ItemDetailContentArmor.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBodesetLabelWrap)
end

return ItemDetailContentArmor
