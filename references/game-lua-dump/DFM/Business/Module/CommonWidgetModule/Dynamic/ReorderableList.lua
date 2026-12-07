-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList
-- Debug sources: @ReorderableList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReorderableList = {}

-- Original source @ReorderableList.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_GetTargetIndex].<upvalue:log>
ReorderableList.GetTargetIndex = function(...)
  loginfo("[ReorderableList]", ...)
end

-- Original source @ReorderableList.lua, lines 54-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:Ctor]
ReorderableList.Ctor = function(self)
  self._bEnabled = true
  self._params = nil
  self._verticalBox = nil
  self._wtRootScrollBox = nil
  self._wtUpAutoScrollArea = nil
  self._wtDownAutoScrollArea = nil
  self._bShouldAutoScroll = false
  self._fOnDragStart = nil
  self._fOnDragStop = nil
  self._fOnSwapPosEachStep = nil
  self._fOnShiftPosFinally = nil
  self._fOnClicked = nil
  self._limitMin = 0
  self._limitMax = 0
  self._srcPos = 0
  self._targetPos = 0
  self._dragDelay = 0
  self._pointerIndex = -1
  self._childListCells = {}
  self._mapDragArea2Index = {}
  self._totalNum = 0
  self._curAutoScrollDirection = ReorderableList.EAutoScrollDirection.None
  self._curDragParams = {}
  self._curDraggingCell = nil
  self._recordDraggedFrame = -1
  if IsHD() then
    self._beginPosByGamepad = 0
    self._beginMoveByGamepad = false
    self._beginIndexByGamepad = 0
    self._endIndexByGamepad = 0
    self._bUseCustomOrderIndexRange = false
  end
end

-- Original source @ReorderableList.lua, lines 96-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:Destroy]
ReorderableList.Destroy = function(self)
  self:Reset()
  self._bEnabled = false
  self._params = nil
  self._verticalBox = nil
  self._wtRootScrollBox = nil
  self._wtUpAutoScrollArea = nil
  self._wtDownAutoScrollArea = nil
  self._childListCells = {}
  self._mapDragArea2Index = {}
  self._curDragParams = {}
  self._curDraggingCell = nil
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @ReorderableList.lua, lines 115-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:Reset]
ReorderableList.Reset = function(self)
  if self._curDraggingCell then
    self:_OnCellDragStop(self._curDraggingCell)
  end
end

-- Original source @ReorderableList.lua, lines 121-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:Update]
ReorderableList.Update = function(self, delta)
  local targetOffset = 0
  if self._curAutoScrollDirection == ReorderableList.EAutoScrollDirection.Up then
    targetOffset = self._wtRootScrollBox:GetScrollOffset()
    targetOffset = targetOffset - ReorderableList.AUTO_SCROLL_SPEED
    self._wtRootScrollBox:SetScrollOffset(targetOffset)
    self:_OnCellDragged(table.unpack(self._curDragParams))
  elseif self._curAutoScrollDirection == ReorderableList.EAutoScrollDirection.Down then
    targetOffset = self._wtRootScrollBox:GetScrollOffset()
    targetOffset = targetOffset + ReorderableList.AUTO_SCROLL_SPEED
    self._wtRootScrollBox:SetScrollOffset(targetOffset)
    self:_OnCellDragged(table.unpack(self._curDragParams))
  end
end

-- Original source @ReorderableList.lua, lines 142-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:InitComponent]
ReorderableList.InitComponent = function(self, params)
  self._params = params
  self._verticalBox = params.verticalBox
  self._dragDelay = params.dragDelay or ReorderableList.DEFAULT_DRAG_DELAY
  self._wtRootScrollBox = params.rootScrollBox
  self._wtUpAutoScrollArea = params.upAutoScrollArea
  self._wtDownAutoScrollArea = params.downAutoScrollArea
  if self._wtRootScrollBox and (self._wtUpAutoScrollArea or self._wtDownAutoScrollArea) then
    self._bShouldAutoScroll = true
  end
  self._fOnDragStart = params.fOnDragStart
  self._fOnDragStop = params.fOnDragStop
  self._fOnSwapPosEachStep = params.fOnSwapPosEachStep
  self._fOnShiftPosFinally = params.fOnShiftPosFinally
  self._fOnClicked = params.fOnClicked
  self:_InternalInit()
end

-- Original source @ReorderableList.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:Enable]
ReorderableList.Enable = function(self, bEnabled)
  self._bEnabled = bEnabled
end

-- Original source @ReorderableList.lua, lines 167-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:SetLimit]
ReorderableList.SetLimit = function(self, min, max)
  self._limitMin = min
  self._limitMax = max
end

-- Original source @ReorderableList.lua, lines 174-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:InitGamepadParams]
ReorderableList.InitGamepadParams = function(self, params)
  if not IsHD() then
    return
  end
  self._OwnerWidget = params.ownerWidget
  self._fOnGamepadMoveBegin = params.fOnGamepadMoveBegin
  self._fOnGamepadMoveFinish = params.fOnGamepadMoveFinish
  self._fOnGamepadMoveCancel = params.fOnGamepadMoveCancel
  if self._verticalBox then
    local allChildren = self._verticalBox:GetAllChildren()
    for index, child in ipairs(allChildren) do
      if child.BindGamepadMoveBeginDelegate then
        child:BindGamepadMoveBeginDelegate(self._OnCellGamepadMoveBegin, self)
      end
      if child.BindGamepadMoveFinishDelegate then
        child:BindGamepadMoveFinishDelegate(self._OnCellGamepadMoveFinish, self)
      end
      if child.BindGamepadMoveCancelDelegate then
        child:BindGamepadMoveCancelDelegate(self._OnCellGamepadMoveCancel, self)
      end
      if child.BindGamepadMoveDelegate then
        child:BindGamepadMoveDelegate(self._OnCellGamepadMove, self)
      end
    end
  end
end

-- Original source @ReorderableList.lua, lines 214-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_InternalInit]
ReorderableList.InternalInit = function(self)
  local allChildren = self._verticalBox:GetAllChildren()
  self._childListCells = {}
  for index, child in ipairs(allChildren) do
    assert(child:Super() == LuaUIBaseView)
    self._childListCells[index + 1] = child
    local cellDragArea = ULuautils.GetWidgetByName(child.__cppinst, "wtDragArea")
    assert(cellDragArea, "Child should has only one widget named wtDragArea")
    if type(cellDragArea) == "userdata" then
      cellDragArea = ReorderableListDragArea:NewOn(cellDragArea)
    end
    self._mapDragArea2Index[cellDragArea] = index + 1
    cellDragArea:BindDragStartDelegate(self._OnCellDragStart, self)
    cellDragArea:BindDraggedDelegate(self._OnCellDragged, self)
    cellDragArea:BindDragStopDelegate(self._OnCellDragStop, self)
    if self._fOnClicked then
      cellDragArea:BindOnClickedDelegate(self._OnCellClicked, self)
    end
    if self._dragDelay > 0 then
      cellDragArea:SetDragDelay(self._dragDelay)
    end
  end
  self._totalNum = #self._childListCells
end

-- Original source @ReorderableList.lua, lines 247-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_GetCurrentOrderedList]
ReorderableList.GetCurrentOrderedList = function(self)
  self._wtCurrentOrderList = {}
  for _, child in ipairs(self._verticalBox:GetAllChildren()) do
    table.insert(self._wtCurrentOrderList, child)
    if not self._childHeight then
      self._childHeight = child:GetDesiredSize().Y
      if self._verticalBox.AllowScrollBoxSlot then
        self._childHeight = self._childHeight + self._verticalBox.ContentPadding.Bottom + self._verticalBox.ContentPadding.Top
      end
    end
  end
end

-- Original source @ReorderableList.lua, lines 261-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_GetTargetIndex]
ReorderableList.GetTargetIndex__L261_281 = function(self, inGestureEvent)
  local totalNum = #self._wtCurrentOrderList
  local absolutePoint = UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(inGestureEvent)
  local scrollBoxGeometry = self._verticalBox:GetCachedGeometry()
  local localPos = scrollBoxGeometry:AbsoluteToLocal(absolutePoint)
  local height = localPos.Y
  local targetIndex = math.floor(height / self._childHeight) + 1
  if targetIndex <= 0 or totalNum < targetIndex then
    return false, targetIndex, 0
  end
  targetIndex = math.min(targetIndex, totalNum)
  targetIndex = math.max(targetIndex, 1)
  log("Target index", targetIndex)
  local offset = height - (targetIndex - 1) * self._childHeight
  return true, targetIndex, offset
end

-- Original source @ReorderableList.lua, lines 283-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_GetWidgetFromDragCell]
ReorderableList.GetWidgetFromDragCell = function(self, areaCell)
  local index = self._mapDragArea2Index[areaCell]
  return self._childListCells[index]
end

-- Original source @ReorderableList.lua, lines 295-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellDragStart]
ReorderableList.OnCellDragStart = function(self, areaCell, inGeometry, inGestureEvent)
  if not self._bEnabled then
    return
  end
  if self._pointerIndex >= 0 then
    return
  end
  self._pointerIndex = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  if self._bShouldAutoScroll then
    LuaTickController:Get():RegisterTick(self)
    self._curAutoScrollDirection = ReorderableList.EAutoScrollDirection.None
  end
  self._curDraggingCell = areaCell
  self._curDragParams = table.pack(areaCell, inGeometry, inGestureEvent)
  local cell = self:_GetWidgetFromDragCell(areaCell)
  if self._fOnDragStart then
    self._fOnDragStart(cell)
  end
  self:_GetCurrentOrderedList()
  local bValid, targetIndex, offset = self:_GetTargetIndex(inGestureEvent)
  self._lastIndex = targetIndex
  self._lastStartupOffset = offset
  self._srcPos = targetIndex
  self._targetPos = targetIndex
  self:_OnCellDragged(areaCell, inGeometry, inGestureEvent)
end

-- Original source @ReorderableList.lua, lines 330-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellDragged]
ReorderableList.OnCellDragged = function(self, areaCell, inGeometry, inGestureEvent)
  local pointerIndex = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  if self._pointerIndex ~= pointerIndex then
    return
  end
  if self._bShouldAutoScroll then
    local oldFrame = self._recordDraggedFrame
    self._recordDraggedFrame = LuaTickController:Get():GetFrameIndex()
    if self._recordDraggedFrame == oldFrame then
      return
    end
  end
  self._curDragParams = table.pack(areaCell, inGeometry, inGestureEvent)
  local cell = self:_GetWidgetFromDragCell(areaCell)
  local bValid, targetIndex = self:_GetTargetIndex(inGestureEvent)
  if not bValid then
    return
  end
  if self._limitMin > 0 and targetIndex < self._limitMin then
    return
  end
  if 0 < self._limitMax and targetIndex > self._limitMax then
    return
  end
  log("TargetIndex", targetIndex)
  if self._lastIndex ~= targetIndex then
    self._targetPos = targetIndex
    self._verticalBox:SwitchWidgetsByIndex(self._lastIndex - 1, targetIndex - 1)
    table.remove(self._wtCurrentOrderList, self._lastIndex)
    table.insert(self._wtCurrentOrderList, targetIndex, cell)
    if self._fOnSwapPosEachStep then
      self._fOnSwapPosEachStep(self._lastIndex, targetIndex)
    end
    log("Shift child", self._lastIndex, targetIndex)
    self._lastIndex = targetIndex
  else
  end
  local offset = 0
  bValid, targetIndex, offset = self:_GetTargetIndex(inGestureEvent)
  local translation = FVector2D(0, offset - self._lastStartupOffset)
  cell:SetRenderTranslation(translation)
  if self._bShouldAutoScroll then
    local absolutePoint = UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(inGestureEvent)
    if self._wtUpAutoScrollArea and UIUtil.CheckAbsolutePointInsideWidget(self._wtUpAutoScrollArea, absolutePoint) then
      self._curAutoScrollDirection = ReorderableList.EAutoScrollDirection.Up
    elseif self._wtDownAutoScrollArea and UIUtil.CheckAbsolutePointInsideWidget(self._wtDownAutoScrollArea, absolutePoint) then
      self._curAutoScrollDirection = ReorderableList.EAutoScrollDirection.Down
    else
      self._curAutoScrollDirection = ReorderableList.EAutoScrollDirection.None
    end
  end
end

-- Original source @ReorderableList.lua, lines 405-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellDragStop]
ReorderableList.OnCellDragStop = function(self, areaCell, inGeometry, inGestureEvent)
  local pointerIndex = UKismetInputLibrary.PointerEvent_GetPointerIndex(inGestureEvent)
  if self._pointerIndex ~= pointerIndex then
    return
  end
  self._pointerIndex = -1
  if self._curDraggingCell == nil then
    return
  end
  self._curDraggingCell = nil
  if self._bShouldAutoScroll then
    LuaTickController:Get():RemoveTick(self)
  end
  local cell = self:_GetWidgetFromDragCell(areaCell)
  if self._fOnDragStop then
    self._fOnDragStop(cell)
  end
  if self._fOnShiftPosFinally then
    self._fOnShiftPosFinally(self._srcPos, self._targetPos)
  end
  local translation = FVector2D.ZeroVector
  cell:SetRenderTranslation(translation)
  self._srcPos = 0
  self._targetPos = 0
end

-- Original source @ReorderableList.lua, lines 436-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellClicked]
ReorderableList.OnCellClicked = function(self, areaCell, inGeometry, inGestureEvent)
  local cell = self:_GetWidgetFromDragCell(areaCell)
  if self._fOnClicked then
    self._fOnClicked(cell)
  end
end

-- Original source @ReorderableList.lua, lines 444-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellGamepadMoveBegin]
ReorderableList.OnCellGamepadMoveBegin = function(self, cellGeo)
  if not IsHD() then
    return
  end
  self._beginMoveByGamepad = true
  self:_GetCurrentOrderedList()
  self._beginPosByGamepad = self:_GetTargetIndex_Gamepad(cellGeo)
  self:_GetGamepadBeginOrderedList()
  if self._fOnGamepadMoveBegin and self._OwnerWidget then
    self:_fOnGamepadMoveBegin(self._OwnerWidget, cellIndex)
  end
end

-- Original source @ReorderableList.lua, lines 461-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellGamepadMoveFinish]
ReorderableList.OnCellGamepadMoveFinish = function(self, cellGeo)
  if not IsHD() then
    return
  end
  if self._fOnGamepadMoveFinish and self._OwnerWidget and self._beginPosByGamepad ~= 0 then
    local curIndex = self:_GetTargetIndex_Gamepad(cellGeo)
    self:_fOnGamepadMoveFinish(self._OwnerWidget, self._beginPosByGamepad, curIndex)
  end
  self._beginMoveByGamepad = false
  self._beginPosByGamepad = 0
end

-- Original source @ReorderableList.lua, lines 478-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellGamepadMoveCancel]
ReorderableList.OnCellGamepadMoveCancel = function(self, cellGeo, cell)
  if not IsHD() then
    return
  end
  if self._fOnGamepadMoveCancel and self._OwnerWidget then
    self:_fOnGamepadMoveCancel(self._OwnerWidget, cellIndex)
  end
  if self._beginMoveByGamepad == true then
    self:_OnGamepadResetOrderList()
  end
  self._beginMoveByGamepad = false
  self._beginPosByGamepad = 0
end

-- Original source @ReorderableList.lua, lines 495-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnGamepadResetOrderList]
ReorderableList.OnGamepadResetOrderList = function(self)
  if not IsHD() then
    return
  end
  if #self._wtGamepadBeginMoveOrderList ~= 0 and #self._wtCurrentOrderList ~= 0 then
    for BeginIndex, BeginCell in ipairs(self._wtGamepadBeginMoveOrderList) do
      local targetIndex = self:_GetCurrentIndexByCell(BeginCell)
      if targetIndex ~= 0 and targetIndex ~= BeginIndex then
        local swappedCell = self._wtCurrentOrderList[BeginIndex]
        self._verticalBox:SwitchWidgetsByIndex(BeginIndex - 1, targetIndex - 1)
        table.remove(self._wtCurrentOrderList, targetIndex)
        table.insert(self._wtCurrentOrderList, BeginIndex, BeginCell)
        local swapedIndex = self:_GetCurrentIndexByCell(swappedCell)
        table.remove(self._wtCurrentOrderList, swapedIndex)
        table.insert(self._wtCurrentOrderList, targetIndex, swappedCell)
      end
    end
    self._wtGamepadBeginMoveOrderList = {}
  end
end

-- Original source @ReorderableList.lua, lines 529-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_GetCurrentIndexByCell]
ReorderableList.GetCurrentIndexByCell = function(self, TargetCell)
  if not IsHD() then
    return
  end
  for CurIndex, CurCell in ipairs(self._wtCurrentOrderList) do
    if TargetCell == CurCell then
      return CurIndex
    end
  end
  return 0
end

-- Original source @ReorderableList.lua, lines 543-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_OnCellGamepadMove]
ReorderableList.OnCellGamepadMove = function(self, cellGeo, cell, curStep)
  if not IsHD() then
    return
  end
  local curIndex, offset = self:_GetTargetIndex_Gamepad(cellGeo)
  local targetIndex = curIndex + curStep
  if targetIndex < 1 or targetIndex > #self._wtCurrentOrderList then
    return
  end
  if self._limitMin > 0 and targetIndex < self._limitMin then
    return
  end
  if 0 < self._limitMax and targetIndex > self._limitMax then
    return
  end
  self._verticalBox:SwitchWidgetsByIndex(curIndex - 1, targetIndex - 1)
  table.remove(self._wtCurrentOrderList, curIndex)
  table.insert(self._wtCurrentOrderList, targetIndex, cell)
end

-- Original source @ReorderableList.lua, lines 571-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_GetTargetIndex_Gamepad]
ReorderableList.GetTargetIndex_Gamepad = function(self, cellGeo)
  if not IsHD() then
    return
  end
  local totalNum = #self._wtCurrentOrderList
  local centerPos = cellGeo:GetAbsolutePosition()
  local widgetSize = cellGeo:GetAbsoluteSize()
  centerPos.X = centerPos.X + widgetSize.X * 0.5
  centerPos.Y = centerPos.Y + widgetSize.Y * 0.5
  local scrollBoxGeometry = self._verticalBox:GetCachedGeometry()
  local localPos = scrollBoxGeometry:AbsoluteToLocal(centerPos)
  local height = localPos.Y
  local targetIndex = math.floor(height / self._childHeight) + 1
  targetIndex = math.min(targetIndex, totalNum)
  targetIndex = math.max(targetIndex, 1)
  local offset = height - (targetIndex - 1) * self._childHeight
  return targetIndex, offset
end

-- Original source @ReorderableList.lua, lines 595-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:_GetGamepadBeginOrderedList]
ReorderableList.GetGamepadBeginOrderedList = function(self)
  if not IsHD() then
    return
  end
  self._wtGamepadBeginMoveOrderList = {}
  for _, child in ipairs(self._verticalBox:GetAllChildren()) do
    table.insert(self._wtGamepadBeginMoveOrderList, child)
  end
end

-- Original source @ReorderableList.lua, lines 607-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.ReorderableList][string:ResetAll]
ReorderableList.ResetAll = function(self)
  if IsHD() then
    if self._beginMoveByGamepad then
      self:_OnGamepadResetOrderList()
    end
    if self._curDraggingCell == nil then
      return
    end
    local areaCell = self._curDraggingCell
    self._curDraggingCell = nil
    if self._bShouldAutoScroll then
      LuaTickController:Get():RemoveTick(self)
    end
    local cell = self:_GetWidgetFromDragCell(areaCell)
    if self._fOnDragStop then
      self._fOnDragStop(cell)
    end
    if self._fOnShiftPosFinally then
      self._fOnShiftPosFinally(self._srcPos, self._targetPos)
    end
    local translation = FVector2D.ZeroVector
    cell:SetRenderTranslation(translation)
    self._srcPos = 0
    self._targetPos = 0
  end
end

return ReorderableList
