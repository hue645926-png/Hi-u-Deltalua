-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD
-- Debug sources: @LootingLitter_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingLitter_HD = {}

-- Original source @LootingLitter_HD.lua, lines 12-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:Ctor]
LootingLitter_HD.Ctor = function(self)
  self._wtContainerPanel = self:Wnd("WBP_WarehouseContainerPanel_Pc", WarehouseContainerPanel_HD)
  self._wtContainerPanel:PrecreateItemViews(LootingConfig.ITEMVIEW_PRELOAD_NUM[ESlotType.NearbyContainer])
  self._wtMainScrollBox = self:Wnd("DFScrollBox_0", UIScrollBox)
  self._instanceId = nil
end

-- Original source @LootingLitter_HD.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:OnShow]
LootingLitter_HD.OnShow = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtShowLootingMezzanine, self._OnShowLootingMezzanine, self)
end

-- Original source @LootingLitter_HD.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:OnHide]
LootingLitter_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self._wtContainerPanel:RemoveLootingMezzanine()
  self._wtMainScrollBox:ScrollToStart()
end

-- Original source @LootingLitter_HD.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:OnClose]
LootingLitter_HD.OnClose = function(self)
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @LootingLitter_HD.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:InitContainerSlot]
LootingLitter_HD.InitContainerSlot = function(self, containerSlotType, slotGroup)
  InventoryNavManager.nearbyView = {}
  self._wtContainerPanel:InitContainerSlot(containerSlotType, slotGroup)
end

-- Original source @LootingLitter_HD.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:FindItemViewByGID]
LootingLitter_HD.FindItemViewByGID = function(self, gid)
  return self._wtContainerPanel:FindItemViewByGID(gid)
end

-- Original source @LootingLitter_HD.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:_DelayProcessItemMove]
LootingLitter_HD.DelayProcessItemMove = function(self, itemMoveInfo, reason)
  local targetScroll2Widget = self:FindItemViewByGID(itemMoveInfo.item.gid)
  LootingLogic.ScrollToTargetWidget(self._wtMainScrollBox, itemMoveInfo, reason, targetScroll2Widget)
end

-- Original source @LootingLitter_HD.lua, lines 50-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:_OnItemMove]
LootingLitter_HD.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  local newLoc = itemMoveInfo.NewLoc
  local newSlot = newLoc and newLoc.ItemSlot or nil
  local oldLoc = itemMoveInfo.OldLoc
  local oldSlot = oldLoc and oldLoc.ItemSlot or nil
  local reason = itemMoveInfo.Reason
  if newSlot and newSlot.SlotType == ESlotType.NearbyPickups then
    self:_DelayProcessItemMove(itemMoveInfo, reason)
  end
  local newSlotGroup = newSlot and newSlot.GetSlotGroup and newSlot:GetSlotGroup() or nil
  if IsHD() and WidgetUtil.IsGamepad() and newSlotGroup == ESlotGroup.Nearby then
    InventoryNavManager.TryFocusPendingNearbyLitterDefaultFocus()
  end
end

-- Original source @LootingLitter_HD.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingLitter_HD][string:_OnShowLootingMezzanine]
LootingLitter_HD.OnShowLootingMezzanine = function(self, bIsBoss)
  self._wtContainerPanel:AddLootingMezzanine(bIsBoss)
end

return LootingLitter_HD
