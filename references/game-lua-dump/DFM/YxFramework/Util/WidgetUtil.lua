-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine
-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Util.WidgetUtil
-- Debug sources: @WidgetUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WidgetUtil = {}

-- Original source @WidgetUtil.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetFVector2FromTable]
WidgetUtil.GetFVector2FromTable = function(t)
  return FVector2D(t[1], t[2])
end

-- Original source @WidgetUtil.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetRenderScale]
WidgetUtil.SetRenderScale = function(widget, t)
  local scale = WidgetUtil.GetFVector2FromTable(t)
  widget:SetRenderScale(scale)
end

-- Original source @WidgetUtil.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetRenderTranslation]
WidgetUtil.SetRenderTranslation = function(widget, t)
  local translation = WidgetUtil.GetFVector2FromTable(t)
  widget:SetRenderTranslation(translation)
end

-- Original source @WidgetUtil.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:ScaleWidget]
WidgetUtil.ScaleWidget = function(widget, curve, delta)
  local curveValue = curve:GetFloatValue(delta)
  local scale = FVector2D(curveValue, curveValue)
  widget:SetRenderScale(scale)
end

-- Original source @WidgetUtil.lua, lines 62-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:DragWidget]
WidgetUtil.DragWidget = function(widget, offset, limit)
  if limit then
    local parentSize = WidgetUtil.GetParentCanvasPanelSize(widget)
    local scale = widget.RenderTransform.Scale
    local anchorX = widget.RenderTransformPivot.X
    local dragedX = widget.RenderTransform.Translation.X
    if offset.X < 0 then
      local dragRangeX = (scale.X - 1) * parentSize.X
      dragRangeX = dragRangeX * (1 - anchorX) + dragedX
      if dragRangeX + offset.X <= 0 then
        ScreenUtil.Print("DragWidget Left Out Area")
        offset.X = -dragRangeX
      end
    end
    if offset.X > 0 then
      local dragRangeX = (scale.X - 1) * parentSize.X
      dragRangeX = dragRangeX * anchorX - dragedX
      if dragRangeX - offset.X <= 0 then
        ScreenUtil.Print("DragWidget Right Out Area")
        offset.X = dragRangeX
      end
    end
    local anchorY = widget.RenderTransformPivot.Y
    local dragedY = widget.RenderTransform.Translation.Y
    if 0 > offset.Y then
      local dragRangeY = (scale.Y - 1) * parentSize.Y
      dragRangeY = dragRangeY * (1 - anchorY) + dragedY
      if 0 >= dragRangeY + offset.Y then
        ScreenUtil.Print("DragWidget Up Out Area")
        offset.Y = -dragRangeY
      end
    end
    if 0 < offset.Y then
      local dragRangeY = (scale.Y - 1) * parentSize.Y
      dragRangeY = dragRangeY * anchorY - dragedY
      if 0 >= dragRangeY - offset.Y then
        ScreenUtil.Print("DragWidget Down Out Area")
        offset.Y = dragRangeY
      end
    end
  end
  local translation = widget.RenderTransform.Translation + offset
  widget:SetRenderTranslation(translation)
  ScreenUtil.PrintVector2("Drag Widget:", offset, true)
  return offset
end

-- Original source @WidgetUtil.lua, lines 129-190.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:CheckBoundaryOnZoomOut]
WidgetUtil.CheckBoundaryOnZoomOut = function(widget)
  local parentSize = WidgetUtil.GetParentCanvasPanelSize(widget)
  local scale = widget.RenderTransform.Scale
  local anchorX = widget.RenderTransformPivot.X
  local dragedX = widget.RenderTransform.Translation.X
  local isBoundaryOnZoomOut = false
  do
    local dragRangeX = (scale.X - 1) * parentSize.X
    dragRangeX = dragRangeX * (1 - anchorX) + dragedX
    if dragRangeX <= 0 then
      ScreenUtil.Print("DragWidget Left Out Area")
      isBoundaryOnZoomOut = true
    end
  end
  do
    local dragRangeX = (scale.X - 1) * parentSize.X
    dragRangeX = dragRangeX * anchorX - dragedX
    if dragRangeX <= 0 then
      ScreenUtil.Print("DragWidget Right Out Area")
      isBoundaryOnZoomOut = true
    end
  end
  local anchorY = widget.RenderTransformPivot.Y
  local dragedY = widget.RenderTransform.Translation.Y
  do
    local dragRangeY = (scale.Y - 1) * parentSize.Y
    dragRangeY = dragRangeY * (1 - anchorY) + dragedY
    if dragRangeY <= 0 then
      ScreenUtil.Print("DragWidget Up Out Area")
      isBoundaryOnZoomOut = true
    end
  end
  do
    local dragRangeY = (scale.Y - 1) * parentSize.Y
    dragRangeY = dragRangeY * anchorY - dragedY
    if dragRangeY <= 0 then
      ScreenUtil.Print("DragWidget Down Out Area")
      isBoundaryOnZoomOut = true
    end
  end
  return isBoundaryOnZoomOut
end

-- Original source @WidgetUtil.lua, lines 192-196.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetParentCanvasPanelSize]
WidgetUtil.GetParentCanvasPanelSize = function(widget)
  local parent = widget:GetParent()
  local size = parent.Slot:GetSize()
  return size
end

-- Original source @WidgetUtil.lua, lines 205-229.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetRenderScaleDeltaPixel]
WidgetUtil.SetRenderScaleDeltaPixel = function(widget, delta, min, max, clamp)
  min = min or 0
  max = max or 999
  clamp = clamp or false
  local oldScale = widget.RenderTransform.Scale.X
  if min < oldScale or max > oldScale then
    local parentSize = WidgetUtil.GetParentCanvasPanelSize(widget)
    local width = parentSize.X
    local scale = delta / width
    local newScale = oldScale + scale
    if clamp then
      newScale = math.clamp(newScale, min, max)
    end
    widget:SetRenderScale(FVector2D(newScale, newScale))
    ScreenUtil.PrintVector2("NewScale:", FVector2D(newScale, newScale), true)
    return newScale
  end
  return 1.0
end

-- Original source @WidgetUtil.lua, lines 235-257.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:ChangePivotToTrans]
WidgetUtil.ChangePivotToTrans = function(widget, pivot)
  local oldPivot = widget.RenderTransformPivot
  local oldTranslation = widget.RenderTransform.Translation
  local oldScale = widget.RenderTransform.Scale
  ScreenUtil.Print("ChangePivotToTrans,OldPivot:" .. tostring(oldPivot) .. " New:" .. tostring(pivot))
  ScreenUtil.Print("OldScale:" .. tostring(oldScale))
  ScreenUtil.Print("OldTrans:" .. tostring(oldTranslation))
  local parentSize = WidgetUtil.GetParentCanvasPanelSize(widget)
  local pivotOffset = pivot - oldPivot
  local oldScaleOffset = oldScale - FVector2D(1.0, 1.0)
  local newScaleOffset = WidgetUtil.ScaleVector2(oldScaleOffset, pivotOffset)
  local translation = WidgetUtil.ScaleVector2(newScaleOffset, parentSize)
  local newTranslation = translation + oldTranslation
  ScreenUtil.Print("NewTrans:" .. tostring(newTranslation))
  widget:SetRenderTranslation(newTranslation)
  widget:SetRenderTransformPivot(pivot)
  return newTranslation
end

-- Original source @WidgetUtil.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:ScaleVector2]
WidgetUtil.ScaleVector2 = function(v1, v2)
  return FVector2D(v1.X * v2.X, v1.Y * v2.Y)
end

-- Original source @WidgetUtil.lua, lines 267-282.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:AbsolutePosToLocalPosToCenter]
WidgetUtil.AbsolutePosToLocalPosToCenter = function(rootPanel, pos)
  local geometry = rootPanel:GetCachedGeometry()
  local localPos = USlateBlueprintLibrary.AbsoluteToLocal(geometry, pos)
  local rootPanelSize = rootPanel.Slot:GetSize()
  local center = rootPanelSize / 2.0
  local localPosToCenter = localPos - center
  return localPosToCenter
end

-- Original source @WidgetUtil.lua, lines 284-292.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:AbsolutePosToLocalPos]
WidgetUtil.AbsolutePosToLocalPos = function(widget, pos)
  local geometry = widget:GetCachedGeometry()
  local localPos = USlateBlueprintLibrary.AbsoluteToLocal(geometry, pos)
  return localPos
end

-- Original source @WidgetUtil.lua, lines 298-327.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:CalculateAbsolutePosToWidgetPivot]
WidgetUtil.CalculateAbsolutePosToWidgetPivot = function(widget, pos)
  local widgetPos = widget.Slot:GetPosition()
  local widgetTranslation = widget.RenderTransform.Translation
  local widgetScale = widget.RenderTransform.Scale
  local widgetPivot = widget.RenderTransformPivot
  local widgetSize = widget.Slot:GetSize()
  local localPos = WidgetUtil.AbsolutePosToLocalPos(widget, pos)
  local localPosInCanvasPanel = WidgetUtil.AbsolutePosToLocalPos(widget:GetParent(), pos)
  local parentSize = WidgetUtil.GetParentCanvasPanelSize(widget)
  local pivot = localPos / parentSize
  return pivot
end

-- Original source @WidgetUtil.lua, lines 329-358.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:CalculateAbsolutePosToWidgetParentPivot]
WidgetUtil.CalculateAbsolutePosToWidgetParentPivot = function(widget, pos)
  local widgetPos = widget.Slot:GetPosition()
  local widgetTranslation = widget.RenderTransform.Translation
  local widgetScale = widget.RenderTransform.Scale
  local widgetPivot = widget.RenderTransformPivot
  local widgetSize = widget.Slot:GetSize()
  local localPos = WidgetUtil.AbsolutePosToLocalPos(widget, pos)
  local localPosInCanvasPanel = WidgetUtil.AbsolutePosToLocalPos(widget:GetParent(), pos)
  local parentSize = WidgetUtil.GetParentCanvasPanelSize(widget)
  local pivot = localPosInCanvasPanel / parentSize
  return pivot
end

-- Original source @WidgetUtil.lua, lines 363-368.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetWidgetAbsolutePosition]
WidgetUtil.GetWidgetAbsolutePosition = function(widget)
  local geometry = widget:GetCachedGeometry()
  local size = geometry:GetLocalSize()
  local absolutePos = USlateBlueprintLibrary.LocalToAbsolute(geometry, size / 2)
  return absolutePos
end

-- Original source @WidgetUtil.lua, lines 374-378.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:CalculateWidgetPosToOtherWidgetPivot]
WidgetUtil.CalculateWidgetPosToOtherWidgetPivot = function(from, to)
  local absolutePos = WidgetUtil.GetWidgetAbsolutePosition(from)
  local pivot = WidgetUtil.CalculateAbsolutePosToWidgetPivot(to, absolutePos)
  return pivot
end

-- Original source @WidgetUtil.lua, lines 382-385.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:PrintFingerGesturePos]
WidgetUtil.PrintFingerGesturePos = function(TouchIndex, Pos, Desc)
  local str = Desc .. " Index:" .. TouchIndex .. " Pos:" .. ScreenUtil.GetVector2Str(Pos)
  ScreenUtil.Print(str)
end

-- Original source @WidgetUtil.lua, lines 387-390.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:PrintFingerGestureValuePos]
WidgetUtil.PrintFingerGestureValuePos = function(Value, Pos, Desc)
  local str = Desc .. " Value:" .. Value .. " Pos:" .. ScreenUtil.GetVector2Str(Pos)
  ScreenUtil.Print(str)
end

-- Original source @WidgetUtil.lua, lines 399-424.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:FindClosestPointOnCanvasPanel]
WidgetUtil.FindClosestPointOnCanvasPanel = function(canvasPanel, pointA, originX, originY)
  local slot = canvasPanel.Slot
  local canvasPosition = slot:GetPosition()
  local canvasSize = slot:GetSize()
  local offsetX = canvasSize.X * (0.5 - originX)
  local offsetY = canvasSize.Y * (0.5 - originY)
  local transformedPointA = pointA - FVector2D(offsetX, offsetY)
  if math.abs(transformedPointA.X) <= canvasSize.X / 2 and math.abs(transformedPointA.Y) <= canvasSize.Y / 2 then
    return pointA
  end
  local closestPoint = FVector2D(0, 0)
  closestPoint.X = math.clamp(transformedPointA.X, -canvasSize.X / 2, canvasSize.X / 2)
  closestPoint.Y = math.clamp(transformedPointA.Y, -canvasSize.Y / 2, canvasSize.Y / 2)
  closestPoint = closestPoint + FVector2D(offsetX, offsetY)
  return closestPoint
end

-- Original source @WidgetUtil.lua, lines 426-433.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsDirectChildWidgetOf]
WidgetUtil.IsDirectChildWidgetOf = function(ChildWidget, PotentialParent)
  if ChildWidget == nil or PotentialParent == nil then
    return false
  end
  local result = UGPUINavigationUtils.IsDirectChildWidgetOf(ChildWidget, PotentialParent)
  return result
end

-- Original source @WidgetUtil.lua, lines 435-441.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsDescendantWidgetOf]
WidgetUtil.IsDescendantWidgetOf = function(ChildWidget, PotentialParent)
  if ChildWidget == nil or PotentialParent == nil then
    return false
  end
  local result = UGPUINavigationUtils.IsWidgetInParent(ChildWidget, PotentialParent)
  return result
end

-- Original source @WidgetUtil.lua, lines 444-454.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetWidgetCenterLocation]
WidgetUtil.GetWidgetCenterLocation = function(widget)
  local parent = widget:GetParent()
  local parentGeometry = parent:GetCachedGeometry()
  local widgetGeometry = widget:GetCachedGeometry()
  local widgetAbsolutePosition = widgetGeometry:GetAbsolutePosition()
  local widgetSize = widgetGeometry:GetLocalSize()
  local centerLocation = parentGeometry:AbsoluteToLocal(widgetAbsolutePosition + widgetSize / 2.0)
  return centerLocation
end

-- Original source @WidgetUtil.lua, lines 457-466.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetWidgetCenterLocationInOtherParent]
WidgetUtil.GetWidgetCenterLocationInOtherParent = function(widget, parent)
  local parentGeometry = parent:GetCachedGeometry()
  local widgetGeometry = widget:GetCachedGeometry()
  local widgetAbsolutePosition = widgetGeometry:GetAbsolutePosition()
  local widgetSize = widgetGeometry:GetLocalSize()
  local centerLocation = parentGeometry:AbsoluteToLocal(widgetAbsolutePosition + widgetSize / 2.0)
  return centerLocation
end

-- Original source @WidgetUtil.lua, lines 470-474.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetNavigationMgr]
WidgetUtil.GetNavigationMgr = function()
  if UGPUINavigationUtils.IsNavigationEnabled() then
    return UGPUINavigationManager.Get(GetGameInstance())
  end
end

-- Original source @WidgetUtil.lua, lines 482-487.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:RegisterNavigationGroup]
WidgetUtil.RegisterNavigationGroup = function(RootWidget, OwnerWidget, NavStrategyName)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr then
    return navMgr:RegisterNavigationGroup(RootWidget, OwnerWidget, NavStrategyName)
  end
end

-- Original source @WidgetUtil.lua, lines 490-510.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:RemoveNavigationGroup]
WidgetUtil.RemoveNavigationGroup = function(InWidget)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and InWidget then
    for i, v in pairs(navMgr.NavGroups) do
      if isvalid(v) then
        local groupOnwerWidget = v:GetOwnerWidget()
        if groupOnwerWidget == InWidget then
          RefUtil.RemoveRef(v)
        end
      end
    end
    if not hasdestroy(InWidget) and isvalid(InWidget.__cppinst) then
      navMgr:RemoveNavigationGroup(InWidget)
    else
      logerror("WidgetUtil.RemoveNavigationGroup: InWidget is not valid", InWidget, hasdestroy(InWidget), isvalid(InWidget), isvalid(InWidget.__cppinst))
    end
  end
end

-- Original source @WidgetUtil.lua, lines 513-518.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:RemoveOneNavigationGroup]
WidgetUtil.RemoveOneNavigationGroup = function(InGroup)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and InGroup then
    navMgr:RemoveOneNavigationGroup(InGroup)
  end
end

-- Original source @WidgetUtil.lua, lines 521-528.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TrySimulateMouseClick]
WidgetUtil.TrySimulateMouseClick = function()
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr then
    return navMgr:TrySimulateMouseClick()
  end
  return false
end

-- Original source @WidgetUtil.lua, lines 530-537.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TrySimulateMouseDrag]
WidgetUtil.TrySimulateMouseDrag = function(InWidget)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr then
    return navMgr:TrySimulateMouseDrag(InWidget)
  end
  return false
end

-- Original source @WidgetUtil.lua, lines 539-546.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:StopSimulateMouseDrag]
WidgetUtil.StopSimulateMouseDrag = function()
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr then
    return navMgr:StopSimulateMouseDrag()
  end
  return false
end

-- Original source @WidgetUtil.lua, lines 548-555.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsOnSimulatedMouseDraging]
WidgetUtil.IsOnSimulatedMouseDraging = function()
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr then
    return navMgr:IsOnSimulatedMouseDraging()
  end
  return false
end

-- Original source @WidgetUtil.lua, lines 557-567.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsStopSimulatedMouseDrag]
WidgetUtil.IsStopSimulatedMouseDrag = function()
  if WidgetUtil.IsGamepad() then
    local navMgr = WidgetUtil.GetNavigationMgr()
    if navMgr then
      return navMgr:IsStopSimulatedMouseDrag()
    end
  end
  return true
end

-- Original source @WidgetUtil.lua, lines 570-579.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsUsingFreeAnalogCursor]
WidgetUtil.IsUsingFreeAnalogCursor = function()
  if WidgetUtil.IsGamepad() then
    local navMgr = WidgetUtil.GetNavigationMgr()
    if navMgr then
      return navMgr:UsingFreeAnalogCursor()
    end
  end
  return true
end

-- Original source @WidgetUtil.lua, lines 581-590.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:BindSimulatedMouseDragEvent]
WidgetUtil.BindSimulatedMouseDragEvent = function(func, caller)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and func and caller and navMgr.OnSimulateLeftMouseDragChanged then
    return navMgr.OnSimulateLeftMouseDragChanged:Add(CreateCPlusCallBack(func, caller))
  end
  return nil
end

-- Original source @WidgetUtil.lua, lines 592-599.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:UnBindSimulatedMouseDragEvent]
WidgetUtil.UnBindSimulatedMouseDragEvent = function(handle)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and handle and navMgr.OnSimulateLeftMouseDragChanged then
    navMgr.OnSimulateLeftMouseDragChanged:Remove(handle)
  end
end

-- Original source @WidgetUtil.lua, lines 636-650.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:EnableDynamicNavConfig]
WidgetUtil.EnableDynamicNavConfig = function(...)
  local args = {
    ...
  }
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr then
    local UINavDynamicType = args[1]
    local OwnerWidget = args[2]
    local Priority = args[3]
    if Priority then
      return navMgr:ActivateDynamicConfig(UINavDynamicType, OwnerWidget, Priority)
    else
      return navMgr:ActivateDynamicConfig(UINavDynamicType, OwnerWidget, WidgetUtil.ENavConfigPriority.UI_Stack)
    end
  end
end

-- Original source @WidgetUtil.lua, lines 653-658.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:DisableDynamicNavConfig]
WidgetUtil.DisableDynamicNavConfig = function(InNavConfigHandler)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and InNavConfigHandler then
    navMgr:DeactivateDynamicConfig(InNavConfigHandler)
  end
end

-- Original source @WidgetUtil.lua, lines 661-666.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:DisableDynamicNavConfigsbyWidget]
WidgetUtil.DisableDynamicNavConfigsbyWidget = function(InOwnerWidget)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and InOwnerWidget then
    navMgr:DeactivateDynamicConfigsbyWidget(InOwnerWidget)
  end
end

-- Original source @WidgetUtil.lua, lines 669-674.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TryFocusDefaultWidgetByGroup]
WidgetUtil.TryFocusDefaultWidgetByGroup = function(NavGroup)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and NavGroup then
    navMgr:TryFocusDefaultWidgetByGroup(NavGroup)
  end
end

-- Original source @WidgetUtil.lua, lines 676-682.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TryFocusLastGroup]
WidgetUtil.TryFocusLastGroup = function(NavGroups)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and NavGroups then
    return navMgr:TryFocusLastGroup(NavGroups)
  end
  return false
end

-- Original source @WidgetUtil.lua, lines 684-690.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TryFocusLastGroupByOwner]
WidgetUtil.TryFocusLastGroupByOwner = function(Owner)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and Owner then
    return navMgr:TryFocusLastGroupByOwner(Owner)
  end
  return false
end

-- Original source @WidgetUtil.lua, lines 693-698.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:BuildGroupTree]
WidgetUtil.BuildGroupTree = function(MainRootWidget)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if navMgr and MainRootWidget then
    navMgr:BuildGroupTree(MainRootWidget)
  end
end

-- Original source @WidgetUtil.lua, lines 704-709.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:BindCustomTargetingNavRule]
WidgetUtil.BindCustomTargetingNavRule = function(NavGroup, func, caller)
  if NavGroup then
    local strategy = NavGroup:GetOwnerNavStrategy()
    strategy.NavRule_CustomTargeting:Bind(CreateCPlusCallBack(func, caller))
  end
end

-- Original source @WidgetUtil.lua, lines 715-720.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:BindCustomBoundaryNavRule]
WidgetUtil.BindCustomBoundaryNavRule = function(NavGroup, func, caller)
  if NavGroup then
    local strategy = NavGroup:GetOwnerNavStrategy()
    strategy.NavRule_CustomBoundary:Bind(CreateCPlusCallBack(func, caller))
  end
end

-- Original source @WidgetUtil.lua, lines 726-733.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:BindGroupTargetNavRule]
WidgetUtil.BindGroupTargetNavRule = function(NavGroup, func, caller)
  if NavGroup then
    local strategy = NavGroup:GetOwnerNavStrategy()
    if strategy then
      strategy.NavRule_TargetGroup:Bind(CreateCPlusCallBack(func, caller))
    end
  end
end

-- Original source @WidgetUtil.lua, lines 739-746.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:BindNavGroupJumpFocusRule]
WidgetUtil.BindNavGroupJumpFocusRule = function(NavGroup, func, caller)
  if NavGroup then
    local strategy = NavGroup:GetOwnerNavStrategy()
    if strategy then
      strategy.NavRule_EnterGroupFocusWidget:Bind(CreateCPlusCallBack(func, caller))
    end
  end
end

-- Original source @WidgetUtil.lua, lines 748-753.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:WrapNavBoundary]
WidgetUtil.WrapNavBoundary = function(NavGroup, inDirections)
  if NavGroup then
    local strategy = NavGroup:GetOwnerNavStrategy()
    strategy:WrapBoundary(inDirections)
  end
end

-- Original source @WidgetUtil.lua, lines 755-761.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:BindCustomFocusProxy]
WidgetUtil.BindCustomFocusProxy = function(NavGroup, maker, resolver, caller)
  if NavGroup then
    NavGroup.bUseCustomFocusProxy = true
    NavGroup.FocusProxyMaker:Bind(CreateCPlusCallBack(maker, caller))
    NavGroup.FocusProxyResolver:Bind(CreateCPlusCallBack(resolver, caller))
  end
end

-- Original source @WidgetUtil.lua, lines 763-768.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TryRecordFocusProxy]
WidgetUtil.TryRecordFocusProxy = function(NavGroup)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if NavGroup and navMgr then
    navMgr:TryRecordProxy(NavGroup:GetRootWidget())
  end
end

-- Original source @WidgetUtil.lua, lines 770-775.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TryRestoreFocusProxy]
WidgetUtil.TryRestoreFocusProxy = function(NavGroup)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if NavGroup and navMgr then
    navMgr:TryRestoreProxy(NavGroup:GetRootWidget())
  end
end

-- Original source @WidgetUtil.lua, lines 777-782.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:FocusWidgetByProxy]
WidgetUtil.FocusWidgetByProxy = function(NavGroup, proxyHandle, bUseSelectedEffect)
  local navMgr = WidgetUtil.GetNavigationMgr()
  if NavGroup and navMgr then
    navMgr:FocusWidgetByProxy(NavGroup, proxyHandle, bUseSelectedEffect)
  end
end

-- Original source @WidgetUtil.lua, lines 784-791.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:RemoveFocusHistoryFromWidget]
WidgetUtil.RemoveFocusHistoryFromWidget = function(inWidget)
  if inWidget then
    local navMgr = WidgetUtil.GetNavigationMgr()
    if navMgr then
      navMgr:RemoveFocusHistoryFromWidget(inWidget)
    end
  end
end

-- Original source @WidgetUtil.lua, lines 793-795.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetParentWidgetByClassName]
WidgetUtil.GetParentWidgetByClassName = function(from, className)
  return UGPUINavigationUtils.GetParentWidgetByClassName(from, className)
end

-- Original source @WidgetUtil.lua, lines 798-801.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsEquipZero]
WidgetUtil.IsEquipZero = function(InNum, InEpsilon)
  InEpsilon = InEpsilon or 1.0E-6
  return InEpsilon > math.abs(InNum)
end

-- Original source @WidgetUtil.lua, lines 804-806.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetCurrentInputType]
WidgetUtil.GetCurrentInputType = function()
  return UGPInputHelper.GetCurrentInputType(GetGameInstance())
end

-- Original source @WidgetUtil.lua, lines 808-810.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsGamepadEnable]
WidgetUtil.IsGamepadEnable = function()
  return UGPInputHelper.IsGamepadInputEnable(GetGameInstance())
end

-- Original source @WidgetUtil.lua, lines 812-814.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsGamepad]
WidgetUtil.IsGamepad = function()
  return WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad
end

-- Original source @WidgetUtil.lua, lines 816-818.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:GetCurrentGamepadInputType]
WidgetUtil.GetCurrentGamepadInputType = function()
  return UGPInputHelper.GetCurrentGamepadInputType(GetGameInstance())
end

-- Original source @WidgetUtil.lua, lines 820-822.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsXBoxGamepad]
WidgetUtil.IsXBoxGamepad = function()
  return WidgetUtil.GetCurrentGamepadInputType() == EGPGamepadInputType.XBox360
end

-- Original source @WidgetUtil.lua, lines 824-826.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:IsPSGamepad]
WidgetUtil.IsPSGamepad = function()
  return WidgetUtil.GetCurrentGamepadInputType() == EGPGamepadInputType.Sony
end

-- Original source @WidgetUtil.lua, lines 828-830.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:TryAutoFocus]
WidgetUtil.TryAutoFocus = function(_userIndex, _rootWidget)
  return UGPUINavigationUtils.TryAutoFocus(_userIndex, _rootWidget)
end

-- Original source @WidgetUtil.lua, lines 833-835.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetUserFocusToGameViewport]
WidgetUtil.SetUserFocusToGameViewport = function()
  UGPUINavigationUtils.SetUserFocusToGameViewport(GetGameInstance())
end

-- Original source @WidgetUtil.lua, lines 838-844.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetUserFocusToWidget]
WidgetUtil.SetUserFocusToWidget = function(InWidget, bUseSelectedEffect)
  if InWidget == nil then
    return false
  end
  return UGPUINavigationUtils.SetUserFocusToWidget(GetGameInstance(), InWidget, bUseSelectedEffect)
end

-- Original source @WidgetUtil.lua, lines 846-849.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:ShowFreeAnalogCursor]
WidgetUtil.ShowFreeAnalogCursor = function(WidgetTocenterize)
  local mgr = UGPUINavigationManager.Get(GetGameInstance())
  mgr:ShowFreeAnalogCursor(WidgetTocenterize)
end

-- Original source @WidgetUtil.lua, lines 851-856.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:HideFreeAnalogCursor]
WidgetUtil.HideFreeAnalogCursor = function(bRestoreFocus)
  local mgr = UGPUINavigationManager.Get(GetGameInstance())
  if isvalid(mgr) then
    mgr:HideFreeAnalogCursor(bRestoreFocus)
  end
end

-- Original source @WidgetUtil.lua, lines 858-863.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetFreeAnalogCursorIsBlocked]
WidgetUtil.SetFreeAnalogCursorIsBlocked = function(inWidget, bInBlock, bAllowAnalogNavigation, option)
  bAllowAnalogNavigation = setdefault(bAllowAnalogNavigation, false)
  option = setdefault(option, EGPAnalogCursorBlockOption.None)
  local mgr = UGPUINavigationManager.Get(GetGameInstance())
  mgr:SetFreeAnalogCursorIsBlocked(inWidget, bInBlock, bAllowAnalogNavigation, option)
end

-- Original source @WidgetUtil.lua, lines 865-870.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetFreeAnalogCursorIsBlockedByKey]
WidgetUtil.SetFreeAnalogCursorIsBlockedByKey = function(inKey, bInBlock, bAllowAnalogNavigation, option)
  bAllowAnalogNavigation = setdefault(bAllowAnalogNavigation, false)
  option = setdefault(option, EGPAnalogCursorBlockOption.None)
  local mgr = UGPUINavigationManager.Get(GetGameInstance())
  mgr:SetFreeAnalogCursorIsBlockedByKey(inKey, bInBlock, bAllowAnalogNavigation, option)
end

-- Original source @WidgetUtil.lua, lines 872-875.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:SetFreeAnalogCursorAutoFocusDisabled]
WidgetUtil.SetFreeAnalogCursorAutoFocusDisabled = function(inWidget, bInDisabled)
  local mgr = UGPUINavigationManager.Get(GetGameInstance())
  mgr:SetFreeAnalogCursorAutoFocusDisabled(inWidget, bInDisabled)
end

-- Original source @WidgetUtil.lua, lines 881-887.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:PauseNavigationManger]
WidgetUtil.PauseNavigationManger = function(framesToResume)
  framesToResume = setdefault(framesToResume, 1)
  local mgr = UGPUINavigationManager.Get(GetGameInstance())
  if isvalid(mgr) then
    mgr:Pause(framesToResume)
  end
end

-- Original source @WidgetUtil.lua, lines 891-896.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:ResumeNavigationManger]
WidgetUtil.ResumeNavigationManger = function()
  local mgr = UGPUINavigationManager.Get(GetGameInstance())
  if isvalid(mgr) then
    mgr:Resume()
  end
end

-- Original source @WidgetUtil.lua, lines 901-938.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:ScrollByAxis]
WidgetUtil.ScrollByAxis = function(scrollBox, axis, speed, deadZone)
  if not scrollBox then
    return
  end
  speed = speed or 360
  deadZone = deadZone or 0.2
  local absAxis = axis
  local sign = 1
  if axis < 0 then
    absAxis = -axis
    sign = -1
  end
  if deadZone < absAxis then
    local alpha = (absAxis - deadZone) / (1 - deadZone)
    axis = sign * math.lerp(0, 1, alpha)
  else
    return
  end
  local offset = scrollBox:GetScrollOffset()
  local maxOffset = scrollBox:GetScrollOffsetOfEnd()
  local deltaTime = LuaTickController:Get():GetDeltaTime()
  local delta = axis * speed * deltaTime
  offset = math.clamp(offset + delta, 0, maxOffset)
  scrollBox:SetScrollOffset(offset)
end

-- Original source @WidgetUtil.lua, lines 941-980.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Util.WidgetUtil][string:ScrollGridByAxis]
WidgetUtil.ScrollGridByAxis = function(scrollGridBox, axis, speed, deadZone)
  if not scrollGridBox then
    return
  end
  speed = speed or 360
  deadZone = deadZone or 0.2
  local absAxis = axis
  local sign = 1
  if axis < 0 then
    absAxis = -axis
    sign = -1
  end
  if deadZone < absAxis then
    local alpha = (absAxis - deadZone) / (1 - deadZone)
    axis = sign * math.lerp(0, 1, alpha)
  else
    return
  end
  local offset = scrollGridBox:GetScrollOffset()
  local contentSize = scrollGridBox:GetDesiredContentSize()
  local EOrientation = import("EOrientation")
  local maxOffset = scrollGridBox.Orientation == EOrientation.Orient_Vertical and contentSize.Y or contentSize.X
  local deltaTime = LuaTickController:Get():GetDeltaTime()
  local delta = axis * speed * deltaTime
  offset = math.clamp(offset + delta, 0, maxOffset)
  scrollGridBox:SetScrollOffset(offset, false, true, 15)
end

return WidgetUtil
