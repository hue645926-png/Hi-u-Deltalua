-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview
-- Debug sources: @DragItemPreview.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DragItemPreview = {}

-- Original source @DragItemPreview.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:Ctor].<upvalue:registerSelf>
DragItemPreview.Ctor = function(self)
  Module.CommonWidget.Field:SetCurDragingItemView(self)
end

-- Original source @DragItemPreview.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:_OnDragEnd].<upvalue:unregisterSelf>
DragItemPreview.OnDragEnd = function(self)
  Module.CommonWidget.Field:SetCurDragingItemView(nil)
end

-- Original source @DragItemPreview.lua, lines 37-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:Ctor]
DragItemPreview.Ctor__L37_66 = function(self)
  loginfo("DragItemPreview:Ctor")
  self._wtItemRoot = self:Wnd("ItemRoot", UIWidgetBase)
  self._wtItemIconSwitcher = self:Wnd("ItemIconSwitcher", UIWidgetSwitcher)
  self._wtItemIconScaleBox = self:Wnd("ItemIconScaleBox", UIWidgetBase)
  self._wtItemIconScaleBoxRotated = self:Wnd("ItemIconScaleBoxRotated", UIWidgetBase)
  self._wtItemIcon = self:Wnd("ItemIcon", UIImage)
  self._wtItemIconRotated = self:Wnd("ItemIconRotated", UIImage)
  self._wtSelectNum = self:Wnd("SelectNum", UITextBlock)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor")
  self.TipsHandle = nil
  self._operation = nil
  self._TipsUI = nil
  self._TipsUIId = nil
  self._TipsUIPlace = nil
  self._TipsUIPlaceId = nil
  self._TipsUIRotate = nil
  self._TipsUIRotateId = nil
  self._wtCanvasPanel = self:Wnd("CanvasPanel_3", UIWidgetBase)
  self._wtDescTipLine = self:Wnd("DescTipLine", UIImage)
  self._descTipDirection = 0
  self._shouldShowTipTypes = {}
  self._descTipLineSpan = 0
  registerSelf(self)
end

-- Original source @DragItemPreview.lua, lines 68-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:AddAllEvent]
DragItemPreview.AddAllEvent = function(self)
  self:RemoveAllEvent()
  if DFHD_LUA == 1 then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    if not self._keyRegister then
      self._keyRegister = inputMonitor:GetActionRegister()
    end
    self._keyRegister:AddKeyListener("R", self.OnToggleDragItemSpin, self)
  end
  self:AddLuaEvent(CommonWidgetConfig.Events.evtToggleDragItemSpin, self.OnToggleDragItemSpin, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnDragEnd, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnDragEnd, self)
  self._buttonMoveHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Add(self._OnDragMove, self)
end

-- Original source @DragItemPreview.lua, lines 83-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:RemoveAllEvent]
DragItemPreview.RemoveAllEvent = function(self)
  if DFHD_LUA == 1 then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    if not self._keyRegister then
      self._keyRegister = inputMonitor:GetActionRegister()
    end
    self._keyRegister:RemoveKeyListener("R")
  end
  self:RemoveAllLuaEvent()
  if self._buttonMoveHandle then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Remove(self._buttonMoveHandle)
    self._buttonMoveHandle = nil
  end
end

-- Original source @DragItemPreview.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:Destroy]
DragItemPreview.Destroy = function(self)
  loginfo("DragItemPreview:Destroy")
  self:RemoveDragTips()
end

-- Original source @DragItemPreview.lua, lines 103-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:_OnDragEnd]
DragItemPreview.OnDragEnd__L103_121 = function(self, curDragDropInfo, operation)
  if IsHD() then
    local navMgr = WidgetUtil.GetNavigationMgr()
    if self._usingFreeAnalogCursorStateChangedEventHandle then
      navMgr.OnUsingFreeAnalogCursorStateChanged:Remove(self._usingFreeAnalogCursorStateChangedEventHandle)
      self._usingFreeAnalogCursorStateChangedEventHandle = nil
    end
  end
  unregisterSelf(self)
  self:HideTips()
end

-- Original source @DragItemPreview.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:_OnDragMove]
DragItemPreview.OnDragMove = function(self, mouseEvent)
  self:RefreshDragDescTip()
end

-- Original source @DragItemPreview.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:RefreshHintTips]
DragItemPreview.RefreshHintTips = function(self)
end

-- Original source @DragItemPreview.lua, lines 132-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:SetItem]
DragItemPreview.SetItem = function(self, item, length, height, inOperation)
  if not item then
    return
  end
  self.item = item
  self.length = item.length * ItemConfig.DefaultItemViewSize
  self.height = item.width * ItemConfig.DefaultItemViewSize
  self.bRotated = item:IsRotated()
  self._operation = makeweak(inOperation)
  if IsHD() then
    local navMgr = WidgetUtil.GetNavigationMgr()
    if self._usingFreeAnalogCursorStateChangedEventHandle then
      navMgr.OnUsingFreeAnalogCursorStateChanged:Remove(self._usingFreeAnalogCursorStateChangedEventHandle)
      self._usingFreeAnalogCursorStateChangedEventHandle = nil
    end
    self._usingFreeAnalogCursorStateChangedEventHandle = navMgr.OnUsingFreeAnalogCursorStateChanged:Add(CreateCPlusCallBack(self._OnUsingFreeAnalogCursorStateChanged, self))
  end
  loginfo("DragItemPreview:SetItem", item.name, self.bRotated)
  self:RefreshView()
end

-- Original source @DragItemPreview.lua, lines 155-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:_OnUsingFreeAnalogCursorStateChanged]
DragItemPreview.OnUsingFreeAnalogCursorStateChanged = function(self, bIsEnable)
  if not IsHD() then
    return
  end
  self:RefreshView()
end

-- Original source @DragItemPreview.lua, lines 163-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:RefreshView]
DragItemPreview.RefreshView = function(self)
  local actualLength, actualHeight
  if not self.bRotated then
    actualLength, actualHeight = self.length, self.height
  else
    actualLength, actualHeight = self.height, self.length
  end
  self._wtSelectNum:Collapsed()
  if self._wtItemIcon.SetRotated then
    self._wtItemIcon:SetRotated(self.bRotated)
  end
  local RTIParamData = FRTIParamData()
  RTIParamData.bIsFoldedIcon = ItemOperaTool.CheckUseFoldedIcon(self.item, true)
  RuntimeIconTool.SetItemIcon(self.item, self._wtItemIcon, RTIParamData)
  local dynamicScale = self:GetDynamicScale()
  self._wtItemRoot:SetWidthOverride(actualLength * dynamicScale)
  self._wtItemRoot:SetHeightOverride(actualHeight * dynamicScale)
  local bShowHint = self.item and Server.QuestServer:IsSOLQuestItem(self.item.id, self.item.bindType)
  bShowHint = bShowHint or ItemBaseTool.IsContractItem(self.item)
  self._wtItemIcon:SetRenderOpacity(CommonWidgetConfig.DRAG_ITEM_RENDER_OPACITY)
  self:_SetPivotAndOffsetOnGamePad()
  self:AddOrSetDragTips()
  self:RefreshDragDescTip(true)
end

-- Original source @DragItemPreview.lua, lines 206-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:OnToggleDragItemSpin]
DragItemPreview.OnToggleDragItemSpin = function(self)
  self:SetRotation(not self.bRotated)
  DragItemPreview.EPostDragItemSpin:Invoke()
end

-- Original source @DragItemPreview.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:CheckCanRotate]
DragItemPreview.CheckCanRotate = function(self)
  return self.item and self.item.length ~= self.item.width
end

-- Original source @DragItemPreview.lua, lines 216-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:SetRotation]
DragItemPreview.SetRotation = function(self, bRotated)
  if self:CheckCanRotate() and self.bRotated ~= bRotated then
    self.bRotated = bRotated
    self:RefreshView()
  end
end

-- Original source @DragItemPreview.lua, lines 223-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:SetMultipleItems]
DragItemPreview.SetMultipleItems = function(self, SelectNum, Width, Height)
  self._wtSelectNum:SelfHitTestInvisible()
  self._wtSelectNum:SetText("x " .. SelectNum)
  local dynamicScale = self:GetDynamicScale()
  self._wtItemRoot:SetWidthOverride(Width * dynamicScale)
  self._wtItemRoot:SetHeightOverride(Height * dynamicScale)
end

-- Original source @DragItemPreview.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:SetRenderOpacity]
DragItemPreview.SetRenderOpacity = function(self, opacity)
  self._wtItemIcon:SetRenderOpacity(opacity)
end

-- Original source @DragItemPreview.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:GetItemRoot]
DragItemPreview.GetItemRoot = function(self)
  return self._wtItemRoot
end

-- Original source @DragItemPreview.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:GetTipsAnchor]
DragItemPreview.GetTipsAnchor = function(self)
  return self._wtDFTipsAnchor
end

-- Original source @DragItemPreview.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:ShowTips]
DragItemPreview.ShowTips = function(self, contents)
  self.TipsHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtDFTipsAnchor)
end

-- Original source @DragItemPreview.lua, lines 247-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:HideTips]
DragItemPreview.HideTips = function(self)
  if self.TipsHandle then
    Module.CommonTips:RemoveAssembledTips(self.TipsHandle, self._wtDFTipsAnchor)
    self.TipsHandle = nil
  end
end

-- Original source @DragItemPreview.lua, lines 259-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:_SetPivotAndOffsetOnGamePad]
DragItemPreview.SetPivotAndOffsetOnGamePad = function(self)
  if not IsHD() then
    return
  end
  if not self._operation then
    return
  end
  local operation = getfromweak(self._operation)
  if operation == nil then
    return
  end
  if WidgetUtil.IsGamepad() then
    if not WidgetUtil.IsUsingFreeAnalogCursor() then
      if operation ~= nil then
        if type(EDragPivot.TopLeft) == "number" then
          operation.Pivot = EDragPivot.TopLeft
        else
          operation.Pivot = 1
        end
        if self.item then
          local offsetX = -0.5 / self.item.length
          local offsetY = -0.5 / self.item.width
          if self.bRotated then
            operation.Offset = FVector2D(offsetY, offsetX)
          else
            operation.Offset = FVector2D(offsetX, offsetY)
          end
        end
      end
    elseif operation ~= nil then
      if type(EDragPivot.TopLeft) == "number" then
        operation.Pivot = EDragPivot.CenterCenter
      else
        operation.Pivot = 5
      end
      operation.Offset = FVector2D(0, 0)
    end
  elseif operation ~= nil then
    if type(EDragPivot.TopLeft) == "number" then
      operation.Pivot = EDragPivot.CenterCenter
    else
      operation.Pivot = 5
    end
    operation.Offset = FVector2D(0, 0)
  end
end

-- Original source @DragItemPreview.lua, lines 319-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:GetDynamicScale]
DragItemPreview.GetDynamicScale = function(self)
  local dynamicScale = 0
  if self.item.length > 2 or 2 < self.item.width then
    dynamicScale = DragItemPreview.LARGE_ITEM_SCALE
  else
    dynamicScale = DragItemPreview.SMALL_ITEM_SCALE
  end
  return dynamicScale
end

-- Original source @DragItemPreview.lua, lines 331-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:AddOrSetDragTips]
DragItemPreview.AddOrSetDragTips = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    self:RemoveDragTips()
    return
  end
  if not ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() and not ItemOperaTool.CheckIsDIYCabinetPanel() and not ItemOperaTool.CheckIsWeaponRackPanel() then
    self:RemoveDragTips()
    return
  end
  local bCanRotate = self.item.length ~= self.item.width
  local canvasSlot
  if self._TipsUI then
    canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._TipsUI)
    if not canvasSlot then
      logerror("DragItemPreview:self._TipsUI is valid but slot is nil")
      self:RemoveDragTips()
    end
  end
  local viewPanel = self:Wnd("CanvasPanel_340", UIWidgetBase)
  if not self._TipsUI then
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CommonKeyIconTips, viewPanel)
    self._TipsUI = getfromweak(weakUIIns)
    self._TipsUIId = instanceID
    self._TipsUI:AddSluaRef()
  end
  if self._TipsUI then
    self._TipsUI:Visible()
    canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._TipsUI)
    local TipsPanel
    if canvasSlot then
      canvasSlot:SetZOrder(6)
      TipsPanel = self._TipsUI:Wnd("DFVerticalBox_44", UIWidgetBase)
      local anchor = FAnchors()
      anchor.Minimum = FVector2D(1.0, 0.5)
      anchor.Maximum = FVector2D(1.0, 0.5)
      canvasSlot:SetAnchors(anchor)
      local margin = FMargin()
      margin.Left = 0
      margin.Right = 0
      margin.Top = 0
      margin.Bottom = 0
      canvasSlot:SetOffsets(margin)
      canvasSlot:SetAutoSize(true)
      canvasSlot:SetAlignment(FVector2D(0, 0.5))
    end
    if not WidgetUtil.IsStopSimulatedMouseDrag() and not self._TipsUIPlace then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailCommonKeyIconTipsItem, TipsPanel)
      self._TipsUIPlace = getfromweak(weakUIIns)
      self._TipsUIPlaceId = instanceID
      if self._TipsUIPlace then
        local locText = CommonWidgetConfig.Loc.DropItemStr
        self._TipsUIPlace:SetData("SimulateDropItem_Gamepad", locText)
        self._TipsUIPlace:Visible()
      end
    end
    if not self._TipsUIRotate then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailCommonKeyIconTipsItem, TipsPanel)
      self._TipsUIRotate = getfromweak(weakUIIns)
      self._TipsUIRotateId = instanceID
      if self._TipsUIRotate then
        local locText = CommonWidgetConfig.Loc.RotateItemStr
        self._TipsUIRotate:SetData("RotateItemOnDrag_Gamepad", locText)
        self._TipsUIRotate:Visible()
      end
    end
    if self._TipsUIRotate then
      if bCanRotate then
        self._TipsUIRotate:Visible()
      else
        self._TipsUIRotate:Collapsed()
      end
    end
  end
end

-- Original source @DragItemPreview.lua, lines 421-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:RemoveDragTips]
DragItemPreview.RemoveDragTips = function(self)
  if not IsHD() then
    return
  end
  if self._TipsUI then
    self._TipsUI:RemoveSluaRef()
  end
  Facade.UIManager:RemoveSubUI(self, UIName2ID.CommonKeyIconTips, self._TipsUIId)
  self._TipsUI = nil
  Facade.UIManager:RemoveSubUI(self, UIName2ID.ItemDetailCommonKeyIconTipsItem, self._TipsUIPlaceId)
  self._TipsUIPlace = nil
  Facade.UIManager:RemoveSubUI(self, UIName2ID.ItemDetailCommonKeyIconTipsItem, self._TipsUIRotateId)
  self._TipsUIRotate = nil
end

-- Original source @DragItemPreview.lua, lines 436-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:GetTipsUI]
DragItemPreview.GetTipsUI = function(self)
  return self._TipsUI
end

-- Original source @DragItemPreview.lua, lines 440-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:RefreshDragDescTip]
DragItemPreview.RefreshDragDescTip = function(self, bInit)
  bInit = setdefault(bInit, false)
  if bInit then
    self._descTipDirection = 0
    self._shouldShowTipTypes = {}
    if ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() then
      for _, tipType in ipairs(CommonWidgetConfig.DragDescTipTypeOrder) do
        if CommonWidgetLogic.ShouldShowDragDescTipItem(self.item, tipType) then
          table.insert(self._shouldShowTipTypes, tipType)
        end
      end
    end
  end
  if not table.isempty(self._shouldShowTipTypes) then
    local descTipUI = self:ShowDragDescTip()
    if bInit then
      local spanLevel = math.min(self.item.width, self.item.length)
      spanLevel = math.clamp(spanLevel, 1, #CommonWidgetConfig.DragDescTipSpanLevels)
      self._descTipLineSpan = CommonWidgetConfig.DragDescTipSpanLevels[spanLevel]
      self._wtDescTipLine.Slot:SetSize(FVector2D(self._descTipLineSpan * 1.414, 2))
      descTipUI:RefreshView(self.item, self._shouldShowTipTypes)
      self._wtDescTipLine:SetRenderOpacity(0)
      descTipUI:SetRenderOpacity(0)
      Timer.DelayCall(0, function()
        if not iscppvalid(descTipUI) then
          return
        end
        if not descTipUI.Slot then
          return
        end
        descTipUI:RefreshView(self.item, self._shouldShowTipTypes)
        descTipUI:PlayShowAnim()
        self:RefreshDescTipLayOut(descTipUI)
        descTipUI:SetRenderOpacity(1)
        self._wtDescTipLine:SetRenderOpacity(1)
      end)
    else
      self:RefreshDescTipLayOut(descTipUI)
    end
  elseif bInit then
    self:HideDragDescTip()
  end
end

-- Original source @DragItemPreview.lua, lines 488-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:RefreshDescTipLayOut]
DragItemPreview.RefreshDescTipLayOut = function(self, descTipUI)
  local oneRowSize = descTipUI:GetOneRowSize()
  local viewportGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(GetGameInstance())
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local selfCenterAbsPos = self:GetCachedGeometry():GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_CENTER_VECTOR)
  local leftBottomConnectPointBias = descTipUI:GetConnectPointBias(1)
  selfCenterAbsPos = viewportGeometry:AbsoluteToLocal(selfCenterAbsPos)
  local bXOverLimit = selfCenterAbsPos.X + self._descTipLineSpan + oneRowSize.X > viewportLocalSize.X - CommonWidgetConfig.DragDescTipMaxWidth
  local bYOverLimit = selfCenterAbsPos.Y - self._descTipLineSpan - leftBottomConnectPointBias.Y < 3 * oneRowSize.Y
  local oldDirection = self._descTipDirection
  if bXOverLimit and bYOverLimit then
    self._descTipDirection = 3
  elseif bXOverLimit then
    self._descTipDirection = 4
  elseif bYOverLimit then
    self._descTipDirection = 2
  else
    self._descTipDirection = 1
  end
  if oldDirection ~= self._descTipDirection then
    local tipLineXBias = self._descTipDirection <= 2 and self._descTipLineSpan or -self._descTipLineSpan
    local tipLineYBias = (self._descTipDirection == 1 or self._descTipDirection == 4) and -self._descTipLineSpan or self._descTipLineSpan
    local connectPointBias = descTipUI:GetConnectPointBias(self._descTipDirection)
    local commonAnchor = FAnchors()
    commonAnchor.Minimum = FVector2D(0.5, 0.5)
    commonAnchor.Maximum = FVector2D(0.5, 0.5)
    descTipUI.Slot:SetAnchors(commonAnchor)
    descTipUI.Slot:SetAlignment(FVector2D(0, 0))
    local centerBias = FVector2D(tipLineXBias - connectPointBias.X, tipLineYBias - connectPointBias.Y)
    descTipUI.Slot:SetPosition(centerBias)
    descTipUI:SetTipDirection(self._descTipDirection)
    if self._descTipDirection == 1 then
      self._wtDescTipLine:SetRenderTransformAngle(-45)
    elseif self._descTipDirection == 2 then
      self._wtDescTipLine:SetRenderTransformAngle(45)
    elseif self._descTipDirection == 3 then
      self._wtDescTipLine:SetRenderTransformAngle(135)
    elseif self._descTipDirection == 4 then
      self._wtDescTipLine:SetRenderTransformAngle(-135)
    end
  end
end

-- Original source @DragItemPreview.lua, lines 533-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:ShowDragDescTip]
DragItemPreview.ShowDragDescTip = function(self)
  self._wtDescTipLine:SelfHitTestInvisible()
  local children = self._wtCanvasPanel:GetAllChildren()
  for _, child in ipairs(children) do
    if child._cname == "CommonDragDescTip" then
      child:SelfHitTestInvisible()
      return child
    end
  end
  local descTipUI = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.CommonDragDescTip)
  self._wtCanvasPanel:AddChild(descTipUI)
  descTipUI.Slot:SetAutoSize(true)
  return descTipUI
end

-- Original source @DragItemPreview.lua, lines 549-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.DragItemPreview][string:HideDragDescTip]
DragItemPreview.HideDragDescTip = function(self)
  self._wtDescTipLine:Collapsed()
  local children = self._wtCanvasPanel:GetAllChildren()
  for _, child in ipairs(children) do
    if child._cname == "CommonDragDescTip" then
      child:Collapsed()
      break
    end
  end
end

return DragItemPreview
