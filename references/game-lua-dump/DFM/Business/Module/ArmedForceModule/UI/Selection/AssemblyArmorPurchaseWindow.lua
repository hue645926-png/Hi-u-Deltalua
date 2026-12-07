-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow
-- Debug sources: @AssemblyArmorPurchaseWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyArmorPurchaseWindow = {}

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 18-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:Ctor]
AssemblyArmorPurchaseWindow.Ctor = function(self)
  self._wtCommonPopWindowsV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._ClosePanel, self)
  self._wtCommonPopWindowsV2:BindCloseCallBack(fCallbackIns)
  self._wtCanvasPanel = self:Wnd("DFCanvasPanel_28", UIWidgetBase)
  self._wtItemIcon = self:Wnd("wtItemIcon", IVMainIconComponent)
  self._wtItemIcon:GetItemViewMode(CommonWidgetConfig.EIVItemViewMode.CommonSlotItemView)
  self._wtQualityIcon = self:Wnd("wtQualityIcon", UIImage)
  self._wtName = self:Wnd("DFTextBlock_101", UITextBlock)
  self._wtBodyArmorLevelText = self:Wnd("DFTextBlock_449", UITextBlock)
  self._wtProtectivePartText = self:Wnd("DFTextBlock", UITextBlock)
  self._wtDurabilityText = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtCommonButtonV1S1 = self:Wnd("wtCommonButtonV1S1", DFCommonButtonOnly)
  self._wtCommonButtonV1S1:Event("OnClicked", self._OnClicked, self)
  self._wtCommonButtonV1S1:Event("OnDeClicked", self._OnDeClicked, self)
  self._wtArmorPurchaseItemList = {}
  for index = 1, 3 do
    local wtArmorPurchaseItem = self:Wnd("wtArmorPurchaseItem_" .. index, AssemblyArmorPurchaseItem)
    table.insert(self._wtArmorPurchaseItemList, wtArmorPurchaseItem)
  end
  self._wtArmorDurabilityIcons = {}
  self._selectIndex = 1
  self._fCheapBuyBatchCallBack = nil
  self._selectedSelectionData = nil
  self._fConfirmCallback = nil
  self._fCloseCallback = nil
  self._curProcessSlotType = nil
  self._goods = nil
  self._item = nil
  self._groupID = nil
  self._bBuying = false
  self._lastPrefWidget = nil
  self._item_id = 0
  self._first_pref = 1
  self._cur_pref = 1
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 66-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:OnClose]
AssemblyArmorPurchaseWindow.OnClose = function(self)
  if self._fCloseCallback then
    self._fCloseCallback(self._selectedSelectionData, self._cur_pref ~= self._first_pref)
  end
  self._fCloseCallback = nil
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 73-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:OnInitExtraData]
AssemblyArmorPurchaseWindow.OnInitExtraData = function(self, curSelectedSelectionData, curProcessSlotType, fConfirmCallback, fCloseCallback)
  self._selectedSelectionData = curSelectedSelectionData
  self._fConfirmCallback = fConfirmCallback
  self._fCloseCallback = fCloseCallback
  self._curProcessSlotType = curProcessSlotType
  self._item = self._selectedSelectionData:GetRepresentativeItem()
  self._groupID = Server.ArmedForceServer:GetCurSlotGroupId()
  if self._groupID == ESlotGroup.OutFit then
  else
    self:_InitGoodsData()
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 88-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:OnShowBegin]
AssemblyArmorPurchaseWindow.OnShowBegin = function(self)
  self:AddListeners()
  self:_InitItem()
  if self._selectedSelectionData and self._item then
    self._item_id = self._item.id
    local durabilityPref = Server.ArmedForceServer:GetArmorPref(self._item_id)
    self._first_pref = durabilityPref
    self._cur_pref = self._first_pref
    self._lastPrefWidget = self._wtArmorPurchaseItemList[durabilityPref]
    if self._groupID ~= ESlotGroup.OutFit then
      self._selectIndex = durabilityPref
    end
  end
  self:_RefreshArmorAuctionGrade()
  if IsHD() then
    self:_EnableNavigation(true)
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 110-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:OnHideBegin]
AssemblyArmorPurchaseWindow.OnHideBegin = function(self)
  self:RemoveAllLuaEvent()
  if IsHD() then
    self:_EnableNavigation(false)
  end
  if self._first_pref ~= self._cur_pref then
    loginfo("Armor durability pref changed, item_id: %d, from %d to %d", self._item_id, self._first_pref, self._cur_pref)
    LogAnalysisTool.DoSendEquipDurabilityBuyReportLog(self._item_id, self._cur_pref)
    Server.ArmedForceServer:SaveArmorPref()
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 125-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:OnHide]
AssemblyArmorPurchaseWindow.OnHide = function(self)
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 128-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:OnNavBack]
AssemblyArmorPurchaseWindow.OnNavBack = function(self)
  self:_ClosePanel()
  return true
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 133-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:AddListeners]
AssemblyArmorPurchaseWindow.AddListeners = function(self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnSelectedArmorIndexChanged, self._OnSelectedArmorIndexChanged, self)
  self:AddLuaEvent(Server.AuctionServer.Events.evtOnCSAuctionGetSaleListBatchRes, self._OnCSAuctionGetSaleListBatchRes, self)
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 150-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_InitGoodsData]
AssemblyArmorPurchaseWindow.InitGoodsData = function(self)
  self._goods = self._selectedSelectionData:GetGoods()
  local cheapBuyChannel, minPrice, currencyClientType = self._goods:GetMinPrice()
  for i = 1, 3 do
    local curCheapBuyChannel, curMinPrice, curCurrencyClientType = self._goods:GetMinPrice(i)
    if curMinPrice == minPrice then
      self._selectIndex = i
      break
    end
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 162-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_InitOutFitData]
AssemblyArmorPurchaseWindow.InitOutFitData = function(self)
  for i = 1, 3 do
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_ClosePanel]
AssemblyArmorPurchaseWindow.ClosePanel = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 171-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_InitItem]
AssemblyArmorPurchaseWindow.InitItem = function(self)
  if self._item then
    self._wtItemIcon:BindItem(self._item)
    self._wtItemIcon:RefreshComponent()
    self._wtName:SetText(self._item.name)
    local quality = ItemConfigTool.GetItemQuality(self._item.id)
    local qualityColor = ItemConfigTool.GetItemQualityLinearColor(quality)
    self:BpSetQuality(self._item.quality - 1)
    self._wtQualityIcon:SetColorAndOpacity(qualityColor)
    local equipmentFeature = self._item:GetFeature(EFeatureType.Equipment)
    if equipmentFeature then
      local armorLevel = equipmentFeature.ArmorLevel or 0
      local itemSubType = ItemHelperTool.GetSubTypeById(self._item.id)
      local armorFunctionTable
      if itemSubType == EEquipmentType.Helmet then
        armorFunctionTable = ItemConfigTool.GetHelmetArmorFunctionById(self._item.id)
      elseif itemSubType == EEquipmentType.BreastPlate then
        armorFunctionTable = ItemConfigTool.GetBodyArmorFunctionById(self._item.id)
      end
      local strDurability = ""
      if armorFunctionTable then
        strDurability = armorFunctionTable.DurabilityReductionRepairInGameStr or ""
      end
      self._wtBodyArmorLevelText:SetText(string.format(Module.ArmedForce.Config.Loc.LevelString, armorLevel))
      self._wtProtectivePartText:SetText(equipmentFeature.protectionPartText)
      self._wtDurabilityText:SetText(strDurability)
    end
    self:_SetBtnText()
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 208-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_RefreshArmorAuctionGrade]
AssemblyArmorPurchaseWindow.RefreshArmorAuctionGrade = function(self)
  if self._item then
    local durabilityPref = Server.ArmedForceServer:GetArmorPref(self._item_id)
    for index, wtArmorPurchaseItem in ipairs(self._wtArmorPurchaseItemList) do
      local bSelected = self._selectIndex == index
      wtArmorPurchaseItem:InitWidget(self._item, index, bSelected, durabilityPref == index, CreateCallBack(self.RefreshPrefDurability, self))
    end
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 218-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:RefreshPrefDurability]
AssemblyArmorPurchaseWindow.RefreshPrefDurability = function(self, widget, bChecked)
  if self._lastPrefWidget == widget then
    if not bChecked then
      widget:SetIsChecked(true)
    end
    local durabilityPrefTxt = string.format(Module.ArmedForce.Config.Loc.RepeatedDurabilityPref, Module.ArmedForce.Config.Loc.ArmorGrade[widget:GetIndex()])
    Module.CommonTips:ShowSimpleTip(durabilityPrefTxt)
  else
    self._cur_pref = widget:GetIndex()
    if self._lastPrefWidget then
      self._lastPrefWidget:SetIsChecked(false)
    end
    self._lastPrefWidget = widget
    local durabilityPrefTxt = string.format(Module.ArmedForce.Config.Loc.ChangeDurabilityPref, Module.ArmedForce.Config.Loc.ArmorGrade[widget:GetIndex()])
    Module.CommonTips:ShowSimpleTip(durabilityPrefTxt)
    Server.ArmedForceServer:SetArmorPref(self._item_id, widget:GetIndex())
    widget:_OnClicked()
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 239-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_OnClicked]
AssemblyArmorPurchaseWindow.OnClicked = function(self)
  if self._groupID == ESlotGroup.OutFit then
    local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(self._curProcessSlotType)
    local durability = Server.AuctionServer:GetArmorDurability(self._item.id, self._selectIndex)
    local propInfo = {
      id = self._item.id,
      num = self._item.num,
      gid = GetGid(),
      health = durability,
      health_max = durability
    }
    equipPosition.load_props = {propInfo}
    local selectItem = ItemBase:New(self._item.id)
    selectItem:SetRawPropInfo(propInfo)
    HandleEquipLogic.DoPlaceItemLocally(selectItem, self._curProcessSlot)
    OutfitDataLogic.UpdateOutfitEquipPosition(equipPosition, false)
    LogAnalysisTool.DoSendArmedForceRecommendOutfitBuyFlowLog(selectItem.id, self._selectIndex, 1)
    self:_ConfirmCallBack()
  else
    if self._bBuying then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ClickTooSoonPleaseWait)
      return
    end
    local curCheapBuyChannel, curMinPrice, curCurrencyClientType = self._goods:GetMinPrice(self._selectIndex)
    if 0 < curMinPrice then
      local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(curCurrencyClientType)
      if curMinPrice > currencyNum then
        Module.CommonTips:ShowSimpleTip(ServerTipCode.MaintainanceFail)
        return
      else
        local fCheapBuyBatchCallBack = CreateCallBack(self._CheapBuyBatchCallBack, self)
        local cheapBuyItem = {
          id = self._goods:GetItemId(),
          num = 1,
          targetSlotType = self._curProcessSlotType,
          durabilitylvl = self._selectIndex
        }
        self._bBuying = true
        LogAnalysisTool.DoSendArmedForceRecommendOutfitBuyFlowLog(cheapBuyItem.id, self._selectIndex, 2)
        Module.ComparePrice:DoCheapBuyBatch({cheapBuyItem}, CSCheapBuyScene.CheapBuyScene_PresetEquipment, fCheapBuyBatchCallBack)
      end
    end
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 287-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_OnDeClicked]
AssemblyArmorPurchaseWindow.OnDeClicked = function(self)
  Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ShopItemSoldOut)
  return
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 292-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_OnSelectedArmorIndexChanged]
AssemblyArmorPurchaseWindow.OnSelectedArmorIndexChanged = function(self, selectIndex)
  self:_SetArmorPurchaseItemSelectedByIndex(self._selectIndex, false)
  local uiIns = self._wtArmorDurabilityIcons[self._selectIndex]
  self._selectIndex = selectIndex
  if uiIns then
    local keyIcon = getfromweak(uiIns)
    if keyIcon then
      keyIcon:Collapsed()
    end
    uiIns = self._wtArmorDurabilityIcons[self._selectIndex]
    keyIcon = getfromweak(uiIns)
    if keyIcon then
      keyIcon:Visible()
    end
  end
  self:_SetArmorPurchaseItemSelectedByIndex(self._selectIndex, true)
  if self._groupID ~= ESlotGroup.OutFit then
    self:_SetBtnText()
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 316-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_SetArmorPurchaseItemSelectedByIndex]
AssemblyArmorPurchaseWindow.SetArmorPurchaseItemSelectedByIndex = function(self, index, bSelected)
  if index then
    local wtArmorPurchaseItem = self._wtArmorPurchaseItemList[index]
    if wtArmorPurchaseItem then
      wtArmorPurchaseItem:SetSelected(bSelected)
    end
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 325-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_OnCSAuctionGetSaleListBatchRes]
AssemblyArmorPurchaseWindow.OnCSAuctionGetSaleListBatchRes = function(self)
  self:_SetBtnText()
  for index, wtArmorPurchaseItem in ipairs(self._wtArmorPurchaseItemList) do
    wtArmorPurchaseItem:RefreshPrice()
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 332-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_SetBtnText]
AssemblyArmorPurchaseWindow.SetBtnText = function(self)
  if self._selectedSelectionData then
    if self._groupID == ESlotGroup.OutFit then
      self._wtCommonButtonV1S1:SetMainTitle(Module.ArmedForce.Config.Loc.Confirm)
    else
      local curCheapBuyChannel, curMinPrice, curCurrencyClientType = self._goods:GetMinPrice(self._selectIndex)
      local btnTxt = Module.ArmedForce.Config.Loc.FinishConfirm
      if 0 < curMinPrice then
        self._wtCommonButtonV1S1:SetIsEnabledStyle(true)
        local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(curCurrencyClientType)
        local priceStr = CurrencyHelperTool.GetCurrencyNumFormatStr(curMinPrice, CurrencyHelperTool.EKMThousandsType.None)
        local priceIconText = ECurrencyClientType2RichIconTxtV2[ECurrencyClientType.OnlyUnBind]
        if curMinPrice > currencyNum then
          btnTxt = string.format(Module.ArmedForce.Config.Loc.BuyLimitedPriceBtnText, priceIconText, priceStr)
        else
          local param = {currencyIconTxt = priceIconText, buyPriceStr = priceStr}
          btnTxt = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.BuyPriceBtnText, param)
        end
      else
        self._wtCommonButtonV1S1:SetIsEnabledStyle(false)
      end
      self._wtCommonButtonV1S1:SetMainTitle(btnTxt)
    end
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 363-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_CheapBuyBatchCallBack]
AssemblyArmorPurchaseWindow.CheapBuyBatchCallBack = function(self, res)
  self._bBuying = false
  if res and res == true then
    self:_ClosePanel()
    if self._fConfirmCallback then
      self._fConfirmCallback(res)
    end
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 373-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_ConfirmCallBack]
AssemblyArmorPurchaseWindow.ConfirmCallBack = function(self)
  self:_ClosePanel()
  if self._fConfirmCallback then
    self._fConfirmCallback(true)
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 381-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_EnableNavigation]
AssemblyArmorPurchaseWindow.EnableNavigation = function(self, bEnable)
  if bEnable then
    if not self._wtNavGroup then
      WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtCanvasPanel, self, "Hittest")
      if self._wtNavGroup then
        for i, Widget in ipairs(self._wtArmorPurchaseItemList) do
          self._wtNavGroup:AddNavWidgetToArray(Widget)
        end
        self._wtNavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
        self._wtNavGroup:MarkIsStackControlGroup()
        WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
        self._hbuy = self:AddInputActionBinding("Assembly_Equip_Gamepad", EInputEvent.IE_Pressed, self._ShortcutEventOnBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
        self._wtCommonButtonV1S1:SetDisplayInputAction("Assembly_Equip_Gamepad", true, nil, true)
      end
    end
    for index = 1, 3 do
      local container = self._wtArmorPurchaseItemList[index]:Wnd("WBP_DFCommonCheckBoxWithText", UIWidgetBase):Wnd("KeyIconSlot", UIWidgetBase)
      local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBox, container)
      self._wtArmorDurabilityIcons[index] = uiIns
      if uiIns then
        local keyIcon = getfromweak(uiIns)
        if keyIcon then
          if index == self._selectIndex then
            keyIcon:Visible()
          else
            keyIcon:Collapsed()
          end
          keyIcon:SetOnlyDisplayOnGamepad(true)
          keyIcon:InitByDisplayInputActionName("Common_ButtonLeft", true, 0.0, false)
        end
      end
    end
    local actionName = "Common_ButtonLeft"
    self._handle1 = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._OnDurabilityPrefClicked, self, EDisplayInputActionPriority.UI_Pop)
  else
    if self._hbuy then
      self:RemoveInputActionBinding(self._hbuy)
      self._hbuy = nil
    end
    WidgetUtil.RemoveNavigationGroup(self)
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self._wtNavGroup = nil
    for index = 1, 3 do
      local container = self._wtArmorPurchaseItemList[index]:Wnd("WBP_DFCommonCheckBoxWithText", UIWidgetBase):Wnd("KeyIconSlot", UIWidgetBase)
      Facade.UIManager:ClearSubUIByParent(self, container)
    end
    self._wtArmorDurabilityIcons = {}
    if self._handle1 then
      self:RemoveInputActionBinding(self._handle1)
      self._handle1 = nil
    end
  end
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 445-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_OnDurabilityPrefClicked]
AssemblyArmorPurchaseWindow.OnDurabilityPrefClicked = function(self)
  local selectWidget = self._wtArmorPurchaseItemList[self._selectIndex]
  selectWidget:SetIsChecked(true)
  self:RefreshPrefDurability(selectWidget, true)
end

-- Original source @AssemblyArmorPurchaseWindow.lua, lines 451-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyArmorPurchaseWindow][string:_ShortcutEventOnBtnClicked]
AssemblyArmorPurchaseWindow.ShortcutEventOnBtnClicked = function(self)
  if self._wtCommonButtonV1S1 and self._wtCommonButtonV1S1.ButtonClick then
    self._wtCommonButtonV1S1:ButtonClick()
  end
end

return AssemblyArmorPurchaseWindow
