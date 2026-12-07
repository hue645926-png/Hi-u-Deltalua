-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea
-- Debug sources: @ReorderableListDragArea.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReorderableListDragArea = {}

-- Original source @ReorderableListDragArea.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:_OnMouseButtonUp].<upvalue:log>
ReorderableListDragArea.OnMouseButtonUp = function(...)
  loginfo("[ReorderableListDragArea]", ...)
end

-- Original source @ReorderableListDragArea.lua, lines 20-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Ctor]
ReorderableListDragArea.Ctor = function(self)
  self._dragDelay = 0
  self._hasDragDelayTrigger = false
  self._touchStartPos = nil
  self:InjectLua()
end

-- Original source @ReorderableListDragArea.lua, lines 30-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Imp_OnTouchStarted]
ReorderableListDragArea.Imp_OnTouchStarted = function(self, inGeometry, inGestureEvent)
  if not UGPInputHelper.IsFakingTouch() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  return self:_OnMouseButtonDown(nGeometry, inGestureEvent)
end

-- Original source @ReorderableListDragArea.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Imp_OnTouchMoved]
ReorderableListDragArea.Imp_OnTouchMoved = function(self, inGeometry, inGestureEvent)
  if not UGPInputHelper.IsFakingTouch() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  return self:_OnMouseMove(inGeometry, inGestureEvent)
end

-- Original source @ReorderableListDragArea.lua, lines 44-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Imp_OnTouchEnded]
ReorderableListDragArea.Imp_OnTouchEnded = function(self, inGeometry, inGestureEvent)
  if not UGPInputHelper.IsFakingTouch() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  return self:_OnMouseButtonUp(inGeometry, inGestureEvent)
end

-- Original source @ReorderableListDragArea.lua, lines 53-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:_OnMouseButtonDown]
ReorderableListDragArea.OnMouseButtonDown = function(self, inGeometry, inGestureEvent)
  self._hasDragDelayTrigger = false
  self._touchStartPos = inGestureEvent:GetScreenSpacePosition()
  log("ReorderableListDragArea:_OnMouseButtonDown")
  if self._dragDelay > 0 then
    local function fOnDelayTriggerDrag()
      self._hasDragDelayTrigger = true
      
      self:_InternalOnDragStart(inGeometry, inGestureEvent)
      self:_ReleaseDelayHandle()
    end
    
    self._delayHandle = Timer.DelayCall(self._dragDelay, fOnDelayTriggerDrag)
  else
    self:_InternalOnDragStart(inGeometry, inGestureEvent)
  end
  local reply = UWidgetBlueprintLibrary.Handled()
  return UWidgetBlueprintLibrary.CaptureMouse(reply, self)
end

-- Original source @ReorderableListDragArea.lua, lines 75-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:_OnMouseMove]
ReorderableListDragArea.OnMouseMove = function(self, inGeometry, inGestureEvent)
  local bShouldDisableDrag = self._dragDelay > 0 and not self._hasDragDelayTrigger
  log("ReorderableListDragArea:_OnMouseMove")
  if bShouldDisableDrag then
    local pos = inGestureEvent:GetScreenSpacePosition()
    if not self._touchStartPos then
      self._touchStartPos = pos
    end
    if FVector2D.DistSquared(self._touchStartPos, pos) <= ReorderableListDragArea.DRAG_DELAY_TOLERANCE_DIST_SQUARED then
      bShouldDisableDrag = false
    end
  end
  if bShouldDisableDrag then
    self:_ReleaseDelayHandle()
    local reply = UWidgetBlueprintLibrary.Unhandled()
    return reply
  else
    if self._hasDragDelayTrigger and self._draggedDelegate then
      self._draggedDelegate(self, inGeometry, inGestureEvent)
    end
    local reply = UWidgetBlueprintLibrary.Handled()
    if self._hasDragDelayTrigger then
      reply = UWidgetBlueprintLibrary.CaptureMouse(reply, self)
    end
    return reply
  end
end

-- Original source @ReorderableListDragArea.lua, lines 111-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:_OnMouseButtonUp]
ReorderableListDragArea.OnMouseButtonUp__L111_138 = function(self, inGeometry, inGestureEvent)
  log("ReorderableListDragArea:_OnMouseButtonUp")
  if self._dragDelay > 0 and not self._hasDragDelayTrigger then
    self:_ReleaseDelayHandle()
    if self._onClickedDelegate then
      self._onClickedDelegate(self, inGeometry, inGestureEvent)
    end
  elseif self._hasDragDelayTrigger and self._dragStopDelegate then
    self._dragStopDelegate(self, inGeometry, inGestureEvent)
  end
  self._hasDragDelayTrigger = false
  self._touchStartPos = nil
  local reply = UWidgetBlueprintLibrary.Handled()
  reply = UWidgetBlueprintLibrary.ReleaseMouseCapture(reply)
  if DFHD_LUA == 1 then
    self:SetCursor(EMouseCursor.Hand)
  end
  return reply
end

-- Original source @ReorderableListDragArea.lua, lines 140-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Imp_OnMouseButtonDown]
ReorderableListDragArea.Imp_OnMouseButtonDown = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsFakingTouch() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    return self:_OnMouseButtonDown(inGeometry, inGestureEvent)
  end
end

-- Original source @ReorderableListDragArea.lua, lines 149-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Imp_OnMouseMove]
ReorderableListDragArea.Imp_OnMouseMove = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsFakingTouch() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    return self:_OnMouseMove(inGeometry, inGestureEvent)
  end
end

-- Original source @ReorderableListDragArea.lua, lines 158-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Imp_OnMouseButtonUp]
ReorderableListDragArea.Imp_OnMouseButtonUp = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsFakingTouch() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    return self:_OnMouseButtonUp(inGeometry, inGestureEvent)
  end
end

-- Original source @ReorderableListDragArea.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:SetDragDelay]
ReorderableListDragArea.SetDragDelay = function(self, delay)
  self._dragDelay = delay
end

-- Original source @ReorderableListDragArea.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:BindDragStartDelegate]
ReorderableListDragArea.BindDragStartDelegate = function(self, callback, caller)
  self._dragStartDelegate = CreateCallBack(callback, caller)
end

-- Original source @ReorderableListDragArea.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:BindDraggedDelegate]
ReorderableListDragArea.BindDraggedDelegate = function(self, callback, caller)
  self._draggedDelegate = CreateCallBack(callback, caller)
end

-- Original source @ReorderableListDragArea.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:BindDragStopDelegate]
ReorderableListDragArea.BindDragStopDelegate = function(self, callback, caller)
  self._dragStopDelegate = CreateCallBack(callback, caller)
end

-- Original source @ReorderableListDragArea.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:BindOnClickedDelegate]
ReorderableListDragArea.BindOnClickedDelegate = function(self, callback, caller)
  self._onClickedDelegate = CreateCallBack(callback, caller)
end

-- Original source @ReorderableListDragArea.lua, lines 197-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:_InternalOnDragStart]
ReorderableListDragArea.InternalOnDragStart = function(self, inGeometry, inGestureEvent)
  if self._dragStartDelegate then
    self._dragStartDelegate(self, inGeometry, inGestureEvent)
  end
  if DFHD_LUA == 1 then
    self:SetCursor(EMouseCursor.GrabHand)
  end
end

-- Original source @ReorderableListDragArea.lua, lines 207-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:_ReleaseDelayHandle]
ReorderableListDragArea.ReleaseDelayHandle = function(self)
  Timer.CancelDelay(self._delayHandle)
  self._delayHandle = nil
end

-- Original source @ReorderableListDragArea.lua, lines 212-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableListDragArea][string:Reset]
ReorderableListDragArea.Reset = function(self)
  if DFHD_LUA == 1 then
    self:SetCursor(EMouseCursor.Hand)
  end
end

return ReorderableListDragArea
