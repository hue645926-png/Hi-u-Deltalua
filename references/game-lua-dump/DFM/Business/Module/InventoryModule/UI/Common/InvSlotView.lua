-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.InvSlotView
-- Debug sources: @InvSlotView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InvSlotView = {}

-- Original source @InvSlotView.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SingleFrameTask_RemoveItem].<upvalue:log>
InvSlotView.SingleFrameTask_RemoveItem = function(...)
  loginfo("[InvSlotView]", ...)
end

-- Original source @InvSlotView.lua, lines 84-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:Ctor]
InvSlotView.Ctor = function(self)
  self._slotLength = 0
  self._slotHeight = 0
  self._bAdaptiveHeight = false
  self._extraLength = 0
  self._extraHeight = 0
  self._extraCellHeight = 0
  self:SetSlotMaxPreviewSize(0, 0)
  self._fItemViewPostRefreshFunc = nil
  self._fSelfPostRefreshFunc = nil
  self.bIsInKeyChainManager = false
  self._allItemViews = {}
  self._itemToTask = {}
  self._bBgGridDirty = false
  self._NeedRefresh = false
  self._updateFrame = -1
  self._itemUnitLength = ItemConfig.DefaultItemViewSize
  self._bInPoor = true
  self.frameTaskMapping = {}
  self._cellsContainer = self:Wnd("CellContainer", UIWidgetBase)
  self._canvasPanel = self:Wnd("DFCanvasPanel_311", UIWidgetBase)
  self._slotSizeBox = self:Wnd("SlotSizeBox", UIWidgetBase)
  self.bUseGlobalPool = InvSlotView.USE_GLOBAL_POOL
  self._innerItemViewPool = ObjectPool.Create(self.CreateItemView, self)
  self._bCustomWarehouseIVFromPool = false
  self._fObtainCustomWarehouseIVFromPool = nil
  self._fFreeWarehouseIVToPool = nil
  self._fGetIsItemFiltered = nil
  self._interactiveConfig = nil
  self._bItemShowDoubleClickHint = nil
  self._multiTilingImgs = {}
  self._multilOutlineImgs = {}
  self._multiMaskImgs = {}
  self._greyMaskInsID = nil
  self._mezzanineInsID = nil
  self._bossMezzanineInsID = nil
  self._greyMask = nil
  self._getScrollBoxHeightHandle = nil
  self:SetSlotMaxPreviewSize(0, 0)
  Module.CommonWidget:SetItemViewMode(CommonWidgetConfig.EIVItemViewMode.CommonSlotItemView)
  self._bindScrollBox = nil
  self._boxHeight = 0
  self._remainTryGetScrollBoxHeightTimes = InventoryConfig.DefaultRemainTryGetScrollBoxHeightTimes
  self._cachedScrollOffset = nil
  self._cachedSlotHeight = nil
  self._bRefreshAllItemView = false
  self._timeToRemoveTick = 0
  self._lastPrintLogTime = 0
  self.numFramesGapToTick = 3
  self.frameIdxOfGap = 0
  if IsHD() then
    self:SetCppValue("bHandleClick", false)
  else
    self:SetCppValue("bHandleClick", true)
  end
  self.itemSlot = Server.InventoryServer:GetSlot(ESlotType.None)
  self._subSlotId = ItemConfig.DEFAULT_SLOT_SPACE_INDEX
  self._highlightMode = InvSlotView.EHighlightMode.None
  self._filterMode = eDepositSortClass.none
  self._bPlayGuideHighlightForItemMove = false
  self._bHasPrecreateDone = false
  self.bConditionalHide = false
  self.slotSpaceUpdateCount = -1
  self._wtHighlights = {}
  self._DoubleHighLightItemViews = setmetatable({}, weakmeta)
  self._hNavigationChangedFocus = nil
  if IsHD() then
    self._allBlankItem = {}
    self._allBlankItemInsID = {}
    self._firstRowBlankItem = {}
    self._firstRowBlankItemInsID = {}
    self._LastNavBlankItem = {}
    self._LastNavBlankItemInsID = {}
    self._NavBlankItem = {}
    self._NavBlankItemInsID = {}
    self.bShownMask = false
  end
  self:AddLuaEvent(Server.LootingServer.Events.evtLootObjInitData, self._OnLootObjInitData, self)
end

-- Original source @InvSlotView.lua, lines 225-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:BindScrollBox_Base]
InvSlotView.BindScrollBox_Base = function(self, scrollBox)
  if self._bindScrollBox ~= scrollBox then
    if self._bindScrollBox then
      self._bindScrollBox.OnUserScrolled:Remove(self.OnSlotScroll, self)
      self._bindScrollBox.OnScrollEnd:Remove(self.OnScrollEnd, self)
    end
    self._bindScrollBox = scrollBox
    if self._bindScrollBox then
      self._bindScrollBox.OnUserScrolled:Add(self.OnSlotScroll, self)
      self._bindScrollBox.OnScrollEnd:Add(self.OnScrollEnd, self)
    end
  end
end

-- Original source @InvSlotView.lua, lines 239-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:UnBindScrollBox]
InvSlotView.UnBindScrollBox = function(self)
  if self._bindScrollBox then
    self._bindScrollBox.OnUserScrolled:Remove(self.OnSlotScroll, self)
    self._bindScrollBox.OnScrollEnd:Remove(self.OnScrollEnd, self)
  end
  self._bindScrollBox = nil
end

-- Original source @InvSlotView.lua, lines 247-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetScrollDestOffset]
InvSlotView.GetScrollDestOffset = function(self, loc)
  if not loc then
    return nil
  end
  if not self._bindScrollBox then
    return nil
  end
  local curOffset = self._bindScrollBox:GetScrollOffset()
  local _, Y = self.itemSlot:GetAbsLocation(loc.SubIndex, loc.X, loc.Y)
  local top = Y
  local bottom = Y + loc.Height * ItemConfig.DefaultItemViewSize
  local viewportTop, viewportBottom = self:GetShowRange(nil, 0)
  local destOffset = curOffset
  if bottom > viewportBottom then
    destOffset = curOffset + bottom - viewportBottom
  end
  if top < viewportTop then
    destOffset = curOffset + top - viewportTop
  end
  local maxOffset = self._bindScrollBox:GetScrollOffsetOfEnd()
  destOffset = math.clamp(destOffset, 0, maxOffset)
  return destOffset
end

-- Original source @InvSlotView.lua, lines 276-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ScrollToItem]
InvSlotView.ScrollToItem = function(self, item, forced, bHighlightItem, bTotalInView)
  forced = setdefault(forced, false)
  bTotalInView = setdefault(bTotalInView, true)
  if not self:IsInRecycleMode() then
    return
  end
  if self:GetViewByItem(item) and not forced then
    return
  end
  local itemLocation = self:GetItemLocation(item)
  if not itemLocation then
    return
  end
  if self:CheckLocInViewport(itemLocation, bTotalInView) then
    return
  end
  local destOffset = self:GetScrollDestOffset(itemLocation)
  self:OnSlotScroll(destOffset)
  self._bindScrollBox:EndInertialScrolling()
  self._bindScrollBox:SetScrollOffset(destOffset)
  local newItemView = self:GetViewByItem(item)
  if newItemView then
    self._onScrollEndHandle = self._bindScrollBox.OnScrollEnd:Add(function()
      newItemView:HighlightItem()
      if self._onScrollEndHandle then
        self._bindScrollBox.OnScrollEnd:Remove(self._onScrollEndHandle)
        self._onScrollEndHandle = nil
      end
    end)
  end
end

-- Original source @InvSlotView.lua, lines 314-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RefreshView]
InvSlotView.RefreshView = function(self)
  self._NeedRefresh = true
  self._bBgGridDirty = true
  self:_InternalRefreshView()
end

-- Original source @InvSlotView.lua, lines 325-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RefreshBgGrid]
InvSlotView.RefreshBgGrid = function(self)
  self._bBgGridDirty = true
  self:_InternalRefreshView()
end

-- Original source @InvSlotView.lua, lines 331-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:StopRefreshView]
InvSlotView.StopRefreshView = function(self)
  self._NeedRefresh = false
  self._bBgGridDirty = false
end

-- Original source @InvSlotView.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:IsWaitingRefresh]
InvSlotView.IsWaitingRefresh = function(self)
  return self._NeedRefresh or self._bBgGridDirty
end

-- Original source @InvSlotView.lua, lines 340-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetItemInteractive]
InvSlotView.SetItemInteractive = function(self, interactiveConfig)
  self._interactiveConfig = interactiveConfig
  for item, itemView in pairs(self._allItemViews) do
    itemView:SyncSlotParentInteractive()
  end
end

-- Original source @InvSlotView.lua, lines 348-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetItemInteractive]
InvSlotView.GetItemInteractive = function(self)
  return self._interactiveConfig
end

-- Original source @InvSlotView.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetItemShowDoubleClickHint]
InvSlotView.GetItemShowDoubleClickHint = function(self)
  return self._bItemShowDoubleClickHint
end

-- Original source @InvSlotView.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetItemShowDoubleClickHint]
InvSlotView.SetItemShowDoubleClickHint = function(self, bItemShowDoubleClickHint)
  self._bItemShowDoubleClickHint = bItemShowDoubleClickHint
end

-- Original source @InvSlotView.lua, lines 359-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetCustomItemMaskLogic]
InvSlotView.SetCustomItemMaskLogic = function(self, fGetIsItemFiltered)
  self._fGetIsItemFiltered = fGetIsItemFiltered
end

-- Original source @InvSlotView.lua, lines 363-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetCustomItemMaskLogic]
InvSlotView.GetCustomItemMaskLogic = function(self)
  return self._fGetIsItemFiltered
end

-- Original source @InvSlotView.lua, lines 367-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:BindSelfPostRefreshFunc]
InvSlotView.BindSelfPostRefreshFunc = function(self, fPostRefreshFunc)
  self._fSelfPostRefreshFunc = fPostRefreshFunc
end

-- Original source @InvSlotView.lua, lines 371-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:BindItemViewPostRefreshFunc]
InvSlotView.BindItemViewPostRefreshFunc = function(self, fPostRefreshFunc)
  self._fItemViewPostRefreshFunc = fPostRefreshFunc
end

-- Original source @InvSlotView.lua, lines 375-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetSlotMinHeight]
InvSlotView.SetSlotMinHeight = function(self, minHeight)
  self._slotMinHeight = minHeight
end

-- Original source @InvSlotView.lua, lines 379-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetAllItemViews]
InvSlotView.GetAllItemViews = function(self)
  return self._allItemViews
end

-- Original source @InvSlotView.lua, lines 385-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetViewByItem]
InvSlotView.GetViewByItem = function(self, item)
  return self._allItemViews[item]
end

-- Original source @InvSlotView.lua, lines 389-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetViewByGID]
InvSlotView.GetViewByGID = function(self, gid)
  for item, view in pairs(self._allItemViews) do
    if item.gid == gid then
      return view
    end
  end
  return nil
end

-- Original source @InvSlotView.lua, lines 400-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:HasContainViewOfItem]
InvSlotView.HasContainViewOfItem = function(self, item)
  return self:GetViewByItem(item) ~= nil
end

-- Original source @InvSlotView.lua, lines 404-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetSlotMaxPreviewSize]
InvSlotView.SetSlotMaxPreviewSize = function(self, length, height)
  self._showContainerGridLength = length or 0
  self._showContainerGridHeight = height or 0
  self._showContainerGrid = self._showContainerGridLength > 0 or 0 < self._showContainerGridHeight
end

-- Original source @InvSlotView.lua, lines 410-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ShowGreyMask]
InvSlotView.ShowGreyMask = function(self, bShow, bInteractive)
  if bShow then
    local greyMask = self:_GetGreyMask(true)
    if ItemOperaTool.CheckRunWarehouseLogic() and not bInteractive then
      greyMask:Visible()
    else
      greyMask:HitTestInvisible()
    end
  else
    local greyMask = self:_GetGreyMask()
    if greyMask then
      greyMask:Collapsed()
    end
  end
end

-- Original source @InvSlotView.lua, lines 435-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnClose_Base]
InvSlotView.OnClose_Base = function(self)
  if self._maskTex then
    ULuaExtension.DeleteTransientTexture(self._maskTex)
    self._maskTex = nil
  end
  if self._bindScrollBox then
    self._bindScrollBox.OnUserScrolled:Remove(self.OnSlotScroll, self)
    self._bindScrollBox.OnScrollEnd:Remove(self.OnScrollEnd, self)
    self._bindScrollBox = nil
  end
  self._greyMask = nil
  self._greyMaskInsID = nil
end

-- Original source @InvSlotView.lua, lines 449-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnShow_Base]
InvSlotView.OnShow_Base = function(self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtScrollBoxStartScroll, self._OnScrollBoxStartScroll, self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
end

-- Original source @InvSlotView.lua, lines 454-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnHide_Base]
InvSlotView.OnHide_Base = function(self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Remove(self._OnNotifyResolutionResized, self)
  self._remainTryGetScrollBoxHeightTimes = InventoryConfig.DefaultRemainTryGetScrollBoxHeightTimes
  self:CancelGetScrollBoxHeight()
  if self:IsInRecycleMode() then
    Module.Inventory.Field.scrollBoxToScrollItem[self._bindScrollBox] = nil
  end
  for _, itemView in pairs(self._allItemViews) do
    if itemView.Slot then
      itemView.Slot:SetZOrder(InvSlotView.ItemZOrder)
    end
  end
  self._cachedScrollOffset = nil
  LuaTickController:Get():RemoveTick(self)
  self._timeToRemoveTick = 0
end

-- Original source @InvSlotView.lua, lines 471-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_InternalRefreshView]
InvSlotView.InternalRefreshView = function(self)
  self._slotSizeBox:SelfHitTestInvisible()
  if self._bBgGridDirty then
    self._bBgGridDirty = false
    self:_UpdateBgTexData()
  end
  if self._NeedRefresh then
    self._NeedRefresh = false
    self:InternalRefreshView()
    if IsHD() then
      self:RefreshBlankItem()
    end
  end
end

-- Original source @InvSlotView.lua, lines 497-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CreateMaskTex]
InvSlotView.CreateMaskTex = function(self, length, height)
  if self._maskTex then
    ULuaExtension.DeleteTransientTexture(self._maskTex)
    self._maskTex = nil
  end
  if 0 < length and 0 < height then
    self._maskTex = ULuaExtension.CreateTransientTexture(length, height)
  end
  return self._maskTex
end

-- Original source @InvSlotView.lua, lines 509-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_UpdateBgTexData_Base]
InvSlotView.UpdateBgTexData_Base = function(self)
  local length, height = self:_GetSlotSize()
  if self:IsAdaptiveHeight() then
    height = self:GetAdaptiveHeight()
  end
  for _, tilingImg in ipairs(self._multiTilingImgs) do
    tilingImg:Collapsed()
  end
  for _, outlineImg in ipairs(self._multilOutlineImgs) do
    outlineImg:Collapsed()
  end
  local absX = ItemConfig.DefaultSlotSpaceHalfPadding
  local absY = ItemConfig.DefaultSlotSpaceHalfPadding
  loginfo("InvSlotView:_UpdateBgTexData_Base", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, absX, absY, length, height)
  local tilingImg = self._multiTilingImgs[1]
  tilingImg = tilingImg or self:_CreateTilingImg()
  self:_SetTilingImg(tilingImg, absX, absY, length, height)
  local outlineImg = self._multilOutlineImgs[1]
  outlineImg = outlineImg or self:_CreateOutlineImg()
  self:_SetOutlineImg(outlineImg, absX, absY, length, height)
end

-- Original source @InvSlotView.lua, lines 540-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CreateTilingImg]
InvSlotView.CreateTilingImg = function(self)
  local tilingImg = UDFImage()
  tilingImg:SetBrushFromMaterial(self.TilingMaterial, false)
  self._cellsContainer:AddChild(tilingImg)
  self._multiTilingImgs[#self._multiTilingImgs + 1] = tilingImg
  return tilingImg
end

-- Original source @InvSlotView.lua, lines 549-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_SetTilingImg]
InvSlotView.SetTilingImg = function(self, tilingImg, absX, absY, length, height)
  tilingImg:SelfHitTestInvisible()
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(tilingImg)
  canvasSlot:SetZOrder(InvSlotView.BackgroundZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height) * ItemConfig.DefaultItemViewSize)
  local tilingMaterial = tilingImg:GetDynamicMaterial()
  local margin = 0.01
  tilingMaterial:SetScalarParameterValue("MultiplierX", length + margin)
  tilingMaterial:SetScalarParameterValue("MultiplierY", height + margin)
end

-- Original source @InvSlotView.lua, lines 563-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CreateOutlineImg]
InvSlotView.CreateOutlineImg = function(self)
  local outlineImg = USplineAreaWidget()
  self._cellsContainer:AddChild(outlineImg)
  self._multilOutlineImgs[#self._multilOutlineImgs + 1] = outlineImg
  return outlineImg
end

-- Original source @InvSlotView.lua, lines 571-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_SetOutlineImg]
InvSlotView.SetOutlineImg = function(self, outlineImg, absX, absY, length, height)
  outlineImg:SelfHitTestInvisible()
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(outlineImg)
  canvasSlot:SetZOrder(InvSlotView.OutlineZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height) * ItemConfig.DefaultItemViewSize)
  ULuaExtension.InitSplineAreaWidgetForSlotView(outlineImg, InvSlotView.SPLINE_THICKNESS, InvSlotView.SPLINE_COLOR)
end

-- Original source @InvSlotView.lua, lines 582-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CreateMaskImg]
InvSlotView.CreateMaskImg = function(self)
  local maskImg = UDFImage()
  maskImg:SetBrushFromTexture(self.MaskMaterial, false)
  maskImg:SetBrushTiling(3)
  self._cellsContainer:AddChild(maskImg)
  self._multiMaskImgs[#self._multiMaskImgs + 1] = maskImg
  return maskImg
end

-- Original source @InvSlotView.lua, lines 592-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_SetMaskImg]
InvSlotView.SetMaskImg = function(self, maskImg, absX, absY, length, height)
  maskImg:Visible()
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(maskImg)
  canvasSlot:SetZOrder(InvSlotView.MaskZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height) * ItemConfig.DefaultItemViewSize)
end

-- Original source @InvSlotView.lua, lines 601-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ShowMask_Base]
InvSlotView.ShowMask_Base = function(self, bShow)
  for _, maskImg in ipairs(self._multiMaskImgs) do
    maskImg:Collapsed()
  end
  if not bShow then
    return
  end
  local length, height = self:_GetSlotSize()
  if self:IsAdaptiveHeight() then
    height = self:GetAdaptiveHeight()
  end
  local absX = ItemConfig.DefaultSlotSpaceHalfPadding
  local absY = ItemConfig.DefaultSlotSpaceHalfPadding
  local maskImg = self._multiMaskImgs[1]
  maskImg = maskImg or self:_CreateMaskImg()
  self:_SetMaskImg(maskImg, absX, absY, length, height)
end

-- Original source @InvSlotView.lua, lines 623-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetGreyMask]
InvSlotView.GetGreyMask = function(self, bCreateIfNotExist)
  bCreateIfNotExist = setdefault(bCreateIfNotExist, false)
  if isvalid(self._greyMask) then
    return self._greyMask
  end
  if bCreateIfNotExist then
    local weakIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.IVGreyMask, self._cellsContainer, self._greyMaskInsID)
    local greyMask = getfromweak(weakIns)
    self._greyMask = greyMask
    self._greyMaskInsID = instanceId
    if greyMask then
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(greyMask)
      if canvasSlot then
        local padding = ItemConfig.DefaultSlotSpaceHalfPadding
        local margin = FMargin(padding, padding, padding, padding)
        local commonAnchor = FAnchors()
        commonAnchor.Minimum = FVector2D(0, 0)
        commonAnchor.Maximum = FVector2D(1, 1)
        canvasSlot:SetAnchors(commonAnchor)
        canvasSlot:SetZOrder(InvSlotView.MaskZOrder)
        canvasSlot:SetOffsets(margin)
      end
      return greyMask
    end
  end
end

-- Original source @InvSlotView.lua, lines 653-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetSlotSize_Base]
InvSlotView.GetSlotSize_Base = function(self)
  return self._slotLength, self._slotHeight
end

-- Original source @InvSlotView.lua, lines 657-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetShowSize]
InvSlotView.GetShowSize = function(self)
  local length, height = self:_GetSlotSize()
  if self:IsAdaptiveHeight() then
    height = self:GetAdaptiveHeight()
  else
  end
  if self._slotMinHeight then
    height = math.max(height, self._slotMinHeight)
  end
  if self._showContainerGrid then
    length = math.max(length, self._showContainerGridLength)
    height = math.max(height, self._showContainerGridHeight)
  end
  return length, height
end

-- Original source @InvSlotView.lua, lines 678-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetViewSize_Base]
InvSlotView.GetViewSize_Base = function(self, length, height)
  local targetLength, targetHeight = self:_GetSlotSize()
  targetLength = length or targetLength
  targetHeight = height or targetHeight
  if self._showContainerGridLength then
    targetLength = math.max(targetLength, self._showContainerGridLength)
    targetHeight = math.max(targetHeight, self._showContainerGridHeight)
  end
  local finalLength = targetLength * self._itemUnitLength + ItemConfig.DefaultSlotSpaceHalfPadding * 2
  local finalHeight = (self._extraCellHeight + targetHeight) * self._itemUnitLength + ItemConfig.DefaultSlotSpaceHalfPadding * 2
  if self._bindScrollBox then
    finalLength = finalLength + InvSlotView.DEFAULT_EXTRA_PADDING * 2
    finalHeight = finalHeight + InvSlotView.DEFAULT_EXTRA_PADDING
  end
  finalLength = finalLength + self._extraLength
  finalHeight = finalHeight + self._extraHeight
  return finalLength, finalHeight
end

-- Original source @InvSlotView.lua, lines 703-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ClearChildren]
InvSlotView.ClearChildren = function(self)
  local allShowItems = table.keys(self._allItemViews)
  for _, item in ipairs(allShowItems) do
    self:RemoveItem(item)
  end
end

-- Original source @InvSlotView.lua, lines 710-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RemoveOutOfDateItemView]
InvSlotView.RemoveOutOfDateItemView = function(self)
  local allShowItems = table.keys(self._allItemViews)
  for _, item in ipairs(allShowItems) do
    if not item.InSlot or item.InSlot ~= self.itemSlot then
      self:RemoveItem(item)
    elseif ItemOperaTool.CheckRunWarehouseLogic() and self.itemSlot.SlotType ~= nil and self.itemSlot.SlotType == ESlotType.KeyChainContainer then
      local itemLoc = item.InSlot and item.InSlot:GetItemLocation(item)
      if itemLoc and self:GetSubSlotId() ~= itemLoc.SubIndex then
        self:RemoveItem(item)
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 724-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RemoveItemView]
InvSlotView.RemoveItemView = function(self, itemWidget)
  self._bBgGridDirty = true
  self:FreeItemView(itemWidget)
end

-- Original source @InvSlotView.lua, lines 730-774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:InternalRefreshView]
InvSlotView.InternalRefreshView__L730_774 = function(self)
  if self:IsInRecycleMode() then
    self:RemoveOutOfDateItemView()
    self:ResetSlotGridCell()
    self._bRefreshAllItemView = true
    if self.itemSlot:IsDepositorySlot() then
      self._bindScrollBox:ScrollToStart()
      self:OnSlotScroll(0)
    else
      self:OnSlotScroll()
    end
    if self._fSelfPostRefreshFunc then
      self._fSelfPostRefreshFunc(self)
    end
    return
  end
  if InvSlotView.FORCE_USE_FRAMING or not ItemOperaTool.CheckRunWarehouseLogic() then
    self:InternalRefreshView_Optimized()
    return
  end
  self:ClearChildren()
  self:ResetSlotGridCell()
  local allItems = self:GetAllItems()
  local allItemsPos = self:GetItemsPosition()
  local posInfo
  for _, item in ipairs(allItems) do
    posInfo = allItemsPos[item.instanceId]
    if posInfo then
      self:AddItem(item, posInfo, posInfo.bRotated)
      posInfo = nil
    else
    end
  end
  if self._fSelfPostRefreshFunc then
    self._fSelfPostRefreshFunc(self)
  end
end

-- Original source @InvSlotView.lua, lines 779-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:InternalRefreshView_Optimized]
InvSlotView.InternalRefreshView_Optimized = function(self)
  self:ResetSlotGridCell()
  local tempAllItems = Facade.LocalTObjectAllocerManager:Relloc()
  self:GetAllItems(tempAllItems)
  local allItemViews = self:GetAllItemViews()
  for _, itemView in pairs(allItemViews) do
    if not self.itemSlot:HasItem(itemView.item) and itemView.Collapsed then
      itemView:Collapsed()
    end
  end
  local newItems = {}
  for _, item in ipairs(tempAllItems) do
    self:DispatchIVFrameTask(item, true, false)
    newItems[item] = true
  end
  for item, view in pairs(allItemViews) do
    if not newItems[item] then
      self:DispatchIVFrameTask(item, false)
    end
  end
  Facade.LocalTObjectAllocerManager:Free(tempAllItems)
  Facade.LuaFramingManager:RegisterFrameTask(self.SingleFrameTask_PostRefresh, self)
end

-- Original source @InvSlotView.lua, lines 810-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:DispatchIVFrameTask]
InvSlotView.DispatchIVFrameTask = function(self, item, bAddOrRemove, bHighlight, bNeedScrollTo)
  bHighlight = setdefault(bHighlight, false)
  bNeedScrollTo = setdefault(bNeedScrollTo, false)
  if not item then
    return
  end
  local fTaskCallback, param
  if bAddOrRemove then
    fTaskCallback = self.SingleFrameTask_AddItem
    param = {
      item,
      bHighlight,
      bNeedScrollTo
    }
  else
    fTaskCallback = self.SingleFrameTask_RemoveItem
    param = {item}
  end
  local oldTaskId = self.frameTaskMapping[item]
  if oldTaskId then
    local oldTask = Facade.LuaFramingManager:GetFrameTask(oldTaskId)
    if oldTask and not oldTask[8] then
      if oldTask[1] ~= fTaskCallback then
        oldTask[1] = fTaskCallback
        oldTask[3] = param
      elseif oldTask[3][2] ~= param[2] or oldTask[3][3] ~= param[3] then
        param[2] = oldTask[3][2] or param[2]
        param[3] = oldTask[3][3] or param[3]
        oldTask[3] = param
      end
      if InvSlotView.ENABLE_FRAMING_LOG then
        local loc = self.itemSlot:GetItemLocation(item)
        if loc then
          log("[SlotView Framing]DispatchIVFrameTask add item to old task", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, item.name, item.instanceId, loc.X, loc.Y, loc.SubIndex, bAddOrRemove, bHighlight, bNeedScrollTo)
        else
          log("[SlotView Framing]DispatchIVFrameTask add item to old task", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, item.name, item.instanceId, bAddOrRemove, bHighlight, bNeedScrollTo)
        end
      end
      return
    end
  end
  local newTaskId = Facade.LuaFramingManager:RegisterFrameTask(fTaskCallback, self, param)
  if InvSlotView.ENABLE_FRAMING_LOG then
    local loc = self.itemSlot:GetItemLocation(item)
    if loc then
      log("[SlotView Framing]DispatchIVFrameTask add item to new task", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, item.name, item.instanceId, loc.X, loc.Y, loc.SubIndex, bAddOrRemove, bHighlight, bNeedScrollTo)
    else
      log("[SlotView Framing]DispatchIVFrameTask add item to old task", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, item.name, item.instanceId, bAddOrRemove, bHighlight, bNeedScrollTo)
    end
  end
  self.frameTaskMapping[item] = newTaskId
  if self:IsInRecycleMode() and bAddOrRemove and bNeedScrollTo then
    Module.Inventory.Field.scrollBoxToScrollItem[self._bindScrollBox] = item
  end
end

-- Original source @InvSlotView.lua, lines 866-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:MarkIVFrameTaskDone]
InvSlotView.MarkIVFrameTaskDone = function(self, item)
  if item then
    self.frameTaskMapping[item] = nil
  end
end

-- Original source @InvSlotView.lua, lines 873-960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SingleFrameTask_AddItem]
InvSlotView.SingleFrameTask_AddItem = function(self, item, bHighlight, bNeedScrollTo)
  local location = item and self:GetItemLocation(item)
  if item and location and (not self._bShowSub or location.SubIndex == self:GetSubSlotId()) then
    if InvSlotView.ENABLE_FRAMING_LOG then
      log("[SlotView Framing]SingleFrameTask_AddItem", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, item.name, item.gid, bHighlight, bNeedScrollTo, location.X, location.Y, location.SubIndex)
    end
    local itemView = self:GetViewByItem(item)
    if itemView then
      if iscppvalid(itemView) then
        local x0, y0, length, height = self:GetAbsPosAndSizeByItem(item)
        if bHighlight and item:GetLastModifyReason() == EItemInfoUpdatedReason.Location and self:CheckItemViewPosAndSizeAlreadyCorrect(itemView, x0, y0, length, height) then
          bHighlight = false
        end
        self:SetViewByAbsPos(itemView, x0, y0, length, height)
        itemView:Visible()
        itemView:InitItem(item)
        self:_CheckItemCustomRefresh(itemView)
      else
        logerror(string.format("InvSlotView:SingleFrameTask_AddItem itemView(%s) not valid, which doesn't make sense.", itemView))
        itemView = self:AddItem(item, location, location.bRotated)
      end
    else
      itemView = self:AddItem(item, location, location.bRotated)
    end
    if bHighlight then
      if bNeedScrollTo and self:IsInRecycleMode() then
        if self:CheckLocInViewport(location, true) then
          self:PlayHighlightForItem(itemView)
        else
          Timer.DelayCall(CommonWidgetConfig.HIGHLIGHT_ITEM_INTERVAL, function()
            self:PlayHighlightForItem(itemView)
          end, self)
        end
        self._bindScrollBox:EndInertialScrolling()
        if IsHD() and not InventoryNavManager.bEnableScrollToItem then
          InventoryNavManager.bEnableScrollToItem = true
          return
        end
        self._bindScrollBox:ScrollWidgetIntoView(itemView, true, EDescendantScrollDestination.IntoView)
        CommonWidgetConfig.Events.evtScrollBoxStartScroll:Invoke(self._bindScrollBox)
      else
        self:PlayHighlightForItem(itemView)
      end
    elseif bNeedScrollTo and self._bindScrollBox then
      self._bindScrollBox:EndInertialScrolling()
      if IsHD() and not InventoryNavManager.bEnableScrollToItem then
        InventoryNavManager.bEnableScrollToItem = true
        return
      end
      self._bindScrollBox:ScrollWidgetIntoView(itemView, true, EDescendantScrollDestination.IntoView)
      CommonWidgetConfig.Events.evtScrollBoxStartScroll:Invoke(self._bindScrollBox)
    end
    local bInKeyChainManagement = Module.Inventory and Module.Inventory.CheckIsInKeyChainManagement and Module.Inventory:CheckIsInKeyChainManagement() or false
    local bCanAutoFocus = not bInKeyChainManagement or self.bIsInKeyChainManager == true
    local bBlockAutoFocusByAutoLootAndDetailPop = Module.Looting and Module.Looting.IsInAutoLootState and Module.Looting:IsInAutoLootState() and Module.ItemDetail and Module.ItemDetail.GetPopCount and Module.ItemDetail:GetPopCount() > 0
    if IsHD() and bCanAutoFocus and not bBlockAutoFocusByAutoLootAndDetailPop and Module.CommonWidget:IsInTryFocusItemView() == true and itemView ~= nil then
      do
        local bCanTryToFocusItemView = Module.CommonWidget:CheckCanTryFocusItemView()
        if bCanTryToFocusItemView == true then
          local curSelecteSwapItem = Module.CommonWidget:GetWaitToFocusItem()
          if curSelecteSwapItem == item and itemView.SetFocus then
            local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
            WidgetUtil.SetUserFocusToWidget(itemView, true)
            Module.CommonWidget:StopFocusItemView()
          end
        else
          Module.CommonWidget:StopFocusItemView()
        end
      end
    end
  end
  self:MarkIVFrameTaskDone(item)
end

-- Original source @InvSlotView.lua, lines 963-972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SingleFrameTask_RemoveItem]
InvSlotView.SingleFrameTask_RemoveItem__L963_972 = function(self, item)
  self._itemToTask[item] = nil
  if InvSlotView.ENABLE_FRAMING_LOG then
    log("[SlotView Framing]SingleFrameTask_RemoveItem", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, item.name, item.gid)
  end
  self:RemoveItem(item)
  self:MarkIVFrameTaskDone(item)
end

-- Original source @InvSlotView.lua, lines 974-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SingleFrameTask_PostRefresh]
InvSlotView.SingleFrameTask_PostRefresh = function(self)
  if self._fSelfPostRefreshFunc then
    self._fSelfPostRefreshFunc(self)
  end
end

-- Original source @InvSlotView.lua, lines 985-998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ConditionalUpdateWhenItemDrag_Base]
InvSlotView.ConditionalUpdateWhenItemDrag_Base = function(self, item, bDragStart, bShowFailAnim)
  if item then
    local itemLocation = self:GetItemLocation(item)
    local itemView = self:GetViewByItem(item)
    if itemLocation and itemView and not bDragStart then
      itemView:Visible()
      if bShowFailAnim then
        itemView:HighlightItem()
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 1000-1005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetExtraPadding]
InvSlotView.SetExtraPadding = function(self, extraLength, extraHeight)
  extraLength = extraLength or InvSlotView.DEFAULT_EXTRA_PADDING * 2
  extraHeight = extraHeight or 0
  self._extraLength = extraLength
  self._extraHeight = extraHeight
end

-- Original source @InvSlotView.lua, lines 1007-1009.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetExtraCellHeight]
InvSlotView.SetExtraCellHeight = function(self, extraHeight)
  self._extraCellHeight = extraHeight
end

-- Original source @InvSlotView.lua, lines 1011-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetSlotSize]
InvSlotView.SetSlotSize = function(self, length, height)
  local finalLength, finalHeight = self:_GetViewSize(length, height)
  self._slotSizeBox:SetWidthOverride(finalLength)
  self._slotSizeBox:SetHeightOverride(finalHeight)
  if self:IsInRecycleMode() and self._cachedSlotHeight ~= finalHeight then
    self._cachedSlotHeight = finalHeight
    CommonWidgetConfig.Events.evtScrollBoxStartScroll:Invoke(self._bindScrollBox)
  end
end

-- Original source @InvSlotView.lua, lines 1025-1044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:AddItem]
InvSlotView.AddItem = function(self, item, location, bRotated)
  self._bBgGridDirty = true
  local x0, y0, length, height = self:GetAbsPosAndSizeByItem(item, location)
  bRotated = setdefault(bRotated, false)
  local itemWidget = self:GetItemView()
  itemWidget:Visible()
  self:_CheckItemCustomRefresh(itemWidget)
  self._allItemViews[item] = itemWidget
  self:SetViewByAbsPos(itemWidget, x0, y0, length, height)
  itemWidget:InitItem(item, self)
  CommonWidgetConfig.Events.evtOnCommonSlotViewItemAdded:Invoke(self, item, location)
  return itemWidget
end

-- Original source @InvSlotView.lua, lines 1046-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RemoveItem]
InvSlotView.RemoveItem = function(self, item)
  if not item then
    return
  end
  local itemView = self:GetViewByItem(item)
  if itemView then
    self:RemoveItemView(itemView)
  end
  self._allItemViews[item] = nil
end

-- Original source @InvSlotView.lua, lines 1063-1065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:IsAdaptiveHeight]
InvSlotView.IsAdaptiveHeight = function(self)
  return self._bAdaptiveHeight
end

-- Original source @InvSlotView.lua, lines 1067-1083.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetAdaptiveHeight]
InvSlotView.GetAdaptiveHeight = function(self)
  if not self:IsAdaptiveHeight() then
    local length, height = self:_GetSlotSize()
    return height
  end
  local allItemsPos = self:GetItemsPosition()
  local adaptiveHeight, bottomPos = 0, 0
  for gid, actualPos in pairs(allItemsPos) do
    bottomPos = actualPos.Y + actualPos.Height
    if adaptiveHeight < bottomPos then
      adaptiveHeight = bottomPos
    end
  end
  return adaptiveHeight
end

-- Original source @InvSlotView.lua, lines 1085-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetCustomWarehouseIVFromPool]
InvSlotView.SetCustomWarehouseIVFromPool = function(self, bCustomWarehouseIVFromPool, fObtainCustomWarehouseIVFromPool, fFreeWarehouseIVToPool)
  logerror("【InvSlotView】管理warehouse对象池 SetCustomWarehouseIVFromPool")
  self._bCustomWarehouseIVFromPool = bCustomWarehouseIVFromPool
  self._fObtainCustomWarehouseIVFromPool = fObtainCustomWarehouseIVFromPool
  self._fFreeWarehouseIVToPool = fFreeWarehouseIVToPool
end

-- Original source @InvSlotView.lua, lines 1092-1099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:CreateItemView]
InvSlotView.CreateItemView = function(self)
  local itemWidget = Module.CommonWidget:CreateIVWarehouseTemplateBindOwner(self)
  itemWidget:SetSlotParent(self)
  itemWidget:Collapsed()
  self._cellsContainer:AddChild(itemWidget)
  return itemWidget
end

-- Original source @InvSlotView.lua, lines 1101-1143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetItemView]
InvSlotView.GetItemView = function(self)
  local itemWidget
  if self._bCustomWarehouseIVFromPool then
    if self._fObtainCustomWarehouseIVFromPool then
      itemWidget = self._fObtainCustomWarehouseIVFromPool()
    else
      logerror("【InvSlotView】管理warehouse对象池 GetItemView  self._fObtainCustomWarehouseIVFromPool is nil!!!")
      itemWidget = Module.CommonWidget:ObtainWarehouseIVFromPool()
    end
  elseif self.bUseGlobalPool then
    itemWidget = Module.CommonWidget:ObtainWarehouseIVFromPool()
  elseif self._innerItemViewPool:Num() > 0 then
    itemWidget = self._innerItemViewPool:Obtain()
  else
    itemWidget = Module.CommonWidget:ObtainWarehouseIVFromPool()
  end
  itemWidget.bGetfromPool = true
  local canvasSlot = self._cellsContainer:AddChild(itemWidget)
  canvasSlot:SetZOrder(InvSlotView.ItemZOrder)
  if itemWidget.BindPostRefreshFunc then
    if self._fItemViewPostRefreshFunc then
      itemWidget:BindPostRefreshFunc(self._fItemViewPostRefreshFunc)
    else
      itemWidget:BindPostRefreshFunc(nil)
    end
  end
  if itemWidget.GetComponent then
    local mainIcon = itemWidget:GetComponent(CommonWidgetConfig.EIVWarehouseTempComponent.ItemIcon)
    if mainIcon then
      mainIcon:SetParentSlot(self)
    end
  end
  return itemWidget
end

-- Original source @InvSlotView.lua, lines 1145-1168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:FreeItemView]
InvSlotView.FreeItemView = function(self, itemWidget)
  if not itemWidget then
    return
  end
  if itemWidget.bGetfromPool then
    self._cellsContainer:RemoveChild(itemWidget)
    if self._bCustomWarehouseIVFromPool then
      if self._fFreeWarehouseIVToPool then
        self._fFreeWarehouseIVToPool(itemWidget)
      else
        Module.CommonWidget:FreeWarehouseIVToPool(itemWidget)
        logerror("【InvSlotView】管理warehouse对象池 GetItemView  self._fObtainCustomWarehouseIVFromPool is nil!!!")
      end
    elseif self.bUseGlobalPool then
      Module.CommonWidget:FreeWarehouseIVToPool(itemWidget)
    else
      self._innerItemViewPool:Free(itemWidget)
    end
  end
  if not hasdestroy(itemWidget) then
    itemWidget:InitItem(nil)
    itemWidget:Collapsed()
  end
end

-- Original source @InvSlotView.lua, lines 1170-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CalSlotItemLocationsFromCustom]
InvSlotView.CalSlotItemLocationsFromCustom = function(self)
end

-- Original source @InvSlotView.lua, lines 1176-1178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:IsInRecycleMode]
InvSlotView.IsInRecycleMode = function(self)
  return InventoryConfig.bEnableScrollDispatch and self._bindScrollBox ~= nil
end

-- Original source @InvSlotView.lua, lines 1180-1183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ResetSlotGridCell]
InvSlotView.ResetSlotGridCell = function(self)
  local length, height = self:_GetShowSize()
  self:SetSlotSize(length, height)
end

-- Original source @InvSlotView.lua, lines 1185-1201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:TryGetScrollBoxHeight]
InvSlotView.TryGetScrollBoxHeight = function(self, bForce)
  bForce = setdefault(bForce, false)
  if not self:IsInRecycleMode() then
    return
  end
  if bForce then
    self:CancelGetScrollBoxHeight()
  else
    if self._boxHeight > 0 then
      return
    end
    if self._getScrollBoxHeightHandle then
      return
    end
  end
  self._getScrollBoxHeightHandle = Timer.DelayCall(LuaGlobalConst.TIMER_DURACTION_FOR_ONE_FLAME, self.GetScrollBoxHeight, self)
end

-- Original source @InvSlotView.lua, lines 1203-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:CancelGetScrollBoxHeight]
InvSlotView.CancelGetScrollBoxHeight = function(self)
  if self._getScrollBoxHeightHandle then
    Timer.CancelDelay(self._getScrollBoxHeightHandle)
    self._getScrollBoxHeightHandle = nil
  end
end

-- Original source @InvSlotView.lua, lines 1210-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetScrollBoxHeight]
InvSlotView.GetScrollBoxHeight = function(self)
  if not self:IsInRecycleMode() then
    return
  end
  local previousBoxHeight = self._boxHeight
  self._boxHeight = self:GetRealtimeScrollBoxHeight()
  self:CancelGetScrollBoxHeight()
  if self._boxHeight <= 0 then
    if 0 < self._remainTryGetScrollBoxHeightTimes then
      self._remainTryGetScrollBoxHeightTimes = self._remainTryGetScrollBoxHeightTimes - 1
      loginfo("InvSlotView:GetScrollBoxHeight fail to get self._boxHeight, remain", self._remainTryGetScrollBoxHeightTimes, "times, try again.", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType)
      self:TryGetScrollBoxHeight()
    else
      loginfo("InvSlotView:GetScrollBoxHeight fail to get self._boxHeight, remain", self._remainTryGetScrollBoxHeightTimes, "times, not try.", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType)
    end
  else
    self._remainTryGetScrollBoxHeightTimes = InventoryConfig.DefaultRemainTryGetScrollBoxHeightTimes
    loginfo("InvSlotView:GetScrollBoxHeight succeed to get self._boxHeight =", self._boxHeight, self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType)
    if previousBoxHeight ~= self._boxHeight then
      self:OnSlotScroll()
    end
  end
end

-- Original source @InvSlotView.lua, lines 1234-1239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetRealtimeScrollBoxHeight]
InvSlotView.GetRealtimeScrollBoxHeight = function(self)
  if not self:IsInRecycleMode() then
    return 0
  end
  return self._bindScrollBox:GetBoxHeight()
end

-- Original source @InvSlotView.lua, lines 1241-1245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnScrollBoxStartScroll]
InvSlotView.OnScrollBoxStartScroll = function(self, scrollBox)
  if self:IsInRecycleMode() and self._bindScrollBox == scrollBox then
    self:OnSlotScroll()
  end
end

-- Original source @InvSlotView.lua, lines 1247-1251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnNotifyResolutionResized]
InvSlotView.OnNotifyResolutionResized = function(self, newSizeX, newSizeY)
  if self:IsInRecycleMode() then
    self:TryGetScrollBoxHeight(true)
  end
end

-- Original source @InvSlotView.lua, lines 1253-1258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnScrollEnd]
InvSlotView.OnScrollEnd = function(self)
  if not self:IsInRecycleMode() then
    return
  end
  self:OnSlotScroll_Internal()
end

-- Original source @InvSlotView.lua, lines 1260-1265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnSlotScroll]
InvSlotView.OnSlotScroll = function(self, destOffset)
  if not self:IsInRecycleMode() then
    return
  end
  LuaTickController:Get():RegisterTick(self)
end

-- Original source @InvSlotView.lua, lines 1267-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:Update]
InvSlotView.Update = function(self)
  if not self:IsInRecycleMode() then
    LuaTickController:Get():RemoveTick(self)
    return
  end
  self.frameIdxOfGap = self.frameIdxOfGap + 1
  if self.frameIdxOfGap < self.numFramesGapToTick then
    return
  end
  self.frameIdxOfGap = 0
  local currentOffset = self._bindScrollBox:GetScrollOffset()
  if self._cachedScrollOffset == currentOffset then
    if 0 >= self._timeToRemoveTick then
      self._timeToRemoveTick = TimeUtil.GetCurrentTimeMillis() + 1
    elseif TimeUtil.GetCurrentTimeMillis() >= self._timeToRemoveTick then
      LuaTickController:Get():RemoveTick(self)
      self:OnScrollEnd()
      self._bRefreshAllItemView = false
      self._timeToRemoveTick = 0
    end
  else
    self._timeToRemoveTick = 0
  end
  self._cachedScrollOffset = currentOffset
  self:OnSlotScroll_Internal()
  if self._cachedScrollOffset == currentOffset then
    self._bRefreshAllItemView = false
  end
end

-- Original source @InvSlotView.lua, lines 1299-1416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnSlotScroll_Internal]
InvSlotView.OnSlotScroll_Internal = function(self)
  if not self:IsInRecycleMode() then
    logwarning("InvSlotView:OnSlotScroll_Internal self:IsInRecycleMode() == false")
    return
  end
  if self._boxHeight <= 0 then
    logwarning("InvSlotView:OnSlotScroll_Internal TryGetScrollBoxHeight because self._boxHeight<=0", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType)
    self:TryGetScrollBoxHeight()
    return
  end
  local realtimeBoxHeight = self:GetRealtimeScrollBoxHeight()
  if realtimeBoxHeight ~= self._boxHeight then
    logwarning(string.format("InvSlotView:OnSlotScroll_Internal group=%d type=%d self._boxHeight changed from %f to %f", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, self._boxHeight, realtimeBoxHeight))
    self._boxHeight = realtimeBoxHeight
  end
  local destOffset = self._bindScrollBox:GetScrollOffset()
  local scrollOffsetOfEnd = self._bindScrollBox:GetScrollOffsetOfEnd()
  local scrollOffsetFrac = 0 < scrollOffsetOfEnd and destOffset / scrollOffsetOfEnd or 0
  local viewportTop, viewportBottom, bGeometryVisible = self:GetShowRange(destOffset, 0)
  local tempAllItems = Facade.LocalTObjectAllocerManager:Relloc()
  local tempItem2Recycle = Facade.LocalTObjectAllocerManager:Relloc()
  local tempItem2Show = Facade.LocalTObjectAllocerManager:Relloc()
  local tempItem2Keep = Facade.LocalTObjectAllocerManager:Relloc()
  local numItem2Refresh = 0
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  self:GetAllItems(tempAllItems)
  local itemsAbsLocY = self.itemSlot:GetItemsAbsLocY()
  local itemShowMinY = {}
  local itemShowMaxY = {}
  local bPrintLog = false
  local printLogFunc = loginfo
  local now = TimeUtil.GetCurrentTimeMillis()
  if now - self._lastPrintLogTime > 0.2 then
    self._lastPrintLogTime = now
    bPrintLog = true
    if VersionUtil.IsShipping() and self.itemSlot:IsDepositorySlot() then
      printLogFunc = logerror
    end
  end
  for _, item in ipairs(tempAllItems) do
    local absLocY = itemsAbsLocY[item.gid]
    if absLocY then
      local itemView = self:GetViewByItem(item)
      local top = absLocY.top
      local bottom = absLocY.bottom
      if bGeometryVisible and viewportTop <= bottom and viewportBottom >= top then
        if bPrintLog then
          local loc = self.itemSlot:GetItemLocation(item)
          if loc then
            if not itemShowMinY[loc.SubIndex] then
              itemShowMinY[loc.SubIndex] = loc.Y
            else
              itemShowMinY[loc.SubIndex] = math.min(itemShowMinY[loc.SubIndex], loc.Y)
            end
            if not itemShowMaxY[loc.SubIndex] then
              itemShowMaxY[loc.SubIndex] = loc.Y
            else
              itemShowMaxY[loc.SubIndex] = math.max(itemShowMaxY[loc.SubIndex], loc.Y)
            end
          end
        end
        if self._bRefreshAllItemView or not itemView then
          table.insert(tempItem2Show, item)
        else
          table.insert(tempItem2Keep, item)
        end
      elseif itemView and (self._bRefreshAllItemView or Module.Inventory.Field.scrollBoxToScrollItem[self._bindScrollBox] ~= item) then
        if not bRunWarehouseLogic and item.searchDoneStamp == item.modifyTimeStamp then
          if item:IsInNeedSearchSlot() then
            Module.Looting:Play_LootItemShow(item.quality)
          end
          item.searchDoneStamp = -1
        end
        table.insert(tempItem2Recycle, item)
      end
    end
  end
  if bPrintLog then
    local logs = {}
    for index, locY in pairs(itemShowMinY) do
      table.insert(logs, index .. ":" .. locY .. "," .. itemShowMaxY[index])
    end
    logs = table.concat(logs, ";")
    printLogFunc("InvSlotView:OnSlotScroll_Internal", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, self:GetSubSlotId(), math.floor(destOffset), math.floor(scrollOffsetOfEnd), string.format("%.2f", scrollOffsetFrac), math.floor(viewportTop), math.floor(viewportBottom), logs, #tempItem2Show, #tempItem2Recycle, #tempItem2Keep, numItem2Refresh)
  end
  for _, item in ipairs(tempItem2Keep) do
    local taskId = self.frameTaskMapping[item]
    if taskId then
      local task = Facade.LuaFramingManager:GetFrameTask(taskId)
      if task and not task[8] and task[1] == self.SingleFrameTask_RemoveItem then
        table.insert(tempItem2Show, item)
      end
    end
  end
  if table.isempty(tempItem2Show) and table.isempty(tempItem2Recycle) then
  else
    self:_OnProcItemsDuringScroll(tempItem2Show, tempItem2Recycle)
  end
  Facade.LocalTObjectAllocerManager:Free(tempAllItems)
  Facade.LocalTObjectAllocerManager:Free(tempItem2Recycle)
  Facade.LocalTObjectAllocerManager:Free(tempItem2Show)
  Facade.LocalTObjectAllocerManager:Free(tempItem2Keep)
end

-- Original source @InvSlotView.lua, lines 1418-1422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CheckItemCustomRefresh]
InvSlotView.CheckItemCustomRefresh = function(self, itemView)
  if self._fCustomRefreshCallback then
    self._fCustomRefreshCallback(itemView)
  end
end

-- Original source @InvSlotView.lua, lines 1424-1426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetCustomRefreshCallback]
InvSlotView.SetCustomRefreshCallback = function(self, fCallback)
  self._fCustomRefreshCallback = fCallback
end

-- Original source @InvSlotView.lua, lines 1428-1447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetShowRange]
InvSlotView.GetShowRange = function(self, destOffset, tolerance)
  tolerance = setdefault(tolerance, self._itemUnitLength)
  local relativeOffset
  local curOffset = self._bindScrollBox:GetScrollOffset()
  local selfGeometry = self:GetCachedGeometry()
  local size = selfGeometry.Size
  local bGeometryVisible = not size:IsNearlyZero(0.01)
  if self.itemSlot:IsDepositorySlot() then
    relativeOffset = curOffset
  else
    local x, y = ULuaExtension.MemOpt_GetRelativeOffset(self._bindScrollBox, self, 0, 0)
    relativeOffset = y
  end
  if destOffset then
    relativeOffset = relativeOffset + destOffset - curOffset
  end
  return relativeOffset - tolerance, relativeOffset + self:GetRealtimeScrollBoxHeight() + tolerance, bGeometryVisible
end

-- Original source @InvSlotView.lua, lines 1449-1459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:CheckLocInViewport]
InvSlotView.CheckLocInViewport = function(self, loc, bTotalInView)
  bTotalInView = setdefault(bTotalInView, false)
  local viewportTop, viewportBottom = self:GetShowRange(nil, 0)
  local _, Y = self.itemSlot:GetAbsLocation(loc.SubIndex, loc.X, loc.Y)
  local top = Y
  local bottom = Y + loc.Height * ItemConfig.DefaultItemViewSize
  if bTotalInView then
    return viewportTop <= top and viewportBottom >= bottom
  end
  return viewportTop <= bottom and viewportBottom >= top
end

-- Original source @InvSlotView.lua, lines 1461-1463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetInPoorState]
InvSlotView.SetInPoorState = function(self, bState)
  self._bInPoor = bState
end

-- Original source @InvSlotView.lua, lines 1471-1484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetAbsPosAndSizeByItem]
InvSlotView.GetAbsPosAndSizeByItem = function(self, item, location)
  location = location or item and self:GetItemLocation(item)
  if not location then
    return -1, -1, -1, -1
  end
  local x0, y0 = location:GetAbsolutePos()
  local length, height = location:GetActualSize()
  length = length * ItemConfig.DefaultItemViewSize
  height = height * ItemConfig.DefaultItemViewSize
  return x0, y0, length, height
end

-- Original source @InvSlotView.lua, lines 1487-1499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetAbsPosAndSizeByLogicPos]
InvSlotView.GetAbsPosAndSizeByLogicPos = function(self, x, y, length, height, space)
  x = x * ItemConfig.DefaultItemViewSize
  y = y * ItemConfig.DefaultItemViewSize
  if space then
    x = x + space.startX
    y = y + space.startY
  end
  length = length * ItemConfig.DefaultItemViewSize
  height = height * ItemConfig.DefaultItemViewSize
  return x, y, length, height
end

-- Original source @InvSlotView.lua, lines 1501-1504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetViewByItem]
InvSlotView.SetViewByItem = function(self, viewInCanvas, item, location)
  local x, y, length, height = self:GetAbsPosAndSizeByItem(item, location)
  self:SetViewByAbsPos(viewInCanvas, x, y, length, height)
end

-- Original source @InvSlotView.lua, lines 1506-1509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetViewByLogicPos]
InvSlotView.SetViewByLogicPos = function(self, viewInCanvas, x, y, length, height, space)
  local x, y, length, height = self:GetAbsPosAndSizeByLogicPos(x, y, length, height, space)
  self:SetViewByAbsPos(viewInCanvas, x, y, length, height)
end

-- Original source @InvSlotView.lua, lines 1511-1522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetViewByAbsPos]
InvSlotView.SetViewByAbsPos = function(self, viewInCanvas, x, y, length, height)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(viewInCanvas)
  if not canvasSlot then
    self._cellsContainer:AddChild(viewInCanvas)
    canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(viewInCanvas)
  end
  if canvasSlot then
    local padding = InvSlotView.ITEM_VIEW_DEFAULT_PADDING
    ULuaExtension.MemOpt_SetCanvasPosAndSize(canvasSlot, x - padding, y - padding, length + padding * 2, height + padding * 2)
  end
end

-- Original source @InvSlotView.lua, lines 1524-1536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:CheckItemViewPosAndSizeAlreadyCorrect]
InvSlotView.CheckItemViewPosAndSizeAlreadyCorrect = function(self, itemView, x, y, length, height)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(itemView)
  if canvasSlot then
    local padding = InvSlotView.ITEM_VIEW_DEFAULT_PADDING
    local x0, y0, l0, h0 = x - padding, y - padding, length + padding * 2, height + padding * 2
    local x1, y1, l1, h1 = 0, 0, 0, 0
    x1, y1, l1, h1 = ULuaExtension.MemOpt_GetCanvasPosAndSize(canvasSlot, x1, y1, l1, h1)
    if math.abs(x0 - x1) + math.abs(y0 - y1) + math.abs(l0 - l1) + math.abs(h0 - h1) < 0.01 then
      return true
    end
  end
  return false
end

-- Original source @InvSlotView.lua, lines 1538-1543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:Destroy]
InvSlotView.Destroy = function(self)
  self._multiTilingImgs = nil
  self._multilOutlineImgs = nil
  self._multiMaskImgs = nil
  self._greyMask = nil
end

-- Original source @InvSlotView.lua, lines 1546-1578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetNavigationItemView_cppinst]
InvSlotView.GetNavigationItemView_cppinst = function(self, item)
  local itemView = self:GetViewByItem(item)
  if itemView then
    return itemView.__cppinst
  else
    local itemLocation = self:GetItemLocation(item)
    if itemLocation == nil then
      return nil
    end
    if self._bindScrollBox then
      local destOffset = self:GetScrollDestOffset(itemLocation)
      if destOffset then
        self._bindScrollBox:EndInertialScrolling()
        self._bindScrollBox:SetScrollOffset(destOffset)
        self:OnSlotScroll_Internal()
      end
    end
    local framingTaskId = self.frameTaskMapping[item]
    if not framingTaskId then
      return nil
    end
    Facade.LuaFramingManager:FlushByTaskId(framingTaskId)
    itemView = self:GetViewByItem(item)
    if not itemView then
      return nil
    end
    return itemView.__cppinst
  end
end

-- Original source @InvSlotView.lua, lines 1580-1612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetNavigationItemView]
InvSlotView.GetNavigationItemView = function(self, item)
  local itemView = self:GetViewByItem(item)
  if itemView then
    return itemView
  else
    local itemLocation = self:GetItemLocation(item)
    if not itemLocation then
      return nil
    end
    if self._bindScrollBox then
      local destOffset = self:GetScrollDestOffset(itemLocation)
      if destOffset then
        self._bindScrollBox:EndInertialScrolling()
        self._bindScrollBox:SetScrollOffset(destOffset)
        self:OnSlotScroll_Internal()
      end
    end
    local framingTaskId = self.frameTaskMapping[item]
    if not framingTaskId then
      return nil
    end
    Facade.LuaFramingManager:FlushByTaskId(framingTaskId)
    itemView = self:GetViewByItem(item)
    if not itemView then
      return nil
    end
    return itemView
  end
end

-- Original source @InvSlotView.lua, lines 1618-1646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:AddLootingMezzanine]
InvSlotView.AddLootingMezzanine = function(self, bIsBoss)
  loginfo("InvSlotView:AddLootingMezzanine")
  self:RemoveLootingMezzanine()
  local weakIns, instanceId
  if bIsBoss then
    weakIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.BossMezzanine, self._canvasPanel, self._bossMezzanineInsID, self)
    self._bossMezzanineInsID = instanceId
  else
    weakIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.LootingMezzanine, self._canvasPanel, self._mezzanineInsID, self)
    self._mezzanineInsID = instanceId
  end
  local subUI = getfromweak(weakIns)
  if subUI then
    self._cellsContainer:Hidden()
    subUI:PlayAnimIn()
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(subUI)
    if canvasSlot then
      local padding = ItemConfig.DefaultSlotSpaceHalfPadding
      local margin = FMargin(padding, padding, padding, padding)
      local commonAnchor = FAnchors()
      commonAnchor.Minimum = FVector2D(0, 0)
      commonAnchor.Maximum = FVector2D(1, 1)
      canvasSlot:SetAnchors(commonAnchor)
      canvasSlot:SetZOrder(InvSlotView.MaskZOrder)
      canvasSlot:SetOffsets(margin)
    end
  end
end

-- Original source @InvSlotView.lua, lines 1648-1659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RemoveLootingMezzanine]
InvSlotView.RemoveLootingMezzanine = function(self)
  loginfo("InvSlotView:RemoveLootingMezzanine")
  self._cellsContainer:SelfHitTestInvisible()
  if self._mezzanineInsID then
    local _, instanceId = Facade.UIManager:RemoveSubUI(self, UIName2ID.LootingMezzanine, self._mezzanineInsID)
    self._mezzanineInsID = instanceId
  end
  if self._bossMezzanineInsID then
    local _, instanceId = Facade.UIManager:RemoveSubUI(self, UIName2ID.BossMezzanine, self._bossMezzanineInsID)
    self._bossMezzanineInsID = instanceId
  end
end

-- Original source @InvSlotView.lua, lines 1669-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnShow]
InvSlotView.OnShow = function(self)
  if self.itemSlot then
    loginfo("InvSlotView:OnShow", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType)
  else
    loginfo("InvSlotView:OnShow", self)
  end
  self:OnShow_Base()
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self.OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtSlotSpaceChange, self.OnRefreshGrid, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtInventoryFetchFinished, self.OnInventoryFetchFinished, self)
  self:AddLuaEvent(DragItemPreview.EPostDragItemSpin, self.OnPostDragItemSpin, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtUpdateItemUnitSize, self._OnUnitSizeUpdate, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtLocalMoveResult, self._OnLocalMoveResult, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtChangeSafeBoxState, self._OnChangeSafeBoxState, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility, self._OnUpdateAllBlankItemVisibility, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility, self._OnUpdateFirstRowBlankItemVisibility, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtRemoveYModeBlankItemVisibility, self.RemoveNavBlankItemOnDragEnd, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtItemMoveTimeOutRefreshUI, self._OnItemMoveTimeOutRefreshUI, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnGlobalItemDragCancelled, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtIVMouseEnter, self._OnIVMouseEnter, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtIVMouseLeave, self._OnIVMouseLeave, self)
  self:AddLuaEvent(InventoryConfig.Events.evtSellModeMouseMoveStart, self._OnEnterSellMode, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterSellMode, self._OnAddOrRemoveMouseMoveHandle, self)
  Module.CommonWidget:RegisterCommonDragDrop(self)
  if self._itemUnitLength ~= ItemConfig.DefaultItemViewSize then
    self:_OnUnitSizeUpdate(ItemConfig.DefaultItemViewSize)
  end
  if IsHD() then
    self:_EnableInputTypeChangedHandle(true)
  end
end

-- Original source @InvSlotView.lua, lines 1708-1731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnHide]
InvSlotView.OnHide = function(self)
  if self.itemSlot then
    loginfo("InvSlotView:OnHide", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType)
  else
    loginfo("InvSlotView:OnHide", self)
  end
  self:OnHide_Base()
  self:_CheckShouldClearItemViews()
  self:RemoveAllLuaEvent()
  self:AddLuaEvent(Server.LootingServer.Events.evtLootObjInitData, self._OnLootObjInitData, self)
  self:_OnAddOrRemoveMouseMoveHandle(false)
  self:ResetConditionHide()
  Module.CommonWidget:UnregisterCommonDragDrop(self)
  self:HideDragHint()
  if IsHD() then
    self:_EnableInputTypeChangedHandle(false)
  end
end

-- Original source @InvSlotView.lua, lines 1733-1743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnClose]
InvSlotView.OnClose = function(self)
  if IsHD() then
    self:_FreeBlankItem()
    self:_FreeFirstRowBlankItem()
  end
  self:OnClose_Base()
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @InvSlotView.lua, lines 1745-1751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnShowAutoSnapHighlight]
InvSlotView.OnShowAutoSnapHighlight = function(self, itemSlot)
  if itemSlot == nil or self.itemSlot ~= itemSlot then
    self:SetHighlightMode(InvSlotView.EHighlightMode.None)
  else
    self:SetHighlightMode(InvSlotView.EHighlightMode.AvailableSlot)
  end
end

-- Original source @InvSlotView.lua, lines 1754-1776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:InitServerSlot]
InvSlotView.InitServerSlot = function(self, slotType, groupId)
  if self.itemSlot and self.itemSlot:GetSlotGroup() == ESlotGroup.CollectionRoom then
    return
  end
  log("InvSlotView:InitServerSlot", self.itemSlot.SlotType)
  if IsHD() then
    Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
  end
  if groupId == ESlotGroup.Player then
    if Module.Looting:IsCreatingUIForCollectionRoom() then
      groupId = ESlotGroup.CollectionRoom
    elseif ItemOperaTool.CheckRunSolChallengeMode() then
      groupId = ESlotGroup.SOLChallenge
    end
  end
  self.itemSlot = Server.InventoryServer:GetSlot(slotType, groupId)
  self.slotSpaceUpdateCount = -1
  if slotType == ESlotType.ArchiveContainer then
    local curLength, _ = self:_GetViewSize()
    self:SetExtraPadding(InvSlotView.ARCHIVE_MAX_LENGTH - curLength, 0)
  end
end

-- Original source @InvSlotView.lua, lines 1778-1791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:PrecreateItemViews]
InvSlotView.PrecreateItemViews = function(self, precreateNum)
  if IsInEditor() and not InvSlotView.bPreCreateUIsInEditor then
    return
  end
  if self.bUseGlobalPool then
    return
  end
  if self._bHasPrecreateDone then
    return
  end
  self._bHasPrecreateDone = true
  log("PrecreateItemViews", precreateNum)
  if precreateNum then
    self._innerItemViewPool:Preload(precreateNum)
  end
end

-- Original source @InvSlotView.lua, lines 1795-1807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetHighlightMode]
InvSlotView.SetHighlightMode = function(self, highlightMode, bIsSnapHint)
  self._highlightMode = highlightMode
  local fullLength, fullHeight = self.itemSlot.Length, self.itemSlot.Width
  if highlightMode == InvSlotView.EHighlightMode.None then
    self:ShowDragHint(false)
  elseif highlightMode == InvSlotView.EHighlightMode.AvailableSlot or highlightMode == InvSlotView.EHighlightMode.DefaultTargetSlot then
    self:ShowDragHint(true, true, 0, 0, -1, -1, nil, nil, bIsSnapHint)
  elseif highlightMode == InvSlotView.EHighlightMode.InvalidSlot then
    self:ShowDragHint(true, false, 0, 0, -1, -1, nil, nil, bIsSnapHint)
  end
end

-- Original source @InvSlotView.lua, lines 1809-1812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:PlayWarningAnim]
InvSlotView.PlayWarningAnim = function(self)
  self:SetHighlightMode(InvSlotView.EHighlightMode.InvalidSlot)
  self._wtHighlight:PlayWarningAnim()
end

-- Original source @InvSlotView.lua, lines 1816-1852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RefreshDragHint]
InvSlotView.RefreshDragHint = function(self, dragDropInfo, bIsDragEnter, bIsSnapHint)
  local item = dragDropInfo.item
  local allAvailableSlots = dragDropInfo.allAvailableSlots
  local bValid = table.contains(allAvailableSlots, self.itemSlot)
  if self.itemSlot:IsKeyContainerSlot() and bValid then
    bValid = ItemOperaTool.CheckKeyMatchIndex(item, self:GetSubSlotId())
  end
  local bShouldCheckEquippedNotEmptyContainer = ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, self.itemSlot)
  local bShowSnapHint = bIsSnapHint or not IsHD() and bShouldCheckEquippedNotEmptyContainer and self.itemSlot == dragDropInfo.defaultTargetSlot
  if bValid then
    if bIsSnapHint or bShouldCheckEquippedNotEmptyContainer then
      self:SetHighlightMode(InvSlotView.EHighlightMode.AvailableSlot, bShowSnapHint)
    end
    if self.itemSlot:IsContainerSlot() then
      return self.itemSlot
    end
  elseif bShowSnapHint then
    self:SetHighlightMode(InvSlotView.EHighlightMode.InvalidSlot, true)
  elseif bShouldCheckEquippedNotEmptyContainer then
    self:SetHighlightMode(InvSlotView.EHighlightMode.InvalidSlot)
  else
    self:SetHighlightMode(InvSlotView.EHighlightMode.None)
  end
  if bIsDragEnter and Module.CommonWidget:IsUseCustomDragEnterTrigger() and not bShouldCheckEquippedNotEmptyContainer then
    self:HideDragHint()
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and self.itemSlot and self.itemSlot:CheckVipContainerIsExpired() then
    self:SetHighlightMode(InvSlotView.EHighlightMode.InvalidSlot)
    return
  end
end

-- Original source @InvSlotView.lua, lines 1854-1857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:HideDragHint]
InvSlotView.HideDragHint = function(self)
  self:ShowDragHint(false)
end

-- Original source @InvSlotView.lua, lines 1859-1864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:HideEquipPanelNabHL]
InvSlotView.HideEquipPanelNabHL = function(self)
  if self.itemSlot:IsContainerSlot() then
    Module.Inventory.Config.Events.evtNavTabHightLight:Invoke(false, self.itemSlot)
  end
end

-- Original source @InvSlotView.lua, lines 1866-1868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:CDDL_GetSlot]
InvSlotView.CDDL_GetSlot = function(self)
  return self.itemSlot
end

-- Original source @InvSlotView.lua, lines 1871-1894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ConditionalUpdateWhenItemDrag]
InvSlotView.ConditionalUpdateWhenItemDrag = function(self, item, bDragStart)
  self:ConditionalUpdateWhenItemDrag_Base(item, bDragStart)
  local inSlot = item.InSlot
  if inSlot and self.itemSlot:GetSlotGroup() == inSlot:GetSlotGroup() and self.itemSlot:IsContainerSlot() and self.itemSlot:GetContainerType() == inSlot.SlotType then
    if bDragStart then
      self.bConditionalHide = true
      self:PlayWidgetAnim(self.Anima_ItemSlotView_Fadeout)
    else
      if self.itemSlot then
        if self.bConditionalHide then
          log("ConditionalUpdateWhenItemDrag succeed to show grids", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType)
        else
          log("ConditionalUpdateWhenItemDrag fail to show grids", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, self:GetRenderOpacity())
        end
      end
      self:ResetConditionHide()
    end
  end
end

-- Original source @InvSlotView.lua, lines 1896-1902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ResetConditionHide]
InvSlotView.ResetConditionHide = function(self)
  if self.bConditionalHide then
    self.bConditionalHide = false
    self:StopWidgetAnim(self.Anima_ItemSlotView_Fadeout)
    self:SetRenderOpacity(1)
  end
end

-- Original source @InvSlotView.lua, lines 1904-1919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnUnitSizeUpdate]
InvSlotView.OnUnitSizeUpdate = function(self, newSize)
  if self.itemSlot then
    loginfo("InvSlotView:UpdateItemUnitSize", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, newSize)
  end
  self._itemUnitLength = newSize
  self:SetSlotSize()
  self:_UpdateBgTexData(true)
  self:RefreshView()
end

-- Original source @InvSlotView.lua, lines 1922-1942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetItemAtLogicPos]
InvSlotView.GetItemAtLogicPos = function(self, inGeometry, inEvent)
  local touchAbsPos = inEvent:GetScreenSpacePosition()
  local localPos = inGeometry:AbsoluteToLocal(touchAbsPos)
  local posX, posY = localPos.X, localPos.Y
  local space = self.itemSlot:GetSpaceByAbsPos(posX, posY)
  if not space then
    return false
  end
  local x = (posX - space.startX) / ItemConfig.DefaultItemViewSize
  local y = (posY - space.startY) / ItemConfig.DefaultItemViewSize
  x = math.floor(x)
  y = math.floor(y)
  local curItem = self.itemSlot:GetItemAtPos(x, y, space.index)
  local curItemView = self:GetViewByItem(curItem)
  return curItemView
end

-- Original source @InvSlotView.lua, lines 1945-1976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnLocalMoveResult]
InvSlotView.OnLocalMoveResult = function(self, moveCmd)
  if moveCmd:CheckLocalMove() or moveCmd.bPrebehave then
    log("_OnLocalMoveResult", moveCmd.item.name)
    local allMoveItems = {}
    table.insert(allMoveItems, moveCmd.item)
    self:RemoveItem(moveCmd.item)
    for _, item in ipairs(moveCmd.targetItems) do
      table.insert(allMoveItems, item)
      self:RemoveItem(item)
    end
    for _, item in ipairs(allMoveItems) do
      local slot = item.InSlot
      if slot == self.itemSlot then
        local location = slot:GetItemLocation(item)
        local itemView = self:AddItem(item, location, location.bRotated)
        if moveCmd.bPrebehave then
          self:PlayHighlightForItem(itemView)
        end
      end
    end
    if IsHD() then
      self:_RefreshBlankItem()
    end
  end
end

-- Original source @InvSlotView.lua, lines 1978-1984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnChangeSafeBoxState]
InvSlotView.OnChangeSafeBoxState = function(self, bChecked)
  if self:IsInRecycleMode() and ItemOperaTool.CheckRunWarehouseLogic() and self.itemSlot and not self.itemSlot:IsDepositorySlot() then
    self:TryGetScrollBoxHeight(true)
  end
end

-- Original source @InvSlotView.lua, lines 1986-1988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnItemMoveTimeOutRefreshUI]
InvSlotView.OnItemMoveTimeOutRefreshUI = function(self, itemMoveCmd)
  self:ConditionalUpdateWhenItemDrag(itemMoveCmd.item, false)
end

-- Original source @InvSlotView.lua, lines 1998-2002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnGlobalItemDragCancelled]
InvSlotView.OnGlobalItemDragCancelled = function(self)
  self:RemoveNavBlankItemOnDragEnd()
end

-- Original source @InvSlotView.lua, lines 2008-2015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_ResetDragDropParams]
InvSlotView.ResetDragDropParams = function(self)
  cacheLastLogicX, cacheLastLogicY, cacheLastValid, bGeometryValid = -1, -1, false, false
  lastTouchPos = nil
  cacheLastIndex = nil
  self._bItemRotated = false
  self._bItemShowRotated = false
  self._curDragItemView = nil
end

-- Original source @InvSlotView.lua, lines 2017-2022.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ShouldShowGridDragHint]
InvSlotView.ShouldShowGridDragHint = function(self)
  local length, height = self:_GetSlotSize()
  local bShouldShow = not self:IsInAutoLootMode()
  return bShouldShow
end

-- Original source @InvSlotView.lua, lines 2024-2030.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:IsInAutoLootMode]
InvSlotView.IsInAutoLootMode = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return Module.Inventory:GetAutoSort()
  else
    return Module.Looting:GetAutoLoot()
  end
end

-- Original source @InvSlotView.lua, lines 2032-2062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnDragEnter]
InvSlotView.OnDragEnter = function(self, inGeometry, inDragDropEvent, operation)
  self:_ResetDragDropParams()
  local dragItemView = operation.DefaultDragVisual
  if not dragItemView then
    return
  end
  if self.itemSlot.SlotType > ESlotType.DepositoryStart and self.itemSlot.SlotType < ESlotType.DepositoryEnd then
    Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(false)
  else
    Module.Inventory.Config.Events.evtUpdateFirstRowBlankItemVisibility:Invoke(true)
  end
  if not IsHD() then
    Module.CommonWidget:SetUseCustomDragEnterTrigger(true)
  end
  local item = dragItemView.item
  self._bItemRotated = dragItemView.bRotated
  if not ItemOperaTool.CheckRunWarehouseLogic() and item and item:GetFeature(EFeatureType.Key) and self.itemSlot.SlotType == ESlotType.KeyChainContainer then
    local contents = {
      {
        id = UIName2ID.Assembled_CommonMessageTips_V1,
        data = {
          textContent = Module.Looting.Config.Loc.KeyChainNotAllowedToPutInTip,
          styleRowId = "C001"
        }
      }
    }
    dragItemView:ShowTips(contents)
  end
end

-- Original source @InvSlotView.lua, lines 2064-2087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnDragLeave]
InvSlotView.OnDragLeave = function(self, inDragDropEvent, operation)
  self:_ResetDragDropParams()
  self:RemoveNavBlankItemOnDragEnd()
  if Module.CommonWidget:IsUseCustomDragEnterTrigger() then
    if Module.CommonWidget:IsCustomDragEnterTrigger() then
      Module.CommonWidget:SetCustomDragEnterTrigger(false)
    end
  else
    self:HideDragHint()
  end
  local dragItemView = operation.DefaultDragVisual
  if not dragItemView then
    return
  end
  local item = dragItemView.item
  if item then
    dragItemView:SetRotation(item:IsRotated())
  end
  dragItemView:HideTips()
end

-- Original source @InvSlotView.lua, lines 2096-2180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_InternalOnDragOver].<upvalue:TryEquipItem>
InvSlotView.InternalOnDragOver = function(bDoHint, slotView, touchLogicX, touchLogicY, index, item)
  local curItem = slotView.itemSlot:GetItemAtPos(touchLogicX, touchLogicY, index)
  local weaponFeature
  if curItem then
    weaponFeature = curItem:GetFeature(EFeatureType.Weapon)
  end
  local adapterFeature = item:GetFeature(EFeatureType.Adapter)
  if curItem and curItem ~= item and adapterFeature and adapterFeature:IsAdapter() and weaponFeature and weaponFeature:IsWeapon() then
    local loc = slotView.itemSlot:GetItemLocation(curItem)
    local x, y = loc.X, loc.Y
    local actualLength, actualHeight = loc:GetActualSize()
    if item:GetRootGid() == curItem.gid then
      if bDoHint then
        slotView:HideDragHint()
      end
      return true, false
    elseif Module.FastEquip:CheckFastEquip(item, curItem) then
      if bDoHint then
        slotView:ShowDragHint(true, true, x, y, actualLength, actualHeight, loc.SubIndex, true)
      end
      return true, true
    else
      if bDoHint then
        slotView:ShowDragHint(true, false, x, y, actualLength, actualHeight, loc.SubIndex, true)
      end
      return true, false
    end
  end
  local loadAmmoResult = curItem and ItemOperaTool.CheckLoadingAmmoAvailable(item, curItem) or ELoadAmmoResult.NoLoadAmmoLogic
  if loadAmmoResult ~= ELoadAmmoResult.NoLoadAmmoLogic then
    local loc = slotView.itemSlot:GetItemLocation(curItem)
    local x, y = loc.X, loc.Y
    local actualLength, actualHeight = loc:GetActualSize()
    if loadAmmoResult == ELoadAmmoResult.Success then
      if bDoHint then
        slotView:ShowDragHint(true, true, x, y, actualLength, actualHeight, loc.SubIndex, true)
      end
      return true, false
    else
      if bDoHint then
        slotView:ShowDragHint(true, false, x, y, actualLength, actualHeight, loc.SubIndex, true)
      end
      return true, false
    end
  end
  if curItem and curItem.IsPokerBox and curItem:IsPokerBox() then
    local checkResult = ItemOperaTool.CheckPutPokerToBoxAvailable(item, curItem)
    local loc = slotView.itemSlot:GetItemLocation(curItem)
    local x, y = loc.X, loc.Y
    local actualLength, actualHeight = loc:GetActualSize()
    if checkResult == ELoadAmmoResult.Success then
      if bDoHint then
        slotView:ShowDragHint(true, true, x, y, actualLength, actualHeight, loc.SubIndex, true)
      end
      return true, false
    else
      if bDoHint then
        slotView:ShowDragHint(true, false, x, y, actualLength, actualHeight, loc.SubIndex, true)
      end
      return true, false
    end
  end
  return false, false
end

-- Original source @InvSlotView.lua, lines 2183-2241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_InternalOnDrop].<upvalue:TryPlaceItem>
InvSlotView.InternalOnDrop = function(slotView, touchLogicX, touchLogicY, index, item, bRotated, bShowTip, bAllowReplace)
  if not item then
    return false
  end
  if touchLogicX < 0 or touchLogicY < 0 then
    return false
  end
  local bApplyEquip, bIsValid = TryEquipItem(false, slotView, touchLogicX, touchLogicY, index, item)
  if bApplyEquip and not bIsValid then
    return false
  end
  local slot = slotView.itemSlot
  index = slotView:GetSubSlotId() or index
  local actualLength, actualHeight = item:GetSizeInSlot(slot.SlotType)
  if bRotated then
    actualLength, actualHeight = actualHeight, actualLength
  end
  local adapterFeature = item:GetFeature(EFeatureType.Adapter)
  if adapterFeature and adapterFeature:IsAdapterInGun() then
    tarLocation:Init(slot, touchLogicX, touchLogicY, actualLength, actualHeight, index)
    local ignoreSelfList = {}
    ignoreSelfList[item.gid] = true
    return tarLocation:CheckLocationValidInSlot() and not tarLocation:CheckLocationUsed(ignoreSelfList) and ItemOperaTool.VerifyItemForTargetSlot(item, slot, bShowTip)
  elseif item.InSlot then
    local srcLocation = item.InSlot:GetItemLocation(item)
    tarLocation:Init(slot, touchLogicX, touchLogicY, actualLength, actualHeight, index)
    moveCmd:InitCmd(item, srcLocation, tarLocation, item.num, {bAllowReplace = bAllowReplace})
    return moveCmd:CheckIsValid(bShowTip)
  elseif item:IsCollectionCabinetItem() then
    local canDropIn = false
    tarLocation:Init(slot, touchLogicX, touchLogicY, actualLength, actualHeight, index)
    if not tarLocation:CheckLocationValidInSlot() then
      canDropIn = false
    end
    local bUsed, overlapItems = tarLocation:CheckLocationUsed()
    if bUsed then
      if #overlapItems == 1 then
        if item.length <= overlapItems[1].length and item.width <= overlapItems[1].width and Module.CollectionRoom:CheckCabinetCanPutInItem(overlapItems[1], item._cabinetInfo) then
          canDropIn = true
        end
      elseif 1 < #overlapItems then
        canDropIn = false
      end
    else
      canDropIn = true
    end
    return canDropIn
  end
  return false
end

-- Original source @InvSlotView.lua, lines 2243-2263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnDragOver]
InvSlotView.OnDragOver = function(self, inGeometry, inDragDropEvent, inOperation)
  local dragItemView = inOperation.DefaultDragVisual
  if not dragItemView or not dragItemView.item then
    return
  end
  dragItemView:SetRotation(self._bItemShowRotated)
  self._curDragItemView = dragItemView
  local item = dragItemView.item
  if not Module.CommonWidget:IsUseCustomDragEnterTrigger() and ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, self.itemSlot) then
    return
  end
  self:_InternalOnDragOver(inGeometry, inDragDropEvent, item)
end

-- Original source @InvSlotView.lua, lines 2265-2394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_InternalOnDragOver]
InvSlotView.InternalOnDragOver__L2265_2394 = function(self, inGeometry, inDragDropEvent, item)
  if self:_CheckLogicPosHalfUpdated(inGeometry, inDragDropEvent) then
    log("yanmingjing: _CheckLogicPosHalfUpdated--CallBack")
    self._bItemShowRotated = self._bItemRotated
    local touchLogicX, touchLogicY, index, bInSlot = self:_GetLogicPositionV2(inGeometry, inDragDropEvent, item, self._bItemShowRotated)
    local bRotated = self._bItemShowRotated
    cacheLastLogicX, cacheLastLogicY, cacheLastIndex = touchLogicX, touchLogicY, index
    log("_InternalOnDragOver", self.itemSlot.SlotType, self.itemSlot:GetSlotGroup(), touchLogicX, touchLogicY)
    if IsHD() then
      self:AddNavBlankItemOnDragging(touchLogicX, touchLogicY, index, bInSlot)
    end
    if Module.CommonWidget:IsUseCustomDragEnterTrigger() then
      if not bInSlot then
        if Module.CommonWidget:IsCustomDragEnterTrigger() then
          self:HideDragHint()
          Module.CommonWidget:SetCustomDragEnterTrigger(false, self)
        end
        return
      elseif not Module.CommonWidget:IsCustomDragEnterTrigger() and not self.bConditionalHide then
        Module.CommonWidget:SetCustomDragEnterTrigger(true, self)
        self:HideEquipPanelNabHL()
      end
      if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, self.itemSlot) then
        return
      end
    end
    if ItemOperaTool.CheckRunWarehouseLogic() and self.itemSlot and self.itemSlot:CheckVipContainerIsExpired() then
      self:SetHighlightMode(InvSlotView.EHighlightMode.InvalidSlot)
      return
    end
    local bKeyValid = true
    local keyTipText = ""
    if self.itemSlot:IsKeyContainerSlot() and not ItemOperaTool.CheckKeyMatchIndex(item, self:GetSubSlotId()) then
      bKeyValid = false
      keyTipText = Module.Inventory.Config.Loc.KeyIndexNotMatch
    end
    if not self:IsInAutoLootMode() then
      local bIsMoveInNearby = item.InSlot and item.InSlot.SlotType == ESlotType.NearbyPickups and self.itemSlot.SlotType == ESlotType.NearbyPickups
      bRotated = self._bItemShowRotated
      cacheLastValid = TryPlaceItem(self, touchLogicX, touchLogicY, index, item, bRotated, false, false)
      if not cacheLastValid then
        bRotated = not self._bItemShowRotated
        touchLogicX, touchLogicY = self:_GetLogicPositionV2(inGeometry, inDragDropEvent, item, bRotated)
        cacheLastValid = TryPlaceItem(self, touchLogicX, touchLogicY, index, item, bRotated, false, false)
      end
      if not cacheLastValid and not bIsMoveInNearby then
        bRotated = self._bItemShowRotated
        touchLogicX, touchLogicY = self:_GetLogicPositionV2(inGeometry, inDragDropEvent, item, bRotated)
        cacheLastValid = TryPlaceItem(self, touchLogicX, touchLogicY, index, item, bRotated, false, true)
      end
      if not cacheLastValid and not bIsMoveInNearby then
        bRotated = not self._bItemShowRotated
        touchLogicX, touchLogicY = self:_GetLogicPositionV2(inGeometry, inDragDropEvent, item, bRotated)
        cacheLastValid = TryPlaceItem(self, touchLogicX, touchLogicY, index, item, bRotated, false, true)
      end
      if cacheLastValid then
        self._bItemShowRotated = bRotated
        cacheLastLogicX = touchLogicX
        cacheLastLogicY = touchLogicY
      else
      end
      log("_InternalOnDragOver", self.itemSlot.SlotType, self.itemSlot:GetSlotGroup(), cacheLastValid, cacheLastLogicX, cacheLastLogicY, cacheLastIndex)
    else
      cacheLastValid = true
      cacheLastLogicX = -1
      cacheLastLogicY = -1
    end
    cacheLastValid = cacheLastValid and bKeyValid
    if TryEquipItem(true, self, touchLogicX, touchLogicY, index, item) then
      return
    end
    local actualLength, actualHeight = item:GetSizeInSlot(self.itemSlot.SlotType)
    if self._bItemShowRotated then
      actualLength, actualHeight = actualHeight, actualLength
    end
    if self:ShouldShowGridDragHint() then
      self:ShowDragHint(true, cacheLastValid, cacheLastLogicX, cacheLastLogicY, actualLength, actualHeight, cacheLastIndex)
      logerror("[InvSlotViewSunBillows]: Check item move in single grid")
      if self.itemSlot:IsContainerSlot() then
        Module.Inventory.Config.Events.evtNavTabHightLight:Invoke(cacheLastValid, self.itemSlot)
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 2397-2444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnDrop]
InvSlotView.OnDrop = function(self, inGeometry, inDragDropEvent, inOperation)
  self:RemoveNavBlankItemOnDragEnd()
  if self.bConditionalHide then
    return
  end
  local dragItemView = inOperation.DefaultDragVisual
  if not dragItemView then
    return
  end
  local dragItem = dragItemView.item
  if not dragItem then
    return
  end
  self:HideDragHint()
  local fastEquipCheckResult = Module.Inventory:CommonOnDropForFastEquip(inOperation, self.itemSlot, cacheLastLogicX, cacheLastLogicY, cacheLastIndex, self._bItemShowRotated)
  if fastEquipCheckResult ~= Module.Inventory.Config.EFastEquipCheckResult.NoFastEquip then
    return
  end
  local loadAmmoResult = Module.Inventory:CommonOnDropForBullet(inOperation, self.itemSlot, cacheLastLogicX, cacheLastLogicY, cacheLastIndex, self._bItemShowRotated)
  if loadAmmoResult ~= ELoadAmmoResult.NoLoadAmmoLogic then
    return
  end
  local putPokerResult = Module.Inventory:CommonOnDropForPoker(inOperation, self.itemSlot, cacheLastLogicX, cacheLastLogicY, cacheLastIndex, self._bItemShowRotated)
  if putPokerResult ~= ELoadAmmoResult.NoLoadAmmoLogic then
    return
  end
  if not ItemOperaTool.CheckRunWarehouseLogic() and dragItem:GetFeature(EFeatureType.Key) and self.itemSlot.SlotType == ESlotType.KeyChainContainer then
    Module.CommonTips:ShowSimpleTip(Module.Looting.Config.Loc.KeyChainNotAllowedToPutInTip)
    return
  end
  self:_InternalOnDrop(inGeometry, inDragDropEvent, dragItem)
end

-- Original source @InvSlotView.lua, lines 2446-2580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_InternalOnDrop]
InvSlotView.InternalOnDrop__L2446_2580 = function(self, inGeometry, inDragDropEvent, dragItem)
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemViewPreciseDrag)
  local subIndex = self:GetSubSlotId() or cacheLastIndex
  local dropItem = self.itemSlot:GetItemAtPos(cacheLastLogicX, cacheLastLogicY, subIndex)
  local weaponFeature, dropItemFeatureType
  if dropItem then
    dropItemFeatureType = dropItem:GetFeatureType()
    weaponFeature = dropItem:GetFeature(EFeatureType.Weapon)
  end

  local function fPlaceItem()
    local bIsMoveInNearby = dragItem.InSlot and dragItem.InSlot.SlotType == ESlotType.NearbyPickups and self.itemSlot.SlotType == ESlotType.NearbyPickups
    if bIsMoveInNearby then
      local targetLoc = ItemLocation:NewIns()
      local length, height = dragItem:GetSizeInSlot(ESlotType.NearbyPickups)
      if self._bItemShowRotated then
        length, height = height, length
      end
      targetLoc:Init(self.itemSlot, cacheLastLogicX, cacheLastLogicY, length, height, subIndex)
      targetLoc:SetRotation(self._bItemShowRotated)
      if targetLoc:CheckLocationUsed({
        [dragItem.gid] = true
      }) then
        Module.CommonTips:ShowSimpleTip(CommonWidgetConfig.Loc.NearbyPickupsNotAllowReplace)
        return
      end
    end
    if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(dragItem, self.itemSlot) then
      ItemOperaTool.DoPlaceContainerItems(dragItem, self.itemSlot, false)
      return
    end
    if ItemOperaTool.CheckRunWarehouseLogic() and self.itemSlot and self.itemSlot:CheckVipContainerIsExpired() then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.ExpiredTips)
      return
    end
    if cacheLastValid then
      log("_InternalOnDrop", self.itemSlot.SlotType, self.itemSlot:GetSlotGroup(), cacheLastLogicX, cacheLastLogicY, self._bItemShowRotated)
      if self:IsInAutoLootMode() then
        ItemOperaTool.DoPlaceItem(dragItem, self.itemSlot)
      elseif 0 <= cacheLastLogicX and 0 <= cacheLastLogicY then
        if dragItem:IsCollectionCabinetItem() then
          local length, height = dragItem:GetSizeInSlot(ESlotType.NearbyPickups)
          if self._bItemShowRotated then
            length, height = height, length
          end
          tarLocation:Init(self.itemSlot, cacheLastLogicX, cacheLastLogicY, length, height, subIndex)
          if tarLocation:CheckLocationValidInSlot() then
            local bUsed, overlapItems = tarLocation:CheckLocationUsed()
            if bUsed then
              if #overlapItems == 1 then
                local isValid, failedReason = Module.CollectionRoom:CheckCabinetCanPutInItem(overlapItems[1], dragItem._cabinetInfo)
                if dragItem.length <= overlapItems[1].length and dragItem.width <= overlapItems[1].width and isValid then
                  local cabinetType = dragItem._cabinetInfo and dragItem._cabinetInfo.CanbinetType
                  if cabinetType then
                    Server.CollectionRoomServer:ExchangeShowCabinet(cabinetType, dragItem.cabinetId, dragItem.gridId, overlapItems[1], dragItem)
                  else
                    logerror("cabinetType is nil, pls check!")
                  end
                  return
                else
                  if isValid then
                    failedReason = Module.CollectionRoom.Config.EDIYPlaceFailReason.ExchangeFailed
                  end
                  Module.CollectionRoom:ShowPlaceDIYFaildTip(failedReason)
                end
              end
            else
              tarLocation:SetRotation(self._bItemShowRotated)
              Module.CollectionRoom:WithdrawShowCabinet(dragItem.cabinetId, dragItem.gridId, tarLocation, dragItem._cabinetInfo)
            end
          end
        end
        ItemOperaTool.DoPlaceItemAt(dragItem, self.itemSlot, cacheLastLogicX, cacheLastLogicY, subIndex, self._bItemShowRotated)
        if IsHD() then
          Module.CommonWidget:BeginToFocusItemView(dragItem)
        else
        end
      end
    else
      TryPlaceItem(self, cacheLastLogicX, cacheLastLogicY, cacheLastIndex, dragItem, self._bItemShowRotated, true)
    end
    self:_ResetDragDropParams()
  end

  if ItemOperaTool.CheckRunWarehouseLogic() and dropItem and dropItem.id == dragItem.id and dragItem.canStack and dragItem.bindType == PropBindingType.BindingNotBind and dropItem.bindType == PropBindingType.BindingBinded and dragItem.maxStackCount - dropItem.num > 0 then
    local function fPlaceItem2Bind()
      local targetLoc = self.itemSlot:GetItemLocation(dropItem)
      
      ItemOperaTool.DoMoveItem(dragItem, targetLoc, true, dragItem.maxStackCount - dropItem.num)
    end
  else
    fPlaceItem()
  end
end

-- Original source @InvSlotView.lua, lines 2582-2589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetLogicPosition]
InvSlotView.GetLogicPosition = function(self, inGeometry, inEvent, bIsDrag)
  local touchAbsPos = inEvent:GetScreenSpacePosition()
  return InventoryLogic.CalculateTouchLogicPos(self.itemSlot, touchAbsPos, inGeometry)
end

-- Original source @InvSlotView.lua, lines 2591-2617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CheckLogicPosHalfUpdated]
InvSlotView.CheckLogicPosHalfUpdated = function(self, inGeometry, inEvent)
  local touchAbsPos = inEvent:GetScreenSpacePosition()
  local localPos = inGeometry:AbsoluteToLocal(touchAbsPos)
  if not lastTouchPos then
    lastTouchPos = localPos
    return true
  end
  local x, y = localPos.X, localPos.Y
  local space = self.itemSlot:GetSpaceByAbsPos(x, y)
  local index = space and space.index or -1
  if cacheLastIndex ~= index then
    cacheLastIndex = index
    return true
  end
  local startX = space and space.startX or 0
  local startY = space and space.startY or 0
  local halfX = math.floor((x - startX) / ItemConfig.DefaultItemViewSize * 2)
  local halfY = math.floor((y - startY) / ItemConfig.DefaultItemViewSize * 2)
  local lastHalfX = math.floor((lastTouchPos.X - startX) / ItemConfig.DefaultItemViewSize * 2)
  local lastHalfY = math.floor((lastTouchPos.Y - startY) / ItemConfig.DefaultItemViewSize * 2)
  lastTouchPos = localPos
  return halfX ~= lastHalfX or halfY ~= lastHalfY
end

-- Original source @InvSlotView.lua, lines 2620-2629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetLogicPositionV2]
InvSlotView.GetLogicPositionV2 = function(self, inGeometry, inEvent, item, bRotated)
  local touchAbsPos = inEvent:GetScreenSpacePosition()
  local localPos = inGeometry:AbsoluteToLocal(touchAbsPos)
  if IsHD() and WidgetUtil.IsGamepad() and not WidgetUtil.IsUsingFreeAnalogCursor() then
    return self:_GetLogicPositionV2ByLocalPos(localPos, item, bRotated, true)
  else
    return self:_GetLogicPositionV2ByLocalPos(localPos, item, bRotated)
  end
end

-- Original source @InvSlotView.lua, lines 2632-2674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetLogicPositionV2ByLocalPos]
InvSlotView.GetLogicPositionV2ByLocalPos = function(self, localPos, item, bRotated, bCenter)
  bCenter = setdefault(bCenter, false)
  if self.itemSlot:IsEquipableSlot() then
    return 0, 0, 1, true
  end
  local posX, posY = localPos.X, localPos.Y
  local space = self.itemSlot:GetSpaceByAbsPos(posX, posY)
  if not space then
    if self.itemSlot:GetSpaceByAbsPos(posX - ItemConfig.DefaultSlotSpaceHalfPadding, posY) and self.itemSlot:GetSpaceByAbsPos(posX + ItemConfig.DefaultSlotSpaceHalfPadding, posY) then
      return -1, -1, -1, true
    end
    if self.itemSlot:GetSpaceByAbsPos(posX, posY - ItemConfig.DefaultSlotSpaceHalfPadding) and self.itemSlot:GetSpaceByAbsPos(posX, posY + ItemConfig.DefaultSlotSpaceHalfPadding) then
      return -1, -1, -1, true
    end
    return -1, -1, -1, false
  end
  local itemLength, itemHeight = item:GetSizeInSlot(self.itemSlot.SlotType)
  if bRotated then
    itemLength, itemHeight = itemHeight, itemLength
  end
  local x = (posX - space.startX) / ItemConfig.DefaultItemViewSize
  local y = (posY - space.startY) / ItemConfig.DefaultItemViewSize
  if not bCenter then
    x = x - (itemLength - 1) / 2
    y = y - (itemHeight - 1) / 2
  end
  x = math.floor(x)
  y = math.floor(y)
  if self.itemSlot:IsKeyContainerSlot() then
    local gridIndex = space.length * y + x
    if gridIndex >= space.validNum then
      return -1, -1, -1, false
    end
  end
  return x, y, space.index, true
end

-- Original source @InvSlotView.lua, lines 2678-2680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnNativeOnTouchStarted]
InvSlotView.OnNativeOnTouchStarted = function(self, inGeometry, inGestureEvent)
  self:_MouseButtonDown(inGeometry, inGestureEvent)
end

-- Original source @InvSlotView.lua, lines 2682-2684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnNativeOnTouchEnded]
InvSlotView.OnNativeOnTouchEnded = function(self, inGeometry, inGestureEvent)
  self:_MouseButtonUp(inGeometry, inGestureEvent)
end

-- Original source @InvSlotView.lua, lines 2688-2693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_MouseButtonDown]
InvSlotView.MouseButtonDown = function(self, inGeometry, inGestureEvent)
  if Module.CommonWidget:IsInGrabMode() then
    lastTouchPos = inGestureEvent:GetScreenSpacePosition()
  end
end

-- Original source @InvSlotView.lua, lines 2695-2697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_TriggerSingleClickMove].<upvalue:GenerateKey>
InvSlotView.TriggerSingleClickMove = function(x, y)
  return 100 * x + y
end

-- Original source @InvSlotView.lua, lines 2699-2732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_MouseButtonUp]
InvSlotView.MouseButtonUp = function(self, inGeometry, inGestureEvent)
  if Module.CommonWidget:IsInGrabMode() then
    local grabItem = Module.CommonWidget:GetCurGrabItem()
    if grabItem then
      local curTouchPos = inGestureEvent:GetScreenSpacePosition()
      local distance = UKismetMathLibrary.Distance2D(lastTouchPos, curTouchPos)
      if distance <= GRAB_DROP_ALLOW_DISTANCE then
        local x, y = self:_GetLogicPositionV2(inGeometry, inGestureEvent, grabItem, false)
        self:_InternalOnDragOver(inGeometry, inGestureEvent, grabItem)
        local touchPosItem = self.itemSlot:GetItemAtPos(x, y, self:GetSubSlotId() or cacheLastIndex)
        if touchPosItem then
          local touchPosItemLength, touchPosItemHeight = touchPosItem:GetSizeInSlot(self.itemSlot.SlotType)
          local actualLength, actualHeight = grabItem:GetSizeInSlot(self.itemSlot.SlotType)
          if actualLength == touchPosItemLength and actualLength == touchPosItemHeight then
            local touchItemLoc = self.itemSlot:GetItemLocation(touchPosItem)
            cacheLastLogicX, cacheLastLogicY = touchItemLoc.X, touchItemLoc.Y
            cacheLastValid = true
          end
        end
        self:_InternalOnDrop(inGeometry, inGestureEvent, grabItem)
      end
    end
    Module.CommonWidget:StopGrab()
  end
end

-- Original source @InvSlotView.lua, lines 2734-2738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnNativeOnMouseButtonDown]
InvSlotView.OnNativeOnMouseButtonDown = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) then
    self:_MouseButtonDown(inGeometry, inGestureEvent)
  end
end

-- Original source @InvSlotView.lua, lines 2740-2748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnNativeOnMouseButtonUp]
InvSlotView.OnNativeOnMouseButtonUp = function(self, inGeometry, inGestureEvent)
  if UGPInputHelper.IsTouchOrLMBEvent(inGestureEvent) and IsHD() then
    self:_MouseButtonUp(inGeometry, inGestureEvent)
  end
  local touchAbsPos = inGestureEvent:GetScreenSpacePosition()
  local localPos = inGeometry:AbsoluteToLocal(touchAbsPos)
  self:_TriggerSingleClickMove(localPos)
  Module.Inventory.Config.Events.evtRemoveYModeBlankItemVisibility:Invoke()
end

-- Original source @InvSlotView.lua, lines 2750-2958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_TriggerSingleClickMove]
InvSlotView.TriggerSingleClickMove__L2750_2958 = function(self, localPos)
  if Module.ItemDetail:GetUserScrolledInGap() then
    return
  end
  if localPos == nil then
    return
  end
  local item = ItemOperaTool.GetCurrentSingleClickMoveItem()
  if not item then
    return
  end
  local x, y, index, bInSlot = self:_GetLogicPositionV2ByLocalPos(localPos, item, false, true)
  loginfo("InvSlotView:_TriggerSingleClickMove", self.itemSlot.SlotType, self.itemSlot:GetSlotGroup(), item.name, item.gid, x, y, index, bInSlot)
  if not bInSlot then
    ItemOperaTool.DoSelectItem(nil, false)
    return
  end
  LogAnalysisTool.DoSendItemOperateReport(ItemOperateActionMethod.ItemOperateActionMethod_SingleClick)
  if not ItemOperaTool.VerifyItemForTargetSlot(item, self.itemSlot, true) then
    ItemOperaTool.DoSelectItem(nil, false)
    return
  end
  if ItemOperaTool.CheckRunWarehouseLogic() and (self.itemSlot:IsKeyContainerSlot() or self.itemSlot:IsSafeBoxContainerSlot()) then
    local containerType = self.itemSlot:GetContainerType()
    local equipSlot = Server.InventoryServer:GetSlot(containerType)
    local equipItem = equipSlot and equipSlot:GetEquipItem()
    local equipmentFeature = equipItem and equipItem:GetFeature()
    if equipmentFeature and equipmentFeature:PermissionNotExpired() then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.ExpiredTips)
      ItemOperaTool.DoSelectItem(nil, false)
      return
    end
  end
  if self.itemSlot:IsKeyContainerSlot() and item:GetFeatureType() == EFeatureType.Key and not ItemOperaTool.CheckKeyMatchIndex(item, self:GetSubSlotId()) then
    ItemOperaTool.DoSelectItem(nil, false)
    return
  end
  if item.InSlot and item.InSlot:GetContainerSlot() == self.itemSlot then
    ItemOperaTool.DoSelectItem(nil, false)
    return
  end
  if ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(item, self.itemSlot) then
    if not ItemOperaTool.DoPlaceContainerItems(item, self.itemSlot, false) then
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SingleClickMove_FindEmptyLocationFail)
    end
    ItemOperaTool.DoSelectItem(nil, false)
    return
  end
  if x < 0 or y < 0 or index < 0 then
    for _, xBias in ipairs({
      -1,
      0,
      1
    }) do
      for _, yBias in ipairs({
        -1,
        0,
        1
      }) do
        if xBias * yBias == 0 and xBias ~= yBias then
          local newLocalPos = localPos + FVector2D(xBias, yBias) * ItemConfig.DefaultItemViewSize
          x, y, index, _ = self:_GetLogicPositionV2ByLocalPos(newLocalPos, item, false, true)
          if 0 <= x and 0 <= y and 0 <= index then
            local cellData = self.itemSlot:GetSlotCellData(x, y, index)
            if not (cellData and cellData.item) then
              break
            end
          end
        end
      end
    end
  end
  if x < 0 or y < 0 or index < 0 then
    ItemOperaTool.DoSelectItem(nil, false)
    return
  end
  index = self:GetSubSlotId() or index
  local curItem = self.itemSlot:GetItemAtPos(x, y, index)
  if curItem then
    loginfo("InvSlotView:_TriggerSingleClickMove single click already has item", curItem.name, curItem.gid)
    if curItem.gid == item.gid then
      loginfo("InvSlotView:_TriggerSingleClickMove single click the same item")
      ItemOperaTool.DoSelectItem(nil, false)
      return
    end
  end
  local spaceLength, spaceHeight = self.itemSlot:GetSlotSize(index)
  local itemHalfLength = math.floor((item.length - 1) / 2)
  local itemHalfHeight = math.floor((item.width - 1) / 2)
  local clickedGrid = {x = x, y = y}
  local ignoreGids = {
    [item.gid] = true
  }

  local function CheckClickedGridInItemLoc(itemLoc)
    if itemLoc and itemLoc.Left <= clickedGrid.x and clickedGrid.x <= itemLoc.Right and itemLoc.Top <= clickedGrid.y and clickedGrid.y <= itemLoc.Bottom then
      return true
    end
    return false
  end

  local function CheckGridMeetNeed(loc)
    if loc and loc:CheckLocationValidInSlot() and not loc:CheckLocationUsed(ignoreGids) then
      return true
    end
    return false
  end

  local function GetItemLocByGrid(grid, bRotated)
    local leftTopX = grid.x - (bRotated and itemHalfHeight or itemHalfLength)
    local leftTopY = grid.y - (bRotated and itemHalfLength or itemHalfHeight)
    if 0 <= leftTopX and leftTopX < spaceLength and 0 <= leftTopY and leftTopY < spaceHeight then
      local loc = ItemLocation:NewIns()
      if bRotated then
        loc:Init(self.itemSlot, leftTopX, leftTopY, item.width, item.length, index, bRotated)
      else
        loc:Init(self.itemSlot, leftTopX, leftTopY, item.length, item.width, index, bRotated)
      end
      return loc
    end
  end

  local foundGrids = {
    [false] = {},
    [true] = {}
  }

  local function SearchNewGrid(grid, queue, bRotated)
    for _, xBias in ipairs({
      -1,
      0,
      1
    }) do
      for _, yBias in ipairs({
        -1,
        0,
        1
      }) do
        if xBias * yBias == 0 and xBias ~= yBias then
          local newCenterX = grid.x + xBias
          local newCenterY = grid.y + yBias
          local key = GenerateKey(newCenterX, newCenterY)
          if not foundGrids[bRotated][key] then
            foundGrids[bRotated][key] = true
            if 0 <= newCenterX and newCenterX < spaceLength and 0 <= newCenterY and newCenterY < spaceHeight then
              local cellData = self.itemSlot:GetSlotCellData(newCenterX, newCenterY, index)
              if not (cellData and cellData.item) or cellData.item == item then
                queue:push_right({x = newCenterX, y = newCenterY})
              end
            end
          end
        end
      end
    end
  end

  local foundNearestLoc = {
    [false] = nil,
    [true] = nil
  }
  for _, bRotated in ipairs({false, true}) do
    local queue = Queue.new()
    queue:push_right(clickedGrid)
    while not queue:is_empty() do
      local grid = queue:pop_left()
      foundGrids[bRotated][GenerateKey(grid.x, grid.y)] = true
      if bRotated == false or item.length ~= item.width then
        local loc = GetItemLocByGrid(grid, bRotated)
        if CheckGridMeetNeed(loc) then
          foundNearestLoc[bRotated] = loc
          break
        end
      end
      SearchNewGrid(grid, queue, bRotated)
    end
  end

  local function PutInIfCan(loc)
    if loc and ItemOperaTool.DoPlaceItemAt(item, loc.ItemSlot, loc.X, loc.Y, loc.SubIndex, loc.bRotated) then
      ItemOperaTool.DoSelectItem(nil, false)
      return true
    end
    return false
  end

  for _, bNeedIncludeClickedGrid in ipairs({true, false}) do
    for _, bRotated in ipairs({false, true}) do
      local loc = foundNearestLoc[bRotated]
      if loc and (not bNeedIncludeClickedGrid or CheckClickedGridInItemLoc(loc)) and PutInIfCan(loc) then
        ItemOperaTool.DoSelectItem(nil, false)
        return
      end
    end
  end
  Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SingleClickMove_FindEmptyLocationFail)
  ItemOperaTool.DoSelectItem(nil, false)
end

-- Original source @InvSlotView.lua, lines 2962-2982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnPostDragItemSpin]
InvSlotView.OnPostDragItemSpin = function(self)
  if self._curDragItemView then
    self._bItemRotated = self._curDragItemView.bRotated
    self._bItemShowRotated = self._bItemRotated
    cacheLastValid = TryPlaceItem(self, cacheLastLogicX, cacheLastLogicY, cacheLastIndex, self._curDragItemView.item, self._bItemShowRotated)
    local curDragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
    if curDragDropInfo and ItemOperaTool.ShouldCheckEquippedNotEmptyContainer(curDragDropInfo.item, self.itemSlot) then
      return
    end
    local actualLength, actualHeight = self._curDragItemView.item:GetSizeInSlot(self.itemSlot.SlotType)
    if self._bItemShowRotated then
      actualLength, actualHeight = actualHeight, actualLength
    end
    self:ShowDragHint(true, cacheLastValid, cacheLastLogicX, cacheLastLogicY, actualLength, actualHeight, cacheLastIndex)
  end
end

-- Original source @InvSlotView.lua, lines 2986-3093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ShowDragHint]
InvSlotView.ShowDragHint = function(self, bShow, bValid, x, y, length, height, index, bFastEquipPutIn, bIsSnapHint)
  bFastEquipPutIn = setdefault(bFastEquipPutIn, false)
  bIsSnapHint = setdefault(bIsSnapHint, false)
  if not bShow then
    self:_HideHighlights()
    return
  end
  local bReplace = false
  if 0 <= length and 0 <= height then
    local tmpLoc = ItemLocation:NewIns()
    tmpLoc:Init(self.itemSlot, x, y, length, height, index)
    local bUsed, overlapItems = tmpLoc:CheckLocationUsed()
    if bUsed then
      if #overlapItems == 1 then
        local curDragingItem = Module.CommonWidget:GetCurDragingItem()
        bReplace = curDragingItem and overlapItems[1].gid ~= curDragingItem.gid and not ItemBaseTool.CheckItemCanCombine(curDragingItem, overlapItems[1])
      elseif 1 < #overlapItems then
        bReplace = true
      end
    end
  else
  end
  local fHighlightFunc
  if bValid then
    if bFastEquipPutIn then
      fHighlightFunc = CommonItemHighlight.SetPutInValid
    elseif bReplace then
      fHighlightFunc = CommonItemHighlight.PlayDropReplaceValidAnim
    elseif bIsSnapHint then
      fHighlightFunc = CommonItemHighlight.SetDoubleValid
    else
      fHighlightFunc = CommonItemHighlight.PlayDropValidAnim
    end
  elseif bFastEquipPutIn then
    fHighlightFunc = CommonItemHighlight.SetPutInInvalid
  elseif bReplace then
    fHighlightFunc = CommonItemHighlight.SetPutInInvalid
  elseif bIsSnapHint then
    fHighlightFunc = CommonItemHighlight.SetDoubleInvalid
  else
    fHighlightFunc = CommonItemHighlight.PlayDropInvalidAnim
  end
  for key, itemView in pairs(self._DoubleHighLightItemViews) do
    if itemView:IsInPermanentHighLight() then
      itemView:ToggleHighlightComponent(true, true)
    end
    self._DoubleHighLightItemViews[key] = nil
  end
  if bFastEquipPutIn then
    local item = self.itemSlot:GetItemAtPos(x, y, index)
    if item then
      local itemView = Module.CommonWidget:GetAssignedItemView(item)
      if itemView and itemView:IsInPermanentHighLight() then
        itemView:ToggleHighlightComponent(true, true, true)
        table.insert(self._DoubleHighLightItemViews, itemView)
        self:HideDragHint()
        return
      end
    end
  end
  self:_ShowHighlights(fHighlightFunc, x, y, length, height, index)
end

-- Original source @InvSlotView.lua, lines 3095-3098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CreateHighlightComponent]
InvSlotView.CreateHighlightComponent = function(self)
  self:_AddOrGetHighlightComponentByIndex(#self._wtHighlights + 1)
end

-- Original source @InvSlotView.lua, lines 3100-3114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_AddOrGetHighlightComponentByIndex]
InvSlotView.AddOrGetHighlightComponentByIndex = function(self, index)
  local highlightComponent = self._wtHighlights[index]
  if highlightComponent then
    highlightComponent:Visible()
    return highlightComponent
  end
  local highlightComponent = Module.CommonWidget:ObtainIVComp(UIName2ID.CommonItemHighlight)
  self._cellsContainer:AddChild(highlightComponent)
  self:SetComponentZOrder(highlightComponent, InvSlotView.HighlightZOrder)
  self._wtHighlights[#self._wtHighlights + 1] = highlightComponent
  return highlightComponent
end

-- Original source @InvSlotView.lua, lines 3116-3125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_PreCheckHighlightsNum]
InvSlotView.PreCheckHighlightsNum = function(self)
  if self.itemSlot then
    local num = self.itemSlot:IsKeyContainerSlot() and 1 or self.itemSlot:GetSpacesNum()
    if num > #self._wtHighlights then
      for i = 1, num - #self._wtHighlights do
        self:_CreateHighlightComponent()
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 3127-3133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_ShowHighlights]
InvSlotView.ShowHighlights = function(self, fHighlightFunc, x, y, length, height, index)
  if CommonWidgetConfig.bEnableHighlightFraming then
    Facade.LuaFramingManager:RegisterFrameTask(self._ShowHighlights_Internal, self, {
      fHighlightFunc,
      x,
      y,
      length,
      height,
      index
    }, nil, EFrameTaskPriority.Medium)
    return
  end
  self:_ShowHighlights_Internal(fHighlightFunc, x, y, length, height, index)
end

-- Original source @InvSlotView.lua, lines 3135-3186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_ShowHighlights_Internal]
InvSlotView.ShowHighlights_Internal = function(self, fHighlightFunc, x, y, length, height, index)
  if length == -1 or height == -1 then
    local highLightComponentIndex = 1
    local allSpaces = self.itemSlot:GetSpaceBatch()
    for index, space in pairs(allSpaces) do
      local highlight = self:_AddOrGetHighlightComponentByIndex(highLightComponentIndex)
      if highlight then
        highlight:SelfHitTestInvisible()
        fHighlightFunc(highlight)
        local sizeX = space.sizeX
        if self.itemSlot:IsKeyContainerSlot() then
          sizeX = math.min(sizeX, space.validNum * ItemConfig.DefaultItemViewSize)
        end
        self:SetViewByAbsPos(highlight, space.startX, space.startY, sizeX, space.sizeY)
      end
      highLightComponentIndex = highLightComponentIndex + 1
      if self.itemSlot:IsKeyContainerSlot() then
        return
      end
    end
  else
    self:_HideHighlights(true)
    local spaceLength, spaceHeight = self.itemSlot:GetSlotSize(index)
    local left = math.max(x, 0)
    local right = math.min(x + length, spaceLength)
    local top = math.max(y, 0)
    local bottom = math.min(y + height, spaceHeight)
    local length = right - left
    local height = bottom - top
    if length <= 0 or height <= 0 then
      self:_HideHighlights(false)
      return
    end
    x = left
    y = top
    local highlight = self:_AddOrGetHighlightComponentByIndex(1)
    if highlight then
      highlight:SelfHitTestInvisible()
      fHighlightFunc(highlight)
    end
    local space = index and self.itemSlot:GetSpaceByIndex(index) or nil
    self:SetViewByLogicPos(highlight, x, y, length, height, space)
  end
end

-- Original source @InvSlotView.lua, lines 3188-3193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetComponentZOrder]
InvSlotView.SetComponentZOrder = function(self, Component, ZOrder)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(Component)
  if canvasSlot then
    canvasSlot:SetZOrder(ZOrder)
  end
end

-- Original source @InvSlotView.lua, lines 3196-3202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_HideHighlights]
InvSlotView.HideHighlights = function(self, bKeepOne)
  if CommonWidgetConfig.bEnableHighlightFraming then
    Facade.LuaFramingManager:RegisterFrameTask(self._HideHighlights_Internal, self, {bKeepOne}, nil, EFrameTaskPriority.Medium)
    return
  end
  self:_HideHighlights_Internal(bKeepOne)
end

-- Original source @InvSlotView.lua, lines 3204-3216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_HideHighlights_Internal]
InvSlotView.HideHighlights_Internal = function(self, bKeepOne)
  bKeepOne = setdefault(bKeepOne, false)
  local componentToKeep
  for i, component in ipairs(self._wtHighlights) do
    if not bKeepOne or i ~= 1 then
      self._cellsContainer:RemoveChild(component)
      Module.CommonWidget:FreeIVComp(component, UIName2ID.CommonItemHighlight)
    else
      componentToKeep = component
    end
  end
  self._wtHighlights = {componentToKeep}
end

-- Original source @InvSlotView.lua, lines 3218-3220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetFilter]
InvSlotView.SetFilter = function(self, filterMode)
  self._filterMode = filterMode
end

-- Original source @InvSlotView.lua, lines 3222-3224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetFilter]
InvSlotView.GetFilter = function(self)
  return self._filterMode
end

-- Original source @InvSlotView.lua, lines 3226-3232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetFilterFunc]
InvSlotView.GetFilterFunc = function(self)
  if self._filterMode then
    return Module.Inventory.Config.FilterFuncs[self._filterMode]
  else
    return nil
  end
end

-- Original source @InvSlotView.lua, lines 3235-3237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CheckLocIndexMatch]
InvSlotView.CheckLocIndexMatch = function(self, location)
  return not self._bShowSub or location.SubIndex == self:GetSubSlotId() or self._subSlotId == ItemConfig.DEFAULT_SLOT_SPACE_INDEX
end

-- Original source @InvSlotView.lua, lines 3240-3335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnItemMove]
InvSlotView.OnItemMove = function(self, moveItemInfo)
  local reason = moveItemInfo.Reason
  local item = moveItemInfo.item
  if item:IsInvisibleItem() then
    logerror("InvSlotView:OnItemMove add invisible item", item.id)
    return
  end
  if IsHD() then
    self:_RefreshBlankItem()
  end
  local oldLoc, newLoc
  if reason == PropChangeType.Add then
    newLoc = moveItemInfo.NewLoc
    if self:_CheckLocIndexMatch(newLoc) and newLoc.ItemSlot == self.itemSlot then
      self:DispatchIVFrameTask(item, true, true, moveItemInfo.bNeedScrollTo)
    end
  elseif reason == PropChangeType.Del then
    oldLoc = moveItemInfo.OldLoc
    if self:_CheckLocIndexMatch(oldLoc) and oldLoc and oldLoc.ItemSlot == self.itemSlot then
      self:DispatchIVFrameTask(item, false, nil, nil)
    end
  elseif reason == PropChangeType.Modify then
    newLoc = moveItemInfo.NewLoc
    if newLoc and self:_CheckLocIndexMatch(newLoc) and newLoc.ItemSlot == self.itemSlot then
      if item:GetLastModifyReason() == EItemInfoUpdatedReason.SearchState then
        local bHasScrollToSearchedItem = Module.Looting:HasScrollToSearchedItem()
        if not bHasScrollToSearchedItem then
          Module.Looting:SetHasScrollToSearchedItem(true)
        end
        local bScrollToItem
        if Module.Looting:GetDisableScrollSearchedItem() then
          bScrollToItem = false
        elseif self:IsInRecycleMode() and Module.Inventory.Field.scrollBoxToScrollItem[self._bindScrollBox] == item then
          bScrollToItem = true
        else
          bScrollToItem = not bHasScrollToSearchedItem
        end
        loginfo("InvSlotView:OnItemMove search state change", item.gid, item.name, bScrollToItem)
        self:DispatchIVFrameTask(item, true, false, bScrollToItem)
      else
        self:DispatchIVFrameTask(item, true, true, moveItemInfo.bNeedScrollTo)
      end
    end
  elseif reason == PropChangeType.Move then
    oldLoc = moveItemInfo.OldLoc
    newLoc = moveItemInfo.NewLoc
    local bShouldRemove = oldLoc and self:_CheckLocIndexMatch(oldLoc) and oldLoc.ItemSlot == self.itemSlot
    if bShouldRemove then
      self:DispatchIVFrameTask(item, false, nil, nil)
    end
    local bShouldAdd = newLoc and self:_CheckLocIndexMatch(newLoc) and newLoc.ItemSlot == self.itemSlot
    if bShouldAdd then
      self:DispatchIVFrameTask(item, true, true, moveItemInfo.bNeedScrollTo)
    end
  else
    error("Impossible")
  end
end

-- Original source @InvSlotView.lua, lines 3337-3398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnProcItemsDuringScroll]
InvSlotView.OnProcItemsDuringScroll = function(self, item2Show, item2Recycle)
  if 1 < #item2Show then
    table.sort(item2Show, function(a, b)
      if a == nil or b == nil or a == b then
        return false
      end
      local aLoc = self.itemSlot:GetItemLocation(a)
      local bLoc = self.itemSlot:GetItemLocation(b)
      if aLoc and bLoc then
        return self.itemSlot:CompareLocation(aLoc.SubIndex, aLoc.X, aLoc.Y, bLoc.SubIndex, bLoc.X, bLoc.Y)
      end
      return false
    end)
  end
  for _, item in ipairs(item2Show) do
    self:DispatchIVFrameTask(item, true)
  end
  for _, item in ipairs(item2Recycle) do
    self:DispatchIVFrameTask(item, false)
  end
end

-- Original source @InvSlotView.lua, lines 3400-3413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetScrollDispatchMaxFrameNum]
InvSlotView.GetScrollDispatchMaxFrameNum = function(self)
  local ScrollDispatchMaxFrameNum
  if self.itemSlot:IsDepositorySlot() then
    ScrollDispatchMaxFrameNum = InventoryConfig.ScrollDispatchMaxFrameNumForDepository
  end
  if ScrollDispatchMaxFrameNum == nil then
    if ItemOperaTool.CheckRunWarehouseLogic() then
      ScrollDispatchMaxFrameNum = InventoryConfig.ScrollDispatchMaxFrameNumInWH
    else
      ScrollDispatchMaxFrameNum = InventoryConfig.ScrollDispatchMaxFrameNumInLooting
    end
  end
  return math.max(ScrollDispatchMaxFrameNum, 0)
end

-- Original source @InvSlotView.lua, lines 3415-3428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetScrollDispatchMaxItemNum]
InvSlotView.GetScrollDispatchMaxItemNum = function(self)
  local ScrollDispatchMaxItemNum
  if self.itemSlot:IsDepositorySlot() then
    ScrollDispatchMaxItemNum = InventoryConfig.ScrollDispatchMaxItemNumForDepository
  end
  if ScrollDispatchMaxItemNum == nil then
    if ItemOperaTool.CheckRunWarehouseLogic() then
      ScrollDispatchMaxItemNum = InventoryConfig.ScrollDispatchMaxItemNumInWH
    else
      ScrollDispatchMaxItemNum = InventoryConfig.ScrollDispatchMaxItemNumInLooting
    end
  end
  return math.max(ScrollDispatchMaxItemNum, 1)
end

-- Original source @InvSlotView.lua, lines 3430-3433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:BindScrollBox]
InvSlotView.BindScrollBox = function(self, scrollBox)
  Module.ItemDetail:AddConcernedScrollBox(scrollBox)
  self:BindScrollBox_Base(scrollBox)
end

-- Original source @InvSlotView.lua, lines 3435-3439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnRefreshGrid]
InvSlotView.OnRefreshGrid = function(self, targetSlot)
  if self.itemSlot == targetSlot then
    self:RefreshView()
  end
end

-- Original source @InvSlotView.lua, lines 3441-3443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnInventoryFetchFinished]
InvSlotView.OnInventoryFetchFinished = function(self)
  self:RefreshView()
end

-- Original source @InvSlotView.lua, lines 3451-3455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:OnRefreshSlot]
InvSlotView.OnRefreshSlot = function(self, slot)
  if not slot or self.itemSlot and self.itemSlot == slot then
    self:RefreshView()
  end
end

-- Original source @InvSlotView.lua, lines 3460-3466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetSlotSize]
InvSlotView.GetSlotSize = function(self)
  if self.itemSlot then
    return self.itemSlot:GetSlotSize(self:GetSubSlotId() or ItemConfig.DEFAULT_SLOT_SPACE_INDEX)
  else
    return 0, 0
  end
end

-- Original source @InvSlotView.lua, lines 3468-3490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_GetViewSize]
InvSlotView.GetViewSize = function(self, length, height)
  local finalLength, finalHeight = 0, 0
  if self.itemSlot then
    finalLength, finalHeight = self.itemSlot:GetSlotLayoutData()
    if not IsHD() and not ItemOperaTool.CheckRunWarehouseLogic() and self.itemSlot.SlotType == ESlotType.SafeBoxContainer then
      local MobileSafeBoxMinRows = InvSlotView.MOBILE_SAFEBOX_MIN_ROWS
      if MobileSafeBoxMinRows >= self.itemSlot.Width then
        finalHeight = finalHeight + (MobileSafeBoxMinRows - self.itemSlot.Width) * ItemConfig.DefaultItemViewSize
      end
    end
  else
    finalLength, finalHeight = self:_GetViewSize_Base(length, height)
  end
  if self._showContainerGridLength then
    local defaultLength, defaultHeight = self:_GetViewSize_Base()
    finalLength = math.max(finalLength, defaultLength)
    finalHeight = math.max(finalHeight, defaultHeight)
  end
  return finalLength, finalHeight
end

-- Original source @InvSlotView.lua, lines 3492-3494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetViewSize]
InvSlotView.GetViewSize__L3492_3494 = function(self, length, height)
  return self:_GetViewSize(length, height)
end

-- Original source @InvSlotView.lua, lines 3496-3510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetAllItems]
InvSlotView.GetAllItems = function(self, outRet)
  local ret = outRet or {}
  local loc
  for _, item in ipairs(self.itemSlot:GetItems_RefConst()) do
    if not item:IsInvisibleItem() then
      loc = self.itemSlot:GetItemLocation(item)
      if not self._bShowSub or loc.SubIndex == self:GetSubSlotId() then
        table.insert(ret, item)
      end
    end
  end
  return ret
end

-- Original source @InvSlotView.lua, lines 3512-3542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:ShowMask]
InvSlotView.ShowMask = function(self, bShow)
  self:ShowMask_Base(bShow)
  if IsHD() then
    self.bShownMask = bShow
    self:_RefreshBlankItem()
  end
  if not bShow then
    return
  end
  if self.itemSlot then
    local allSpaces = self.itemSlot:GetSpaceBatch()
    if self.itemSlot:GetSpacesNum() > 1 then
      local i = 1
      for index, space in pairs(allSpaces) do
        local maskImg = self._multiMaskImgs[i]
        maskImg = maskImg or self:_CreateMaskImg()
        self:_SetMaskImg(maskImg, space.startX, space.startY, space.length, space.height)
        i = i + 1
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 3544-3617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_UpdateBgTexData]
InvSlotView.UpdateBgTexData = function(self, bForce)
  bForce = setdefault(bForce, false)
  if not ItemOperaTool.CheckRunWarehouseLogic() and self.itemSlot then
    if self.itemSlot.SlotType ~= ESlotType.NearbyPickups and self.slotSpaceUpdateCount == self.itemSlot.serverUpdateCount and not bForce then
      return
    end
    self.slotSpaceUpdateCount = self.itemSlot.serverUpdateCount
  end
  self:_UpdateBgTexData_Base()
  self:ResetConditionHide()
  if self.itemSlot then
    local allSpaces = self.itemSlot:GetSpaceBatch()
    if self.itemSlot:IsKeyContainerSlot() then
      loginfo("InvSlotView:_UpdateBgTexData ------ KeyContainerSlot")
      local curSpace = allSpaces[self:GetSubSlotId()]
      local tilingImg = self._multiTilingImgs[1]
      local tilingMaterial = tilingImg:GetDynamicMaterial()
      if curSpace then
        local validNum = curSpace.validNum
        local length = curSpace.length
        local height = curSpace.height
        local h = math.floor(validNum / length)
        local l = validNum - h * length
        local tolerance = 0.003
        tilingMaterial:SetScalarParameterValue("MaskX", l / length + tolerance)
        tilingMaterial:SetScalarParameterValue("MaskY", h / height + tolerance)
        local outlineImg = self._multilOutlineImgs[1]
        ULuaExtension.InitSplineAreaWidgetForKeySlotView(outlineImg, validNum, length, InvSlotView.SPLINE_THICKNESS, InvSlotView.SPLINE_COLOR)
      else
        tilingMaterial:SetScalarParameterValue("MaskX", 1)
        tilingMaterial:SetScalarParameterValue("MaskY", 1)
      end
    elseif 1 < self.itemSlot:GetSpacesNum() then
      local i = 1
      for index, space in pairs(allSpaces) do
        loginfo("InvSlotView:_UpdateBgTexData", self.itemSlot:GetSlotGroup(), self.itemSlot.SlotType, index, space.startX, space.startY, space.length, space.height)
        local tilingImg = self._multiTilingImgs[i]
        tilingImg = tilingImg or self:_CreateTilingImg()
        self:_SetTilingImg(tilingImg, space.startX, space.startY, space.length, space.height)
        local outlineImg = self._multilOutlineImgs[i]
        outlineImg = outlineImg or self:_CreateOutlineImg()
        self:_SetOutlineImg(outlineImg, space.startX, space.startY, space.length, space.height)
        i = i + 1
      end
    end
    if IsHD() and WidgetUtil.IsGamepad() then
      self:_InitBlankItem()
    end
  end
end

-- Original source @InvSlotView.lua, lines 3622-3624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnItemOperaModeChanged]
InvSlotView.OnItemOperaModeChanged = function(self, operaMode)
  self:RefreshView(false)
end

-- Original source @InvSlotView.lua, lines 3627-3641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetSubSlotId]
InvSlotView.SetSubSlotId = function(self, subSlotId, bRefreshView)
  local spaceCell = self.itemSlot:GetSpaceByIndex(subSlotId)
  if not spaceCell then
    logwarning(string.format("Not valid sub slot id [%d] for slot [%d]", subSlotId, self.itemSlot.SlotType))
    return
  end
  self._subSlotId = subSlotId
  self._bShowSub = true
  if bRefreshView then
    self:RefreshView()
  end
end

-- Original source @InvSlotView.lua, lines 3643-3645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetSubSlotId]
InvSlotView.GetSubSlotId = function(self)
  return self._bShowSub and self._subSlotId or nil
end

-- Original source @InvSlotView.lua, lines 3649-3651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetHighlightView]
InvSlotView.GetHighlightView = function(self)
  return self._wtHighlight
end

-- Original source @InvSlotView.lua, lines 3654-3662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:PlayHighlightForItem]
InvSlotView.PlayHighlightForItem = function(self, itemWidget)
  if itemWidget then
    if self._bPlayGuideHighlightForItemMove then
      itemWidget:GuideHighlightItem()
    else
      itemWidget:HighlightItem()
    end
  end
end

-- Original source @InvSlotView.lua, lines 3665-3667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:SetPlayGuideHighlightForItemMove]
InvSlotView.SetPlayGuideHighlightForItemMove = function(self, bPlayGuideHighlightForItemMove)
  self._bPlayGuideHighlightForItemMove = bPlayGuideHighlightForItemMove
end

-- Original source @InvSlotView.lua, lines 3670-3674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:StopAllItemsHighlight]
InvSlotView.StopAllItemsHighlight = function(self)
  for item, itemView in pairs(self._allItemViews) do
    itemView:StopHighlightItem()
  end
end

-- Original source @InvSlotView.lua, lines 3676-3693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CheckShouldClearItemViews]
InvSlotView.CheckShouldClearItemViews = function(self)
  if not InvSlotView.bShouldCheckShouldClearItemViews then
    return false
  end
  if not self.itemSlot then
    return false
  end
  local slotGroup = self.itemSlot:GetSlotGroup()
  if slotGroup == ESlotGroup.Player then
    return false
  end
  self:ClearChildren()
  return true
end

-- Original source @InvSlotView.lua, lines 3696-3706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnIVMouseEnter]
InvSlotView.OnIVMouseEnter = function(self, itemView)
  if itemView == nil then
    return
  end
  local item = itemView.item
  local slot = item.InSlot
  if slot == nil then
    return
  end
  Module.Inventory.Field:SetNavStartItemview(itemView)
end

-- Original source @InvSlotView.lua, lines 3708-3710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnIVMouseLeave]
InvSlotView.OnIVMouseLeave = function(self, itemView)
  Module.Inventory.Field:SetNavStartItemview(nil)
end

-- Original source @InvSlotView.lua, lines 3725-3729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetItemLocation]
InvSlotView.GetItemLocation = function(self, item)
  if self.itemSlot then
    return self.itemSlot:GetItemLocation(item)
  end
end

-- Original source @InvSlotView.lua, lines 3731-3736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetItemsPosition]
InvSlotView.GetItemsPosition = function(self)
  if self.itemSlot then
    return self.itemSlot:GetItemsPosition()
  end
  return {}
end

-- Original source @InvSlotView.lua, lines 3742-3765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_InitBlankItem]
InvSlotView.InitBlankItem = function(self)
  if not IsHD() then
    return
  end
  self:_FreeBlankItem()
  self:_FreeFirstRowBlankItem()
  local allSpaces = self.itemSlot:GetSpaceBatch()
  if not allSpaces then
    return
  end
  for index, space in pairs(allSpaces) do
    if self.itemSlot.SlotType > ESlotType.DepositoryStart and self.itemSlot.SlotType < ESlotType.DepositoryEnd then
      self:_CreateTilingBlankItemInInvTab(space, index)
    else
      self:_CreateTilingBlankItem(space, index)
    end
  end
end

-- Original source @InvSlotView.lua, lines 3767-3789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CreateTilingBlankItem]
InvSlotView.CreateTilingBlankItem = function(self, space, spaceIndex)
  if not IsHD() then
    return
  end
  local spaceLength = space.length
  local spaceHeight = space.height
  if spaceLength == 8 and spaceHeight == 200 then
    loginfo("InvSlotView:_CreateTilingBlankItem: Culling Speical Num 8*200")
    return
  end
  for i = 1, spaceLength do
    for j = 1, spaceHeight do
      local spaceX = i - 1
      local spaceY = j - 1
      Facade.LuaFramingManager:RegisterFrameTask(self._FrameCreateBlankItem, self, {
        space,
        spaceIndex,
        spaceX,
        spaceY
      })
    end
  end
end

-- Original source @InvSlotView.lua, lines 3792-3825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_FrameCreateBlankItem]
InvSlotView.FrameCreateBlankItem = function(self, space, spaceIndex, spaceX, spaceY)
  if not IsHD() then
    return
  end
  local textureSize = InvSlotView.DEFAULT_TEXTURE_SIZE
  local locX = space.startX + spaceX * textureSize
  local locY = space.startY + spaceY * textureSize
  local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonBlankItemTemplate, self._cellsContainer)
  if uiIns then
    local commonBlankItem = getfromweak(uiIns)
    if commonBlankItem then
      commonBlankItem:Init(self.itemSlot, spaceIndex, spaceX, spaceY, self, self.bShownMask)
      self:SetViewByAbsPos(commonBlankItem, locX, locY, textureSize, textureSize, true)
      local key = self.itemSlot.GetKeyByPos(spaceX, spaceY, spaceIndex)
      if self._allBlankItemInsID[key] == nil then
        self._allBlankItemInsID[key] = instanceID
      end
      if self._allBlankItem[key] == nil then
        self._allBlankItem[key] = commonBlankItem
      end
      commonBlankItem:UpdateVisibility(true)
    end
  end
end

-- Original source @InvSlotView.lua, lines 3827-3847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_CreateTilingBlankItemInInvTab]
InvSlotView.CreateTilingBlankItemInInvTab = function(self, space, spaceIndex)
  if not IsHD() then
    return
  end
  local spaceLength = space.length
  local spaceHeight = space.height
  if spaceLength == 8 and spaceHeight == 200 then
    loginfo("InvSlotView:_CreateTilingBlankItem: Culling Speical Num 8*200")
    return
  end
  for j = 1, spaceHeight do
    local spaceX = 0
    local spaceY = j - 1
    Facade.LuaFramingManager:RegisterFrameTask(self._FrameCreateBlankItemInInvTab, self, {
      space,
      spaceIndex,
      spaceX,
      spaceY
    })
  end
end

-- Original source @InvSlotView.lua, lines 3850-3887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_FrameCreateBlankItemInInvTab]
InvSlotView.FrameCreateBlankItemInInvTab = function(self, space, spaceIndex, spaceX, spaceY)
  if not IsHD() then
    return
  end
  local textureSize = InvSlotView.DEFAULT_TEXTURE_SIZE
  local locX = space.startX + spaceX * textureSize
  local locY = space.startY + spaceY * textureSize
  local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonBlankItemTemplate, self._cellsContainer)
  if uiIns then
    local commonBlankItem = getfromweak(uiIns)
    if commonBlankItem then
      commonBlankItem:Init(self.itemSlot, spaceIndex, spaceX, spaceY, self, self.bShownMask)
      self:SetViewByAbsPos(commonBlankItem, locX, locY, textureSize, textureSize, true)
      logwarning("yanmingjing:_CreateTilingBlankItem: Create Blank Item: spaceIndex: ", spaceIndex, " spaceX: ", spaceX, " spaceY: ", spaceY, " instanceID: ", instanceID)
      logwarning("yanmingjing:_CreateTilingBlankItem: Create Blank Item: locX: ", locX, " locY: ", locY, " textureSize: ", textureSize)
      local key = self.itemSlot.GetKeyByPos(spaceX, spaceY, spaceIndex)
      if self._firstRowBlankItemInsID[key] == nil then
        self._firstRowBlankItemInsID[key] = instanceID
      end
      if self._firstRowBlankItem[key] == nil then
        self._firstRowBlankItem[key] = commonBlankItem
      end
      if not Module.Inventory.Field:GetIsYMode() then
        commonBlankItem:UpdateVisibility(true)
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 3892-3975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:AddNavBlankItem]
InvSlotView.AddNavBlankItem = function(self, itemView)
  Module.Inventory.Config.Events.evtUpdateAllBlankItemVisibility:Invoke(true)
  if self.itemSlot.SlotType < ESlotType.DepositoryStart or self.itemSlot.SlotType > ESlotType.DepositoryEnd then
    return
  end
  if not WidgetUtil.IsGamepad() then
    return
  end
  if type(itemView) ~= "table" then
    return
  end
  local item = itemView.item
  local slot = item.InSlot
  local loc = slot:GetItemLocation(item)
  local x, y, index = loc.X, loc.Y, loc.SubIndex
  local textureSize = InvSlotView.DEFAULT_TEXTURE_SIZE
  local directions = {
    {
      name = "left",
      dx = -1,
      dy = 0
    },
    {
      name = "right",
      dx = 1,
      dy = 0
    },
    {
      name = "top",
      dx = 0,
      dy = -1
    },
    {
      name = "bottom",
      dx = 0,
      dy = 1
    }
  }
  local originalFocusPositionItem
  for _, dir in ipairs(directions) do
    local absPosX, absPosY = slot:GetAbsLocation(index, x + dir.dx, y + dir.dy)
    loginfo(string.format("yanmingjing:AddBlankNavTarget %s: locX: %d, locY: %d", dir.name, absPosX, absPosY))
    local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonBlankItemTemplate, self._cellsContainer)
    if uiIns then
      local commonBlankItem = getfromweak(uiIns)
      if commonBlankItem then
        commonBlankItem:Init(self.itemSlot, index, x + dir.dx, y + dir.dy, self, false)
        self:SetViewByAbsPos(commonBlankItem, absPosX, absPosY, textureSize, textureSize, false)
        commonBlankItem:SetPositionZ(9999)
        logwarning(string.format("yanmingjing:_CreateTilingBlankItem: Create %s Blank Item: spaceIndex: %d, spaceX: %d, spaceY: %d, instanceID: %d", dir.name, index, x + dir.dx, y + dir.dy, instanceID))
        logwarning(string.format("yanmingjing:_CreateTilingBlankItem: Create %s Blank Item: locX: %d, locY: %d, textureSize: %d", dir.name, absPosX, absPosY, textureSize))
        local key = self.itemSlot.GetKeyByPos(x + dir.dx, y + dir.dy, index)
        if self._NavBlankItemInsID[key] == nil then
          self._NavBlankItemInsID[key] = instanceID
        end
        if self._NavBlankItem[key] == nil then
          self._NavBlankItem[key] = commonBlankItem
        end
        commonBlankItem:UpdateVisibility(false)
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 3978-4036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:AddNavBlankItemOnDragging]
InvSlotView.AddNavBlankItemOnDragging = function(self, touchLogicX, touchLogicY, index)
  self:RemoveNavBlankItemOnDragging()
  if not WidgetUtil.IsGamepad() then
    return
  end
  if self.itemSlot.SlotType < ESlotType.DepositoryStart or self.itemSlot.SlotType > ESlotType.DepositoryEnd then
    return
  end
  local textureSize = InvSlotView.DEFAULT_TEXTURE_SIZE
  local directions = {
    {
      name = "left",
      dx = -1,
      dy = 0
    },
    {
      name = "right",
      dx = 1,
      dy = 0
    },
    {
      name = "top",
      dx = 0,
      dy = -1
    },
    {
      name = "bottom",
      dx = 0,
      dy = 1
    }
  }
  local x = touchLogicX
  local y = touchLogicY
  for _, dir in ipairs(directions) do
    if x + dir.dx >= 0 and x + dir.dx < self.itemSlot.Length and y + dir.dy >= 0 and y + dir.dy < self.itemSlot.Width then
      local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonBlankItemTemplate, self._cellsContainer)
      if uiIns then
        local commonBlankItem = getfromweak(uiIns)
        local absPosX, absPosY = self.itemSlot:GetAbsLocation(index, x + dir.dx, y + dir.dy)
        if commonBlankItem then
          commonBlankItem:Init(self.itemSlot, index, x + dir.dx, y + dir.dy, self, false)
          self:SetViewByAbsPos(commonBlankItem, absPosX, absPosY, textureSize, textureSize, false)
          commonBlankItem:SetPositionZ(9999)
          logwarning(string.format("yanmingjing:_CreateTilingBlankItem: Create %s Blank Item: spaceIndex: %d, spaceX: %d, spaceY: %d, instanceID: %d", dir.name, index, x + dir.dx, y + dir.dy, instanceID))
          logwarning(string.format("yanmingjing:_CreateTilingBlankItem: Create %s Blank Item: locX: %d, locY: %d, textureSize: %d", dir.name, absPosX, absPosY, textureSize))
          local key = self.itemSlot.GetKeyByPos(x + dir.dx, y + dir.dy, index)
          if self._NavBlankItemInsID[key] == nil then
            self._NavBlankItemInsID[key] = instanceID
          end
          if self._NavBlankItem[key] == nil then
            self._NavBlankItem[key] = commonBlankItem
          end
          commonBlankItem:UpdateVisibility(false)
        end
      end
    end
  end
end

-- Original source @InvSlotView.lua, lines 4040-4054.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RemoveNavBlankItemOnDragging]
InvSlotView.RemoveNavBlankItemOnDragging = function(self)
  if self._LastNavBlankItemInsID ~= nil then
    for key, value in pairs(self._LastNavBlankItemInsID) do
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonBlankItemTemplate, value)
      local blankItemIns = getfromweak(weakUIIns)
      if blankItemIns and blankItemIns.ResetItemInfo then
        blankItemIns:ResetItemInfo()
      end
    end
    self._LastNavBlankItemInsID = self._NavBlankItemInsID
    self._LastNavBlankItem = self._NavBlankItem
    self._NavBlankItemInsID = {}
    self._NavBlankItem = {}
  end
end

-- Original source @InvSlotView.lua, lines 4056-4082.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RemoveNavBlankItemOnDragEnd]
InvSlotView.RemoveNavBlankItemOnDragEnd = function(self)
  loginfo("yanmingjing:RemoveNavBlankItemOnDragEnd")
  if self._LastNavBlankItemInsID ~= nil then
    for key, value in pairs(self._LastNavBlankItemInsID) do
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonBlankItemTemplate, value)
      local blankItemIns = getfromweak(weakUIIns)
      if blankItemIns and blankItemIns.ResetItemInfo then
        blankItemIns:ResetItemInfo()
      end
    end
  end
  if self._NavBlankItemInsID ~= nil then
    for key, value in pairs(self._NavBlankItemInsID) do
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonBlankItemTemplate, value)
      local blankItemIns = getfromweak(weakUIIns)
      if blankItemIns and blankItemIns.ResetItemInfo then
        blankItemIns:ResetItemInfo()
      end
    end
  end
  self._LastNavBlankItemInsID = {}
  self._LastNavBlankItem = {}
  self._NavBlankItemInsID = {}
  self._NavBlankItem = {}
end

-- Original source @InvSlotView.lua, lines 4084-4096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_RefreshBlankItem]
InvSlotView.RefreshBlankItem = function(self)
  if not IsHD() then
    return
  end
  if not self._allBlankItem then
    return
  end
end

-- Original source @InvSlotView.lua, lines 4098-4115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_FreeBlankItem]
InvSlotView.FreeBlankItem = function(self)
  if not IsHD() then
    return
  end
  if self._allBlankItemInsID ~= nil then
    for key, value in pairs(self._allBlankItemInsID) do
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonBlankItemTemplate, value)
      local blankItemIns = getfromweak(weakUIIns)
      if blankItemIns and blankItemIns.ResetItemInfo then
        blankItemIns:ResetItemInfo()
      end
    end
    self._allBlankItemInsID = {}
    self._allBlankItem = {}
  end
end

-- Original source @InvSlotView.lua, lines 4117-4136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_FreeFirstRowBlankItem]
InvSlotView.FreeFirstRowBlankItem = function(self)
  if not IsHD() then
    return
  end
  self._firstRowBlankItem = {}
  self._firstRowBlankItemInsID = {}
  if self._firstRowBlankItemInsID ~= nil then
    for key, value in pairs(self._firstRowBlankItemInsID) do
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonBlankItemTemplate, value)
      local blankItemIns = getfromweak(weakUIIns)
      if blankItemIns and blankItemIns.ResetItemInfo then
        blankItemIns:ResetItemInfo()
      end
    end
    self._firstRowBlankItemInsID = {}
    self._firstRowBlankItem = {}
  end
end

-- Original source @InvSlotView.lua, lines 4139-4148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_EnableBlankItem]
InvSlotView.EnableBlankItem = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if self._allBlankItem ~= nil then
    for key, value in pairs(self._allBlankItem) do
      value:UpdateVisibility(false)
    end
  end
end

-- Original source @InvSlotView.lua, lines 4150-4159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_DisableBlankItem]
InvSlotView.DisableBlankItem = function(self)
  if not IsHD() then
    return
  end
  if self._allBlankItem ~= nil then
    for key, value in pairs(self._allBlankItem) do
      value:UpdateVisibility(true)
    end
  end
end

-- Original source @InvSlotView.lua, lines 4161-4173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_EnableFirstRowBlankItem]
InvSlotView.EnableFirstRowBlankItem = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not (self.itemSlot.SlotType >= ESlotType.DepositoryStart) or not (self.itemSlot.SlotType <= ESlotType.DepositoryEnd) then
    return
  end
  if self._firstRowBlankItem ~= nil then
    for key, value in pairs(self._firstRowBlankItem) do
      value:UpdateVisibility(false)
    end
  end
end

-- Original source @InvSlotView.lua, lines 4175-4187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_DisableFirstRowBlankItem]
InvSlotView.DisableFirstRowBlankItem = function(self)
  if not IsHD() then
    return
  end
  if not (self.itemSlot.SlotType >= ESlotType.DepositoryStart) or not (self.itemSlot.SlotType <= ESlotType.DepositoryEnd) then
    return
  end
  if self._firstRowBlankItem ~= nil then
    for key, value in pairs(self._firstRowBlankItem) do
      value:UpdateVisibility(true)
    end
  end
end

-- Original source @InvSlotView.lua, lines 4189-4211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnUpdateAllBlankItemVisibility]
InvSlotView.OnUpdateAllBlankItemVisibility = function(self, bShown, itemView)
  if bShown then
    loginfo("yanmingjing:call _OnUpdateAllBlankItemVisibility:True")
  else
    loginfo("yanmingjing:call _OnUpdateAllBlankItemVisibility:False")
  end
  if not IsHD() then
    return
  end
  if bShown then
    if itemView then
      if itemView.item.InSlot:GetContainerSlotType() == self.itemSlot.SlotType and itemView.item.InSlot:GetSlotGroup() == self.itemSlot:GetSlotGroup() then
        self:_DisableBlankItem()
      else
        self:_EnableBlankItem()
      end
    else
      self:_EnableBlankItem()
    end
  else
    self:_DisableBlankItem()
  end
end

-- Original source @InvSlotView.lua, lines 4213-4222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnUpdateFirstRowBlankItemVisibility]
InvSlotView.OnUpdateFirstRowBlankItemVisibility = function(self, bShown)
  if not IsHD() then
    return
  end
  if bShown then
    self:_EnableFirstRowBlankItem()
  else
    self:_DisableFirstRowBlankItem()
  end
end

-- Original source @InvSlotView.lua, lines 4224-4239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:TrySetFocusToBlankItem]
InvSlotView.TrySetFocusToBlankItem = function(self, ItemLoc)
  if not IsHD() then
    return
  end
  if ItemLoc == nil or WidgetUtil.IsGamepad() == false then
    return
  end
  if ItemLoc.X and ItemLoc.Y and ItemLoc.SubIndex then
    local key = self.itemSlot.GetKeyByPos(ItemLoc.X, ItemLoc.Y, ItemLoc.SubIndex)
    if self._allBlankItem[key] and self._allBlankItem[key].SetFocus then
      WidgetUtil.SetUserFocusToWidget(self._allBlankItem[key], true)
    end
  end
end

-- Original source @InvSlotView.lua, lines 4241-4244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:GetFirstBlankItem]
InvSlotView.GetFirstBlankItem = function(self)
  local key = self.itemSlot.GetKeyByPos(0, 0, 1)
  return self._allBlankItem[key]
end

-- Original source @InvSlotView.lua, lines 4247-4251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:RefreshBlankItem]
InvSlotView.RefreshBlankItem__L4247_4251 = function(self)
  if IsHD() then
    self:_RefreshBlankItem()
  end
end

-- Original source @InvSlotView.lua, lines 4254-4269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnLootObjInitData]
InvSlotView.OnLootObjInitData = function(self, GamePickupType, bDiffrentObj)
  if not bDiffrentObj then
    return
  end
  if self.itemSlot then
    if GamePickupType == EGamePickupType.NearbyDeadBody then
      if self.itemSlot:GetSlotGroup() == ESlotGroup.DeadBody then
        self._slotSizeBox:Collapsed()
      end
    elseif (GamePickupType == EGamePickupType.DropContainer or GamePickupType == EGamePickupType.SceneBox) and self.itemSlot:GetSlotGroup() == ESlotGroup.Nearby and self.itemSlot.SlotType ~= ESlotType.NearbyPickups then
      self._slotSizeBox:Collapsed()
    end
  end
end

-- Original source @InvSlotView.lua, lines 4277-4287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnEnterSellMode]
InvSlotView.OnEnterSellMode = function(self, bEnter, curItemView)
  self:_AddOrRemoveMouseButtonMoveEvent(bEnter, curItemView)
end

-- Original source @InvSlotView.lua, lines 4289-4305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnAddOrRemoveMouseMoveHandle]
InvSlotView.OnAddOrRemoveMouseMoveHandle = function(self, bEnter)
  if IsHD() then
    if bEnter then
      UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._AddMouseMoveByCondition, self)
      UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._RemoveMouseMove, self)
    else
      UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._AddMouseMoveByCondition, self)
      UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._RemoveMouseMove, self)
    end
  elseif bEnter then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._RemoveMouseMove, self)
  else
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._RemoveMouseMove, self)
  end
end

-- Original source @InvSlotView.lua, lines 4307-4337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_AddMouseMoveByCondition]
InvSlotView.AddMouseMoveByCondition = function(self, mouseEvent)
  if not self._bindScrollBox then
    logerror("bindScrollBox is nil, pls check")
    return
  end
  local geometry = self._bindScrollBox:GetCachedGeometry()
  local widgetLocalPos = geometry and geometry:GetAbsolutePosition()
  local WidgetSize = geometry and geometry:GetLocalSize()
  local touchAbsPos = mouseEvent:GetScreenSpacePosition()
  local touchlocalPos = geometry and geometry:AbsoluteToLocal(touchAbsPos)
  local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  local popUIInst = popController and popController:TryGetLastPopUI()
  if popUIInst and popUIInst._cname ~= "WarehouseTopHint_HD" and popUIInst._cname ~= "WarehouseTopHint" then
    return
  end
  local slotViewGeometry = self:GetCachedGeometry()
  if touchlocalPos.X >= 0 and 0 <= touchlocalPos.Y and touchlocalPos.X <= WidgetSize.X and touchlocalPos.Y <= WidgetSize.Y then
    local curItemView = self:GetItemAtLogicPos(slotViewGeometry, mouseEvent)
    if curItemView then
      self:_AddOrRemoveMouseButtonMoveEvent(true, curItemView)
    end
  end
end

-- Original source @InvSlotView.lua, lines 4339-4341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_RemoveMouseMove]
InvSlotView.RemoveMouseMove = function(self)
  self:_AddOrRemoveMouseButtonMoveEvent(false)
end

-- Original source @InvSlotView.lua, lines 4343-4397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_AddOrRemoveMouseButtonMoveEvent]
InvSlotView.AddOrRemoveMouseButtonMoveEvent = function(self, bAdd, curItemView)
  if WidgetUtil.IsGamepad() then
    if bAdd then
      if self._handle and not hasdestroy(self._handle) then
        UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Remove(self._handle)
        self._handle = nil
      end
      self:AddLuaEvent(InventoryConfig.Events.evtSellModeMouseMove, self._OnHandleMouseButtonMoveEvent, self)
      if curItemView then
        curItemView:SetHandleSellModeMouseMove(true)
      end
      self._tempItemViewData = {}
      Module.Inventory.Field:SetMultiState(false)
    elseif not bAdd then
      self:RemoveLuaEvent(InventoryConfig.Events.evtSellModeMouseMove, self)
      InventoryConfig.Events.evtDisableSellModeMouseMove:Invoke()
      if self._handle and not hasdestroy(self._handle) then
        UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Remove(self._handle)
        self._handle = nil
      end
      self._tempItemViewData = nil
    end
  elseif bAdd then
    self:RemoveLuaEvent(InventoryConfig.Events.evtSellModeMouseMove, self)
    if self._handle then
      if not hasdestroy(self._handle) then
        UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Remove(self._handle)
      end
      self._handle = nil
    end
    self._handle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Add(self._OnHandleMouseButtonMoveEvent, self)
    self._tempItemViewData = {}
    Module.Inventory.Field:SetMultiState(false)
    if curItemView and curItemView.item then
      self._tempItemViewData[curItemView.item.gid] = curItemView
      self._lastWidgetGid = curItemView.item.gid
      curItemView:MultiDragging()
    end
  elseif not bAdd then
    if self._handle and not hasdestroy(self._handle) then
      UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Remove(self._handle)
      self._handle = nil
    end
    self:RemoveLuaEvent(InventoryConfig.Events.evtSellModeMouseMove, self)
    InventoryConfig.Events.evtDisableSellModeMouseMove:Invoke()
    self._tempItemViewData = nil
  end
end

-- Original source @InvSlotView.lua, lines 4399-4429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_OnHandleMouseButtonMoveEvent]
InvSlotView.OnHandleMouseButtonMoveEvent = function(self, mouseEvent)
  if not self._bindScrollBox then
    logerror("bindScrollBox is nil, pls check")
    return
  end
  local scrollBoxGeometry = self._bindScrollBox:GetCachedGeometry()
  local widgetLocalPos = scrollBoxGeometry and scrollBoxGeometry:GetAbsolutePosition()
  local WidgetSize = scrollBoxGeometry and scrollBoxGeometry:GetLocalSize()
  local touchAbsPos = mouseEvent:GetScreenSpacePosition()
  local touchlocalPos = scrollBoxGeometry and scrollBoxGeometry:AbsoluteToLocal(touchAbsPos)
  if touchlocalPos.X >= 0 and 0 <= touchlocalPos.Y and touchlocalPos.X <= WidgetSize.X and touchlocalPos.Y <= WidgetSize.Y then
    local geometry = self:GetCachedGeometry()
    local curItemView = self:GetItemAtLogicPos(geometry, mouseEvent)
    if curItemView then
      loginfo("_OnHandleMouseButtonMoveEvent", curItemView.item.name)
      if self._tempItemViewData and not self._tempItemViewData[curItemView.item.gid] then
        self._tempItemViewData[curItemView.item.gid] = curItemView
        curItemView:MultiDragging()
      elseif self._lastWidgetGid ~= curItemView.item.gid then
        self._lastWidgetGid = curItemView.item.gid
        curItemView:MultiDragging()
      end
      self._lastWidgetGid = curItemView.item.gid
    end
  end
end

-- Original source @InvSlotView.lua, lines 4431-4446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_EnableInputTypeChangedHandle]
InvSlotView.EnableInputTypeChangedHandle = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._onNotifyInputTypeChangedHandle then
      self._onNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._InputTypeChangedCallback, self))
    end
  elseif self._onNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._onNotifyInputTypeChangedHandle)
    self._onNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @InvSlotView.lua, lines 4448-4456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.InvSlotView][string:_InputTypeChangedCallback]
InvSlotView.InputTypeChangedCallback = function(self, InputType)
  if not IsHD() then
    return
  end
  self:_RemoveMouseMove()
  if InputType == EGPInputType.Gamepad then
    self:_InitBlankItem()
  end
end

return InvSlotView
