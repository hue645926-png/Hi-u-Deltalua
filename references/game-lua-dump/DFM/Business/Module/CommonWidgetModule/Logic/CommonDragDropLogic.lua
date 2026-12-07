-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic
-- Debug sources: @CommonDragDropLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDragDropLogic = {}

-- Original source @CommonDragDropLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:LuaCall_OnItemDrop].<upvalue:log>
CommonDragDropLogic.LuaCall_OnItemDrop = function(...)
  logerror("[CommonDragDropLogic]", ...)
end

-- Original source @CommonDragDropLogic.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:LuaCall_OnItemDrop].<upvalue:getField>
CommonDragDropLogic.LuaCall_OnItemDrop__L24_26 = function()
  return Module.CommonWidget.Field
end

-- Original source @CommonDragDropLogic.lua, lines 36-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:RegisterAutoSnapArea]
CommonDragDropLogic.RegisterAutoSnapArea = function(area)
  if not CommonDragDropLogic.ENABLE_AUTO_SNAP then
    return
  end
  if IsHD() and not CommonDragDropLogic.ENABLE_AUTO_SNAP_IN_PC then
    return
  end
  area:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  getField():AddRegisteredAutoSnapArea(area)
end

-- Original source @CommonDragDropLogic.lua, lines 48-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:UnregisterAutoSnapArea]
CommonDragDropLogic.UnregisterAutoSnapArea = function(area)
  if not CommonDragDropLogic.ENABLE_AUTO_SNAP then
    return
  end
  if IsHD() and not CommonDragDropLogic.ENABLE_AUTO_SNAP_IN_PC then
    return
  end
  area:SetVisibility(ESlateVisibility.Collapsed)
  getField():RemoveRegisteredAutoSnapArea(area)
end

-- Original source @CommonDragDropLogic.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:RegisterItemView]
CommonDragDropLogic.RegisterItemView = function(itemView)
  getField().allRegisteredIVs[itemView] = true
end

-- Original source @CommonDragDropLogic.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:UnregisterItemView]
CommonDragDropLogic.UnregisterItemView = function(itemView)
  getField().allRegisteredIVs[itemView] = nil
end

-- Original source @CommonDragDropLogic.lua, lines 70-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:RegisterView]
CommonDragDropLogic.RegisterView = function(view)
  if not getField():AddRegisteredDragDropView(view) then
    return
  end
  ensure(view.HideDragHint ~= nil)
  ensure(view.RefreshDragHint ~= nil)
  ensure(view.CDDL_GetSlot ~= nil)
  local fOldDragEnter = view.OnDragEnter

  local function fNewDragEnter(self, inGeometry, inDragDropEvent, operation)
    if fOldDragEnter then
      fOldDragEnter(self, inGeometry, inDragDropEvent, operation)
    end
    Module.CommonWidget:PostNotifyDragEnter(self, inGeometry, inDragDropEvent, operation)
  end

  rawset(view, "__OldOnDragEnter", fOldDragEnter)
  rawset(view, "OnDragEnter", fNewDragEnter)
  local fOldDragLeave = view.OnDragLeave

  local function fNewDragLeave(self, inDragDropEvent, operation)
    if fOldDragLeave then
      fOldDragLeave(self, inDragDropEvent, operation)
    end
    Module.CommonWidget:PostNotifyDragLeave(self, inDragDropEvent, operation)
  end

  rawset(view, "__OldOnDragLeave", fOldDragLeave)
  rawset(view, "OnDragLeave", fNewDragLeave)
  view:SetCppValue("bHandleDrop", true)
end

-- Original source @CommonDragDropLogic.lua, lines 106-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:UnregisterView]
CommonDragDropLogic.UnregisterView = function(view)
  getField():RemoveRegisteredDragDropView(view)
  local fOldOnDragEnter = view.__OldOnDragEnter
  if fOldOnDragEnter then
    rawset(view, "OnDragEnter", fOldOnDragEnter)
  end
  local fOldOnDragLeave = view.__OldOnDragLeave
  if fOldOnDragLeave then
    rawset(view, "OnDragLeave", fOldOnDragLeave)
  end
end

-- Original source @CommonDragDropLogic.lua, lines 120-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:BindDragDropEvent]
CommonDragDropLogic.BindDragDropEvent = function()
  CommonWidgetConfig.Events.evtGlobalItemPostDragEnter:AddListener(CommonDragDropLogic._OnGlobalItemPostDragEnter)
  CommonWidgetConfig.Events.evtGlobalItemPostDragLeave:AddListener(CommonDragDropLogic._OnGlobalItemPostDragLeave)
  CommonWidgetConfig.Events.evtDragConfigChanged:AddListener(CommonDragDropLogic._OnDragConfigChanged)
  if rawget(Server, "InventoryServer") then
    Server.InventoryServer.Events.evtItemMove:AddListener(CommonDragDropLogic._OnItemMove)
  end
  LuaGlobalEvents.evtGameFlowChangeEnter:AddListener(CommonDragDropLogic._OnGameFlowChanged)
  CommonWidgetConfig.Events.evtCustomDragEnterOrLeave:AddListener(CommonDragDropLogic._OnCustomDragEnterOrLeave)
end

-- Original source @CommonDragDropLogic.lua, lines 134-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:UnbindDragDropEvent]
CommonDragDropLogic.UnbindDragDropEvent = function()
  CommonWidgetConfig.Events.evtGlobalItemPostDragEnter:RemoveListener(CommonDragDropLogic._OnGlobalItemPostDragEnter)
  CommonWidgetConfig.Events.evtGlobalItemPostDragLeave:RemoveListener(CommonDragDropLogic._OnGlobalItemPostDragLeave)
  CommonWidgetConfig.Events.evtDragConfigChanged:RemoveListener(CommonDragDropLogic._OnDragConfigChanged)
  if rawget(Server, "InventoryServer") then
    Server.InventoryServer.Events.evtItemMove:RemoveListener(CommonDragDropLogic._OnItemMove)
  end
  LuaGlobalEvents.evtGameFlowChangeEnter:RemoveListener(CommonDragDropLogic._OnGameFlowChanged)
  CommonWidgetConfig.Events.evtCustomDragEnterOrLeave:RemoveListener(CommonDragDropLogic._OnCustomDragEnterOrLeave)
end

-- Original source @CommonDragDropLogic.lua, lines 148-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:NotifyItemMoveFail]
CommonDragDropLogic.NotifyItemMoveFail = function(item, bShowFailAnim)
  bShowFailAnim = setdefault(bShowFailAnim, true)
  CommonDragDropLogic._ConditionalUpdateWhenItemDrag(item, false, bShowFailAnim)
end

-- Original source @CommonDragDropLogic.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:ForceEnableDragDropBehavior]
CommonDragDropLogic.ForceEnableDragDropBehavior = function(bEnable)
  if bEnable then
    CommonDragDropLogic._OnGlobalItemPostDragLeave()
  else
    CommonDragDropLogic._HideAllHighlights()
  end
end

-- Original source @CommonDragDropLogic.lua, lines 162-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:CancelDragDrop]
CommonDragDropLogic.CancelDragDrop = function()
  local curDragDropInfo = getField():GetCurDragDropInfo()
  local item = curDragDropInfo and curDragDropInfo.item
  if item then
    CommonDragDropLogic.NotifyItemMoveFail(item, false)
  end
  local operation = UWidgetBlueprintLibrary.GetDragDroppingContent()
  if operation and operation.bCancelByUser ~= nil then
    operation.bCancelByUser = false
  end
  UWidgetBlueprintLibrary.CancelDragDrop()
end

-- Original source @CommonDragDropLogic.lua, lines 179-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:InitCommonDragConfig]
CommonDragDropLogic.InitCommonDragConfig = function(ui, slotType)
  CommonDragDropLogic.DragConfigListenerUIs[ui] = true
  local bWarehouse = ItemOperaTool.CheckRunWarehouseLogic()
  if slotType and slotType == ESlotType.SafeBoxContainer and not bWarehouse then
    ui:SetCppValue("DragMode", EViewDragMode.Normal)
  else
    ui:SetCppValue("DragMode", Module.CommonWidget:GetDefaultDragMode())
    local maxDragPointSampleNum = Module.CommonWidget:GetMaxDragPointSampleNum()
    ui:SetCppValue("MaxDragPointSampleNum", maxDragPointSampleNum)
    local dragAngle = Module.CommonWidget:GetDragAngle()
    ui:SetCppValue("DragAngle", dragAngle)
    local fastDragAngle = Module.CommonWidget:GetFastDragAngle()
    ui:SetCppValue("FastDragAngle", fastDragAngle)
    local fastDragThreshold = Module.CommonWidget:GetFastDragThreshold()
    ui:SetCppValue("DragDropVerticalDeltaThreshold", fastDragThreshold)
  end
end

-- Original source @CommonDragDropLogic.lua, lines 205-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:LuaCall_OnItemDragged]
CommonDragDropLogic.LuaCall_OnItemDragged = function(pointerEvent, operation)
  local dragItemView = operation.DefaultDragVisual
  if not dragItemView then
    return
  end
  local item = dragItemView.item
  if not item then
    return
  end
  local curDragDropInfo = getField():GetCurDragDropInfo()
  if not getField():GetIsDragging() then
    CommonDragDropLogic.SimulateDragOrCancel(item, false)
    getField():SetIsDragging(true)
    bLastInAutoSnapArea = nil
    curDragDropInfo = ItemOperaTool.StaticBuildDragDropInfo(item, dragItemView)
    getField():SetCurDragDropInfo(curDragDropInfo)
    local item = curDragDropInfo.item
    CommonDragDropLogic._ConditionalUpdateWhenItemDrag(item, true)
    CommonDragDropLogic._ConditionalUpdateIVs(item, true)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
    CommonWidgetConfig.Events.evtGlobalItemDragStart:Invoke(curDragDropInfo, operation, pointerEvent)
  end
  if not bDragEnterTrigger then
    local bInAutoSnapArea = CommonDragDropLogic._CheckInAutoSnapArea(curDragDropInfo, operation, pointerEvent)
    if bLastInAutoSnapArea ~= bInAutoSnapArea then
      bLastInAutoSnapArea = bInAutoSnapArea
      if bInAutoSnapArea then
        CommonDragDropLogic._ShowAutoSnapHighlight(curDragDropInfo)
      else
        CommonDragDropLogic._HideAllHighlights()
      end
    end
  end
end

-- Original source @CommonDragDropLogic.lua, lines 250-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:LuaCall_OnItemDrop]
CommonDragDropLogic.LuaCall_OnItemDrop__L250_295 = function(pointerEvent, operation)
  log("LuaCall_OnItemDrop")
  if getField().bUseCustomDragEnterTrigger and not getField().bCustomDragEnterTrigger then
    CommonDragDropLogic.LuaCall_OnItemDragCancelled(pointerEvent, operation)
    return
  end
  local curDragDropInfo = getField():GetCurDragDropInfo()
  if not curDragDropInfo then
    log("LuaCall_OnItemDrop curDragDropInfo is nil")
    getField():SetIsDragging(false)
    return
  end
  local item = curDragDropInfo.item
  CommonDragDropLogic._ConditionalUpdateWhenItemDrag(item, false)
  CommonDragDropLogic._ConditionalUpdateIVs(item, false)
  if getField():GetIsDragging() then
    getField():SetIsDragging(false)
    bDragEnterTrigger = false
    getField().bUseCustomDragEnterTrigger = false
    getField().bCustomDragEnterTrigger = false
    CommonWidgetConfig.Events.evtGlobalItemDrop:Invoke(curDragDropInfo, operation, pointerEvent)
    if ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
      local uiIns = Module.ItemDetail:GetItemDetailPanelUIIns()
      if isvalid(uiIns) and uiIns:IsVisible() and uiIns:GetItem() then
        CommonDragDropLogic.SimulateDragOrCancel(uiIns:GetItem(), true)
        return
      end
    end
  end

  local function func()
    getField():SetCurDragDropInfo(nil)
  end

  if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
    Facade.LuaFramingManager:RegisterFrameTask(func)
  else
    func()
  end
end

-- Original source @CommonDragDropLogic.lua, lines 297-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:LuaCall_OnItemDragCancelled]
CommonDragDropLogic.LuaCall_OnItemDragCancelled = function(pointerEvent, operation)
  log("LuaCall_OnItemDragCancelled")
  local curDragDropInfo = getField():GetCurDragDropInfo()
  if not curDragDropInfo then
    log("LuaCall_OnItemDragCancelled curDragDropInfo is nil")
    getField():SetIsDragging(false)
    return
  end
  local operation = UWidgetBlueprintLibrary.GetDragDroppingContent()
  local bCancelByUser = operation and operation.bCancelByUser or true
  local item = curDragDropInfo.item
  if bCancelByUser and CommonDragDropLogic._CheckInAutoSnapArea(curDragDropInfo, operation, pointerEvent) then
    ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemViewDragSnap)
    local defaultTargetSlot = curDragDropInfo.defaultTargetSlot
    if item and defaultTargetSlot then
      local rootGunItem = item:TryGetRootGunItem()
      if rootGunItem then
        local loc = defaultTargetSlot:TryFindLocationForItem(item)
        if loc then
          Module.FastEquip:FastUnEquip(rootGunItem, defaultTargetSlot, item, nil, loc.X, loc.Y, loc.SubIndex, loc.bRotated)
        else
        end
      else
        ItemOperaTool.DoPlaceItem(item, defaultTargetSlot)
      end
    end
  end
  CommonDragDropLogic._ConditionalUpdateWhenItemDrag(item, false)
  CommonDragDropLogic._ConditionalUpdateIVs(item, false)
  if getField():GetIsDragging() then
    getField():SetIsDragging(false)
    bDragEnterTrigger = false
    getField().bUseCustomDragEnterTrigger = false
    getField().bCustomDragEnterTrigger = false
    CommonWidgetConfig.Events.evtGlobalItemDragCancelled:Invoke(curDragDropInfo, operation, pointerEvent)
    if ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
      local uiIns = Module.ItemDetail:GetItemDetailPanelUIIns()
      if isvalid(uiIns) and uiIns:IsVisible() and uiIns:GetItem() then
        CommonDragDropLogic.SimulateDragOrCancel(uiIns:GetItem(), true)
        return
      end
    end
  end

  local function func()
    getField():SetCurDragDropInfo(nil)
  end

  if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
    Facade.LuaFramingManager:RegisterFrameTask(func)
  else
    func()
  end
end

-- Original source @CommonDragDropLogic.lua, lines 370-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_ConditionalUpdateWhenItemDrag]
CommonDragDropLogic.ConditionalUpdateWhenItemDrag = function(item, bDragStart, bShowFailAnim, bOnlyIncludeEquipSlot, bSimulateDrag)
  log("_ConditionalUpdateWhenItemDrag", item and item.name or "none", item and item.gid or "none", bDragStart)
  bOnlyIncludeEquipSlot = setdefault(bOnlyIncludeEquipSlot, false)
  bSimulateDrag = setdefault(bSimulateDrag, false)
  local bIsWaitingServer
  local bCheckRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bCheckRunWarehouseLogic then
    bIsWaitingServer = Server.InventoryServer:CheckItemIsWaitingServer(item)
  else
    bIsWaitingServer = Server.LootingServer:CheckItemIsWaitingDS(item) or Server.LootingServer:CheckItemPendingMove(item)
  end
  local allRegisterViews = getField():GetRegisteredDragDropViews()

  local function func(view)
    if not hasdestroy(view) and (not bOnlyIncludeEquipSlot or view.CDDL_GetSlot and view:CDDL_GetSlot() and view:CDDL_GetSlot():IsEquipableSlot()) then
      view:HideDragHint(true)
      if not IsHD() and bCheckRunWarehouseLogic and view.HideEquipPanelNabHL then
        view:HideEquipPanelNabHL()
      end
      if view.ConditionalUpdateWhenItemDrag then
        if bDragStart then
          view:ConditionalUpdateWhenItemDrag(item, true, bShowFailAnim, bSimulateDrag)
        elseif not bIsWaitingServer then
          view:ConditionalUpdateWhenItemDrag(item, false, bShowFailAnim, bSimulateDrag)
        end
      end
    end
  end

  for view, _ in pairs(allRegisterViews) do
    if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
      Facade.LuaFramingManager:RegisterFrameTask(func, nil, {view})
    else
      func(view)
    end
  end
end

-- Original source @CommonDragDropLogic.lua, lines 409-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_ConditionalUpdateIVs]
CommonDragDropLogic.ConditionalUpdateIVs = function(dragItem, bDragStart)
  local function func(itemView)
    if not hasdestroy(itemView) and itemView and itemView.__cppinst then
      itemView:CheckNeedPermanentHighLight(dragItem, bDragStart)
    end
  end

  local allRegisterIVs = getField().allRegisteredIVs
  for itemView, _ in pairs(allRegisterIVs) do
    if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
      Facade.LuaFramingManager:RegisterFrameTask(func, nil, {itemView})
    else
      func(itemView)
    end
  end
end

-- Original source @CommonDragDropLogic.lua, lines 429-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnDragConfigChanged]
CommonDragDropLogic.OnDragConfigChanged = function()
  for ui, _ in pairs(CommonDragDropLogic.DragConfigListenerUIs) do
    if not hasdestroy(ui) then
      CommonDragDropLogic.InitCommonDragConfig(ui)
    end
  end
end

-- Original source @CommonDragDropLogic.lua, lines 437-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnItemMove]
CommonDragDropLogic.OnItemMove = function(itemMoveInfo)
end

-- Original source @CommonDragDropLogic.lua, lines 442-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnGameFlowChanged]
CommonDragDropLogic.OnGameFlowChanged = function()
  getField():SetRegisteredDragDropViews({})
  getField():SetRegisteredAutoSnapAreas({})
end

-- Original source @CommonDragDropLogic.lua, lines 458-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnGlobalItemPostDragEnter]
CommonDragDropLogic.OnGlobalItemPostDragEnter = function(enterView, inGeometry, inDragDropEvent, operation)
  if getField().bUseCustomDragEnterTrigger then
    return
  end
  CommonDragDropLogic._OnGlobalItemPostDragEnter_Internal(enterView)
end

-- Original source @CommonDragDropLogic.lua, lines 465-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnGlobalItemPostDragEnter_Internal]
CommonDragDropLogic.OnGlobalItemPostDragEnter_Internal = function(enterView)
  bDragEnterTrigger = true
  bLastInAutoSnapArea = false
  local dragDropInfo = getField():GetCurDragDropInfo()
  if dragDropInfo then
    local fGetSlot = enterView.CDDL_GetSlot
    local enterViewSlot = fGetSlot and fGetSlot(enterView) or nil
    if enterViewSlot and enterView._cname ~= "CollectionRoomDIYBoothCanbinetItem" and enterView._cname ~= "CollectionRoomweaponRackSlotView" then
      log("_OnGlobalItemPostDragEnter_Internal", enterView._cname, enterViewSlot.SlotType, enterViewSlot:GetSlotGroup())
    end
    local allRegisterViews = getField():GetRegisteredDragDropViews()
    
    local function func(view)
      if not hasdestroy(view) then
        if enterView == view then
          view:RefreshDragHint(dragDropInfo, true)
        else
          view:HideDragHint()
        end
      end
    end
    
    for view, _ in pairs(allRegisterViews) do
      if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
        Facade.LuaFramingManager:RegisterFrameTask(func, nil, {view})
      else
        func(view)
      end
    end
  else
    log("CommonDragDropLogic._OnGlobalItemPostDragEnter dragDropInfo is nil")
  end
end

-- Original source @CommonDragDropLogic.lua, lines 500-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnGlobalItemPostDragLeave]
CommonDragDropLogic.OnGlobalItemPostDragLeave = function(leaveView, inDragDropEvent, operation)
  if getField().bUseCustomDragEnterTrigger then
    Module.CommonWidget:SetUseCustomDragEnterTrigger(false)
    return
  end
  CommonDragDropLogic._OnGlobalItemPostDragLeave_Internal(leaveView)
end

-- Original source @CommonDragDropLogic.lua, lines 508-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnGlobalItemPostDragLeave_Internal]
CommonDragDropLogic.OnGlobalItemPostDragLeave_Internal = function(leaveView)
  local fGetSlot = leaveView and leaveView.CDDL_GetSlot or nil
  local leaveViewSlot = fGetSlot and fGetSlot(leaveView) or nil
  if leaveViewSlot and leaveView._cname ~= "CollectionRoomDIYBoothCanbinetItem" and leaveView._cname ~= "CollectionRoomweaponRackSlotView" then
    log("_OnGlobalItemPostDragLeave_Internal", leaveView._cname, leaveViewSlot.SlotType, leaveViewSlot:GetSlotGroup())
  end
  bDragEnterTrigger = false
  CommonDragDropLogic._HideAllHighlights()
end

-- Original source @CommonDragDropLogic.lua, lines 520-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_OnCustomDragEnterOrLeave]
CommonDragDropLogic.OnCustomDragEnterOrLeave = function(bEnter, view)
  if bEnter then
    CommonDragDropLogic._OnGlobalItemPostDragEnter_Internal(view)
  else
    CommonDragDropLogic._OnGlobalItemPostDragLeave_Internal(view)
  end
end

-- Original source @CommonDragDropLogic.lua, lines 529-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_CheckInAutoSnapArea]
CommonDragDropLogic.CheckInAutoSnapArea = function(dragDropInfo, operation, pointerEvent)
  local bInAutoSnapArea = getField():GetAutoSnapEnabled()
  if bInAutoSnapArea then
    bInAutoSnapArea = false
    local absolutePoint = pointerEvent:GetScreenSpacePosition()
    local autoSnapAreas = getField():GetRegisteredAutoSnapAreas()
    for _, area in ipairs(autoSnapAreas) do
      if not hasdestroy(area) and UIUtil.CheckAbsolutePointInsideWidget(area, absolutePoint) then
        bInAutoSnapArea = true
        break
      end
    end
  end
  return bInAutoSnapArea
end

-- Original source @CommonDragDropLogic.lua, lines 548-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_ShowAutoSnapHighlight]
CommonDragDropLogic.ShowAutoSnapHighlight = function(dragDropInfo)
  if not dragDropInfo then
    loginfo("CommonDragDropLogic._ShowAutoSnapHighlight:dragdropInfo is nil")
    return
  end
  local defaultTargetSlot = dragDropInfo.defaultTargetSlot
  local item = dragDropInfo.item
  local allRegisterViews = getField():GetRegisteredDragDropViews()
  local bWarehouse = ItemOperaTool.CheckRunWarehouseLogic()
  local navAreaSlot

  local function func(view)
    if not hasdestroy(view) then
      local slot = view:CDDL_GetSlot()
      local bShowHint = false
      if defaultTargetSlot and slot then
        if defaultTargetSlot == slot then
          if slot:IsKeyContainerSlot() and not ItemOperaTool.CheckKeyMatchIndex(item, view:GetSubSlotId()) then
          else
            bShowHint = true
          end
        elseif bWarehouse and slot:GetSlotGroup() == defaultTargetSlot:GetSlotGroup() and slot:GetContainerSlotType() == defaultTargetSlot.SlotType then
          bShowHint = true
        end
      end
      if bShowHint then
        local navSlot = view:RefreshDragHint(dragDropInfo, false, true)
        if not IsHD() and navSlot then
          navAreaSlot = slot
        end
      else
        view:HideDragHint()
      end
    end
  end

  for view, _ in pairs(allRegisterViews) do
    if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
      Facade.LuaFramingManager:RegisterFrameTask(func, nil, {view})
    else
      func(view)
    end
  end

  local function func()
    if not IsHD() and navAreaSlot then
      Module.Inventory.Config.Events.evtNavTabHightLight:Invoke(true, navAreaSlot, true)
    end
  end

  if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
    Facade.LuaFramingManager:RegisterFrameTask(func)
  else
    func()
  end
end

-- Original source @CommonDragDropLogic.lua, lines 606-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:_HideAllHighlights]
CommonDragDropLogic.HideAllHighlights = function()
  local allRegisterViews = getField():GetRegisteredDragDropViews()
  local bCheckRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()

  local function func(view)
    if not hasdestroy(view) then
      view:HideDragHint()
      if not IsHD() and bCheckRunWarehouseLogic and view.HideEquipPanelNabHL then
        view:HideEquipPanelNabHL()
      end
    end
  end

  for view, _ in pairs(allRegisterViews) do
    if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
      Facade.LuaFramingManager:RegisterFrameTask(func, nil, {view})
    else
      func(view)
    end
  end
end

-- Original source @CommonDragDropLogic.lua, lines 626-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:SimulateDragOrCancel]
CommonDragDropLogic.SimulateDragOrCancel = function(item, bDragOrCancel)
  if not ItemOperaTool.CheckRunSingleClickMoveItemLogic() then
    return
  end
  local SlotsNotAllowOperate
  if ItemOperaTool.CheckRunWarehouseLogic() then
    SlotsNotAllowOperate = Module.Inventory.Config.SlotsNotAllowOperate
  else
    SlotsNotAllowOperate = Module.Looting.Config.SlotsNotAllowOperate
  end
  if item and item.InSlot and SlotsNotAllowOperate[item.InSlot.SlotType] then
    return
  end
  if getField():GetIsDragging() then
    return
  end
  bDragOrCancel = setdefault(bDragOrCancel, false)
  if bDragOrCancel then
    local curDragDropInfo = ItemOperaTool.StaticBuildDragDropInfo(item)
    curDragDropInfo.bSimulation = true
    getField():SetCurDragDropInfo(curDragDropInfo)
    CommonDragDropLogic._ConditionalUpdateWhenItemDrag(item, bDragOrCancel, nil, true, true)
    CommonDragDropLogic._ConditionalUpdateIVs(item, bDragOrCancel)
    CommonWidgetConfig.Events.evtGlobalItemSimulateDragStart:Invoke(curDragDropInfo)
  else
    CommonDragDropLogic.CancelSimulateDrag()
  end
end

-- Original source @CommonDragDropLogic.lua, lines 660-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:CancelSimulateDrag]
CommonDragDropLogic.CancelSimulateDrag = function()
  local curDragDropInfo = getField():GetCurDragDropInfo()
  if curDragDropInfo then
    CommonWidgetConfig.Events.evtGlobalItemSimulateDragStop:Invoke(curDragDropInfo)
  end
  getField():SetCurDragDropInfo(nil)
  CommonDragDropLogic._HideAllHighlights()
  local allRegisterIVs = getField().allRegisteredIVs

  local function func(itemView)
    if not hasdestroy(itemView) then
      itemView:SetPermanentHighLight(false)
    end
  end

  for itemView, _ in pairs(allRegisterIVs) do
    if CommonDragDropLogic.ENABLE_DRAG_HINT_FRAMING then
      Facade.LuaFramingManager:RegisterFrameTask(func, nil, {itemView})
    else
      func(itemView)
    end
  end
end

-- Original source @CommonDragDropLogic.lua, lines 683-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.CommonDragDropLogic][string:ProcessOnStackUIPop]
CommonDragDropLogic.ProcessOnStackUIPop = function(uiNavId, eStackAction)
  if not IsHD() and uiNavId == UIName2ID.WarehouseMain and eStackAction == EStackAction.Pop then
    CommonDragDropLogic.CancelSimulateDrag()
  end
end

return CommonDragDropLogic
