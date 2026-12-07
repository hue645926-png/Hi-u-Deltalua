-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel
-- Debug sources: @LootBackpackPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootBackpackPanel = {}

-- Original source @LootBackpackPanel.lua, lines 33-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:Ctor]
LootBackpackPanel.Ctor = function(self)
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIScrollBox)
  if not IsHD() then
    self._wtMainScrollBox:SetScrollWidgetIntoViewIfOnEdge(false)
  end
  self._wtUpMask = self:Wnd("wtUpMask", UIWidgetBase)
  self._wtDownMask = self:Wnd("wtDownMask", UIWidgetBase)
  self._wtHintPanel = self:Wnd("wtHintPanel", UIWidgetBase)
  self._containerPanels = setmetatable({}, weakmeta)
  self:InitSlotViews()
  self.bDeadbody = false
end

-- Original source @LootBackpackPanel.lua, lines 51-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:Destroy]
LootBackpackPanel.Destroy = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
end

-- Original source @LootBackpackPanel.lua, lines 62-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:OnShow]
LootBackpackPanel.OnShow = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragStart, self._OnDragStart, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDrop, self._OnDragEnd, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtGlobalItemDragCancelled, self._OnDragEnd, self)
  self:RefreshView()
end

-- Original source @LootBackpackPanel.lua, lines 73-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:OnHide]
LootBackpackPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @LootBackpackPanel.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:OnInitExtraData]
LootBackpackPanel.OnInitExtraData = function(self)
end

-- Original source @LootBackpackPanel.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:SetIsDeadbody]
LootBackpackPanel.SetIsDeadbody = function(self, bDeadbody)
  self.bDeadbody = bDeadbody
  local slotGroup = self.bDeadbody and ESlotGroup.DeadBody or ESlotGroup.Player
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer, slotGroup)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket, slotGroup)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer, slotGroup)
  self._wtArchiveContainerView:InitContainerSlot(ESlotType.ArchiveContainer, slotGroup)
end

-- Original source @LootBackpackPanel.lua, lines 98-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:InitSlotViews]
LootBackpackPanel.InitSlotViews = function(self)
  self._wtCHContainerView = self:Wnd("wtCHContainerView", WarehouseContainerPanel)
  self._wtCHContainerView:PrecreateItemViews(LootingConfig.ITEMVIEW_PRELOAD_NUM[ESlotType.ChestHangingContainer])
  table.insert(self._containerPanels, self._wtCHContainerView)
  self._wtPocketContainerView = self:Wnd("wtPocketContainerView", WarehouseContainerPanel)
  self._wtPocketContainerView:PrecreateItemViews(LootingConfig.ITEMVIEW_PRELOAD_NUM[ESlotType.Pocket])
  table.insert(self._containerPanels, self._wtPocketContainerView)
  self._wtBagContainerView = self:Wnd("wtBagContainerView", WarehouseContainerPanel)
  self._wtBagContainerView:PrecreateItemViews(LootingConfig.ITEMVIEW_PRELOAD_NUM[ESlotType.BagContainer])
  table.insert(self._containerPanels, self._wtBagContainerView)
  self._wtArchiveContainerView = self:Wnd("wtArchiveContainerView", WarehouseContainerPanel)
  self._wtArchiveContainerView:PrecreateItemViews(LootingConfig.ITEMVIEW_PRELOAD_NUM[ESlotType.ArchiveContainer])
  table.insert(self._containerPanels, self._wtArchiveContainerView)
end

-- Original source @LootBackpackPanel.lua, lines 116-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:RefreshView]
LootBackpackPanel.RefreshView = function(self, bScrollToStart)
  bScrollToStart = setdefault(bScrollToStart, true)
  if bScrollToStart then
    self._wtMainScrollBox:ScrollToStart()
  end
  self._wtCHContainerView:RefreshView()
  self._wtPocketContainerView:RefreshView()
  self._wtBagContainerView:RefreshView()
  self._wtArchiveContainerView:RefreshView()
  if self.bDeadbody and Module.Looting:CheckDeadbodyShouldHaveArchiveContainer() then
    self._wtArchiveContainerView:SelfHitTestInvisible()
  else
    self._wtArchiveContainerView:Collapsed()
  end
end

-- Original source @LootBackpackPanel.lua, lines 135-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:FindItemViewByGID]
LootBackpackPanel.FindItemViewByGID = function(self, gid)
  for _, view in ipairs(self._containerPanels) do
    local itemView = view:FindItemViewByGID(gid)
    if itemView then
      return itemView
    end
  end
end

-- Original source @LootBackpackPanel.lua, lines 151-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:_DelayProcessItemMove]
LootBackpackPanel.DelayProcessItemMove = function(self, itemMoveInfo, reason)
  local targetScroll2Widget = self:FindItemViewByGID(itemMoveInfo.item.gid)
  LootingLogic.ScrollToTargetWidget(self._wtMainScrollBox, itemMoveInfo, reason, targetScroll2Widget)
end

-- Original source @LootBackpackPanel.lua, lines 157-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:_OnItemMove]
LootBackpackPanel.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  local newLoc = itemMoveInfo.NewLoc
  local newSlot = newLoc and newLoc.ItemSlot or nil
  local oldLoc = itemMoveInfo.OldLoc
  local oldSlot = oldLoc and oldLoc.ItemSlot or nil
  local reason = itemMoveInfo.Reason
  if newSlot and not self.bDeadbody and LootBackpackPanel.SLOTS_2_SCROLL_TO[newSlot.SlotType] then
    self:_DelayProcessItemMove(itemMoveInfo, reason)
  end
end

-- Original source @LootBackpackPanel.lua, lines 177-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:_InitAutoScrollWidget]
LootBackpackPanel.InitAutoScrollWidget = function(self)
  local param = {}
  param.upMask = self._wtUpMask
  param.downMask = self._wtDownMask
  param.scrollSpeed = DFMGlobalConst.GetDepositConstNumber("AutoScrollSpeed", Module.Inventory.Config.AUTO_SCROLL_SPEED)
  param.bindScrollBox = self._wtMainScrollBox
  param.fScrollCallback = nil
  param.scrollCaller = nil
  self._autoScrollWidget = Module.CommonWidget:CreateScrollComponent(param, self)
  self._autoScrollWidget:SetConstantAccelerationMode(LootingConfig.SCROLL_ACCELERATION, LootingConfig.SCROLL_MIN_SPEED, LootingConfig.SCROLL_MAX_SPEED)
end

-- Original source @LootBackpackPanel.lua, lines 193-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:_ScrollToItemSlot]
LootBackpackPanel.ScrollToItemSlot = function(self, slotType, slotGroup)
  if slotGroup == ESlotGroup.DeadBody == not self.bDeadbody then
    return
  end
  local targetScroll2Widget
  if slotType == ESlotType.ChestHanging or slotType == ESlotType.ChestHangingContainer then
    targetScroll2Widget = self._wtCHContainerView
  elseif slotType == ESlotType.Pocket then
    targetScroll2Widget = self._wtPocketContainerView
  elseif slotType == ESlotType.Bag or slotType == ESlotType.BagContainer then
    targetScroll2Widget = self._wtBagContainerView
  end
  if targetScroll2Widget then
    self._wtMainScrollBox:EndInertialScrolling()
    self._wtMainScrollBox:ScrollWidgetIntoView(targetScroll2Widget, true, EDescendantScrollDestination.IntoView)
  end
end

-- Original source @LootBackpackPanel.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:_OnDragStart]
LootBackpackPanel.OnDragStart = function(self)
  local scrollOffsetEnd = self._wtMainScrollBox:GetScrollOffsetOfEnd()
  local tolerance = 0.1
  if 0.1 < scrollOffsetEnd then
    self._wtUpMask:SetVisibility(ESlateVisibility.Visible)
    self._wtDownMask:SetVisibility(ESlateVisibility.Visible)
  end
end

-- Original source @LootBackpackPanel.lua, lines 220-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:_OnDragEnd]
LootBackpackPanel.OnDragEnd = function(self)
  self._wtUpMask:SetVisibility(ESlateVisibility.Collapsed)
  self._wtDownMask:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @LootBackpackPanel.lua, lines 225-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:_OnMarkSelectionModeChange]
LootBackpackPanel.OnMarkSelectionModeChange = function(self)
  self:RefreshView(false)
end

-- Original source @LootBackpackPanel.lua, lines 229-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:SetHandleMouseDrag]
LootBackpackPanel.SetHandleMouseDrag = function(self, bHandleMouseDrag)
  bHandleMouseDrag = setdefault(bHandleMouseDrag, true)
  self._wtMainScrollBox:SetHandleMouseDrag(bHandleMouseDrag)
end

-- Original source @LootBackpackPanel.lua, lines 234-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:GetSlotViewByType]
LootBackpackPanel.GetSlotViewByType = function(self, slotType)
  if slotType == ESlotType.ChestHanging or slotType == ESlotType.ChestHangingContainer then
    return self._wtCHContainerView
  elseif slotType == ESlotType.Pocket then
    return self._wtPocketContainerView
  elseif slotType == ESlotType.Bag or slotType == ESlotType.BagContainer then
    return self._wtBagContainerView
  elseif slotType == ESlotType.ArchiveContainer then
    return self._wtArchiveContainerView
  end
end

-- Original source @LootBackpackPanel.lua, lines 246-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootBackpackPanel][string:BindScrollBox]
LootBackpackPanel.BindScrollBox = function(self, scrollBox)
  for _, containerPanel in ipairs(self._containerPanels) do
    containerPanel:GetContainerSlotView():BindScrollBox(scrollBox)
  end
end

return LootBackpackPanel
