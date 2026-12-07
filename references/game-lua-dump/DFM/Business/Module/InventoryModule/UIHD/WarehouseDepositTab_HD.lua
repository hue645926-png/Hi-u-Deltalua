-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD
-- Debug sources: @WarehouseDepositTab_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseDepositTab_HD = {}

-- Original source @WarehouseDepositTab_HD.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:InitDepositTab].<upvalue:log>
WarehouseDepositTab_HD.InitDepositTab = function(...)
  loginfo("[WarehouseDepositTab_HD]", ...)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 53-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:Ctor]
WarehouseDepositTab_HD.Ctor = function(self)
  self._tabIndex = 0
  self._tabStatus = WarehouseDepositTab_HD.ETabStatus.None
  self._bindDepositSlot = nil
  self._bSelected = false
  self._bMultiSelected = false
  self.onDropState = false
  self._wtBgImg = self:Wnd("wtBgImg", IVQualityComponent)
  self._wtIconImg = self:Wnd("wtIconImg", UIImage)
  self._wtBottomLine = self:Wnd("wtBottomLine", UIImage)
  self._wtSelectCheckBoxPanel = self:Wnd("wtSelectCheckBox", UIWidgetBase)
  self._wtSelectCheckBox = self._wtSelectCheckBoxPanel:Wnd("wtMainCheckBox", UICheckBox)
  self._wtSelectCheckBoxPanel:Collapsed()
  self._wtSelectCheckBox:SetIsChecked(false)
  self._wtHighlight = self:Wnd("wtHighlight", CommonItemHighlight)
  self._wtCapacityChangeRoot = self:Wnd("wtCapacityChangeRoot", UIWidgetBase)
  self._wtCapacityChangeIcon = self:Wnd("wtCapacityChangeIcon", UIImage)
  self._wtCapacityChangeNum = self:Wnd("wtCapacityChangeNum", UITextBlock)
  self._wtRemoveBtn = self:Wnd("wtRemoveBtn", IVDecBtnComponent)
  local dragAreaCls = Module.CommonWidget:GetDragAreaClass()
  self._wtDragArea = self:Wnd("wtDragArea", dragAreaCls)
  self._wtExtName = self:Wnd("wtExtName", UITextBlock)
  self._qualityPanel = self:Wnd("DFCanvasPanel_Quality", UIWidgetBase)
  self._qualityPanel:Collapsed()
  self._wtGreyMask = self:Wnd("WBP_SlotCompGreyMask", UIWidgetBase)
  self._wtExpansionBtn = self:Wnd("Expansion_Btn", DFCommonButtonOnly)
  self._wtExpansionBtn:Visible()
  self._wtExpansionBtn:Event("OnClicked", self.OnClicked, self)
  self._wtExtGridTxt = self:Wnd("wtExtGrid", UITextBlock)
  self._isOperateExtensionBox = false
  self._wtExtReplaceHighlight = self:Wnd("wtHighlight_Replacement", UIWidgetBase)
  self._bInExtManagementMode = false
  self._quality = nil
  self.tipsList = {}
  self._bReplaceMode = false
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._ShowExpansionTips, self._HideExpansionTips)
  self:SetCppValue("bIsFocusable", true)
  self._wtExpansionBtn:SetCppValue("IsFocusable", false)
  self._bInGamepadMoveOrderList = false
end

-- Original source @WarehouseDepositTab_HD.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnOpen]
WarehouseDepositTab_HD.OnOpen = function(self)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 121-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnShow]
WarehouseDepositTab_HD.OnShow = function(self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemSimulateDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDrop, self._OnGlobalItemDrop, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemSimulateDragStop, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostSortMultiPos, self._OnPostSortMultiPos, self)
  self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
  self:Event("OnFocusReceivedEvent", self._OnFocusReceived, self)
  self:Event("OnFocusLostEvent", self._OnFocusLost, self)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 139-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnHide]
WarehouseDepositTab_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self._wtHighlight:Collapsed()
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  if self.reddotIns then
    self.reddotIns:SetReddotVisible(false)
  end
  self:RemoveEvent("OnFocusReceivedEvent")
  self:RemoveEvent("OnFocusLostEvent")
  self:_RemoveOrderListShortCut()
  self:_EnableDepositTabGamepadShortCut(false)
  self:_CancelOrderList()
  self:_HideExpansionTips()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 164-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_TriggerSingleClickMove]
WarehouseDepositTab_HD.TriggerSingleClickMove = function(self)
  local item = ItemOperaTool.GetCurrentSingleClickMoveItem()
  if not item then
    return false
  end
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local bExtendItem = equipmentFeature and equipmentFeature:IsExtendItem()
  local bDrop = false
  if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse then
    if self:OnDrop(nil, nil, {
      DefaultDragVisual = {item = item}
    }, false) then
      bDrop = true
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse then
    if not bExtendItem and self:OnDrop(nil, nil, {
      DefaultDragVisual = {item = item}
    }, false) then
      bDrop = true
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Available and bExtendItem and self:OnDrop(nil, nil, {
    DefaultDragVisual = {item = item}
  }, false) then
    bDrop = true
  end
  self:ChangeDropState()
  Module.Looting:DoSelectItem(nil, false, false)
  LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_SingleClick)
  return bDrop
end

-- Original source @WarehouseDepositTab_HD.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnImmediateClicked]
WarehouseDepositTab_HD.OnImmediateClicked = function(self)
  return not self:_TriggerSingleClickMove()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 195-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnClicked]
WarehouseDepositTab_HD.OnClicked = function(self)
  if self._mainBtnCallback then
    self._mainBtnCallback(self._tabIndex)
    self:_ClearRedPoint()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 204-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnLongPressed]
WarehouseDepositTab_HD.OnLongPressed = function(self)
  if self._longPressCallback then
    self._longPressCallback(self._tabIndex)
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    self:_OnFocusReceived()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 214-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnAnimFinished]
WarehouseDepositTab_HD.OnAnimFinished = function(self, anim)
  if anim == self.Anima_Increase_In then
    self:PlayWidgetAnim(self.Anima_Increase_Out)
  end
  if anim == self.Anima_Decrease_In then
    self:PlayWidgetAnim(self.Anima_Decrease_Out)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 230-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:InitDepositTab]
WarehouseDepositTab_HD.InitDepositTab__L230_386 = function(self, index)
  local depositId = Server.InventoryServer:GetDepositIdByIndex(index)
  local extItemName, capacity, timeState
  self:FlushExpansionTips()
  self._tabIndex = index
  self._tabStatus = self:_GetTabStatusByIndex(index)
  self._bindDepositSlot = Server.InventoryServer:GetSlot(depositId)
  self:SetInExtManagerMode(self._bInExtManagementMode and true or false)
  self._wtCapacityChangeRoot:Collapsed()
  self._isGTIExtItem = false
  local bHandleLongPress = false
  if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse or self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse or self._tabStatus == WarehouseDepositTab_HD.ETabStatus.VipDeposit then
    local extSelectedIconPath, qualityColor
    if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse then
      extSelectedIconPath = ItemConfig.WarehouseIconPath_Selected
      local warehouseDevice = Module.BlackSite:GetDeviceData(1010)
      local warehouseLvl = warehouseDevice and warehouseDevice:GetLevel() or 0
      qualityColor = ItemConfig.MapWarehouseLvl2LinearColor[warehouseLvl]
      extItemName = Module.Inventory.Config.Loc.WarehouseDepositoryTitle
      self._qualityPanel:Collapsed()
      self:SetCppValue("Type", 0)
    elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.VipDeposit then
      self:Collapsed()
    else
      local refExtItem = Server.InventoryServer:GetExtItemByIndex(index)
      if refExtItem then
        local extItemCfg = ItemConfigTool.GetExtentionBoxDescRowById(refExtItem.id)
        if extItemCfg then
          extSelectedIconPath = FLuaHelper.SoftObjectPtrToString(extItemCfg.BoxTabIcon)
        end
        self._quality = refExtItem.quality
        extItemName = refExtItem.name
        self._qualityPanel:SelfHitTestInvisible()
        self:SetCppValue("Type", 0)
        if refExtItem.InSlot and refExtItem.InSlot.SlotType == ESlotType.ExtensionVIP then
          self:SetDepositTabState(refExtItem)
        end
        local GTIExtIDPrefix = DFMGlobalConst.GetGlobalConst("GTICaseIconGivenList")
        local prefixArray = string.split(GTIExtIDPrefix, ",")
        for _, prefix in pairs(prefixArray) do
          if refExtItem and tostring(refExtItem.id) == prefix then
            self._isGTIExtItem = true
            break
          end
        end
        local extInfoList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.ExtIDByShop, 1)
        if extInfoList then
          for _, extID in pairs(extInfoList) do
            if tonumber(extID) == refExtItem.id then
              if not self._reddotIns then
                self._reddotIns = Module.ReddotTrie:CreateReddotIns(self, nil, nil, nil, FVector2D(0, 0))
              end
              self._reddotIns:SetReddotVisible(true, EReddotType.Normal)
            end
          end
        end
      end
      bHandleLongPress = true
    end
    if extSelectedIconPath then
      self._wtIconImg:AsyncSetImagePath(extSelectedIconPath)
    end
    if self._quality and self._quality >= 2 and not self._isGTIExtItem then
      self:SetCppValue("NumType", self._quality - 2)
      self:BPSetType(1)
    elseif self._isGTIExtItem then
      self:SetCppValue("NumType", 6)
      self:BPSetType(1)
    else
      self._qualityPanel:Collapsed()
    end
    if self._bindDepositSlot and self._bindDepositSlot:IsExtContainerSlot() then
      local usedCapacity = self._bindDepositSlot:GetUsedCapacity()
      local maxCapacity = self._bindDepositSlot:GetTotalCapacity()
      if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.VipDeposit then
        if usedCapacity == 0 then
          capacity = InventoryConfig.Loc.ItemNoActivationTips
        else
          capacity = StringUtil.Key2StrFormat(Module.Inventory.Config.Loc.NumFormat, {curNum = usedCapacity, maxNum = maxCapacity})
          timeState = InventoryConfig.Loc.ItemExpiredTips
        end
      else
        capacity = StringUtil.Key2StrFormat(Module.Inventory.Config.Loc.NumFormat, {curNum = usedCapacity, maxNum = maxCapacity})
        self._wtExtGridTxt:SetText(capacity)
      end
    else
      log("Current expansion box slot data not found")
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Available then
    self:SetCppValue("Type", 1)
    if index == Server.InventoryServer:GetCurDepositSlotNum() + 1 then
      self:SetBright(true)
      if not self:GetIsLonger() then
        self:SetCppValue("bIsFocusable", true)
      end
    else
      self:SetBright(false)
      self:SetCppValue("bIsFocusable", false)
    end
    extItemName = Module.Inventory.Config.Loc.AddExtBtnText
  else
    self:SetCppValue("Type", 2)
    extItemName = Module.Inventory.Config.Loc.UnLockExtBtnText
  end
  self:SetCppValue("bHandleLongPress", bHandleLongPress)
  if bHandleLongPress then
    self:SetCppValue("LongPressInterval", WarehouseDepositTab_HD.LONG_PRESS_TRIGGER_TIME)
    self:SetCppValue("LongPressCancelDistance", WarehouseDepositTab_HD.LONG_PRESS_CANCEL_INTERVAL)
  end
  if IsHD() then
    table.insert(self.tipsList, extItemName)
    table.insert(self.tipsList, capacity)
    if timeState then
      table.insert(self.tipsList, timeState)
    end
  end
  self:SetCppValue("Seleted", false)
  self:Set_Style()
  if extItemName then
    self._wtExtName:SetText(extItemName)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 388-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:GetTabIndex]
WarehouseDepositTab_HD.GetTabIndex = function(self)
  return self._tabIndex
end

-- Original source @WarehouseDepositTab_HD.lua, lines 392-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetInMultiMode]
WarehouseDepositTab_HD.SetInMultiMode = function(self, bInMultiMode)
  self:SetSelected(false)
  self:SetMultiSelected(false)
  self:SetReplacementMode(bInMultiMode)
  if bInMultiMode then
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    if curDepositNum >= self._tabIndex then
      self._wtSelectCheckBoxPanel:HitTestInvisible()
    else
      self._wtSelectCheckBoxPanel:Collapsed()
      self:SetRenderOpacity(0.2)
      self:SetReplacementMode(false)
    end
  else
    self._wtSelectCheckBoxPanel:Collapsed()
    self:SetRenderOpacity(1)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 413-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetInExtManagerMode]
WarehouseDepositTab_HD.SetInExtManagerMode = function(self, bInExtManagerMode)
  local function unEquipExt()
    local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
    
    ItemOperaTool.DoUnEquipItem(refExtItem)
  end

  if not self:IsShowInPanel() then
    return
  end
  self._bInExtManagementMode = bInExtManagerMode
  self:SetReplacementMode(bInExtManagerMode)
  self:Visible()
  self._wtRemoveBtn:Collapsed()
  self._wtDragArea:Collapsed()
  self:SetCppValue("bIsFocusable", true)
  self:_RemoveOrderListShortCut()
  self:_EnableDepositTabGamepadShortCut(false)
  if bInExtManagerMode then
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    local bIsExtSlot = self._bindDepositSlot.SlotType == ESlotType.VipDepositContainer
    if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse and not bIsExtSlot then
      self:SetRemoveBtnVisible(self._bSelected and true or false)
      self._wtRemoveBtn:BindDecBtnClickedCallback(CreateCallBack(unEquipExt, self))
      self._wtDragArea:Visible()
    else
      local bMainExt = self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse
      self:SetReplacementMode(bMainExt)
      self:SetVisibility(bMainExt and ESlateVisibility.Visible or ESlateVisibility.HitTestInvisible)
      self:SetCppValue("bIsFocusable", false)
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Available then
    self:SetCppValue("Type", 1)
    if self._tabIndex == Server.InventoryServer:GetCurDepositSlotNum() + 1 then
      self:SetBright(true)
      if not self:GetIsLonger() then
        self:SetCppValue("bIsFocusable", true)
      end
    else
      self:SetBright(false)
      self:SetCppValue("bIsFocusable", false)
    end
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 469-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetRemoveBtnVisible]
WarehouseDepositTab_HD.SetRemoveBtnVisible = function(self, bShow)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    bShow = false
  end
  self._wtRemoveBtn:SetVisibility(bShow and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 476-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetInExtReplaceMode]
WarehouseDepositTab_HD.SetInExtReplaceMode = function(self, bInExtReplaceMode, extItem2Replace)
  if self.GetVisibility and self:GetVisibility() == ESlateVisibility.Collapsed then
    return
  end
  self:SetReplacementMode(bInExtReplaceMode)
  if bInExtReplaceMode then
    if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse then
      self._wtExtReplaceHighlight:SelfHitTestInvisible()
      local hightLightTabType
      local curExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
      if InventoryLogic.CheckExtItemReplacable(extItem2Replace, curExtItem) then
        hightLightTabType = 0
        self._wtExtReplaceHighlight:SelfHitTestInvisible()
      else
        self._wtExtReplaceHighlight:Collapsed()
      end
    else
      local bMainExt = self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse
      self:SetReplacementMode(bMainExt)
      self:SetVisibility(bMainExt and ESlateVisibility.Visible or ESlateVisibility.HitTestInvisible)
    end
  else
    self._wtExtReplaceHighlight:Collapsed()
    self:Visible()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 508-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetInSellMode]
WarehouseDepositTab_HD.SetInSellMode = function(self, bInSellMode)
  if not self:IsShowInPanel() then
    return
  end
  if bInSellMode then
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    if curDepositNum >= self._tabIndex then
      self:SetRenderOpacity(1)
      self:Visible()
    else
      self:SetRenderOpacity(0.2)
      self:HitTestInvisible()
    end
  else
    self:SetRenderOpacity(1)
    self:Visible()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 527-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetSelected]
WarehouseDepositTab_HD.SetSelected = function(self, bSelected)
  self._bSelected = bSelected
  self:SetCppValue("Seleted", bSelected)
  self:Set_Style()
  if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse or ItemOperaTool.CheckRunSolChallengeMode() then
    self._wtRemoveBtn:Collapsed()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 539-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetMultiSelected]
WarehouseDepositTab_HD.SetMultiSelected = function(self, bSelected)
  self._bMultiSelected = bSelected
  self._wtSelectCheckBox:SetIsChecked(bSelected)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 545-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:ShowValidHighlight]
WarehouseDepositTab_HD.ShowValidHighlight = function(self)
  self._wtHighlight:SelfHitTestInvisible()
  self._wtHighlight:PlayDropValidAnim()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 550-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:ShowInvalidHighlight]
WarehouseDepositTab_HD.ShowInvalidHighlight = function(self)
  self._wtHighlight:SelfHitTestInvisible()
  self._wtHighlight:PlayDropInvalidAnim()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 555-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:BindBtnCallback]
WarehouseDepositTab_HD.BindBtnCallback = function(self, callback, caller)
  self._mainBtnCallback = CreateCallBack(callback, caller)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 559-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:BindDragStayCallback]
WarehouseDepositTab_HD.BindDragStayCallback = function(self, callback, caller)
  self._dragStayCallback = CreateCallBack(callback, caller)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:BindLongPressCallback]
WarehouseDepositTab_HD.BindLongPressCallback = function(self, callback, caller)
  self._longPressCallback = CreateCallBack(callback, caller)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 567-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:HighlightTab]
WarehouseDepositTab_HD.HighlightTab = function(self, changeNum, bShowNum)
  bShowNum = setdefault(bShowNum, true)
  self._wtHighlight:Collapsed()
  if not changeNum then
    return
  end
  if 0 < changeNum then
    self._wtCapacityChangeRoot:SelfHitTestInvisible()
    self:_PlayCapacityUpAnim(changeNum, bShowNum)
  elseif changeNum < 0 then
    self._wtCapacityChangeRoot:SelfHitTestInvisible()
    self:_PlayCapacityDownAnim(changeNum)
  else
    self._wtCapacityChangeRoot:Collapsed()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 584-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_PlayCapacityUpAnim]
WarehouseDepositTab_HD.PlayCapacityUpAnim = function(self, changeNum, bShowNum)
  bShowNum = setdefault(bShowNum, true)
  if bShowNum then
    self._wtCapacityChangeNum:SelfHitTestInvisible()
    self._wtCapacityChangeNum:SetText("+" .. changeNum)
  else
    self._wtCapacityChangeNum:Collapsed()
  end
  self:PlayWidgetAnim(self.Anima_Increase_In)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 597-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_PlayCapacityDownAnim]
WarehouseDepositTab_HD.PlayCapacityDownAnim = function(self, changeNum)
  self._wtCapacityChangeNum:Collapsed()
  self:PlayWidgetAnim(self.Anima_Decrease_In)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 603-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetDepositIsOperating]
WarehouseDepositTab_HD.SetDepositIsOperating = function(self, bIsOperating)
  self._isOperateExtensionBox = bIsOperating
end

-- Original source @WarehouseDepositTab_HD.lua, lines 607-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:GetDepositIsOperating]
WarehouseDepositTab_HD.GetDepositIsOperating = function(self)
  return self._isOperateExtensionBox
end

-- Original source @WarehouseDepositTab_HD.lua, lines 618-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_GetTabStatusByIndex]
WarehouseDepositTab_HD.GetTabStatusByIndex = function(self, index)
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  if index <= 0 or index > maxDepositNum then
    return WarehouseDepositTab_HD.ETabStatus.None
  end
  if index == 1 then
    return WarehouseDepositTab_HD.ETabStatus.Warehouse
  elseif index <= curDepositNum then
    return WarehouseDepositTab_HD.ETabStatus.ExtWarehouse
  elseif index <= curDepositNum + availableDepositNum then
    return WarehouseDepositTab_HD.ETabStatus.Available
  elseif index == curDepositNum + availableDepositNum + 1 then
    return WarehouseDepositTab_HD.ETabStatus.VipDeposit
  else
    return WarehouseDepositTab_HD.ETabStatus.Locked
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 640-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_AddBtnTips]
WarehouseDepositTab_HD.AddBtnTips = function(self, text1, text2)
  table.insert(tipsList, {smallTip = text1})
  table.insert(tipsList, {smallTip = text2})
end

-- Original source @WarehouseDepositTab_HD.lua, lines 645-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:ClearDelayTipsTimer]
WarehouseDepositTab_HD.ClearDelayTipsTimer = function(self)
  if self.hoverDelayHandle then
    Timer.CancelDelay(self.hoverDelayHandle)
    self.hoverDelayHandle = nil
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 652-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_ShowExpansionTips]
WarehouseDepositTab_HD.ShowExpansionTips = function(self)
  self:_HideExpansionTips()
  if self._bReplaceMode then
    return
  end
  if WidgetUtil.IsGamepad() == true and self._bInGamepadMoveOrderList == true then
    return
  end
  self.hoverDelayHandle = Timer.DelayCall(0.1, self._InternalShowExpansionTips, self)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 667-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_InternalShowExpansionTips]
WarehouseDepositTab_HD.InternalShowExpansionTips = function(self)
  local contents = {}
  for _, tipText in pairs(self.tipsList) do
    table.insert(contents, {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {textContent = tipText}
    })
  end
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  self.hoverHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtDFTipsAnchor)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 681-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:FlushExpansionTips]
WarehouseDepositTab_HD.FlushExpansionTips = function(self)
  self.tipsList = {}
end

-- Original source @WarehouseDepositTab_HD.lua, lines 685-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_HideExpansionTips]
WarehouseDepositTab_HD.HideExpansionTips = function(self)
  self:ClearDelayTipsTimer()
  self:_InternalHideExpansionTips()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 690-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_InternalHideExpansionTips]
WarehouseDepositTab_HD.InternalHideExpansionTips = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 697-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_ExtIsFull]
WarehouseDepositTab_HD.ExtIsFull = function(self)
  if self._bindDepositSlot and self._bindDepositSlot:IsExtContainerSlot() then
    local usedCapacity = self._bindDepositSlot:GetUsedCapacity()
    local maxCapacity = self._bindDepositSlot:GetTotalCapacity()
    return usedCapacity == maxCapacity
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 705-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_RefreshExtCapacity]
WarehouseDepositTab_HD.RefreshExtCapacity = function(self)
  local capacity
  if self._bindDepositSlot and self._bindDepositSlot:IsExtContainerSlot() then
    local usedCapacity = self._bindDepositSlot:GetUsedCapacity()
    local maxCapacity = self._bindDepositSlot:GetTotalCapacity()
    capacity = StringUtil.Key2StrFormat(Module.Inventory.Config.Loc.NumFormat, {curNum = usedCapacity, maxNum = maxCapacity})
    self._wtExtGridTxt:SetText(capacity)
  else
    log("Current expansion box slot data not found")
  end
  self.tipsList[2] = capacity
end

-- Original source @WarehouseDepositTab_HD.lua, lines 718-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_OnItemMove]
WarehouseDepositTab_HD.OnItemMove = function(self, itemMoveInfo)
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  if oldLoc and oldLoc.ItemSlot and oldLoc.ItemSlot:IsDepositorySlot() or newLoc and newLoc.ItemSlot and newLoc.ItemSlot:IsDepositorySlot() then
    self:_RefreshExtCapacity()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 727-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_OnPostSortMultiPos]
WarehouseDepositTab_HD.OnPostSortMultiPos = function(self)
  self:_RefreshExtCapacity()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 732-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_bInReplaceOrManageMode]
WarehouseDepositTab_HD.bInReplaceOrManageMode = function(self, bInReplaceOrManageMode)
  if bInReplaceOrManageMode then
    self:SetReplacementMode(bInReplaceOrManageMode)
    self._wtDFTipsAnchor:Collapsed()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 746-760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:CheckNeedPermanentHighLight]
WarehouseDepositTab_HD.CheckNeedPermanentHighLight = function(self, dragDropInfo)
  local dragItem = dragDropInfo.item
  local equipmentFeature = dragItem and dragItem:GetFeature(EFeatureType.Equipment)
  local bExtendItem = equipmentFeature and equipmentFeature:IsExtendItem()
  local bTypeFit = ItemOperaTool.VerifyItemForTargetSlot(dragItem, self._bindDepositSlot, false)
  if not bExtendItem and self._bindDepositSlot and dragDropInfo.curDepositId ~= self._bindDepositSlot.SlotType and bTypeFit then
    if ItemOperaTool.CheckIsEquippedNotEmptyContainer(dragItem) then
      return ItemOperaTool.TryPlaceContainerItem(dragItem, self._bindDepositSlot)
    else
      return self._bindDepositSlot:TryFindLocationForItem(dragItem)
    end
  end
  return false
end

-- Original source @WarehouseDepositTab_HD.lua, lines 763-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_OnGlobalItemDragStart]
WarehouseDepositTab_HD.OnGlobalItemDragStart = function(self, dragDropInfo, operation, pointerEvent)
  local item = dragDropInfo.item
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local bExtendItem = equipmentFeature and equipmentFeature:IsExtendItem()
  self._wtHighlight:Collapsed()
  if self:CheckNeedPermanentHighLight(dragDropInfo) then
    self._wtHighlight:SelfHitTestInvisible()
    self._wtHighlight:SetPutInValid()
    return
  end
  if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse then
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse then
    if bExtendItem and not dragDropInfo.bSimulation then
      local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
      if InventoryLogic.CheckExtItemReplacable(item, refExtItem) and not self:_ExtIsFull() then
        self._wtHighlight:SelfHitTestInvisible()
        self._wtHighlight:PlayDropReplaceValidAnim()
      else
      end
    else
    end
  else
    if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Available and bExtendItem and self._tabIndex == Server.InventoryServer:GetCurDepositSlotNum() + 1 then
      self._wtHighlight:SelfHitTestInvisible()
      self._wtHighlight:PlayDropValidAnim()
    else
    end
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 805-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_OnGlobalItemDrop]
WarehouseDepositTab_HD.OnGlobalItemDrop = function(self, dragDropInfo, operation, pointerEvent)
  self._wtHighlight:Collapsed()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 818-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnDragEnter]
WarehouseDepositTab_HD.OnDragEnter = function(self, inGeometry, inDragDropEvent, operation)
  self:_StartDragOverTimer()
  local dragItemView = operation.DefaultDragVisual
  if not dragItemView then
    return
  end
  local item = dragItemView.item
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local bExtendItem = equipmentFeature and equipmentFeature:IsExtendItem()
  self._wtHighlight:SelfHitTestInvisible()
  if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse then
    local warehouseSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
    if ItemOperaTool.TryPlaceItemInSlot(item, warehouseSlot) then
      self._wtHighlight:SetDoubleValid()
    else
      self._wtHighlight:PlayDropInvalidAnim()
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse then
    if bExtendItem then
      local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
      if InventoryLogic.CheckExtItemReplacable(item, refExtItem) then
        self._wtHighlight:SetDoubleValid()
      else
        self._wtHighlight:PlayDropReplaceExtInvalidAnim()
      end
    else
      local depositId = Server.InventoryServer:GetDepositIdByIndex(self._tabIndex)
      local extWarehouseSlot = Server.InventoryServer:GetSlot(depositId)
      if ItemOperaTool.TryPlaceItemInSlot(item, extWarehouseSlot) then
        self._wtHighlight:SetDoubleValid()
      else
        self._wtHighlight:PlayDropInvalidAnim()
      end
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Available then
    if bExtendItem then
      self._wtHighlight:SetDoubleValid()
    else
      self._wtHighlight:PlayDropInvalidAnim()
    end
  else
    self._wtHighlight:PlayDropInvalidAnim()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 877-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnDragLeave]
WarehouseDepositTab_HD.OnDragLeave = function(self, inDragDropEvent, operation)
  local curDragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
  if not curDragDropInfo then
    return
  end
  self:_OnGlobalItemDragStart(curDragDropInfo, operation, inDragDropEvent)
  self:_StopDragOverTimer()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 888-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:OnDrop]
WarehouseDepositTab_HD.OnDrop = function(self, inGeometry, inDragDropEvent, inOperation, bShowTips)
  bShowTips = setdefault(bShowTips, true)
  self:_StopDragOverTimer()
  local dragItemView = inOperation.DefaultDragVisual
  if not dragItemView then
    return false
  end
  local dragItem = dragItemView.item
  local equipmentFeature = dragItem:GetFeature(EFeatureType.Equipment)
  local adapterFeature = dragItem:GetFeature(EFeatureType.Adapter)
  local bExtendItem = equipmentFeature and equipmentFeature:IsExtendItem()
  local bCanMove
  self.onDropState = true

  local function AccessoriesMove(item)
    local targetLoc = self._bindDepositSlot:TryFindLocationForItem(item)
    if targetLoc then
      local fastEquipCheckResult = Module.Inventory:CommonOnDropForFastEquip(inOperation, self._bindDepositSlot, targetLoc.X, targetLoc.Y, 1, true, bShowTips)
      if fastEquipCheckResult ~= Module.Inventory.Config.EFastEquipCheckResult.NoFastEquip then
        return true
      end
    else
    end
    return false
  end

  local function DIYMove(item)
    local targetLoc = self._bindDepositSlot:TryFindLocationForItem(item)
    if targetLoc then
      Module.CollectionRoom:WithdrawShowCabinet(dragItem.cabinetId, dragItem.gridId, targetLoc)
    end
  end

  if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse then
    bCanMove = ItemOperaTool.DoPlaceItem(dragItem, self._bindDepositSlot, bShowTips)
    if not bCanMove and adapterFeature then
      return AccessoriesMove(dragItem)
    end
    if not bCanMove and dragItem:IsCollectionCabinetItem() then
      return DIYMove(dragItem)
    end
    if IsHD() and bCanMove then
      Module.CommonWidget:BeginToFocusItemView(dragItem)
    end
    return bCanMove
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse then
    if bExtendItem then
      local subType1 = ItemHelperTool.GetSubTypeById(dragItem.id)
      local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
      local subType2 = ItemHelperTool.GetSubTypeById(refExtItem.id)
      if InventoryLogic.CheckExtItemReplacable(dragItem, refExtItem) then
        local targetExtSlot = Server.InventoryServer:GetExtSlotByIndex(self._tabIndex)
        return InventoryLogic.StartExtItemReplacementInvalidation(dragItem, targetExtSlot, bShowTips)
      elseif bShowTips then
        if refExtItem and refExtItem.InSlot.SlotType == ESlotType.ExtensionVIP then
          Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.VipExtCantReplaceTips)
        else
          Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.OnlySameTypeExtItemCanReplace)
        end
      end
      return false
    else
      local bTypeFit, matchReason = ItemOperaTool.VerifyItemForTargetSlot(dragItem, self._bindDepositSlot, false)
      local bHasSpace = self._bindDepositSlot:TryFindLocationForItem(dragItem)
      local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
      if bTypeFit and bHasSpace then
        bCanMove = ItemOperaTool.DoPlaceItem(dragItem, self._bindDepositSlot, bShowTips)
        if not bCanMove and adapterFeature then
          return AccessoriesMove(dragItem)
        end
        if not bCanMove and dragItem:IsCollectionCabinetItem() then
          return DIYMove(dragItem)
        end
        if IsHD() and bCanMove then
          Module.CommonWidget:BeginToFocusItemView(dragItem)
        end
        
        local function fOnRequestCallback(res)
          if res.result == 0 then
            local itemName = dragItem.name
            local extName = refExtItem.name
            local tip = string.format(InventoryConfig.Loc.ItemHasBeenPutInExtBoxTip, itemName, extName)
            if bShowTips then
              Module.CommonTips:ShowSimpleTip(tip)
            end
          end
        end
        
        Server.InventoryServer:SyncInventoryChanged(fOnRequestCallback)
        return bCanMove
      else
        local txt
        if not bTypeFit then
          if matchReason == ItemSlot.EItemFitReason.QualityNotFit then
            txt = ItemOperaTool.Loc.ItemQualityNotFit
          else
            txt = string.format(InventoryConfig.Loc.ExtItemDontSupportThisItem, refExtItem.name)
          end
        elseif not bHasSpace then
        end
        if txt and bShowTips then
          Module.CommonTips:ShowSimpleTip(txt)
        end
        if dragItem and dragItem.InSlot and dragItem.InSlot.SlotType >= 2 and dragItem.InSlot.SlotType <= 10 then
          local index = Server.InventoryServer:GetIndexByDepositId(dragItem.InSlot.SlotType)
          if 0 < index then
            InventoryConfig.Events.evtJumpToExtSlot:Invoke(index, dragItem)
          end
        end
      end
      return false
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Available then
    if bExtendItem then
      local newExtId = Server.InventoryServer:GetAvailableExtId()
      local targetExtSlot = Server.InventoryServer:GetSlot(newExtId)
      return ItemOperaTool.DoEquipExtItem(dragItem, targetExtSlot, bShowTips)
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Locked then
  end
  return false
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1052-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_OnDragOverForAWhile]
WarehouseDepositTab_HD.OnDragOverForAWhile = function(self)
  if self._dragStayCallback then
    self._dragStayCallback(self._tabIndex)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1058-1065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_StartDragOverTimer]
WarehouseDepositTab_HD.StartDragOverTimer = function(self)
  self:_StopDragOverTimer()
  if self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Warehouse or self._tabStatus == WarehouseDepositTab_HD.ETabStatus.ExtWarehouse then
    self._timerHandle = Timer.DelayCall(WarehouseDepositTab_HD.DRAG_OVER_DELAY, self._OnDragOverForAWhile, self)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1067-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_StopDragOverTimer]
WarehouseDepositTab_HD.StopDragOverTimer = function(self)
  Timer.CancelDelay(self._timerHandle)
  self._timerHandle = nil
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1072-1074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:ChangeDropState]
WarehouseDepositTab_HD.ChangeDropState = function(self)
  self.onDropState = false
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1076-1078.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:PlayLeftInAnim]
WarehouseDepositTab_HD.PlayLeftInAnim = function(self)
  self:PlayAnimation(self.WBP_WarehouseExpansionButton_left_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1080-1082.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:PlayLeftOutAnim]
WarehouseDepositTab_HD.PlayLeftOutAnim = function(self)
  self:PlayAnimation(self.WBP_WarehouseExpansionButton_left_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1085-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetDepositTabState]
WarehouseDepositTab_HD.SetDepositTabState = function(self, extItem)
  self:Collapsed()
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1117-1123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:IsShowInPanel]
WarehouseDepositTab_HD.IsShowInPanel = function(self)
  if self.Visibility == ESlateVisibility.Collapsed or self.Visibility == ESlateVisibility.Hidden then
    return false
  else
    return true
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1125-1128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetReplacementMode]
WarehouseDepositTab_HD.SetReplacementMode = function(self, bInReplaceMode)
  self._bReplaceMode = bInReplaceMode
  self:SetReplacement(bInReplaceMode)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1134-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_InitOrderListShortCut]
WarehouseDepositTab_HD.InitOrderListShortCut = function(self)
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoNav_NoA, self)
  if not self._shortCut_OrderListUp then
    self._shortCut_OrderListUp = self:AddInputActionBinding("Setting_OrderListUp", EInputEvent.IE_Pressed, self._MoveOrderListUp, self, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._shortCut_OrderListDown then
    self._shortCut_OrderListDown = self:AddInputActionBinding("Setting_OrderListDown", EInputEvent.IE_Pressed, self._MoveOrderListDown, self, EDisplayInputActionPriority.UI_Stack)
  end
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "AcceptMoveDepositeTab_Gamepad",
    func = self._FinishOrderList,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  table.insert(summaryList, {
    actionName = "BackMoveDepositeTab_Gamepad",
    func = self._CancelOrderList,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1152-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_RemoveOrderListShortCut]
WarehouseDepositTab_HD.RemoveOrderListShortCut = function(self)
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  if self._shortCut_OrderListUp then
    self:RemoveInputActionBinding(self._shortCut_OrderListUp)
    self._shortCut_OrderListUp = nil
  end
  if self._shortCut_OrderListDown then
    self:RemoveInputActionBinding(self._shortCut_OrderListDown)
    self._shortCut_OrderListDown = nil
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1166-1185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_BeginOrderList]
WarehouseDepositTab_HD.BeginOrderList = function(self)
  if not WidgetUtil.IsGamepad() then
    return
  end
  if self._bInGamepadMoveOrderList == true then
    return
  end
  self._bInGamepadMoveOrderList = true
  self:_InitOrderListShortCut()
  self:_HideExpansionTips()
  self:SetRemoveBtnVisible(false)
  if self._gamepadMoveBegin then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMoveBegin(cellGeo)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1187-1203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_FinishOrderList]
WarehouseDepositTab_HD.FinishOrderList = function(self)
  if self._bInGamepadMoveOrderList == false then
    return
  end
  self:_RemoveOrderListShortCut()
  if self._gamepadMoveFinish then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMoveFinish(cellGeo)
  end
  self._bInGamepadMoveOrderList = false
  self:_SetInputSummaryOnGamepadHover()
  self:SetRemoveBtnVisible(true)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1205-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_CancelOrderList]
WarehouseDepositTab_HD.CancelOrderList = function(self)
  if self._bInGamepadMoveOrderList == false then
    return
  end
  self:_RemoveOrderListShortCut()
  if self._gamepadMoveCancel then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMoveCancel(cellGeo, self)
  end
  self._bInGamepadMoveOrderList = false
  self:_SetInputSummaryOnGamepadHover()
  self:SetRemoveBtnVisible(true)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1223-1228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_MoveOrderListUp]
WarehouseDepositTab_HD.MoveOrderListUp = function(self)
  if self._gamepadMove and self._bInGamepadMoveOrderList == true then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMove(cellGeo, self, -1)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1230-1235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_MoveOrderListDown]
WarehouseDepositTab_HD.MoveOrderListDown = function(self)
  if self._gamepadMove and self._bInGamepadMoveOrderList == true then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMove(cellGeo, self, 1)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1237-1239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:BindGamepadMoveBeginDelegate]
WarehouseDepositTab_HD.BindGamepadMoveBeginDelegate = function(self, callback, caller)
  self._gamepadMoveBegin = CreateCallBack(callback, caller)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1241-1243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:BindGamepadMoveFinishDelegate]
WarehouseDepositTab_HD.BindGamepadMoveFinishDelegate = function(self, callback, caller)
  self._gamepadMoveFinish = CreateCallBack(callback, caller)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1245-1247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:BindGamepadMoveCancelDelegate]
WarehouseDepositTab_HD.BindGamepadMoveCancelDelegate = function(self, callback, caller)
  self._gamepadMoveCancel = CreateCallBack(callback, caller)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1249-1251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:BindGamepadMoveDelegate]
WarehouseDepositTab_HD.BindGamepadMoveDelegate = function(self, callback, caller)
  self._gamepadMove = CreateCallBack(callback, caller)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1253-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_OnFocusReceived]
WarehouseDepositTab_HD.OnFocusReceived = function(self)
  if self._bInExtManagementMode == true then
    if WidgetUtil.IsGamepad() then
      self:OnClicked()
    end
    self:_EnableDepositTabGamepadShortCut(true)
    self:_SetInputSummaryOnGamepadHover()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1266-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_SetInputSummaryOnGamepadHover]
WarehouseDepositTab_HD.SetInputSummaryOnGamepadHover = function(self)
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "BeginMoveDepositeTab_Gamepad",
    func = nil,
    caller = self,
    bUIOnly = true,
    bHideIcon = false
  })
  if not ItemOperaTool.CheckRunSolChallengeMode() then
    table.insert(summaryList, {
      actionName = "RemoveDepositeTab_Gamepad",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
  end
  InventoryConfig.Events.evtWareHouseDepositTabOnFocusReceived:Invoke(summaryList)
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1275-1280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_OnFocusLost]
WarehouseDepositTab_HD.OnFocusLost = function(self)
  if self._bInExtManagementMode == true then
    self:_EnableDepositTabGamepadShortCut(false)
    InventoryConfig.Events.evtWareHouseDepositTabOnFocusLost:Invoke()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1282-1304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_EnableDepositTabGamepadShortCut]
WarehouseDepositTab_HD.EnableDepositTabGamepadShortCut = function(self, bEnable)
  if bEnable then
    if not self._beginMoveByGamepadHandler then
      self._beginMoveByGamepadHandler = self:AddInputActionBinding("BeginMoveDepositeTab_Gamepad", EInputEvent.IE_Pressed, self._BeginMoveTabByGamepad, self, EDisplayInputActionPriority.UI_Stack)
    end
    if not ItemOperaTool.CheckRunSolChallengeMode() and not self._removeDepositByGamepadHandler then
      self._removeDepositByGamepadHandler = self:AddInputActionBinding("RemoveDepositeTab_Gamepad", EInputEvent.IE_Pressed, self._RemoveDepositByGamepad, self, EDisplayInputActionPriority.UI_Stack)
    end
  else
    if self._beginMoveByGamepadHandler then
      self:RemoveInputActionBinding(self._beginMoveByGamepadHandler)
      self._beginMoveByGamepadHandler = nil
    end
    if self._removeDepositByGamepadHandler then
      self:RemoveInputActionBinding(self._removeDepositByGamepadHandler)
      self._removeDepositByGamepadHandler = nil
    end
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1306-1312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_BeginMoveTabByGamepad]
WarehouseDepositTab_HD.BeginMoveTabByGamepad = function(self)
  if WidgetUtil.IsGamepad() and self._bInExtManagementMode == true and self._bInGamepadMoveOrderList == false then
    self:_BeginOrderList()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1314-1325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_RemoveDepositByGamepad]
WarehouseDepositTab_HD.RemoveDepositByGamepad = function(self)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    return
  end
  if WidgetUtil.IsGamepad() and self._bInExtManagementMode == true and self._bInGamepadMoveOrderList == false then
    local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
    ItemOperaTool.DoUnEquipItem(refExtItem)
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1327-1333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_HandleInputTypeChanged]
WarehouseDepositTab_HD.HandleInputTypeChanged = function(self, CurInputType)
  if CurInputType ~= EGPInputType.Gamepad and self._bInGamepadMoveOrderList == true then
    self:_CancelOrderList()
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1335-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:SetInExtArrangeMode]
WarehouseDepositTab_HD.SetInExtArrangeMode = function(self, bInExtArrageMode)
  if not IsHD() then
    return
  end
  self:SetCppValue("bIsFocusable", true)
  if bInExtArrageMode then
    local bIsEmptySlot = self._bindDepositSlot.SlotType == ESlotType.None
    if bIsEmptySlot then
      self:SetCppValue("bIsFocusable", false)
    end
  elseif self._tabStatus == WarehouseDepositTab_HD.ETabStatus.Available then
    self:SetCppValue("Type", 1)
    if self._tabIndex == Server.InventoryServer:GetCurDepositSlotNum() + 1 then
      self:SetBright(true)
      if not self:GetIsLonger() then
        self:SetCppValue("bIsFocusable", true)
      end
    else
      self:SetBright(false)
      self:SetCppValue("bIsFocusable", false)
    end
  end
end

-- Original source @WarehouseDepositTab_HD.lua, lines 1366-1374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseDepositTab_HD][string:_ClearRedPoint]
WarehouseDepositTab_HD.ClearRedPoint = function(self)
  if self._reddotIns then
    self._reddotIns:SetReddotVisible(false)
    local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
    if refExtItem then
      InventoryLogic.ClearExtExChangeRedPoint(refExtItem.id)
    end
  end
end

return WarehouseDepositTab_HD
