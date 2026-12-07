-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentCo<truncated>
-- Debug sources: @ItemDetailEquipContentContainer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentCo_truncated = {}

-- Original source @ItemDetailEquipContentContainer.lua, lines 15-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentCo<truncated>][string:Ctor]
ItemDetailEquipContentCo_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtBagCapacityPanel = self:Wnd("WBP_ItenDetail_BagCapacity_C_0", UIWidgetBase)
  self._wtBagCapacity = self._wtBagCapacityPanel:Wnd("wDesc", UITextBlock)
  self._wtBagCapacityName = self._wtBagCapacityPanel:Wnd("DFTextBlock_119", UITextBlock)
  self._wtBuffWrapPanel = self:Wnd("wBackpack", UIWidgetBase)
  self._wtBuffWrapPanel:Collapsed()
  self._wtwBuffWrap = self:Wnd("wBuffWrap", UIWidgetBase)
  self._wtWeightPanel = self:Wnd("WBP_ItemDetailContent_Item_1", UIWidgetBase)
  self._wtWeightText = self:Wnd("DFTextBlock", UITextBlock)
end

-- Original source @ItemDetailEquipContentContainer.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentCo<truncated>][string:OnShow]
ItemDetailEquipContentCo_truncated.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @ItemDetailEquipContentContainer.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentCo<truncated>][string:OnHide]
ItemDetailEquipContentCo_truncated.OnHide = function(self)
end

-- Original source @ItemDetailEquipContentContainer.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentCo<truncated>][string:OnClose]
ItemDetailEquipContentCo_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtwBuffWrap)
end

-- Original source @ItemDetailEquipContentContainer.lua, lines 55-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentCo<truncated>][string:SetItem]
ItemDetailEquipContentCo_truncated.SetItem = function(self, item)
  self._itemInfo = item
  self:_SetContainerDetail()
end

-- Original source @ItemDetailEquipContentContainer.lua, lines 61-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentCo<truncated>][string:_SetContainerDetail]
ItemDetailEquipContentCo_truncated.SetContainerDetail = function(self)
  local funcCfg
  local equipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  if equipmentFeature:IsBag() then
    self._wtBagCapacityPanel:BP_SetType(0)
    funcCfg = ItemConfigTool.GetBagFuncTable(self._itemInfo.id)
  else
    self._wtBagCapacityPanel:BP_SetType(1)
    funcCfg = ItemConfigTool.GetChestHangingFuncTable(self._itemInfo.id)
  end
  self._wtBagCapacity:SetText(string.format("%d", equipmentFeature:GetContainerSize()))
  self._wtBuffWrapPanel:SetVisibility(ESlateVisibility.Collapsed)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtwBuffWrap)
  if funcCfg then
    local buffInfos = {}
    if funcCfg.AddBuffs then
      for insertIDX, value in pairs(funcCfg.AddBuffs) do
        local buffCfg = ItemConfigTool.GetBuffById(value.BuffId)
        if buffCfg then
          table.insert(buffInfos, {
            buffId = value.BuffId,
            buffDebuffType = buffCfg.BuffDebuffType,
            insertIDX = insertIDX
          })
        end
      end
    end
    if buffInfos and 0 < #buffInfos then
      self._wtBuffWrapPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      table.sort(buffInfos, ItemConfigTool.SortByBuffDebuffType)
      for _, buffInfo in ipairs(buffInfos) do
        local buffCfg = ItemConfigTool.GetBuffById(buffInfo.buffId)
        local extraDesc
        if buffCfg then
          if 0 < buffCfg.Duration then
            extraDesc = buffCfg.Duration .. "s"
          end
          local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, self._wtwBuffWrap, nil, buffCfg, extraDesc)
          local uiIns = getfromweak(weakUIIns)
          if uiIns then
            uiIns:SelfHitTestInvisible()
          end
        end
      end
    end
  end
  if self._itemInfo.weight < 0.1 then
    self._wtWeightText:SetText(ItemDetailConfig.Loc.weigthMin)
  else
    self._wtWeightText:SetText(StringUtil.Key2StrFormat(ItemDetailConfig.Loc.weigth, {
      weight = MathUtil.GetNumberFormatStr(self._itemInfo.weight, 2)
    }))
  end
  self._wtWeightPanel:SetVisibility(self._itemInfo.weight == 0 and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  if ItemHelperTool.GetMainTypeById(self._itemInfo.id) == EItemType.Equipment and ItemHelperTool.GetSubTypeById(self._itemInfo.id) == EEquipmentType.SafeBox then
    self._wtWeightPanel:SetVisibility(ESlateVisibility.Collapsed)
    local length, height = equipmentFeature:GetRealLengthAndHeight()
    self._wtBagCapacity:SetText(string.format("%d<customstyle color=\"C002\">(%dx%d)</>", equipmentFeature:GetContainerSize(), length, height))
    self._wtBagCapacityName:SetText(ItemDetailConfig.Loc.capacity)
  else
    self._wtBagCapacityName:SetText(ItemDetailConfig.Loc.bagSpace)
  end
end

return ItemDetailEquipContentCo_truncated
