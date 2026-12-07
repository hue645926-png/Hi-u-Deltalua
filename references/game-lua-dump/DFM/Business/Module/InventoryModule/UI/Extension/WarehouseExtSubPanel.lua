-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel
-- Debug sources: @WarehouseExtSubPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseExtSubPanel = {}

-- Original source @WarehouseExtSubPanel.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_InitReorderableList].<upvalue:log>
WarehouseExtSubPanel.InitReorderableList = function(...)
  loginfo("[WarehouseExtSubPanel]", ...)
end

-- Original source @WarehouseExtSubPanel.lua, lines 21-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:Ctor]
WarehouseExtSubPanel.Ctor = function(self)
  self._curDepositTabIndex = 0
  self._wtExtScrollBox = self:Wnd("wtExtScrollBox", UIScrollBox)
  self._wtExtVerticalBox = self:Wnd("wtExtVerticalBox", UIWidgetBase)
  self._wtBgMaskBtn = self:Wnd("wtBgMaskBtn", UIButton)
  self._wtBgMaskBtn:Event("OnClicked", self._OnBgMaskBtnClick, self)
  self._wtEndManageBtn = self:Wnd("wtEndManageBtn", UIButton)
  self._wtEndManageBtn:Event("OnClicked", self._OnEndManageBtnClicked, self)
end

-- Original source @WarehouseExtSubPanel.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:OnOpen]
WarehouseExtSubPanel.OnOpen = function(self)
end

-- Original source @WarehouseExtSubPanel.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:OnClose]
WarehouseExtSubPanel.OnClose = function(self)
  self:_ReleaseReorderableListIfExist()
end

-- Original source @WarehouseExtSubPanel.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:OnHide]
WarehouseExtSubPanel.OnHide = function(self)
  if self._reorderableListComponent then
    self._reorderableListComponent:Reset()
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:InitWarehouseExtList]
WarehouseExtSubPanel.InitWarehouseExtList = function(self, targetSelectTabIndex, bShowDetail)
  self:_InternalInitWarehouseExtList(targetSelectTabIndex, bShowDetail)
end

-- Original source @WarehouseExtSubPanel.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:BindCellSelectionChangedCallback]
WarehouseExtSubPanel.BindCellSelectionChangedCallback = function(self, callback, caller)
  self._selectionChangedCallback = callback
  self._selectionChangedCaller = caller
end

-- Original source @WarehouseExtSubPanel.lua, lines 76-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:BindEndManageCallback]
WarehouseExtSubPanel.BindEndManageCallback = function(self, callback, caller)
  self._endManageCallback = callback
  self._endManageCaller = caller
end

-- Original source @WarehouseExtSubPanel.lua, lines 82-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:MarkAsOpen]
WarehouseExtSubPanel.MarkAsOpen = function(self, bOpen)
  self._bMarkAsOpen = bOpen
  if bOpen then
    self:SelfHitTestInvisible()
    Module.CommonBar:BindBackHandler(self._OnTopBarBackBtnClicked, self)
    self:PlayWidgetAnim(self.WBP_WarehouseExpansionManager_in)
    self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
    self:AddLuaEvent(Server.InventoryServer.Events.evtExtensionBoxRes, self._OnExtensionBoxRes, self)
    Module.Inventory.Field:SetIsInExtSubPanel(bOpen)
  else
    self:HitTestInvisible()
    Module.CommonBar:BindBackHandler(nil, nil)
    self:PlayWidgetAnim(self.WBP_WarehouseExpansionManager_out)
    self:RemoveAllLuaEvent()
    self:_OpenDetailPanel(false)
    Module.Inventory.Field:SetIsInExtSubPanel(bOpen)
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 110-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:ForceShowDetailPanel]
WarehouseExtSubPanel.ForceShowDetailPanel = function(self)
  if self._curDepositTabIndex > 1 then
    local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._curDepositTabIndex)
    if refExtItem then
      self:_OpenDetailPanel(true, refExtItem)
    end
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 126-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_InternalInitWarehouseExtList]
WarehouseExtSubPanel.InternalInitWarehouseExtList = function(self, targetSelectTabIndex, bShowDetail)
  targetSelectTabIndex = setdefault(targetSelectTabIndex, WarehouseExtSubPanel.DEFAULT_TAB_INDEX)
  bShowDetail = setdefault(bShowDetail, true)
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  local lockSlotNum = Server.InventoryServer:GetLockSlotNum()
  self._allExtCells = {}
  self._curDepositTabIndex = 0
  self._wtExtVerticalBox:ClearChildren()
  local targetShowTabNum = curDepositNum + availableDepositNum + 2
  targetShowTabNum = math.min(targetShowTabNum, maxDepositNum)
  if targetSelectTabIndex > curDepositNum then
    targetSelectTabIndex = 0
  end
  for i = 1, targetShowTabNum do
    Facade.LuaFramingManager:RegisterFrameTask(self._FrameloadingExtSubCell, self, {i, targetShowTabNum})
  end
  Facade.LuaFramingManager:RegisterFrameTask(self._InitReorderableList, self)
  self._wtExtScrollBox:ScrollWidgetIntoView(self._allExtCells[targetSelectTabIndex], true, EDescendantScrollDestination.Center)
end

-- Original source @WarehouseExtSubPanel.lua, lines 247-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_FrameloadingExtSubCell]
WarehouseExtSubPanel.FrameloadingExtSubCell = function(self, i, maxSubPanel)
  local cellWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.WarehouseExtSubCell, self._wtExtVerticalBox)
  local newCell = getfromweak(cellWeakIns)
  if newCell then
    newCell:InitExtSubCellByIndex(i)
    newCell:BindMainBtnCallback(self._OnCellMainBtnClicked, self)
    self._allExtCells[i] = newCell
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 261-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_InitReorderableList]
WarehouseExtSubPanel.InitReorderableList__L261_336 = function(self)
  self:_ReleaseReorderableListIfExist()

  local function fOnDragStart(cell)
    if self._curDepositTabIndex ~= 0 then
      self:_SelectExtCell(0, false)
    end
    cell:SetDragSelected(true)
    local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
    for i, extCell in ipairs(self._allExtCells) do
      if 1 < i and i <= curDepositNum then
        extCell:SetCellEnabled(true)
      else
        extCell:SetCellEnabled(false)
      end
    end
    Module.CommonBar:SetTopBarVisible(false)
    InventoryConfig.Events.evtExtManageDragSortStart:Invoke(true)
  end

  local function fOnDragStop(cell)
    cell:SetDragSelected(false)
    for i, extCell in ipairs(self._allExtCells) do
      extCell:SetCellEnabled(true)
    end
    Timer.DelayCall(0.1, function()
      self:_SelectExtCell(cell._tabIndex)
    end, self)
    Module.CommonBar:SetTopBarVisible(true)
    InventoryConfig.Events.evtExtManageDragSortStart:Invoke(false)
  end

  local function fOnSwapPosEachStep(lastIndex, newIndex)
    log("fOnSwap", lastIndex, newIndex)
  end

  local function fOnShiftPosFinally(lastIndex, newIndex)
    log("fOnShiftPosFinally", lastIndex, newIndex)
    local cellsInOrder = self._wtExtVerticalBox:GetAllChildren()
    self._allExtCells = {}
    for index, cell in ipairs(cellsInOrder) do
      self._allExtCells[index] = cell
      cell:InitExtSubCellByIndex(index, false)
    end
    Server.InventoryServer:ShiftExtOrder(lastIndex, newIndex)
    Server.InventoryServer:DoChangeSortConfig()
  end

  local params = {
    verticalBox = self._wtExtVerticalBox,
    dragDelay = WarehouseExtSubPanel.SUB_CELL_DRAG_DELAY,
    fOnDragStart = fOnDragStart,
    fOnDragStop = fOnDragStop,
    fOnSwapPosEachStep = fOnSwapPosEachStep,
    fOnShiftPosFinally = fOnShiftPosFinally
  }
  self._reorderableListComponent = Module.CommonWidget:InitReorderableList(params)
  local minLimit = Server.InventoryServer:IsHaveUsedVipExt() and 3 or 2
  local maxLimit = Server.InventoryServer:GetCurDepositSlotNum()
  self._reorderableListComponent:SetLimit(minLimit, maxLimit)
end

-- Original source @WarehouseExtSubPanel.lua, lines 339-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_ChangeInteractiveState]
WarehouseExtSubPanel.ChangeInteractiveState = function(self, state)
  for i, extCell in ipairs(self._allExtCells) do
    if state then
      extCell:_ChangeInteractive(true)
    else
      extCell:_ChangeInteractive(false)
    end
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 349-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_ReleaseReorderableListIfExist]
WarehouseExtSubPanel.ReleaseReorderableListIfExist = function(self)
  if self._reorderableListComponent then
    self._reorderableListComponent:Release()
    self._reorderableListComponent = nil
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 356-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_SelectExtCell]
WarehouseExtSubPanel.SelectExtCell = function(self, index, bShowDetail)
  self._curDepositTabIndex = index
  for i = 1, #self._allExtCells do
    self._allExtCells[i]:SetSelected(i == index)
  end
  if self._selectionChangedCallback then
    self._selectionChangedCallback(self._selectionChangedCaller, index)
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 383-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_OpenDetailPanel]
WarehouseExtSubPanel.OpenDetailPanel = function(self, bOpen, item)
  if bOpen then
    local function fOnDetailPanelOpen(detailPanel)
      detailPanel:SetCustomVisibilityControllLogic(true)
    end
    
    local function fUnEquipExtItem(item)
      ItemOperaTool.DoUnEquipItem(item)
    end
    
    local unEquipBtnType = {
      fOnClick = fUnEquipExtItem,
      txt = InventoryConfig.Loc.WarehouseExtItemUnEquipBtnText,
      txtStyle = "%s"
    }
    Module.ItemDetail:OpenItemDetailPanel(item, self._wtExtScrollBox, false, true, {unEquipBtnType}, UIName2ID.ItemDetailPanelBtnOneBtn, fOnDetailPanelOpen)
  else
    Module.ItemDetail:CloseItemDetailPanel()
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 404-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_OnCellMainBtnClicked]
WarehouseExtSubPanel.OnCellMainBtnClicked = function(self, index)
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  if index <= 0 or index > maxDepositNum then
    return
  end
  if index == 1 then
    self:_SelectExtCell(index, true)
  elseif index <= curDepositNum or index == curDepositNum + availableDepositNum + 1 then
    self:_SelectExtCell(index, true)
  elseif index <= curDepositNum + availableDepositNum then
    Facade.UIManager:AsyncShowUI(UIName2ID.NewExtSelectionWindow, nil, nil, index)
    self:_OpenDetailPanel(false)
  else
    local title = InventoryConfig.Loc.LevelupWarehouseToUnlockMoreExtSlots
    local confirmBtnText = InventoryConfig.Loc.LevelupWarehouseToUnlockMoreExtSlots_ConfirmBtnText
    
    local function fOnConfirm()
      Module.BlackSite:Jump(1010, true)
    end
    
    Module.CommonTips:ShowConfirmWindow(title, fOnConfirm, nil, nil, confirmBtnText)
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 435-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_OnBgMaskBtnClick]
WarehouseExtSubPanel.OnBgMaskBtnClick = function(self)
  if self._curDepositTabIndex > 0 then
    self:_SelectExtCell(self._curDepositTabIndex)
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 442-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_OnEndManageBtnClicked]
WarehouseExtSubPanel.OnEndManageBtnClicked = function(self)
  if self._endManageCallback then
    self._endManageCallback(self._endManageCaller)
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_OnTopBarBackBtnClicked]
WarehouseExtSubPanel.OnTopBarBackBtnClicked = function(self)
  self:_OnEndManageBtnClicked()
end

-- Original source @WarehouseExtSubPanel.lua, lines 452-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_OnItemMove]
WarehouseExtSubPanel.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  local newLoc = itemMoveInfo.NewLoc
  local oldLoc = itemMoveInfo.OldLoc
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsExtendItem() then
    if newLoc and newLoc.ItemSlot:IsExtendSlot() then
      local index = Server.InventoryServer:GetIndexByExtItem(item)
      self:_InternalInitWarehouseExtList(index)
    else
      self:_InternalInitWarehouseExtList(1)
    end
  end
end

-- Original source @WarehouseExtSubPanel.lua, lines 473-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubPanel][string:_OnExtensionBoxRes]
WarehouseExtSubPanel.OnExtensionBoxRes = function(self, res)
  if res.result == 0 then
    if res.operation ~= ExtensionOpType.OpreateUninstall then
      goto lbl_84
    end
    local changes = res.changes.prop_changes
    local bToMainWarehouse = false
    local bToExtWarehouse = false
    for _, change in ipairs(changes) do
      local src = change.src.pos
      local target = change.dest.pos
      if src > ESlotType.DepositoryStart and src < ESlotType.DepositoryEnd then
        if bToMainWarehouse and bToExtWarehouse then
          break
        end
        if not bToMainWarehouse and target == ESlotType.MainContainer then
          bToMainWarehouse = true
        elseif not bToExtWarehouse and target > ESlotType.MainContainer and target < ESlotType.DepositoryEnd then
          bToExtWarehouse = true
        end
      end
    end
    local tip
    if bToMainWarehouse and bToExtWarehouse then
      tip = InventoryConfig.Loc.UnequipExtItemSuccessHintSuffix_AllWarehouse
    elseif bToMainWarehouse then
      tip = InventoryConfig.Loc.UnequipExtItemSuccessHintSuffix_MainWarehouse
    else
      if bToExtWarehouse then
        tip = InventoryConfig.Loc.UnequipExtItemSuccessHintSuffix_ExtWarehouse
      else
      end
    end
    Module.CommonTips:ShowSimpleTip(tip)
  else
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.UnequipExtItemFailHint)
  end
  ::lbl_84::
end

return WarehouseExtSubPanel
