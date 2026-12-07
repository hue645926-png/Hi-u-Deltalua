-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD
-- Debug sources: @WarehouseWithTab_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseWithTab_HD = {}

-- Original source @WarehouseWithTab_HD.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_StartExtManagement].<upvalue:log>
WarehouseWithTab_HD.StartExtManagement = function(...)
  loginfo("[WarehouseWithTab_HD]", ...)
end

-- Original source @WarehouseWithTab_HD.lua, lines 51-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:Ctor]
WarehouseWithTab_HD.Ctor = function(self)
  self._bInExtArrangeMode = false
  self._bInExtManagementMode = false
  self._bIsCanInExtManagementMode = true
  self._bShowSellEntrance = true
  self._bShowExtManageExtrance = true
  self._bInReplaceExtMode = false
  self._curFilterMode = eDepositSortClass.none
  self._mapCurrency2SellPrice = {}
  self._sameItemNum = {}
  self._otherSameItems = {}
  self._topHint = nil
  self._mapSortClassId2Pos = {}
  self._filterTabs = {}
  self._mapSortClassId2Pos = {}
  self._bFilterBtnToggle = false
  self._bExtManageBtnToggle = false
  self._delayScrollToItemHandle = nil
  self._filterAnimHandle = nil
  self._depositNum = {}
  self._curDepositIndex = nil
  self._isNomoreTip = false
  self._cacheDepositTabChildren = nil
  self._extArrangeNavGroup = nil
  self._wtMainCanvas = self:Wnd("wtMainCanvas", UIWidgetBase)
  self._wtWarehouse = self:Wnd("wtWarehouse", Warehouse)
  self._wtMainDepositTab = self:Wnd("WBP_WarehouseExpansionButton_Pc", UIWidgetBase)
  self._wtMainDepositTab:Visible()
  self._wtMainDepositTab:SetCppValue("bIsFocusable", true)
  self._wtFilterPanel = self:Wnd("wtFilterPanel", UIWidgetBase)
  self._wtExtPanel = self:Wnd("wtExtPanel", UIWidgetBase)
  self._wtDepositTabScrollBox = self:Wnd("wtDepositTabScrollBox", UIWidgetBase)
  self._wtExtVerticalBox = self:Wnd("wtExtVerticalBox", self)
  self._wtSubBtnsPanel = self:Wnd("wtSubBtnsPanel", UIWidgetBase)
  self._wtExtArrangeBtn = self:Wnd("wtExtArrangeBtn", WarehouseWithTabBtn)
  self._wtExtArrangeBtn:SetBtnType(InventoryConfig.WarehouseBtnType.ExtArrangeBtn)
  self._wtExtArrangeBtn:BindBtnClickedCallBack(self._OnExtArrangeBtnPress, self)
  self._wtMaskPanel = self:Wnd("wtMaskPanel", UIWidgetBase)
  self._wtExtArrangeBtn:SetCppValue("bIsFocusable", true)
  local wtExtArrangeAtomBtn = self._wtExtArrangeBtn:Wnd("wtButton", UIWidgetBase)
  wtExtArrangeAtomBtn:SetCppValue("IsFocusable", false)
  self._wtSellBtn = self:Wnd("wtSellBtn", WarehouseWithTabBtn)
  self._wtSellBtn:SetBtnType(InventoryConfig.WarehouseBtnType.SellBtn)
  self._wtSellBtn:BindBtnClickedCallBack(self._OnSellBtnClicked, self)
  self._wtSellBtn:SetCppValue("bIsFocusable", true)
  self._wtWishListBtn = self:Wnd("wtWishListBtn", WarehouseWithTabBtn)
  self._wtWishListBtn:SetBtnType(InventoryConfig.WarehouseBtnType.WistBtn)
  self._wtWishListBtn:BindBtnClickedCallBack(self._OnWishListBtnClicked, self)
  self._wtWishListBtn:Collapsed()
  self._wtCollectionHall = self:Wnd("wtCollectionHall", WarehouseWithTabBtn)
  self._wtCollectionHall:SetBtnType(InventoryConfig.WarehouseBtnType.CollectionRoom)
  self._wtCollectionHall:BindBtnClickedCallBack(self._OnCollectionHallBtnClicked, self)
  self._wtCollectionHall:Hidden()
  self._sellSubPanel = nil
  self._slotSellSubSlot = self:Wnd("Slot_Warehouse_SellSub", UIWidgetBase)
  self._slotSellSubSlot:Collapsed()
  self._wtExtManageBtn = self:Wnd("wtExtManageBtn", WarehouseWithTabBtn)
  self._wtExtManageBtn:SetBtnType(InventoryConfig.WarehouseBtnType.ExtManagerBtn)
  self._wtExtManageBtn:BindBtnClickedCallBack(self._OnExtManageBtnClick, self)
  self._extArrangePanel = nil
  self._slotExtArrange = self:Wnd("Slot_Warehouse_ExtArrange", UIWidgetBase)
  self._slotExtArrange:Collapsed()
  self._wtMaskImgPanel = self:Wnd("wtMaskImg", UIWidgetBase)
  self._wtMaskImg = self:Wnd("wtMaskImg1", UIImage)
  self._wtMaskImg:Event("OnMouseButtonDownEvent", self._OnMaskImgClicked, self)
  self._sellHandle = nil
end

-- Original source @WarehouseWithTab_HD.lua, lines 194-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnClose]
WarehouseWithTab_HD.OnClose = function(self)
  Timer.CancelDelay(self._filterAnimHandle)
  self._filterAnimHandle = nil
  Timer.CancelDelay(self._delayScrollToItemHandle)
  self._delayScrollToItemHandle = nil
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._OnGlobalTouchUp, self)
end

-- Original source @WarehouseWithTab_HD.lua, lines 202-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnShowBegin]
WarehouseWithTab_HD.OnShowBegin = function(self)
  self:_InitDepositTabList()
  self:_RefreshSellBtnReddot()
end

-- Original source @WarehouseWithTab_HD.lua, lines 208-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnShow]
WarehouseWithTab_HD.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMoveBatch, self._OnItemMoveBatch, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostSortMultiPos, self._OnPostSortMultiPos, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtNotifyExtOrderChanged, self._OnNotifyExtOrderChanged, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtPostItemMultiSelected, self._OnPostItemMultiSelected, self)
  self:AddLuaEvent(InventoryConfig.Events.evtExtManageDragSortStart, self._OnExtManageDragSortStart, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtInventoryFetchFinished, self._OnCancelSellBtnClick, self)
  self:AddLuaEvent(InventoryConfig.Events.evtJumpToExtSlot, self._SelectDepositTab, self)
  self:AddLuaEvent(InventoryConfig.Events.evtSaveExpansionNum, self._SaveExpansionNum, self)
  self:AddLuaEvent(InventoryConfig.Events.evtCompareExpansionNum, self._CompareExpansionNum, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtArrangeFaild, self._WarehouseArrangeFaild, self)
  self:AddLuaEvent(InventoryConfig.Events.evtPopWindowStageChange, self.OnPopWindowStageChange, self)
  self:AddLuaEvent(InventoryConfig.Events.evtSaleCompleted, self._CancelSell, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterReplaceExtPanel, self._SetExtReplaceMode, self)
  self:AddLuaEvent(Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Warehouse, self._BlackSiteUpgradeSuccess, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtExtensionBoxRes, self._OnExtensionBoxRes, self)
  self:AddLuaEvent(InventoryConfig.Events.evtWareHouseDepositTabOnFocusReceived, self._OnDepositTabMouseEnter, self)
  self:AddLuaEvent(InventoryConfig.Events.evtWareHouseDepositTabOnFocusLost, self._OnDepositTabMouseLeave, self)
  self:AddLuaEvent(InventoryConfig.Events.evtBottomBarSettingArrMode, self._OnEvtBottomBarSettingArrMode, self)
  if Server.InventoryServer:GetSortEveryEnter() then
    self:AutoArrangeWarehouse()
  end
  if DFHD_LUA == 1 then
  else
    self:AddLuaEvent(InventoryConfig.Events.evtAutoScrollVisible, self._AutoScrollVisible, self)
  end
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._OnGlobalTouchUp, self)
  self.bEnableFocusTabWidget = true
  self:_EnableInputTypeChangedHandle(true)
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.DragItemPreview)
end

-- Original source @WarehouseWithTab_HD.lua, lines 254-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnHide]
WarehouseWithTab_HD.OnHide = function(self)
  self:_EnableInputTypeChangedHandle(false)
  self:_CancelSell()
  self:_CancelExtArrange()
  self:_EndExtManagement()
  self:_HideTopHint()
  self:_EndExtReplace()
  if self._reorderableListComponent then
    self._reorderableListComponent:Reset()
  end
  self:_ReleaseClickHandle()
  self:RemoveAllLuaEvent()
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._OnGlobalTouchUp, self)
  self.bEnableFocusTabWidget = false
end

-- Original source @WarehouseWithTab_HD.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnGlobalDragStart]
WarehouseWithTab_HD.OnGlobalDragStart = function(self)
  self._wtSubBtnsPanel:Collapsed()
end

-- Original source @WarehouseWithTab_HD.lua, lines 279-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnGlobalDragStop]
WarehouseWithTab_HD.OnGlobalDragStop = function(self)
  if not self._bInExtManagementMode and Module.CommonWidget:GetItemOperMode() ~= EItemOperaMode.SellMode then
    self._wtSubBtnsPanel:SelfHitTestInvisible()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 285-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_AutoScrollVisible]
WarehouseWithTab_HD.AutoScrollVisible = function(self, bDirection, bVisible)
  if not bDirection then
    if bVisible then
      self._wtSubBtnsPanel:SelfHitTestInvisible()
    else
      self._wtSubBtnsPanel:Collapsed()
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 295-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnGlobalTouchUp]
WarehouseWithTab_HD.OnGlobalTouchUp = function(self)
  if self._bShouldFoldFilterTab then
    self._bShouldFoldFilterTab = false
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 309-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:PlayInAnim]
WarehouseWithTab_HD.PlayInAnim = function(self)
end

-- Original source @WarehouseWithTab_HD.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:GetCurrentShowDepositId]
WarehouseWithTab_HD.GetCurrentShowDepositId = function(self)
  return self._wtWarehouse:GetCurrentShowDepositId()
end

-- Original source @WarehouseWithTab_HD.lua, lines 318-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:GetWarehouseWidget]
WarehouseWithTab_HD.GetWarehouseWidget = function(self)
  return self._wtWarehouse
end

-- Original source @WarehouseWithTab_HD.lua, lines 322-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:ShowFilterBtn]
WarehouseWithTab_HD.ShowFilterBtn = function(self, bShow)
  if bShow then
    self._wtFilterBtn:Visible()
  else
    self._wtFilterBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 329-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:ShowSellExtrance]
WarehouseWithTab_HD.ShowSellExtrance = function(self, bShow)
  self._bShowSellEntrance = bShow
  self:_UpdateSellBtnVisibility(bShow)
end

-- Original source @WarehouseWithTab_HD.lua, lines 335-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:ShowExtManageExtrance]
WarehouseWithTab_HD.ShowExtManageExtrance = function(self, bShow)
  self._bShowExtManageExtrance = bShow
  if bShow then
    self._wtExtManageBtn:Visible()
  else
    self._wtExtManageBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 345-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:ShowExtArrangeBtn]
WarehouseWithTab_HD.ShowExtArrangeBtn = function(self, bShow)
  if bShow and self._wtWarehouse:IsInGridMode() then
    self._wtExtArrangeBtn:Visible()
  else
    self._wtExtArrangeBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 353-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:ShowCollectionInBtn]
WarehouseWithTab_HD.ShowCollectionInBtn = function(self, bShow)
  if bShow then
    self._wtCollectionInBtn:Visible()
  else
    self._wtCollectionInBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 361-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:ShowWishListBtn]
WarehouseWithTab_HD.ShowWishListBtn = function(self, bShow)
  if bShow then
    self._wtWishListBtn:Visible()
  else
    self._wtWishListBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 369-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_UpdateSellBtnVisibility]
WarehouseWithTab_HD.UpdateSellBtnVisibility = function(self, bShow)
  if bShow and self._bShowSellEntrance and self._wtWarehouse:IsInGridMode() then
    self._wtSellBtn:Visible()
  else
    self._wtSellBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 377-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:SetShowCurNumDeposit]
WarehouseWithTab_HD.SetShowCurNumDeposit = function(self, bShowCurNum)
  self._bShowCurNumDeposit = bShowCurNum
  self:_InitDepositTabList()
end

-- Original source @WarehouseWithTab_HD.lua, lines 382-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:BackToWarehouse]
WarehouseWithTab_HD.BackToWarehouse = function(self)
  local extSubPanelParam = Module.Inventory.Field:GetIsInExtSubPanel()
  if extSubPanelParam.bInExtSubPanel then
    self:_StartExtManagement()
    Facade.UIManager:AsyncShowUI(UIName2ID.NewExtSelectionWindow, nil, nil, extSubPanelParam.index)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.NewExtSelectionWindow, nil, nil, extSubPanelParam.index)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 394-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:SetCollectionBtnPanel]
WarehouseWithTab_HD.SetCollectionBtnPanel = function(self, bInCollectionRoom)
  if bInCollectionRoom then
    self._wtCollectionHall:Hidden()
    self._wtExtManageBtn:Collapsed()
    self._wtSellBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 408-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ResetDepositTabScrollBox]
WarehouseWithTab_HD.ResetDepositTabScrollBox = function(self)
  if not self._cacheDepositTabChildren then
    self._cacheDepositTabChildren = {}
    local childWidgets = self._wtExtVerticalBox:GetAllChildren()
    if childWidgets and #childWidgets ~= 0 then
      for i, childWidget in pairs(childWidgets) do
        self._cacheDepositTabChildren[i + 1] = childWidget
      end
    end
  end
  for i, childWidget in pairs(self._cacheDepositTabChildren) do
    childWidget:Collapsed(nil, true)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 430-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_GetOrCreateDepositTabItem]
WarehouseWithTab_HD.GetOrCreateDepositTabItem = function(self, idx)
  if idx <= #self._cacheDepositTabChildren then
    local childWidget = self._cacheDepositTabChildren[idx]
    childWidget:Visible()
    return childWidget
  end
  local childWidget = Module.Inventory:ObtainWarehouseDepositTabFromPool()
  if childWidget then
    self._wtExtVerticalBox:AddChild(childWidget)
    self._cacheDepositTabChildren[idx] = childWidget
  end
  return childWidget
end

-- Original source @WarehouseWithTab_HD.lua, lines 450-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_InitDepositTabList]
WarehouseWithTab_HD.InitDepositTabList = function(self, targetSelectTabIndex)
  targetSelectTabIndex = setdefault(targetSelectTabIndex, 1)
  self._curDepositIndex = targetSelectTabIndex
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  local lockSlotNum = Server.InventoryServer:GetLockSlotNum()
  local bHaveVipExt = Server.InventoryServer:IsHaveVipExt()
  self._allDepositTabs = {}
  self:_ResetDepositTabScrollBox()
  local targetShowTabNum = curDepositNum
  if self._bShowExtManageExtrance then
    local defaultTagetNum = curDepositNum + availableDepositNum + 1
    targetShowTabNum = defaultTagetNum + 1
  end
  targetShowTabNum = math.min(targetShowTabNum, maxDepositNum)
  if self._bShowCurNumDeposit or ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    targetShowTabNum = curDepositNum
  end
  for i = 1, targetShowTabNum do
    local newTab
    if i == 1 then
      newTab = self._wtMainDepositTab
    else
      newTab = self:_GetOrCreateDepositTabItem(i - 1)
    end
    if newTab then
      newTab:InitDepositTab(i)
      newTab:BindBtnCallback(self._OnDepositTabClicked, self)
      newTab:BindDragStayCallback(self._OnDragStayCallback, self)
      newTab:BindLongPressCallback(self._OnTabLongPressedCallback, self)
      self._allDepositTabs[i] = newTab
    end
  end
  Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyWarehouseExpansion)
  if self._allDepositTabs[curDepositNum + 1] then
    Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyWarehouseExpansion, self._allDepositTabs[curDepositNum + 1])
  end
  if not self._bInExtArrangeMode then
    self._curDepositTabIndex = 0
    self._curMultiTabIndexs = {}
    self.bEnableFocusTabWidget = false
    self:_SelectDepositTab(targetSelectTabIndex)
  else
    for i, warehouseTab in ipairs(self._allDepositTabs) do
      warehouseTab:SetInMultiMode(true)
      if self._curMultiTabIndexs[i] then
        self:_SetMultiSelected(i, true)
      end
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 523-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnDepositTabClicked]
WarehouseWithTab_HD.OnDepositTabClicked = function(self, index)
  if self._bInExtArrangeMode then
    self:_OnDepositTabClicked_ExtArrangeMode(index)
  elseif self._bInReplaceExtMode then
    self:_OnDepositTabClicked_ReplaceExtMode(index)
  else
    self:_OnDepositTabClicked_Normal(index)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 533-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnDepositTabClicked_Normal]
WarehouseWithTab_HD.OnDepositTabClicked_Normal = function(self, index)
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHTab)
  if index <= 0 or index > maxDepositNum then
    return
  end
  if index <= curDepositNum then
    self:_SelectDepositTab(index)
    self._curDepositIndex = index
  elseif index <= curDepositNum + availableDepositNum then
    if not Module.CommonWidget:IsInMultiSelectedMode() then
      Facade.UIManager:AsyncShowUI(UIName2ID.NewExtSelectionWindow, nil, nil, index)
      LogAnalysisTool.SignButtonClicked(10060004)
    end
  elseif index == curDepositNum + availableDepositNum + 1 then
    self:_SelectDepositTab(index)
    self._curDepositIndex = index
  else
    local title = InventoryConfig.Loc.LevelupWarehouseToUnlockMoreExtSlots
    local confirmBtnText = InventoryConfig.Loc.LevelupWarehouseToUnlockMoreExtSlots_ConfirmBtnText
    
    local function fOnConfirm()
      Module.BlackSite:Jump(1010, true)
    end
    
    Module.CommonTips:ShowConfirmWindow(title, fOnConfirm, nil, nil, confirmBtnText)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 575-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnDepositTabClicked_ExtArrangeMode]
WarehouseWithTab_HD.OnDepositTabClicked_ExtArrangeMode = function(self, index)
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  if index <= 0 or index > maxDepositNum then
    return
  end
  if index <= curDepositNum then
    self:_SetMultiSelected(index)
    self:_PostRefreshTabMultiSelected()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 590-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnDepositTabClicked_ReplaceExtMode]
WarehouseWithTab_HD.OnDepositTabClicked_ReplaceExtMode = function(self, index)
  if index == 1 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.MainExtCantReplace)
    return
  end
  local extSlot = Server.InventoryServer:GetExtSlotByIndex(index)
  if InventoryLogic.StartExtItemReplacementInvalidation(self._extItem2Replace, extSlot, true) then
    InventoryConfig.Events.evtEnterReplaceExtPanel:Invoke(false)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 602-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_SelectDepositTab]
WarehouseWithTab_HD.SelectDepositTab = function(self, index, item)
  if self._curDepositTabIndex == index then
    return
  end
  if self._allDepositTabs[index].onDropState then
    self._allDepositTabs[index]:ChangeDropState()
    return
  end
  self._curDepositTabIndex = index
  for i = 1, #self._allDepositTabs do
    self._allDepositTabs[i]:SetSelected(i == index)
  end
  local depositId = Server.InventoryServer:GetDepositIdByIndex(index)
  if depositId ~= ESlotType.None then
    self._wtWarehouse:ShowInGridMode(depositId, item)
  else
    self._wtWarehouse:ShowInGridMode(ESlotType.VipDepositContainer, item)
  end
  if self.bEnableFocusTabWidget then
    self.bEnableFocusTabWidget = true
    local targetFocusTabWidget = self._allDepositTabs[index]
    local targetSlot = Server.InventoryServer:GetSlot(depositId)
    if targetSlot and not InventoryNavManager.FocusFirstItemBySlot(targetSlot) then
      InventoryNavManager.FocusWithTimer(targetFocusTabWidget)
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 639-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_SetMultiSelected]
WarehouseWithTab_HD.SetMultiSelected = function(self, index, bForceMultiSelected)
  local tab = self._allDepositTabs[index]
  if bForceMultiSelected == nil then
    local bCurMuitlSelected = self._curMultiTabIndexs[index]
    self._curMultiTabIndexs[index] = not bCurMuitlSelected
    tab:SetMultiSelected(not bCurMuitlSelected)
  else
    self._curMultiTabIndexs[index] = bForceMultiSelected
    tab:SetMultiSelected(bForceMultiSelected)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 653-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_SetExtSlotInteraction]
WarehouseWithTab_HD.SetExtSlotInteraction = function(self, bShield)
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    if warehouseTab:IsShowInPanel() then
      if bShield and i > curDepositNum then
        warehouseTab:HitTestInvisible()
      else
        warehouseTab:Visible()
      end
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 667-680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_PostRefreshTabMultiSelected]
WarehouseWithTab_HD.PostRefreshTabMultiSelected = function(self)
  local curSelectNum = 0
  for k, v in pairs(self._curMultiTabIndexs) do
    if v == true then
      curSelectNum = curSelectNum + 1
    end
  end
  if self._extArrangePanel then
    self._extArrangePanel:IsSelectedExpansionBox(curSelectNum)
    self._extArrangePanel:SetCheckBoxState(curSelectNum == Server.InventoryServer:GetCurDepositSlotNum())
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 683-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnDragStayCallback]
WarehouseWithTab_HD.OnDragStayCallback = function(self, index)
  local curDragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
  local item = curDragDropInfo and curDragDropInfo.item
  local depositId = Server.InventoryServer:GetDepositIdByIndex(index)
  local refDepositSlot = Server.InventoryServer:GetSlot(depositId)
  if not item or not refDepositSlot then
    return
  end
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local bExtendItem = equipmentFeature and equipmentFeature:IsExtendItem()
  if bExtendItem and depositId ~= ESlotType.MainContainer then
    return
  end
  local bTypeFit = ItemOperaTool.VerifyItemForTargetSlot(item, refDepositSlot, false)
  local bHasSpace = refDepositSlot:TryFindLocationForItem(item)
  if bTypeFit then
    self:_SelectDepositTab(index)
  end
  if bTypeFit and bHasSpace then
  else
    local extItem = Server.InventoryServer:GetExtItemByIndex(index)
    if not extItem then
      return
    end
    local txt
    if not bTypeFit then
      txt = string.format(InventoryConfig.Loc.ExtItemDontSupportThisItem, extItem.name)
    elseif not bHasSpace then
      txt = string.format(InventoryConfig.Loc.ExtItemSpaceNotEnough, extItem.name)
    end
    if txt then
      Module.CommonTips:ShowSimpleTip(txt)
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 730-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnTabLongPressedCallback]
WarehouseWithTab_HD.OnTabLongPressedCallback = function(self, index)
  if self._bIsCanInExtManagementMode and not ItemOperaTool.bInSettlement and not Module.CommonWidget:IsAuctionMode() and not ItemOperaTool.CheckIsDIYCabinetPanel() and not ItemOperaTool.CheckIsWeaponRackPanel() then
    self:_SelectDepositTab(index)
    self._curDepositIndex = index
    self:_StartExtManagement(index)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 742-754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnFilterTabClicked]
WarehouseWithTab_HD.OnFilterTabClicked = function(self, mainIndex, subIndex, component)
  log("OnFilterTabClicked", mainIndex, subIndex, component)
  local selectedTab = component:GetMainTab(mainIndex)
  local sortClassId = selectedTab:GetSortClassId()
  self._curFilterMode = sortClassId
  self._wtWarehouse:ShowInListMode(sortClassId)
  if self._filterTabCallback and self._filterTabIns then
    self._filterTabCallback(self._filterTabIns, self._curFilterMode)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 756-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_RefreshFilterTabStatus]
WarehouseWithTab_HD.RefreshFilterTabStatus = function(self)
  for index, filterTab in ipairs(self._filterTabs) do
    local sortClassID = filterTab:GetSortClassId()
    local fFilterFunc = InventoryLogic.GetFilterFunctionBySortClassId(sortClassID)
    local bHasItem = false
    for _, item in Server.InventoryServer:GetItemsIterator() do
      local slot = item.InSlot
      if slot then
        local bInDeposit = slot:IsDepositorySlot()
        if bInDeposit and fFilterFunc(item) then
          bHasItem = true
          break
        end
      end
    end
    self._tabComponent:SetTabEnabled(index, bHasItem, function()
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.NoFilterItems)
    end)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 782-797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnCollectionHallBtnVisible]
WarehouseWithTab_HD.OnCollectionHallBtnVisible = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() and ItemOperaTool.CheckIsWarehouseMainPanel() and not ItemOperaTool.CheckRunSolChallengeMode() then
    local deviceData = Module.BlackSite:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
    if deviceData and deviceData:GetLevel() ~= 0 then
      self._wtCollectionHall:Visible()
    else
      self._wtCollectionHall:Hidden()
    end
  else
    self._wtCollectionHall:Hidden()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 800-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_SetCollectionRoomBtnInteraction]
WarehouseWithTab_HD.SetCollectionRoomBtnInteraction = function(self, bInteractive)
  self._wtCollectionHall:Hidden()
end

-- Original source @WarehouseWithTab_HD.lua, lines 820-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnExtManageBtnClick]
WarehouseWithTab_HD.OnExtManageBtnClick = function(self)
  if self._bInExtManagementMode then
    self:_EndExtManagement()
    return
  elseif self._bInReplaceExtMode then
    self:_EndExtReplace()
    return
  end
  self:_StartExtManagement()
end

-- Original source @WarehouseWithTab_HD.lua, lines 831-848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_CheckExtLvlUpHintShouldShow]
WarehouseWithTab_HD.CheckExtLvlUpHintShouldShow = function(self)
  local bShowLvlUpHint = false
  local allExtIds = Server.InventoryServer:GetAllExtIds()
  for _, extId in ipairs(allExtIds) do
    local slot = Server.InventoryServer:GetSlot(extId)
    local equipItem = slot:GetEquipItem()
    if equipItem and Server.InventoryServer:CheckExtItemCanLvlUp(equipItem.id) then
      bShowLvlUpHint = true
      break
    end
  end
  if bShowLvlUpHint then
    self._wtExtLvlUpHint:SelfHitTestInvisible()
  else
    self._wtExtLvlUpHint:Collapsed()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 850-942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_StartExtManagement]
WarehouseWithTab_HD.StartExtManagement__L850_942 = function(self, targetSelectTabIndex)
  if self._bInExtManagementMode then
    return
  end
  Module.Inventory.Field:SetWHExtManageMode(self._bInExtManagementModeode)
  Module.ItemDetail:CloseItemDetailPanel()
  self._bInExtManagementMode = true
  self:SetLonger(true)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtManagerMode(true)
  end

  local function fOnDragStart(cell)
    cell:PlayLeftInAnim()
    cell:SetRemoveBtnVisible(false)
    cell:SetDepositIsOperating(true)
    loginfo("SunBillows-_StartExtManagement:fOnDragStart")
    local summaryList = {}
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  end

  local function fOnDragStop(cell)
    cell:PlayLeftOutAnim()
    cell:SetRemoveBtnVisible(true)
    cell:SetDepositIsOperating(false)
    loginfo("SunBillows-_StartExtManagement:fOnDragStop")
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "EndManage",
      func = self._EndExtManagement,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  end

  local function fOnSwapPosEachStep(lastIndex, newIndex)
    log("fOnSwap", lastIndex, newIndex)
  end

  local function fOnShiftPosFinally(lastIndex, newIndex)
    log("fOnShiftPosFinally", lastIndex, newIndex)
    local cellsInOrder = self._wtExtVerticalBox:GetAllChildren()
    for index, cell in ipairs(cellsInOrder) do
      self._cacheDepositTabChildren[index] = cell
    end
    self._curDepositTabIndex = newIndex + 1
    Server.InventoryServer:ShiftExtOrder(lastIndex, newIndex)
    Server.InventoryServer:DoChangeSortConfig()
  end

  local function fOnClickedDeposit(cell)
    cell:OnClicked()
  end

  local params = {
    verticalBox = self._wtExtVerticalBox,
    dragDelay = WarehouseWithTab_HD.SUB_CELL_DRAG_DELAY,
    fOnDragStart = fOnDragStart,
    fOnDragStop = fOnDragStop,
    fOnSwapPosEachStep = fOnSwapPosEachStep,
    fOnShiftPosFinally = fOnShiftPosFinally,
    fOnClicked = fOnClickedDeposit
  }
  self._reorderableListComponent = Module.CommonWidget:InitReorderableList(params)
  loginfo("SunBillows-_StartExtManagement:InitReorderableList")
  local minLimit = Server.InventoryServer:IsHaveUsedVipExt() and 2 or 1
  local maxLimit = Server.InventoryServer:GetCurDepositSlotNum() - 1
  self._reorderableListComponent:SetLimit(minLimit, maxLimit)
  local gamepadParams = {
    ownerWidget = self,
    fOnGamepadMoveBegin = self._fOnGamepadMoveBegin,
    fOnGamepadMoveFinish = self._fOnGamepadMoveFinish,
    fOnGamepadMoveCancel = self._fOnGamepadMoveCancel
  }
  self._reorderableListComponent:InitGamepadParams(gamepadParams)
  self._wtExtArrangeBtn:HitTestInvisible()
  self._wtSellBtn:HitTestInvisible()
  self._wtWarehouse:HitTestInvisible()
  self._wtExtManageBtn:ChangeState(true)
  self:_SetCollectionRoomBtnInteraction(false)
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(true, true)
  self:OnEnterASMOperation(true)
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "EndManage",
    func = self._EndExtManagement,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @WarehouseWithTab_HD.lua, lines 944-982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_EndExtManagement]
WarehouseWithTab_HD.EndExtManagement = function(self)
  if not self._bInExtManagementMode then
    return
  end
  Module.Inventory.Field:SetWHExtManageMode(self._bInExtManagementModeode)
  self._bInExtManagementMode = false
  self._wtWarehouse:SelfHitTestInvisible()
  self:SetLonger(false)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    if warehouseTab:GetDepositIsOperating() then
      warehouseTab:SetRenderTranslation(FVector2D.ZeroVector)
      warehouseTab:PlayLeftOutAnim()
      warehouseTab:SetDepositIsOperating(false)
      local cellsInOrder = self._wtExtVerticalBox:GetAllChildren()
      for index, cell in ipairs(cellsInOrder) do
        self._cacheDepositTabChildren[index] = cell
      end
    end
    warehouseTab:SetInExtManagerMode(false)
  end
  self._wtExtArrangeBtn:SelfHitTestInvisible()
  self._wtSellBtn:SelfHitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(true)
  self._wtExtManageBtn:ChangeState(false)
  self:_SelectDepositTab(self._curDepositIndex)
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(false)
  self:OnEnterASMOperation(false)
  WidgetUtil.SetUserFocusToWidget(self._wtExtManageBtn, true)
  Module.Inventory.Config.Events.evtBottomBarSetting:Invoke()
end

-- Original source @WarehouseWithTab_HD.lua, lines 984-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnEndManage]
WarehouseWithTab_HD.OnEndManage = function(self)
  self:_EndExtManagement()
end

-- Original source @WarehouseWithTab_HD.lua, lines 988-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_SetExtReplaceMode]
WarehouseWithTab_HD.SetExtReplaceMode = function(self, bInReplaceExtMode, ext2Replace)
  if bInReplaceExtMode then
    self:_StartExtReplace(ext2Replace)
    self._extItem2Replace = ext2Replace
  else
    self:_EndExtReplace()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 997-999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_BlackSiteUpgradeSuccess]
WarehouseWithTab_HD.BlackSiteUpgradeSuccess = function(self)
  self:_InitDepositTabList()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1001-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_StartExtReplace]
WarehouseWithTab_HD.StartExtReplace = function(self, ext2Replace)
  if self._bInReplaceExtMode then
    return
  end
  self._bInReplaceExtMode = true
  self:SetLonger(true)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtReplaceMode(true, ext2Replace)
  end
  self._wtExtArrangeBtn:HitTestInvisible()
  self._wtSellBtn:HitTestInvisible()
  self._wtWarehouse:HitTestInvisible()
  self._wtExtManageBtn:ChangeState(true)
  self:_SetCollectionRoomBtnInteraction(false)
  local summaryList = {}
  if WidgetUtil.IsGamepad() then
    table.insert(summaryList, {
      actionName = "Select_Gamepad",
      func = nil,
      caller = nil,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "EndManage",
      func = self._EndExtReplace,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  else
    table.insert(summaryList, {
      actionName = "EndManage",
      func = self._EndExtReplace,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, false)
  end
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(true, false)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1034-1058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_EndExtReplace]
WarehouseWithTab_HD.EndExtReplace = function(self)
  if not self._bInReplaceExtMode then
    return
  end
  self:SetLonger(false)
  self._bInReplaceExtMode = false
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtReplaceMode(false)
  end
  self._wtExtArrangeBtn:SelfHitTestInvisible()
  self._wtSellBtn:SelfHitTestInvisible()
  self._wtWarehouse:SelfHitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(false)
  self._wtExtManageBtn:ChangeState(false)
  self:_SelectDepositTab(self._curDepositIndex)
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(false)
  Module.Inventory.Config.Events.evtBottomBarSetting:Invoke()
  if WidgetUtil.IsGamepad() then
    InventoryNavManager.FocusToDefaultFocusPoint()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1066-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_InitStartupMultiSelectIndexs]
WarehouseWithTab_HD.InitStartupMultiSelectIndexs = function(self)
  self._curMultiTabIndexs = {}
  local bFirst = Facade.ConfigManager:GetUserBoolean(WarehouseWithTab_HD.LAST_SELECT_INDEXS_KEY_NOT_FIRST, true)
  if bFirst then
    Facade.ConfigManager:SetUserBoolean(WarehouseWithTab_HD.LAST_SELECT_INDEXS_KEY_NOT_FIRST, false)
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    for i, warehouseTab in ipairs(self._allDepositTabs) do
      local tabIndex = warehouseTab:GetTabIndex()
      if curDepositNum >= tabIndex then
        self._curMultiTabIndexs[i] = true
      end
    end
  else
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    local lastSelectIndexs = Facade.ConfigManager:GetUserArray(WarehouseWithTab_HD.LAST_SELECT_INDEXS_KEY, {})
    for _, index in ipairs(lastSelectIndexs) do
      if index <= curDepositNum then
        self._curMultiTabIndexs[index] = true
      end
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1093-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_IsSelectAllDeposit]
WarehouseWithTab_HD.IsSelectAllDeposit = function(self, bSelected)
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  if bSelected then
    for i, warehouseTab in ipairs(self._allDepositTabs) do
      local tabIndex = warehouseTab:GetTabIndex()
      if curDepositNum >= tabIndex then
        self:_SetMultiSelected(tabIndex, true)
      end
    end
  else
    for i, warehouseTab in ipairs(self._allDepositTabs) do
      local tabIndex = warehouseTab:GetTabIndex()
      if curDepositNum >= tabIndex then
        self:_SetMultiSelected(tabIndex, false)
      end
    end
  end
  self:_PostRefreshTabMultiSelected()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1113-1122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_SaveMultiSelectIndexs]
WarehouseWithTab_HD.SaveMultiSelectIndexs = function(self)
  local lastSelectIndexs = {}
  for index, value in pairs(self._curMultiTabIndexs) do
    if value then
      table.insert(lastSelectIndexs, index)
    end
  end
  Facade.ConfigManager:SetUserArray(WarehouseWithTab_HD.LAST_SELECT_INDEXS_KEY, lastSelectIndexs)
  Facade.ConfigManager:Flush()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1125-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnExtArrangeBtnPress]
WarehouseWithTab_HD.OnExtArrangeBtnPress = function(self)
  Module.Inventory.Config.Events.evtWareHouseWithTabExtArrangeBtnPressed:Invoke()
  if handle then
    self:_ReleaseClickHandle()
    self:_ShieldFuncByDoubleExtBtn(false)
    self:_OnExtArrangeBtnDoubleClick()
  else
    self:_ShieldFuncByDoubleExtBtn(true)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHArrange)
    handle = Timer.DelayCall(0.2, self._OnExtArrangeBtnPress_DelayCheck, self)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1140-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_CheckExtArrangeBtnPress]
WarehouseWithTab_HD.CheckExtArrangeBtnPress = function(self, bChecked)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1144-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShieldFuncByDoubleExtBtn]
WarehouseWithTab_HD.ShieldFuncByDoubleExtBtn = function(self, bShield)
  if self._wtSellBtn.Visibility == ESlateVisibility.Collapsed or self._wtSellBtn.Visibility == ESlateVisibility.Hidden or self._bInExtArrangeMode then
    return
  end
  if bShield then
    self._wtSellBtn:HitTestInvisible()
  else
    self._wtSellBtn:Visible()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1156-1161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnExtArrangeBtnPress_DelayCheck]
WarehouseWithTab_HD.OnExtArrangeBtnPress_DelayCheck = function(self)
  self:_ReleaseClickHandle()
  self:_ShieldFuncByDoubleExtBtn(false)
  self:_OnExtArrangeBtnClick()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1163-1168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ReleaseClickHandle]
WarehouseWithTab_HD.ReleaseClickHandle = function(self)
  if handle then
    Timer.CancelDelay(handle)
    handle = nil
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1171-1175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnExtArrangeBtnDoubleClick]
WarehouseWithTab_HD.OnExtArrangeBtnDoubleClick = function(self)
  if self._bInExtArrangeMode then
    return
  end
  Server.InventoryServer:DoSortSlots({
    self:GetCurrentShowDepositId()
  })
end

-- Original source @WarehouseWithTab_HD.lua, lines 1178-1213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnExtArrangeBtnClick]
WarehouseWithTab_HD.OnExtArrangeBtnClick = function(self)
  if self._bInExtArrangeMode then
    if Module.CommonWidget:IsAuctionMode() or ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
      self:_CancelExtArrangeInAuction()
    else
      self:_CancelExtArrange()
    end
  else
    local allDepositIds = Server.InventoryServer:GetAllDepositIds()
    local bHasItem = false
    for _, id in ipairs(allDepositIds) do
      local depositSlot = Server.InventoryServer:GetSlot(id)
      if #depositSlot:GetVisibleItems() > 0 then
        bHasItem = true
        break
      end
    end
    local bHasExt = Server.InventoryServer:GetCurDepositSlotNum() > 1
    if bHasItem then
      if not bHasExt then
        Server.InventoryServer:DoSortSlots({
          self:GetCurrentShowDepositId()
        })
      elseif Module.CommonWidget:IsAuctionMode() or ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
        self:_StartExtArrangeInAuction()
      else
        self:_StartExtArrange()
      end
    else
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseNothing2Manage)
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1215-1280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_StartExtArrange]
WarehouseWithTab_HD.StartExtArrange = function(self)
  if self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = true
  self._bIsCanInExtManagementMode = false
  self:SetLonger(true)
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(true)
  self:OnEnterASMOperation(true)
  Module.Inventory.Field:SetWHExtMode(self._bInExtArrangeMode)
  Module.CommonBar:SetCurrencyVisible(false)
  self._wtWarehouse:HitTestInvisible()
  self._wtExtManageBtn:HitTestInvisible()
  self._wtSellBtn:HitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(false)
  self._wtExtArrangeBtn:ChangeState(true)
  self._wtWarehouse:SetJumpPanelInteraction(false)
  self:_InitStartupMultiSelectIndexs()
  WidgetUtil.SetUserFocusToWidget(self._wtExtArrangeBtn, true)
  if not self._extArrangePanel then
    local arrangePanelWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseExtSub, self._slotExtArrange)
    local arrangeSubPanel = getfromweak(arrangePanelWeakIns)
    if arrangeSubPanel then
      self._extArrangePanel = arrangeSubPanel
      arrangeSubPanel:BindConfirmBtnCallBack(self._OnConfirmExtArrangeBtnClicked, self)
      arrangeSubPanel:BindCancelBtnCallBack(self._CancelExtArrange, self)
      arrangeSubPanel:BindSelectAllCheckBoxCallBack(self._IsSelectAllDeposit, self)
      arrangeSubPanel:SetSettingBtn(true)
      arrangeSubPanel:PlaySelfAnim(true)
    end
  end
  self._slotExtArrange:SelfHitTestInvisible()
  if self._extArrangePanel then
    self._extArrangePanel:PlaySelfAnim(true)
  end
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(true)
    if self._curMultiTabIndexs[i] then
      self:_SetMultiSelected(i, true)
    end
  end
  self:_SetExtSlotInteraction(true)
  self:_PostRefreshTabMultiSelected()
  InventoryConfig.Events.evtBottomBarSettingArrMode:Invoke()
  self:AddExtArrangeNavGroup()
  self:PlayWidgetAnim(self.WBP_WarehouseWithTab_kuorongxiang_in)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1282-1338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_CancelExtArrange]
WarehouseWithTab_HD.CancelExtArrange = function(self)
  if not self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = false
  self._bIsCanInExtManagementMode = true
  self:_SaveMultiSelectIndexs()
  self:SetLonger(false)
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(false)
  self:OnEnterASMOperation(false)
  Module.Inventory.Field:SetWHExtMode(self._bInExtArrangeMode)
  self._wtWarehouse:SelfHitTestInvisible()
  self._wtExtManageBtn:Visible()
  self._wtSellBtn:Visible()
  self._wtExtArrangeBtn:ChangeState(false)
  self._wtWarehouse:SetJumpPanelInteraction(true)
  self:_SetCollectionRoomBtnInteraction(true)
  WidgetUtil.SetUserFocusToWidget(self._wtExtArrangeBtn, true)
  if self._extArrangePanel and self._extArrangePanel._HideExtManagerTips then
    self._extArrangePanel:_HideExtManagerTips()
  end
  Module.CommonBar:SetCurrencyVisible(true)
  self._slotExtArrange:Collapsed()
  if self._extArrangePanel then
    self._extArrangePanel:PlaySelfAnim(false)
  end
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(false)
    if i == self._curDepositTabIndex then
      warehouseTab:SetSelected(true)
    end
  end
  self:_SetExtSlotInteraction(false)
  self:PlayWidgetAnim(self.WBP_WarehouseWithTab_kuorongxiang_out)
  self:RemoveExtArrangeNavGroup()
  if WidgetUtil.IsGamepad() then
    WidgetUtil.SetUserFocusToWidget(self._wtExtArrangeBtn, true)
  end
  Module.Inventory.Config.Events.evtBottomBarSetting:Invoke()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1340-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_StartExtArrangeInAuction]
WarehouseWithTab_HD.StartExtArrangeInAuction = function(self)
  if self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = true
  self._bIsCanInExtManagementMode = false
  self:SetLonger(true)
  self._wtWarehouse:HitTestInvisible()
  self._wtExtArrangeBtn:ChangeState(true)
  self:SetArrange(true)
  if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    self:OnEnterASMOperation(true)
  end
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(true)
  self._wtWarehouse:SetJumpPanelInteraction(false)
  self:_InitStartupMultiSelectIndexs()
  if not self._extArrangePanel then
    local arrangePanelWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseExtSub, self._slotExtArrange)
    local arrangeSubPanel = getfromweak(arrangePanelWeakIns)
    if arrangeSubPanel then
      self._extArrangePanel = arrangeSubPanel
      arrangeSubPanel:BindConfirmBtnCallBack(self._OnConfirmExtArrangeBtnClicked, self)
      arrangeSubPanel:BindCancelBtnCallBack(self._CancelExtArrange, self)
      arrangeSubPanel:BindSelectAllCheckBoxCallBack(self._IsSelectAllDeposit, self)
      arrangeSubPanel:SetSettingBtn(false)
      arrangeSubPanel:PlaySelfAnim(true)
      arrangeSubPanel:SetTipsPanel(false)
    end
  end
  self._slotExtArrange:SelfHitTestInvisible()
  if self._extArrangePanel then
    self._extArrangePanel:PlaySelfAnim(true)
  end
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(true)
    if self._curMultiTabIndexs[i] then
      self:_SetMultiSelected(i, true)
    end
  end
  self:_SetExtSlotInteraction(true)
  self:_PostRefreshTabMultiSelected()
  InventoryConfig.Events.evtBottomBarSettingArrMode:Invoke()
  self:PlayWidgetAnim(self.WBP_WarehouseWithTab_kuorongxiang_in)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1394-1435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnEvtBottomBarSettingArrMode]
WarehouseWithTab_HD.OnEvtBottomBarSettingArrMode = function(self)
  local curSelectedDepositNum = 0
  for index, bSelected in pairs(self._curMultiTabIndexs) do
    if bSelected then
      curSelectedDepositNum = curSelectedDepositNum + 1
    end
  end
  if Module.CommonWidget:IsAuctionMode() or ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "Select_Gamepad",
      func = nil,
      caller = nil,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "SelectAll_Gamepad",
      func = self._extArrangePanel._ChangeCheckButtonState,
      caller = self._extArrangePanel,
      bUIOnly = false,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "Exit_Arrange",
      func = self._CancelExtArrangeInAuction,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    if 0 < curSelectedDepositNum then
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  else
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "Select_Gamepad",
      func = nil,
      caller = nil,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "WarehouseGoSetting_Gamepad",
      func = self._extArrangePanel.SimSettingBtnClickByGamepad,
      caller = self._extArrangePanel,
      bUIOnly = false,
      bHideIcon = false
    })
    if 0 < curSelectedDepositNum then
    end
    table.insert(summaryList, {
      actionName = "SelectAll_Gamepad",
      func = self._extArrangePanel._ChangeCheckButtonState,
      caller = self._extArrangePanel,
      bUIOnly = false,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "Common_ToggleTip",
      func = self._extArrangePanel.ToggleTipsByGamepad,
      caller = self._extArrangePanel,
      bUIOnly = false,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "Exit_Arrange",
      func = self._CancelExtArrange,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1437-1479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_CancelExtArrangeInAuction]
WarehouseWithTab_HD.CancelExtArrangeInAuction = function(self)
  if not self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = false
  self._bIsCanInExtManagementMode = true
  self:_SaveMultiSelectIndexs()
  self:SetLonger(false)
  self._wtExtArrangeBtn:ChangeState(false)
  self:SetArrange(false)
  if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    self:OnEnterASMOperation(false)
  end
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(false)
  self._wtWarehouse:SetJumpPanelInteraction(true)
  self._wtWarehouse:SelfHitTestInvisible()
  self._slotExtArrange:Collapsed()
  if self._extArrangePanel then
    self._extArrangePanel:PlaySelfAnim(false)
  end
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(false)
    if i == self._curDepositTabIndex then
      warehouseTab:SetSelected(true)
    end
  end
  self:_SetExtSlotInteraction(false)
  self:PlayWidgetAnim(self.WBP_WarehouseWithTab_kuorongxiang_out)
  self:RemoveExtArrangeNavGroup()
  if WidgetUtil.IsGamepad() then
    WidgetUtil.SetUserFocusToWidget(self._wtExtArrangeBtn, true)
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList({}, nil, true)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1481-1505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnConfirmExtArrangeBtnClicked]
WarehouseWithTab_HD.OnConfirmExtArrangeBtnClicked = function(self)
  local slots2Sort = {}
  for index, bSelected in pairs(self._curMultiTabIndexs) do
    if bSelected then
      local depositId = Server.InventoryServer:GetDepositIdByIndex(index)
      table.insert(slots2Sort, depositId)
    end
  end
  if 0 < #slots2Sort then
    Server.InventoryServer:DoSortSlots(slots2Sort)
  end
  if Module.CommonWidget:IsAuctionMode() or ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    self:_CancelExtArrangeInAuction()
  else
    self:_CancelExtArrange()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1507-1516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OpenExtSettingTips]
WarehouseWithTab_HD.OpenExtSettingTips = function(self)
  local text1 = Module.Inventory.Config.Loc.AutoExtText1
  local text2 = Module.Inventory.Config.Loc.AutoExtText2
  local tipsData = {
    {
      contentType = ETipsContentType.OnlyText,
      desc = text1
    },
    {
      contentType = ETipsContentType.OnlyText,
      desc = text2
    }
  }
  local title = Module.Inventory.Config.Loc.AutoExtText
  local handle = Module.ItemDetail:OpenItemCommonMiniTipsType2(self._wtShowExtSettingTipsBtn, self._wtShowExtSettingTipsBtn, title, nil, tipsData, true, nil, nil, nil, nil, true)
  if handle == nil then
    return
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1518-1521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnArrangeSettingBtnClicked]
WarehouseWithTab_HD.OnArrangeSettingBtnClicked = function(self)
  Module.SystemSetting:ShowSystemSettingMainView(Module.SystemSetting.Config.ESystemSettingPanel.SystemSetting, true)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1523-1526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnMaskImgClicked]
WarehouseWithTab_HD.OnMaskImgClicked = function(self)
  self:_CancelExtArrange()
  return {}
end

-- Original source @WarehouseWithTab_HD.lua, lines 1528-1534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnWishListBtnClicked]
WarehouseWithTab_HD.OnWishListBtnClicked = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Facade.UIManager:AsyncShowUI(UIName2ID.WishPopView_HD)
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.TheCurrentPageCannotOpenTheFavoritesList)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1536-1539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnCollectionInBtnClicked]
WarehouseWithTab_HD.OnCollectionInBtnClicked = function(self)
  Module.Collection:ShowMainPanel(3)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1546-1560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnFilterScrolled]
WarehouseWithTab_HD.OnFilterScrolled = function(self, finalOffset)
  local firstFilterTab = #self._filterTabs > 0 and self._filterTabs[1] or nil
  if firstFilterTab then
    local firstTabGeometry = firstFilterTab:GetCachedGeometry()
    local topLeftAbsPos = firstTabGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.TOP_LEFT_VECTOR)
    local filterScrollBoxGeometry = self._wtFilterScrollBox:GetCachedGeometry()
    local topLeftLocalPos = filterScrollBoxGeometry:AbsoluteToLocal(topLeftAbsPos)
    if topLeftLocalPos.Y > WarehouseWithTab_HD.FILTER_TAB_FOLD_THRESHOLD then
      self._bShouldFoldFilterTab = true
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1562-1588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnFilterBtnClicked]
WarehouseWithTab_HD.OnFilterBtnClicked = function(self, bIsChecked)
  self:_CancelSell()
  if bIsChecked == nil then
    bIsChecked = not self._bFilterBtnToggle
  end
  self._bFilterBtnToggle = bIsChecked
  if bIsChecked then
    self:_PlayFilterAnim(true)
    self._wtWarehouse:ShowInListMode()
    self:_UpdateSellBtnVisibility(false)
    self:ShowExtArrangeBtn(false)
  else
    self:_PlayFilterAnim(false)
    self._wtWarehouse:ShowInGridMode()
    self:_UpdateSellBtnVisibility(true)
    self:ShowExtArrangeBtn(true)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1590-1607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_PlayFilterAnim]
WarehouseWithTab_HD.PlayFilterAnim = function(self, bForward)
  if not self._filterAimeTime then
    self._filterAnimTime = self.ClassShow_Anim:GetEndTime()
  end
  Timer.CancelDelay(self._filterAnimHandle)
  self._filterAnimHandle = nil
  if bForward then
    self._wtFilterPanel:SelfHitTestInvisible()
    self:PlayWidgetAnim(self.ClassShow_Anim)
  else
    local function fDelayHideFilterPanel()
      self._wtFilterPanel:Collapsed()
    end
    
    self._filterAnimHandle = Timer.DelayCall(self._filterAnimTime, fDelayHideFilterPanel)
    self:PlayWidgetAnim(self.ClassShow_Anim, 1, EUMGSequencePlayMode.Reverse)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1609-1641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnSellBtnClicked]
WarehouseWithTab_HD.OnSellBtnClicked = function(self, bForceEnterSellMode)
  local bInSellMode = Module.CommonWidget:GetIsItemSellMode()
  if bForceEnterSellMode == true or not bInSellMode then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILobbyWHSell)
    local slotTypes2Check = Server.InventoryServer:GetAllDepositIds()
    table.append(slotTypes2Check, {
      ESlotType.MainWeaponLeft,
      ESlotType.MainWeaponRight,
      ESlotType.Helmet,
      ESlotType.BreastPlate,
      ESlotType.BagSpaceContainer,
      ESlotType.SafeBoxContainer,
      ESlotType.KeyChainContainer
    })
    local bHasItem2Sell = false
    for _, id in ipairs(slotTypes2Check) do
      local depositSlot = Server.InventoryServer:GetSlot(id)
      if #depositSlot:GetVisibleItems() > 0 then
        bHasItem2Sell = true
        break
      end
    end
    if not bHasItem2Sell then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseNothing2Sell)
    else
      self:_StartSell()
    end
  elseif bForceEnterSellMode == false or bInSellMode then
    self:_CancelSell()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1643-1645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:CheckSellBox]
WarehouseWithTab_HD.CheckSellBox = function(self, bIsChecked)
  self:_OnSellBtnClicked(bIsChecked)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1647-1710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_StartSell]
WarehouseWithTab_HD.StartSell = function(self)
  if Module.CommonWidget:GetItemOperMode() == EItemOperaMode.SellMode then
    return
  end
  Module.CommonWidget:SetItemOperMode(EItemOperaMode.SellMode)
  self._bIsCanInExtManagementMode = false
  self._wtWarehouse:SetSellGridHeight(true)
  self._totalPrice = 0
  self._sameItemNum = {}
  self._otherSameItems = {}
  self:PlayWidgetAnim(self.SellSubPanel_Anim_in)
  self._wtExtManageBtn:HitTestInvisible()
  self._wtExtArrangeBtn:HitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(false)
  self._wtSellBtn:ChangeState(true)
  self._wtWarehouse:SetJumpPanelInteraction(false)
  InventoryNavManager.FocusWithTimer(self._wtSellBtn)
  if not self._sellSubPanel then
    local extPanelWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseSellSub, self._slotSellSubSlot)
    local extSubPanel = getfromweak(extPanelWeakIns)
    if extSubPanel then
      self._sellSubPanel = extSubPanel
      extSubPanel:BindConfirmBtnCallBack(self._OnConfirmSellBtnClick, self)
      extSubPanel:BindCancelBtnCallBack(self._OnCancelSellBtnClick, self)
      extSubPanel:BindSetInputSummaryCallBack(self._OnSetSellInputSummary, self)
    end
  end
  self._slotSellSubSlot:SelfHitTestInvisible()
  self._sellSubPanel:IsSelectionItem(false)
  self._sellSubPanel:RefreshSellPrices(self._totalPrice)
  self._wtWarehouse:SetInMultiSellMode(true)
  InventoryConfig.Events.evtEnterSellMode:Invoke(true)
  self:_SetExtSlotInteraction(true)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInSellMode(true)
  end
  Module.ItemDetail:CloseItemDetailPanel()
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  self:_ShowSelectExpiredItemHint()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1712-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:SetSellModeInputSummary]
WarehouseWithTab_HD.SetSellModeInputSummary = function(self, inputSummary)
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "Select_Gamepad",
    func = nil,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  if inputSummary then
    for _, summary in pairs(inputSummary) do
      table.insert(summaryList, summary)
    end
  end
  table.insert(summaryList, {
    actionName = "Exit_Sell",
    func = self._CancelSell,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._sellHandle == nil then
    self._sellHandle = inputMonitor:AddDisplayActionBinding("WareHouseSellItem", EInputEvent.IE_Pressed, self._OnConfirmSellBtnClick, self, EDisplayInputActionPriority.UI_Stack)
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1729-1768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_CancelSell]
WarehouseWithTab_HD.CancelSell = function(self)
  self._bIsCanInExtManagementMode = true
  Module.CommonWidget:SetItemOperMode(EItemOperaMode.Default)
  self._wtWarehouse:SetSellGridHeight(false)
  self._totalPrice = 0
  self._sameItemNum = {}
  self._otherSameItems = {}
  self._wtExtManageBtn:Visible()
  self._wtExtArrangeBtn:Visible()
  self:_SetCollectionRoomBtnInteraction(true)
  self._slotSellSubSlot:Collapsed()
  self._wtWarehouse:SetJumpPanelInteraction(true)
  self._wtSellBtn:ChangeState(false)
  self._wtWarehouse:SetInMultiSellMode(false)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInSellMode(false)
  end
  self:_HideTopHint()
  self:_SetExtSlotInteraction(false)
  InventoryConfig.Events.evtEnterSellMode:Invoke(false)
  self:RemoveLuaEvent(InventoryConfig.Events.evtBottomBarSetting, self)
  Module.Inventory.Config.Events.evtBottomBarSetting:Invoke()
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._sellHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._sellHandle)
    self._sellHandle = nil
  end
  WidgetUtil.SetUserFocusToWidget(self._wtSellBtn, true)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1770-1772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnCancelSellBtnClick]
WarehouseWithTab_HD.OnCancelSellBtnClick = function(self)
  self:_CancelSell()
end

-- Original source @WarehouseWithTab_HD.lua, lines 1774-1794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnConfirmSellBtnClick]
WarehouseWithTab_HD.OnConfirmSellBtnClick = function(self)
  if #Module.CommonWidget:GetSelectedItems() <= 0 then
    return
  end
  local itemsToSell = Module.CommonWidget:GetSelectedItems()
  local fOnSellResultCallback = CreateCallBack(function(ins, result, res)
    if result then
      ins._mapCurrency2SellPrice = {}
      ins:_CancelSell()
    else
    end
  end, self)
  ItemOperaTool.DoSellItems(itemsToSell, fOnSellResultCallback)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1797-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnSetSellInputSummary]
WarehouseWithTab_HD.OnSetSellInputSummary = function(self, bSelected)
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "Select_Gamepad",
    func = nil,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  table.insert(summaryList, {
    actionName = "Exit_Sell",
    func = self._CancelSell,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if #Module.CommonWidget:GetSelectedItems() > 0 then
    if self._sellHandle == nil then
      self._sellHandle = inputMonitor:AddDisplayActionBinding("WareHouseSellItem", EInputEvent.IE_Pressed, self._OnConfirmSellBtnClick, self, EDisplayInputActionPriority.UI_Stack)
    end
  elseif self._sellHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._sellHandle)
    self._sellHandle = nil
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1818-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowSelectAllHint]
WarehouseWithTab_HD.ShowSelectAllHint = function(self, item)
  local tip = string.format(InventoryConfig.Loc.WarehouseTopHint_SelectAll, item.name)
  local btnText = InventoryConfig.Loc.WarehouseTopHintBtnText_SelectAll

  local function fConfirmCallback()
    local allMatchItems = InventoryLogic.GetItemCanSellInMultiModeById(item.id)
    for _, matchItem in ipairs(allMatchItems) do
      if not Module.CommonWidget:CheckItemMultiSelected(matchItem) then
        Module.CommonWidget:SetItemMultiSelected(matchItem, true, true)
      end
    end
  end

  self:_ShowTopHint(tip, btnText, fConfirmCallback)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1834-1853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowSelectExpiredItemHint]
WarehouseWithTab_HD.ShowSelectExpiredItemHint = function(self)
  local bHasExpired = InventoryLogic.CheckWarehouseHasExpiredItem()
  if not bHasExpired then
    return
  end
  local expiredItems = InventoryLogic.GetAllExpiredItems()
  if #expiredItems <= 0 then
    return
  end
  local tip = InventoryConfig.Loc.WarehouseTopHint_SelectExpiredItem
  local btnText = InventoryConfig.Loc.WarehouseTopHintBtnText_SelectAll

  local function fConfirmCallback()
    for _, expiredItem in ipairs(expiredItems) do
      if not Module.CommonWidget:CheckItemMultiSelected(expiredItem) then
        Module.CommonWidget:SetItemMultiSelected(expiredItem, true, true)
      end
    end
  end

  self:_ShowTopHint(tip, btnText, fConfirmCallback, 10)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1855-1863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowGoToSettingHint]
WarehouseWithTab_HD.ShowGoToSettingHint = function(self)
  local tip = InventoryConfig.Loc.WarehouseTopHint_GoToSetting
  local btnText = InventoryConfig.Loc.WarehouseTopHintBtnText_GoToSetting

  local function fOnConfirm()
    Module.SystemSetting:ShowSystemSettingMainView(Module.SystemSetting.Config.ESystemSettingPanel.SystemSetting, true)
  end

  self:_ShowTopHint(tip, btnText, fOnConfirm)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1865-1895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowAutoSortHint]
WarehouseWithTab_HD.ShowAutoSortHint = function(self, extItem)
  local extItemId = extItem.id
  local extBoxDesc = ItemConfigTool.GetExtentionBoxDescRowById(extItemId)
  if not extBoxDesc then
    return
  end
  local itemSubType = ItemHelperTool.GetSubTypeById(extItemId)
  local subText = InventoryConfig.MapExtType2FirstTimeEquipTip[itemSubType]
  if not subText then
    return
  end
  local tip = string.format(InventoryConfig.Loc.WarehouseTopHint_AutoSortAfterEquipExtItem, subText)
  local btnText = InventoryConfig.Loc.WarehouseTopHintBtnText_AutoSortAfterEquipExtItem

  local function fOnConfirm()
    local refExtId = extItem.InSlot.SlotType
    local refDepositId = Server.InventoryServer:GetDepositIdByExtId(refExtId)
    local depositSortClassTable = Facade.TableManager:GetTable("DepositSortClass")
    local forceExtFirstCls = {}
    for k, row in pairs(depositSortClassTable) do
      table.insert(forceExtFirstCls, tonumber(k))
    end
    Server.InventoryServer:DoSortSlots({
      ESlotType.MainContainer,
      refDepositId
    }, nil, forceExtFirstCls)
  end

  self:_ShowTopHint(tip, btnText, fOnConfirm)
end

-- Original source @WarehouseWithTab_HD.lua, lines 1897-1913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowTopHint]
WarehouseWithTab_HD.ShowTopHint = function(self, hintText, btnText, btnCallback, showDuration)
  local geometry = self._wtMainCanvas:GetCachedGeometry()
  local size = geometry:GetLocalSize()
  if self._topHint and not hasdestroy(self._topHint) then
    self._topHint:InitTopHint(hintText, btnText, btnCallback, showDuration)
  elseif not self._selectAllPanelHandle or hasdestroy(self._topHint) then
    local function fOnSelectAllPanelLoaded(selfView, selectAllPanel)
      selfView._topHint = selectAllPanel
      
      selfView._topHint:InitTopHint(hintText, btnText, btnCallback, showDuration)
    end
    
    self._selectAllPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseSelectAllHint_PC, fOnSelectAllPanelLoaded, self)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1915-1922.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_HideTopHint]
WarehouseWithTab_HD.HideTopHint = function(self)
  if self._topHint then
    self._topHint:AnimHide()
  elseif self._selectAllPanelHandle then
    self._selectAllPanelHandle:Release()
    self._selectAllPanelHandle = nil
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1924-1943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:UpdateAfterSelectedSellItemsChanged]
WarehouseWithTab_HD.UpdateAfterSelectedSellItemsChanged = function(self, item)
  if not Module.CommonWidget:IsInMultiSelectedMode() then
    return
  end
  self._totalPrice = 0
  for _, selectedItem in ipairs(Module.CommonWidget:GetSelectedItems()) do
    local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(selectedItem)
    self._totalPrice = self._totalPrice + selectedItem:GetTotalMallSellPrice()
  end
  if self._sellSubPanel then
    local allSelectedItems = Module.CommonWidget:GetSelectedItems()
    self._sellSubPanel:IsSelectionItem(0 < #allSelectedItems)
    self._sellSubPanel:RefreshSellPrices(self._totalPrice)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 1945-2039.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnPostItemMultiSelected]
WarehouseWithTab_HD.OnPostItemMultiSelected = function(self, item, bSelected, bFromOnClick)
  if not self._needUpdateAfterSelectedSellItemsChanged then
    self._needUpdateAfterSelectedSellItemsChanged = true
    Timer.DelayCall(0, function()
      self:UpdateAfterSelectedSellItemsChanged(item)
      self._needUpdateAfterSelectedSellItemsChanged = false
    end, self)
  end
  if item then
    local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
    local bCurrentSelected = Module.CommonWidget:CheckItemMultiSelected(item)
    if bCurrentSelected then
      if not self._sameItemNum[item.id] then
        self._sameItemNum[item.id] = 0
      end
      self._sameItemNum[item.id] = self._sameItemNum[item.id] + 1
      self:_CheckSameItemClick(item)
    else
      if not self._sameItemNum[item.id] then
        self._sameItemNum[item.id] = 0
      end
      self._sameItemNum[item.id] = self._sameItemNum[item.id] - 1
      if self._sameItemNum[item.id] == 0 then
        self._sameItemNum[item.id] = nil
      end
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2041-2064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnExtManageDragSortStart]
WarehouseWithTab_HD.OnExtManageDragSortStart = function(self, bStart)
  if bStart then
    Module.CommonBar:SetBottomBarTempInputSummaryList({}, true, true)
  else
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "EndManage",
      func = self._EndExtManagement,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2066-2081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_CheckSameItemClick]
WarehouseWithTab_HD.CheckSameItemClick = function(self, item)
  if self._sameItemNum[item.id] >= MAX_SAME_ITEM_CLICK_NUM then
    local sameItems = InventoryLogic.GetItemCanSellInMultiModeById(item.id)
    if #sameItems >= MIN_SAME_ITEM_IN_DEPOSIT then
      self._otherSameItems = {}
      for _, sameItem in ipairs(sameItems) do
        if not Module.CommonWidget:CheckItemMultiSelected(sameItem) then
          table.insert(self._otherSameItems, sameItem)
        end
      end
      if #self._otherSameItems > 0 then
        self:_ShowSelectAllHint(item)
      end
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2083-2088.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnSellAllBtnClick]
WarehouseWithTab_HD.OnSellAllBtnClick = function(self)
  for _, item in ipairs(self._otherSameItems) do
    Module.CommonWidget:SetItemMultiSelected(item, true, true)
  end
  self:_HideTopHint()
end

-- Original source @WarehouseWithTab_HD.lua, lines 2090-2176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnItemMove]
WarehouseWithTab_HD.OnItemMove = function(self, itemMoveInfo, changeNum)
  self:_RefreshFilterTabStatus()
  if itemMoveInfo.OldLoc and itemMoveInfo.OldLoc.ItemSlot:IsExtendSlot() then
    self:_InitDepositTabList()
    local warehouse = self:GetWarehouseWidget()
    local warehouseSlotView = warehouse:GetWarehouseSlotView()
    local targetItem = itemMoveInfo.item
    
    local function fDelayScrollToItem()
      warehouseSlotView:ScrollToItem(targetItem, true, true)
    end
    
    self._delayScrollToItemHandle = Timer.DelayCall(0.1, fDelayScrollToItem)
    self:_EndExtManagement()
  elseif itemMoveInfo.NewLoc and itemMoveInfo.NewLoc.ItemSlot:IsExtendSlot() then
    local targetExtSlotType = itemMoveInfo.NewLoc.ItemSlot.SlotType
    local targetDepositId = Server.InventoryServer:GetDepositIdByExtId(targetExtSlotType)
    local targetIndex = Server.InventoryServer:GetIndexByDepositId(targetDepositId)
    self:_ClearExtRedPoint(itemMoveInfo)
    self:_InitDepositTabList(targetIndex)
    self:_SelectDepositTab(targetIndex)
  end
  local index
  if itemMoveInfo.OldLoc and itemMoveInfo.NewLoc then
    local oldSlot = itemMoveInfo.OldLoc.ItemSlot
    local newSlot = itemMoveInfo.NewLoc.ItemSlot
    if newSlot ~= oldSlot and newSlot:IsDepositorySlot() and newSlot.SlotType ~= oldSlot.SlotType then
      index = Server.InventoryServer:GetIndexByDepositId(newSlot.SlotType)
      if 0 < index then
        local tab = self._allDepositTabs[index]
        if not tab then
          log("depositTab is nil, please check self._allDepositTabs")
          return
        end
        tab:HighlightTab(1, false)
        self:_SelectDepositTab(index, itemMoveInfo.item)
      end
    elseif itemMoveInfo.Reason == PropChangeType.Modify and itemMoveInfo.bIncreaseOrDecrease then
      index = Server.InventoryServer:GetIndexByDepositId(newSlot.SlotType)
      if 0 < index then
        local tab = self._allDepositTabs[index]
        if not tab then
          log("depositTab is nil, please check self._allDepositTabs")
          return
        end
        tab:HighlightTab(1, false)
        self:_SelectDepositTab(index, itemMoveInfo.item)
      end
    end
  elseif itemMoveInfo.NewLoc then
    local newSlot = itemMoveInfo.NewLoc.ItemSlot
    if newSlot:IsDepositorySlot() then
      index = Server.InventoryServer:GetIndexByDepositId(newSlot.SlotType)
      if 0 < index then
        local tab = self._allDepositTabs[index]
        if not tab then
          log("depositTab is nil, please check self._allDepositTabs")
          return
        end
        tab:HighlightTab(1, false)
        self:_SelectDepositTab(index, itemMoveInfo.item)
      end
    end
    local moveItem = itemMoveInfo.item
    if moveItem and moveItem:IsExpiredItem() then
      self:_RefreshSellBtnReddot()
    end
  elseif itemMoveInfo.Reason == PropChangeType.Del then
    local moveItem = itemMoveInfo.item
    if moveItem and moveItem:IsExpiredItem() then
      self:_RefreshSellBtnReddot()
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2179-2186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_SaveExpansionNum]
WarehouseWithTab_HD.SaveExpansionNum = function(self)
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  for _, id in ipairs(allDepositIds) do
    local slot = Server.InventoryServer:GetSlot(id)
    self._depositNum[id] = slot and slot:GetItemsNum()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2188-2208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_CompareExpansionNum]
WarehouseWithTab_HD.CompareExpansionNum = function(self)
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  local changeNum
  for _, id in ipairs(allDepositIds) do
    local slot = Server.InventoryServer:GetSlot(id)
    if not self._depositNum[id] then
      self._depositNum[id] = 0
    end
    self._depositNum[id] = slot:GetItemsNum() - self._depositNum[id]
  end
  for depositId, num in pairs(self._depositNum) do
    local index = Server.InventoryServer:GetIndexByDepositId(depositId)
    if 0 < index then
      local tab = self._allDepositTabs[index]
      tab:HighlightTab(num, false)
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2210-2241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnItemMoveBatch]
WarehouseWithTab_HD.OnItemMoveBatch = function(self, itemMoveInfos)
  local bAddNewExtItem = false
  local extItem
  for itemGID, itemMoveInfo in pairs(itemMoveInfos) do
    local item = itemMoveInfo.item
    local newLoc = itemMoveInfo.NewLoc
    local targetSlot = newLoc and newLoc.ItemSlot or nil
    local srcLoc = itemMoveInfo.OldLoc
    local sourceSlot = srcLoc and srcLoc.ItemSlot or nil
    if targetSlot and targetSlot:IsExtendSlot() then
      extItem = item
      bAddNewExtItem = true
    elseif sourceSlot and sourceSlot:IsExtendSlot() then
      bAddNewExtItem = false
      break
    end
  end
  if bAddNewExtItem and extItem then
    local itemSubType = ItemHelperTool.GetSubTypeById(extItem.id)
    if itemSubType ~= EExtensionType.Item then
      self:_ShowAutoSortHint(extItem)
    end
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2244-2260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnPostSortMultiPos]
WarehouseWithTab_HD.OnPostSortMultiPos = function(self, res, capacityChanges)
  if res.result == 0 then
    for depositId, changeNum in pairs(capacityChanges) do
      local index = Server.InventoryServer:GetIndexByDepositId(depositId)
      if 0 < index then
        local tab = self._allDepositTabs[index]
        if tab then
          tab:HighlightTab(changeNum, true)
        end
      end
    end
  end
  self._wtWarehouse:ShowInGridMode()
end

-- Original source @WarehouseWithTab_HD.lua, lines 2262-2264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnNotifyExtOrderChanged]
WarehouseWithTab_HD.OnNotifyExtOrderChanged = function(self)
  self:_InitDepositTabList(self._curDepositTabIndex)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2266-2297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_WarehouseArrangeFaild]
WarehouseWithTab_HD.WarehouseArrangeFaild = function(self)
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  local lastSelectIndexs = Facade.ConfigManager:GetUserArray(WarehouseWithTab_HD.LAST_SELECT_INDEXS_KEY, {})
  if curDepositNum == 1 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.ArrangeFaildTips)
  elseif curDepositNum > #lastSelectIndexs then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SortSlotFailTips1)
  else
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SortSlotFailTips2)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2299-2301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnPopWindowStageChange]
WarehouseWithTab_HD.OnPopWindowStageChange = function(self)
  self._isNomoreTip = not self._isNomoreTip
end

-- Original source @WarehouseWithTab_HD.lua, lines 2304-2344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnExtensionBoxRes]
WarehouseWithTab_HD.OnExtensionBoxRes = function(self, res)
  if res.result == 0 then
    if res.operation ~= ExtensionOpType.OpreateUninstall then
      goto lbl_86
    end
    local changes = res.changes.prop_changes
    local bToMainWarehouse = false
    local bToExtWarehouse = false
    for _, change in ipairs(changes) do
      local src = change.src.pos
      local target = change.dest.pos
      if src > ESlotType.DepositoryStart and src < ESlotType.DepositoryEnd then
        if bToMainWarehouse and bToExtWarehouse then
          break
        end
        if not bToMainWarehouse and target == ESlotType.MainContainer then
          bToMainWarehouse = true
        elseif not bToExtWarehouse and target > ESlotType.MainContainer and target < ESlotType.DepositoryEnd then
          bToExtWarehouse = true
        end
      end
    end
    local tip
    if bToMainWarehouse and bToExtWarehouse then
      tip = InventoryConfig.Loc.UnequipExtItemSuccessHintSuffix_AllWarehouse
    elseif bToMainWarehouse then
      tip = InventoryConfig.Loc.UnequipExtItemSuccessHintSuffix_MainWarehouse
    elseif bToExtWarehouse then
      tip = InventoryConfig.Loc.UnequipExtItemSuccessHintSuffix_ExtWarehouse
    else
      tip = InventoryConfig.Loc.UnequipExtItemSuccessHintPrefix
    end
    Module.CommonTips:ShowSimpleTip(tip)
  else
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.UnequipExtItemFailHint)
  end
  ::lbl_86::
end

-- Original source @WarehouseWithTab_HD.lua, lines 2346-2353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:AutoArrangeWarehouse]
WarehouseWithTab_HD.AutoArrangeWarehouse = function(self)
  local curStackUi = Facade.UIManager:GetCurrentStackUI()
  if curStackUi and curStackUi.UINavID == UIName2ID.WarehouseMain and ItemOperaTool.CheckRunWarehouseLogic() then
    local allDepositIds = Server.InventoryServer:GetAllDepositIds()
    Server.InventoryServer:DoSortSlots(allDepositIds, nil, nil, true)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2356-2358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnEnterASMOperation]
WarehouseWithTab_HD.OnEnterASMOperation = function(self, bEnter)
  self._wtMaskPanel:SetRenderOpacity(bEnter and 0.1 or 1)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2361-2370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnCollectionHallBtnClicked]
WarehouseWithTab_HD.OnCollectionHallBtnClicked = function(self)
  local function fOnConfirmCallback()
    Module.BlackSite:JumpToMainPanelByUIIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom, true)
  end

  local function fOnCancelCallback()
    return
  end

  Module.CommonTips:ShowConfirmWindow(InventoryConfig.Loc.GoToCollectionRoomTips, fOnConfirmCallback, fOnCancelCallback, InventoryConfig.Loc.CancelText, InventoryConfig.Loc.ConfirmText)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2372-2376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ClearExtRedPoint]
WarehouseWithTab_HD.ClearExtRedPoint = function(self, itemMoveInfo)
  local extInfoList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.ExtIDByShop, 1)
  local itemID = itemMoveInfo.item.id
  InventoryLogic.ClearExtExChangeRedPoint(itemID)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2379-2385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_RefreshSellBtnReddot]
WarehouseWithTab_HD.RefreshSellBtnReddot = function(self)
  local bHasExpired = InventoryLogic.CheckWarehouseHasExpiredItem()
  if not self._wtSellBtnReddot then
    self._wtSellBtnReddot = Module.ReddotTrie:CreateReddotIns(self._wtSellBtn)
  end
  self._wtSellBtnReddot:SetReddotVisible(bHasExpired, EReddotType.Normal)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2393-2401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:ShowBtnTips]
WarehouseWithTab_HD.ShowBtnTips = function(self, btnWidget, TipsAnchor)
  self:HideBtnTips(btnWidget, TipsAnchor)
  local contents = {}
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V2,
    data = {
      textContent = self._BtnToTipsText[btnWidget]
    }
  })
  self._BtnToTipsHandle[btnWidget] = Module.CommonTips:ShowAssembledTips(contents, TipsAnchor)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2403-2408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:HideBtnTips]
WarehouseWithTab_HD.HideBtnTips = function(self, btnWidget, TipsAnchor)
  if self._BtnToTipsHandle[btnWidget] then
    Module.CommonTips:RemoveAssembledTips(self._BtnToTipsHandle[btnWidget], TipsAnchor)
    self._BtnToTipsHandle[btnWidget] = nil
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2410-2412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowCollectionBtnTips]
WarehouseWithTab_HD.ShowCollectionBtnTips = function(self)
  self:ShowBtnTips(self._wtCollectionInBtn, self._wtDFTipsAnchor_1)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2413-2415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_HideCollectionBtnTips]
WarehouseWithTab_HD.HideCollectionBtnTips = function(self)
  self:HideBtnTips(self._wtCollectionInBtn, self._wtDFTipsAnchor_1)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2417-2419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowWishListBtnTips]
WarehouseWithTab_HD.ShowWishListBtnTips = function(self)
  self:ShowBtnTips(self._wtWishListBtn, self._wtDFTipsAnchor_2)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2420-2422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_HideWishListBtnTips]
WarehouseWithTab_HD.HideWishListBtnTips = function(self)
  self:HideBtnTips(self._wtWishListBtn, self._wtDFTipsAnchor_2)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2424-2426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowExtBtnTips]
WarehouseWithTab_HD.ShowExtBtnTips = function(self)
  self:ShowBtnTips(self._wtExtArrangeBtn, self._wtDFTipsAnchor_3)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2427-2429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_HideExtBtnTips]
WarehouseWithTab_HD.HideExtBtnTips = function(self)
  self:HideBtnTips(self._wtExtArrangeBtn, self._wtDFTipsAnchor_2)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2431-2433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowSellBtnTips]
WarehouseWithTab_HD.ShowSellBtnTips = function(self)
  self:ShowBtnTips(self._wtSellBtn, self._wtDFTipsAnchor_4)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2434-2436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_HideSellBtnTips]
WarehouseWithTab_HD.HideSellBtnTips = function(self)
  self:HideBtnTips(self._wtSellBtn, self._wtDFTipsAnchor_4)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2438-2442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_ShowExtManagerBtnTips]
WarehouseWithTab_HD.ShowExtManagerBtnTips = function(self)
  local data = Module.Inventory.Config.Loc.ExtManagerBtnText
  self:_OnHovered(data, self._wtDFTipsAnchor)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2443-2446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_HideExtManagerBtnTips]
WarehouseWithTab_HD.HideExtManagerBtnTips = function(self)
  self:_OnUnhovered()
end

-- Original source @WarehouseWithTab_HD.lua, lines 2448-2458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnHovered]
WarehouseWithTab_HD.OnHovered = function(self, data, tipsAnchor)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, tipsAnchor)
    self.hoverHandle = nil
  end
  self.hoverHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {textContent = data}
    }
  }, tipsAnchor)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2460-2465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnUnhovered]
WarehouseWithTab_HD.OnUnhovered = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, tipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2469-2491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:RegisterExtManageNavGroup]
WarehouseWithTab_HD.RegisterExtManageNavGroup = function(self, bManagerMode)
  self:RemoveExtManageNavGroup()
  if not self._NavGroupExtManage then
    self._NavGroupExtManage = WidgetUtil.RegisterNavigationGroup(self._wtExtVerticalBox, self, "Hittest")
    if self._NavGroupExtManage then
      self._NavGroupExtManage:AddNavWidgetToArray(self._wtExtVerticalBox)
      self._NavGroupExtManage:SetScrollRecipient(self._wtDepositTabScrollBox)
      local ExtManageNavStrategy = self._NavGroupExtManage:GetOwnerNavStrategy()
      if ExtManageNavStrategy then
        ExtManageNavStrategy:SetHitPadding(2.0)
      end
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroupExtManage)
  end
  if bManagerMode then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2493-2501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:RemoveExtManageNavGroup]
WarehouseWithTab_HD.RemoveExtManageNavGroup = function(self)
  if self._NavGroupExtManage then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroupExtManage = nil
  end
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2503-2542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:RegisterArrangeNavGroup]
WarehouseWithTab_HD.RegisterArrangeNavGroup = function(self)
  if not IsHD() then
    return
  end
  self:RemoveArrangeNavGroup()
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtArrangeMode(true)
  end
  if not self._NavGroupArrange then
    local wtDFVerticalBox_0 = self:Wnd("DFVerticalBox_0", self)
    self._NavGroupArrange = WidgetUtil.RegisterNavigationGroup(wtDFVerticalBox_0, self, "Hittest")
  end
  if self._NavGroupArrange then
    local wtWHExpansionButton = self:Wnd("WBP_WarehouseExpansionButton_Pc", self)
    if wtWHExpansionButton then
      self._NavGroupArrange:AddNavWidgetToArray(wtWHExpansionButton)
    end
    self._NavGroupArrange:AddNavWidgetToArray(self._wtExtVerticalBox)
    if self._wtExtArrangeBtn:IsVisible() then
      self._NavGroupArrange:AddNavWidgetToArray(self._wtExtArrangeBtn)
    end
    self._NavGroupArrange:SetScrollRecipient(self._wtDepositTabScrollBox)
    self._NavGroupArrange:SetNavSelectorWidgetVisibility(true)
    self._NavGroupArrange:SetAutoUseRootGeometrySize(false)
    local ArrangeNavStrategy = self._NavGroupArrange:GetOwnerNavStrategy()
    if ArrangeNavStrategy then
      ArrangeNavStrategy:SetHitPadding(2.0)
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroupArrange)
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2544-2559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:RemoveArrangeNavGroup]
WarehouseWithTab_HD.RemoveArrangeNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroupArrange then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroupArrange = nil
  end
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtArrangeMode(false)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2562-2568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_fOnGamepadMoveBegin]
WarehouseWithTab_HD.fOnGamepadMoveBegin = function(self, self)
  loginfo("_fOnGamepadMoveBegin")
  if self._reorderableListComponent then
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2570-2587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_fOnGamepadMoveFinish]
WarehouseWithTab_HD.fOnGamepadMoveFinish = function(self, self, lastIndex, newIndex)
  loginfo("_fOnGamepadMoveFinish")
  local cellsInOrder = self._wtExtVerticalBox:GetAllChildren()
  for index, cell in ipairs(cellsInOrder) do
    self._cacheDepositTabChildren[index] = cell
  end
  self._curDepositTabIndex = newIndex + 1
  Server.InventoryServer:ShiftExtOrder(lastIndex, newIndex)
  Server.InventoryServer:DoChangeSortConfig()
  self:_UpdateInputSummay()
end

-- Original source @WarehouseWithTab_HD.lua, lines 2589-2593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_fOnGamepadMoveCancel]
WarehouseWithTab_HD.fOnGamepadMoveCancel = function(self, self)
  loginfo("_fOnGamepadMoveCancel")
  self:_UpdateInputSummay()
end

-- Original source @WarehouseWithTab_HD.lua, lines 2599-2601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_OnDepositTabMouseLeave]
WarehouseWithTab_HD.OnDepositTabMouseLeave = function(self, InInputSummary)
  self:_UpdateInputSummay(InInputSummary)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2603-2614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_UpdateInputSummay]
WarehouseWithTab_HD.UpdateInputSummay = function(self, InInputSummary)
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "EndManage",
    func = self._EndExtManagement,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  if InInputSummary then
    for key, value in pairs(InInputSummary) do
      table.insert(summaryList, value)
    end
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @WarehouseWithTab_HD.lua, lines 2616-2626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnInputTypeChanged]
WarehouseWithTab_HD.OnInputTypeChanged = function(self, CurInputType)
  if not IsHD() then
    return
  end
  if CurInputType ~= EGPInputType.Gamepad and self._extArrangePanel and self._extArrangePanel._HideExtManagerTips then
    self._extArrangePanel:_HideExtManagerTips()
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2629-2657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:AddExtArrangeNavGroup]
WarehouseWithTab_HD.AddExtArrangeNavGroup = function(self)
  if not IsHD() then
    return
  end
  self:RemoveExtArrangeNavGroup()
  if not self._extArrangeNavGroup then
    self._extArrangeNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtMainCanvas, self, "Hittest")
    if self._extArrangeNavGroup then
      self._extArrangeNavGroup:AddNavWidgetToArray(self._extArrangePanel._wtConfirmExtBtn)
      self._extArrangeNavGroup:AddNavWidgetToArray(self._extArrangePanel._wtSelectAllCheckbox)
      self._extArrangeNavGroup:AddNavWidgetToArray(self._extArrangePanel._wtExtSettingBtn)
      self._wtDepositTabScrollBox:SetScrollOffset(0)
      self._extArrangeNavGroup:AddNavWidgetToArray(self._wtMainDepositTab)
      local cellsInOrder = self._wtExtVerticalBox:GetAllChildren()
      if cellsInOrder then
        for index, cell in ipairs(cellsInOrder) do
          self._extArrangeNavGroup:AddNavWidgetToArray(cell)
        end
      end
      self._extArrangeNavGroup:SetAutoUseRootGeometrySize(false)
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._extArrangeNavGroup)
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2658-2672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:RemoveExtArrangeNavGroup]
WarehouseWithTab_HD.RemoveExtArrangeNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._extArrangeNavGroup then
    WidgetUtil.RemoveNavigationGroup(self._wtMainCanvas)
    self._extArrangeNavGroup = nil
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2675-2682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:OnFocusTab]
WarehouseWithTab_HD.OnFocusTab = function(self, bIsFocus)
  local _wtBG = self:Wnd("DFImage_479", UIButton)
  if bIsFocus then
    _wtBG:SetColorAndOpacity(FLinearColor(0.822786, 0.83077, 0.83077, 0.098039))
  else
    _wtBG:SetColorAndOpacity(FLinearColor(0.822786, 0.83077, 0.83077, 0.047059))
  end
end

-- Original source @WarehouseWithTab_HD.lua, lines 2685-2700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseWithTab_HD][string:_EnableInputTypeChangedHandle]
WarehouseWithTab_HD.EnableInputTypeChangedHandle = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._onNotifyInputTypeChangedHandle then
      self._onNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._InitDepositTabList, self))
    end
  elseif self._onNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._onNotifyInputTypeChangedHandle)
    self._onNotifyInputTypeChangedHandle = nil
  end
end

return WarehouseWithTab_HD
