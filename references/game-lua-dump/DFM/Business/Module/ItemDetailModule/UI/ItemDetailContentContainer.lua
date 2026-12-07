-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer
-- Debug sources: @ItemDetailContentContainer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentContainer = {}

-- Original source @ItemDetailContentContainer.lua, lines 18-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:Ctor]
ItemDetailContentContainer.Ctor = function(self)
  self._itemInfo = nil
  self._wtUpgratePanel = self:Wnd("wUpgratePanel", UIWidgetBase)
  if self._wtUpgratePanel then
    self._wtUpgrateBtn = self._wtUpgratePanel:Wnd("wGiftRandomDetailBtn", DFCommonCheckButtonOnly)
    self._wtUpgrateBtn:Event("OnCheckedBoxStateChangedNative", self._CheckedBoxStateChanged, self)
  end
  self._bigTipsAlignWidget = nil
end

-- Original source @ItemDetailContentContainer.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:_SetDescriptionWindowInfo]
ItemDetailContentContainer.SetDescriptionWindowInfo = function(self, dataList, name, subTitle, alignWidget, openCallback)
  self._dataList = dataList
  self._alignWidget = alignWidget
  self._name = name
  self._subTitle = subTitle
  self._openCallback = openCallback
end

-- Original source @ItemDetailContentContainer.lua, lines 42-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:_CheckedBoxStateChanged]
ItemDetailContentContainer.CheckedBoxStateChanged = function(self)
  local handle = Module.CommonTips:ShowDescriptionWindow(self._wtUpgrateBtn, self._name, nil, self._dataList, self._alignWidget, self._subTitle)
  if handle == nil then
    return
  end
  if self._openCallback then
    safecall(self._openCallback)
  end
end

-- Original source @ItemDetailContentContainer.lua, lines 54-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:SetItem]
ItemDetailContentContainer.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  local itemFeature = self._itemInfo:GetFeature()
  local isContainer = not itemFeature:IsExtendItem()
  if isContainer then
    local equipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
    if equipmentFeature:IsBag() or equipmentFeature:IsChestHanging() then
      self:_SetBagAndChestDetail()
    else
      self:_SetContainerDetail()
    end
  else
    self:_SetDepotDetailNew()
  end
end

-- Original source @ItemDetailContentContainer.lua, lines 73-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:_SetContainerDetail]
ItemDetailContentContainer.SetContainerDetail = function(self)
  self._wtStoreTypePanel = self:Wnd("wStoreTypePanel", UIWidgetBase)
  self._wtStoreTypePanel:Collapsed()
  self._wtForbidTypePanel = self:Wnd("wForbidTypePanel", UIWidgetBase)
  self._wtForbidTypeText = self:Wnd("wForbidTypeText", UITextBlock)
  self._wtContainerSizeText = self:Wnd("wDesc", UITextBlock)
  self._wtContainerFeature = self:Wnd("wContainerFeature", UIWidgetBase)
  local equipmentFeature = self._itemInfo:GetFeature(EFeatureType.Equipment)
  local propSlotConfig = Facade.TableManager:GetTable("PropSlotConfig")
  local length, height = equipmentFeature:GetRealLengthAndHeight()
  self._wtContainerSizeText:SetText(string.format("%d<customstyle color=\"C002\">(%dx%d)</>", equipmentFeature:GetContainerSize(), length, height))
  local slotTbl = {}
  if equipmentFeature and equipmentFeature:IsSafeBox() then
    self._wtContainerFeature:SetVisibility(ESlateVisibility.Collapsed)
    if self._wtUpgratePanel then
      self._wtUpgratePanel:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    self._wtContainerFeature:SetVisibility(ESlateVisibility.Collapsed)
    if self._wtUpgratePanel then
      self._wtUpgratePanel:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if 0 < #slotTbl then
    if self._wtForbidTypePanel then
      self._wtForbidTypePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    local iconTable = {}
    for _, id in ipairs(slotTbl) do
      local depositSortClassTable = Facade.TableManager:GetTable("DepositSortClass")
      for _, row in pairs(depositSortClassTable) do
        local isFind = false
        for _, value in ipairs(row.ItemTypeID) do
          if value == tonumber(id) then
            iconTable[row.ClassName] = row.ClassIconPath
            isFind = true
            break
          end
          if isFind then
            break
          end
        end
      end
    end
    local str = ""
    local isOne = true
    for name, _ in pairs(iconTable) do
      if isOne then
        str = name
        isOne = false
      else
        str = StringUtil.Key2StrFormat(ItemDetailConfig.Loc.forbidTypeText, {itemcategory_1 = str, itemcategory_2 = name})
      end
    end
    self._wtForbidTypeText:SetText(str)
  elseif self._wtForbidTypePanel then
    self._wtForbidTypePanel:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:_SetExchangeBtn()
end

-- Original source @ItemDetailContentContainer.lua, lines 154-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:_SetBagAndChestDetail]
ItemDetailContentContainer.SetBagAndChestDetail = function(self)
  self._wtBagCapacityPanel = self:Wnd("WBP_ItenDetail_BagCapacity", UIWidgetBase)
  self._wtBagCapacity = self._wtBagCapacityPanel:Wnd("wDesc", UITextBlock)
  self._wtBuffWrapPanel = self:Wnd("wBackpack", UIWidgetBase)
  self._wtBuffWrapPanel:Collapsed()
  self._wtwBuffWrap = self:Wnd("wBuffWrap", UIWidgetBase)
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
  self:_ComparetoEquipped(equipmentFeature)
  if funcCfg and Server.ArmedForceServer:GetCurArmedForceMode() ~= EArmedForceMode.MP then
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
      Facade.UIManager:RemoveSubUIByParent(self, self._wtwBuffWrap)
      table.sort(buffInfos, ItemConfigTool.SortByBuffDebuffType)
      for _, buffInfo in ipairs(buffInfos) do
        local buffCfg = ItemConfigTool.GetBuffById(buffInfo.buffId)
        local extraDesc
        if buffCfg then
          if 0 < buffCfg.Duration then
            extraDesc = buffCfg.Duration .. "s"
          end
          Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailBufferItem, self._wtwBuffWrap, nil, buffCfg, extraDesc)
        end
      end
    end
  end
end

-- Original source @ItemDetailContentContainer.lua, lines 207-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:_ComparetoEquipped]
ItemDetailContentContainer.ComparetoEquipped = function(self, equipmentFeature)
  local equippedment, equipSlot
  if equipmentFeature:IsBag() then
    equipSlot = Server.InventoryServer:GetSlot(ESlotType.Bag, ESlotGroup.Player)
    equippedment = equipSlot:GetEquipItem()
  elseif equipmentFeature:IsChestHanging() then
    equipSlot = Server.InventoryServer:GetSlot(ESlotType.ChestHanging, ESlotGroup.Player)
    equippedment = equipSlot:GetEquipItem()
  end
  if equippedment then
    local equippedmentFeature = equippedment:GetFeature(EFeatureType.Equipment)
    if equipmentFeature:GetContainerSize() > equippedmentFeature:GetContainerSize() then
      Module.Inventory.Config.Events.evtShowEquipCompareIcon:Invoke(equipSlot.SlotType, false)
    else
      if equipmentFeature:GetContainerSize() < equippedmentFeature:GetContainerSize() then
        Module.Inventory.Config.Events.evtShowEquipCompareIcon:Invoke(equipSlot.SlotType, true)
      else
      end
    end
  else
  end
end

-- Original source @ItemDetailContentContainer.lua, lines 239-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:_SetDepotDetailNew]
ItemDetailContentContainer.SetDepotDetailNew = function(self)
  self._wtBagCapacityPanel = self:Wnd("Capacity", UIWidgetBase)
  self._wtBagCapacity = self._wtBagCapacityPanel:Wnd("wDesc", UITextBlock)
  self._wtStoreTypePanel = self:Wnd("wStoreTypePanel", UIWidgetBase)
  self._wtStoreTypeText = self:Wnd("wStoreTypeText", UITextBlock)
  self._wtBuffWrapPanel = self:Wnd("wContainerFeature", UIWidgetBase)
  self._wtBuffWrapPanel:Collapsed()
  local extDesRow = ItemConfigTool.GetExtentionBoxDescRowById(self._itemInfo.id)
  if extDesRow then
    self._wtBagCapacity:SetText(string.format("%d<customstyle color=\"C002\"> (%dx%d)</>", extDesRow.GainPosLength * extDesRow.GainPosWidth, extDesRow.GainPosLength, extDesRow.GainPosWidth))
    local typeIconPaths, typeTipsTexts = ItemHelperTool.GetTypeIconAndTipsByExtItemId(self._itemInfo.id)
    if #typeIconPaths == 0 then
    else
      local str = ""
      local isOne = true
      for _, name in ipairs(typeTipsTexts) do
        if isOne then
          str = StringUtil.SequentialFormat("{0}", name)
          isOne = false
        else
          str = StringUtil.SequentialFormat("{0}/{1}", str, name)
        end
      end
      self._wtStoreTypeText:SetText(str)
      self._wtStoreTypePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  else
    self._wtStoreTypePanel:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:_SetExchangeBtn()
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return
  end
end

-- Original source @ItemDetailContentContainer.lua, lines 302-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:_SetExchangeBtn]
ItemDetailContentContainer.SetExchangeBtn = function(self)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    if self._wtUpgratePanel then
      self._wtUpgratePanel:SetVisibility(ESlateVisibility.Collapsed)
    end
    return
  end
  local gotoShopExchangeCallback = SafeCallBack(function(caller, data)
    local function jumpCallback(exchangeId)
      local ret = Module.Shop:JumpToShopItemViewByExchangeId(exchangeId, self._itemInfo.gid)
      
      LogAnalysisTool.DoSendJumpItemUsePlaceUILog(ItemDetailConfig.EItemUsePlace.Exchange)
      return ret
    end
    
    Module.ItemDetail:JumpTo(JumpConfig.EJumpToModule.Shop, data.jumpArgs, jumpCallback)
  end)
  local usePlaceInfo = {}
  local bHaveUsePlace = false
  usePlaceInfo.sourceType = ItemDetailConfig.EItemUsePlace.Exchange
  usePlaceInfo.dataList = {}
  local jumpToExchangeData = Module.Shop:GetCanExchangeIdListById(self._itemInfo.id)
  if jumpToExchangeData then
    for _, exchangeId in ipairs(jumpToExchangeData) do
      local data = {}
      local shopItem = Server.ShopServer:GetSItemDetailStructByExchangeId(exchangeId)
      data.title = shopItem:GetItemName()
      local bUnlock = shopItem:GetIsUnlock()
      if bUnlock then
        local bEnough = shopItem:GetIsCostEnough(1)
        if bEnough then
          data.descContent = ItemDetailConfig.Loc.itemEnough
          data.btnText = ItemDetailConfig.Loc.gotoExchange
        else
          data.descContent = ItemDetailConfig.Loc.itemNotEnough
          data.btnText = ItemDetailConfig.Loc.gotoLook
        end
        data.showBtn = true
        data.btnCallback = gotoShopExchangeCallback
        data.jumpArgs = exchangeId
      else
        data.descContent = ItemDetailConfig.Loc.curLock
        data.showBtn = false
      end
      bHaveUsePlace = true
      table.insert(usePlaceInfo.dataList, data)
    end
  end

  local function clickBtnCallback()
    LogAnalysisTool.SetCurItemDetailItemId(self._itemInfo.id)
    LogAnalysisTool.DoSendOpenItemSourceUILog(usePlaceInfo.sourceType)
  end

  local upgradeWayText = {}
  table.insert(upgradeWayText, Module.ItemDetail.Config.Loc.exchangeHigher)
  if self._wtUpgratePanel then
    self._wtUpgratePanel:SetItemText(upgradeWayText)
  end
  self:_SetDescriptionWindowInfo(usePlaceInfo.dataList, Module.ItemDetail.Config.Loc.exchangeHigher, Module.ItemDetail.Config.Loc.titleUsePlace, self._bigTipsAlignWidget, clickBtnCallback)
  if self._wtUpgratePanel then
    if bHaveUsePlace then
      self._wtUpgratePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtUpgratePanel:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @ItemDetailContentContainer.lua, lines 374-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:SetBigTipsAlignWidget]
ItemDetailContentContainer.SetBigTipsAlignWidget = function(self, widget)
  self._bigTipsAlignWidget = widget
  if self._wtExchangeHigher then
    self._alignWidget = widget
  end
end

-- Original source @ItemDetailContentContainer.lua, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:PlayInAnim]
ItemDetailContentContainer.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.WBP_ContentContainer_in)
end

-- Original source @ItemDetailContentContainer.lua, lines 386-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentContainer][string:OnClose]
ItemDetailContentContainer.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtwBuffWrap)
end

return ItemDetailContentContainer
