-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD
-- Debug sources: @LootingMainView_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingMainView_HD = {}

-- Original source @LootingMainView_HD.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:Ctor].<upvalue:log>
LootingMainView_HD.Ctor = function(...)
  loginfo("[LootingMainView_HD]", ...)
end

-- Original source @LootingMainView_HD.lua, lines 79-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:Ctor]
LootingMainView_HD.Ctor__L79_162 = function(self)
  logerror("LootingMainView_HD:Ctor")
  InventoryNavManager.Reset()
  log("Ctor")
  self.pickupType = nil
  self.interactors = {}
  self.closeActionHandle = nil
  self:_InitMainTabs()
  self._wtRootCanvas = self:Wnd("wtRootCanvas", UIWidgetBase)
  self._wtCaptureImg = self:Wnd("wtCaptureImg", CharacterCaptureUtil)
  self._wtCaptureImg:SetUseSimpleFaceAnim(true)
  self._wtPriceDetailPanel = self:Wnd("wtPriceDetailPanel", LootPriceDetail)
  self._wtWeightBtn = self:Wnd("LootPriceWeightBtn", CommonLoadButton)
  self._wtLootEquipPanel = self:Wnd("wtLootEquipPanel_1", LootEquipPanel_HD)
  self._wtLootBackpackPanel = self:Wnd("wtLootBackpackPanel", LootBackpackPanelV2_HD)
  self._wtLootRoot = self:Wnd("wtLootRoot", UIWidgetBase)
  self._wtLootPickupTitlePanel = self:Wnd("wtLootPickupTitlePanel", LootPickupTitlePanel)
  self._wtLootingLitter = self:Wnd("WBP_LootingLitter_Pc", LootingLitter_HD)
  InventoryNavManager.litterPanel = self._wtLootingLitter
  self._wtLootDeadbodyPanel = self:Wnd("wtLootDeadbodyPanel", LootDeadbodyPanel_HD)
  self._wtAutoLootingWidget = self:Wnd("WBP_LootingAutomaticHandlePickup", LootingAutomaticHandlePickup)
  self._wtGameRemainTime = self:Wnd("wtGameRemainTime", UITextBlock)
  self._wtAutoSnapArea = self:Wnd("wtAutoSnapArea", UIWidgetBase)
  self._wtBlur = self:Wnd("wtBlur", UIWidgetBase)
  self._wtFashionBtn = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtFashionBtn:Event("OnCheckStateChanged", self._OnFashionBtnCheckStateChanged, self)
  self._wtTeammateSigns = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._wtTeammate1Sign = self:Wnd("WBP_LootingMark", UIWidgetBase)
  self._wtTeammate1No = self._wtTeammate1Sign:Wnd("DFTextBlock", UITextBlock)
  self._wtTeammate1Bg = self._wtTeammate1Sign:Wnd("DFImage_217", UIImage)
  self._wtTeammate2Sign = self:Wnd("WBP_LootingMark_1", UIWidgetBase)
  self._wtTeammate2No = self._wtTeammate2Sign:Wnd("DFTextBlock", UITextBlock)
  self._wtTeammate2Bg = self._wtTeammate2Sign:Wnd("DFImage_217", UIImage)
  self._showShoulderTips = true
  self:_InitDragDropPanel()
  if IsHD() then
    self:InitWHContainerViewConfig()
    self:CreateDiscardFocusItem()
    self.bHoverItemViewUseAnimByGamepad = false
    self.ItemInUsingAnim = nil
  end
  self._DFHorizontalBox_1 = self:Wnd("DFLootingSpecialStatusBox", UIWidgetBase)
  self._DFHorizontalBox_1.Slot:SetZOrder(25)
  self._breathingBarInsId = nil
  self._falloutBarInsId = nil
  self._falloutPollTimer = nil
  self._falloutAutoHideTimer = nil
  self._wtTimeBox = self:Wnd("TimeBox", UIWidgetBase)
  self._wtLootingKeyMapping = self:Wnd("wtLootingKeyMapping", LootingKeyMapping_HD)
  if IsHD() then
    self._wtLeftShoulderKeyLeft = self:Wnd("KeyIcon_04", HDKeyIconBox)
    self._wtRightShoulderKeyLeft = self:Wnd("KeyIcon_03", HDKeyIconBox)
    self._wtLeftShoulderKeyMid = self:Wnd("KeyIcon_01", HDKeyIconBox)
    self._wtRightShoulderKeyMid = self:Wnd("KeyIcon_02", HDKeyIconBox)
    self._wtLeftShoulderKeyRight = self:Wnd("KeyIcon_05", HDKeyIconBox)
    self._wtRightShoulderKeyRight = self:Wnd("KeyIcon_06", HDKeyIconBox)
    self._wtLeftShoulderKeyLeft:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0.0, false)
    self._wtRightShoulderKeyLeft:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0.0, false)
    self._wtLeftShoulderKeyMid:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0.0, false)
    self._wtRightShoulderKeyMid:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0.0, false)
    self._wtLeftShoulderKeyRight:InitByDisplayInputActionName("Common_SwitchToPrevTab_Trigger", true, 0.0, false)
    self._wtRightShoulderKeyRight:InitByDisplayInputActionName("Common_SwitchToNextTab_Trigger", true, 0.0, false)
  end
  self._wtDFImage_Line_1 = self:Wnd("DFImage_Line_1", UIImage)
  self._wtDFImage_Line_2 = self:Wnd("DFImage_Line_2", UIImage)
  self._wtPeakMatchNotice = self:Wnd("WBP_Looting_PeakMatch", LootingPeekMatchNotice)
end

-- Original source @LootingMainView_HD.lua, lines 164-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:InitPanel]
LootingMainView_HD.InitPanel = function(self, pickupType, interactors, bRefreshAppearance)
  bRefreshAppearance = setdefault(bRefreshAppearance, false)
  log("InitPanel", pickupType, interactors)
  self.pickupType = pickupType
  self.interactors = interactors
  InventoryNavManager.SetPickUpType(pickupType)
  local bShowPlayerDeadbody = false
  if pickupType == nil then
    self._wtLootRoot:Collapsed()
    self:BP_SetRightDiscardType(true)
    InventoryNavManager.FocusToDefaultFocusPoint()
    self:RefreshAutoLootWidgetVisibility(true)
    return
  end
  self._wtLootRoot:SelfHitTestInvisible()
  if pickupType == EGamePickupType.NearbyDeadBody then
    self._wtLootDeadbodyPanel:SelfHitTestInvisible()
    self._wtLootingLitter:Collapsed()
    self._bShowPlayerDeadbody = true
    if bRefreshAppearance then
      self._wtLootDeadbodyPanel:RefreshAppearance()
    end
    self:BP_SetRightDiscardType(false)
  else
    self._wtLootDeadbodyPanel:Collapsed()
    self._wtLootingLitter:SelfHitTestInvisible()
    if pickupType == EGamePickupType.NearbyPickups then
      self._wtLootingLitter:InitContainerSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby)
    elseif pickupType == EGamePickupType.SceneBox then
      self._wtLootingLitter:InitContainerSlot(ESlotType.NearbyContainer, ESlotGroup.Nearby)
    elseif pickupType == EGamePickupType.DropContainer then
      local dropContainerSlot = Server.LootingServer:GetDropContainerSlot()
      if dropContainerSlot then
        self._wtLootingLitter:InitContainerSlot(dropContainerSlot.SlotType, dropContainerSlot:GetSlotGroup())
      end
    end
    self:BP_SetRightDiscardType(true)
  end
  self._bShowPlayerDeadbody = bShowPlayerDeadbody
  self._wtLootPickupTitlePanel:InitPanel(pickupType, interactors)
  InventoryNavManager.FocusToDefaultFocusPoint()
end

-- Original source @LootingMainView_HD.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:IsBagView]
LootingMainView_HD.IsBagView = function(self)
  return self.pickupType == nil
end

-- Original source @LootingMainView_HD.lua, lines 216-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:OnShowBegin]
LootingMainView_HD.OnShowBegin = function(self)
  if Module.Looting.Field.bIsPreCreatingUI then
    Module.Looting.Field.bIsPreCreatingUI = false
  else
    Facade.GameFlowManager:AddHUDState("GHS_RealOpenBag", nil, true)
    if ItemOperaTool.bIsInCollectionRoom or Module.Looting:IsCreatingUIForCollectionRoom() then
      Facade.GameFlowManager:AddHUDState("GHS_CollectionRoomOpenBag", nil, true)
    end
  end
  Module.Inventory:SetInvSlotViewType(Module.Inventory.Config.EInvSlotViewType.Default)
  self._wtFashionBtn:SetIsChecked(Module.LobbyDisplay:GetCharacterDisplayEquipment(), false)
  self:RefreshAutoLootWidgetVisibility()
  self._wtDFImage_Line_1:Collapsed()
  self._wtDFImage_Line_2:Collapsed()
  local priceWidget = self._wtLootBackpackPanel:GetPriceWidget()
  if Facade.GameFlowManager:IsInOBMode() then
    self.wtMainTabsNavigator:Collapsed()
    self._wtWeightBtn:Collapsed()
    self._wtLootingKeyMapping:Collapsed()
    priceWidget:SelfHitTestInvisible()
    self._wtTimeBox:SelfHitTestInvisible()
    self._wtFashionBtn:Collapsed()
  elseif ItemOperaTool.bIsInCollectionRoom or Module.Looting:IsCreatingUIForCollectionRoom() then
    self.wtMainTabsNavigator:Collapsed()
    self._wtWeightBtn:Collapsed()
    self._wtLootingKeyMapping:SelfHitTestInvisible()
    priceWidget:Collapsed()
    self._wtTimeBox:Collapsed()
    self._wtFashionBtn:SelfHitTestInvisible()
  else
    self.wtMainTabsNavigator:SelfHitTestInvisible()
    self._wtWeightBtn:SelfHitTestInvisible()
    self._wtLootingKeyMapping:SelfHitTestInvisible()
    self.wtMainTabsNavigator:BindActions()
    priceWidget:SelfHitTestInvisible()
    self._wtTimeBox:SelfHitTestInvisible()
    self._wtFashionBtn:SelfHitTestInvisible()
  end
  if InGameController:Get():IsSOLPeakRanksGame() then
    self._wtPeakMatchNotice:SelfHitTestInvisible()
  else
    self._wtPeakMatchNotice:Collapsed()
  end
end

-- Original source @LootingMainView_HD.lua, lines 263-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:OnShow]
LootingMainView_HD.OnShow = function(self)
  LootingLogic.GPMReportOpenLoot(true)
  self:_AddEvents()
  self._wtMainTabs:RefreshTab()
  InventoryNavManager.deadbodyPanel = self._wtLootDeadbodyPanell
  if not ItemOperaTool.bIsInCollectionRoom and not Module.Looting:IsCreatingUIForCollectionRoom() then
    LuaTickController:Get():RegisterTick(self)
  end
  Server.LootingServer:ServerCheckFrequentDataUpdated()
  Server.InventoryServer:CalculateLootingAllCarryItemsWeight()
  Module.CommonWidget:SetAutoSnapEnabled(true)
  self:_RefreshTab()
  LootingConfig.Events.evtOpenLootingUI:Invoke()
  self:PlayWidgetAnim(self.Anima_LootPickupView_In, 1, EUMGSequencePlayMode.Forward, 1, true)
  LootingAudioLogic.Play_LootOpen()
  self:_RefreshLootingTeammates()
  if IsHD() then
    self:_RegisterNavGroup()
    self:CheckAndSetMovementInput()
    Module.CommonWidget:SetGamepadSwapItem(false)
    Module.CommonWidget:EnableGamepadSwapItem(true)
    Module.CommonWidget:EnableGamepadCarryItemFromPop(true)
    Module.CommonWidget:EnableGamepadItemShortcutKey(true)
    self:_EnableInputTypeChangedHandle(true)
    self:EnableGamepadInputShorts(true)
    self._curShowTipsIndex = 0
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
    self:EnableForceUIOnlyByGamepad(true)
    self.bHoverItemViewUseAnimByGamepad = false
    self.ItemInUsingAnim = nil
    self:_SetEnableHeroInfoBtns(true)
    local navMgr = WidgetUtil.GetNavigationMgr()
    if self._usingFreeAnalogCursorStateChangedEventHandle then
      navMgr.OnUsingFreeAnalogCursorStateChanged:Remove(self._usingFreeAnalogCursorStateChangedEventHandle)
      self._usingFreeAnalogCursorStateChangedEventHandle = nil
    end
    self._usingFreeAnalogCursorStateChangedEventHandle = navMgr.OnUsingFreeAnalogCursorStateChanged:Add(CreateCPlusCallBack(self._OnUsingFreeAnalogCursorStateChanged, self))
    self:EnableGamepadInputShorts(true)
  end
  local hudLayerController = Facade.UIManager:GetHUDLayerController()
  if hudLayerController then
    self:_CheckShowOrHideBreathingBar(hudLayerController.state)
  end
  self:_StartFalloutPollTimer()
  InventoryNavManager.FocusToDefaultFocusPoint()
end

-- Original source @LootingMainView_HD.lua, lines 340-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:OnHide]
LootingMainView_HD.OnHide = function(self)
  LootingLogic.GPMReportOpenLoot(false)
  self:_RemoveEvents()
  self:_OnShowPriceDetailPanel(false)
  self:HideScoreHud()
  if not Facade.GameFlowManager:IsInOBMode() then
    self.wtMainTabsNavigator:UnbindActions()
  end
  LuaTickController:Get():RemoveTick(self)
  self:_CancelFalloutPollTimer()
  self:_CancelFalloutAutoHideTimer()
  Facade.GameFlowManager:RemoveHUDState("GHS_RealOpenBag", false, true)
  Facade.GameFlowManager:RemoveHUDState("GHS_CollectionRoomOpenBag", nil, true)
  Module.CommonWidget:SetAutoSnapEnabled(false)
  local pickupSlot = Server.InventoryServer:GetSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby)
  pickupSlot:ClearCachedLoc()
  LootingConfig.Events.evtCloseLootingUI:Invoke()
  Module.ItemDetail:CloseAllPopUI()
  if IsHD() then
    self:_RemoveNavGroup()
    self:CheckAndResetMovementInput()
    Module.CommonWidget:SetGamepadSwapItem(false)
    Module.CommonWidget:StopFocusItemView()
    Module.CommonWidget:EnableGamepadSwapItem(false)
    Module.CommonWidget:EnableGamepadCarryItemFromPop(false)
    Module.CommonWidget:EnableGamepadItemShortcutKey(false)
    self:_EnableInputTypeChangedHandle(false)
    self:EnableGamepadInputShorts(false)
    self:CloseHoverTips()
    self._curShowTipsIndex = 0
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self:EnableForceUIOnlyByGamepad(false)
    self.bHoverItemViewUseAnimByGamepad = false
    self.ItemInUsingAnim = nil
    local navMgr = WidgetUtil.GetNavigationMgr()
    if self._usingFreeAnalogCursorStateChangedEventHandle then
      navMgr.OnUsingFreeAnalogCursorStateChanged:Remove(self._usingFreeAnalogCursorStateChangedEventHandle)
      self._usingFreeAnalogCursorStateChangedEventHandle = nil
    end
    self:EnableGamepadInputShorts(false)
  end
  self._wtLootingKeyMapping:HideAllKeys()
  self:RefreshAutoLootWidgetVisibility(true)
end

-- Original source @LootingMainView_HD.lua, lines 415-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:CheckAndSetMovementInput]
LootingMainView_HD.CheckAndSetMovementInput = function(self)
  if GameSettings.MovementTypeInBackpackUI == 1 then
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, true)
    local GamepadInputSimulator = UGamepadInputSimulationManager.Get(GetGameInstance())
    local DFMGameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
    local InputTrigger = DFMGameplayInputManager:GetBestInputTriggerByName("Turn", true)
    local TurnViewKey = InputTrigger and InputTrigger:GetKey1()
    if TurnViewKey and TurnViewKey.KeyName == "Gamepad_LeftX" then
      GamepadInputSimulator:SetStickSimDPad(EStickSimDPadType.LeftStickSimulate)
    else
      GamepadInputSimulator:SetStickSimDPad(EStickSimDPadType.RightStickSimulate)
    end
    self.enabledMovementInput = true
  else
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
    self.enabledMovementInput = false
  end
end

-- Original source @LootingMainView_HD.lua, lines 435-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:CheckAndResetMovementInput]
LootingMainView_HD.CheckAndResetMovementInput = function(self)
  if self.enabledMovementInput then
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
    local GamepadInputSimulator = UGamepadInputSimulationManager.Get(GetGameInstance())
    GamepadInputSimulator:SetStickSimDPad(EStickSimDPadType.DontSimulate)
    self.enabledMovementInput = false
  end
end

-- Original source @LootingMainView_HD.lua, lines 444-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:Destroy]
LootingMainView_HD.Destroy = function(self)
  logerror("LootingMainView_HD:Destroy")
end

-- Original source @LootingMainView_HD.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:OnOpen]
LootingMainView_HD.OnOpen = function(self)
  logerror("LootingMainView_HD:OnOpen")
end

-- Original source @LootingMainView_HD.lua, lines 452-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:OnClose]
LootingMainView_HD.OnClose = function(self)
  logerror("LootingMainView_HD:OnClose")
  Facade.UIManager:ClearAllSubUI(self)
  InventoryNavManager.Reset()
end

-- Original source @LootingMainView_HD.lua, lines 458-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_AddEvents]
LootingMainView_HD.AddEvents = function(self)
  self:AddLuaEvent(LootingConfig.Events.evtLootEachItemSearchStart, self._OnLootEachItemSearchStart, self)
  self:AddLuaEvent(LootingConfig.Events.evtLootEachItemSearchDone, self._OnLootEachItemSearchDone, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDrop, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalHoverItemViewUseAnim, self._OnGlobalHoverItemViewUseAnim, self)
  self:AddLuaEvent(Server.ShopStationServer.Events.evtClientPreviewPlundering, self._OnClientPreviewPlundering, self)
  self:AddLuaEvent(Server.ShopStationServer.Events.evtShopStationItemMove, self._OnShopStationItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnLootingItemMove, self)
  local priceWidget = self._wtLootBackpackPanel:GetPriceWidget()
  self:AddLuaEvent(priceWidget.evtOnShowDetailPanel, self._OnShowPriceDetailPanel, self)
  self:AddLuaEvent(LootingConfig.Events.evtContainerLootingPlayerChange, self._RefreshLootingTeammates, self)
  self:AddLuaEvent(LootingConfig.Events.evtHideBreathingBar, self._HideBreathingBar, self)
  self:AddLuaEvent(LootingConfig.Events.evtHideFalloutBar, self._HideFalloutBar, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtShouldUseItemOnDraggingSummary, self._OnGlobalSwapItem, self)
  self:AddLuaEvent(DFMGlobalEvents.evtAutoLootOnPCEnabledOrNot, self._OnAutoLootOnPCEnabledOrNot, self)
  self:AddLuaEvent(LootingConfig.Events.evtAutoLootStateChange, self._OnAutoLootStateChange, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtIVMouseEnter, self._OnIVMouseEnter, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtIVMouseLeave, self._OnIVMouseLeave, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDrop, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  if not self.closeActionHandle then
    log("bind HD_CLOSE_LOOT_PANEL_ACTION")
    self.closeActionHandle = self:AddInputActionBinding(LootingConfig.HD_CLOSE_LOOT_PANEL_ACTION, EInputEvent.IE_Pressed, self._OnCloseLootPanelAction, self, EDisplayInputActionPriority.UI_Stack)
  end
  Module.CommonWidget:BindCommonIVInputLogic()
  if Facade.GameFlowManager:IsUseNewHUDFramework() then
    if not self._handle then
      local newHudManager = Facade.GameFlowManager:GetNewHUDManager()
      if isvalid(newHudManager) then
        self._handle = newHudManager.OnHUDStateChanged:Add(self._CheckShowOrHideBreathingBar, self)
      else
        logerror("LootingMainView_HD._AddEvents unable to get NewHudManager")
      end
    end
  else
    local hudLayerController = Facade.UIManager:GetHUDLayerController()
    self:AddLuaEvent(hudLayerController.evtOnHUDStateChanged, self._CheckShowOrHideBreathingBar, self)
  end
end

-- Original source @LootingMainView_HD.lua, lines 512-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_RemoveEvents]
LootingMainView_HD.RemoveEvents = function(self)
  self:RemoveAllLuaEvent()
  if self.closeActionHandle then
    log("unbind HD_CLOSE_LOOT_PANEL_ACTION")
    self:RemoveInputActionBinding(self.closeActionHandle)
    self.closeActionHandle = nil
  end
  Module.CommonWidget:UnbindCommonIVInputLogic()
  if Facade.GameFlowManager:IsUseNewHUDFramework() and self._handle then
    local newHudManager = Facade.GameFlowManager:GetNewHUDManager()
    if isvalid(newHudManager) then
      newHudManager.OnHUDStateChanged:Remove(self._handle)
    else
      logerror("LootingMainView_HD._RemoveEvents unable to get NewHudManager")
    end
    self._handle = nil
  end
end

-- Original source @LootingMainView_HD.lua, lines 536-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:Update]
LootingMainView_HD.Update = function(self, delta)
  local gs = InGameController:Get():GetGameState()
  if gs then
    self._wtGameRemainTime:SetText(gs:GetLeftTimeStr())
  end
end

-- Original source @LootingMainView_HD.lua, lines 543-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_InitMainTabs]
LootingMainView_HD.InitMainTabs = function(self)
  self._wtCaptureRoot = self:Wnd("wtCaptureRoot", UIWidgetBase)
  self._wtCharacterRoot = self:Wnd("wtCharacterRoot", UIWidgetBase)
  self._wtHealthRoot = self:Wnd("wtHealthRoot", SOLHealthMainView_HD)
  self._wtBagRoot = self:Wnd("wtBagRoot", UIWidgetBase)
  self._tabDataList = {}
  local mainTabNum = Module.Looting.Field:GetMainTabNum()
  for index = 1, mainTabNum do
    local tabTxt = LootingConfig.MainTabTxtList[index]
    local tabData = TabUIContentData:NewIns(index, tabTxt, true, "", true)
    table.insert(self._tabDataList, tabData)
  end
  self._wtMainTabs = UIUtil.WndTabGroupBox(self, "wtMainTabs", self._OnGetTopTabItemCount, self._OnProcessTopTabItemWidget, self._OnMainTabChanged)
  self._wtMainTabs:SetTabIndex(eTabIndex.Character, true)
  self:HideScoreHud()
end

-- Original source @LootingMainView_HD.lua, lines 562-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnMainTabChanged]
LootingMainView_HD.OnMainTabChanged = function(self, index)
  if self._tabIndex ~= index then
    self._tabIndex = index
    self:_RefreshTab()
    if IsHD() then
      self:_ResetFocusOnTabChanged()
      if self._tabIndex == eTabIndex.Character then
        self._showShoulderTips = true
      else
        self._showShoulderTips = false
      end
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 580-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:SetTab]
LootingMainView_HD.SetTab = function(self, tab)
  self._wtMainTabs:SetTabIndex(tab, true)
end

-- Original source @LootingMainView_HD.lua, lines 584-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnGetTopTabItemCount]
LootingMainView_HD.OnGetTopTabItemCount = function(self)
  return #self._tabDataList or 0
end

-- Original source @LootingMainView_HD.lua, lines 588-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnProcessTopTabItemWidget]
LootingMainView_HD.OnProcessTopTabItemWidget = function(self, position, topTabItem)
  local topTabData = self._tabDataList[position + 1]
  if not topTabData then
    return
  end
  local curSelectTabIdx = self._wtMainTabs:GetCurSelectedIndex()
  topTabData:UpdateTabByLuaTabUIContent(topTabItem, curSelectTabIdx == position)
end

-- Original source @LootingMainView_HD.lua, lines 599-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_RefreshTab]
LootingMainView_HD.RefreshTab = function(self)
  if self._tabIndex == eTabIndex.Character then
    loginfo("[joeyinghe] LootingMainView_HD:_RefreshTab Character", self._tabIndex)
    self._wtCaptureRoot:SelfHitTestInvisible()
    self._wtCharacterRoot:SelfHitTestInvisible()
    self._wtHealthRoot:Collapsed()
    self._wtHealthRoot:OnCustomHide()
    self._wtBagRoot:SelfHitTestInvisible()
    if self._wtLootRoot then
      if self.pickupType == nil then
        self._wtLootRoot:Collapsed()
      else
        self._wtLootRoot:SelfHitTestInvisible()
      end
    end
    self:HideScoreHud()
  elseif self._tabIndex == eTabIndex.Health then
    loginfo("[joeyinghe] LootingMainView_HD:_RefreshTab Health", self._tabIndex)
    self._wtCaptureRoot:Collapsed()
    self._wtCharacterRoot:Collapsed()
    self._wtHealthRoot:SelfHitTestInvisible()
    self._wtHealthRoot:OnCustomShow()
    self._wtBagRoot:SelfHitTestInvisible()
    if self._wtLootRoot then
      if self.pickupType == nil then
        self._wtLootRoot:Collapsed()
      else
        self._wtLootRoot:SelfHitTestInvisible()
      end
    end
    self:HideScoreHud()
  elseif self._tabIndex == eTabIndex.Score then
    loginfo("[joeyinghe] LootingMainView_HD:_RefreshTab Score", self._tabIndex)
    self._wtCaptureRoot:SelfHitTestInvisible()
    self._wtCharacterRoot:Collapsed()
    self._wtHealthRoot:Collapsed()
    self._wtHealthRoot:OnCustomHide()
    self._wtBagRoot:Collapsed()
    if self._wtLootRoot then
      self._wtLootRoot:Collapsed()
    end
    self:ShowScoreHud()
  end
end

-- Original source @LootingMainView_HD.lua, lines 644-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnLootEachItemSearchStart]
LootingMainView_HD.OnLootEachItemSearchStart = function(self, gid)
  local view = self:FindItemViewByGID(gid)
  if view then
    view:CheckSearchState()
  end
end

-- Original source @LootingMainView_HD.lua, lines 651-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnLootEachItemSearchDone]
LootingMainView_HD.OnLootEachItemSearchDone = function(self, gid)
  local view = self:FindItemViewByGID(gid)
  if view then
    view:PlaySearchDoneAnim()
  end
end

-- Original source @LootingMainView_HD.lua, lines 658-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:ShowScoreHud]
LootingMainView_HD.ShowScoreHud = function(self)
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  if hud then
    local bUseHudFramework = hud:IsUseNewHudFramework()
    loginfo("[joeyinghe] LootingMainView_HD:ShowScoreHud", bUseHudFramework)
    if bUseHudFramework then
      hud:AddHudOrState("ArenaScoreBoard", nil, false)
    else
      hud:ShowPanel("ArenaScoreBoard")
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 671-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:HideScoreHud]
LootingMainView_HD.HideScoreHud = function(self)
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  if hud then
    local bUseHudFramework = hud:IsUseNewHudFramework()
    loginfo("[joeyinghe] LootingMainView_HD:HideScoreHud", bUseHudFramework)
    if bUseHudFramework then
      hud:RemoveHudOrState("ArenaScoreBoard", false, false)
    else
      hud:HidePanel("ArenaScoreBoard")
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 687-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_InitDragDropPanel]
LootingMainView_HD.InitDragDropPanel = function(self)
  self._wtRightDiscardPanel = self:Wnd("wtRightDiscardPanel", CommonDragDropMask)
  self._wtRightDiscardPanel._shouldRecoveryVisibility = false
  self._wtRightDiscardBg = self:Wnd("wtRightDiscardBg", UIImage)
  self._wtDiscardIcon = self:Wnd("wtDiscardIcon_1", UIImage)

  local function fOnDragEnterRight()
    Module.CommonWidget:ForceEnableDragDropBehavior(false)
    self:_SetDiscardBg(eDiscardStyle.RightOn)
  end

  local function fOnDragLeave()
    Module.CommonWidget:ForceEnableDragDropBehavior(true)
    self:_SetDiscardBg(eDiscardStyle.Off)
  end

  local function fOnDrop(inGeometry, inDragDropEvent, operation)
    ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemViewDragSnap)
    if IsHD() and WidgetUtil.IsGamepad() then
      Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
      Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(false)
      InventoryNavManager.FocusToDefaultFocusPoint()
    end
    local dragItemView = operation.DefaultDragVisual
    if not dragItemView then
      return
    end
    local item = dragItemView.item
    if LootingLogic.DiscardOperation(item) then
    end
  end

  self._wtRightDiscardPanel:BindDragEnter(fOnDragEnterRight)
  self._wtRightDiscardPanel:BindDragLeave(fOnDragLeave)
  self._wtRightDiscardPanel:BindDrop(fOnDrop)
  self:_SetDiscardPanelVisible(false)
end

-- Original source @LootingMainView_HD.lua, lines 731-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_SetDiscardBg]
LootingMainView_HD.SetDiscardBg = function(self, style)
  if style == eDiscardStyle.Off then
    self._wtRightDiscardBg:AsyncSetImagePath(self.DISCARD_BG_DRAG_LEAVE)
    self._wtDiscardIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C001"))
  elseif style == eDiscardStyle.LeftOn then
    self._wtRightDiscardBg:AsyncSetImagePath(self.DISCARD_BG_DRAG_LEAVE)
  elseif style == eDiscardStyle.RightOn then
    self._wtRightDiscardBg:AsyncSetImagePath(self.DISCARD_BG_DRAG_ENTER)
    self._wtDiscardIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C004"))
  end
end

-- Original source @LootingMainView_HD.lua, lines 743-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_SetDiscardPanelVisible]
LootingMainView_HD.SetDiscardPanelVisible = function(self, bVisible)
  if bVisible then
    self._wtRightDiscardPanel:Visible()
  else
    self._wtRightDiscardPanel:Collapsed()
  end
  if IsHD() then
    self:UpdateDiscardBlankItemVisible(bVisible)
  end
end

-- Original source @LootingMainView_HD.lua, lines 757-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:FindItemViewByGID]
LootingMainView_HD.FindItemViewByGID = function(self, gid)
  if self._bShowPlayerDeadbody then
    local deadbody = Server.LootingServer:GetCurrentInteractingBox()
    if deadbody and deadbody.CurrencyGID == gid then
      return self._wtLootPickupTitlePanel
    else
      return self._wtLootDeadbodyPanel:FindItemViewByGID(gid)
    end
  else
    return self._wtLootPickupSlotPanel:FindItemViewByGID(gid)
  end
end

-- Original source @LootingMainView_HD.lua, lines 771-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnGlobalItemDragStart]
LootingMainView_HD.OnGlobalItemDragStart = function(self, dragDropInfo, operation)
  if not self:IsBagView() then
    Module.CommonWidget:RegisterAutoSnapArea(self._wtAutoSnapArea)
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  end
  self:_SetDiscardPanelVisible(true)
  self:_SetDiscardBg(eDiscardStyle.Off)
  if IsHD() then
    local item = dragDropInfo.item
    if item then
      self:_EnableGamepadInputOnDrag(true)
      Module.CommonWidget:SetShouldTryFocusPostDrag(true)
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 792-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnGlobalItemDragCancelled]
LootingMainView_HD.OnGlobalItemDragCancelled = function(self)
  if not self:IsBagView() then
    Module.CommonWidget:UnregisterAutoSnapArea(self._wtAutoSnapArea)
  end
  self:_SetDiscardPanelVisible(false)
  if IsHD() then
    self:RestoreFocusItemOnDragCancel()
    Module.CommonWidget:SetShouldTryFocusPostDrag(false)
  end
end

-- Original source @LootingMainView_HD.lua, lines 808-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnGlobalItemDrop]
LootingMainView_HD.OnGlobalItemDrop = function(self)
  if not self:IsBagView() then
    Module.CommonWidget:UnregisterAutoSnapArea(self._wtAutoSnapArea)
  end
  self:_SetDiscardPanelVisible(false)
  if IsHD() then
    Module.CommonWidget:SetShouldTryFocusPostDrag(false)
  end
end

-- Original source @LootingMainView_HD.lua, lines 823-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnClientPreviewPlundering]
LootingMainView_HD.OnClientPreviewPlundering = function(self)
  self._wtLootPickupTitlePanel:InitPanel(self.pickupType, self.interactors)
  self:PlayWidgetAnim(self.WBP_LootingPickupView_PC_Search_Move_Done)
end

-- Original source @LootingMainView_HD.lua, lines 829-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnShopStationItemMove]
LootingMainView_HD.OnShopStationItemMove = function(self, incrementWeight)
  local currentWeight = Server.InventoryServer:GetAllCarryItemsWeight(ESlotGroup.Player)
  local littleWeight, middleWeight, overWeight = Server.HeroServer:GetRoleLoad()
end

-- Original source @LootingMainView_HD.lua, lines 836-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnLootingItemMove]
LootingMainView_HD.OnLootingItemMove = function(self, itemMoveInfo)
end

-- Original source @LootingMainView_HD.lua, lines 840-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnCloseLootPanelAction]
LootingMainView_HD.OnCloseLootPanelAction = function(self)
  if Facade.GameFlowManager:IsInSpectateMode() then
    if InGameController:Get():IsStrictSOLMode() then
      Module.SystemSetting:ShowSystemSettingHDEntrance()
    end
    return
  end
  if Module.CommonWidget:IsInSwapingItem() then
    Module.CommonWidget:SetGamepadSwapItem(false)
  elseif self._wtHealthRoot._bIsOpenHealthListView == true then
    Module.SOLHealthSystem.Field.bMouseEnterListView = false
    self._wtHealthRoot:CloseHealthItemListView()
  elseif self:_OnHoverInUsingItemByGamepad() == true then
    Module.Looting:StopAllLoots()
  else
    Module.Looting:StopAllLoots()
  end
end

-- Original source @LootingMainView_HD.lua, lines 867-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnShowPriceDetailPanel]
LootingMainView_HD.OnShowPriceDetailPanel = function(self, bShow)
  if bShow then
    self._wtPriceDetailPanel:SelfHitTestInvisible()
    self._wtPriceDetailPanel:RefreshView()
  else
    self._wtPriceDetailPanel:Collapsed()
  end
end

-- Original source @LootingMainView_HD.lua, lines 876-878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:GetBagPanel]
LootingMainView_HD.GetBagPanel = function(self)
  return self._wtLootBackpackPanel
end

-- Original source @LootingMainView_HD.lua, lines 880-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnFashionBtnCheckStateChanged]
LootingMainView_HD.OnFashionBtnCheckStateChanged = function(self, bIsChecked)
  Module.LobbyDisplay:SetCharacterDisplayEquipment(bIsChecked)
  self._wtCaptureImg:RefreshCharacterAppearance()
end

-- Original source @LootingMainView_HD.lua, lines 885-909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_RefreshLootingTeammates]
LootingMainView_HD.RefreshLootingTeammates = function(self)
  self._wtTeammateSigns:Collapsed()
  self._wtTeammate1Sign:Collapsed()
  self._wtTeammate2Sign:Collapsed()
  local lootingTeammates = Module.Looting:GetLootingTeammates()
  if isinvalid(lootingTeammates) then
    return
  end
  local currentNo = 0
  for index = 1, 3 do
    if lootingTeammates[index] then
      self._wtTeammateSigns:SelfHitTestInvisible()
      currentNo = currentNo + 1
      if currentNo == 1 then
        self._wtTeammate1Sign:SelfHitTestInvisible()
        self._wtTeammate1No:SetText(index)
        self._wtTeammate1Bg:SetColorAndOpacity(Facade.ColorManager:GetLinerColor(LootingConfig.TeammateColors[index]))
      elseif currentNo == 2 then
        self._wtTeammate2Sign:SelfHitTestInvisible()
        self._wtTeammate2No:SetText(index)
        self._wtTeammate2Bg:SetColorAndOpacity(Facade.ColorManager:GetLinerColor(LootingConfig.TeammateColors[index]))
      end
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 912-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_RegisterNavGroup]
LootingMainView_HD.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  self._NavGroupsMap = {}
  self._CurFocusNavGroupID = 0
  if not self._NavGroupHeroInfo then
    self._NavGroupHeroInfo = WidgetUtil.RegisterNavigationGroup(self._wtCharacterRoot, self, "Hittest")
    if self._NavGroupHeroInfo then
      self._NavGroupHeroInfo:AddNavWidgetToArray(self._wtWeightBtn)
      self._NavGroupHeroInfo:AddNavWidgetToArray(self._wtFashionBtn)
      self._NavGroupHeroInfo:SetAutoUseRootGeometrySize(false)
      self._NavGroupHeroInfo:SetNavSelectorWidgetVisibility(true)
      self._NavGroupHeroInfo:SetRestoreOnFocusLostEnabled(false)
      local HeroInfoNavStrategy = self._NavGroupHeroInfo:GetOwnerNavStrategy()
      if HeroInfoNavStrategy then
        HeroInfoNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      end
    end
  end
  local _wtLootEquipCanvasPanel = self._wtLootEquipPanel:Wnd("DFCanvasPanel_135", UIWidgetBase)
  local _wtBackpackPriceWidget = self._wtLootBackpackPanel:Wnd("wtPriceWidget", UIWidgetBase)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(_wtLootEquipCanvasPanel, self, "Hittest")
    self._NavGroup.OnNavGroupFocusReceivedEvent:Add(self._OnPlayerEquipNavGroupFocusReceived, self)
    InventoryNavManager.equipNavGroup = self._NavGroup
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(_wtLootEquipCanvasPanel)
      self._NavGroup:SetNavSelectorWidgetVisibility(true)
      self._NavGroup:SetRestoreOnFocusLostEnabled(false)
      table.insert(self._NavGroupsMap, {
        NavGroup = self._NavGroup,
        RootWidget = _wtLootEquipCanvasPanel
      })
      local LootEquipNavStrategy = self._NavGroup:GetOwnerNavStrategy()
      if LootEquipNavStrategy then
        LootEquipNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      end
    end
  end
  local _wtLootBackPackScrollBox = self._wtLootBackpackPanel:Wnd("wtMainScrollBox", UIWidgetBase)
  local _wtSafeBoxContainer = self._wtLootBackpackPanel:Wnd("wtSafeBoxContainerView", UIWidgetBase)
  if not self._NavGroupBackPack then
    self._NavGroupBackPack = WidgetUtil.RegisterNavigationGroup(self._wtLootBackpackPanel, self, "LuaExtension")
    self._NavGroupBackPack.OnNavGroupFocusReceivedEvent:Add(self._OnEquipBoxNavGroupFocusReceived, self)
    if self._NavGroupBackPack then
      self._NavGroupBackPack:AddNavWidgetToArray(_wtLootBackPackScrollBox)
      self._NavGroupBackPack:SetScrollRecipient(_wtLootBackPackScrollBox)
      self._NavGroupBackPack:AddNavWidgetToArray(_wtSafeBoxContainer)
      self._NavGroupBackPack:AddNavWidgetToArray(_wtBackpackPriceWidget)
      self._NavGroupBackPack:SetNavSelectorWidgetVisibility(true)
      self._NavGroupBackPack:SetRestoreOnFocusLostEnabled(false)
      local BackPackNavStrategy = self._NavGroupBackPack:GetOwnerNavStrategy()
      if BackPackNavStrategy then
        BackPackNavStrategy:SetHitPadding(5.0)
        BackPackNavStrategy:SetHittestFallbackConfig(EGPUINavHittestFallbackType.Horizental, false, false)
        BackPackNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      end
      table.insert(self._NavGroupsMap, {
        NavGroup = self._NavGroupBackPack,
        RootWidget = self._wtLootBackpackPanel
      })
    end
  end
  InventoryNavManager.backpackNavGroup = self._NavGroupBackPack
  local _wtDeadbodyScrollBox = self._wtLootDeadbodyPanel:Wnd("wtMainScrollBox", UIWidgetBase)
  if not self._NavGroupDeadbody then
    self._NavGroupDeadbody = WidgetUtil.RegisterNavigationGroup(_wtDeadbodyScrollBox, self, "LuaExtension")
    if self._NavGroupDeadbody then
      self._NavGroupDeadbody.OnNavGroupFocusReceivedEvent:Add(self._OnNavGroupLitterFocusReceived, self)
      self._NavGroupDeadbody:AddNavWidgetToArray(self._wtAutoLootingWidget)
      self._NavGroupDeadbody:AddNavWidgetToArray(_wtDeadbodyScrollBox)
      self._NavGroupDeadbody:SetScrollRecipient(_wtDeadbodyScrollBox)
      self._NavGroupDeadbody:SetNavSelectorWidgetVisibility(true)
      self._NavGroupDeadbody:SetRestoreOnFocusLostEnabled(false)
      local DeadbodyNavStrategy = self._NavGroupDeadbody:GetOwnerNavStrategy()
      if DeadbodyNavStrategy then
        DeadbodyNavStrategy:SetHitPadding(5.0)
        DeadbodyNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      end
      table.insert(self._NavGroupsMap, {
        NavGroup = self._NavGroupDeadbody,
        RootWidget = _wtDeadbodyScrollBox
      })
    end
  end
  InventoryNavManager.deadBodyNavGroup = self._NavGroupDeadbody
  local _wtLitterScrollBox = self._wtLootingLitter:Wnd("DFScrollBox_0", UIWidgetBase)
  if not self._NavGroupLitter then
    self._NavGroupLitter = WidgetUtil.RegisterNavigationGroup(_wtLitterScrollBox, self, "LuaExtension")
    if self._NavGroupLitter then
      self._NavGroupLitter.OnNavGroupFocusReceivedEvent:Add(self._OnNavGroupLitterFocusReceived, self)
      self._NavGroupLitter:AddNavWidgetToArray(_wtLitterScrollBox)
      self._NavGroupLitter:SetScrollRecipient(_wtLitterScrollBox)
      self._NavGroupLitter:SetNavSelectorWidgetVisibility(true)
      self._NavGroupLitter:SetRestoreOnFocusLostEnabled(false)
      local LitterNavStrategy = self._NavGroupLitter:GetOwnerNavStrategy()
      if LitterNavStrategy then
        LitterNavStrategy:SetHitPadding(5.0)
        LitterNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      end
      table.insert(self._NavGroupsMap, {
        NavGroup = self._NavGroupLitter,
        RootWidget = _wtLitterScrollBox
      })
    end
  end
  InventoryNavManager.litterNavGroup = self._NavGroupLitter
  if self._wtDiscardBlankItem and not self._NavGroupDiscard then
    self._NavGroupDiscard = WidgetUtil.RegisterNavigationGroup(self._wtDiscardBlankItem, self, "Hittest")
    if self._NavGroupDiscard then
      InventoryNavManager.discardNavGroup = self._NavGroupDiscard
      self._NavGroupDiscard:AddNavWidgetToArray(self._wtDiscardBlankItem)
      self._NavGroupDiscard:SetAutoUseRootGeometrySize(false)
      table.insert(self._NavGroupsMap, {
        NavGroup = self._NavGroupDiscard,
        RootWidget = self._wtDiscardBlankItem
      })
      local DiscardGroupNavStrategy = self._NavGroupDiscard:GetOwnerNavStrategy()
      if DiscardGroupNavStrategy then
        DiscardGroupNavStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.HittestOrDistance)
      end
    end
  end
  if not self._wtNavGroupseItemView then
    self._wtNavGroupseItemView = WidgetUtil.RegisterNavigationGroup(self._wtHealthRoot._wtDrugItemView1, self, "Hittest")
    if self._wtNavGroupseItemView then
      self._wtNavGroupseItemView:AddNavWidgetToArray(self._wtHealthRoot._wtDrugItemView1)
    end
  end
  if not self._wtNavGroupseItemView then
    self._wtNavGroupseItemView2 = WidgetUtil.RegisterNavigationGroup(self._wtHealthRoot._wtDrugItemView2, self, "Hittest")
    if self._wtNavGroupseItemView2 then
      self._wtNavGroupseItemView2:AddNavWidgetToArray(self._wtHealthRoot._wtDrugItemView2)
    end
  end
  if not self._wtNavGroupseItemView then
    self._wtNavGroupseItemView3 = WidgetUtil.RegisterNavigationGroup(self._wtHealthRoot._wtDrugItemView3, self, "Hittest")
    if self._wtNavGroupseItemView3 then
      self._wtNavGroupseItemView3:AddNavWidgetToArray(self._wtHealthRoot._wtDrugItemView3)
    end
  end
  if not self._wtNavGroupseItemView then
    self._wtNavGroupseItemView4 = WidgetUtil.RegisterNavigationGroup(self._wtHealthRoot._wtDrugItemView4, self, "Hittest")
    if self._wtNavGroupseItemView4 then
      self._wtNavGroupseItemView4:AddNavWidgetToArray(self._wtHealthRoot._wtDrugItemView4)
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 1099-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_RemoveNavGroup]
LootingMainView_HD.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroupHeroInfo then
    self._NavGroupHeroInfo = nil
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  if self._NavGroupBackPack then
    self._NavGroupBackPack = nil
  end
  if self._NavGroupDeadbody then
    self._NavGroupDeadbody = nil
  end
  if self._NavGroupLitter then
    self._NavGroupLitter = nil
  end
  if self._NavGroupDiscard then
    self._NavGroupDiscard = nil
  end
  if self._wtNavGroupseItemView then
    self._wtNavGroupseItemView = nil
  end
  if self._wtNavGroupseItemView2 then
    self._wtNavGroupseItemView2 = nil
  end
  if self._wtNavGroupseItemView3 then
    self._wtNavGroupseItemView3 = nil
  end
  if self._wtNavGroupseItemView4 then
    self._wtNavGroupseItemView4 = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @LootingMainView_HD.lua, lines 1148-1156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_ResetFocusOnTabChanged]
LootingMainView_HD.ResetFocusOnTabChanged = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroupBackPack then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroupBackPack)
  end
end

-- Original source @LootingMainView_HD.lua, lines 1159-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_EnableInputTypeChangedHandle]
LootingMainView_HD.EnableInputTypeChangedHandle = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
  elseif self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @LootingMainView_HD.lua, lines 1176-1196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_HandleInputTypeChanged]
LootingMainView_HD.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType ~= EGPInputType.Gamepad then
    if Module.CommonWidget:IsInSwapingItem() then
      Module.CommonWidget:SetGamepadSwapItem(false)
    end
    self:CloseHoverTips()
    self:EnableForceUIOnlyByGamepad(false)
    self:RefreshAutoLootWidgetVisibility(true)
  else
    self:EnableForceUIOnlyByGamepad(true)
    self:RefreshAutoLootWidgetVisibility()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1198-1233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:EnableGamepadInputShorts]
LootingMainView_HD.EnableGamepadInputShorts = function(self, bEnable)
  if bEnable == true then
    if self._InputHandle_MoveFocusAreaL == nil then
      self._InputHandle_MoveFocusAreaL = self:AddInputActionBinding("Warehouse_MoveFocusArea_L", EInputEvent.IE_Pressed, self.MoveFocusAreaToLeft, self, EDisplayInputActionPriority.UI_Stack)
    end
    if self._InputHandle_MoveFocusAreaR == nil then
      self._InputHandle_MoveFocusAreaR = self:AddInputActionBinding("Warehouse_MoveFocusArea_R", EInputEvent.IE_Pressed, self.MoveFocusAreaToRight, self, EDisplayInputActionPriority.UI_Stack)
    end
  else
    if self._InputHandle_MoveFocusAreaL then
      self:RemoveInputActionBinding(self._InputHandle_MoveFocusAreaL)
      self._InputHandle_MoveFocusAreaL = nil
    end
    if self._InputHandle_MoveFocusAreaR then
      self:RemoveInputActionBinding(self._InputHandle_MoveFocusAreaR)
      self._InputHandle_MoveFocusAreaR = nil
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 1236-1238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:MoveFocusAreaToLeft]
LootingMainView_HD.MoveFocusAreaToLeft = function(self)
  self:MoveFocusAreaByIndex(true)
end

-- Original source @LootingMainView_HD.lua, lines 1240-1242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:MoveFocusAreaToRight]
LootingMainView_HD.MoveFocusAreaToRight = function(self)
  self:MoveFocusAreaByIndex(false)
end

-- Original source @LootingMainView_HD.lua, lines 1244-1301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:MoveFocusAreaByIndex]
LootingMainView_HD.MoveFocusAreaByIndex = function(self, bIsLeft)
  if not IsHD() then
    return
  end
  if self._tabIndex == eTabIndex.Score then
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
  for index, value in ipairs(self._NavGroupsMap) do
    local navGroup = value.NavGroup
    if navGroup and navGroup:IsGroupEnabled() == true then
      table.insert(enableNavGroupMap, value)
      local NavGroupRootWidget = value.RootWidget
      if NavGroupRootWidget and UGPUINavigationUtils.IsWidgetInFocusPath(0, NavGroupRootWidget) == true then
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
  if nextNavGroupMap and nextNavGroupMap.NavGroup then
    InventoryNavManager.TryFocusAfterSwitchTab(nextNavGroupMap.NavGroup)
  end
end

-- Original source @LootingMainView_HD.lua, lines 1303-1333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:InitWHContainerViewConfig]
LootingMainView_HD.InitWHContainerViewConfig = function(self)
  if not IsHD() then
    return
  end
  local WHContainerViewConfig = {
    "wtCHContainerView",
    "wtPocketContainerView",
    "wtBagContainerView",
    "wtKeyContainerView",
    "wtSafeBoxContainerView"
  }
  self._wtWHContainerViews = {}
  self._wtHoverBtnArray = {}
  for index, WHContainerViewName in ipairs(WHContainerViewConfig) do
    local curWHContainerView = self._wtLootBackpackPanel:Wnd(WHContainerViewName, UIWidgetBase)
    if curWHContainerView then
      table.insert(self._wtWHContainerViews, curWHContainerView)
      local wtHoverBtn = curWHContainerView:Wnd("wtHoverBtn", UIWidgetBase)
      if wtHoverBtn then
        table.insert(self._wtHoverBtnArray, wtHoverBtn)
      end
    end
  end
  self:DisabelHoverTipsFocus()
end

-- Original source @LootingMainView_HD.lua, lines 1336-1347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:DisabelHoverTipsFocus]
LootingMainView_HD.DisabelHoverTipsFocus = function(self)
  if not IsHD() then
    return
  end
  for key, value in pairs(self._wtHoverBtnArray) do
    local checkBtn = value:Wnd("DFCheckBox_Icon", UICheckBox)
    if checkBtn then
      checkBtn:SetCppValue("IsFocusable", false)
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 1349-1384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:ShowHoverTips]
LootingMainView_HD.ShowHoverTips = function(self)
  if not IsHD() then
    return
  end
  if self._tabIndex == eTabIndex.Score then
    return
  end
  if Module.CommonWidget:IsInSwapingItem() == true then
    return
  end
  local _wtLootBackPackScrollBox = self._wtLootBackpackPanel:Wnd("wtMainScrollBox", UIWidgetBase)
  if self._curShowTipsIndex < #self._wtWHContainerViews then
    local lastHoveTip = self._wtWHContainerViews[self._curShowTipsIndex]
    if lastHoveTip and lastHoveTip._OnUnhovered then
      lastHoveTip:_OnUnhovered()
    end
    self._curShowTipsIndex = self._curShowTipsIndex + 1
    local hoverTip = self._wtWHContainerViews[self._curShowTipsIndex]
    if hoverTip and hoverTip.OnHoverTipByGamepad then
      hoverTip:OnHoverTipByGamepad()
      if _wtLootBackPackScrollBox then
        _wtLootBackPackScrollBox:ScrollWidgetIntoView(hoverTip, true, EDescendantScrollDestination.IntoView)
      end
    end
  elseif self._curShowTipsIndex == #self._wtWHContainerViews then
    self:CloseHoverTips()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1386-1394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:CloseHoverTips]
LootingMainView_HD.CloseHoverTips = function(self)
  if self._curShowTipsIndex ~= 0 then
    local hoverTip = self._wtWHContainerViews[self._curShowTipsIndex]
    if hoverTip and hoverTip._OnUnhovered then
      hoverTip:_OnUnhovered()
    end
    self._curShowTipsIndex = 0
  end
end

-- Original source @LootingMainView_HD.lua, lines 1396-1418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnGlobalSwapItem]
LootingMainView_HD.OnGlobalSwapItem = function(self, bIsSwapItem)
  if IsHD() then
    UDFNavigationSelectorBase.SetForceHideSelectorRoot(bIsSwapItem)
    if bIsSwapItem == true then
      Module.CommonWidget:UnBindHoverViewDisplayInput()
      if WidgetUtil.IsGamepad() then
        self:_SetEnableHeroInfoBtns(false)
      end
    else
      Module.CommonWidget:BindHoverViewDisplayInput()
      self:_EnableGamepadInputOnDrag(false)
      self:_SetEnableHeroInfoBtns(true)
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 1420-1422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnAutoLootOnPCEnabledOrNot]
LootingMainView_HD.OnAutoLootOnPCEnabledOrNot = function(self)
  self:RefreshAutoLootWidgetVisibility()
end

-- Original source @LootingMainView_HD.lua, lines 1424-1433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnAutoLootStateChange]
LootingMainView_HD.OnAutoLootStateChange = function(self, bInAutoLootState)
  if bInAutoLootState then
    self._wtDFImage_Line_1:SelfHitTestInvisible()
    self._wtDFImage_Line_2:SelfHitTestInvisible()
  else
    self._wtDFImage_Line_1:Collapsed()
    self._wtDFImage_Line_2:Collapsed()
  end
  self:RefreshAutoLootWidgetVisibility()
end

-- Original source @LootingMainView_HD.lua, lines 1435-1437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnIVMouseEnter]
LootingMainView_HD.OnIVMouseEnter = function(self)
end

-- Original source @LootingMainView_HD.lua, lines 1443-1479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_EnableGamepadInputOnDrag]
LootingMainView_HD.EnableGamepadInputOnDrag = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if self._ToggleDragItemSpinHandle then
      self:RemoveInputActionBinding(self._ToggleDragItemSpinHandle)
      self._ToggleDragItemSpinHandle = nil
    end
    if self._ToggleDragItemSpinHandle == nil then
      self._ToggleDragItemSpinHandle = self:AddInputActionBinding("RotateItemOnDrag_Gamepad", EInputEvent.IE_Pressed, InventoryNavManager.ToggleDragItemSpinByGamepad, self, EDisplayInputActionPriority.UI_Stack)
    end
    if self._DropItemHandle then
      self:RemoveInputActionBinding(self._DropItemHandle)
      self._DropItemHandle = nil
    end
    if self._DropItemHandle == nil then
      if Module.CommonWidget:IsInSwapingItem() then
        self._DropItemHandle = self:AddInputActionBinding("SimulateDropItem_Gamepad", EInputEvent.IE_Pressed, WidgetUtil.StopSimulateMouseDrag, self, EDisplayInputActionPriority.UI_Stack)
      else
        self._DropItemHandle = self:AddInputActionBinding("SimulateDropItem_Gamepad_A", EInputEvent.IE_Pressed, WidgetUtil.StopSimulateMouseDrag, self, EDisplayInputActionPriority.UI_Stack)
      end
    end
  else
    if self._ToggleDragItemSpinHandle then
      self:RemoveInputActionBinding(self._ToggleDragItemSpinHandle)
      self._ToggleDragItemSpinHandle = nil
    end
    if self._DropItemHandle then
      self:RemoveInputActionBinding(self._DropItemHandle)
      self._DropItemHandle = nil
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 1481-1497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:EnableForceUIOnlyByGamepad]
LootingMainView_HD.EnableForceUIOnlyByGamepad = function(self, bEnable)
  if not IsHD() then
    return
  end
  if not self._cname then
    return
  end
  if WidgetUtil.IsGamepad() and bEnable then
    UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), self._cname, true, false)
  else
    UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), self._cname, false, false)
  end
end

-- Original source @LootingMainView_HD.lua, lines 1499-1532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:CreateDiscardFocusItem]
LootingMainView_HD.CreateDiscardFocusItem = function(self)
  if not IsHD() then
    return
  end
  local wtDiscardPanel = self:Wnd("wtDiscardPanel", UIWidgetBase)
  local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonBlankItemTemplate, wtDiscardPanel)
  if uiIns and self._wtDiscardBlankItem == nil then
    local tempUIIns = getfromweak(uiIns)
    if tempUIIns then
      self._wtDiscardBlankItem = tempUIIns
      self._wtDiscardBlankItem:SetVisibility(ESlateVisibility.Collapsed)
      self._wtDiscardBlankItem:SetRenderOpacity(0)
      local wtDiscardIcon_1 = self:Wnd("wtDiscardIcon_1", UIImage)
      if wtDiscardIcon_1 then
        local discardIconAnchor = wtDiscardIcon_1.Slot:GetAnchors()
        local discardIconPos = wtDiscardIcon_1.Slot:GetPosition()
        local discardIconSize = wtDiscardIcon_1.Slot:GetSize()
        local discardIconAlignment = wtDiscardIcon_1.Slot:GetAlignment()
        self._wtDiscardBlankItem.Slot:SetAnchors(discardIconAnchor)
        self._wtDiscardBlankItem.Slot:SetPosition(discardIconPos)
        self._wtDiscardBlankItem.Slot:SetSize(FVector2D(discardIconSize.X, discardIconSize.Y))
        self._wtDiscardBlankItem.Slot:SetAlignment(FVector2D(discardIconAlignment.X, discardIconAlignment.Y))
      end
    end
  end
end

-- Original source @LootingMainView_HD.lua, lines 1534-1549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:UpdateDiscardBlankItemVisible]
LootingMainView_HD.UpdateDiscardBlankItemVisible = function(self, bVisible)
  if not IsHD() then
    return
  end
  if not self._wtDiscardBlankItem then
    return
  end
  if WidgetUtil.IsGamepad() and bVisible == true then
    self._wtDiscardBlankItem:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtDiscardBlankItem:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @LootingMainView_HD.lua, lines 1551-1566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:RestoreFocusItemOnDragCancel]
LootingMainView_HD.RestoreFocusItemOnDragCancel = function(self)
  if not IsHD() then
    return
  end
  if not WidgetUtil.IsGamepad() then
    return
  end
  if self._wtDiscardBlankItem and UGPUINavigationUtils.IsWidgetInFocusPath(0, self._wtDiscardBlankItem) == true and self._NavGroupBackPack then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroupBackPack)
  end
end

-- Original source @LootingMainView_HD.lua, lines 1568-1581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnGlobalHoverItemViewUseAnim]
LootingMainView_HD.OnGlobalHoverItemViewUseAnim = function(self, bHover, item)
  if not IsHD() then
    return
  end
  self.bHoverItemViewUseAnimByGamepad = bHover
  if bHover == true then
    self.ItemInUsingAnim = item
  else
    self.ItemInUsingAnim = nil
  end
end

-- Original source @LootingMainView_HD.lua, lines 1583-1599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnHoverInUsingItemByGamepad]
LootingMainView_HD.OnHoverInUsingItemByGamepad = function(self)
  if not IsHD() then
    return false
  end
  if not WidgetUtil.IsGamepad() then
    return false
  end
  if self.bHoverItemViewUseAnimByGamepad == true and self.ItemInUsingAnim and self.ItemInUsingAnim.IsInUsing then
    return self.ItemInUsingAnim:IsInUsing()
  end
  return false
end

-- Original source @LootingMainView_HD.lua, lines 1601-1613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_SetEnableHeroInfoBtns]
LootingMainView_HD.SetEnableHeroInfoBtns = function(self, bEnable)
  if not IsHD() then
    return
  end
  if self._wtWeightBtn then
    self._wtWeightBtn:SetIsEnabled(bEnable)
  end
  if self._wtFashionBtn then
    self._wtFashionBtn:SetIsEnabled(bEnable)
  end
end

-- Original source @LootingMainView_HD.lua, lines 1617-1623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_ShowBreathingBar]
LootingMainView_HD.ShowBreathingBar = function(self)
  if not self._breathingBarInsId then
    local weakIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.LootingBreathingBar, self._DFHorizontalBox_1, self._breathingBarInsId)
    self._breathingBarInsId = instanceID
    self._breathingBarWeakIns = weakIns
  end
end

-- Original source @LootingMainView_HD.lua, lines 1626-1637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_HideBreathingBar]
LootingMainView_HD.HideBreathingBar = function(self)
  if self._breathingBarInsId then
    local breathingBarIns = self._breathingBarWeakIns and getfromweak(self._breathingBarWeakIns)
    if isvalid(breathingBarIns) then
      breathingBarIns:_OnHideInstruction()
    end
    self._breathingBarWeakIns = nil
    Facade.UIManager:RemoveSubUI(self, UIName2ID.LootingBreathingBar, self._breathingBarInsId)
    self._breathingBarInsId = nil
  end
end

-- Original source @LootingMainView_HD.lua, lines 1640-1645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_ShowFalloutBar]
LootingMainView_HD.ShowFalloutBar = function(self)
  if not self._falloutBarInsId then
    local _, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.LootingFalloutBar, self._DFHorizontalBox_1, self._falloutBarInsId)
    self._falloutBarInsId = instanceID
  end
end

-- Original source @LootingMainView_HD.lua, lines 1648-1653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_HideFalloutBar]
LootingMainView_HD.HideFalloutBar = function(self)
  if self._falloutBarInsId then
    Facade.UIManager:RemoveSubUI(self, UIName2ID.LootingFalloutBar, self._falloutBarInsId)
    self._falloutBarInsId = nil
  end
end

-- Original source @LootingMainView_HD.lua, lines 1655-1676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_CheckShowOrHideBreathingBar]
LootingMainView_HD.CheckShowOrHideBreathingBar = function(self, hudState)
  if Facade.GameFlowManager:HasHUDState("GHS_SwimUnderWater") then
    self:_ShowBreathingBar()
  elseif Module.Looting.Field.bHasEverSwim then
    local curSwimBarPercent = LootingLogic.GetCurSwimOxygenPercent()
    if self._breathingBarInsId then
      if 1 <= curSwimBarPercent then
        self:_HideBreathingBar()
      end
    elseif curSwimBarPercent < 1 then
      self:_ShowBreathingBar()
    end
  else
    self:_HideBreathingBar()
  end
  self:_CheckShowOrHideFalloutBar()
end

-- Original source @LootingMainView_HD.lua, lines 1678-1693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_CheckShowOrHideFalloutBar]
LootingMainView_HD.CheckShowOrHideFalloutBar = function(self)
  if LootingLogic.HasFalloutValue() then
    self:_CancelFalloutAutoHideTimer()
    self:_ShowFalloutBar()
  elseif self._falloutBarInsId then
    self:_StartFalloutAutoHideTimer()
  else
    self:_HideFalloutBar()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1696-1699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_StartFalloutPollTimer]
LootingMainView_HD.StartFalloutPollTimer = function(self)
  self:_CancelFalloutPollTimer()
  self._falloutPollTimer = Timer.DelayCall(FALLOUT_BAR_POLL_INTERVAL, self._OnFalloutPollTick, self)
end

-- Original source @LootingMainView_HD.lua, lines 1701-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_CancelFalloutPollTimer]
LootingMainView_HD.CancelFalloutPollTimer = function(self)
  if self._falloutPollTimer then
    Timer.CancelDelay(self._falloutPollTimer)
    self._falloutPollTimer = nil
  end
end

-- Original source @LootingMainView_HD.lua, lines 1708-1713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnFalloutPollTick]
LootingMainView_HD.OnFalloutPollTick = function(self)
  self._falloutPollTimer = nil
  self:_CheckShowOrHideFalloutBar()
  self:_StartFalloutPollTimer()
end

-- Original source @LootingMainView_HD.lua, lines 1716-1721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_StartFalloutAutoHideTimer]
LootingMainView_HD.StartFalloutAutoHideTimer = function(self)
  if self._falloutAutoHideTimer then
    return
  end
  self._falloutAutoHideTimer = Timer.DelayCall(FALLOUT_BAR_AUTO_HIDE_DELAY, self._OnFalloutAutoHideTimeout, self)
end

-- Original source @LootingMainView_HD.lua, lines 1723-1728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_CancelFalloutAutoHideTimer]
LootingMainView_HD.CancelFalloutAutoHideTimer = function(self)
  if self._falloutAutoHideTimer then
    Timer.CancelDelay(self._falloutAutoHideTimer)
    self._falloutAutoHideTimer = nil
  end
end

-- Original source @LootingMainView_HD.lua, lines 1730-1736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnFalloutAutoHideTimeout]
LootingMainView_HD.OnFalloutAutoHideTimeout = function(self)
  self._falloutAutoHideTimer = nil
  if not LootingLogic.HasFalloutValue() then
    self:_HideFalloutBar()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1738-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_DisableDynamicNavConfig]
LootingMainView_HD.DisableDynamicNavConfig = function(self)
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

-- Original source @LootingMainView_HD.lua, lines 1742-1745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_EnableShowTips]
LootingMainView_HD.EnableShowTips = function(self)
  self._EnableTipsInEquipBox = true
end

-- Original source @LootingMainView_HD.lua, lines 1747-1749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_DisableShowTips]
LootingMainView_HD.DisableShowTips = function(self)
  self._EnableTipsInEquipBox = false
end

-- Original source @LootingMainView_HD.lua, lines 1752-1757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_DisableShoulderTips]
LootingMainView_HD.DisableShoulderTips = function(self)
  self:ShowLeftShoulderTips(false)
  self:ShowMidShoulderTips(false)
  self:ShowRightShoulderTips(false)
end

-- Original source @LootingMainView_HD.lua, lines 1759-1771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:ShowLeftShoulderTips]
LootingMainView_HD.ShowLeftShoulderTips = function(self, bShouldShow)
  if bShouldShow == true and not WidgetUtil.IsUsingFreeAnalogCursor() and self._showShoulderTips then
    self._wtLeftShoulderKeyLeft:SelfHitTestInvisible()
    self._wtLeftShoulderKeyLeft:SetOnlyDisplayOnGamepad(true)
    self._wtRightShoulderKeyLeft:SelfHitTestInvisible()
    self._wtRightShoulderKeyLeft:SetOnlyDisplayOnGamepad(true)
  else
    self._wtLeftShoulderKeyLeft:Collapsed()
    self._wtRightShoulderKeyLeft:Collapsed()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1773-1785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:ShowMidShoulderTips]
LootingMainView_HD.ShowMidShoulderTips = function(self, bShouldShow)
  if bShouldShow == true and not WidgetUtil.IsUsingFreeAnalogCursor() and self._showShoulderTips then
    self._wtLeftShoulderKeyMid:SelfHitTestInvisible()
    self._wtLeftShoulderKeyMid:SetOnlyDisplayOnGamepad(true)
    self._wtRightShoulderKeyMid:SelfHitTestInvisible()
    self._wtRightShoulderKeyMid:SetOnlyDisplayOnGamepad(true)
  else
    self._wtLeftShoulderKeyMid:Collapsed()
    self._wtRightShoulderKeyMid:Collapsed()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1787-1799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:ShowRightShoulderTips]
LootingMainView_HD.ShowRightShoulderTips = function(self, bShouldShow)
  if bShouldShow == true and not WidgetUtil.IsUsingFreeAnalogCursor() and self._showShoulderTips then
    self._wtLeftShoulderKeyRight:SelfHitTestInvisible()
    self._wtLeftShoulderKeyRight:SetOnlyDisplayOnGamepad(true)
    self._wtRightShoulderKeyRight:SelfHitTestInvisible()
    self._wtRightShoulderKeyRight:SetOnlyDisplayOnGamepad(true)
  else
    self._wtLeftShoulderKeyRight:Collapsed()
    self._wtRightShoulderKeyRight:Collapsed()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1826-1830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:_OnUsingFreeAnalogCursorStateChanged]
LootingMainView_HD.OnUsingFreeAnalogCursorStateChanged = function(self, bNewState)
  if bNewState == true then
    self:_DisableShoulderTips()
  end
end

-- Original source @LootingMainView_HD.lua, lines 1832-1835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootingMainView_HD][string:RefreshAutoLootWidgetVisibility]
LootingMainView_HD.RefreshAutoLootWidgetVisibility = function(self, bForceCollapsed)
  bForceCollapsed = setdefault(bForceCollapsed, false)
  self._wtAutoLootingWidget:RefreshView(bForceCollapsed)
end

return LootingMainView_HD
