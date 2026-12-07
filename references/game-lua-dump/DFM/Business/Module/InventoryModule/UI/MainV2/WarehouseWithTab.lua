-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab
-- Debug sources: @WarehouseWithTab.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseWithTab = {}

-- Original source @WarehouseWithTab.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnItemMove].<upvalue:log>
WarehouseWithTab.OnItemMove = function(...)
  loginfo("[WarehouseWithTab]", ...)
end

-- Original source @WarehouseWithTab.lua, lines 39-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:Ctor]
WarehouseWithTab.Ctor = function(self)
  self._bInExtArrangeMode = false
  self._bInExtManagementMode = false
  self._bIsCanInExtManagementMode = true
  self._bShowSellEntrance = true
  self._bShowExtManageExtrance = true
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
  self._bInReplaceExtMode = false
  self._wtMainCanvas = self:Wnd("wtMainCanvas", UIWidgetBase)
  self._wtWarehouse = self:Wnd("wtWarehouse", Warehouse)
  self._wtMaskPanel = self:Wnd("wtMaskPanel", UIWidgetBase)
  self._wtFilterPanel = self:Wnd("wtFilterPanel", UIWidgetBase)
  self._wtExtPanel = self:Wnd("wtExtPanel", UIWidgetBase)
  self._wtDepositTabScrollBox = self:Wnd("wtDepositTabScrollBox", UIWidgetBase)
  self._wtExtVerticalBox = self:Wnd("wtExtVerticalBox", UIWidgetBase)
  self._wtMainDepositTab = self:Wnd("ExpansionButton_Freeze", UIWidgetBase)
  self._wtSubBtnsPanel = self:Wnd("wtSubBtnsPanel", UIWidgetBase)
  self._wtExtArrangeBtn = self:Wnd("wtExtArrangeBtn", DFCommonButtonOnly)
  self._wtExtArrangeBtn:Event("OnClicked", self._OnExtArrangeBtnPress, self)
  self._wtSellBtn = self:Wnd("wtSellBtn", DFCommonButtonOnly)
  self._wtSellBtn:Event("OnClicked", self._OnSellBtnClicked, self)
  self._sellSubPanel = nil
  self._slotSellSubSlot = self:Wnd("Slot_Warehouse_SellSub", UIWidgetBase)
  self._slotSellSubSlot:Collapsed()
  self._wtExtManageBtn = self:Wnd("wtExtManageBtn", UIButton)
  self._wtExtManageBtn:Event("OnClicked", self._OnExtManageBtnClick, self)
  self._wtExtLvlUpHint = self:Wnd("wtExtLvlUpHint", UIWidgetBase)
  self._extArrangePanel = nil
  self._slotExtArrange = self:Wnd("Slot_Warehouse_ExtArrange", UIWidgetBase)
  self._slotExtArrange:Collapsed()
  self._wtMaskImg = self:Wnd("wtMaskImg", UIImage)
  self._wtMaskImg:Event("OnMouseButtonDownEvent", self._OnMaskImgClicked, self)
  self._wtWishListBtn = self:Wnd("wtWishListBtn", DFCommonButtonOnly)
  self._wtWishListBtn:Event("OnClicked", self._OnCollectionHallBtnClicked, self)
  self._wtWishListBtn:Hidden()
  self._wtExtManagePanel = self:Wnd("wtExtManagePanel", UIWidgetBase)
  self.wtDFImage = self:Wnd("wtBgImage", UIImage)
end

-- Original source @WarehouseWithTab.lua, lines 138-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:OnOpen]
WarehouseWithTab.OnOpen = function(self)
  log("OnOpen")
end

-- Original source @WarehouseWithTab.lua, lines 143-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:OnClose]
WarehouseWithTab.OnClose = function(self)
  Timer.CancelDelay(self._filterAnimHandle)
  self._filterAnimHandle = nil
  Timer.CancelDelay(self._delayScrollToItemHandle)
  self._delayScrollToItemHandle = nil
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._OnGlobalTouchUp, self)
end

-- Original source @WarehouseWithTab.lua, lines 151-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:OnShowBegin]
WarehouseWithTab.OnShowBegin = function(self)
  self:_RefreshSellBtnReddot()
  if ItemOperaTool.bInSettlement then
    self:_InitDepositTabList()
  end
end

-- Original source @WarehouseWithTab.lua, lines 161-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:OnShow]
WarehouseWithTab.OnShow = function(self)
  logerror("WarehouseWithTab:OnShow")
  if not ItemOperaTool.bInSettlement then
    self:_InitDepositTabList()
  end
  self._wtSubBtnsPanel:SelfHitTestInvisible()
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMoveBatch, self._OnItemMoveBatch, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostSortMultiPos, self._OnPostSortMultiPos, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtNotifyExtOrderChanged, self._OnNotifyExtOrderChanged, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtPostItemMultiSelected, self._OnPostItemMultiSelected, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtInventoryFetchFinished, self._OnCancelSellBtnClick, self)
  self:AddLuaEvent(InventoryConfig.Events.evtJumpToExtSlot, self._SelectDepositTab, self)
  self:AddLuaEvent(InventoryConfig.Events.evtSaveExpansionNum, self._SaveExpansionNum, self)
  self:AddLuaEvent(InventoryConfig.Events.evtCompareExpansionNum, self._CompareExpansionNum, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtArrangeFaild, self._WarehouseArrangeFaild, self)
  self:AddLuaEvent(InventoryConfig.Events.evtPopWindowStageChange, self.OnPopWindowStageChange, self)
  self:AddLuaEvent(Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Warehouse, self._BlackSiteUpgradeSuccess, self)
  self:AddLuaEvent(InventoryConfig.Events.evtSaleCompleted, self._CancelSell, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterReplaceExtPanel, self._SetExtReplaceMode, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtExtensionBoxRes, self._OnExtensionBoxRes, self)
  if Server.InventoryServer:GetSortEveryEnter() then
    self:AutoArrangeWarehouse()
  end
  if DFHD_LUA == 1 then
  else
    self:AddLuaEvent(InventoryConfig.Events.evtAutoScrollVisible, self._AutoScrollVisible, self)
  end
  Facade.UIManager:PreloadPermanentUIAsset(UIName2ID.DragItemPreview)
  self:SetLonger(false)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._OnGlobalTouchUp, self)
end

-- Original source @WarehouseWithTab.lua, lines 209-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:OnHide]
WarehouseWithTab.OnHide = function(self)
  logerror("WarehouseWithTab:OnHide")
  self:_CancelSell()
  self:_CancelExtArrange()
  self:_EndExtManagement()
  self:_HideTopHint()
  self:_EndExtReplace()
  self:RemoveAllLuaEvent()
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._OnGlobalTouchUp, self)
end

-- Original source @WarehouseWithTab.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnGlobalDragStart]
WarehouseWithTab.OnGlobalDragStart = function(self)
  self._wtSubBtnsPanel:Collapsed()
end

-- Original source @WarehouseWithTab.lua, lines 230-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnGlobalDragStop]
WarehouseWithTab.OnGlobalDragStop = function(self)
  if not self._bInExtManagementMode and Module.CommonWidget:GetItemOperMode() ~= EItemOperaMode.SellMode then
    self._wtSubBtnsPanel:SelfHitTestInvisible()
  end
end

-- Original source @WarehouseWithTab.lua, lines 236-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_AutoScrollVisible]
WarehouseWithTab.AutoScrollVisible = function(self, bDirection, bVisible)
  if ItemOperaTool.bInSettlement then
    return
  end
  if not bDirection then
    if bVisible then
      self._wtSubBtnsPanel:SelfHitTestInvisible()
    else
      self._wtSubBtnsPanel:Collapsed()
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 249-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnGlobalTouchUp]
WarehouseWithTab.OnGlobalTouchUp = function(self)
  if self._bShouldFoldFilterTab then
    self._bShouldFoldFilterTab = false
  end
end

-- Original source @WarehouseWithTab.lua, lines 263-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:PlayInAnim]
WarehouseWithTab.PlayInAnim = function(self)
end

-- Original source @WarehouseWithTab.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:GetCurrentShowDepositId]
WarehouseWithTab.GetCurrentShowDepositId = function(self)
  return self._wtWarehouse:GetCurrentShowDepositId()
end

-- Original source @WarehouseWithTab.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:GetWarehouseWidget]
WarehouseWithTab.GetWarehouseWidget = function(self)
  return self._wtWarehouse
end

-- Original source @WarehouseWithTab.lua, lines 276-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowFilterBtn]
WarehouseWithTab.ShowFilterBtn = function(self, bShow)
  if bShow then
    self._wtFilterBtn:Visible()
  else
    self._wtFilterBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 283-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowSellExtrance]
WarehouseWithTab.ShowSellExtrance = function(self, bShow)
  self._bShowSellEntrance = bShow
  self:_UpdateSellBtnVisibility(bShow)
end

-- Original source @WarehouseWithTab.lua, lines 289-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowExtManageExtrance]
WarehouseWithTab.ShowExtManageExtrance = function(self, bShow)
  self._bShowExtManageExtrance = bShow
  if bShow then
    self._wtExtManageBtn:Visible()
  else
    self._wtExtManageBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 299-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowExtArrangeBtn]
WarehouseWithTab.ShowExtArrangeBtn = function(self, bShow)
  if bShow and self._wtWarehouse:IsInGridMode() then
    self._wtExtArrangeBtn:Visible()
  else
    self._wtExtArrangeBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 307-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowCollectionInBtn]
WarehouseWithTab.ShowCollectionInBtn = function(self, bShow)
  if bShow then
    self._wtCollectionInBtn:Visible()
  else
    self._wtCollectionInBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 315-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowWishListBtn]
WarehouseWithTab.ShowWishListBtn = function(self, bShow)
  if bShow then
    self._wtWishListBtn:Visible()
  else
    self._wtWishListBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 323-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_UpdateSellBtnVisibility]
WarehouseWithTab.UpdateSellBtnVisibility = function(self, bShow)
  if bShow and self._bShowSellEntrance and self._wtWarehouse:IsInGridMode() then
    self._wtSellBtn:Visible()
  else
    self._wtSellBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 331-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:SetShowCurNumDeposit]
WarehouseWithTab.SetShowCurNumDeposit = function(self, bShowCurNum)
  self._bShowCurNumDeposit = bShowCurNum
  self:_InitDepositTabList()
end

-- Original source @WarehouseWithTab.lua, lines 336-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:SetExtManagerCellInfo]
WarehouseWithTab.SetExtManagerCellInfo = function(self, extSubPanel, bShow, index)
  extSubPanel:BindCellSelectionChangedCallback(self._OnExtCellSelectionChanged, self)
  extSubPanel:BindEndManageCallback(self._OnEndManage, self)
  extSubPanel:MarkAsOpen(bShow)
  if bShow then
    extSubPanel:InitWarehouseExtList(index, false)
  end
end

-- Original source @WarehouseWithTab.lua, lines 345-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:BackToWarehouse]
WarehouseWithTab.BackToWarehouse = function(self)
  local extSubPanelParam = Module.Inventory.Field:GetIsInExtSubPanel()
  if extSubPanelParam.bInExtSubPanel then
    self:_StartExtManagement()
    Facade.UIManager:AsyncShowUI(UIName2ID.NewExtSelectionWindow, nil, nil, extSubPanelParam.index)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.NewExtSelectionWindow, nil, nil, extSubPanelParam.index)
  end
end

-- Original source @WarehouseWithTab.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_BlackSiteUpgradeSuccess]
WarehouseWithTab.BlackSiteUpgradeSuccess = function(self)
  self:_InitDepositTabList()
end

-- Original source @WarehouseWithTab.lua, lines 360-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:SetCollectionBtnPanel]
WarehouseWithTab.SetCollectionBtnPanel = function(self, bInCollectionRoom)
  if bInCollectionRoom then
    self._wtWishListBtn:Collapsed()
    self._wtExtManageBtn:Collapsed()
    self._wtSellBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 368-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:SetSettlementBtnPanel]
WarehouseWithTab.SetSettlementBtnPanel = function(self, bInSettlement)
  if bInSettlement then
    self._wtWishListBtn:Collapsed()
    self._wtExtManageBtn:Collapsed()
    self._wtSellBtn:Collapsed()
    self._wtExtArrangeBtn:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 378-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:ShowExtArrangePanel]
WarehouseWithTab.ShowExtArrangePanel = function(self, bShow)
  loginfo("WarehouseWithTab:ShowExtArrangePanel")
  self._wtSubBtnsPanel:SetVisibility(bShow and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
end

-- Original source @WarehouseWithTab.lua, lines 383-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:SetBtnsWidth]
WarehouseWithTab.SetBtnsWidth = function(self, width)
  if self._wtWishListBtn.Slot and self._wtWishListBtn.Slot.GetOffsets then
    local offsets = self._wtWishListBtn.Slot:GetOffsets()
    offsets.Right = width
    self._wtWishListBtn.Slot:SetOffsets(offsets)
  end
  if self._wtExtArrangeBtn.Slot and self._wtExtArrangeBtn.Slot.GetOffsets then
    local offsets = self._wtExtArrangeBtn.Slot:GetOffsets()
    offsets.Right = width
    self._wtExtArrangeBtn.Slot:SetOffsets(offsets)
  end
  if self._wtSellBtn.Slot and self._wtSellBtn.Slot.GetOffsets then
    local offsets = self._wtSellBtn.Slot:GetOffsets()
    offsets.Right = width
    self._wtSellBtn.Slot:SetOffsets(offsets)
  end
end

-- Original source @WarehouseWithTab.lua, lines 407-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_ResetDepositTabScrollBox]
WarehouseWithTab.ResetDepositTabScrollBox = function(self)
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
    childWidget:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 430-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_GetOrCreateDepositTabItem]
WarehouseWithTab.GetOrCreateDepositTabItem = function(self, idx)
  if idx <= #self._cacheDepositTabChildren then
    local childWidget = self._cacheDepositTabChildren[idx]
    childWidget:Visible()
    return childWidget
  end
  local childWidget
  if InventoryConfig.bEnableWarehouseDepositTabPool then
    childWidget = Module.Inventory:ObtainWarehouseDepositTabFromPool()
    self._wtExtVerticalBox:AddChild(childWidget)
  else
    local newTabWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseDepositTab, self._wtExtVerticalBox)
    childWidget = getfromweak(newTabWeakIns)
  end
  if childWidget then
    self._cacheDepositTabChildren[idx] = childWidget
  end
  return childWidget
end

-- Original source @WarehouseWithTab.lua, lines 454-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_InitDepositTabList]
WarehouseWithTab.InitDepositTabList = function(self, targetSelectTabIndex)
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
      newTab:SetCppValue("bPreciseClick", true)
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

-- Original source @WarehouseWithTab.lua, lines 522-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnDepositTabClicked]
WarehouseWithTab.OnDepositTabClicked = function(self, index)
  if self._bInExtArrangeMode then
    self:_OnDepositTabClicked_ExtArrangeMode(index)
  elseif self._bInReplaceExtMode then
    self:_OnDepositTabClicked_ReplaceExtMode(index)
  else
    self:_OnDepositTabClicked_Normal(index)
  end
end

-- Original source @WarehouseWithTab.lua, lines 532-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnDepositTabClicked_Normal]
WarehouseWithTab.OnDepositTabClicked_Normal = function(self, index)
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  local bHaveVipExt = Server.InventoryServer:IsHaveVipExt()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHTab)
  if index <= 0 or index > maxDepositNum then
    return
  end
  if index <= curDepositNum then
    self:_SelectDepositTab(index)
    self._curDepositIndex = index
  elseif index <= curDepositNum + availableDepositNum then
    Facade.UIManager:AsyncShowUI(UIName2ID.NewExtSelectionWindow, nil, nil, index)
  elseif not bHaveVipExt and index == curDepositNum + availableDepositNum + 1 then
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

-- Original source @WarehouseWithTab.lua, lines 565-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnDepositTabClicked_ExtArrangeMode]
WarehouseWithTab.OnDepositTabClicked_ExtArrangeMode = function(self, index)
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

-- Original source @WarehouseWithTab.lua, lines 580-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnDepositTabClicked_ReplaceExtMode]
WarehouseWithTab.OnDepositTabClicked_ReplaceExtMode = function(self, index)
  if index == 1 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.MainExtCantReplace)
    return
  end
  local extSlot = Server.InventoryServer:GetExtSlotByIndex(index)
  if InventoryLogic.StartExtItemReplacementInvalidation(self._extItem2Replace, extSlot, true) then
    InventoryConfig.Events.evtEnterReplaceExtPanel:Invoke(false)
  end
end

-- Original source @WarehouseWithTab.lua, lines 591-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_SelectDepositTab]
WarehouseWithTab.SelectDepositTab = function(self, index, item)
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
end

-- Original source @WarehouseWithTab.lua, lines 615-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_SetMultiSelected]
WarehouseWithTab.SetMultiSelected = function(self, index, bForceMultiSelected)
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

-- Original source @WarehouseWithTab.lua, lines 628-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_PostRefreshTabMultiSelected]
WarehouseWithTab.PostRefreshTabMultiSelected = function(self)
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

-- Original source @WarehouseWithTab.lua, lines 655-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnDragStayCallback]
WarehouseWithTab.OnDragStayCallback = function(self, index)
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

-- Original source @WarehouseWithTab.lua, lines 702-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnTabLongPressedCallback]
WarehouseWithTab.OnTabLongPressedCallback = function(self, index)
  if self._bIsCanInExtManagementMode and not ItemOperaTool.bInSettlement and not Module.CommonWidget:IsAuctionMode() and not ItemOperaTool.CheckIsDIYCabinetPanel() and not ItemOperaTool.CheckIsWeaponRackPanel() then
    self:_StartExtManagement(index)
  end
end

-- Original source @WarehouseWithTab.lua, lines 711-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnFilterTabClicked]
WarehouseWithTab.OnFilterTabClicked = function(self, mainIndex, subIndex, component)
  log("OnFilterTabClicked", mainIndex, subIndex, component)
  local selectedTab = component:GetMainTab(mainIndex)
  local sortClassId = selectedTab:GetSortClassId()
  self._curFilterMode = sortClassId
  self._wtWarehouse:ShowInListMode(sortClassId)
  if self._filterTabCallback and self._filterTabIns then
    self._filterTabCallback(self._filterTabIns, self._curFilterMode)
  end
end

-- Original source @WarehouseWithTab.lua, lines 725-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_RefreshFilterTabStatus]
WarehouseWithTab.RefreshFilterTabStatus = function(self)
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

-- Original source @WarehouseWithTab.lua, lines 751-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnCollectionHallBtnVisible]
WarehouseWithTab.OnCollectionHallBtnVisible = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() and not Module.CommonWidget:IsAuctionMode() and ItemOperaTool.CheckIsWarehouseMainPanel() and not ItemOperaTool.CheckRunSolChallengeMode() then
    local deviceData = Module.BlackSite:GetDeviceData(EBlackSiteDeviceName2Id.CollectionRoom)
    if deviceData and deviceData:GetLevel() ~= 0 then
      self._wtWishListBtn:Visible()
    else
      self._wtWishListBtn:Hidden()
    end
  else
    self._wtWishListBtn:Hidden()
  end
end

-- Original source @WarehouseWithTab.lua, lines 770-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_SetCollectionRoomBtnInteraction]
WarehouseWithTab.SetCollectionRoomBtnInteraction = function(self, bInteractive)
  self._wtWishListBtn:Hidden()
end

-- Original source @WarehouseWithTab.lua, lines 788-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtManageBtnClick]
WarehouseWithTab.OnExtManageBtnClick = function(self)
  if self._bInExtManagementMode then
    self:_EndExtManagement()
  elseif self._bInReplaceExtMode then
    self:_SetExtReplaceMode(not self._bInReplaceExtMode)
  else
    self:_StartExtManagement()
  end
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @WarehouseWithTab.lua, lines 800-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_CheckExtLvlUpHintShouldShow]
WarehouseWithTab.CheckExtLvlUpHintShouldShow = function(self)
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

-- Original source @WarehouseWithTab.lua, lines 860-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_StartExtManagement]
WarehouseWithTab.StartExtManagement = function(self, targetSelectTabIndex)
  if self._bInExtManagementMode then
    return
  end
  Module.ItemDetail:CloseItemDetailPanel()
  self._bInExtManagementMode = true
  self:SetLonger(true)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtManagerMode(true)
  end

  local function fOnDragStart(cell)
    logerror("SunBillowsTestLeftIn")
    cell:PlayLeftInAnim()
    Module.CommonBar:SetTopBarVisible(false)
    cell:SetDepositIsOperating(true)
    self._wtExtManageBtn:HitTestInvisible()
    self:_HideAllRemoveBtn(true)
  end

  local function fOnDragStop(cell)
    logerror("SunBillowsTestLeftOut")
    cell:PlayLeftOutAnim()
    Module.CommonBar:SetTopBarVisible(true)
    cell:SetDepositIsOperating(false)
    self._wtExtManageBtn:Visible()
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

  local params = {
    verticalBox = self._wtExtVerticalBox,
    dragDelay = WarehouseWithTab.SUB_CELL_DRAG_DELAY,
    fOnDragStart = fOnDragStart,
    fOnDragStop = fOnDragStop,
    fOnSwapPosEachStep = fOnSwapPosEachStep,
    fOnShiftPosFinally = fOnShiftPosFinally
  }
  self._reorderableListComponent = Module.CommonWidget:InitReorderableList(params)
  local minLimit = 1
  local maxLimit = Server.InventoryServer:GetCurDepositSlotNum() - 1
  self._reorderableListComponent:SetLimit(minLimit, maxLimit)
  self._wtExtArrangeBtn:HitTestInvisible()
  self._wtSellBtn:HitTestInvisible()
  self._wtWarehouse:HitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(false)
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(true, true)
  self:OnEnterASMOperation(true)
end

-- Original source @WarehouseWithTab.lua, lines 931-939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_HideAllRemoveBtn]
WarehouseWithTab.HideAllRemoveBtn = function(self, bHide)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    if warehouseTab:GetVisibility() == ESlateVisibility.Collapsed then
      return
    end
    warehouseTab:SetRemoveBtnVisible(not bHide)
    warehouseTab:SetVisibility(bHide and ESlateVisibility.HitTestInvisible or ESlateVisibility.Visible)
  end
end

-- Original source @WarehouseWithTab.lua, lines 941-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_EndExtManagement]
WarehouseWithTab.EndExtManagement = function(self)
  if not self._bInExtManagementMode then
    return
  end
  self._bInExtManagementMode = false
  Module.CommonBar:SetTopBarVisible(true)
  self._wtWarehouse:SelfHitTestInvisible()
  self:SetLonger(false)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    if warehouseTab:GetDepositIsOperating() then
      warehouseTab:SetRenderTranslation(FVector2D.ZeroVector)
      warehouseTab:PlayLeftOutAnim()
      warehouseTab:SetDepositIsOperating(false)
    end
    warehouseTab:SetInExtManagerMode(false)
  end
  self._wtExtArrangeBtn:SelfHitTestInvisible()
  self._wtSellBtn:SelfHitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(true)
  self:_SelectDepositTab(self._curDepositIndex)
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(false)
  self:OnEnterASMOperation(false)
end

-- Original source @WarehouseWithTab.lua, lines 970-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_SetExtReplaceMode]
WarehouseWithTab.SetExtReplaceMode = function(self, bInReplaceExtMode, ext2Replace)
  self:SetLonger(bInReplaceExtMode)
  if bInReplaceExtMode then
    self:_StartExtReplace(ext2Replace)
    self._extItem2Replace = ext2Replace
  else
    self:_EndExtReplace()
  end
end

-- Original source @WarehouseWithTab.lua, lines 980-996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_StartExtReplace]
WarehouseWithTab.StartExtReplace = function(self, ext2Replace)
  if self._bInReplaceExtMode then
    return
  end
  self._bInReplaceExtMode = true
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtReplaceMode(true, ext2Replace)
  end
  self._wtExtArrangeBtn:HitTestInvisible()
  self._wtSellBtn:HitTestInvisible()
  self._wtWarehouse:HitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(false)
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(true, false)
end

-- Original source @WarehouseWithTab.lua, lines 998-1015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_EndExtReplace]
WarehouseWithTab.EndExtReplace = function(self)
  if not self._bInReplaceExtMode then
    return
  end
  self._bInReplaceExtMode = false
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInExtReplaceMode(false)
  end
  self._wtExtArrangeBtn:SelfHitTestInvisible()
  self._wtSellBtn:SelfHitTestInvisible()
  self._wtWarehouse:SelfHitTestInvisible()
  self:_SetCollectionRoomBtnInteraction(true)
  self:SetLonger(false)
  self:_SelectDepositTab(self._curDepositIndex)
  InventoryConfig.Events.evtEnterExtManageMode:Invoke(false)
end

-- Original source @WarehouseWithTab.lua, lines 1017-1029.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtCellSelectionChanged]
WarehouseWithTab.OnExtCellSelectionChanged = function(self, index)
  if index == 0 then
    self._wtMainCanvas:Hidden()
  else
    self._wtMainCanvas:HitTestInvisible()
    local depositId = Server.InventoryServer:GetDepositIdByIndex(index)
    if depositId ~= ESlotType.None then
      self._wtWarehouse:ShowInGridMode(depositId)
    else
    end
    self._curDepositIndex = index
  end
end

-- Original source @WarehouseWithTab.lua, lines 1031-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnEndManage]
WarehouseWithTab.OnEndManage = function(self)
  self:_EndExtManagement()
end

-- Original source @WarehouseWithTab.lua, lines 1041-1065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_InitStartupMultiSelectIndexs]
WarehouseWithTab.InitStartupMultiSelectIndexs = function(self)
  self._curMultiTabIndexs = {}
  local bFirst = Facade.ConfigManager:GetUserBoolean(WarehouseWithTab.LAST_SELECT_INDEXS_KEY_NOT_FIRST, true)
  if bFirst then
    Facade.ConfigManager:SetUserBoolean(WarehouseWithTab.LAST_SELECT_INDEXS_KEY_NOT_FIRST, false)
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    for i, warehouseTab in ipairs(self._allDepositTabs) do
      local tabIndex = warehouseTab:GetTabIndex()
      if curDepositNum >= tabIndex then
        self._curMultiTabIndexs[i] = true
      end
    end
  else
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    local lastSelectIndexs = Facade.ConfigManager:GetUserArray(WarehouseWithTab.LAST_SELECT_INDEXS_KEY, {})
    for _, index in ipairs(lastSelectIndexs) do
      if index <= curDepositNum then
        self._curMultiTabIndexs[index] = true
      end
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 1067-1076.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_SaveMultiSelectIndexs]
WarehouseWithTab.SaveMultiSelectIndexs = function(self)
  local lastSelectIndexs = {}
  for index, value in pairs(self._curMultiTabIndexs) do
    if value then
      table.insert(lastSelectIndexs, index)
    end
  end
  Facade.ConfigManager:SetUserArray(WarehouseWithTab.LAST_SELECT_INDEXS_KEY, lastSelectIndexs)
  Facade.ConfigManager:Flush()
end

-- Original source @WarehouseWithTab.lua, lines 1079-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtArrangeBtnPress]
WarehouseWithTab.OnExtArrangeBtnPress = function(self)
  Module.Inventory.Config.Events.evtWareHouseWithTabExtArrangeBtnPressed:Invoke()
  if handle then
    Timer.CancelDelay(handle)
    handle = nil
    self:_OnExtArrangeBtnDoubleClick()
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHArrange)
    handle = Timer.DelayCall(0.2, self._OnExtArrangeBtnPress_DelayCheck, self)
  end
end

-- Original source @WarehouseWithTab.lua, lines 1094-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtArrangeBtnPress_DelayCheck]
WarehouseWithTab.OnExtArrangeBtnPress_DelayCheck = function(self)
  Timer.CancelDelay(handle)
  handle = nil
  self:_OnExtArrangeBtnClick()
end

-- Original source @WarehouseWithTab.lua, lines 1103-1105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtArrangeBtnDoubleClick]
WarehouseWithTab.OnExtArrangeBtnDoubleClick = function(self)
  Server.InventoryServer:DoSortSlots({
    self:GetCurrentShowDepositId()
  })
end

-- Original source @WarehouseWithTab.lua, lines 1108-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtArrangeBtnClick]
WarehouseWithTab.OnExtArrangeBtnClick = function(self)
  if self._bInExtArrangeMode then
    self:_CancelExtArrange()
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

-- Original source @WarehouseWithTab.lua, lines 1141-1187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_StartExtArrange]
WarehouseWithTab.StartExtArrange = function(self)
  if self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = true
  self._bIsCanInExtManagementMode = false
  self:_CancelSell()
  self:SetLonger(true)
  Module.CommonBar:SetCurrencyVisible(false)
  if not self._extArrangePanel then
    local arrangePanelWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseExtSub, self._slotExtArrange)
    local arrangeSubPanel = getfromweak(arrangePanelWeakIns)
    if arrangeSubPanel then
      self._extArrangePanel = arrangeSubPanel
      arrangeSubPanel:BindConfirmBtnCallBack(self._OnConfirmExtArrangeBtnClicked, self)
      arrangeSubPanel:BindCancelBtnCallBack(self._CancelExtArrange, self)
      arrangeSubPanel:BindSelectAllCheckBoxCallBack(self._IsSelectAllDeposit, self)
    end
  end
  self._slotExtArrange:SelfHitTestInvisible()
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(true)
  self:OnEnterASMOperation(true)
  self._wtSellBtn:Collapsed()
  self._wtExtArrangeBtn:Collapsed()
  self._wtExtManageBtn:Collapsed()
  self:_SetCollectionRoomBtnInteraction(false)
  self._wtWarehouse:HitTestInvisible()
  self._wtWarehouse:SetJumpPanelInteraction(false)
  self:_InitStartupMultiSelectIndexs()
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(true)
    if self._curMultiTabIndexs[i] then
      self:_SetMultiSelected(i, true)
    end
  end
  self:_PostRefreshTabMultiSelected()
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @WarehouseWithTab.lua, lines 1189-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_CancelExtArrange]
WarehouseWithTab.CancelExtArrange = function(self)
  if not self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = false
  self._bIsCanInExtManagementMode = true
  self:_SaveMultiSelectIndexs()
  self:SetLonger(false)
  Module.CommonBar:SetCurrencyVisible(true)
  self._slotExtArrange:Collapsed()
  self._wtSellBtn:SelfHitTestInvisible()
  self._wtExtArrangeBtn:SelfHitTestInvisible()
  self._wtExtManageBtn:Visible()
  self:_SetCollectionRoomBtnInteraction(true)
  self._wtWarehouse:SelfHitTestInvisible()
  self._wtWarehouse:SetJumpPanelInteraction(true)
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(false)
  self:OnEnterASMOperation(false)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(false)
    if i == self._curDepositTabIndex then
      warehouseTab:SetSelected(true)
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 1221-1265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_StartExtArrangeInAuction]
WarehouseWithTab.StartExtArrangeInAuction = function(self)
  if self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = true
  self._bIsCanInExtManagementMode = false
  self:_CancelSell()
  self:SetLonger(true)
  self:SetArrange(true)
  if not self._extArrangePanel then
    local arrangePanelWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseExtSub, self._slotExtArrange)
    local arrangeSubPanel = getfromweak(arrangePanelWeakIns)
    if arrangeSubPanel then
      self._extArrangePanel = arrangeSubPanel
      arrangeSubPanel:BindConfirmBtnCallBack(self._OnConfirmExtArrangeBtnClicked, self)
      arrangeSubPanel:BindCancelBtnCallBack(self._CancelExtArrangeInAuction, self)
      arrangeSubPanel:BindSelectAllCheckBoxCallBack(self._IsSelectAllDeposit, self)
      arrangeSubPanel:SetTipsPanel(false)
      arrangeSubPanel:SetSettingBtn(false)
    end
  end
  self._slotExtArrange:SelfHitTestInvisible()
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(true)
  self._wtSellBtn:Collapsed()
  self._wtExtArrangeBtn:Collapsed()
  self._wtExtManageBtn:Collapsed()
  self:_SetCollectionRoomBtnInteraction(false)
  self._wtWarehouse:HitTestInvisible()
  self._wtWarehouse:SetJumpPanelInteraction(false)
  self:_InitStartupMultiSelectIndexs()
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(true)
    if self._curMultiTabIndexs[i] then
      self:_SetMultiSelected(i, true)
    end
  end
  self:_PostRefreshTabMultiSelected()
end

-- Original source @WarehouseWithTab.lua, lines 1267-1293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_CancelExtArrangeInAuction]
WarehouseWithTab.CancelExtArrangeInAuction = function(self)
  if not self._bInExtArrangeMode then
    return
  end
  self._bInExtArrangeMode = false
  self._bIsCanInExtManagementMode = true
  self:_SaveMultiSelectIndexs()
  self:SetLonger(false)
  self:SetArrange(false)
  self._slotExtArrange:Collapsed()
  self._wtExtArrangeBtn:Visible()
  self:_SetCollectionRoomBtnInteraction(true)
  self._wtWarehouse:SelfHitTestInvisible()
  self._wtWarehouse:SetJumpPanelInteraction(true)
  InventoryConfig.Events.evtEnterExtArrangeMode:Invoke(false)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInMultiMode(false)
    if i == self._curDepositTabIndex then
      warehouseTab:SetSelected(true)
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 1295-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnConfirmExtArrangeBtnClicked]
WarehouseWithTab.OnConfirmExtArrangeBtnClicked = function(self)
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

-- Original source @WarehouseWithTab.lua, lines 1320-1329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OpenExtSettingTips]
WarehouseWithTab.OpenExtSettingTips = function(self)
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

-- Original source @WarehouseWithTab.lua, lines 1331-1334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnArrangeSettingBtnClicked]
WarehouseWithTab.OnArrangeSettingBtnClicked = function(self)
  Module.SystemSetting:ShowSystemSettingMainView(Module.SystemSetting.Config.ESystemSettingPanel.SystemSetting, true)
end

-- Original source @WarehouseWithTab.lua, lines 1336-1339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnMaskImgClicked]
WarehouseWithTab.OnMaskImgClicked = function(self)
  self:_CancelExtArrange()
  return {}
end

-- Original source @WarehouseWithTab.lua, lines 1341-1347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnWishListBtnClicked]
WarehouseWithTab.OnWishListBtnClicked = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Facade.UIManager:AsyncShowUI(UIName2ID.WishPopView)
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.TheCurrentPageCannotOpenTheFavoritesList)
  end
end

-- Original source @WarehouseWithTab.lua, lines 1354-1368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnFilterScrolled]
WarehouseWithTab.OnFilterScrolled = function(self, finalOffset)
  local firstFilterTab = #self._filterTabs > 0 and self._filterTabs[1] or nil
  if firstFilterTab then
    local firstTabGeometry = firstFilterTab:GetCachedGeometry()
    local topLeftAbsPos = firstTabGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.TOP_LEFT_VECTOR)
    local filterScrollBoxGeometry = self._wtFilterScrollBox:GetCachedGeometry()
    local topLeftLocalPos = filterScrollBoxGeometry:AbsoluteToLocal(topLeftAbsPos)
    if topLeftLocalPos.Y > WarehouseWithTab.FILTER_TAB_FOLD_THRESHOLD then
      self._bShouldFoldFilterTab = true
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 1370-1396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnFilterBtnClicked]
WarehouseWithTab.OnFilterBtnClicked = function(self, bIsChecked)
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

-- Original source @WarehouseWithTab.lua, lines 1398-1415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_PlayFilterAnim]
WarehouseWithTab.PlayFilterAnim = function(self, bForward)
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

-- Original source @WarehouseWithTab.lua, lines 1417-1450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnSellBtnClicked]
WarehouseWithTab.OnSellBtnClicked = function(self, bForceEnterSellMode)
  local bInSellMode = Module.CommonWidget:GetIsItemSellMode()
  logerror("WarehouseWithTab:_OnSellBtnClicked", bForceEnterSellMode, bInSellMode)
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

-- Original source @WarehouseWithTab.lua, lines 1452-1454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:CheckSellBox]
WarehouseWithTab.CheckSellBox = function(self, bIsChecked)
  self:_OnSellBtnClicked(bIsChecked)
end

-- Original source @WarehouseWithTab.lua, lines 1456-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_StartSell]
WarehouseWithTab.StartSell = function(self)
  if Module.CommonWidget:GetItemOperMode() == EItemOperaMode.SellMode then
    return
  end
  Module.CommonWidget:SetItemOperMode(EItemOperaMode.SellMode)
  self._bIsCanInExtManagementMode = false
  self._mapCurrency2SellPrice = {}
  self._sameItemNum = {}
  self._otherSameItems = {}
  self:PlayWidgetAnim(self.SellSubPanel_Anim_in)
  InventoryConfig.Events.evtEnterSellMode:Invoke(true)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    if warehouseTab then
      warehouseTab:SetInSellMode(true)
    else
      loginfo("WarehouseDepositTab is nil, please check")
      return
    end
  end
  self._wtWarehouse:SetInMultiSellMode(true)
  self._wtExtArrangeBtn:Collapsed()
  self._wtSellBtn:Collapsed()
  self._wtExtManageBtn:Collapsed()
  self:_SetCollectionRoomBtnInteraction(false)
  self._wtWarehouse:SetJumpPanelInteraction(false)
  Module.ItemDetail:CloseItemDetailPanel()
  self:_ShowSelectExpiredItemHint()
end

-- Original source @WarehouseWithTab.lua, lines 1509-1541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_CancelSell]
WarehouseWithTab.CancelSell = function(self)
  logerror("WarehouseWithTab:_CancelSell", Module.CommonWidget:GetItemOperMode())
  if Module.CommonWidget:GetItemOperMode() ~= EItemOperaMode.SellMode and Module.CommonWidget:GetItemOperMode() == EItemOperaMode.Default then
    return
  end
  self._bIsCanInExtManagementMode = true
  Module.CommonWidget:SetItemOperMode(EItemOperaMode.Default)
  self._mapCurrency2SellPrice = {}
  self._sameItemNum = {}
  self._otherSameItems = {}
  InventoryConfig.Events.evtEnterSellMode:Invoke(false)
  for i, warehouseTab in ipairs(self._allDepositTabs) do
    warehouseTab:SetInSellMode(false)
  end
  self._wtWarehouse:SetInMultiSellMode(false)
  self._wtExtArrangeBtn:SelfHitTestInvisible()
  self._wtSellBtn:SelfHitTestInvisible()
  self._wtExtManageBtn:Visible()
  self:_SetCollectionRoomBtnInteraction(true)
  self._wtWarehouse:SetJumpPanelInteraction(true)
  self:_HideTopHint()
end

-- Original source @WarehouseWithTab.lua, lines 1543-1560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_RefreshSellPrices]
WarehouseWithTab.RefreshSellPrices = function(self)
  for typeName, type in pairs(ECurrencyClientType) do
    local price = self._mapCurrency2SellPrice[type]
    local icon = self._mapType2PriceIcon[type]
    local textblock = self._mapType2PriceText[type]
    if icon and textblock then
      if price and 0 < price then
        icon:SelfHitTestInvisible()
        textblock:SelfHitTestInvisible()
        textblock:SetText(MathUtil.GetTheThreePositionGradingMethod(price))
      else
        icon:Collapsed()
        textblock:Collapsed()
      end
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 1562-1566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnCancelSellBtnClick]
WarehouseWithTab.OnCancelSellBtnClick = function(self)
  logerror("WarehouseWithTab:_OnCancelSellBtnClick")
  self:_CancelSell()
end

-- Original source @WarehouseWithTab.lua, lines 1568-1584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnConfirmSellBtnClick]
WarehouseWithTab.OnConfirmSellBtnClick = function(self)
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

-- Original source @WarehouseWithTab.lua, lines 1586-1599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_ShowSelectAllHint]
WarehouseWithTab.ShowSelectAllHint = function(self, item)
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

-- Original source @WarehouseWithTab.lua, lines 1601-1609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_ShowGoToSettingHint]
WarehouseWithTab.ShowGoToSettingHint = function(self)
  local tip = InventoryConfig.Loc.WarehouseTopHint_GoToSetting
  local btnText = InventoryConfig.Loc.WarehouseTopHintBtnText_GoToSetting

  local function fOnConfirm()
    Module.SystemSetting:ShowSystemSettingMainView(Module.SystemSetting.Config.ESystemSettingPanel.SystemSetting, true)
  end

  self:_ShowTopHint(tip, btnText, fOnConfirm)
end

-- Original source @WarehouseWithTab.lua, lines 1611-1641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_ShowAutoSortHint]
WarehouseWithTab.ShowAutoSortHint = function(self, extItem)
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

-- Original source @WarehouseWithTab.lua, lines 1644-1663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_ShowSelectExpiredItemHint]
WarehouseWithTab.ShowSelectExpiredItemHint = function(self)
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

-- Original source @WarehouseWithTab.lua, lines 1665-1686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_ShowTopHint]
WarehouseWithTab.ShowTopHint = function(self, hintText, btnText, btnCallback, showDuration)
  local geometry = self._wtMainCanvas:GetCachedGeometry()
  local size = geometry:GetLocalSize()
  local length = size.X
  if self._bInExtManagementMode then
    length = length + 96
  end
  if self._topHint and not hasdestroy(self._topHint) then
    self._topHint:InitTopHint(hintText, btnText, btnCallback, showDuration)
    self._topHint:SetLength(length)
  elseif not self._selectAllPanelHandle or hasdestroy(self._topHint) then
    local function fOnSelectAllPanelLoaded(selfView, selectAllPanel)
      selfView._topHint = selectAllPanel
      
      selfView._topHint:InitTopHint(hintText, btnText, btnCallback, showDuration)
      selfView._topHint:SetLength(length)
    end
    
    self._selectAllPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseSelectAllHint, fOnSelectAllPanelLoaded, self)
  end
end

-- Original source @WarehouseWithTab.lua, lines 1688-1695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_HideTopHint]
WarehouseWithTab.HideTopHint = function(self)
  if self._topHint then
    self._topHint:AnimHide()
  elseif self._selectAllPanelHandle then
    self._selectAllPanelHandle:Release()
    self._selectAllPanelHandle = nil
  end
end

-- Original source @WarehouseWithTab.lua, lines 1697-1719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:UpdateAfterSelectedSellItemsChanged]
WarehouseWithTab.UpdateAfterSelectedSellItemsChanged = function(self, item)
  if not Module.CommonWidget:IsInMultiSelectedMode() then
    return
  end
  self._mapCurrency2SellPrice = {}
  for _, selectedItem in ipairs(Module.CommonWidget:GetSelectedItems()) do
    local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(selectedItem)
    self:_SetSellPrice(currencyClientType, selectedItem:GetTotalMallSellPrice())
  end
  local hasAnySelection = #Module.CommonWidget:GetSelectedItems() > 0
  if self._sellSubPanel then
    self._sellSubPanel:IsSelectionItem(hasAnySelection)
    self._sellSubPanel:RefreshSellPrices(self._mapCurrency2SellPrice)
  end
  Module.Inventory.Config.Events.evtSellRefreshPrice:Invoke(self._mapCurrency2SellPrice, not hasAnySelection)
end

-- Original source @WarehouseWithTab.lua, lines 1721-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnPostItemMultiSelected]
WarehouseWithTab.OnPostItemMultiSelected = function(self, item, bSelected, bFromOnClick)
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

-- Original source @WarehouseWithTab.lua, lines 1817-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtManageDragSortStart]
WarehouseWithTab.OnExtManageDragSortStart = function(self, bStart)
  local txt = ""
  if bStart then
    txt = InventoryConfig.Loc.DragUpAndDownToSort
  else
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    if curDepositNum == 1 then
      txt = InventoryConfig.Loc.ClickRightEmptySlotToEquipExtItem
    else
      txt = InventoryConfig.Loc.SelectExtItemToManage
    end
  end
  self._wtExtSelectNothingPanel:SetCppValue("Text", txt)
  self._wtExtSelectNothingPanel:BP_Set_Type()
end

-- Original source @WarehouseWithTab.lua, lines 1833-1839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_SetSellPrice]
WarehouseWithTab.SetSellPrice = function(self, currencyClientType, price)
  if not self._mapCurrency2SellPrice[currencyClientType] then
    self._mapCurrency2SellPrice[currencyClientType] = price
  else
    self._mapCurrency2SellPrice[currencyClientType] = self._mapCurrency2SellPrice[currencyClientType] + price
  end
end

-- Original source @WarehouseWithTab.lua, lines 1841-1856.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_CheckSameItemClick]
WarehouseWithTab.CheckSameItemClick = function(self, item)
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

-- Original source @WarehouseWithTab.lua, lines 1858-1863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnSellAllBtnClick]
WarehouseWithTab.OnSellAllBtnClick = function(self)
  for _, item in ipairs(self._otherSameItems) do
    Module.CommonWidget:SetItemMultiSelected(item, true, true)
  end
  self:_HideTopHint()
end

-- Original source @WarehouseWithTab.lua, lines 1865-1953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnItemMove]
WarehouseWithTab.OnItemMove__L1865_1953 = function(self, itemMoveInfo, changeNum)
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
    if self._allDepositTabs[targetIndex] then
      self._wtDepositTabScrollBox:ScrollWidgetIntoView(self._allDepositTabs[targetIndex], true, EDescendantScrollDestination.IntoView)
    end
  end
  if itemMoveInfo.OldLoc and itemMoveInfo.NewLoc then
    local oldSlot = itemMoveInfo.OldLoc.ItemSlot
    local newSlot = itemMoveInfo.NewLoc.ItemSlot
    if newSlot ~= oldSlot and newSlot:IsDepositorySlot() and newSlot.SlotType ~= oldSlot.SlotType then
      local index = Server.InventoryServer:GetIndexByDepositId(newSlot.SlotType)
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
      local index = Server.InventoryServer:GetIndexByDepositId(newSlot.SlotType)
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
      local index = Server.InventoryServer:GetIndexByDepositId(newSlot.SlotType)
      if 0 < index then
        local tab = self._allDepositTabs[index]
        if not tab then
          log("depositTab is nil, please check self._allDepositTabs")
          return
        end
        tab:HighlightTab(1, false)
        self:_SelectDepositTab(index, itemMoveInfo.item)
      end
      local moveItem = itemMoveInfo.item
      if moveItem and moveItem:IsExpiredItem() then
        self:_RefreshSellBtnReddot()
      end
    end
  elseif itemMoveInfo.Reason == PropChangeType.Del then
    local moveItem = itemMoveInfo.item
    if moveItem and moveItem:IsExpiredItem() then
      self:_RefreshSellBtnReddot()
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 1956-1963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_SaveExpansionNum]
WarehouseWithTab.SaveExpansionNum = function(self)
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  for _, id in ipairs(allDepositIds) do
    local slot = Server.InventoryServer:GetSlot(id)
    self._depositNum[id] = slot and slot:GetItemsNum()
  end
end

-- Original source @WarehouseWithTab.lua, lines 1965-1986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_CompareExpansionNum]
WarehouseWithTab.CompareExpansionNum = function(self)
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
    end
  end
end

-- Original source @WarehouseWithTab.lua, lines 1988-2019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnItemMoveBatch]
WarehouseWithTab.OnItemMoveBatch = function(self, itemMoveInfos)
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

-- Original source @WarehouseWithTab.lua, lines 2022-2038.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnPostSortMultiPos]
WarehouseWithTab.OnPostSortMultiPos = function(self, res, capacityChanges)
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

-- Original source @WarehouseWithTab.lua, lines 2040-2042.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnNotifyExtOrderChanged]
WarehouseWithTab.OnNotifyExtOrderChanged = function(self)
  self:_InitDepositTabList(self._curDepositTabIndex)
end

-- Original source @WarehouseWithTab.lua, lines 2044-2075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_WarehouseArrangeFaild]
WarehouseWithTab.WarehouseArrangeFaild = function(self)
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  local lastSelectIndexs = Facade.ConfigManager:GetUserArray(WarehouseWithTab.LAST_SELECT_INDEXS_KEY, {})
  if curDepositNum == 1 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.ArrangeFaildTips)
  elseif curDepositNum > #lastSelectIndexs then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SortSlotFailTips1)
  else
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SortSlotFailTips2)
  end
end

-- Original source @WarehouseWithTab.lua, lines 2078-2087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnCollectionHallBtnClicked]
WarehouseWithTab.OnCollectionHallBtnClicked = function(self)
  local function fOnConfirmCallback()
    Module.BlackSite:JumpToMainPanelByUIIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom, true)
  end

  local function fOnCancelCallback()
    return
  end

  Module.CommonTips:ShowConfirmWindow(InventoryConfig.Loc.GoToCollectionRoomTips, fOnConfirmCallback, fOnCancelCallback, InventoryConfig.Loc.CancelText, InventoryConfig.Loc.ConfirmText)
end

-- Original source @WarehouseWithTab.lua, lines 2089-2091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:OnPopWindowStageChange]
WarehouseWithTab.OnPopWindowStageChange = function(self)
  self._isNomoreTip = not self._isNomoreTip
end

-- Original source @WarehouseWithTab.lua, lines 2094-2134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_OnExtensionBoxRes]
WarehouseWithTab.OnExtensionBoxRes = function(self, res)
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

-- Original source @WarehouseWithTab.lua, lines 2136-2142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:SetExtManagerBtnPanels]
WarehouseWithTab.SetExtManagerBtnPanels = function(self, bShow)
  if bShow then
    self._wtExtManagePanel:Visible()
  else
    self._wtExtManagePanel:Collapsed()
  end
end

-- Original source @WarehouseWithTab.lua, lines 2145-2163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_IsSelectAllDeposit]
WarehouseWithTab.IsSelectAllDeposit = function(self, bSelected)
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

-- Original source @WarehouseWithTab.lua, lines 2165-2172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:AutoArrangeWarehouse]
WarehouseWithTab.AutoArrangeWarehouse = function(self)
  local curStackUi = Facade.UIManager:GetCurrentStackUI()
  if curStackUi and curStackUi.UINavID == UIName2ID.WarehouseMain and ItemOperaTool.CheckRunWarehouseLogic() then
    local allDepositIds = Server.InventoryServer:GetAllDepositIds()
    Server.InventoryServer:DoSortSlots(allDepositIds, nil, nil, true)
  end
end

-- Original source @WarehouseWithTab.lua, lines 2175-2177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:OnEnterASMOperation]
WarehouseWithTab.OnEnterASMOperation = function(self, bEnter)
  self._wtMaskPanel:SetRenderOpacity(bEnter and 0.1 or 1)
end

-- Original source @WarehouseWithTab.lua, lines 2179-2183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_ClearExtRedPoint]
WarehouseWithTab.ClearExtRedPoint = function(self, itemMoveInfo)
  local extInfoList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.ExtIDByShop, 1)
  local itemID = itemMoveInfo.item.id
  InventoryLogic.ClearExtExChangeRedPoint(itemID)
end

-- Original source @WarehouseWithTab.lua, lines 2186-2192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseWithTab][string:_RefreshSellBtnReddot]
WarehouseWithTab.RefreshSellBtnReddot = function(self)
  local bHasExpired = InventoryLogic.CheckWarehouseHasExpiredItem()
  if not self._wtSellBtnReddot then
    self._wtSellBtnReddot = Module.ReddotTrie:CreateReddotIns(self._wtSellBtn)
  end
  self._wtSellBtnReddot:SetReddotVisible(bHasExpired, EReddotType.Normal)
end

return WarehouseWithTab
