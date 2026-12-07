-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel
-- Debug sources: @ItemSplitPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemSplitPanel = {}

-- Original source @ItemSplitPanel.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:Ctor]
ItemSplitPanel.Ctor = function(self)
  self._wtSizeBox = self:Wnd("SizeBox", UIWidgetBase)
  self._wtItemDetailSplitView = self:Wnd("wtItemDetailSplitView", ItemSplitDetailSplitView)
end

-- Original source @ItemSplitPanel.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:OnInitExtraData]
ItemSplitPanel.OnInitExtraData = function(self, ...)
  self._wtItemDetailSplitView:OnInitExtraData(...)
end

-- Original source @ItemSplitPanel.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:OnShow]
ItemSplitPanel.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  local gameInst = GetGameInstance()
  self._ButtonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonDownEvent, self)
end

-- Original source @ItemSplitPanel.lua, lines 27-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:OnHide]
ItemSplitPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
  local gameInst = GetGameInstance()
  if self._ButtonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._ButtonDownHandle)
    self._ButtonDownHandle = nil
  end
  local itemView = Module.CommonWidget:GetAssignedItemView(self:_GetItem())
  if itemView then
    if ItemOperaTool.CheckRunWarehouseLogic() then
      Module.Inventory:DoSelectItemInWH(itemView, false)
    else
      Module.Looting:DoSelectItem(itemView, false, false)
    end
  end
end

-- Original source @ItemSplitPanel.lua, lines 44-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:UpdateSplitViewPosition]
ItemSplitPanel.UpdateSplitViewPosition = function(self, parentWidget, deltaSpacing)
  if parentWidget == nil then
    return
  end
  deltaSpacing = setdefault(deltaSpacing, 5)
  local detailViewPos, detailViewAlignment = Module.ItemDetail:GetNewTipsPosTypeForItemSplit(self, self._wtSizeBox, parentWidget, nil, true, deltaSpacing, 1.0, 60)
  self._wtSizeBox.Slot:SetAlignment(detailViewAlignment)
  self._wtSizeBox.Slot:SetPosition(detailViewPos)
  self._wtSizeBox:SetRenderTransformPivot(detailViewAlignment)
  self._wtSizeBox:SetRenderOpacity(1)
end

-- Original source @ItemSplitPanel.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:_GetItem]
ItemSplitPanel.GetItem = function(self)
  return self._wtItemDetailSplitView:GetItem()
end

-- Original source @ItemSplitPanel.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:GetRealWidget]
ItemSplitPanel.GetRealWidget = function(self)
  return self._wtItemDetailSplitView
end

-- Original source @ItemSplitPanel.lua, lines 66-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:_OnHandleMouseButtonDownEvent]
ItemSplitPanel.OnHandleMouseButtonDownEvent = function(self, mouseEvent)
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self._wtItemDetailSplitView, absolutePoint)
  if not bInside then
    Module.ItemDetail:CloseItemSplitPanel()
    Module.ItemDetail:CloseItemSellPanel()
  end
end

-- Original source @ItemSplitPanel.lua, lines 76-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemSplitPanel][string:_OnItemMove]
ItemSplitPanel.OnItemMove = function(self, itemMoveInfo)
  local item = itemMoveInfo.item
  if self:_GetItem() == item then
    Module.ItemDetail:CloseItemSplitPanel()
  end
end

return ItemSplitPanel
