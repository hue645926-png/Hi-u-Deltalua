-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase
-- Debug sources: @ControllerRouletteHudBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ControllerRouletteHudBase = {}

-- Original source @ControllerRouletteHudBase.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_RefreshEmpty].<upvalue:log>
ControllerRouletteHudBase.RefreshEmpty = function(...)
  loginfo("[ControllerRouleteeBase]", ...)
end

-- Original source @ControllerRouletteHudBase.lua, lines 32-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:Ctor]
ControllerRouletteHudBase.Ctor = function(self)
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

-- Original source @ControllerRouletteHudBase.lua, lines 90-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnSOLSettlementFirstUIShow]
ControllerRouletteHudBase.OnSOLSettlementFirstUIShow = function(self)
  loginfo("ControllerRouleteeBase:OnSOLSettlementFirstUIShow()")
  self.bEnableTick = false
  HUDToolBarLogic.HideRoulettePanel()
end

-- Original source @ControllerRouletteHudBase.lua, lines 96-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnClientSelfDied]
ControllerRouletteHudBase.OnClientSelfDied = function(self)
  loginfo("ControllerRouleteeBase:OnClientSelfDied()")
  self.bEnableTick = false
  HUDToolBarLogic.HideRoulettePanel()
end

-- Original source @ControllerRouletteHudBase.lua, lines 102-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnClientSelfReborn]
ControllerRouletteHudBase.OnClientSelfReborn = function(self)
  loginfo("ControllerRouleteeBase:OnClientSelfReborn()")
  self.bEnableTick = true
  HUDToolBarLogic.HideRoulettePanel()
end

-- Original source @ControllerRouletteHudBase.lua, lines 108-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:GetInjectionList]
ControllerRouletteHudBase.GetInjectionList = function(self)
  local list = LuaHUDView.GetInjectionList(self)
  table.append(list, {
    "OnTouchStarted",
    "OnTouchMoved",
    "OnTouchEnded",
    "OnStartLocalFocus"
  })
  return list
end

-- Original source @ControllerRouletteHudBase.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnNativePaint]
ControllerRouletteHudBase.OnNativePaint = function(self, context)
  if self._bInDragState then
    UGPWidgetUtil.DrawCircle(context, self._dynamicCenter, FVector2D(1, 1), ColorUtil.GetLinearColorByHex("FFFFFFFF"), self._innerRadius, 12, false, 1)
    UGPWidgetUtil.DrawCircle(context, self._dynamicCenter, FVector2D(1, 1), ColorUtil.GetLinearColorByHex("FF0000FF"), self._outerRadius, 12, false, 1)
  end
end

-- Original source @ControllerRouletteHudBase.lua, lines 129-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnOpen]
ControllerRouletteHudBase.OnOpen = function(self)
  self:_ToggleDragState(false)
  self._callbackHandler = UGPGameplayDelegates.Get(GetWorld()).OnSkillApplyAssaultEffect:Add(CreateCPlusCallBack(self._OnSkillApplyAssaultEffect, self))
  self:_InitDelegate()
  print("ControllerRouleteeBase:OnOpen()")
end

-- Original source @ControllerRouletteHudBase.lua, lines 137-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnClose]
ControllerRouletteHudBase.OnClose = function(self)
  if self._callbackHandler then
    UGPGameplayDelegates.Get(GetWorld()).OnSkillApplyAssaultEffect:Remove(self._callbackHandler)
    self._callbackHandler = nil
  end
  self:_RemoveDelegate()
  print("ControllerRouleteeBase:OnClose()")
end

-- Original source @ControllerRouletteHudBase.lua, lines 146-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnShow]
ControllerRouletteHudBase.OnShow = function(self)
  self:_InitLuaEvents()
  self:_InternalRefresh()
end

-- Original source @ControllerRouletteHudBase.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnHide]
ControllerRouletteHudBase.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:_ReleaseLongPressTimer()
end

-- Original source @ControllerRouletteHudBase.lua, lines 161-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:Destroy]
ControllerRouletteHudBase.Destroy = function(self)
  print("ControllerRouleteeBase:Destroy()")
  LuaHUDView.Destroy(self)
end

-- Original source @ControllerRouletteHudBase.lua, lines 167-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_OnSkillApplyAssaultEffect]
ControllerRouletteHudBase.OnSkillApplyAssaultEffect = function(self, apply, duration, IsSelf)
  if apply and IsSelf then
    self.bCanClickRouletee = false
    Timer.DelayCall(duration, function()
      self.bCanClickRouletee = true
    end)
  end
end

-- Original source @ControllerRouletteHudBase.lua, lines 182-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:Imp_OnTouchStarted]
ControllerRouletteHudBase.Imp_OnTouchStarted = function(self, inGeometry, inGestureEvent)
  log("OnNativeTouchStarted")
  if ControllerRouletteHudBase.TouchIndex == -1 then
    ControllerRouletteHudBase.TouchIndex = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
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

-- Original source @ControllerRouletteHudBase.lua, lines 208-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:Imp_OnTouchMoved]
ControllerRouletteHudBase.Imp_OnTouchMoved = function(self, inGeometry, inGestureEvent)
  log("OnNativeOnTouchMoved")
  local reply = UWidgetBlueprintLibrary.Handled()
  local touchIndex = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  if not self:_CheckShouldTriggerRoulette() then
    return reply
  end
  if touchIndex ~= ControllerRouletteHudBase.TouchIndex then
    return reply
  end
  if not self._rootGeometry then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  local localPos = self:_GetSmoothedTouchPosition(ControllerRouletteHudBase.TouchIndex, inGestureEvent)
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
  elseif (localPos - self._startAbsPos):Size() < ControllerRouletteHudBase.CLICK_AREA_TOLERANCE then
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

-- Original source @ControllerRouletteHudBase.lua, lines 293-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:Imp_OnTouchEnded]
ControllerRouletteHudBase.Imp_OnTouchEnded = function(self, inGeometry, inGestureEvent)
  log("OnNativeTouchEnded")
  ControllerRouletteHudBase.TouchIndex_End = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  local shouldHandleSelect = true
  if ControllerRouletteHudBase.TouchIndex ~= ControllerRouletteHudBase.TouchIndex_End then
    shouldHandleSelect = false
  end
  local localPos = self:_GetSmoothedTouchPosition(ControllerRouletteHudBase.TouchIndex, inGestureEvent)
  ControllerRouletteHudBase.TouchIndex = -1
  self:_ReleaseLongPressTimer()
  if self._bInDragState then
    self:_ToggleDragState(false)
    if DFHD_LUA ~= 1 then
      local movableBtnSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtMoveIcon)
      movableBtnSlot:SetPosition(FVector2D.ZeroVector)
    end
    if shouldHandleSelect and self:_CheckShouldTriggerRoulette() then
      HUDToolBarLogic.NotifyPalettePanelSearchDone(true)
    end
    return
  end
  if not self:_CheckShouldTriggerRoulette() then
    if shouldHandleSelect then
      self:_HandleClickLogic()
    end
    return
  end
  if not self._rootGeometry then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if shouldHandleSelect then
    local distance = (localPos - self._originalCenter):Size()
    if distance < self._uiRadius then
      self:_HandleClickLogic()
    end
  end
end

-- Original source @ControllerRouletteHudBase.lua, lines 365-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_GetRootBtn]
ControllerRouletteHudBase.GetRootBtn = function(self)
  return self._wtRootBtn
end

-- Original source @ControllerRouletteHudBase.lua, lines 381-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_PrepareGeometryData]
ControllerRouletteHudBase.PrepareGeometryData = function(self)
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

-- Original source @ControllerRouletteHudBase.lua, lines 417-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_InitLuaEvents]
ControllerRouletteHudBase.InitLuaEvents = function(self)
end

-- Original source @ControllerRouletteHudBase.lua, lines 421-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_InitDelegate]
ControllerRouletteHudBase.InitDelegate = function(self)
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

-- Original source @ControllerRouletteHudBase.lua, lines 446-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_RemoveDelegate]
ControllerRouletteHudBase.RemoveDelegate = function(self)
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

-- Original source @ControllerRouletteHudBase.lua, lines 470-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_InternalRefresh]
ControllerRouletteHudBase.InternalRefresh = function(self)
  if not self:_CheckShouldTriggerRoulette() and DFHD_LUA ~= 1 then
    self._wtArrowBg:Collapsed()
  end
end

-- Original source @ControllerRouletteHudBase.lua, lines 478-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_RefreshEmpty]
ControllerRouletteHudBase.RefreshEmpty__L478_486 = function(self)
  if DFHD_LUA == 1 then
    self._wtNoItemIcon:SelfHitTestInvisible()
  end
  self._wtItemIcon:Collapsed()
  log("ControllerRouleteeMed _wtItemIcon:Collapsed()")
  self._wtItemInfoPanel:Collapsed()
end

-- Original source @ControllerRouletteHudBase.lua, lines 488-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_ToggleDragState]
ControllerRouletteHudBase.ToggleDragState = function(self, bInDragState)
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

-- Original source @ControllerRouletteHudBase.lua, lines 535-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_CheckShouldTriggerRoulette]
ControllerRouletteHudBase.CheckShouldTriggerRoulette = function(self)
  return not InGameController:Get():IsMPMode() and self.bCanClickRouletee
end

-- Original source @ControllerRouletteHudBase.lua, lines 539-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_StartLongPressTimer]
ControllerRouletteHudBase.StartLongPressTimer = function(self)
  self:_ReleaseLongPressTimer()
  local longPressDuration = Module.HUDToolBar.Field:GetRouletteLongPressDuration()
  self._longPressTimer = Timer.DelayCall(longPressDuration, self._OnLongPressed, self)
end

-- Original source @ControllerRouletteHudBase.lua, lines 546-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_OnLongPressed]
ControllerRouletteHudBase.OnLongPressed = function(self)
  self:_ToggleDragState(true)
end

-- Original source @ControllerRouletteHudBase.lua, lines 550-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_ReleaseLongPressTimer]
ControllerRouletteHudBase.ReleaseLongPressTimer = function(self)
  Timer.CancelDelay(self._longPressTimer)
  self._longPressTimer = nil
end

-- Original source @ControllerRouletteHudBase.lua, lines 563-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:_GetSmoothedTouchPosition]
ControllerRouletteHudBase.GetSmoothedTouchPosition = function(self, touchIndex, pointerEvent)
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

-- Original source @ControllerRouletteHudBase.lua, lines 582-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:CalculateAngle]
ControllerRouletteHudBase.CalculateAngle = function(self, InVectorA, InVectorB)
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

-- Original source @ControllerRouletteHudBase.lua, lines 611-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnHudStateAdded]
ControllerRouletteHudBase.OnHudStateAdded = function(self, State)
  if table.contains(self.InVisibleGameHudState, State) then
    ControllerRouletteHudBase.TouchIndex = -1
    self:_ReleaseLongPressTimer()
    if self._bInDragState then
      self:_ToggleDragState(false)
    end
  end
  if DFHD_LUA == 1 then
    self:CheckHDRouletteCanTick()
  end
end

-- Original source @ControllerRouletteHudBase.lua, lines 627-631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:OnHudStateRemoved]
ControllerRouletteHudBase.OnHudStateRemoved = function(self, State)
  if DFHD_LUA == 1 then
    self:CheckHDRouletteCanTick()
  end
end

-- Original source @ControllerRouletteHudBase.lua, lines 633-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteHudBase][string:CheckHDRouletteCanTick]
ControllerRouletteHudBase.CheckHDRouletteCanTick = function(self)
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

return ControllerRouletteHudBase
