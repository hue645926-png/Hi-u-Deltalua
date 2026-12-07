-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow
-- Debug sources: @WarehouseArrangeWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseArrangeWindow = {}

-- Original source @WarehouseArrangeWindow.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:OnHide].<upvalue:log>
WarehouseArrangeWindow.OnHide = function(...)
  loginfo("[WarehouseArrangeWindow]", ...)
end

-- Original source @WarehouseArrangeWindow.lua, lines 40-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:Ctor]
WarehouseArrangeWindow.Ctor = function(self)
  self._bHintPanelShow = false
  self._mapClsID2Cell = {}
  self._curAutoScrollDirection = WarehouseArrangeWindow.EAutoScrollDirection.None
  self._curDragParams = {}
  self._recordDraggedFrame = -1
  self._wtRootWindow = self:Wnd("wtRootWindow", CommonPopWindows)

  local function fOnRootWindowClosed()
    self:_SaveConfig()
  end

  self._wtRootWindow:BindCloseCallBack(fOnRootWindowClosed)
  self._wtOrderList = self:Wnd("wtOrderList", UIWidgetBase)
  self._wtRootScrollBox = self:Wnd("wtRootScrollBox", UIWidgetBase)
  self._wtUpAutoScrollArea = self:Wnd("wtUpAutoScrollArea", CommonDragDropMask)
  self._wtDownAutoScrollArea = self:Wnd("wtDownAutoScrollArea", CommonDragDropMask)
  self._wtNewlineOnBtnBP = self:Wnd("wtNewlineOnBtnBP", UIWidgetBase)
  self._wtNewlineOnBtn = self._wtNewlineOnBtnBP:Wnd("wtMainBtn", UIButton)
  self._wtNewlineOnBtn:Event("OnClicked", self._OnNewlineOnBtnClicked, self)
  self._wtNewlineOffBtnBP = self:Wnd("wtNewlineOffBtnBP", UIWidgetBase)
  self._wtNewlineOffBtn = self._wtNewlineOffBtnBP:Wnd("wtMainBtn", UIButton)
  self._wtNewlineOffBtn:Event("OnClicked", self._OnNewlineOffBtnClicked, self)
  self._wtHintBtn = self:Wnd("wtHintBtn", UIButton)
  self._wtHintBtn:Event("OnClicked", self._OnHintBtnClicked, self)
  self._wtHintPanel = self:Wnd("wtHintPanel", UIWidgetBase)
  self:SetCppValue("bHandleClick", true)
end

-- Original source @WarehouseArrangeWindow.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:OnOpen]
WarehouseArrangeWindow.OnOpen = function(self)
  log("OnOpen")
end

-- Original source @WarehouseArrangeWindow.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:OnClose]
WarehouseArrangeWindow.OnClose = function(self)
  log("OnClose")
end

-- Original source @WarehouseArrangeWindow.lua, lines 82-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:OnShow]
WarehouseArrangeWindow.OnShow = function(self)
  log("OnShow")
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  self:_InitNewlineBtns()
  self:_InitOrderList()
end

-- Original source @WarehouseArrangeWindow.lua, lines 90-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:OnHide]
WarehouseArrangeWindow.OnHide__L90_95 = function(self)
  log("OnHide")
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
end

-- Original source @WarehouseArrangeWindow.lua, lines 96-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:OnInitExtraData]
WarehouseArrangeWindow.OnInitExtraData = function(self, refExtItemId)
  if refExtItemId then
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 102-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:Update]
WarehouseArrangeWindow.Update = function(self, delta)
  local targetOffset = 0
  if self._curAutoScrollDirection == WarehouseArrangeWindow.EAutoScrollDirection.Up then
    targetOffset = self._wtRootScrollBox:GetScrollOffset()
    targetOffset = targetOffset - WarehouseArrangeWindow.AUTO_SCROLL_SPEED
    self._wtRootScrollBox:SetScrollOffset(targetOffset)
    self:_OnCellDragged(table.unpack(self._curDragParams))
  elseif self._curAutoScrollDirection == WarehouseArrangeWindow.EAutoScrollDirection.Down then
    targetOffset = self._wtRootScrollBox:GetScrollOffset()
    targetOffset = targetOffset + WarehouseArrangeWindow.AUTO_SCROLL_SPEED
    self._wtRootScrollBox:SetScrollOffset(targetOffset)
    self:_OnCellDragged(table.unpack(self._curDragParams))
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 131-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnHintBtnClicked]
WarehouseArrangeWindow.OnHintBtnClicked = function(self)
  self._bHintPanelShow = true
  self._wtHintPanel:SelfHitTestInvisible()
end

-- Original source @WarehouseArrangeWindow.lua, lines 136-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnHandleMouseButtonUpEvent]
WarehouseArrangeWindow.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if self._bHintPanelShow then
    local absolutePoint = mouseEvent:GetScreenSpacePosition()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtHintPanel, absolutePoint)
    if not bInside then
      self._bHintPanelShow = false
      self._wtHintPanel:Collapsed()
    end
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 149-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_InitOrderList]
WarehouseArrangeWindow.InitOrderList = function(self)
  self._mapClsID2Cell = {}
  self._wtOrderList:ClearChildren()
  local sortOrderList = Server.InventoryServer:GetSortClsOrder()
  for _, clsType in ipairs(sortOrderList) do
    local newCell = Facade.UIManager:CreatexxxxxSubUI(UIName2ID.WarehouseArrangeWindowCell)
    newCell:Init(clsType)
    newCell:BindCheckCallback(self._OnCellChecked, self)
    newCell:BindSelectCallback(self._OnCellSelected, self)
    local cellDragArea = newCell:GetDragArea()
    cellDragArea:BindDragStartDelegate(self._OnCellDragStart, self)
    cellDragArea:BindDraggedDelegate(self._OnCellDragged, self)
    cellDragArea:BindDragStopDelegate(self._OnCellDragStop, self)
    self._mapClsID2Cell[clsType] = newCell
    self._wtOrderList:AddChild(newCell)
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 171-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnCellChecked]
WarehouseArrangeWindow.OnCellChecked = function(self, cell, bChecked)
  local sortClsID = cell:GetSortClassID()
  if bChecked then
    Server.InventoryServer:LocalAddExtensionFirstType(sortClsID)
  else
    Server.InventoryServer:LocalRemoveExtensionFirstType(sortClsID)
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnCellSelected]
WarehouseArrangeWindow.OnCellSelected = function(self, cell, bSelected)
end

-- Original source @WarehouseArrangeWindow.lua, lines 185-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_GetCurrentOrderedList]
WarehouseArrangeWindow.GetCurrentOrderedList = function(self)
  self._wtCurrentOrderList = {}
  for _, child in ipairs(self._wtOrderList:GetAllChildren()) do
    table.insert(self._wtCurrentOrderList, child)
    if not self._childHeight then
      self._childHeight = child:GetDesiredSize().Y
    end
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 196-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_GetTargetIndex]
WarehouseArrangeWindow.GetTargetIndex = function(self, inGestureEvent)
  local totalNum = #self._wtCurrentOrderList
  local absolutePoint = UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(inGestureEvent)
  local scrollBoxGeometry = self._wtOrderList:GetCachedGeometry()
  local localPos = scrollBoxGeometry:AbsoluteToLocal(absolutePoint)
  local height = localPos.Y
  local targetIndex = math.floor(height / self._childHeight) + 1
  targetIndex = math.min(targetIndex, totalNum)
  targetIndex = math.max(targetIndex, 1)
  log("Target index", targetIndex)
  local offset = height - (targetIndex - 1) * self._childHeight
  return targetIndex, offset
end

-- Original source @WarehouseArrangeWindow.lua, lines 217-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnCellDragStart]
WarehouseArrangeWindow.OnCellDragStart = function(self, areaCell, inGeometry, inGestureEvent)
  LuaTickController:Get():RegisterTick(self)
  self._curAutoScrollDirection = WarehouseArrangeWindow.EAutoScrollDirection.None
  self._curDragParams = table.pack(areaCell, inGeometry, inGestureEvent)
  local sortClassID = areaCell:GetSortClassID()
  log("_OnCellDragStart", sortClassID)
  local cell = self._mapClsID2Cell[sortClassID]
  cell:SetSelected(true)
  self:_GetCurrentOrderedList()
  local targetIndex, offset = self:_GetTargetIndex(inGestureEvent)
  self._lastIndex = targetIndex
  self._lastStartupOffset = offset
  self:_OnCellDragged(areaCell, inGeometry, inGestureEvent)
end

-- Original source @WarehouseArrangeWindow.lua, lines 237-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnCellDragged]
WarehouseArrangeWindow.OnCellDragged = function(self, areaCell, inGeometry, inGestureEvent)
  local oldFrame = self._recordDraggedFrame
  self._recordDraggedFrame = LuaTickController:Get():GetFrameIndex()
  if self._recordDraggedFrame == oldFrame then
    return
  end
  self._curDragParams = table.pack(areaCell, inGeometry, inGestureEvent)
  local sortClassID = areaCell:GetSortClassID()
  local targetIndex = self:_GetTargetIndex(inGestureEvent)
  local cell = self._mapClsID2Cell[sortClassID]
  if self._lastIndex ~= targetIndex then
    self._wtOrderList:SwitchWidgetsByIndex(self._lastIndex - 1, targetIndex - 1)
    table.remove(self._wtCurrentOrderList, self._lastIndex)
    table.insert(self._wtCurrentOrderList, targetIndex, cell)
    Server.InventoryServer:LocalSwapSortOrder(self._lastIndex, targetIndex)
    log("Shift child", self._lastIndex, targetIndex)
    self._lastIndex = targetIndex
  else
  end
  local offset = 0
  targetIndex, offset = self:_GetTargetIndex(inGestureEvent)
  local translation = FVector2D(0, offset - self._lastStartupOffset)
  cell:SetRenderTranslation(translation)
  local absolutePoint = UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(inGestureEvent)
  if UIUtil.CheckAbsolutePointInsideWidget(self._wtUpAutoScrollArea, absolutePoint) then
    self._curAutoScrollDirection = WarehouseArrangeWindow.EAutoScrollDirection.Up
  elseif UIUtil.CheckAbsolutePointInsideWidget(self._wtDownAutoScrollArea, absolutePoint) then
    self._curAutoScrollDirection = WarehouseArrangeWindow.EAutoScrollDirection.Down
  else
    self._curAutoScrollDirection = WarehouseArrangeWindow.EAutoScrollDirection.None
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 285-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnCellDragStop]
WarehouseArrangeWindow.OnCellDragStop = function(self, areaCell, inGeometry, inGestureEvent)
  LuaTickController:Get():RemoveTick(self)
  local sortClassID = areaCell:GetSortClassID()
  local cell = self._mapClsID2Cell[sortClassID]
  cell:SetSelected(false)
  local translation = FVector2D.ZeroVector
  cell:SetRenderTranslation(translation)
end

-- Original source @WarehouseArrangeWindow.lua, lines 296-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_InitNewlineBtns]
WarehouseArrangeWindow.InitNewlineBtns = function(self)
  local curSortStyle = Server.InventoryServer:GetSortStype()
  self:_SetNewlineBtnStyle(curSortStyle)
end

-- Original source @WarehouseArrangeWindow.lua, lines 301-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnNewlineOnBtnClicked]
WarehouseArrangeWindow.OnNewlineOnBtnClicked = function(self)
  Server.InventoryServer:LocalChangeSortStyle(eDepositSortStyle.class_first)
  self:_SetNewlineBtnStyle(eDepositSortStyle.class_first)
end

-- Original source @WarehouseArrangeWindow.lua, lines 306-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_OnNewlineOffBtnClicked]
WarehouseArrangeWindow.OnNewlineOffBtnClicked = function(self)
  Server.InventoryServer:LocalChangeSortStyle(eDepositSortStyle.space_first)
  self:_SetNewlineBtnStyle(eDepositSortStyle.space_first)
end

-- Original source @WarehouseArrangeWindow.lua, lines 311-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_SetNewlineBtnStyle]
WarehouseArrangeWindow.SetNewlineBtnStyle = function(self, style)
  local value = 1
  local inverse_value = 0
  if style == eDepositSortStyle.class_first then
    self._wtNewlineOnBtnBP:SetCppValue("BP_Type", value)
    self._wtNewlineOnBtnBP:BP_Set_Type()
    self._wtNewlineOffBtnBP:SetCppValue("BP_Type", inverse_value)
    self._wtNewlineOffBtnBP:BP_Set_Type()
  elseif style == eDepositSortStyle.space_first then
    self._wtNewlineOffBtnBP:SetCppValue("BP_Type", value)
    self._wtNewlineOffBtnBP:BP_Set_Type()
    self._wtNewlineOnBtnBP:SetCppValue("BP_Type", inverse_value)
    self._wtNewlineOnBtnBP:BP_Set_Type()
  end
end

-- Original source @WarehouseArrangeWindow.lua, lines 327-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindow][string:_SaveConfig]
WarehouseArrangeWindow.SaveConfig = function(self)
  log("_SaveConfig")
  Server.InventoryServer:DoChangeSortConfig()
end

return WarehouseArrangeWindow
