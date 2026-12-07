-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD
-- Debug sources: @LootBackpackPanelV2_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootBackpackPanelV2_HD = {}

-- Original source @LootBackpackPanelV2_HD.lua, lines 34-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:Ctor]
LootBackpackPanelV2_HD.Ctor = function(self)
  self._delayItemMoveHandle = nil
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIScrollBox)
  Module.Inventory:InitItemScrollBoxParams(self._wtMainScrollBox)
  self._wtMainScrollBox:SetAnimateWheelScrolling(false)
  self._wtMainScrollBox:Event("OnUserScrolled", self._OnUserScrolled, self)
  self._wtPriceWidget = self:Wnd("wtPriceWidget", LootPriceWidget)
  self._containerPanels = setmetatable({}, weakmeta)
  self:InitSlotViews()
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:OnShow]
LootBackpackPanelV2_HD.OnShow = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.Looting.Config.Events.evtScrollToItemSlot, self._ScrollToItemSlot, self)
  self:RefreshView(true)
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:OnHide]
LootBackpackPanelV2_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    self._wtMainScrollBox:ScrollToStart()
  end
  self:_EnsureModifiedState()
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 64-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:RefreshView]
LootBackpackPanelV2_HD.RefreshView = function(self, bScrollToTop)
  if bScrollToTop then
    self._wtMainScrollBox:ScrollToStart()
  end
  if LootingLogic.CheckCurrentMapHasKeyChain() then
    self._wtKeyContainerView:SelfHitTestInvisible()
  else
    self._wtKeyContainerView:Collapsed()
  end
  if ItemOperaTool.IsSpecialPropSlotsUnlocked() then
    self._wtSpecialPropsView:SelfHitTestInvisible()
  else
    self._wtSpecialPropsView:Collapsed()
  end
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 81-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:InitSlotViews]
LootBackpackPanelV2_HD.InitSlotViews = function(self)
  local slotGroup = ESlotGroup.Player
  self._wtCHContainerView = self:Wnd("wtCHContainerView", WarehouseContainerPanel_HD)
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer, slotGroup)
  table.insert(self._containerPanels, self._wtCHContainerView)
  self._wtPocketContainerView = self:Wnd("wtPocketContainerView", WarehouseContainerPanel_HD)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket, slotGroup)
  table.insert(self._containerPanels, self._wtPocketContainerView)
  self._wtBagContainerView = self:Wnd("wtBagContainerView", WarehouseContainerPanel_HD)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer, slotGroup)
  table.insert(self._containerPanels, self._wtBagContainerView)
  self._wtSafeBoxContainerView = self:Wnd("wtSafeBoxContainerView", WarehouseContainerPanel_HD)
  self._wtSafeBoxContainerView:InitContainerSlot(ESlotType.SafeBoxContainer, slotGroup)
  table.insert(self._containerPanels, self._wtSafeBoxContainerView)
  self._wtKeyContainerView = self:Wnd("wtKeyContainerView", WarehouseKeyContainerPanel_HD)
  self._wtKeyContainerView:BindScrollBox(self._wtMainScrollBox)
  self._wtSpecialPropsView = self:Wnd("wtSpecialPropsView", SpecialPropsView)
  for _, containerPanel in ipairs(self._containerPanels) do
    if containerPanel ~= self._wtSafeBoxContainerView then
      containerPanel:BindScrollBox(self._wtMainScrollBox)
    end
  end
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:GetPriceWidget]
LootBackpackPanelV2_HD.GetPriceWidget = function(self)
  return self._wtPriceWidget
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 111-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:FindItemViewByGID]
LootBackpackPanelV2_HD.FindItemViewByGID = function(self, gid)
  for _, view in ipairs(self._containerPanels) do
    local itemView = view:FindItemViewByGID(gid)
    if itemView then
      return itemView
    end
  end
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:_DelayProcessItemMove]
LootBackpackPanelV2_HD.DelayProcessItemMove = function(self, itemMoveInfo, reason)
  local targetScroll2Widget = self:FindItemViewByGID(itemMoveInfo.item.gid)
  LootingLogic.ScrollToTargetWidget(self._wtMainScrollBox, itemMoveInfo, reason, targetScroll2Widget)
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 126-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:_ScrollToItemSlot]
LootBackpackPanelV2_HD.ScrollToItemSlot = function(self, slotType, slotGroup)
  if slotGroup ~= ESlotGroup.Player then
    return
  end
  local targetScroll2Widget
  if slotType == ESlotType.ChestHanging or slotType == ESlotType.ChestHangingContainer then
    targetScroll2Widget = self._wtCHContainerView
  elseif slotType == ESlotType.Pocket then
    targetScroll2Widget = self._wtPocketContainerView
  elseif slotType == ESlotType.Bag or slotType == ESlotType.BagContainer then
    targetScroll2Widget = self._wtBagContainerView
  elseif slotType == ESlotType.KeyChain or slotType == ESlotType.KeyChainContainer then
    targetScroll2Widget = self._wtKeyContainerView
  elseif slotType == ESlotType.SafeBox or slotType == ESlotType.SafeBoxContainer then
    targetScroll2Widget = self._wtSafeBoxContainerView
  end
  if targetScroll2Widget then
    self._wtMainScrollBox:EndInertialScrolling()
    self._wtMainScrollBox:ScrollWidgetIntoView(targetScroll2Widget, true, EDescendantScrollDestination.IntoView)
  end
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 148-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:_OnItemMove]
LootBackpackPanelV2_HD.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  local newLoc = itemMoveInfo.NewLoc
  local newSlot = newLoc and newLoc.ItemSlot or nil
  local oldLoc = itemMoveInfo.OldLoc
  local oldSlot = oldLoc and oldLoc.ItemSlot or nil
  local reason = itemMoveInfo.Reason
  if newSlot then
    if LootBackpackPanelV2_HD.SLOTS_2_SCROLL_TO[newSlot.SlotType] and newSlot:GetSlotGroup() == ESlotGroup.Player then
      self:_DelayProcessItemMove(itemMoveInfo, reason)
    end
    if IsHD() and WidgetUtil.IsGamepad() and newSlot:GetSlotGroup() == ESlotGroup.Nearby then
      InventoryNavManager.TryFocusPendingNearbyLitterDefaultFocus()
    end
  end
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 173-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:_OnUserScrolled]
LootBackpackPanelV2_HD.OnUserScrolled = function(self, offset)
  if self._bDisableScroll and self._lockOffset then
    self._wtMainScrollBox:SetScrollOffset(self._lockOffset)
  end
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 179-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:SetScrollEnable]
LootBackpackPanelV2_HD.SetScrollEnable = function(self, bEnable)
  self._bDisableScroll = not bEnable
  self._lockOffset = self._wtMainScrollBox:GetScrollOffset()
end

-- Original source @LootBackpackPanelV2_HD.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootBackpackPanelV2_HD][string:_EnsureModifiedState]
LootBackpackPanelV2_HD.EnsureModifiedState = function(self)
  self:SetScrollEnable(true)
end

return LootBackpackPanelV2_HD
