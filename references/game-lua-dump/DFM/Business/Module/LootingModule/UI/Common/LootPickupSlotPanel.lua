-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel
-- Debug sources: @LootPickupSlotPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootPickupSlotPanel = {}

-- Original source @LootPickupSlotPanel.lua, lines 21-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:Ctor]
LootPickupSlotPanel.Ctor = function(self)
  self._wtUpMask = self:Wnd("wtUpMask", UIWidgetBase)
  self._wtDownMask = self:Wnd("wtDownMask", UIWidgetBase)
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIWidgetBase)
  if not IsHD() then
    self._wtMainScrollBox:SetScrollWidgetIntoViewIfOnEdge(false)
  end
  if IsHD() then
    self._wtMainScrollBox:Event("OnUserScrolled", self._CheckScrollBoxAtBottom, self)
    self._wtScrollMask = self:Wnd("wtScrollMask", UIWidgetBase)
  end
  self._wtPickupSlotView = self:Wnd("wtPickupSlotView", InvSlotView)
  self._wtPickupSlotView:SetSlotMaxPreviewSize(5)
  self._wtPickupSlotView:BindSelfPostRefreshFunc(CreateCallBack(self._PostSlotRefresh, self))
  self._wtPickupSlotView:PrecreateItemViews(LootingConfig.ITEMVIEW_PRELOAD_NUM[ESlotType.DeadbodyLootBox])
  self._wtPickupSlotView:SetExtraPadding()
  self:_InitAutoScrollWidget()
end

-- Original source @LootPickupSlotPanel.lua, lines 43-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:Destroy]
LootPickupSlotPanel.Destroy = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
end

-- Original source @LootPickupSlotPanel.lua, lines 52-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:OnShow]
LootPickupSlotPanel.OnShow = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self._autoScrollWidget:EnableComponent(true)
  self:RefreshView()
  if IsHD() then
    Timer.DelayCall(0, self._CheckScrollBoxAtBottom, self)
  end
end

-- Original source @LootPickupSlotPanel.lua, lines 65-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:OnHide]
LootPickupSlotPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self._autoScrollWidget:EnableComponent(false)
end

-- Original source @LootPickupSlotPanel.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:OnInitExtraData]
LootPickupSlotPanel.OnInitExtraData = function(self)
end

-- Original source @LootPickupSlotPanel.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:RefreshView]
LootPickupSlotPanel.RefreshView = function(self, bScrollToStart)
  bScrollToStart = setdefault(bScrollToStart, true)
  if bScrollToStart then
    self._wtMainScrollBox:EndInertialScrolling()
    self._wtMainScrollBox:ScrollToStart()
  end
  self._wtPickupSlotView:RefreshView(bScrollToStart)
end

-- Original source @LootPickupSlotPanel.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:InitServerSlot]
LootPickupSlotPanel.InitServerSlot = function(self, slotType, slotGroup)
  self._wtPickupSlotView:InitServerSlot(slotType, slotGroup)
end

-- Original source @LootPickupSlotPanel.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:FindItemViewByGID]
LootPickupSlotPanel.FindItemViewByGID = function(self, gid)
  local itemView = self._wtPickupSlotView:GetViewByGID(gid)
  return itemView
end

-- Original source @LootPickupSlotPanel.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:GetLootMarkAreaWidget]
LootPickupSlotPanel.GetLootMarkAreaWidget = function(self)
  return self._wtPickupSlotView._cellsContainer
end

-- Original source @LootPickupSlotPanel.lua, lines 111-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:_InitAutoScrollWidget]
LootPickupSlotPanel.InitAutoScrollWidget = function(self)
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

-- Original source @LootPickupSlotPanel.lua, lines 126-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:_DelayProcessItemMove]
LootPickupSlotPanel.DelayProcessItemMove = function(self, itemMoveInfo, reason)
  local targetScroll2Widget = self._wtPickupSlotView:GetViewByItem(itemMoveInfo.item)
  LootingLogic.ScrollToTargetWidget(self._wtMainScrollBox, itemMoveInfo, reason, targetScroll2Widget)
end

-- Original source @LootPickupSlotPanel.lua, lines 131-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:_OnItemMove]
LootPickupSlotPanel.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  local newLoc = itemMoveInfo.NewLoc
  local newSlot = newLoc and newLoc.ItemSlot or nil
  local reason = itemMoveInfo.Reason
  if newSlot and newSlot == self._wtPickupSlotView.itemSlot then
    self:_DelayProcessItemMove(itemMoveInfo, reason)
  end
end

-- Original source @LootPickupSlotPanel.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:_OnMarkSelectionModeChange]
LootPickupSlotPanel.OnMarkSelectionModeChange = function(self)
  self:RefreshView(false)
end

-- Original source @LootPickupSlotPanel.lua, lines 150-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:_PostSlotRefresh]
LootPickupSlotPanel.PostSlotRefresh = function(self)
  local allItemViews = {}
  for item, itemView in pairs(self._wtPickupSlotView:GetAllItemViews()) do
    table.insert(allItemViews, itemView)
  end
  Module.Looting:ProcessGuideLogic(allItemViews, true)
end

-- Original source @LootPickupSlotPanel.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootPickupSlotPanel][string:_CheckScrollBoxAtBottom]
LootPickupSlotPanel.CheckScrollBoxAtBottom = function(self)
  LootingLogic.CheckScrollBoxMaskLogic(self._wtMainScrollBox, self._wtScrollMask)
end

return LootPickupSlotPanel
