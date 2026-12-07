-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>
-- Debug sources: @SystemSettingPanelSortOrderCellHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingPanelSortOrderCellH_truncated = {}

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 18-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:Ctor]
SystemSettingPanelSortOrderCellH_truncated.Ctor = function(self)
  self._sortClassID = 0
  self._selectCallbackWrap = nil
  self._clickedCallbackWrap = nil
  self._bChecked = false
  self._bSelected = false
  self._wtIcon = self:Wnd("wtIcon", UIImage)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtDragArea = self:Wnd("wtDragArea", Module.CommonWidget:GetDragAreaClass())
  self:SetCppValue("bIsFocusable", true)
  self:SetCppValue("bHandleClick", true)
  self:Visible()
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:GetSortClassID]
SystemSettingPanelSortOrderCellH_truncated.GetSortClassID = function(self)
  return self._sortClassID
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 41-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:SetSelected]
SystemSettingPanelSortOrderCellH_truncated.SetSelected = function(self, bSelected)
  if self._bSelected ~= bSelected then
    self._bSelected = bSelected
    self:SetSelectState(bSelected)
    if self._selectCallbackWrap then
      self._selectCallbackWrap(self, bSelected)
    end
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:BindSelectCallback]
SystemSettingPanelSortOrderCellH_truncated.BindSelectCallback = function(self, callback, caller)
  self._selectCallbackWrap = CreateCallBack(callback, caller)
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:BindClickedCallback]
SystemSettingPanelSortOrderCellH_truncated.BindClickedCallback = function(self, callback, caller)
  self._clickedCallbackWrap = CreateCallBack(callback, caller)
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:GetDragArea]
SystemSettingPanelSortOrderCellH_truncated.GetDragArea = function(self)
  return self._wtDragArea
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 64-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:Init]
SystemSettingPanelSortOrderCellH_truncated.Init = function(self, sortClassID)
  self._sortClassID = sortClassID
  local sortClsTable = Facade.TableManager:GetTable("DepositSortClass")
  local row = sortClsTable[tostring(sortClassID)]
  if row then
    self._wtTitle:SetText(row.ClassName)
    self._wtIcon:AsyncSetImagePath(row.ClassIconPath)
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:OnImmediateClicked]
SystemSettingPanelSortOrderCellH_truncated.OnImmediateClicked = function(self)
  if self._clickedCallbackWrap then
    self._clickedCallbackWrap(self)
  end
  if WidgetUtil.IsGamepad() then
    self:_BeginOrderList()
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:OnHide]
SystemSettingPanelSortOrderCellH_truncated.OnHide = function(self)
  self:_CancelOrderList()
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 89-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:_InitOrderListShortCut]
SystemSettingPanelSortOrderCellH_truncated.InitOrderListShortCut = function(self)
  if not self.dynamicNavConfigHandler_NoNav then
    self.dynamicNavConfigHandler_NoNav = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoNav_NoA, self)
  end
  if not self._shortCut_OrderListUp then
    self._shortCut_OrderListUp = self:AddInputActionBinding("Setting_OrderListUp", EInputEvent.IE_Pressed, self._MoveOrderListUp, self, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._shortCut_OrderListDown then
    self._shortCut_OrderListDown = self:AddInputActionBinding("Setting_OrderListDown", EInputEvent.IE_Pressed, self._MoveOrderListDown, self, EDisplayInputActionPriority.UI_Stack)
  end
  local summaryList = {}
  table.insert(summaryList, {
    actionName = "Select",
    func = self._FinishOrderList,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  table.insert(summaryList, {
    actionName = "Back",
    func = self._CancelOrderList,
    caller = self,
    bUIOnly = false,
    bHideIcon = false
  })
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 110-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:_RemoveOrderListShortCut]
SystemSettingPanelSortOrderCellH_truncated.RemoveOrderListShortCut = function(self)
  if self.dynamicNavConfigHandler_NoNav then
    WidgetUtil.DisableDynamicNavConfig(self.dynamicNavConfigHandler_NoNav)
    self.dynamicNavConfigHandler_NoNav = nil
  end
  if self._shortCut_OrderListUp then
    self:RemoveInputActionBinding(self._shortCut_OrderListUp)
    self._shortCut_OrderListUp = nil
  end
  if self._shortCut_OrderListDown then
    self:RemoveInputActionBinding(self._shortCut_OrderListDown)
    self._shortCut_OrderListDown = nil
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 128-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:_BeginOrderList]
SystemSettingPanelSortOrderCellH_truncated.BeginOrderList = function(self)
  self:_InitOrderListShortCut()
  local mgr = WidgetUtil.GetNavigationMgr()
  if mgr:UsingFreeAnalogCursor() then
    return
  end
  self:SetSelected(true)
  if self._gamepadMoveBegin then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMoveBegin(cellGeo)
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 144-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:_FinishOrderList]
SystemSettingPanelSortOrderCellH_truncated.FinishOrderList = function(self)
  self:_RemoveOrderListShortCut()
  self:SetSelected(false)
  if self._gamepadMoveFinish then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMoveFinish(cellGeo)
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 153-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:_CancelOrderList]
SystemSettingPanelSortOrderCellH_truncated.CancelOrderList = function(self)
  self:_RemoveOrderListShortCut()
  self:SetSelected(false)
  if self._gamepadMoveCancel then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMoveCancel(cellGeo, self)
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 162-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:ResetAll]
SystemSettingPanelSortOrderCellH_truncated.ResetAll = function(self)
  self:_RemoveOrderListShortCut()
  self:SetSelected(false)
  self._wtDragArea:Reset()
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 168-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:_MoveOrderListUp]
SystemSettingPanelSortOrderCellH_truncated.MoveOrderListUp = function(self)
  if self._gamepadMove then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMove(cellGeo, self, -1)
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 175-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:_MoveOrderListDown]
SystemSettingPanelSortOrderCellH_truncated.MoveOrderListDown = function(self)
  if self._gamepadMove then
    local cellGeo = self:GetCachedGeometry()
    self._gamepadMove(cellGeo, self, 1)
  end
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:BindGamepadMoveBeginDelegate]
SystemSettingPanelSortOrderCellH_truncated.BindGamepadMoveBeginDelegate = function(self, callback, caller)
  self._gamepadMoveBegin = CreateCallBack(callback, caller)
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:BindGamepadMoveFinishDelegate]
SystemSettingPanelSortOrderCellH_truncated.BindGamepadMoveFinishDelegate = function(self, callback, caller)
  self._gamepadMoveFinish = CreateCallBack(callback, caller)
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:BindGamepadMoveCancelDelegate]
SystemSettingPanelSortOrderCellH_truncated.BindGamepadMoveCancelDelegate = function(self, callback, caller)
  self._gamepadMoveCancel = CreateCallBack(callback, caller)
end

-- Original source @SystemSettingPanelSortOrderCellHD.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortOrderCellH<truncated>][string:BindGamepadMoveDelegate]
SystemSettingPanelSortOrderCellH_truncated.BindGamepadMoveDelegate = function(self, callback, caller)
  self._gamepadMove = CreateCallBack(callback, caller)
end

return SystemSettingPanelSortOrderCellH_truncated
