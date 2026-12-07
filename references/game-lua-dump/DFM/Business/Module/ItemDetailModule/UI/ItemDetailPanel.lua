-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel
-- Debug sources: @ItemDetailPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailPanel = {}

-- Original source @ItemDetailPanel.lua, lines 44-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:Ctor]
ItemDetailPanel.Ctor = function(self)
  self._wtItemDetailPanel = self:Wnd("wItemDetailPanel", UIWidgetBase)
  self._wtItemDetailPanel:SetRenderOpacity(0)
  self._wtItemDetailView = self:Wnd("wItemDetailView", UIWidgetBase)
  self.TopTipsSlot = self:Wnd("TopTipsSlot", UIWidgetBase)
  self.TopTipsSlot:SetActive(false)
  self._itemStruct = nil
  self._parentWidget = nil
  self._bShowBtn = false
  self._btnTypeList = nil
  self._btnNavId = nil
  self._wtDetailViewPos = nil
  self._detailViewAlignment = nil
  self._bHideInDraging = false
  self._bCustomVisibilityControllLogic = false
  self._layerLevel = nil
  self._oriPanelPos = nil
  self._bCanDrag = false
  self._closeCallback = nil
  self.canClose = true
  self._bValid = true
  self._bSwallowBgTouch = false
  self:SetCppValue("bSwallowClick", false)
  self:SetCloseBtnVisible(true)
  self._wtItemDetailView:SetCloseBtnCallback(function()
    self:OnProcessCloseBtnClick()
  end)
  self._wtItemDetailView:SetStatePlayAnimOnShow(ItemDetailConfig.FlagEnableItemDetailPanelAnim)
  self._wtItemDetailPanel:SetVisibility(ESlateVisibility.Visible)
  self._beginTouchPos = nil
  self._bMoveStateChecked = false
  self._oldHeight = MIN_DESIRED_HEIGHT
  self._newHeight = 0
  self._curPercent = 0
  self._beginUpdateTime = 0
  self._timerForHeightAnim = nil
  self.bIsDelayClose = false
end

-- Original source @ItemDetailPanel.lua, lines 96-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_AddTickTimer]
ItemDetailPanel.AddTickTimer = function(self)
  if not ItemDetailConfig.FlagEnableItemDetailPanelAnim then
    return
  end
  if self._timerForHeightAnim then
    self._timerForHeightAnim:Start()
    return
  end
  self._timerForHeightAnim = Timer:NewIns(0.01, 0)
  self._timerForHeightAnim:AddListener(self.UpdateHeight, self)
  self._timerForHeightAnim:Start()
end

-- Original source @ItemDetailPanel.lua, lines 108-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_PauseTickTimer]
ItemDetailPanel.PauseTickTimer = function(self)
  if self._timerForHeightAnim then
    self._timerForHeightAnim:Stop()
  end
end

-- Original source @ItemDetailPanel.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_RemoveTickTimer]
ItemDetailPanel.RemoveTickTimer = function(self)
  if self._timerForHeightAnim then
    self._timerForHeightAnim:Release()
    self._timerForHeightAnim = nil
  end
end

-- Original source @ItemDetailPanel.lua, lines 123-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:UpdateHeight]
ItemDetailPanel.UpdateHeight = function(self)
  if self._oldHeight == self._newHeight or not self._newHeight then
    self:_PauseTickTimer()
    self.TopTipsSlot:SetActive(false)
    if Module.ItemDetail:GetCanTopDragTips() and not self._bTopTips then
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailPanelTopTips, self.TopTipsSlot, nil, CreateCallBack(self.OnProcessCloseBtnClick, self))
      if weakUiIns and getfromweak(weakUiIns) then
        self.TopTipsSlot:SetActive(true)
        local uiIns = getfromweak(weakUiIns)
        local bIsValid = isvalid(uiIns) and uiIns.PlayTipsAnimation
        if bIsValid then
          uiIns:PlayTipsAnimation()
        end
        Module.ItemDetail:IncTopDragTips()
        if not self._bTopTips then
          self._bTopTips = true
        end
      else
        logerror("ItemDetailPanel.UpdateHeight:UIManager:AddSubUI: weakUiIns is nil!")
      end
    end
    return
  end
  self._curPercent = (TimeUtil.GetCurrentTimeMillis() - self._beginUpdateTime) / TOTAL_UPDATE_TIME
  local y = FTweenEaseEquations.ComputeFloatEasing(CURVE_TYPE, self._curPercent, 0, 1, 1)
  if self._curPercent > 1 then
    self._curPercent = 1
  end
  self._wtItemDetailPanel:SetMaxDesiredHeight(y * (self._newHeight - self._oldHeight) + self._oldHeight)
  if self._curPercent == 1 then
    self._oldHeight = self._newHeight
  end
end

-- Original source @ItemDetailPanel.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnOpen]
ItemDetailPanel.OnOpen = function(self)
  if DFHD_LUA == 1 then
    self._wtItemDetailPanel:SetRenderScale(FVector2D(PC_SCALE, PC_SCALE))
  end
end

-- Original source @ItemDetailPanel.lua, lines 169-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnShow]
ItemDetailPanel.OnShow = function(self)
  self:_AddEventListener()
  self:UpdateItem(self._itemStruct, self._parentWidget, nil, self._bShowBtn, self._btnTypeList, self._btnNavId)
  if DFHD_LUA == 1 then
    self:_AddTickTimer()
  else
    if ItemDetailConfig.FlagEnableItemDetailPanelAnim then
      self:PlayWidgetAnim(self.Anima_AutoIn)
    end
    self.TopTipsSlot:SetActive(false)
    if Module.ItemDetail:GetCanTopDragTips() and not self._bTopTips then
      local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailPanelTopTips, self.TopTipsSlot, nil, CreateCallBack(self.OnProcessCloseBtnClick, self))
      if weakUiIns and getfromweak(weakUiIns) then
        self.TopTipsSlot:SetActive(true)
        local uiIns = getfromweak(weakUiIns)
        local bIsValid = isvalid(uiIns) and uiIns.PlayTipsAnimation
        if bIsValid then
          uiIns:PlayTipsAnimation()
        end
        Module.ItemDetail:IncTopDragTips()
        if not self._bTopTips then
          self._bTopTips = true
        end
      else
        logerror("ItemDetailPanel.UpdateHeight:UIManager:AddSubUI: weakUiIns is nil!")
      end
    end
  end
  if self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main then
    Module.CommonWidget:SimulateDragOrCancel(self._itemStruct, true)
    Module.ItemDetail:BindUserScrolledEvent()
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    self:SetSourceDescVisible(false)
    self:SetUsePlaceDescVisible(false)
  end
end

-- Original source @ItemDetailPanel.lua, lines 213-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnShowBegin]
ItemDetailPanel.OnShowBegin = function(self)
  if IsHD() then
    self:_RegisterNavGroup()
    self:_EnableGamepadDisplayInput(true)
    self:_InitNavConfig()
  end
end

-- Original source @ItemDetailPanel.lua, lines 221-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnHideBegin]
ItemDetailPanel.OnHideBegin = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
    self:_EnableGamepadDisplayInput(false)
    self:_RemoveNavConfig()
  end
end

-- Original source @ItemDetailPanel.lua, lines 230-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnHide]
ItemDetailPanel.OnHide = function(self)
  self:_RemoveEventListener()
  self:_PauseTickTimer()
  if self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main then
    Module.CommonWidget:SimulateDragOrCancel(self._itemStruct, false)
    Module.ItemDetail:UnBindUserScrolledEvent()
  end
  local GameletLogic = require("DFM.Business.Module.GameletModule.Logic.GameletLogic")
  GameletLogic.SendAllUIReadyAppPandoraGameEvent("PopUIHide ", 1)
end

-- Original source @ItemDetailPanel.lua, lines 244-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnClose]
ItemDetailPanel.OnClose = function(self)
  if self._bValid then
    self:ProcessClose()
  end
  self:_RemoveTickTimer()
  self._bTopTips = nil
  Facade.UIManager:ClearSubUIByParent(self, self.TopTipsSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBtnSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wFloorBtnSlot)
end

-- Original source @ItemDetailPanel.lua, lines 261-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:Close]
ItemDetailPanel.Close = function(self)
  self._parentclass.Close(self)
end

-- Original source @ItemDetailPanel.lua, lines 270-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_AddEventListener]
ItemDetailPanel.AddEventListener = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonDownEvent, self)
  self._buttonMoveHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseMoveEvent:Add(self._OnHandleMouseButtonMoveEvent, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnGlobalItemDragStart, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnGlobalItemDragDrop, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMoveBatch, self._OnItemMoveBatch, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnLootingItemMove, self)
  self:AddLuaEvent(ItemDetailConfig.evtItemDetailPanelNoBtn, self._OnTryFocusSelf, self)
end

-- Original source @ItemDetailPanel.lua, lines 285-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_RemoveEventListener]
ItemDetailPanel.RemoveEventListener = function(self)
  local gameInst = GetGameInstance()
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
  if self._buttonMoveHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseMoveEvent:Remove(self._buttonMoveHandle)
    self._buttonMoveHandle = nil
  end
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailPanel.lua, lines 304-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:ProcessClose]
ItemDetailPanel.ProcessClose = function(self)
  if self._customCloseHandle then
    self._customCloseHandle(self)
  end
  Module.ItemDetail.Field:SetDragInfo(nil)
  local item = self:GetDetailItem()
  Module.ItemDetail.Config.evtItemDetailPanelClosed:Invoke(item)
  if self._closeCallback then
    safecall(self._closeCallback)
    self._closeCallback = nil
  end
  if self._timerHandle then
    self._timerHandle:Release()
  end
  if self._bCancelItemSelectionWhenClose then
    Module.CommonWidget:CancelItemSingleSelect()
  end
end

-- Original source @ItemDetailPanel.lua, lines 327-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnInitExtraData]
ItemDetailPanel.OnInitExtraData = function(self, itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId, transBtnList, layerLevel, bCanDrag, closeCallback, bNeedHideUnequipBulletBtn, bOpenFoldDetail, bOnCommonPop)
  self._itemStruct = itemStruct
  self._parentWidget = parentWidget
  self._bShowBtn = setdefault(bShowBtn, false)
  self._btnTypeList = btnTypeList
  self._btnNavId = btnNavId
  self._transBtnList = transBtnList
  self._layerLevel = layerLevel
  self:SetDragState(setdefault(bCanDrag, false))
  self._closeCallback = closeCallback
  self._bNeedHideUnequipBulletBtn = bNeedHideUnequipBulletBtn
  self._bOpenFoldDetail = bOpenFoldDetail
  self.bOnCommonPop = bOnCommonPop
  self:SetVisibility(self._bSwallowBgTouch and ESlateVisibility.Visible or ESlateVisibility.SelfHitTestInvisible)
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    self:OverrideUISettingsByKv("IsModal", Module.ItemDetail:TryGetLastPopUIIsModalFilterNavIds({
      UIName2ID.ItemDetailPanel,
      UIName2ID.FoldItemDetail
    }))
  end
end

-- Original source @ItemDetailPanel.lua, lines 346-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnDrop]
ItemDetailPanel.OnDrop = function(self, inGeometry, inDragDropEvent, operation)
  if not self._bValid then
    return
  end
  if not self._bCanDrag then
    return
  end
  self:SetVisibility(self._bSwallowBgTouch and ESlateVisibility.Visible or ESlateVisibility.SelfHitTestInvisible)
  local dragWidget = operation.WidgetReference
  local dragInfo = Module.ItemDetail.Field:GetDragInfo()
  if not dragInfo then
    return
  end
  local dragOffset = dragInfo.dragOffset
  Module.ItemDetail.Field:SetDragInfo(nil)
  local absolutePoint = inDragDropEvent:GetScreenSpacePosition()
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(dragInfo.dragPanelParent)
  local localPos = viewportGeometry:AbsoluteToLocal(absolutePoint)
  local safePos = self:_GetSafePosition(dragInfo.startDragPos + localPos - dragOffset)
  dragInfo.dragWidget.Slot:SetPosition(safePos)
end

-- Original source @ItemDetailPanel.lua, lines 367-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnDragOver]
ItemDetailPanel.OnDragOver = function(self, inGeometry, inDragDropEvent, operation)
  if not self._bValid then
    return
  end
  if not self._bCanDrag then
    return
  end
  local dragWidget = operation.WidgetReference
  local dragInfo = Module.ItemDetail.Field:GetDragInfo()
  if not dragInfo then
    return
  end
  local dragOffset = dragInfo.dragOffset
  local absolutePoint = inDragDropEvent:GetScreenSpacePosition()
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(dragInfo.dragPanelParent)
  local localPos = viewportGeometry:AbsoluteToLocal(absolutePoint)
  local safePos = self:_GetSafePosition(dragInfo.startDragPos + localPos - dragOffset)
  dragInfo.dragWidget.Slot:SetPosition(safePos)
end

-- Original source @ItemDetailPanel.lua, lines 388-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnHandleMouseButtonUpEvent]
ItemDetailPanel.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if Module.ItemDetail:GetUserScrolledInGap() then
    return
  end
  if Module.ItemDetail.Field.bDisableCloseOnClickBg then
    return
  end
  self._beginTouchPos = nil
  self._bMoveStateChecked = false
  if not self._bValid then
    return
  end
  if self._bCustomVisibilityControllLogic or not self:IsVisible() then
    return
  end
  self:SetVisibility(self._bSwallowBgTouch and ESlateVisibility.Visible or ESlateVisibility.SelfHitTestInvisible)
  Module.ItemDetail.Field:SetDragInfo(nil)
  if Module.ItemDetail.Field:GetIsLastDrag() then
    return
  end
  if Module.ItemDetail.Field:GetPopCount() > 0 then
    return
  end
  self._oriPanelPos = self._wtItemDetailPanel.Slot:GetPosition()
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = self._wtItemDetailPanel.GetCachedGeometry and UIUtil.CheckAbsolutePointInsideWidget(self._wtItemDetailPanel, absolutePoint) or false
  if self._ignoreWidget and self._ignoreWidget.GetCachedGeometry and not bInside then
    bInside = UIUtil.CheckAbsolutePointInsideWidget(self._ignoreWidget, absolutePoint)
  end
  local transBtnList = self._wtItemDetailView.GetVisibleTransBtn and self._wtItemDetailView:GetVisibleTransBtn()
  if transBtnList and transBtnList.GetCachedGeometry and not bInside then
    bInside = UIUtil.CheckAbsolutePointInsideWidget(transBtnList, absolutePoint)
  end
  if not bInside and Module.ItemDetail:CanItemDetailPanelClose(self._layerLevel, absolutePoint, true) then
    if Module.ItemDetail:GetItemDetailPanelType() ~= EFeatureType.Weapon then
      if self._layerLevel == 1 then
        self:_DelayClosePanel(true)
      else
        self:_ClosePanel(true)
      end
    elseif self.canClose then
      if self._layerLevel == 1 then
        self:_DelayClosePanel(true)
      else
        self:_ClosePanel(true)
      end
    end
  end
end

-- Original source @ItemDetailPanel.lua, lines 440-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnHandleMouseButtonDownEvent]
ItemDetailPanel.OnHandleMouseButtonDownEvent = function(self, mouseEvent)
  if not self._bValid then
    return
  end
  Module.ItemDetail.Field:SetIsLastDrag(false)
  Module.ItemDetail.Field:SetIsLastClosed(false)
  self._bMoveStateChecked = false
  self._beginTouchPos = mouseEvent:GetScreenSpacePosition()
  if self._bCanDrag == false then
    return
  end
end

-- Original source @ItemDetailPanel.lua, lines 451-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnHandleMouseButtonMoveEvent]
ItemDetailPanel.OnHandleMouseButtonMoveEvent = function(self, mouseEvent)
  if not self._bValid then
    return
  end
  if not self._bMoveStateChecked and self._beginTouchPos then
    local absolutePoint = mouseEvent:GetScreenSpacePosition()
    local threshold = 10
    if threshold < math.abs(self._beginTouchPos.X - absolutePoint.X) and threshold < math.abs(self._beginTouchPos.Y - absolutePoint.Y) then
      Module.ItemDetail.Field:SetIsLastDrag(self:IsHit(self._beginTouchPos))
      self._bMoveStateChecked = true
    end
  end
  Module.ItemDetail.Field:SetIsLastClosed(false)
end

-- Original source @ItemDetailPanel.lua, lines 508-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnGlobalItemDragStart]
ItemDetailPanel.OnGlobalItemDragStart = function(self, dragDropInfo, operation, pointerEvent)
  if not self._bValid then
    return
  end
  if self._bHideInDraging and Module.ItemDetail:GetItemDetailPanelType() ~= EFeatureType.Weapon then
    self:_ClosePanel()
  elseif Module.ItemDetail:GetItemDetailPanelType() == EFeatureType.Weapon then
    local item = dragDropInfo.item
    local bItemHaveTeammateBindCondition, itemTeammateBindConditionReason = ItemOperaTool.CheckItemHaveTeammateBindCondition(item)
    if item and item:GetFeatureType() == EFeatureType.Adapter and not bItemHaveTeammateBindCondition then
      self.canClose = false
    else
      self:_ClosePanel()
    end
  end
end

-- Original source @ItemDetailPanel.lua, lines 523-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnGlobalItemDragDrop]
ItemDetailPanel.OnGlobalItemDragDrop = function(self)
  if not self._bValid then
    return
  end
  local bIsWaitingServer = false
  self.canClose = true
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    bIsWaitingServer = Server.InventoryServer:CheckItemIsWaitingServer(self._itemStruct)
  else
    bIsWaitingServer = Server.LootingServer:CheckItemIsWaitingDS(self._itemStruct)
  end
  if not bIsWaitingServer and self._bHideInDraging then
    self:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailPanel.lua, lines 537-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnGlobalItemDragCancelled]
ItemDetailPanel.OnGlobalItemDragCancelled = function(self)
  if not self._bValid then
    return
  end
  local bIsWaitingServer = false
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    bIsWaitingServer = Server.InventoryServer:CheckItemIsWaitingServer(self._itemStruct)
  else
    bIsWaitingServer = Server.LootingServer:CheckItemIsWaitingDS(self._itemStruct)
  end
  if not bIsWaitingServer and self._bHideInDraging then
    self:SelfHitTestInvisible()
  end
end

-- Original source @ItemDetailPanel.lua, lines 550-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnItemMoveBatch]
ItemDetailPanel.OnItemMoveBatch = function(self, itemMoveInfos)
  for _, itemMoveInfo in pairs(itemMoveInfos) do
    if itemMoveInfo.Reason == PropChangeType.Modify then
      self:RefreshSimulateDrag(itemMoveInfo)
    end
  end
end

-- Original source @ItemDetailPanel.lua, lines 558-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnItemMove]
ItemDetailPanel.OnItemMove = function(self, itemMoveInfo)
  if itemMoveInfo.Reason == PropChangeType.Modify then
    self:RefreshSimulateDrag(itemMoveInfo)
  end
end

-- Original source @ItemDetailPanel.lua, lines 565-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnLootingItemMove]
ItemDetailPanel.OnLootingItemMove = function(self, itemMoveInfo)
  if Facade.GameFlowManager:IsInOBMode() then
    return
  end
  local item = itemMoveInfo.item
  if self._itemStruct == item then
    if itemMoveInfo.Reason ~= PropChangeType.Modify then
      self:_ClosePanel()
    else
      self:RefreshSimulateDrag(itemMoveInfo)
    end
  end
end

-- Original source @ItemDetailPanel.lua, lines 579-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:RefreshSimulateDrag]
ItemDetailPanel.RefreshSimulateDrag = function(self, itemMoveInfo)
  if not self._itemStruct or itemMoveInfo.item ~= self._itemStruct or not self._itemStruct:IsWeapon() then
    return
  end
  if not ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
    return
  end
  Module.CommonWidget:SimulateDragOrCancel(self._itemStruct, true)
end

-- Original source @ItemDetailPanel.lua, lines 589-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnProcessCloseBtnClick]
ItemDetailPanel.OnProcessCloseBtnClick = function(self)
  Module.ItemDetail.Field:SetIsLastClosed(false)
  self:_ClosePanel()
end

-- Original source @ItemDetailPanel.lua, lines 594-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_ClosePanel]
ItemDetailPanel.ClosePanel = function(self, bOnlyTop)
  self.bIsDelayClose = false
  if not Module.ItemDetail.Field:GetMainPanelHandle() and self:IsVisible() then
    Facade.UIManager:CloseUI(self)
  else
    Module.ItemDetail:CloseItemDetailPanel(self._layerLevel, bOnlyTop)
  end
  if self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main then
    ItemDetailLogic.SetCloseInfo(self._itemStruct)
  end
end

-- Original source @ItemDetailPanel.lua, lines 617-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_DelayClosePanel]
ItemDetailPanel.DelayClosePanel = function(self, bOnlyTop)
  if ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
    self.bIsDelayClose = true
    Timer.DelayCall(0.01, function()
      self:_ClosePanel(bOnlyTop)
    end, self)
  else
    self:_ClosePanel(bOnlyTop)
  end
end

-- Original source @ItemDetailPanel.lua, lines 628-721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_UpdateDetailViewPosition]
ItemDetailPanel.UpdateDetailViewPosition = function(self, parentWidget, bShowBtn, deltaSpacing, openDirect, bAdjustAlignY, transBtnForceToRight)
  if parentWidget == nil then
    return
  end
  transBtnForceToRight = setdefault(transBtnForceToRight, false)
  deltaSpacing = setdefault(deltaSpacing, 0)
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.W))
  local offsetTop, offsetBottom
  if DFHD_LUA == 1 then
    local uiSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(self._wtItemDetailView)
    uiSlot:SetSize(FSlateChildSize(ESlateSizeRule.Fill))
    if self.bOnCommonPop then
      offsetTop = 434
      offsetBottom = 412
    else
      offsetTop = 180
      offsetBottom = 156
    end
    self._wtDetailViewPos, self._detailViewAlignment, self._newHeight = Module.ItemDetail:GetNewTipsPosType2(self, self._wtItemDetailPanel, parentWidget, nil, true, nil, PC_SCALE, offsetTop, offsetBottom, nil, openDirect, true)
    if not self._wtDetailViewPos then
      return
    end
    self._oldHeight = MIN_DESIRED_HEIGHT
    self._beginUpdateTime = TimeUtil.GetCurrentTimeMillis()
  else
    if self.bOnCommonPop then
      offsetTop = 226
      offsetBottom = 174
    else
      offsetTop = 144
      offsetBottom = 60
    end
    self._wtDetailViewPos, self._detailViewAlignment = Module.ItemDetail:GetNewTipsPos(self, self._wtItemDetailPanel, parentWidget, nil, true, nil, nil, self._layerLevel == Module.ItemDetail.Config.ETipsLayerLevel.Main, nil, true, offsetTop, offsetBottom)
    if not self._wtDetailViewPos then
      return
    end
    if self._transBtnList and 0 < #self._transBtnList then
      local transUISpacing = self._wtItemDetailView:GetSpacing()
      if self._detailViewAlignment.X == 0 then
        if self._wtItemDetailView.SetTransBtnListPos then
          if transBtnForceToRight then
            transUISpacing = 0
            self._wtItemDetailView:SetTransBtnListPos(1)
          else
            self._wtItemDetailView:SetTransBtnListPos(0)
          end
        end
        self._wtDetailViewPos = FVector2D(self._wtDetailViewPos.X + deltaSpacing * (1 - self._detailViewAlignment.X * 2) + transUISpacing, self._wtDetailViewPos.Y)
      else
        self._wtDetailViewPos = FVector2D(self._wtDetailViewPos.X + deltaSpacing * (1 - self._detailViewAlignment.X * 2) - transUISpacing, self._wtDetailViewPos.Y)
        if self._wtItemDetailView.SetTransBtnListPos then
          self._wtItemDetailView:SetTransBtnListPos(1)
        end
      end
    end
  end
  self._wtItemDetailPanel.Slot:SetAlignment(self._detailViewAlignment)
  self._wtItemDetailPanel:SetRenderTransformPivot(self._detailViewAlignment)
  self._wtItemDetailPanel.Slot:SetPosition(self._wtDetailViewPos)
  self._wtItemDetailPanel:SetRenderOpacity(1)
  self._oriPanelPos = self._wtDetailViewPos
  local panelHeight = viewportLocalSize.Y - offsetTop - offsetBottom - localSafePadding.Y
  local bottomOffset = 0
  local titleHeight = 81
  local middleHeight = 0
  if DFHD_LUA == 1 then
  else
    self._wtItemDetailPanel:SetMaxDesiredHeight(panelHeight)
  end
  self._wtItemDetailView:SetContentHeight(panelHeight - titleHeight - middleHeight - bottomOffset, panelHeight - bottomOffset)
end

-- Original source @ItemDetailPanel.lua, lines 723-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_UpdateDetailViewPositionByWidgetInfo]
ItemDetailPanel.UpdateDetailViewPositionByWidgetInfo = function(self, width, height, left, top)
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local safePadding, safePaddingScale, spillOverPadding = UWidgetBlueprintLibrary.GetSafeZonePadding(GetWorld(), FVector4(), FVector2D(0, 0), FVector4())
  local gameAbsPosLT = viewportGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local localSafePadding = viewportGeometry:AbsoluteToLocal(gameAbsPosLT + FVector2D(safePadding.X, safePadding.Y))
  local detailViewY = 144
  if DFHD_LUA == 1 then
    local uiSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(self._wtItemDetailView)
    uiSlot:SetSize(FSlateChildSize(ESlateSizeRule.Fill))
    self._wtDetailViewPos, self._detailViewAlignment, self._newHeight = Module.ItemDetail:GetNewTipsPosTypeByWidgetInfo_Pc(self, self._wtItemDetailPanel, width, height, left, top, 20, 180, 156)
    if not self._wtDetailViewPos then
      return
    end
    self._oldHeight = MIN_DESIRED_HEIGHT
    self._beginUpdateTime = TimeUtil.GetCurrentTimeMillis()
  else
    self._wtDetailViewPos, self._detailViewAlignment = Module.ItemDetail:GetNewTipsPosTypeByWidgetInfo_Mobile(self, self._wtItemDetailPanel, width, height, left, top, 20, 144, 60)
    if not self._wtDetailViewPos then
      return
    end
    local transUISpacing = self._wtItemDetailView:GetSpacing()
    if self._detailViewAlignment.X == 0 then
      if self._wtItemDetailView.SetTransBtnListPos then
        if transBtnForceToRight then
          transUISpacing = 0
          self._wtItemDetailView:SetTransBtnListPos(1)
        else
          self._wtItemDetailView:SetTransBtnListPos(0)
        end
      end
      self._wtDetailViewPos = FVector2D(self._wtDetailViewPos.X + 0 * (1 - self._detailViewAlignment.X * 2) + transUISpacing, self._wtDetailViewPos.Y)
    else
      self._wtDetailViewPos = FVector2D(self._wtDetailViewPos.X + 0 * (1 - self._detailViewAlignment.X * 2) - transUISpacing, self._wtDetailViewPos.Y)
      if self._wtItemDetailView.SetTransBtnListPos then
        self._wtItemDetailView:SetTransBtnListPos(1)
      end
    end
  end
  self._wtItemDetailPanel.Slot:SetAlignment(self._detailViewAlignment)
  self._wtItemDetailPanel:SetRenderTransformPivot(self._detailViewAlignment)
  self._wtItemDetailPanel.Slot:SetPosition(self._wtDetailViewPos)
  self._wtItemDetailPanel:SetRenderOpacity(1)
  self._oriPanelPos = self._wtDetailViewPos
  local panelHeight = viewportLocalSize.Y - detailViewY - 60 - localSafePadding.Y
  if DFHD_LUA ~= 1 and self.bOnCommonPop then
    panelHeight = viewportLocalSize.Y - 226 - 174 - localSafePadding.Y
  end
  local bottomOffset = 0
  local titleHeight = 81
  local middleHeight = 0
  if DFHD_LUA == 1 then
  else
    self._wtItemDetailPanel:SetMaxDesiredHeight(panelHeight)
  end
  self._wtItemDetailView:SetContentHeight(panelHeight - titleHeight - middleHeight - bottomOffset, panelHeight - bottomOffset)
end

-- Original source @ItemDetailPanel.lua, lines 786-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_GetSafePosition]
ItemDetailPanel.GetSafePosition = function(self, oriLocalPosition)
  local alignment = self._wtItemDetailPanel.Slot:GetAlignment()
  local parentGeometry = self:GetCachedGeometry()
  local widgetGeometry = self._wtItemDetailPanel:GetCachedGeometry()
  local adjuestWidgetScaleX = self._wtItemDetailPanel.RenderTransform.Scale.X
  local ltGlobalPos = parentGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local rbGlobalPos = parentGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
  local ltWidgetGlobalPos = widgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local rbWidgetGlobalPos = widgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
  local oriGlobalPos = parentGeometry:LocalToAbsolute(oriLocalPosition) - ltGlobalPos
  local parentViewSize = rbGlobalPos - ltGlobalPos
  local panelGlobalSize = rbWidgetGlobalPos - ltWidgetGlobalPos
  local xOffset = 0
  local yOffset = 0
  if DFHD_LUA == 1 then
    yOffset = math.max(-(oriGlobalPos.Y - alignment.Y * panelGlobalSize.Y), 0)
    if yOffset == 0 then
      yOffset = math.min(parentViewSize.Y - (oriGlobalPos.Y + (1 - alignment.Y) * panelGlobalSize.Y), 0)
    end
  else
    yOffset = math.max(-(oriGlobalPos.Y - alignment.Y * panelGlobalSize.Y), 0)
    if yOffset == 0 then
      yOffset = math.min(parentViewSize.Y - (oriGlobalPos.Y + (1 - alignment.Y) * panelGlobalSize.Y), 0)
    end
  end
  xOffset = math.max(-(oriGlobalPos.X - alignment.X * panelGlobalSize.X), 0)
  if xOffset == 0 then
    xOffset = math.min(parentViewSize.X - (oriGlobalPos.X + (1 - alignment.X) * panelGlobalSize.X), 0)
  end
  local globalSafePos = FVector2D(oriGlobalPos.X + xOffset, oriGlobalPos.Y + yOffset) + ltGlobalPos
  local localSafePos = parentGeometry:AbsoluteToLocal(globalSafePos)
  return localSafePos
end

-- Original source @ItemDetailPanel.lua, lines 827-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_ClearFloorBtn]
ItemDetailPanel.ClearFloorBtn = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wFloorBtnSlot)
end

-- Original source @ItemDetailPanel.lua, lines 837-909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:UpdateItem]
ItemDetailPanel.UpdateItem = function(self, itemStruct, parentWidget, bFastEquippable, bShowBtn, btnTypeList, btnNavId)
  if itemStruct == nil then
    logerror(" ItemDetailPanel UpdateItem : itemStruct is nil ")
    return
  end
  self._itemStruct = itemStruct
  self._parentWidget = parentWidget == nil and self._parentWidget or parentWidget
  self._bShowBtn = bShowBtn == nil and self._bShowBtn or bShowBtn
  self._btnTypeList = btnTypeList == nil and self._btnTypeList or btnTypeList
  self._btnNavId = btnNavId == nil and self._btnNavId or btnNavId

  local function _onContentScroll()
    Module.ItemDetail.Field:SetIsLastDrag(true)
  end

  self:_ClearFloorBtn()
  self._wtItemDetailView:ResetContentBtnCfg()
  self._wtItemDetailView:SetNeedHideUnequipBulletBtnState(self._bNeedHideUnequipBulletBtn)
  if self._bShowBtn == true then
    local state, dayLeft, endTime = self._itemStruct:IsTimeLimitItemValid()
    if state ~= ETimeLimitState.OutOfDate then
      local function _loadFinished(uiIns)
        if not self._bValid then
          self:_ClearFloorBtn()
        else
          ItemDetailConfig.evtItemDetailBtnCreateFinish:Invoke()
        end
      end
      
      if self._btnTypeList == nil then
        if ItemOperaTool.CheckRunWarehouseLogic() then
          self._btnTypeList = InventoryLogic.CreateCommonDetailBtnsInWH(self._itemStruct)
        else
          self._btnTypeList = LootingLogic.CreateCommonDetailBtns(self._itemStruct)
        end
      end
      if self._btnNavId == nil then
        local detailContent = self._wtItemDetailView:GetDetailContent()
        Facade.UIManager:RemoveSubUIByParent(detailContent, detailContent:GetBtnWrapBox())
        if detailContent:GetBtnWrapBox2() then
          Facade.UIManager:RemoveSubUIByParent(detailContent, detailContent:GetBtnWrapBox2())
        end
        self._wtItemDetailView:InitContentBtnCfg(true, true, detailContent, detailContent:GetBtnWrapBox(), self._btnTypeList, UIName2ID.ItemDetailDFCommonButtonV3S1, detailContent:GetContentSlot(), _loadFinished)
      else
        Facade.UIManager:RemoveSubUIByParent(self, self._wtBtnSlot)
        ItemDetailLogic.CreateItemDetailBtnsUI(itemStruct, self, self._wtBtnSlot, self._btnTypeList, self._btnNavId, self._wFloorBtnSlot, _loadFinished)
      end
    else
      self._bShowBtn = false
    end
  end
  self._wtItemDetailView:SetOpenFoldDetail(self._bOpenFoldDetail)
  self._wtItemDetailView:MarkOpenFromPop(true)
  self._wtItemDetailView:UpdateItem(itemStruct, false)
  self._wtItemDetailView:UpdateTransBtn(self._transBtnList)
  self._wtItemDetailView:SetContentScrollCallback(_onContentScroll)
  self._bCancelItemSelectionWhenClose = false
  self:ResetFloorSlot()
  self:_UpdateDetailViewPosition(parentWidget, self._bShowBtn)
  self:PlayInAnimation()
end

-- Original source @ItemDetailPanel.lua, lines 911-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:UpdateDetailViewPosition]
ItemDetailPanel.UpdateDetailViewPosition__L911_913 = function(self, alignWidget, deltaSpacing, bAdjustAlignY, openDirect, transBtnForceToRight)
  self:_UpdateDetailViewPosition(alignWidget, self._bShowBtn, deltaSpacing, openDirect, bAdjustAlignY, transBtnForceToRight)
end

-- Original source @ItemDetailPanel.lua, lines 915-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:UpdateDetailViewPositionByWidgetInfo]
ItemDetailPanel.UpdateDetailViewPositionByWidgetInfo__L915_917 = function(self, width, height, left, top)
  self:_UpdateDetailViewPositionByWidgetInfo(width, height, left, top)
end

-- Original source @ItemDetailPanel.lua, lines 919-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:GetDetailContent]
ItemDetailPanel.GetDetailContent = function(self)
  return self._wtItemDetailView:GetDetailContent()
end

-- Original source @ItemDetailPanel.lua, lines 925-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetCustomVisibilityControllLogic]
ItemDetailPanel.SetCustomVisibilityControllLogic = function(self, bCustom)
  self._bCustomVisibilityControllLogic = bCustom
end

-- Original source @ItemDetailPanel.lua, lines 929-931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:IgnoreWidgetOnBtnUp]
ItemDetailPanel.IgnoreWidgetOnBtnUp = function(self, widget)
  self._ignoreWidget = widget
end

-- Original source @ItemDetailPanel.lua, lines 937-939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:GetParentWidget]
ItemDetailPanel.GetParentWidget = function(self)
  return self._parentWidget
end

-- Original source @ItemDetailPanel.lua, lines 941-943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:GetWidget]
ItemDetailPanel.GetWidget = function(self)
  return self._wtItemDetailPanel
end

-- Original source @ItemDetailPanel.lua, lines 945-956.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:IsHit]
ItemDetailPanel.IsHit = function(self, absolutePoint)
  if self._bCustomVisibilityControllLogic or not self:IsVisible() then
    return false
  end
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtItemDetailPanel, absolutePoint)
  if self._ignoreWidget and not bInside then
    bInside = UIUtil.CheckAbsolutePointInsideWidget(self._ignoreWidget, absolutePoint)
  end
  return bInside
end

-- Original source @ItemDetailPanel.lua, lines 958-960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetHideInDraging]
ItemDetailPanel.SetHideInDraging = function(self, bHideInDraging)
  self._bHideInDraging = bHideInDraging
end

-- Original source @ItemDetailPanel.lua, lines 962-964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetCancelItemSelectionWhenClose]
ItemDetailPanel.SetCancelItemSelectionWhenClose = function(self, bCancelItemSelectionWhenClose)
  self._bCancelItemSelectionWhenClose = bCancelItemSelectionWhenClose
end

-- Original source @ItemDetailPanel.lua, lines 966-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetCustomClosePanelLogic]
ItemDetailPanel.SetCustomClosePanelLogic = function(self, fCustomCloseCallback, caller)
  self._customCloseHandle = SafeCallBack(fCustomCloseCallback, caller)
end

-- Original source @ItemDetailPanel.lua, lines 977-979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetPriceVisible]
ItemDetailPanel.SetPriceVisible = function(self, bVisible)
  self._wtItemDetailView:SetPriceVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 981-983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetKeyDurabilityVisible]
ItemDetailPanel.SetKeyDurabilityVisible = function(self, bVisible)
  self._wtItemDetailView:SetKeyDurabilityVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 985-987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetSourceDescVisible]
ItemDetailPanel.SetSourceDescVisible = function(self, bVisible)
  self._wtItemDetailView:SetSourceDescVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 989-991.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetUsePlaceDescVisible]
ItemDetailPanel.SetUsePlaceDescVisible = function(self, bVisible)
  self._wtItemDetailView:SetUsePlaceDescVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 993-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetWeaponAdapterVisible]
ItemDetailPanel.SetWeaponAdapterVisible = function(self, bVisible)
  self._wtItemDetailView:SetWeaponAdapterVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 997-999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetWeaponBulletVisible]
ItemDetailPanel.SetWeaponBulletVisible = function(self, bVisible)
  self._wtItemDetailView:SetWeaponBulletVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 1001-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetWeaponBulletUnEquipVisible]
ItemDetailPanel.SetWeaponBulletUnEquipVisible = function(self, bVisible)
  self._wtItemDetailView:SetWeaponBulletUnEquipVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 1005-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetSourceInfo]
ItemDetailPanel.SetSourceInfo = function(self, sourceInfo)
  self._wtItemDetailView:SetSourceInfo(sourceInfo)
end

-- Original source @ItemDetailPanel.lua, lines 1009-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetUsePlaceInfo]
ItemDetailPanel.SetUsePlaceInfo = function(self, usePlaceInfo)
  self._wtItemDetailView:SetUsePlaceInfo(usePlaceInfo)
end

-- Original source @ItemDetailPanel.lua, lines 1017-1019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetCloseBtnVisible]
ItemDetailPanel.SetCloseBtnVisible = function(self, bShow)
  self._wtItemDetailView:SetCloseBtnVisible(bShow)
end

-- Original source @ItemDetailPanel.lua, lines 1021-1023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:MarkOpenFromPop]
ItemDetailPanel.MarkOpenFromPop = function(self, bFromPop)
  self._wtItemDetailView:MarkOpenFromPop(bFromPop)
end

-- Original source @ItemDetailPanel.lua, lines 1025-1031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetDragState]
ItemDetailPanel.SetDragState = function(self, bCanDrag)
  self._bCanDrag = bCanDrag
  if self._bCanDrag then
    self._wtItemDetailView:SetDragPanel(self._wtItemDetailPanel, self)
    self._wtItemDetailView:SetCanDragState(bCanDrag)
  end
end

-- Original source @ItemDetailPanel.lua, lines 1033-1035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetAdapterDragState]
ItemDetailPanel.SetAdapterDragState = function(self, bCanDrag)
  self._wtItemDetailView:SetAdapterDragState(bCanDrag)
end

-- Original source @ItemDetailPanel.lua, lines 1037-1039.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetAdapterTipsShowButtonState]
ItemDetailPanel.SetAdapterTipsShowButtonState = function(self, bTipsShowBtton)
  self._wtItemDetailView:SetAdapterTipsShowButtonState(bTipsShowBtton)
end

-- Original source @ItemDetailPanel.lua, lines 1041-1043.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetAdapterFastUnequipState]
ItemDetailPanel.SetAdapterFastUnequipState = function(self, bCanFastUnequip)
  self._wtItemDetailView:SetAdapterFastUnequipState(bCanFastUnequip)
end

-- Original source @ItemDetailPanel.lua, lines 1045-1047.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetOnPoorWeaponState]
ItemDetailPanel.SetOnPoorWeaponState = function(self, bOnPoorWeapon)
  self._wtItemDetailView:SetOnPoorWeaponState(bOnPoorWeapon)
end

-- Original source @ItemDetailPanel.lua, lines 1049-1051.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:IsShowIconItem]
ItemDetailPanel.IsShowIconItem = function(self, bShow)
  self._wtItemDetailView:IsShowIconItem(bShow)
end

-- Original source @ItemDetailPanel.lua, lines 1053-1057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:PlayInAnimation]
ItemDetailPanel.PlayInAnimation = function(self)
  if ItemDetailConfig.FlagEnableItemDetailPanelAnim then
    self._wtItemDetailView:PlayInAnimation()
  end
end

-- Original source @ItemDetailPanel.lua, lines 1059-1061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetBlindBoxCallBack]
ItemDetailPanel.SetBlindBoxCallBack = function(self, callbackFunc)
  self._wtItemDetailView:SetBlindBoxCallBack(callbackFunc)
end

-- Original source @ItemDetailPanel.lua, lines 1063-1065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetDetailBtnClickedCallback]
ItemDetailPanel.SetDetailBtnClickedCallback = function(self, fCallback, callerIns)
  self._wtItemDetailView:SetDetailBtnClickedCallback(fCallback, callerIns)
end

-- Original source @ItemDetailPanel.lua, lines 1067-1069.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetDetailBtnClickedCallback2]
ItemDetailPanel.SetDetailBtnClickedCallback2 = function(self, fCallback, callerIns)
  self._wtItemDetailView:SetDetailBtnClickedCallback2(fCallback, callerIns)
end

-- Original source @ItemDetailPanel.lua, lines 1071-1073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetDetailBtnVisible]
ItemDetailPanel.SetDetailBtnVisible = function(self, bVisible)
  self._wtItemDetailView:SetDetailBtnVisible(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 1075-1077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetDetailBtnVisible2]
ItemDetailPanel.SetDetailBtnVisible2 = function(self, bVisible)
  self._wtItemDetailView:SetDetailBtnVisible2(bVisible)
end

-- Original source @ItemDetailPanel.lua, lines 1082-1091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_SetValid]
ItemDetailPanel.SetValid = function(self, bValid)
  self._bValid = bValid
  if not bValid then
    self._ignoreWidget = nil
    self._wtItemDetailView:Reset()
    self:_ClearFloorBtn()
    local detailContent = self._wtItemDetailView:GetDetailContent()
    Facade.UIManager:RemoveSubUIByParent(self, self._wtBtnSlot)
  end
end

-- Original source @ItemDetailPanel.lua, lines 1093-1096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetSwallowBgTouches]
ItemDetailPanel.SetSwallowBgTouches = function(self, bSwallow)
  self._bSwallowBgTouch = bSwallow
  self:SetVisibility(self._bSwallowBgTouch and ESlateVisibility.Visible or ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailPanel.lua, lines 1098-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetAssemblyQuickOperationInfo]
ItemDetailPanel.SetAssemblyQuickOperationInfo = function(self, fUnEquipWeaponBulletCallback)
  self._wtItemDetailView:SetAssemblyQuickOperationInfo(fUnEquipWeaponBulletCallback)
end

-- Original source @ItemDetailPanel.lua, lines 1102-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:SetBulletDamge]
ItemDetailPanel.SetBulletDamge = function(self, damage, armorDamage)
  self._wtItemDetailView:SetBulletDamge(damage, armorDamage)
end

-- Original source @ItemDetailPanel.lua, lines 1109-1141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:AddToFloorSlot]
ItemDetailPanel.AddToFloorSlot = function(self, navidId, fCallback)
  if not self._wFloorBtnSlot then
    return
  end

  local function fLoadFinCallback(mapPath2ResIns)
    local weakUiIns = Facade.UIManager:AddSubUI(self, navidId, self._wFloorBtnSlot, nil)
    if weakUiIns and getfromweak(weakUiIns) then
      local uiIns = getfromweak(weakUiIns)
      if uiIns and fCallback then
        fCallback(uiIns)
      end
    else
      logerror("ItemDetailPanel.AddToFloorSlot:UIManager:AddSubUI: weakUiIns is nil!")
    end
  end

  if Facade.UIManager:CheckUIHasBeenLoaded(navidId) then
    local weakUiIns = Facade.UIManager:AddSubUI(self, navidId, self._wFloorBtnSlot, nil)
    if weakUiIns and getfromweak(weakUiIns) then
      local uiIns = getfromweak(weakUiIns)
      if uiIns and fCallback then
        fCallback(uiIns)
      end
    else
      logerror("ItemDetailPanel.AddToFloorSlot:UIManager:AddSubUI: weakUiIns is nil!")
    end
  else
    Facade.UIManager:AsyncLoadUIResOnly(navidId, fLoadFinCallback, nil)
  end
end

-- Original source @ItemDetailPanel.lua, lines 1143-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:ResetFloorSlot]
ItemDetailPanel.ResetFloorSlot = function(self)
  if not self._wFloorBtnSlot then
    return
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wFloorBtnSlot)
end

-- Original source @ItemDetailPanel.lua, lines 1148-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:GetItem]
ItemDetailPanel.GetItem = function(self)
  return self._itemStruct
end

-- Original source @ItemDetailPanel.lua, lines 1157-1224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_RegisterNavGroup]
ItemDetailPanel.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  local _wtItemDetailCanvasPanel = self._wtItemDetailView:Wnd("CanvasPanel_55", UIWidgetBase)
  _wtItemDetailCanvasPanel = _wtItemDetailCanvasPanel or self._wtItemDetailView:Wnd("CanvasPanel_Icon", UIWidgetBase)
  if _wtItemDetailCanvasPanel and not self._NavGroupDetailCanvas then
    self._NavGroupDetailCanvas = WidgetUtil.RegisterNavigationGroup(_wtItemDetailCanvasPanel, self, "Grid1D")
  end
  if self._NavGroupDetailCanvas then
    self._NavGroupDetailCanvas:AddNavWidgetToArray(_wtItemDetailCanvasPanel)
  end
  local _wtItemDetailContent = self._wtItemDetailView:Wnd("wItemDetailContent", UIWidgetBase)
  local _wtScrollBoxContent = self._wtItemDetailView:Wnd("DFScrollBox_0", UIWidgetBase)
  local _wtItemDetailPanelBtn = _wtItemDetailContent:Wnd("WBP_ItemDetailPanelBtn", UIWidgetBase)
  if not self._NavGroupDetailPanelBtn then
    self._NavGroupDetailPanelBtn = WidgetUtil.RegisterNavigationGroup(_wtItemDetailPanelBtn, self, "Hittest")
  end
  if self._NavGroupDetailPanelBtn then
    self._NavGroupDetailPanelBtn:AddNavWidgetToArray(_wtItemDetailPanelBtn)
    self._NavGroupDetailPanelBtn:SetScrollRecipient(_wtScrollBoxContent)
  end
  local _wtIRealContentSlot = _wtItemDetailContent:Wnd("_wRealContentSlot", UIWidgetBase)
  if not self._NavGroupRealContentSlot then
    self._NavGroupRealContentSlot = WidgetUtil.RegisterNavigationGroup(_wtIRealContentSlot, self, "Hittest")
  end
  if self._NavGroupRealContentSlot then
    self._NavGroupRealContentSlot:AddNavWidgetToArray(_wtIRealContentSlot)
    self._NavGroupRealContentSlot:SetScrollRecipient(_wtScrollBoxContent)
    self._NavGroupRealContentSlot:SetNavSelectorWidgetVisibility(true)
    self._NavGroupRealContentSlot:SetAutoScrollDestination(EGPNavScrollDestination.IntoView)
    local RealContentSlotNavStrategy = self._NavGroupRealContentSlot:GetOwnerNavStrategy()
    if RealContentSlotNavStrategy then
      RealContentSlotNavStrategy:SetHitPadding(4.0)
    end
  end
  local _wtItemViewSizeBox = self._wtItemDetailView:Wnd("wItemViewSizeBox", UIWidgetBase)
  if not self._NavGroupRoot then
    self._NavGroupRoot = WidgetUtil.RegisterNavigationGroup(_wtItemViewSizeBox, self, "Hittest")
  end
  if self._NavGroupRoot then
    self._NavGroupRoot:MarkIsStackControlGroup()
    WidgetUtil.BuildGroupTree(_wtItemViewSizeBox)
  end
end

-- Original source @ItemDetailPanel.lua, lines 1226-1248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_RemoveNavGroup]
ItemDetailPanel.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroupDetailCanvas then
    self._NavGroupDetailCanvas = nil
  end
  if self._NavGroupDetailPanelBtn then
    self._NavGroupDetailPanelBtn = nil
  end
  if self._NavGroupRealContentSlot then
    self._NavGroupRealContentSlot = nil
  end
  if self._NavGroupRoot then
    self._NavGroupRoot = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @ItemDetailPanel.lua, lines 1250-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_EnableGamepadDisplayInput]
ItemDetailPanel.EnableGamepadDisplayInput = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable == true and Module.CommonWidget:IsEnableGamepadCarryItemFromPop() == true then
    if not self._carryItemHandle and self._itemStruct ~= nil then
      local openedPopItem = Module.CommonWidget:GetOpenedPopItem()
      if self._itemStruct == openedPopItem then
        self._carryItemHandle = self:AddInputActionBinding("CarryItem", EInputEvent.IE_Pressed, self._CarryItemByGamepad, self, EDisplayInputActionPriority.UI_Pop)
        CommonWidgetConfig.Events.evtGlobalItemPopViewOpened:Invoke(true)
      end
    end
  elseif self._carryItemHandle then
    self:RemoveInputActionBinding(self._carryItemHandle)
    self._carryItemHandle = nil
    CommonWidgetConfig.Events.evtGlobalItemPopViewOpened:Invoke(false)
    Module.CommonWidget:SetOpenedPopItemView(nil)
  end
end

-- Original source @ItemDetailPanel.lua, lines 1275-1284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_CarryItemByGamepad]
ItemDetailPanel.CarryItemByGamepad = function(self)
  if not IsHD() then
    return
  end
  local curOpenedPopItemView = Module.CommonWidget:GetOpenedPopItemView()
  if curOpenedPopItemView ~= nil and curOpenedPopItemView.CarryItemFromPopByGamepad then
    curOpenedPopItemView:CarryItemFromPopByGamepad()
  end
end

-- Original source @ItemDetailPanel.lua, lines 1287-1290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnNavBack]
ItemDetailPanel.OnNavBack = function(self)
  ItemDetailLogic.CloseLastPopUI()
  return true
end

-- Original source @ItemDetailPanel.lua, lines 1292-1305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnActivate]
ItemDetailPanel.OnActivate = function(self)
  self:_SetValid(true)
  self._wtDetailViewPos = nil
  self._detailViewAlignment = nil
  self._bHideInDraging = false
  self._bCustomVisibilityControllLogic = false
  self._oriPanelPos = nil
  self._bCanDrag = false
  self.canClose = true
  self._wtItemDetailView:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._bSwallowBgTouch = false
  self:SetCppValue("bSwallowClick", false)
  self:SetCloseBtnVisible(true)
end

-- Original source @ItemDetailPanel.lua, lines 1307-1310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:OnDeactivate]
ItemDetailPanel.OnDeactivate = function(self)
  self:_SetValid(false)
  self:ProcessClose()
end

-- Original source @ItemDetailPanel.lua, lines 1312-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_OnTryFocusSelf]
ItemDetailPanel.OnTryFocusSelf = function(self, ItemDetailContent)
  if self._NavGroupRoot and ItemDetailContent and self._wtItemDetailView and self._wtItemDetailView.GetDetailContent and self._wtItemDetailView:GetDetailContent() == ItemDetailContent then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroupRoot)
  end
end

-- Original source @ItemDetailPanel.lua, lines 1320-1328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_InitNavConfig]
ItemDetailPanel.InitNavConfig = function(self)
  if not IsHD() then
    return
  end
  if not self._NavDynamicTypeHandler then
    self._NavDynamicTypeHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self, WidgetUtil.ENavConfigPriority.UI_Pop)
  end
end

-- Original source @ItemDetailPanel.lua, lines 1330-1339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailPanel][string:_RemoveNavConfig]
ItemDetailPanel.RemoveNavConfig = function(self)
  if not IsHD() then
    return
  end
  if self._NavDynamicTypeHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavDynamicTypeHandler)
    self._NavDynamicTypeHandler = nil
  end
end

return ItemDetailPanel
