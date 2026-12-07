-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent
-- Debug sources: @ItemMarkStatusComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemMarkStatusComponent = {}

-- Original source @ItemMarkStatusComponent.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent][string:Ctor]
ItemMarkStatusComponent.Ctor = function(self, markWidget)
  self._wtMarkWidget = markWidget
  self._id = nil
  self._gid = nil
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMarkStatusChanged, self._OnItemMarkStatusChanged, self)
end

-- Original source @ItemMarkStatusComponent.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent][string:Destroy]
ItemMarkStatusComponent.Destroy = function(self)
  self._wtMarkWidget:Release()
  self:RemoveAllLuaEvent()
end

-- Original source @ItemMarkStatusComponent.lua, lines 30-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent][string:SetItemInfo]
ItemMarkStatusComponent.SetItemInfo = function(self, id, gid)
  self._id = id
  self._gid = gid
  self:_RefreshComponent()
end

-- Original source @ItemMarkStatusComponent.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent][string:SetItemGid]
ItemMarkStatusComponent.SetItemGid = function(self, gid)
  self._gid = gid
  self:_RefreshComponent()
end

-- Original source @ItemMarkStatusComponent.lua, lines 43-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent][string:_RefreshComponent]
ItemMarkStatusComponent.RefreshComponent = function(self)
  if self._wtMarkWidget and self._id then
    local inventoryServer = Server.InventoryServer
    local bMark = inventoryServer:CheckItemMarked(self._id)
    if bMark then
      local bShow = true
      if not ItemOperaTool.CheckRunWarehouseLogic() and self._gid then
        local item = Server.LootingServer:GetItemDataByGid(self._gid)
        local inSlot = item.InSlot
        if inSlot:GetSlotGroup() == ESlotGroup.Player then
          bShow = false
        end
      end
      if bShow then
        self._wtMarkWidget:SelfHitTestInvisible()
      else
        self._wtMarkWidget:Collapsed()
      end
    else
      self._wtMarkWidget:Collapsed()
    end
  else
    self._wtMarkWidget:Collapsed()
  end
end

-- Original source @ItemMarkStatusComponent.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent][string:_OnItemMarkStatusChanged]
ItemMarkStatusComponent.OnItemMarkStatusChanged = function(self, id)
  if self._id == id then
    self:_RefreshComponent()
  end
end

return ItemMarkStatusComponent
