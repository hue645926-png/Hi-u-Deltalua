-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase
-- Debug sources: @ControllerRouleteeBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ControllerRouleteeBase = {}

-- Original source @ControllerRouleteeBase.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_RefreshEmpty].<upvalue:log>
ControllerRouleteeBase.RefreshEmpty = function(...)
  loginfo("[ControllerRouleteeBase]", ...)
end

-- Original source @ControllerRouleteeBase.lua, lines 34-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:Ctor]
ControllerRouleteeBase.Ctor = function(self)
  self.rouletteType = HUDToolBarConfig.ERouletteType.None
  self._bHasInitGeometry = false
  self._factor = 0
  self._uiRadius = 0
  self._innerRadius = 0
  self._outerRadius = 0
  self._originalCenter = FVector2D.ZeroVector
  self._dynamicCenter = FVector2D.ZeroVector
  self._rootGeometry = nil
  self._bInDragState = false
  self._startAbsPos = FVector2D.ZeroVector
  self._longPressTimer = nil
  self._wtRootCanvas = self:Wnd("wtRootCanvas", UIWidgetBase)
  self._wtMovableRoot = self:Wnd("wtMovableRoot", UIWidgetBase)
  if DFHD_LUA ~= 1 then
    self._wtArrowBg = self:Wnd("wtArrowBg", UIImage)
    self._wtActiveState = self:Wnd("wtActiveState", UIWidgetBase)
    self._wtCircleBg = self:Wnd("wtCircleBg", UIImage)
    self._wtMoveIcon = self:Wnd("wtMoveIcon", UIWidgetBase)
    self._wtMoveIcon:Collapsed()
  end
  self._wtItemInfoPanel = self:Wnd("wtItemInfoPanel", UIWidgetBase)
  self._wtItemIcon = self:Wnd("ItemIcon", UIImage)
  if DFHD_LUA ~= 1 then
  end
  self._wtCurNum = self:Wnd("wtCurNum", UITextBlock)
  self._wtMaxNum = self:Wnd("wtMaxNum", UITextBlock)
  self:_InitHUDState()
  self.bCanClickRouletee = true
  if DFHD_LUA == 1 then
    self._innerRadius = 50
    self._outerRadius = 300
    self.ScreenCenter = FVector2D.ZeroVector
    self.ViewportPoint = FVector2D.ZeroVector
    self.ViewportScale = 1
    self.localCtrl = UGameplayStatics.GetPlayerController(GetGameInstance(), 0)
    self.world = GetWorld()
    self.cursorOffset = FVector2D.ZeroVector
    self.NormalizedCursorPosition = FVector2D.ZeroVector
    self._wtNoItemIcon = self:Wnd("NoItemIcon", UIImage)
  end
  self.bEnableTick = true
end

-- Original source @ControllerRouleteeBase.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnSOLSettlementFirstUIShow]
ControllerRouleteeBase.OnSOLSettlementFirstUIShow = function(self)
  loginfo("ControllerRouleteeBase:OnSOLSettlementFirstUIShow()")
  self.bEnableTick = false
  HUDToolBarLogic.HideRoulettePanel()
end

-- Original source @ControllerRouleteeBase.lua, lines 100-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnClientSelfDied]
ControllerRouleteeBase.OnClientSelfDied = function(self)
  loginfo("ControllerRouleteeBase:OnClientSelfDied()")
  self.bEnableTick = false
  HUDToolBarLogic.HideRoulettePanel()
end

-- Original source @ControllerRouleteeBase.lua, lines 106-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnClientSelfReborn]
ControllerRouleteeBase.OnClientSelfReborn = function(self)
  loginfo("ControllerRouleteeBase:OnClientSelfReborn()")
  self.bEnableTick = true
  HUDToolBarLogic.HideRoulettePanel()
end

-- Original source @ControllerRouleteeBase.lua, lines 112-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:GetInjectionList]
ControllerRouleteeBase.GetInjectionList = function(self)
  local list = LuaUIHUDBaseView.GetInjectionList(self)
  table.append(list, {
    "OnTouchStarted",
    "OnTouchMoved",
    "OnTouchEnded",
    "OnStartLocalFocus"
  })
  return list
end

-- Original source @ControllerRouleteeBase.lua, lines 123-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnNativePaint]
ControllerRouleteeBase.OnNativePaint = function(self, context)
  if self._bInDragState then
    UGPWidgetUtil.DrawCircle(context, self._dynamicCenter, FVector2D(1, 1), ColorUtil.GetLinearColorByHex("FFFFFFFF"), self._innerRadius, 12, false, 1)
    UGPWidgetUtil.DrawCircle(context, self._dynamicCenter, FVector2D(1, 1), ColorUtil.GetLinearColorByHex("FF0000FF"), self._outerRadius, 12, false, 1)
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 133-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnOpen]
ControllerRouleteeBase.OnOpen = function(self)
  self:_ToggleDragState(false)
  self._callbackHandler = UGPGameplayDelegates.Get(GetWorld()).OnSkillApplyAssaultEffect:Add(CreateCPlusCallBack(self._OnSkillApplyAssaultEffect, self))
  self:_InitDelegate()
  print("ControllerRouleteeBase:OnOpen()")
end

-- Original source @ControllerRouleteeBase.lua, lines 141-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnClose]
ControllerRouleteeBase.OnClose = function(self)
  if self._callbackHandler then
    UGPGameplayDelegates.Get(GetWorld()).OnSkillApplyAssaultEffect:Remove(self._callbackHandler)
    self._callbackHandler = nil
  end
  self:_RemoveDelegate()
  print("ControllerRouleteeBase:OnClose()")
end

-- Original source @ControllerRouleteeBase.lua, lines 150-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnShow]
ControllerRouleteeBase.OnShow = function(self)
  self:_InitLuaEvents()
  self:_InternalRefresh()
end

-- Original source @ControllerRouleteeBase.lua, lines 157-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnHide]
ControllerRouleteeBase.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:_ReleaseLongPressTimer()
end

-- Original source @ControllerRouleteeBase.lua, lines 165-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:Destroy]
ControllerRouleteeBase.Destroy = function(self)
  print("ControllerRouleteeBase:Destroy()")
end

-- Original source @ControllerRouleteeBase.lua, lines 170-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_OnSkillApplyAssaultEffect]
ControllerRouleteeBase.OnSkillApplyAssaultEffect = function(self, apply, duration, IsSelf)
  if apply and IsSelf then
    self.bCanClickRouletee = false
    Timer.DelayCall(duration, function()
      self.bCanClickRouletee = true
    end)
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 185-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:Imp_OnTouchStarted]
ControllerRouleteeBase.Imp_OnTouchStarted = function(self, inGeometry, inGestureEvent)
  log("OnNativeTouchStarted")
  if ControllerRouleteeBase.TouchIndex == -1 then
    ControllerRouleteeBase.TouchIndex = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  end
  local reply = UWidgetBlueprintLibrary.Handled()
  if not self:_CheckShouldTriggerRoulette() then
    return reply
  end
  self:_PrepareGeometryData()
  self:_StartLongPressTimer()
  local absolutePoint = UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(inGestureEvent)
  self._startAbsPos = self._rootGeometry:AbsoluteToLocal(absolutePoint)
  self:SetCppValue("bUseLuaPaint", Module.HUDToolBar.Field:GetShowRouletteDebugInfo())
  reply = UWidgetBlueprintLibrary.CaptureMouse(reply, self)
  return reply
end

-- Original source @ControllerRouleteeBase.lua, lines 211-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:Imp_OnTouchMoved]
ControllerRouleteeBase.Imp_OnTouchMoved = function(self, inGeometry, inGestureEvent)
  log("OnNativeOnTouchMoved")
  local reply = UWidgetBlueprintLibrary.Handled()
  local touchIndex = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  if not self:_CheckShouldTriggerRoulette() then
    return reply
  end
  if touchIndex ~= ControllerRouleteeBase.TouchIndex then
    return reply
  end
  if not self._rootGeometry then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  local localPos = self:_GetSmoothedTouchPosition(ControllerRouleteeBase.TouchIndex, inGestureEvent)
  if self._bInDragState then
    local diffVector = localPos - self._dynamicCenter
    local distance = diffVector:Size()
    local tolerance = 1.0E-6
    local dirVector = diffVector:GetSafeNormal(tolerance)
    local radius = self._factor >= 1 and self._innerRadius or self._outerRadius
    self._factor = distance / radius
    radius = self._factor >= 1 and self._innerRadius or self._outerRadius
    self._factor = distance / radius
    if DFHD_LUA ~= 1 then
      local targetMoveBtnPos = dirVector * math.min(distance, radius)
      local movableBtnSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMoveIcon)
      movableBtnSlot:SetPosition(targetMoveBtnPos)
      local moveAngle = self:CalculateAngle(FVector2D(0, 1), FVector2D(dirVector.X, -dirVector.Y))
      if distance < tolerance then
        moveAngle = 0
      end
      self._wtActiveState:SetRenderTransformAngle(moveAngle - 45)
    end
    local offset = distance - self._outerRadius
    if 0 < offset then
      self._dynamicCenter = self._dynamicCenter + dirVector * offset
    end
    dirVector.Y = -dirVector.Y
    HUDToolBarLogic.NotifyPalettePanel(dirVector, self._factor)
  elseif (localPos - self._startAbsPos):Size() < ControllerRouleteeBase.CLICK_AREA_TOLERANCE then
  else
    self:_ReleaseLongPressTimer()
    local distance = (localPos - self._dynamicCenter):Size()
    if distance < self._uiRadius then
      self:_ToggleDragState(true)
    end
  end
  reply = UWidgetBlueprintLibrary.CaptureMouse(reply, self)
  return reply
end

-- Original source @ControllerRouleteeBase.lua, lines 296-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:Imp_OnTouchEnded]
ControllerRouleteeBase.Imp_OnTouchEnded = function(self, inGeometry, inGestureEvent)
  log("OnNativeTouchEnded")
  ControllerRouleteeBase.TouchIndex_End = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  local shouldHandleSelect = true
  if ControllerRouleteeBase.TouchIndex ~= ControllerRouleteeBase.TouchIndex_End then
    shouldHandleSelect = false
  end
  local localPos = self:_GetSmoothedTouchPosition(ControllerRouleteeBase.TouchIndex, inGestureEvent)
  ControllerRouleteeBase.TouchIndex = -1
  if not self:_CheckShouldTriggerRoulette() then
    if shouldHandleSelect then
      self:_HandleClickLogic()
    end
    return
  end
  if not self._rootGeometry then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  self:_ReleaseLongPressTimer()
  if self._bInDragState then
    self:_ToggleDragState(false)
    if DFHD_LUA ~= 1 then
      local movableBtnSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMoveIcon)
      movableBtnSlot:SetPosition(FVector2D.ZeroVector)
    end
    if shouldHandleSelect then
      HUDToolBarLogic.NotifyPalettePanelSearchDone()
    end
  elseif shouldHandleSelect then
    local distance = (localPos - self._originalCenter):Size()
    if distance < self._uiRadius then
      self:_HandleClickLogic()
    end
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 363-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_GetRootBtn]
ControllerRouleteeBase.GetRootBtn = function(self)
  return self._wtRootBtn
end

-- Original source @ControllerRouleteeBase.lua, lines 379-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_InitHUDState]
ControllerRouleteeBase.InitHUDState = function(self)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Operating3DUI)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Settlement)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_PrepareTime)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RescueSomeOne)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Burden)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_DriveVehicle)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RideVehicle)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_CutScene)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_UseHeavyMachineGun)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Reloading)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ForbidFire)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_UseTelescope)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Monitor)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_PVEQuestPanelOnly)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SOLQuestOperation)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Dying)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Dead)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_OpenMap)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RedeployView)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_BattleScoreDetails)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SafeHouseRange)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_DyingView)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ObserverMode)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_EscPanel)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_GlobalHideAllHUD)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_BeingRescue)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SOLKillerInfoCardView)
  if DFHD_LUA ~= 1 then
    self:AddStateToInVisibleGameHudState(GameHUDState.GHS_LiveSpectate)
    self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ObserverMode)
  end
  if DFHD_LUA == 1 then
    self:AddStateToInVisibleGameHudState(GameHUDState.GHS_WeaponInspect)
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 422-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_PrepareGeometryData]
ControllerRouleteeBase.PrepareGeometryData = function(self)
  local rootBtn = self:_GetRootBtn()
  if not rootBtn then
    logerror("ControllerRouleteeBase rootBtn == nil")
  end
  if rootBtn then
    self._bHasInitGeometry = true
    local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(rootBtn)
    local size = slot:GetSize()
    self._uiRadius = (size.X + size.Y) / 4
    local geometry = rootBtn:GetCachedGeometry()
    local midAbsPos = geometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_CENTER_VECTOR)
    local rootGeometry = self._wtRootCanvas:GetCachedGeometry()
    if not rootGeometry then
      logerror("ControllerRouleteeBase rootGeometry == nil")
    end
    self._rootGeometry = rootGeometry
    self._originalCenter = rootGeometry:AbsoluteToLocal(midAbsPos)
  end
  self._innerRadius = Module.HUDToolBar.Field:GetRouletteInnerRadius()
  self._outerRadius = Module.HUDToolBar.Field:GetRouletteOuterRadius()
  self._factor = 0
  self._startAbsPos = FVector2D.ZeroVector
  self._dynamicCenter = self._originalCenter
end

-- Original source @ControllerRouleteeBase.lua, lines 458-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_InitLuaEvents]
ControllerRouleteeBase.InitLuaEvents = function(self)
end

-- Original source @ControllerRouleteeBase.lua, lines 462-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_InitDelegate]
ControllerRouleteeBase.InitDelegate = function(self)
  if UDFMGameplayDelegates ~= nil then
    self._fOnSOLSettlementFirstUIShow = CreateCallBack(self.OnSOLSettlementFirstUIShow, self)
    self._OnSOLSettlementFirstUIShowHandler = UDFMGameplayDelegates.Get(GetWorld()).OnSOLSettlementFirstUIShow:Add(self._fOnSOLSettlementFirstUIShow)
  end
  if UGPGameplayDelegates ~= nil then
    self._fOnClientSelfDied = CreateCallBack(self.OnClientSelfDied, self)
    self._OnClientSelfDiedHandler = UGPGameplayDelegates.Get(GetWorld()).OnClientSelfDied:Add(self._fOnClientSelfDied)
  end
  if UGPGameplayDelegates ~= nil then
    self._fOnClientSelfReborn = CreateCallBack(self.OnClientSelfReborn, self)
    self._OnClientSelfRebornHandler = UGPGameplayDelegates.Get(GetWorld()).OnClientSelfReborn:Add(self._fOnClientSelfReborn)
  end
  if UHUDStateManager ~= nil then
    if self.OnHudStateAddedHandler == nil then
      local fOnHudStateChanged = CreateCallBack(self.OnHudStateAdded, self)
      self.OnHudStateAddedHandler = UHUDStateManager.Get(self).OnGameHUDStateAdded:Add(fOnHudStateChanged)
    end
    if self.OnHudStateRemovedHandler == nil then
      local fOnHudStateChanged = CreateCallBack(self.OnHudStateRemoved, self)
      self.OnHudStateRemovedHandler = UHUDStateManager.Get(self).OnGameHUDStateRemoved:Add(fOnHudStateChanged)
    end
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 487-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_RemoveDelegate]
ControllerRouleteeBase.RemoveDelegate = function(self)
  if isvalid(self._OnSOLSettlementFirstUIShowHandler) then
    UDFMGameplayDelegates.Get(GetWorld()).OnSOLSettlementFirstUIShow:Remove(self._OnSOLSettlementFirstUIShowHandler)
    self._OnSOLSettlementFirstUIShowHandler = nil
  end
  if isvalid(self._OnClientSelfDiedHandler) then
    UGPGameplayDelegates.Get(GetWorld()).OnClientSelfDied:Remove(self._OnClientSelfDiedHandler)
    self._OnClientSelfDiedHandler = nil
  end
  if isvalid(self._OnClientSelfRebornHandler) then
    UGPGameplayDelegates.Get(GetWorld()).OnClientSelfReborn:Remove(self._OnClientSelfRebornHandler)
    self._OnClientSelfRebornHandler = nil
  end
  if UHUDStateManager ~= nil then
    if self.OnHudStateAddedHandler ~= nil then
      UHUDStateManager.Get(GetWorld()).OnGameHUDStateAdded:Remove(self.OnHudStateAddedHandler)
      self.OnHudStateAddedHandler = nil
    end
    if self.OnHudStateRemovedHandler ~= nil then
      UHUDStateManager.Get(GetWorld()).OnGameHUDStateRemoved:Remove(self.OnHudStateRemovedHandler)
      self.OnHudStateRemovedHandler = nil
    end
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 511-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_InternalRefresh]
ControllerRouleteeBase.InternalRefresh = function(self)
  if not self:_CheckShouldTriggerRoulette() and DFHD_LUA ~= 1 then
    self._wtArrowBg:Collapsed()
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 519-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_RefreshEmpty]
ControllerRouleteeBase.RefreshEmpty__L519_527 = function(self)
  if DFHD_LUA == 1 then
    self._wtNoItemIcon:SelfHitTestInvisible()
  end
  self._wtItemIcon:Collapsed()
  log("ControllerRouleteeMed _wtItemIcon:Collapsed()")
  self._wtItemInfoPanel:Collapsed()
end

-- Original source @ControllerRouleteeBase.lua, lines 529-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_ToggleDragState]
ControllerRouleteeBase.ToggleDragState = function(self, bInDragState)
  self._bInDragState = bInDragState
  if bInDragState then
    self._wtRootCanvas:Visible()
    if DFHD_LUA ~= 1 then
      self._wtArrowBg:Collapsed()
      if self._wtActiveState then
        self._wtActiveState:SelfHitTestInvisible()
        self._wtMoveIcon:SelfHitTestInvisible()
      end
    end
    HUDToolBarLogic.ShowRoulettePanel(self.rouletteType)
  else
    self._wtRootCanvas:SelfHitTestInvisible()
    if DFHD_LUA ~= 1 then
      self._wtArrowBg:SelfHitTestInvisible()
      if self._wtActiveState then
        self._wtActiveState:Collapsed()
        self._wtMoveIcon:Collapsed()
      end
    end
    HUDToolBarLogic.HideRoulettePanel()
  end
  self:_ReleaseLongPressTimer()
end

-- Original source @ControllerRouleteeBase.lua, lines 575-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_CheckShouldTriggerRoulette]
ControllerRouleteeBase.CheckShouldTriggerRoulette = function(self)
  return not InGameController:Get():IsMPMode() and self.bCanClickRouletee
end

-- Original source @ControllerRouleteeBase.lua, lines 579-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_StartLongPressTimer]
ControllerRouleteeBase.StartLongPressTimer = function(self)
  self:_ReleaseLongPressTimer()
  local longPressDuration = Module.HUDToolBar.Field:GetRouletteLongPressDuration()
  self._longPressTimer = Timer.DelayCall(longPressDuration, self._OnLongPressed, self)
end

-- Original source @ControllerRouleteeBase.lua, lines 586-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_OnLongPressed]
ControllerRouleteeBase.OnLongPressed = function(self)
  self:_ToggleDragState(true)
end

-- Original source @ControllerRouleteeBase.lua, lines 590-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_ReleaseLongPressTimer]
ControllerRouleteeBase.ReleaseLongPressTimer = function(self)
  Timer.CancelDelay(self._longPressTimer)
  self._longPressTimer = nil
end

-- Original source @ControllerRouleteeBase.lua, lines 603-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:_GetSmoothedTouchPosition]
ControllerRouleteeBase.GetSmoothedTouchPosition = function(self, touchIndex, pointerEvent)
  if not self._rootGeometry then
    return FVector2D.ZeroVector
  end
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(GetWorld())
  local pos = UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(pointerEvent)
  local viewportScale = UWidgetLayoutLibrary.GetViewportScale(GetWorld())
  local ret = pos
  ret = viewportGeometry:LocalToAbsolute(LuaGlobalConst.TOP_LEFT_VECTOR) + ret
  return self._rootGeometry:AbsoluteToLocal(ret)
end

-- Original source @ControllerRouleteeBase.lua, lines 622-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:CalculateAngle]
ControllerRouleteeBase.CalculateAngle = function(self, InVectorA, InVectorB)
  MagnitudeA = InVectorA:Size()
  MagnitudeB = InVectorB:Size()
  DotProduct = FVector2D.DotProduct(InVectorA, InVectorB)
  CosineAngle = DotProduct / (MagnitudeA * MagnitudeB)
  Radians = UKismetMathLibrary.Acos(CosineAngle)
  Angle = UKismetMathLibrary.RadiansToDegrees(Radians)
  CrossProduct = FVector2D.CrossProduct(InVectorA, InVectorB)
  if CrossProduct > 0 then
    return 360.0 - Angle
  else
    return Angle
  end
  return 0.0
end

-- Original source @ControllerRouleteeBase.lua, lines 651-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnHudStateAdded]
ControllerRouleteeBase.OnHudStateAdded = function(self, State)
  if table.contains(self.InVisibleGameHudState, State) then
    ControllerRouleteeBase.TouchIndex = -1
    self:_ReleaseLongPressTimer()
    if self._bInDragState then
      self:_ToggleDragState(false)
    end
  end
  if DFHD_LUA == 1 then
    self:CheckHDRouletteCanTick()
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 667-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:OnHudStateRemoved]
ControllerRouleteeBase.OnHudStateRemoved = function(self, State)
  if DFHD_LUA == 1 then
    self:CheckHDRouletteCanTick()
  end
end

-- Original source @ControllerRouleteeBase.lua, lines 673-688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.ControllerRouleteeBase][string:CheckHDRouletteCanTick]
ControllerRouleteeBase.CheckHDRouletteCanTick = function(self)
  if DFHD_LUA == 1 then
    if UHUDStateManager ~= nil then
      local hudStateManager = UHUDStateManager.Get(self)
      if isvalid(hudStateManager) then
        for i, value in pairs(self.InVisibleGameHudState) do
          if hudStateManager:HasState(value) then
            self.bEnableTick = false
            return
          end
        end
      end
    end
    self.bEnableTick = true
  end
end

return ControllerRouleteeBase
