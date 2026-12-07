-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea
-- Debug sources: @WarehouseArrangeWindowCellDragArea.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseArrangeWindowCellDragArea = {}

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:Ctor]
WarehouseArrangeWindowCellDragArea.Ctor = function(self)
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 22-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:Imp_OnTouchStarted]
WarehouseArrangeWindowCellDragArea.Imp_OnTouchStarted = function(self, inGeometry, inGestureEvent)
  if self._dragStartDelegate then
    self._dragStartDelegate(self, inGeometry, inGestureEvent)
  end
  local reply = UWidgetBlueprintLibrary.Handled()
  return UWidgetBlueprintLibrary.CaptureMouse(reply, self)
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:Imp_OnTouchMoved]
WarehouseArrangeWindowCellDragArea.Imp_OnTouchMoved = function(self, inGeometry, inGestureEvent)
  if self._draggedDelegate then
    self._draggedDelegate(self, inGeometry, inGestureEvent)
  end
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:Imp_OnTouchEnded]
WarehouseArrangeWindowCellDragArea.Imp_OnTouchEnded = function(self, inGeometry, inGestureEvent)
  if self._dragStopDelegate then
    self._dragStopDelegate(self, inGeometry, inGestureEvent)
  end
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:Init]
WarehouseArrangeWindowCellDragArea.Init = function(self, sortClassID)
  self._sortClassID = sortClassID
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:GetSortClassID]
WarehouseArrangeWindowCellDragArea.GetSortClassID = function(self)
  return self._sortClassID
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:BindDragStartDelegate]
WarehouseArrangeWindowCellDragArea.BindDragStartDelegate = function(self, callback, caller)
  self._dragStartDelegate = CreateCallBack(callback, caller)
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:BindDraggedDelegate]
WarehouseArrangeWindowCellDragArea.BindDraggedDelegate = function(self, callback, caller)
  self._draggedDelegate = CreateCallBack(callback, caller)
end

-- Original source @WarehouseArrangeWindowCellDragArea.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCellDragArea][string:BindDragStopDelegate]
WarehouseArrangeWindowCellDragArea.BindDragStopDelegate = function(self, callback, caller)
  self._dragStopDelegate = CreateCallBack(callback, caller)
end

return WarehouseArrangeWindowCellDragArea
