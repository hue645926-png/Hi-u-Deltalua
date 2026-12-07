-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD
-- Debug sources: @LootDeadbodyPanel_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootDeadbodyPanel_HD = {}

-- Original source @LootDeadbodyPanel_HD.lua, lines 22-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:Ctor]
LootDeadbodyPanel_HD.Ctor = function(self)
  self._delayItemMoveHandle = nil
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIScrollBox)
  self._wtMainScrollBox:Event("OnUserScrolled", self._CheckScrollBoxAtBottom, self)
  self._wtMainScrollBox:SetAnimateWheelScrolling(false)
  self._wtScrollMask = self:Wnd("wtScrollMask", UIWidgetBase)
  self._wtLootCurrencyWidget = self:Wnd("WBP_LootPriceWidget_V2_Pc", LootCurrencyWidget)
  self._containerPanels = setmetatable({}, weakmeta)
  self._wtDeadbodyEquipPanel = self:Wnd("wtDeadbodyEquipPanel", LootEquipPanel_HD)
  self._wtDeadbodyEquipPanel:BindScrollBox(self._wtMainScrollBox)
  self:InitSlotViews()
  for _, containerPanel in ipairs(self._containerPanels) do
    containerPanel:BindScrollBox(self._wtMainScrollBox)
  end
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:OnShowBegin]
LootDeadbodyPanel_HD.OnShowBegin = function(self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.Looting.Config.Events.evtScrollToItemSlot, self._ScrollToItemSlot, self)
  self:RefreshAppearance()
  self:RefreshView()
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:OnHide]
LootDeadbodyPanel_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self._wtMainScrollBox:ScrollToStart()
  self:_EnsureModifiedState()
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 55-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:RefreshView]
LootDeadbodyPanel_HD.RefreshView = function(self)
  self._wtDeadbodyEquipPanel:RefreshView()
  self._wtLootCurrencyWidget:RefreshView()
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 60-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:RefreshAppearance]
LootDeadbodyPanel_HD.RefreshAppearance = function(self)
  self._wtMainScrollBox:ScrollToStart()
  if Module.Looting:CheckDeadbodyShouldHaveArchiveContainer() then
    self._wtArchiveContainerView:SelfHitTestInvisible()
  else
    self._wtArchiveContainerView:Collapsed()
  end
  self:_CheckScrollBoxAtBottom()
  self._wtLootCurrencyWidget:RefreshView()
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 72-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:InitSlotViews]
LootDeadbodyPanel_HD.InitSlotViews = function(self)
  self._wtCHContainerView = self:Wnd("wtCHContainerView", WarehouseContainerPanel_HD)
  self._wtCHContainerView:InitContainerSlot(ESlotType.ChestHangingContainer, ESlotGroup.DeadBody)
  table.insert(self._containerPanels, self._wtCHContainerView)
  self._wtPocketContainerView = self:Wnd("wtPocketContainerView", WarehouseContainerPanel_HD)
  self._wtPocketContainerView:InitContainerSlot(ESlotType.Pocket, ESlotGroup.DeadBody)
  table.insert(self._containerPanels, self._wtPocketContainerView)
  self._wtArchiveContainerView = self:Wnd("wtArchiveContainerView", WarehouseContainerPanel_HD)
  self._wtArchiveContainerView:InitContainerSlot(ESlotType.ArchiveContainer, ESlotGroup.DeadBody)
  table.insert(self._containerPanels, self._wtArchiveContainerView)
  self._wtBagContainerView = self:Wnd("wtBagContainerView", WarehouseContainerPanel_HD)
  self._wtBagContainerView:InitContainerSlot(ESlotType.BagContainer, ESlotGroup.DeadBody)
  table.insert(self._containerPanels, self._wtBagContainerView)
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 87-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:_ScrollToItemSlot]
LootDeadbodyPanel_HD.ScrollToItemSlot = function(self, slotType, slotGroup)
  if slotGroup ~= ESlotGroup.DeadBody then
    return
  end
  local targetScroll2Widget = self._wtDeadbodyEquipPanel:GetSlotViewByType(slotType)
  if not targetScroll2Widget then
    if slotType == ESlotType.ChestHanging or slotType == ESlotType.ChestHangingContainer then
      targetScroll2Widget = self._wtCHContainerView
    elseif slotType == ESlotType.Pocket then
      targetScroll2Widget = self._wtPocketContainerView
    elseif slotType == ESlotType.Bag or slotType == ESlotType.BagContainer then
      targetScroll2Widget = self._wtBagContainerView
    elseif slotType == ESlotType.ArchiveContainer then
      targetScroll2Widget = self._wtArchiveContainerView
    end
  end
  if targetScroll2Widget then
    self._wtMainScrollBox:EndInertialScrolling()
    self._wtMainScrollBox:ScrollWidgetIntoView(targetScroll2Widget, true, EDescendantScrollDestination.IntoView)
  end
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 109-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:FindItemViewByGID]
LootDeadbodyPanel_HD.FindItemViewByGID = function(self, gid)
  local itemView = self._wtDeadbodyEquipPanel:FindItemViewByGID(gid)
  if not itemView then
    for _, view in ipairs(self._containerPanels) do
      local itemView = view:FindItemViewByGID(gid)
      if itemView then
        return itemView
      end
    end
  end
  return itemView
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 122-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:_PostSlotRefresh]
LootDeadbodyPanel_HD.PostSlotRefresh = function(self)
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 137-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:_CheckScrollBoxAtBottom]
LootDeadbodyPanel_HD.CheckScrollBoxAtBottom = function(self)
  LootingLogic.CheckScrollBoxMaskLogic(self._wtMainScrollBox, self._wtScrollMask)
  if self._bDisableScroll and self._lockScrollOffset then
    self._wtMainScrollBox:ScrollToOffset(self._lockScrollOffset)
  end
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 145-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:SetScrollEnable]
LootDeadbodyPanel_HD.SetScrollEnable = function(self, bEnable)
  self._bDisableScroll = not bEnable
  self._lockScrollOffset = self._wtMainScrollBox:GetScrollOffset()
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:_EnsureModifiedState]
LootDeadbodyPanel_HD.EnsureModifiedState = function(self)
  self:SetScrollEnable(true)
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 155-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:_DelayProcessItemMove]
LootDeadbodyPanel_HD.DelayProcessItemMove = function(self, itemMoveInfo, reason)
  local targetScroll2Widget = self:FindItemViewByGID(itemMoveInfo.item.gid)
  LootingLogic.ScrollToTargetWidget(self._wtMainScrollBox, itemMoveInfo, reason, targetScroll2Widget)
end

-- Original source @LootDeadbodyPanel_HD.lua, lines 160-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UIHD.LootDeadbodyPanel_HD][string:_OnItemMove]
LootDeadbodyPanel_HD.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  local newLoc = itemMoveInfo.NewLoc
  local newSlot = newLoc and newLoc.ItemSlot or nil
  local oldLoc = itemMoveInfo.OldLoc
  local oldSlot = oldLoc and oldLoc.ItemSlot or nil
  local reason = itemMoveInfo.Reason
  if newSlot and newSlot:GetSlotGroup() == ESlotGroup.DeadBody then
    self:_DelayProcessItemMove(itemMoveInfo, reason)
  end
end

return LootDeadbodyPanel_HD
