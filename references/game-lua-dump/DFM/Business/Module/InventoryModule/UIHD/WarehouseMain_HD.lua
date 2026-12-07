-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD
-- Debug sources: @WarehouseMain_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseMain_HD = {}

-- Original source @WarehouseMain_HD.lua, lines 44-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:Ctor]
WarehouseMain_HD.Ctor = function(self)
  self._bOpenFromArmedForce = false
  self._bInRentalState = false
  self._wtRootCanvas = self:Wnd("wtRootCanvas", UIWidgetBase)
  self._wtWarehousePanel = self:Wnd("wtWarehousePanel", WarehouseWithTab)
  self._wtEquipPanel = self:Wnd("wtEquipPanel", WarehouseEquipPanel_HD)
  self._wtAutoSnapArea = self:Wnd("wtAutoSnapArea", UIWidgetBase)
  self._autoSnapSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtAutoSnapArea)
  self._defaultOffset = self._autoSnapSlot:GetOffsets()
  self._wtDepositValue = self:Wnd("wtDepositValue", UITextBlock)
  self._wtPriceBox = self:Wnd("CanvasPanel_1", UIWidgetBase)
  self:_CreateCaptureUtil()
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  self._wtRentalTips = self:Wnd("WBP_EquipmentOnLoan", UIWidgetBase)
  self._wtRentalTipsText = self._wtRentalTips:Wnd("DFTextBlock_127", UITextBlock)
  self._wtRentalTipsText:SetText(Module.ArmedForce.Config.Loc.EquipmentRentalStr)
  self._wtRentalCancelBtn = self._wtRentalTips:Wnd("DFButton_124", UIButton)
  self._wtRentalCancelBtn:Event("OnClicked", self._OnRentalCancelBtnClicked, self)
  self._wtArrangeTipsTxt = self:Wnd("wtArrangeTipText", UITextBlock)
  self._wtScaleBg = self:Wnd("WBP_Common_ScaleBg", UIWidgetBase)
  self._wtScaleBg:SelfHitTestInvisible()
  self._wtPanelMask = self:Wnd("DFImage_130", UIWidgetBase)
  self._wtChallengeBg = self:Wnd("Fx", UIWidgetBase)
  self._bIsOpenWarehouse = false
  self._wtExtSubPanel = nil
  self._isJumptoMerchant = false
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._ShowExtManageTips, self._HideExtManageTips)
  self._EnableTipsInEquipBox = false
  self._AddtionalDisplayAction = {}
  self._wtLeftShoulderKey = self:Wnd("KeyIcon_02", HDKeyIconBox)
  self._wtRightShoulderKey = self:Wnd("KeyIcon_01", HDKeyIconBox)
  if IsHD() then
    self._wtLeftShoulderKey:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0.0, false)
    self._wtRightShoulderKey:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0.0, false)
  end
  self._wtWarehouseTitleTB = self:Wnd("wtWarehouseTitleTB", UITextBlock)
end

-- Original source @WarehouseMain_HD.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:OnClose]
WarehouseMain_HD.OnClose = function(self)
  self:RemoveAllLuaEvent()
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @WarehouseMain_HD.lua, lines 113-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:OnShowBegin]
WarehouseMain_HD.OnShowBegin = function(self)
  local _wtWarehouse = self._wtWarehousePanel:Wnd("wtWarehouse", UIWidgetBase)
  InventoryNavManager.RegisterSlotView(_wtWarehouse._wtDepositSlotView)
  local _wtWarehouseTab = self._wtWarehousePanel:Wnd("WBP_WarehouseExpansionButton_Pc", self)
  InventoryNavManager.MainContainerBtn = _wtWarehouseTab
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHOpen)
  self:_SetInputSummary()
  self:_RefreshWarehouseValue()
  self:_CheckRentalStatus()
  self:_CheckRunSOLChallengeMode()
  Module.CommonWidget:SetSelectedMode(false)
  self:_SpecialJumpOperate(false)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    self._wtChallengeBg:SelfHitTestInvisible()
  else
    self._wtChallengeBg:Collapsed()
  end
  if IsHD() then
    self:_RegisterNavGroup()
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
    local InvSlotViewType = Module.Inventory:GetInvSlotViewType()
    Module.CommonWidget:SetGamepadSwapItem(false)
    self:_EnableInputTypeChangedHandle(true)
    Module.CommonWidget:EnableGamepadSwapItem(true)
    Module.CommonWidget:EnableGamepadCarryItemFromPop(true)
    Module.CommonWidget:EnableGamepadItemShortcutKey(true)
    self:_SetEnableHeroInfoBtns(true)
    Module.Inventory:SetInvSlotViewType(Module.Inventory.Config.EInvSlotViewType.Default)
    local navMgr = WidgetUtil.GetNavigationMgr()
    if self._usingFreeAnalogCursorStateChangedEventHandle then
      navMgr.OnUsingFreeAnalogCursorStateChanged:Remove(self._usingFreeAnalogCursorStateChangedEventHandle)
      self._usingFreeAnalogCursorStateChangedEventHandle = nil
    end
    self._usingFreeAnalogCursorStateChangedEventHandle = navMgr.OnUsingFreeAnalogCursorStateChanged:Add(CreateCPlusCallBack(self._OnUsingFreeAnalogCursorStateChanged, self))
    self:_BindAdditonDisplayAction()
  end
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self._wtWarehouseTitleTB:SetText(Module.Inventory.Config.Loc.SOLChallengeWarehouse)
  else
    self._wtWarehouseTitleTB:SetText(Module.Inventory.Config.Loc.DepositaryTitle)
  end
  Server.ArmedForceServer:ReqArmedForceGetCurRentalState()
end

-- Original source @WarehouseMain_HD.lua, lines 170-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:OnShow]
WarehouseMain_HD.OnShow = function(self)
  Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.GuideWarehouseOpened, true)
  InventoryNavManager.FocusToDefaultFocusPoint()
  Module.CommonWidget:SetAutoSnapEnabled(true)
  Module.CommonWidget:BindCommonIVInputLogic()
  Module.Inventory:RegisterCommonClickBehavior()
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDrop, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtItemDoubleClicked, self._OnItemDoubleClicked, self)
  self:AddLuaEvent(InventoryConfig.Events.evtListItemDoubleClicked, self._OnItemDoubleClicked, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEquipSlotViewDoubleClicked, self._OnItemDoubleClicked, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterExtManageMode, self._OnInterExtManageMode, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterExtArrangeMode, self._OnEnterExtArrangeMode, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterSellMode, self._OnEnterSellMode, self)
  self:AddLuaEvent(InventoryConfig.Events.evtChangeTopBarStyle, self._SetTopBarTitle, self)
  self:AddLuaEvent(InventoryConfig.Events.evtJumpToShopMain, self._JumptoMerchantMain, self)
  self:AddLuaEvent(InventoryConfig.Events.evtRefreshCharacter, self._RefreshCharacterAppearance, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._CheckRentalStatus, self)
  self:AddLuaEvent(InventoryConfig.Events.evtBottomBarSetting, self._SetInputSummary, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemPopViewOpened, self._OnGlobalItemPopViewOpened, self)
  self:AddLuaEvent(InventoryConfig.Events.evtShouldUseItemOnDraggingSummary, self._OnGlobalSwapItem, self)
  self:_InitSpecialOperate()
  self:_InitView()
  LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.Inventory)
  self._bIsOpenWarehouse = true
  Module.Inventory.Field:SetIsShowWarehouse(self._bIsOpenWarehouse)
  Module.Inventory:CheckShowNotifyReissueWindow()
  logerror("WarehouseMain_HD:OnShow")
end

-- Original source @WarehouseMain_HD.lua, lines 216-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:OnHide]
WarehouseMain_HD.OnHide = function(self)
  Module.CommonWidget:SetAutoSnapEnabled(false)
  Module.CommonWidget:UnbindCommonIVInputLogic()
  Module.Inventory:UnregisterCommonClickBehavior()
  Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
  self:RemoveAllLuaEvent()
  self._bIsOpenWarehouse = false
  Module.Inventory.Field:SetIsShowWarehouse(self._bIsOpenWarehouse)
  self:_UpdateAllItemGids()
  Module.Inventory.Field:CleanMissionItemArray()
  Module.Inventory.Field:RemoveCommonHoverTipsHD()
  Module.CommonWidget:CancelDragDrop()
  self:_FlushInputSummary()
  logwarning("InventoryNavManager.Debug.WarehouseMain_HD:OnHide()")
  InventoryNavManager.Reset()
end

-- Original source @WarehouseMain_HD.lua, lines 236-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:OnHideBegin]
WarehouseMain_HD.OnHideBegin = function(self)
  Module.Inventory.Config.Events.evtWareHouseMainOnHideBegin:Invoke()
  if IsHD() then
    self:_RemoveNavGroup()
    Module.CommonWidget:SetGamepadSwapItem(false)
    Module.CommonWidget:StopFocusItemView()
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self:_EnableInputTypeChangedHandle(false)
    Module.CommonWidget:EnableGamepadSwapItem(false)
    Module.CommonWidget:EnableGamepadCarryItemFromPop(false)
    Module.CommonWidget:EnableGamepadItemShortcutKey(false)
    if self._wtEquipPanel and self._wtEquipPanel.CloseHoverTips then
      self._wtEquipPanel:CloseHoverTips()
    end
    if self._wtWarehousePanel.RemoveArrangeNavGroup then
      self._wtWarehousePanel:RemoveArrangeNavGroup()
    end
    if self._wtWarehousePanel.RemoveExtManageNavGroup then
      self._wtWarehousePanel:RemoveExtManageNavGroup()
    end
    local navMgr = WidgetUtil.GetNavigationMgr()
    if self._usingFreeAnalogCursorStateChangedEventHandle then
      navMgr.OnUsingFreeAnalogCursorStateChanged:Remove(self._usingFreeAnalogCursorStateChangedEventHandle)
      self._usingFreeAnalogCursorStateChangedEventHandle = nil
    end
    self:_UnBindAdditonDisplayAction()
  end
end

-- Original source @WarehouseMain_HD.lua, lines 278-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:OnInitExtraData]
WarehouseMain_HD.OnInitExtraData = function(self, bOpenFromArmedForce, navTabIndex, targetItem)
  self._bOpenFromArmedForce = bOpenFromArmedForce
  self._navTabIndex = navTabIndex
  self._targetItem = targetItem
  if self._bOpenFromArmedForce then
    Module.CommonBar:RegStackUITopBarTitle(self, Module.ArmedForce.Config.Loc.BagTitle)
  else
    Module.CommonBar:RegStackUITopBarTitle(self, InventoryConfig.Loc.WarehouseBackBtnTitle)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 289-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:OnAnimFinished]
WarehouseMain_HD.OnAnimFinished = function(self, anim)
  if anim == self.WBP_WarehouseMain_in then
    Module.Inventory.Config.Events.evtWareHouseMainOpenFinish:Invoke()
  end
end

-- Original source @WarehouseMain_HD.lua, lines 301-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:PlayInAnim]
WarehouseMain_HD.PlayInAnim = function(self)
  self:PlayWidgetAnim(self.Ani_in)
  self._wtWarehousePanel:PlayInAnim()
end

-- Original source @WarehouseMain_HD.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:ShowFilterBtn]
WarehouseMain_HD.ShowFilterBtn = function(self, bShow)
  self._wtWarehousePanel:ShowFilterBtn(bShow)
end

-- Original source @WarehouseMain_HD.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:GetWarehousePanel]
WarehouseMain_HD.GetWarehousePanel = function(self)
  return self._wtWarehousePanel
end

-- Original source @WarehouseMain_HD.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:GetWarehouseEquipPanel]
WarehouseMain_HD.GetWarehouseEquipPanel = function(self)
  return self._wtEquipPanel
end

-- Original source @WarehouseMain_HD.lua, lines 330-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_InitView]
WarehouseMain_HD.InitView = function(self)
  self:_RefreshWarehouseValue()
  self:_RefreshWarehouseLevel()

  local function fDelaySetNavTab(self, index)
    self._wtEquipPanel:ScrollToStart()
  end

  if self._bOpenFromArmedForce then
    if self._navTabIndex then
      Timer.DelayCall(0.1, fDelaySetNavTab, self, self._navTabIndex)
    else
      Timer.DelayCall(0.1, fDelaySetNavTab, self, 2)
    end
  elseif self._targetItem then
  else
    Timer.DelayCall(0.1, fDelaySetNavTab, self, 1)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 357-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_MerchantBackToWarehouse]
WarehouseMain_HD.MerchantBackToWarehouse = function(self)
  if self._isJumptoMerchant then
    self._isJumptoMerchant = false
    self._wtWarehousePanel:BackToWarehouse()
  end
end

-- Original source @WarehouseMain_HD.lua, lines 364-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_RefreshWarehouseValue]
WarehouseMain_HD.RefreshWarehouseValue = function(self)
  local curDepositValue = Server.InventoryServer:GetWarehouseValue()
  curDepositValue = math.round(curDepositValue)
  self._wtDepositValue:SetText(ShopHelperTool.GetCurrencyNumFormatStr(curDepositValue))
end

-- Original source @WarehouseMain_HD.lua, lines 371-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_RefreshWarehouseLevel]
WarehouseMain_HD.RefreshWarehouseLevel = function(self)
  local warehouseDevice = Module.BlackSite:GetDeviceData(1010)
  local level = warehouseDevice and warehouseDevice:GetLevel() or 0
  Module.CommonBar:ShowTopBarUpgradeBtn(warehouseDevice)
end

-- Original source @WarehouseMain_HD.lua, lines 379-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnItemMove]
WarehouseMain_HD.OnItemMove = function(self, itemMoveInfo)
  if itemMoveInfo.Reason ~= PropChangeType.Move then
    self:_RefreshWarehouseValue()
  end
end

-- Original source @WarehouseMain_HD.lua, lines 387-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnItemDoubleClicked]
WarehouseMain_HD.OnItemDoubleClicked = function(self, itemWidget)
  local item = itemWidget.item
  local depositId = self._wtWarehousePanel:GetCurrentShowDepositId()
  local alldepositIds = Server.InventoryServer:GetAllDepositIds()
  Module.Inventory:CommonItemDoubleClickedInWH2Slot(item, depositId, alldepositIds)
end

-- Original source @WarehouseMain_HD.lua, lines 402-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnInterExtManageMode]
WarehouseMain_HD.OnInterExtManageMode = function(self, bEnter, bManagerMode)
  if bManagerMode then
    self._wtArrangeTipsTxt:SetText(Module.Inventory.Config.Loc.WarehouseExtWindowTitle)
  else
    self._wtArrangeTipsTxt:SetText(Module.Inventory.Config.Loc.ExtReplaceTitle)
  end
  if bEnter == true then
    self:_RemoveNavGroup()
    if self._wtWarehousePanel.RegisterExtManageNavGroup then
      self._wtWarehousePanel:RegisterExtManageNavGroup(bManagerMode)
    end
  else
    if self._wtWarehousePanel.RemoveExtManageNavGroup then
      self._wtWarehousePanel:RemoveExtManageNavGroup()
    end
    if self:IsVisible() then
      self:_RegisterNavGroup()
    end
  end
  if bEnter then
    self._wtPanelMask:Visible()
  else
    self._wtPanelMask:Hidden()
  end
  self:SetExtManage(bEnter)
  self._wtEquipPanel:ShowMask(bEnter)
end

-- Original source @WarehouseMain_HD.lua, lines 458-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_ShowExtManageTips]
WarehouseMain_HD.ShowExtManageTips = function(self)
  self:_HideExtManageTips()
  local contents = {}
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V1,
    data = {
      textContent = InventoryConfig.Loc.ExtManagerTitle
    }
  })
  if not ItemOperaTool.CheckRunSolChallengeMode() then
    table.insert(contents, {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = InventoryConfig.Loc.ExtManagerText1
      }
    })
  end
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V2,
    data = {
      textContent = InventoryConfig.Loc.ExtManagerText2
    }
  })
  self.hoverHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtTipsAnchor)
end

-- Original source @WarehouseMain_HD.lua, lines 473-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_HideExtManageTips]
WarehouseMain_HD.HideExtManageTips = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WarehouseMain_HD.lua, lines 480-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnEnterExtArrangeMode]
WarehouseMain_HD.OnEnterExtArrangeMode = function(self, bEnter)
  self:SetArrange(bEnter)
  self._wtEquipPanel:ShowMask(bEnter)
  if bEnter then
    self._wtPanelMask:Visible()
  else
    self._wtPanelMask:Hidden()
  end
  if bEnter == true then
    self:_RemoveNavGroup()
    if self._wtWarehousePanel.RegisterArrangeNavGroup then
      self._wtWarehousePanel:RegisterArrangeNavGroup()
    end
  else
    if self._wtWarehousePanel.RemoveArrangeNavGroup then
      self._wtWarehousePanel:RemoveArrangeNavGroup()
    end
    if self:IsVisible() then
      self:_RegisterNavGroup()
    end
  end
end

-- Original source @WarehouseMain_HD.lua, lines 511-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnEnterSellMode]
WarehouseMain_HD.OnEnterSellMode = function(self, bEnter)
  self._wtEquipPanel:HideRoleNameAndWeight(bEnter)
  self._wtValuePanel = self:Wnd("value", UIWidgetBase)
  self._wtValuePanel:SetVisibility(bEnter and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  self._wtEquipPanel:SetKeyManagePanelVisibility(bEnter)
  self._wtEquipPanel:ShowKeyManagePanel()
end

-- Original source @WarehouseMain_HD.lua, lines 549-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_GetExtSubPanel]
WarehouseMain_HD.GetExtSubPanel = function(self)
  if not self._wtExtSubPanel then
    self._wtExtSubPanelRoot = self:Wnd("wtExtSubPanelRoot", UIWidgetBase)
    local extSubWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseExtSubPanel, self._wtExtSubPanelRoot)
    local extSubPanel = getfromweak(extSubWeakIns)
    if extSubPanel then
      self._wtExtSubPanel = extSubPanel
      UIUtil.SetWidgetToParent_Full(extSubPanel, self._wtExtSubPanelRoot)
    end
  end
  return self._wtExtSubPanel
end

-- Original source @WarehouseMain_HD.lua, lines 563-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnChangeWarehouseTitle]
WarehouseMain_HD.OnChangeWarehouseTitle = function(self, name)
  local titleName = name
  self._wtWarehouseTitle:SetText(titleName)
end

-- Original source @WarehouseMain_HD.lua, lines 570-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnGlobalItemDragStart]
WarehouseMain_HD.OnGlobalItemDragStart = function(self, dragDropInfo, operation, pointerEvent)
  Module.CommonWidget:RegisterAutoSnapArea(self._wtAutoSnapArea)
  local item = dragDropInfo.item
  local inSlot = item.InSlot
  if not inSlot then
    local rootGunItem = item:TryGetRootGunItem()
    if rootGunItem then
      inSlot = rootGunItem.InSlot
    end
  end
  if not inSlot then
    return
  end
  local bInLeft
  if inSlot:IsDepositorySlot() then
    bInLeft = false
  else
    bInLeft = true
  end
  if bInLeft then
    local geometry = self._wtEquipPanel:GetCachedGeometry()
    local right = geometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_RIGHT_VECTOR)
    local rootGeometry = self._wtRootCanvas:GetCachedGeometry()
    local localRight = rootGeometry:AbsoluteToLocal(right)
    local size = geometry:GetAbsoluteSize()
    self._defaultOffset.Right = 0
    self._defaultOffset.Left = localRight.X
  else
    local warehouseWidget = self._wtWarehousePanel:GetWarehouseWidget()
    local geometry = warehouseWidget:GetCachedGeometry()
    local left = geometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_LEFT_VECTOR)
    local rootGeometry = self._wtRootCanvas:GetCachedGeometry()
    local localLeft = rootGeometry:AbsoluteToLocal(left)
    local size = rootGeometry:GetLocalSize()
    self._defaultOffset.Right = size.X - localLeft.X
    self._defaultOffset.Left = 0
  end
  self._autoSnapSlot:SetOffsets(self._defaultOffset)
  if IsHD() then
    InventoryNavManager.UpdateInputSummaryOnDrag(true)
    Module.CommonWidget:SetShouldTryFocusPostDrag(true)
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 623-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnGlobalItemDrop]
WarehouseMain_HD.OnGlobalItemDrop = function(self)
  Module.CommonWidget:UnregisterAutoSnapArea(self._wtAutoSnapArea)
  if IsHD() then
    InventoryNavManager.UpdateInputSummaryOnDrag(false)
    Module.CommonWidget:SetShouldTryFocusPostDrag(false)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 634-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnGlobalItemDragCancelled]
WarehouseMain_HD.OnGlobalItemDragCancelled = function(self)
  Module.CommonWidget:UnregisterAutoSnapArea(self._wtAutoSnapArea)
  if IsHD() then
    Module.CommonWidget:SetShouldTryFocusPostDrag(false)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 644-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_AutoScrollVisible]
WarehouseMain_HD.AutoScrollVisible = function(self, bDirection, bVisible)
  if bDirection then
    self._wtMainTitleItem = self:Wnd("DFHorizontalBox_378", UIWidgetBase)
    if bVisible then
      self._wtMainTitleItem:Visible()
      Module.CommonBar:SetCurrencyVisible(true)
    else
      self._wtMainTitleItem:Collapsed()
      Module.CommonBar:SetCurrencyVisible(false)
    end
  else
  end
end

-- Original source @WarehouseMain_HD.lua, lines 664-667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnReconnected]
WarehouseMain_HD.OnReconnected = function(self)
  Facade.UIManager:PopStackUI()
end

-- Original source @WarehouseMain_HD.lua, lines 669-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_UpdateAllItemGids]
WarehouseMain_HD.UpdateAllItemGids = function(self)
  local allItemGids = Server.InventoryServer:GetAllItemGids()
  local tempItemGids = Server.InventoryServer.newItemGids
  for _, gid in ipairs(tempItemGids) do
    table.insert(allItemGids, gid)
  end
  Server.InventoryServer:SetAllItemGids(allItemGids)
  Server.InventoryServer.newItemGids = {}
  Facade.ConfigManager:SetUserBoolean("bFirstInWH", false)
end

-- Original source @WarehouseMain_HD.lua, lines 685-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_SetTopBarTitle]
WarehouseMain_HD.SetTopBarTitle = function(self)
  if self._bOpenFromArmedForce then
    Module.CommonBar:ChangeBackBtnText(Module.ArmedForce.Config.Loc.BagTitle)
  else
    Module.CommonBar:ChangeBackBtnText(InventoryConfig.Loc.WarehouseBackBtnTitle)
  end
  self:_RefreshWarehouseLevel()
end

-- Original source @WarehouseMain_HD.lua, lines 699-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_JumptoMerchantMain]
WarehouseMain_HD.JumptoMerchantMain = function(self)
  self._isJumptoMerchant = true
end

-- Original source @WarehouseMain_HD.lua, lines 703-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_CreateCaptureUtil]
WarehouseMain_HD.CreateCaptureUtil = function(self)
  self._wtCaptureImgRoot = self:Wnd("wtCaptureImgRoot", UIWidgetBase)
  local uiWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.CharacterCaptureUtil, self._wtCaptureImgRoot)
  local ui = getfromweak(uiWeakIns)
  if ui then
    self._wtCaptureImg = ui
    UIUtil.SetWidgetToParent_Full(self._wtCaptureImg, self._wtCaptureImgRoot)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 714-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_RefreshCharacterAppearance]
WarehouseMain_HD.RefreshCharacterAppearance = function(self)
  self._wtCaptureImg:RefreshCharacterAppearance()
end

-- Original source @WarehouseMain_HD.lua, lines 719-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnTransferAllBtnClicked]
WarehouseMain_HD.OnTransferAllBtnClicked = function(self)
  LogAnalysisTool.SignButtonClicked(10060006)
  LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_CtrlF)
  local items2Transfer = self._wtEquipPanel:_GetItems2Transfer()
  if #items2Transfer == 0 then
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseNothing2Transfer)
    InventoryConfig.Events.evtWareHouseTransferEnd:Invoke()
    return
  end
  Module.Inventory.Config.Events.evtSaveExpansionNum:Invoke()
  local toDepositIds = Server.InventoryServer:GetAllDepositIds()
  local toDepositMainSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  local isTransferSeccess
  ItemMoveCmd.LastMoveOperation = ItemMoveCmd.EFromOperation.ClearBag
  for _, item in ipairs(items2Transfer) do
    local bCanTrans = ItemOperaTool.DoPlaceItem(item, toDepositMainSlot, false)
    if not bCanTrans then
      for _, depositId in pairs(toDepositIds) do
        local otherDepositSlot = Server.InventoryServer:GetSlot(depositId)
        if ItemOperaTool.DoPlaceItem(item, otherDepositSlot, false) then
          isTransferSeccess = true
        end
      end
    else
      isTransferSeccess = true
    end
  end
  if not isTransferSeccess then
    local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
    if bReady and not bValidInMatch then
      if readyState == 1 then
        Module.CommonTips:ShowSimpleTip(ItemMoveCmd.allItemMoveTip.InMatching)
      elseif readyState == 2 then
        Module.CommonTips:ShowSimpleTip(ItemMoveCmd.allItemMoveTip.InReadying)
      end
      return false
    else
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.InventorySpaceLacking)
    end
    return
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    InventoryNavManager.FocusToDefaultFocusPoint()
  end

  local function fTransferCallback(res)
    if res.result == 0 then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllSuccess)
      Module.Inventory.Config.Events.evtCompareExpansionNum:Invoke()
    else
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseTransferAllFail)
    end
    InventoryConfig.Events.evtWareHouseTransferEnd:Invoke(res)
  end

  Server.InventoryServer:SyncInventoryChanged(fTransferCallback, {allow_partly = true, is_transfer_all = true})
end

-- Original source @WarehouseMain_HD.lua, lines 780-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_SetInputSummary]
WarehouseMain_HD.SetInputSummary = function(self, inputSummaryList)
  if self._delayInputSummaryListHandle then
    Timer.CancelDelay(self._delayInputSummaryListHandle)
    self._delayInputSummaryListHandle = nil
  end
  self.inputSummaryList = inputSummaryList
  self._delayInputSummaryListHandle = Timer.DelayCall(0.01, self._InternalSetInputSummary, self, inputSummaryList)
end

-- Original source @WarehouseMain_HD.lua, lines 789-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_InitSpecialOperate]
WarehouseMain_HD.InitSpecialOperate = function(self)
  local bEnterSetting = Module.Inventory.Field:IsEnterSetting()
  if bEnterSetting then
    Timer.DelayCall(0.4, self._EnterExtArrangeMode, self)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 796-802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_SpecialJumpOperate]
WarehouseMain_HD.SpecialJumpOperate = function(self, bInteractive)
  local bEnterSetting = Module.Inventory.Field:IsEnterSetting()
  if not bEnterSetting then
    return
  end
  self:SetVisibility(bInteractive and ESlateVisibility.Visible or ESlateVisibility.HitTestInvisible)
end

-- Original source @WarehouseMain_HD.lua, lines 804-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_EnterExtArrangeMode]
WarehouseMain_HD.EnterExtArrangeMode = function(self)
  self._wtWarehousePanel:_StartExtArrange()
  self:_SpecialJumpOperate(true)
  Module.Inventory.Field:SetInSettingPanel(false)
end

-- Original source @WarehouseMain_HD.lua, lines 811-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_FlushInputSummary]
WarehouseMain_HD.FlushInputSummary = function(self)
  if self._delayInputSummaryListHandle then
    Timer.CancelDelay(self._delayInputSummaryListHandle)
    self._delayInputSummaryListHandle = nil
  end
  if self._inputSummaryList then
    self:_InternalSetInputSummary(self._inputSummaryList)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 822-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_BindAdditonDisplayAction]
WarehouseMain_HD.BindAdditonDisplayAction = function(self)
  if IsHD() then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    local handle = inputMonitor:AddDisplayActionBinding("Warehouse_MoveFocusArea_L", EInputEvent.IE_Pressed, self.MoveFocusAreaToLeft, self, EDisplayInputActionPriority.UI_Stack)
    table.insert(self._AddtionalDisplayAction, handle)
    handle = inputMonitor:AddDisplayActionBinding("Warehouse_MoveFocusArea_R", EInputEvent.IE_Pressed, self.MoveFocusAreaToRight, self, EDisplayInputActionPriority.UI_Stack)
    table.insert(self._AddtionalDisplayAction, handle)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 832-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_UnBindAdditonDisplayAction]
WarehouseMain_HD.UnBindAdditonDisplayAction = function(self)
  if IsHD() then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    for _, handle in ipairs(self._AddtionalDisplayAction) do
      inputMonitor:RemoveDisplayActoinBingingForHandle(handle)
    end
    self._AddtionalDisplayAction = {}
  end
end

-- Original source @WarehouseMain_HD.lua, lines 843-922.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_InternalSetInputSummary]
WarehouseMain_HD.InternalSetInputSummary = function(self, inputSummaryList)
  if WidgetUtil.IsGamepad() then
    local bIsInExtArrangeMode = self._wtWarehousePanel._bInExtArrangeMode == true
    local bInReplaceExtMode = self._wtWarehousePanel._bInReplaceExtMode == true
    local bIsInSwapingItem = (Module.CommonWidget:IsInSwapingItem() or Module.Inventory.Field:GetIsYMode()) == true
    if bIsInExtArrangeMode or bInReplaceExtMode or bIsInSwapingItem then
      if inputSummaryList then
        self.inputSummaryList = inputSummaryList
      end
      return
    end
    if self._wtWarehousePanel._wtWarehouse:GetIsInMultiSellMode() then
      local summaryList = {}
      self._wtWarehousePanel:SetSellModeInputSummary(summaryList)
      return
    end
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  local summaryList = {}
  local bSkipByPop = false
  bSkipByPop = Module.CommonWidget:GetOpenedPopItemView() == nil and not Module.ItemDetail:GetIsSplitPanelOpened()
  if Module.CommonWidget:GetOpenedPopItemView() == nil and Module.CommonWidget:GetItemOperMode() ~= EItemOperaMode.SellMode then
    if Module.CommonWidget:GetOpenedPopItemView() == nil and not Module.ItemDetail:GetIsSplitPanelOpened() then
      table.insert(summaryList, {
        actionName = "ConfirmArrange_Gamepad",
        func = self._wtWarehousePanel._OnExtArrangeBtnPress,
        caller = self._wtWarehousePanel,
        bUIOnly = false,
        bHideIcon = false
      })
      table.insert(summaryList, {
        actionName = "TransferAll_Gamepad",
        func = self._OnTransferAllBtnClicked,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
      if not inputSummaryList or inputSummaryList and #inputSummaryList == 0 then
        table.insert(summaryList, {
          actionName = "Select_Gamepad",
          func = nil,
          caller = self,
          bUIOnly = true,
          bHideIcon = false
        })
      end
    else
      return
    end
  else
    table.insert(summaryList, {
      actionName = "Back_Gamepad",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "Select_Gamepad",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
  end
  if Module.CommonWidget:GetItemOperMode() ~= EItemOperaMode.SellMode then
    table.insert(summaryList, {
      actionName = "TransferAll",
      func = self._OnTransferAllBtnClicked,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
  else
    self._wtWarehousePanel:SetSellModeInputSummary()
    return
  end
  if inputSummaryList then
    for _, summary in pairs(inputSummaryList) do
      table.insert(summaryList, summary)
    end
  end
  self.inputSummaryList = nil
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, false)
end

-- Original source @WarehouseMain_HD.lua, lines 924-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_ShowValueTips]
WarehouseMain_HD.ShowValueTips = function(self)
  self:_HideValueTips()
  local contents = {}
  table.insert(contents, {
    id = UIName2ID.Assembled_CommonMessageTips_V2,
    data = {
      textContent = Module.Inventory.Config.Loc.AllValueText
    }
  })
  self.hoverHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtDFTipsAnchor)
end

-- Original source @WarehouseMain_HD.lua, lines 933-938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_HideValueTips]
WarehouseMain_HD.HideValueTips = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WarehouseMain_HD.lua, lines 940-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_CheckRentalStatus]
WarehouseMain_HD.CheckRentalStatus = function(self)
  local bIsRental = Server.ArmedForceServer:CheckIsRentalStatus()
  self._bInRentalState = bIsRental
  if bIsRental then
    self._wtRentalTips:SelfHitTestInvisible()
    self._wtRentalTips:PlayAnimation(self._wtRentalTips.Anim_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    self._wtCaptureImg:BindSlotGroup(ESlotGroup.MainRental)
  else
    self._wtRentalTips:Collapsed()
    self._wtCaptureImg:BindSlotGroup(ESlotGroup.Player)
  end
  self._wtEquipPanel:SetRentalState(bIsRental)
end

-- Original source @WarehouseMain_HD.lua, lines 961-966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_CheckRunSOLChallengeMode]
WarehouseMain_HD.CheckRunSOLChallengeMode = function(self)
  if ItemOperaTool.CheckRunSolChallengeMode() then
    self._wtEquipPanel:SetSOLChallengeMode(true)
    self._wtCaptureImg:BindSlotGroup(ESlotGroup.SOLChallenge)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 968-970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnRentalCancelBtnClicked]
WarehouseMain_HD.OnRentalCancelBtnClicked = function(self)
  Module.ArmedForce:CancelRental()
end

-- Original source @WarehouseMain_HD.lua, lines 973-1099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_RegisterNavGroup]
WarehouseMain_HD.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  self._navGroupsMap = {}
  self._CurFocusNavGroupID = 0
  local _wtPlayerEquipCanvasPanel = self._wtEquipPanel:Wnd("DFCanvasPanel_0", UIWidgetBase)
  if not self._navGroupPlayerEquip then
    self._navGroupPlayerEquip = WidgetUtil.RegisterNavigationGroup(self._wtRootCanvas, self, "Hittest")
    self._navGroupPlayerEquip.OnNavGroupFocusReceivedEvent:Add(self._OnPlayerEquipNavGroupFocusReceived, self)
  end
  InventoryNavManager.equipPanel = self._navGroupPlayerEquip
  if self._navGroupPlayerEquip then
    InventoryNavManager.equipNavGroup = self._navGroupPlayerEquip
    local wtEuqipSlotView_3 = self._wtEquipPanel:Wnd("WBP_WarehouseEquipSlotView_3", UIWidgetBase)
    local wtEuqipSlotView_5 = self._wtEquipPanel:Wnd("WBP_WarehouseEquipSlotView_5", UIWidgetBase)
    local wtEuqipSlotView_8 = self._wtEquipPanel:Wnd("WBP_WarehouseEquipSlotView_8", UIWidgetBase)
    local wtEuqipSlotView_9 = self._wtEquipPanel:Wnd("WBP_WarehouseEquipSlotView_9", UIWidgetBase)
    local wtEuqipSlotView_1 = self._wtEquipPanel:Wnd("WBP_WarehouseEquipSlotView_1", UIWidgetBase)
    local wtEuqipSlotView = self._wtEquipPanel:Wnd("WBP_WarehouseEquipSlotView", UIWidgetBase)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtEuqipSlotView_3)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtEuqipSlotView_5)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtEuqipSlotView_8)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtEuqipSlotView_9)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtEuqipSlotView_1)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtEuqipSlotView)
    local wtDFCommonCheckBoxWithText = self._wtEquipPanel:Wnd("wtDFCommonCheckBoxWithText", UIWidgetBase)
    local wtSlotCompLoadBtn = self._wtEquipPanel:Wnd("WBP_SlotCompLoadBtn_PC", UIWidgetBase)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtDFCommonCheckBoxWithText)
    self._navGroupPlayerEquip:AddNavWidgetToArray(wtSlotCompLoadBtn)
    self._navGroupPlayerEquip:AddNavWidgetToArray(self._wtRentalTips)
    self._navGroupPlayerEquip:SetAutoUseRootGeometrySize(false)
    self._navGroupPlayerEquip:SetNavSelectorWidgetVisibility(true)
    self._navGroupPlayerEquip:SetRestoreOnFocusLostEnabled(false)
    local PlayerEquipNavStrategy = self._navGroupPlayerEquip:GetOwnerNavStrategy()
    if PlayerEquipNavStrategy then
      PlayerEquipNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
    end
    table.insert(self._navGroupsMap, {
      navGroup = self._navGroupPlayerEquip,
      rootWidget = _wtPlayerEquipCanvasPanel
    })
  end
  local _wtEquipVerticalBox = self._wtEquipPanel:Wnd("DFVerticalBox_0", UIWidgetBase)
  local _wtEuqipMainScrollBox = self._wtEquipPanel:Wnd("wtMainScrollBox", UIWidgetBase)
  if not self._navGroupEquipBox then
    self._navGroupEquipBox = WidgetUtil.RegisterNavigationGroup(_wtEquipVerticalBox, self, "LuaExtension")
  end
  InventoryNavManager.backpackNavGroup = self._navGroupEquipBox
  if self._navGroupEquipBox then
    self._navGroupEquipBox:AddNavWidgetToArray(_wtEquipVerticalBox)
    self._navGroupEquipBox:SetScrollRecipient(_wtEuqipMainScrollBox)
    self._navGroupEquipBox.OnNavGroupFocusReceivedEvent:Add(self._OnEquipBoxNavGroupFocusReceived, self)
    self._navGroupEquipBox:SetAnalogCursorStickySlowdownFactor(0.8)
    self._navGroupEquipBox:SetNavSelectorWidgetVisibility(true)
    self._navGroupEquipBox:SetRestoreOnFocusLostEnabled(false)
    local equipBoxNavStrategy = self._navGroupEquipBox:GetOwnerNavStrategy()
    if equipBoxNavStrategy then
      equipBoxNavStrategy:SetHitPadding(5.0)
      equipBoxNavStrategy:SetHittestFallbackConfig(EGPUINavHittestFallbackType.Horizental, false, false)
      equipBoxNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
    end
    table.insert(self._navGroupsMap, {
      navGroup = self._navGroupEquipBox,
      rootWidget = _wtEquipVerticalBox
    })
  end
  self:CreateWarhouseTabNavGroup()
  local _wtWarehouse = self._wtWarehousePanel:Wnd("wtWarehouse", UIWidgetBase)
  local _wtWarehouseScrollBox = _wtWarehouse:Wnd("wtDepositScrollBox", UIWidgetBase)
  if not self._NavGroupWareHouse then
    self._NavGroupWareHouse = WidgetUtil.RegisterNavigationGroup(_wtWarehouse, self, "LuaExtension")
  end
  InventoryNavManager.warehousePanel = self._NavGroupWareHouse
  if self._NavGroupWareHouse then
    InventoryNavManager.warehouseNavGroup = self._NavGroupWareHouse
    self._NavGroupWareHouse:AddNavWidgetToArray(_wtWarehouse)
    self._NavGroupWareHouse:SetScrollRecipient(_wtWarehouseScrollBox)
    self._NavGroupWareHouse:SetNavSelectorWidgetVisibility(true)
    self._NavGroupWareHouse.OnNavGroupFocusReceivedEvent:Add(self._OnEquipWareHouseFocusReceived, self)
    self._NavGroupWareHouse:SetAnalogCursorStickySlowdownFactor(0.8)
    self._NavGroupWareHouse:SetRestoreOnFocusLostEnabled(false)
    self._NavGroupWareHouse:SetAutoScrollDestination(0)
    local wareHouseNavStrategy = self._NavGroupWareHouse:GetOwnerNavStrategy()
    if wareHouseNavStrategy then
      wareHouseNavStrategy:SetHitPadding(5.0)
      wareHouseNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      wareHouseNavStrategy:SetBestFocusWidgetDefaultType(EGPUINavGroupBestDefaultType.TopLeft)
    end
    table.insert(self._navGroupsMap, {
      navGroup = self._NavGroupWareHouse,
      rootWidget = self._wtWarehousePanel
    })
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1102-1143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_RegisterWarehouseNavGroup]
WarehouseMain_HD.RegisterWarehouseNavGroup = function(self)
  local _wtWarehouse = self._wtWarehousePanel:Wnd("wtWarehouse", UIWidgetBase)
  local _wtWarehouseScrollBox = _wtWarehouse:Wnd("wtDepositScrollBox", UIWidgetBase)
  if not self._NavGroupWareHouse then
    self._NavGroupWareHouse = WidgetUtil.RegisterNavigationGroup(_wtWarehouse, self, "LuaExtension")
  end
  InventoryNavManager.warehousePanel = self._NavGroupWareHouse
  if self._NavGroupWareHouse then
    InventoryNavManager.warehouseNavGroup = self._NavGroupWareHouse
    self._NavGroupWareHouse:AddNavWidgetToArray(_wtWarehouse)
    self._NavGroupWareHouse:SetScrollRecipient(_wtWarehouseScrollBox)
    self._NavGroupWareHouse.OnNavGroupFocusReceivedEvent:Add(self._OnEquipWareHouseFocusReceived, self)
    self._NavGroupWareHouse:SetAnalogCursorStickySlowdownFactor(0.8)
    self._NavGroupWareHouse:SetNavSelectorWidgetVisibility(true)
    self._NavGroupWareHouse:SetRestoreOnFocusLostEnabled(false)
    self._NavGroupWareHouse:SetAutoScrollDestination(0)
    local wareHouseNavStrategy = self._NavGroupWareHouse:GetOwnerNavStrategy()
    if wareHouseNavStrategy then
      wareHouseNavStrategy:SetHitPadding(5.0)
      wareHouseNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      wareHouseNavStrategy:SetHittestFallbackConfig(EGPUINavHittestFallbackType.Horizental, false, false)
      wareHouseNavStrategy:SetBestFocusWidgetDefaultType(EGPUINavGroupBestDefaultType.TopLeft)
    end
    table.insert(self._navGroupsMap, {
      navGroup = self._NavGroupWareHouse,
      rootWidget = self._wtWarehousePanel
    })
  end
  _wtWarehouse.WarehouseNavGroup = self._NavGroupWareHouse
  if self._NavGroupWareHouse ~= nil then
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1146-1177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_RegisterBackpackNavGroup]
WarehouseMain_HD.RegisterBackpackNavGroup = function(self)
  local _wtEquipVerticalBox = self._wtEquipPanel:Wnd("DFVerticalBox_0", UIWidgetBase)
  local _wtEuqipMainScrollBox = self._wtEquipPanel:Wnd("wtMainScrollBox", UIWidgetBase)
  if not self._navGroupEquipBox then
    self._navGroupEquipBox = WidgetUtil.RegisterNavigationGroup(_wtEquipVerticalBox, self, "LuaExtension")
  end
  InventoryNavManager.backpackNavGroup = self._navGroupEquipBox
  if self._navGroupEquipBox then
    self._navGroupEquipBox:AddNavWidgetToArray(_wtEquipVerticalBox)
    self._navGroupEquipBox:SetScrollRecipient(_wtEuqipMainScrollBox)
    self._navGroupEquipBox.OnNavGroupFocusReceivedEvent:Add(self._OnEquipBoxNavGroupFocusReceived, self)
    self._navGroupEquipBox:SetAnalogCursorStickySlowdownFactor(0.8)
    self._navGroupEquipBox:SetNavSelectorWidgetVisibility(true)
    self._navGroupEquipBox:SetRestoreOnFocusLostEnabled(false)
    local equipBoxNavStrategy = self._navGroupEquipBox:GetOwnerNavStrategy()
    if equipBoxNavStrategy then
      equipBoxNavStrategy:SetHitPadding(5.0)
      equipBoxNavStrategy:SetHittestFallbackConfig(EGPUINavHittestFallbackType.Horizental, false, false)
      equipBoxNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
    end
    table.insert(self._navGroupsMap, {
      navGroup = self._navGroupEquipBox,
      rootWidget = _wtEquipVerticalBox
    })
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1179-1215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_RemoveNavGroup]
WarehouseMain_HD.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._navGroupPlayerEquip then
    self._navGroupPlayerEquip:ClearCustomSimulateMouseKeyConfigName()
    self._navGroupPlayerEquip = nil
  end
  if self._NavGroupPlayerTips then
    self._NavGroupPlayerTips = nil
  end
  if self._navGroupEquipBox then
    self._navGroupEquipBox:ClearCustomSimulateMouseKeyConfigName()
    self._navGroupEquipBox = nil
  end
  if self._navGroupWarehouseTab then
    self._navGroupWarehouseTab = nil
  end
  if self._NavGroupWareHouse then
    self._NavGroupWareHouse:ClearCustomSimulateMouseKeyConfigName()
    self._NavGroupWareHouse = nil
  end
  local navMgr = UGPUINavigationManager.Get(GetGameInstance())
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @WarehouseMain_HD.lua, lines 1217-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_IsUsingGamepad]
WarehouseMain_HD.IsUsingGamepad = function(self)
  local curInputType = UGPInputHelper.GetCurrentInputType(self)
  local bIsGamepad = curInputType == EGPInputType.Gamepad
  return bIsGamepad
end

-- Original source @WarehouseMain_HD.lua, lines 1223-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnGlobalSwapItem]
WarehouseMain_HD.OnGlobalSwapItem = function(self, bIsSwapItem)
  if not IsHD() then
    return
  end
  InventoryNavManager.UpdateInputSummaryOnDrag(true)
  UDFNavigationSelectorBase.SetForceHideSelectorRoot(bIsSwapItem)
  if WidgetUtil.IsGamepad() and bIsSwapItem == true then
    self:_SetEnableHeroInfoBtns(false)
  else
    self:_SetEnableHeroInfoBtns(true)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1239-1241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnGlobalItemPopViewOpened]
WarehouseMain_HD.OnGlobalItemPopViewOpened = function(self, bOpened)
  self:_InternalSetInputSummary()
end

-- Original source @WarehouseMain_HD.lua, lines 1244-1259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_EnableInputTypeChangedHandle]
WarehouseMain_HD.EnableInputTypeChangedHandle = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._onNotifyInputTypeChangedHandle then
      self._onNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
  elseif self._onNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._onNotifyInputTypeChangedHandle)
    self._onNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1262-1280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_HandleInputTypeChanged]
WarehouseMain_HD.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType ~= EGPInputType.Gamepad then
    InventoryNavManager.ExitSwapItemMode()
    if self._wtEquipPanel and self._wtEquipPanel.CloseHoverTips then
      self._wtEquipPanel:CloseHoverTips()
    end
  end
  self._wtWarehousePanel:OnInputTypeChanged(inputType)
end

-- Original source @WarehouseMain_HD.lua, lines 1283-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:MoveFocusAreaToLeft]
WarehouseMain_HD.MoveFocusAreaToLeft = function(self)
  self:MoveFocusAreaByIndex(true)
end

-- Original source @WarehouseMain_HD.lua, lines 1287-1289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:MoveFocusAreaToRight]
WarehouseMain_HD.MoveFocusAreaToRight = function(self)
  self:MoveFocusAreaByIndex(false)
end

-- Original source @WarehouseMain_HD.lua, lines 1291-1344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:MoveFocusAreaByIndex]
WarehouseMain_HD.MoveFocusAreaByIndex = function(self, bIsLeft)
  if not IsHD() then
    return
  end
  if Module.CommonWidget:GetOpenedPopItemView() ~= nil or Module.ItemDetail:GetIsSplitPanelOpened() == true then
    return
  end
  if WidgetUtil.IsUsingFreeAnalogCursor() == true then
    return
  end
  local enableNavGroupMap = {}
  local curSelectNavGroupIndex = 0
  local bCurrentFocusInMainNavGroup = false
  for index, value in ipairs(self._navGroupsMap) do
    local navGroup = value.navGroup
    if navGroup and navGroup:IsGroupEnabled() == true then
      table.insert(enableNavGroupMap, value)
      local navGroupRootWidget = value.rootWidget
      if navGroupRootWidget and UGPUINavigationUtils.IsWidgetInFocusPath(0, navGroupRootWidget) == true then
        curSelectNavGroupIndex = #enableNavGroupMap - 1
        bCurrentFocusInMainNavGroup = true
      end
    end
  end
  local nextNavStep = 0
  if bCurrentFocusInMainNavGroup == true then
    if bIsLeft == true then
      nextNavStep = -1
    else
      nextNavStep = 1
    end
  end
  local nextTargetGroupIndex = (curSelectNavGroupIndex + nextNavStep + #enableNavGroupMap) % #enableNavGroupMap
  nextTargetGroupIndex = nextTargetGroupIndex + 1
  local nextNavGroupMap = enableNavGroupMap[nextTargetGroupIndex]
  if nextNavGroupMap and nextNavGroupMap.navGroup then
    InventoryNavManager.TryFocusAfterSwitchTab(nextNavGroupMap.navGroup)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1347-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_SetEnableHeroInfoBtns]
WarehouseMain_HD.SetEnableHeroInfoBtns = function(self, bEnable)
  if not IsHD() then
    return
  end
  local wtDFCommonCheckBoxWithText = self._wtEquipPanel:Wnd("wtDFCommonCheckBoxWithText", UIWidgetBase)
  local wtSlotCompLoadBtn = self._wtEquipPanel:Wnd("WBP_SlotCompLoadBtn_PC", UIWidgetBase)
  if wtDFCommonCheckBoxWithText then
    wtDFCommonCheckBoxWithText:SetIsEnabled(bEnable)
  end
  if wtSlotCompLoadBtn then
    wtSlotCompLoadBtn:SetIsEnabled(bEnable)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1367-1379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:GetIconWidgetByAction]
WarehouseMain_HD.GetIconWidgetByAction = function(self, actionName)
  if actionName == nil then
    return nil
  end
  for _, config in ipairs(self.defaultKeyBindings) do
    if config.ActionOrAxisName == actionName then
      return self.mapCfg2KeyIconWidgets[config]
    end
  end
  return nil
end

-- Original source @WarehouseMain_HD.lua, lines 1381-1393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:BindIconWidgetHolding]
WarehouseMain_HD.BindIconWidgetHolding = function(self, actionName, bDisplayIpnut, actionHandle)
  if actionName == nil or actionHandle == nil then
    return
  end
  if bDisplayIpnut == true then
    targetIconWidget:SetLongPressBindingByInputMonitor(actionHandle)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1395-1407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:UnBindIconWidgetHolding]
WarehouseMain_HD.UnBindIconWidgetHolding = function(self, actionName, bDisplayIpnut)
  if actionName == nil then
    return
  end
  if bDisplayIpnut == true then
    targetIconWidget:HideLongPressKeyIconState()
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1409-1411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_DisableDynamicNavConfig]
WarehouseMain_HD.DisableDynamicNavConfig = function(self)
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

-- Original source @WarehouseMain_HD.lua, lines 1413-1416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_EnableShowTips]
WarehouseMain_HD.EnableShowTips = function(self)
  self._EnableTipsInEquipBox = true
end

-- Original source @WarehouseMain_HD.lua, lines 1418-1420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_DisableShowTips]
WarehouseMain_HD.DisableShowTips = function(self)
  self._EnableTipsInEquipBox = false
end

-- Original source @WarehouseMain_HD.lua, lines 1422-1426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_DisableShoulderTips]
WarehouseMain_HD.DisableShoulderTips = function(self)
  self._wtEquipPanel:ShowShoulderTips(false)
  self._wtEquipPanel:ShowShoulderTipsInEquipValue(false)
  self:ShowShoulderTips(false)
end

-- Original source @WarehouseMain_HD.lua, lines 1428-1440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:ShowShoulderTips]
WarehouseMain_HD.ShowShoulderTips = function(self, bShouldShow)
  if bShouldShow == true and not WidgetUtil.IsUsingFreeAnalogCursor() then
    self._wtLeftShoulderKey:SelfHitTestInvisible()
    self._wtLeftShoulderKey:SetOnlyDisplayOnGamepad(true)
    self._wtRightShoulderKey:SelfHitTestInvisible()
    self._wtRightShoulderKey:SetOnlyDisplayOnGamepad(true)
  else
    self._wtLeftShoulderKey:Collapsed()
    self._wtRightShoulderKey:Collapsed()
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1510-1520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:FocusWarehouseTab]
WarehouseMain_HD.FocusWarehouseTab = function(self)
end

-- Original source @WarehouseMain_HD.lua, lines 1522-1544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:CreateWarhouseTabNavGroup]
WarehouseMain_HD.CreateWarhouseTabNavGroup = function(self)
  local _wtWarehouseTab = self._wtWarehousePanel:Wnd("wtWarehouseTab", UIWidgetBase)
  if not self._navGroupWarehouseTab then
    self._navGroupWarehouseTab = WidgetUtil.RegisterNavigationGroup(_wtWarehouseTab, self, "Hittest")
    self._navGroupWarehouseTab.OnNavGroupFocusReceivedEvent:Add(self._OnWarehouseTabNavGroupFocusReceived, self)
    self._navGroupWarehouseTab:SetAnalogCursorStickySlowdownFactor(0.8)
  end
  InventoryNavManager.warehouseTabPanel = self._navGroupWarehouseTab
  if self._navGroupWarehouseTab then
    WidgetUtil.BindCustomBoundaryNavRule(self._navGroupWarehouseTab, self._CustomBoundaryRule, self)
    local wtWarehouseTabDepositScrollBox = self._wtWarehousePanel:Wnd("wtDepositTabScrollBox", UIWidgetBase)
    self._navGroupWarehouseTab:AddNavWidgetToArray(_wtWarehouseTab)
    self._navGroupWarehouseTab:SetNavSelectorWidgetVisibility(true)
    self._navGroupWarehouseTab:SetScrollRecipient(wtWarehouseTabDepositScrollBox)
    local warehouseTabNavStrategy = self._navGroupWarehouseTab:GetOwnerNavStrategy()
    if warehouseTabNavStrategy then
      warehouseTabNavStrategy:SetHitPadding(5.0)
      warehouseTabNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
    end
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1546-1554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_CreateWarhouseTabNavGroupProxy]
WarehouseMain_HD.CreateWarhouseTabNavGroupProxy = function(self)
  if targetItemView ~= nil then
    WidgetUtil.SetUserFocusToWidget(self._wtWarehousePanel._wtSellBtn, true)
  end
  if self._CreateTabNavGroupTimerHandle then
    self._CreateTabNavGroupTimerHandle:Stop()
    self._CreateTabNavGroupTimerHandle = nil
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1556-1558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnNavigationChangedFocus]
WarehouseMain_HD.OnNavigationChangedFocus = function(self)
  self._wtEquipPanel:CloseHoverTips()
end

-- Original source @WarehouseMain_HD.lua, lines 1560-1564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_OnUsingFreeAnalogCursorStateChanged]
WarehouseMain_HD.OnUsingFreeAnalogCursorStateChanged = function(self, bNewState)
  if bNewState == true then
    self:_DisableShoulderTips()
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1566-1576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_CustomBoundaryRule]
WarehouseMain_HD.CustomBoundaryRule = function(self, direction)
  local _wtWarehouseTab = self._wtWarehousePanel:Wnd("WBP_WarehouseExpansionButton_Pc", self)
  if direction == EUINavigation.Down then
    return _wtWarehouseTab
  elseif direction == EUINavigation.Up then
    return self._wtWarehousePanel._wtSellBtn
  else
    return nil
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1580-1626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:CheckAndScrollWarehouseOnFocus]
WarehouseMain_HD.CheckAndScrollWarehouseOnFocus = function(self, focusedWidget)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if WidgetUtil.IsUsingFreeAnalogCursor() then
    return
  end
  if not focusedWidget then
    return
  end
  local _wtWarehouse = self._wtWarehousePanel:Wnd("wtWarehouse", UIWidgetBase)
  if not _wtWarehouse or not UGPUINavigationUtils.IsWidgetInFocusPath(0, _wtWarehouse) then
    return
  end
  if not self._NavGroupWareHouse then
    return
  end
  local lastNavType = self._NavGroupWareHouse:GetLastNavigationType()
  if not lastNavType then
    return
  end
  local EUINavigation = import("EUINavigation")
  local navigationDirection
  if lastNavType == EUINavigation.Up then
    navigationDirection = "up"
  elseif lastNavType == EUINavigation.Down then
    navigationDirection = "down"
  else
    return
  end
  local bShouldScroll = self:_CheckIfShouldScrollWarehouse(focusedWidget, navigationDirection)
  if bShouldScroll then
    self:_ScrollWarehouseByDirection(navigationDirection)
  end
end

-- Original source @WarehouseMain_HD.lua, lines 1632-1685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_CheckIfShouldScrollWarehouse]
WarehouseMain_HD.CheckIfShouldScrollWarehouse = function(self, focusedWidget, navigationDirection)
  if not focusedWidget or not navigationDirection then
    return false
  end
  local _wtWarehouse = self._wtWarehousePanel:Wnd("wtWarehouse", UIWidgetBase)
  local _wtWarehouseScrollBox = _wtWarehouse:Wnd("wtDepositScrollBox", UIWidgetBase)
  local _wtDepositSlotView = _wtWarehouse:Wnd("wtDepositSlotView", UIWidgetBase)
  if not _wtWarehouseScrollBox or not _wtDepositSlotView then
    return false
  end
  local scrollOffset = _wtWarehouseScrollBox:GetScrollOffset()
  local viewportTop, viewportBottom = _wtDepositSlotView:GetShowRange(scrollOffset, 0)
  local viewportHeight = viewportBottom - viewportTop
  local itemSize = ItemConfig.DefaultItemViewSize
  local rowHeight = itemSize
  local twoRowsHeight = rowHeight * 2
  local focusedGeometry = focusedWidget:GetCachedGeometry()
  local slotViewGeometry = _wtDepositSlotView:GetCachedGeometry()
  local focusedPos = slotViewGeometry:AbsoluteToLocal(focusedGeometry:GetAbsolutePosition())
  local focusedTop = focusedPos.Y
  local focusedBottom = focusedTop + focusedGeometry:GetLocalSize().Y
  local relativeTop = focusedTop - viewportTop
  local relativeBottom = focusedBottom - viewportTop
  if navigationDirection == "up" and (twoRowsHeight > relativeTop and relativeTop >= -rowHeight or twoRowsHeight > relativeBottom and 0 < relativeBottom) then
    return true
  end
  if navigationDirection == "down" and (relativeTop > viewportHeight - twoRowsHeight and relativeTop < viewportHeight + rowHeight or relativeBottom > viewportHeight - twoRowsHeight and viewportHeight >= relativeBottom) then
    return true
  end
  return false
end

-- Original source @WarehouseMain_HD.lua, lines 1688-1718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WarehouseMain_HD][string:_ScrollWarehouseByDirection]
WarehouseMain_HD.ScrollWarehouseByDirection = function(self, direction)
  if not direction then
    return
  end
  local _wtWarehouse = self._wtWarehousePanel:Wnd("wtWarehouse", UIWidgetBase)
  local _wtWarehouseScrollBox = _wtWarehouse:Wnd("wtDepositScrollBox", UIWidgetBase)
  local _wtDepositSlotView = _wtWarehouse:Wnd("wtDepositSlotView", UIWidgetBase)
  if not _wtWarehouseScrollBox or not _wtDepositSlotView then
    return
  end
  local currentOffset = _wtWarehouseScrollBox:GetScrollOffset()
  local maxOffset = _wtWarehouseScrollBox:GetScrollOffsetOfEnd()
  local itemSize = ItemConfig.DefaultItemViewSize
  local rowHeight = itemSize
  local scrollAmount = rowHeight * 2
  local targetOffset = currentOffset
  if direction == "up" then
    targetOffset = math.max(0, currentOffset - scrollAmount)
  elseif direction == "down" then
    targetOffset = math.min(maxOffset, currentOffset + scrollAmount)
  end
  if targetOffset ~= currentOffset then
    _wtWarehouseScrollBox:ScrollToOffset(targetOffset, 0.5, 0.05)
  end
end

return WarehouseMain_HD
