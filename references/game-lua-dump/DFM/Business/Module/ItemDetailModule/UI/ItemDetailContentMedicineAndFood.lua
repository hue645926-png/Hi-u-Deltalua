-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood
-- Debug sources: @ItemDetailContentMedicineAndFood.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentMedicineAndFood = {}

-- Original source @ItemDetailContentMedicineAndFood.lua, lines 15-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood][string:Ctor]
ItemDetailContentMedicineAndFood.Ctor = function(self)
  self._itemInfo = nil
  self._wtUseTimesContent = self:Wnd("wUseTimesContent", UIWidgetBase)
  self._wtUseTimeText = self:Wnd("wUseTimeText", UITextBlock)
  self._wtUseTimeText1 = self:Wnd("wUseTimeText_1", UITextBlock)
  self._wtBasicEffectContent = self:Wnd("wBasicEffectContent", UIWidgetBase)
  self._wtBasicEffectWrapBox = self:Wnd("wMedicineAndFoodWrapBox_0", UIWidgetBase)
  self._wtRemoveEffectContent = self:Wnd("wRemoveEffectContent", UIWidgetBase)
  self._wtRemoveEffectWrapBox = self:Wnd("wMedicineAndFoodWrapBox_1", UIWidgetBase)
  self._wtGainEffectContent = self:Wnd("wGainEffectContent", UIWidgetBase)
  self._wtGainEffectWrapBox = self:Wnd("wMedicineAndFoodWrapBox_2", UIWidgetBase)
  self._wtUseTimeText = self:Wnd("wUseTimeText", UITextBlock)
  self._wtUseTimeText1 = self:Wnd("wUseTimeText_1", UITextBlock)
  self._wtmaintenanceSitePanel = self:Wnd("MaintenanceParts", UIWidgetBase)
  self._wtmaintenanceSite = self:Wnd("DFTextBlock_103", UITextBlock)
  self._wtmaintenanceEfficiencyPanel = self:Wnd("MaintenanceEfficiency", UIWidgetBase)
  self._wtmaintenanceEfficiency = self:Wnd("DFTextBlock", UITextBlock)
end

-- Original source @ItemDetailContentMedicineAndFood.lua, lines 41-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood][string:SetItem]
ItemDetailContentMedicineAndFood.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self._bDeployVehicle = exArgs and exArgs.bDeployVehicle == true
  if self._bDeployVehicle then
    self:_SetDeployVehicleDetail()
    return
  end
  self:_SetMedicineAndFoodDetail()
end

-- Original source @ItemDetailContentMedicineAndFood.lua, lines 53-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood][string:_SetDeployVehicleDetail]
ItemDetailContentMedicineAndFood.SetDeployVehicleDetail = function(self)
  self._wtUseTimesContent = self:Wnd("wUseTimesContent", UIWidgetBase)
  self._wtUseTimesContentText = self._wtUseTimesContent and self._wtUseTimesContent:Wnd("TextBlock_328", UITextBlock)
  self._wtUseTimeText = self:Wnd("wUseTimeText", UITextBlock)
  self._wtUseTimeText1 = self:Wnd("wUseTimeText_1", UITextBlock)
  self._wtBasicEffectContent = self:Wnd("wBasicEffectContent", UIWidgetBase)
  self._wtRemoveEffectContent = self:Wnd("wRemoveEffectContent", UIWidgetBase)
  self._wtGainEffectContent = self:Wnd("wGainEffectContent", UIWidgetBase)
  self._wtmaintenanceSitePanel = self:Wnd("MaintenanceParts", UIWidgetBase)
  self._wtmaintenanceEfficiencyPanel = self:Wnd("MaintenanceEfficiency", UIWidgetBase)
  if self._wtBasicEffectContent then
    self._wtBasicEffectContent:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self._wtRemoveEffectContent then
    self._wtRemoveEffectContent:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self._wtGainEffectContent then
    self._wtGainEffectContent:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self._wtmaintenanceSitePanel then
    self._wtmaintenanceSitePanel:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self._wtmaintenanceEfficiencyPanel then
    self._wtmaintenanceEfficiencyPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
  if not self._wtUseTimesContent then
    logwarning("[DeployVehicle] _SetDeployVehicleDetail wUseTimesContent is nil, itemId =", self._itemInfo and self._itemInfo.id)
    return
  end
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bFrontEnd then
    self._wtUseTimesContent:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  self._wtUseTimesContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if self._wtUseTimesContentText then
    self._wtUseTimesContentText:SetText(Module.ItemDetail.Config.Loc.deployVehicleRemainTimes)
  end
  local curTimes, maxTimes = self:_GetDeployVehicleUseTimes()
  curTimes = curTimes or 0
  maxTimes = maxTimes or 0
  local wProgressBar = self._wtUseTimesContent:Wnd("wProgressBar", UIProgressBar)
  self:_SetProcess(curTimes, maxTimes, self._wtUseTimeText, wProgressBar)
  if self._wtUseTimeText then
    self._wtUseTimeText:SetText(tostring(curTimes))
  end
  if self._wtUseTimeText1 then
    self._wtUseTimeText1:SetText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.useTimesMaxFormat, tostring(maxTimes)))
  end
end

-- Original source @ItemDetailContentMedicineAndFood.lua, lines 102-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood][string:_GetDeployVehicleUseTimes]
ItemDetailContentMedicineAndFood.GetDeployVehicleUseTimes = function(self)
  if not self._itemInfo then
    return 0, 0
  end
  local curFromCpp = self._itemInfo.GetUseCount and self._itemInfo:GetUseCount() or nil
  local maxFromCpp = self._itemInfo.GetMaxUseCount and self._itemInfo:GetMaxUseCount() or nil
  return curFromCpp, maxFromCpp
end

-- Original source @ItemDetailContentMedicineAndFood.lua, lines 113-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood][string:_SetMedicineAndFoodDetail]
ItemDetailContentMedicineAndFood.SetMedicineAndFoodDetail = function(self)
  local itemDetailField = Module.ItemDetail.Field
  local healthFeature = self._itemInfo:GetFeature(EFeatureType.Health)
  if not healthFeature then
    return
  end
  self._wtUseTimesContent = self:Wnd("wUseTimesContent", UIWidgetBase)
  self._wtUseTimesContentText = self._wtUseTimesContent:Wnd("TextBlock_328", UITextBlock)
  self._wtUseTimeText = self:Wnd("wUseTimeText", UITextBlock)
  self._wtUseTimeText1 = self:Wnd("wUseTimeText_1", UITextBlock)
  self._wtBasicEffectContent = self:Wnd("wBasicEffectContent", UIWidgetBase)
  self._wtBasicEffectWrapBox = self:Wnd("wMedicineAndFoodWrapBox_0", UIWidgetBase)
  self._wtRemoveEffectContent = self:Wnd("wRemoveEffectContent", UIWidgetBase)
  self._wtRemoveEffectWrapBox = self:Wnd("wMedicineAndFoodWrapBox_1", UIWidgetBase)
  self._wtGainEffectContent = self:Wnd("wGainEffectContent", UIWidgetBase)
  self._wtGainEffectWrapBox = self:Wnd("wMedicineAndFoodWrapBox_2", UIWidgetBase)
  if not healthFeature.isDurabilityItem then
    self._wtUseTimesContent:SetVisibility(ESlateVisibility.Collapsed)
  else
    if healthFeature:IsArmorMedicine() then
      self._wtUseTimesContentText:SetText(Module.ItemDetail.Config.Loc.maintenancePoints)
    elseif healthFeature:IsDragMedicine() then
      self._wtUseTimesContentText:SetText(Module.ItemDetail.Config.Loc.durability)
    else
      self._wtUseTimesContentText:SetText(Module.ItemDetail.Config.Loc.useTimes)
    end
    self._wtUseTimesContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local curDurability, maxDurability = healthFeature:GetDurabilityValue()
    self:_SetProcess(curDurability, maxDurability, self._wtUseTimeText, self._wtUseTimesContent:Wnd("wProgressBar", UIProgressBar))
    self._wtUseTimeText:SetText(curDurability)
    self._wtUseTimeText1:SetText(StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.useTimesMaxFormat, tostring(maxDurability)))
  end
  self._wtBasicEffectContent:SetVisibility(ESlateVisibility.Collapsed)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBasicEffectWrapBox)
  local basicInfo = healthFeature:GetBasicEffectInfo()
  if 0 < #basicInfo then
    self._wtBasicEffectContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    for _, info in ipairs(basicInfo) do
      local buffCfg = {}
      local extraDesc
      buffCfg.BuffIconPath = nil
      local StrVaule
      if info.extra then
        StrVaule = tostring(MathUtil.GetPreciseDecimal(info.extra, 1))
        StrVaule = string.gsub(StrVaule, "%.0+$", "")
      end
      if info.tag == EUseItemFunctionType.HP then
        buffCfg.DisplayName = ItemDetailConfig.Loc.addHp
        extraDesc = StringUtil.SequentialFormat(ItemDetailConfig.Loc.addHpUnit, StrVaule)
        buffCfg.BuffIconPath = ItemDetailConfig.BuffResList.AddHp
      elseif info.tag == EUseItemFunctionType.HelmetArmor then
        buffCfg.DisplayName = ItemDetailConfig.Loc.helmetArmor
        extraDesc = StrVaule
        buffCfg.BuffIconPath = ItemDetailConfig.BuffResList.AddHelmetArmor
      elseif info.tag == EUseItemFunctionType.BodyArmor then
        buffCfg.DisplayName = ItemDetailConfig.Loc.BodyArmor
        extraDesc = StrVaule
        buffCfg.BuffIconPath = ItemDetailConfig.BuffResList.AddBodyArmor
      elseif info.tag == EUseItemFunctionType.Health then
        buffCfg.DisplayName = ItemDetailConfig.Loc.addHealth
        extraDesc = StrVaule
        buffCfg.BuffIconPath = ItemDetailConfig.BuffResList.AddHealth
      elseif info.tag == "Time" then
        buffCfg.DisplayName = ItemDetailConfig.Loc.timeToUse
        extraDesc = StringUtil.SequentialFormat(ItemDetailConfig.Loc.timeToUseUnits, StrVaule)
        buffCfg.BuffIconPath = ItemDetailConfig.BuffResList.Time
      elseif info.tag == EUseItemFunctionType.PartHealth then
        buffCfg.DisplayName = ItemDetailConfig.Loc.PartHealth
        extraDesc = StrVaule
        buffCfg.BuffIconPath = ItemDetailConfig.BuffResList.PartHealth
      elseif info.tag == EUseItemFunctionType.Bleeding then
        buffCfg.DisplayName = ItemDetailConfig.Loc.Bleeding
        extraDesc = StrVaule
        buffCfg.BuffIconPath = ItemDetailConfig.BuffResList.Bleeding
      end
      Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, self._wtBasicEffectWrapBox, nil, buffCfg, extraDesc)
    end
  end
  local removeInfo = healthFeature.displayRemoveBuffs
  local gainInfo = healthFeature.displayAddBuffs
  if 0 < #removeInfo then
    self._wtBasicEffectContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    for _, buffId in ipairs(removeInfo) do
      local buffCfg = ItemConfigTool.GetBuffById(buffId)
      local extraDesc
      if buffCfg then
        Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, self._wtBasicEffectWrapBox, nil, buffCfg, extraDesc)
      end
    end
  end
  if 0 < #gainInfo then
    self._wtBasicEffectContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    for _, buffId in ipairs(gainInfo) do
      local buffCfg = ItemConfigTool.GetBuffById(buffId)
      local extraDesc
      if buffCfg then
        if 0 < buffCfg.Duration then
          local StrVaule = tostring(MathUtil.GetPreciseDecimal(buffCfg.Duration, 1))
          StrVaule = string.gsub(StrVaule, "%.0+$", "")
          extraDesc = StringUtil.SequentialFormat(ItemDetailConfig.Loc.timeToUseUnits, StrVaule)
        end
        Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, self._wtBasicEffectWrapBox, nil, buffCfg, extraDesc)
      end
    end
  end
  self._wtRemoveEffectContent:Collapsed()
  self._wtGainEffectContent:Collapsed()
  local healthTable = ItemConfigTool.GetHealthInfoById(self._itemInfo.id)
  local strEfficiency = ""
  if healthTable and (healthTable.SubType == 4 or healthTable.SubType == 5) then
    self._wtmaintenanceSite:SetText(healthTable.ArmorInfo.bCanUseOnArmor and ItemDetailConfig.Loc.MaintenanceSite.breastplate or ItemDetailConfig.Loc.MaintenanceSite.helmet)
    if healthTable.ArmorInfo.RepairEfficient <= 0.5 then
      strEfficiency = ItemDetailConfig.Loc.MaintenanceEfficiency.level_3
    elseif healthTable.ArmorInfo.RepairEfficient <= 0.75 then
      strEfficiency = ItemDetailConfig.Loc.MaintenanceEfficiency.level_2
    else
      strEfficiency = ItemDetailConfig.Loc.MaintenanceEfficiency.level_1
    end
    self._wtmaintenanceEfficiency:SetText(strEfficiency)
    self._wtmaintenanceSitePanel:SetVisibility(ESlateVisibility.HitTestInvisible)
    self._wtmaintenanceEfficiencyPanel:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    self._wtmaintenanceSitePanel:SetVisibility(ESlateVisibility.Collapsed)
    self._wtmaintenanceEfficiencyPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailContentMedicineAndFood.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentMedicineAndFood][string:OnClose]
ItemDetailContentMedicineAndFood.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBasicEffectWrapBox)
end

return ItemDetailContentMedicineAndFood
