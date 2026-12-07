-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase
-- Debug sources: @FastEquipItemBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipItemBase = {}

-- Original source @FastEquipItemBase.lua, lines 18-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:Ctor]
FastEquipItemBase.Ctor = function(self)
  self._wtImageSwicth = self:Wnd("IconSwitcher", UIWidgetSwitcher)
  self._wtItemIcon = self:Wnd("ItemIcon", UIImage)
  self._wtEmptyIcon = self:Wnd("EmptyIcon", UIImage)
  self._wtStateSwicther = self:Wnd("StateSwitcher", UIWidgetSwitcher)
  self._wtFastEquipFlag = self:Wnd("FastEquipFlag", UIImage)
  self._wtLabelMark = self:Wnd("wtLabelMark", UIImage)
  self._wtMarkStateImg = self:Wnd("_wtMarkStateImg", UIImage)
  self._markStatusComponent = ItemMarkStatusComponent:New(self._wtLabelMark)
  self.itemSlot = nil
  self.bSelected = false
  self.bDraggable = false
  self:SetCppValue("bHandleClick", true)
  self:SetCppValue("bHandleDrop", true)
  self:SetCppValue("bHandleDrag", true)
end

-- Original source @FastEquipItemBase.lua, lines 36-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:SetSocketInfo]
FastEquipItemBase.SetSocketInfo = function(self, socketInfo, parentNode, rootItem)
  self._wtStateSwicther:Collapsed()
  self._wtFastEquipFlag:Collapsed()
  self.itemSlot = Server.InventoryServer:GetSlot(ESlotType.ChestHanging)
  self.socketInfo = socketInfo
  self._parentNode = parentNode
  self.rootItem = rootItem
  self:RefreshDraggable()
  if self.socketInfo:HasAttachItem() then
    self.item = ItemBase:NewIns(self.socketInfo.AttachItemId, 1, self.socketInfo.AttachGid)
    local attachProp = WeaponAssemblyTool.FindChildPropByGid(self.rootItem:GetRawPropInfo(), self.socketInfo.AttachGid)
    self.item:SetRawPropInfo(attachProp)
    self.item:SetAdapterData(self.rootItem, self.socketInfo.SocketId)
  else
    self.item = nil
  end
  if self._markStatusComponent then
    self._markStatusComponent:SetItemInfo(self.socketInfo.AttachItemId)
  end
end

-- Original source @FastEquipItemBase.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:SetItemState]
FastEquipItemBase.SetItemState = function(self, bValid)
  self._wtStateSwicther:SelfHitTestInvisible()
  self._wtStateSwicther:SetActiveWidgetIndex(bValid and 0 or 1)
end

-- Original source @FastEquipItemBase.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:SetItemValidState]
FastEquipItemBase.SetItemValidState = function(self, bValid)
  self:SetItemState(bValid)
end

-- Original source @FastEquipItemBase.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:SetDraggable]
FastEquipItemBase.SetDraggable = function(self, bDraggable)
  self.bDraggable = setdefault(bDraggable, false)
end

-- Original source @FastEquipItemBase.lua, lines 73-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:RefreshDraggable]
FastEquipItemBase.RefreshDraggable = function(self)
  if not self.socketInfo:IsShowPart() then
    self._wtEmptyIcon:AsyncSetImagePath(self.socketInfo.IconPath)
    self._wtImageSwicth:SetActiveWidgetIndex(1)
    self:SetCppValue("bHandleDrag", false)
  else
    if not Facade.GameFlowManager:CheckIsInFrontEnd() then
      if Module.FastEquip:HasFastEquipFlag(self.socketInfo.AttachItemId) then
        self._wtFastEquipFlag:SelfHitTestInvisible()
        self:SetCppValue("bHandleDrag", self.bDraggable)
      else
        self:SetCppValue("bHandleDrag", false)
      end
    else
      self:SetCppValue("bHandleDrag", self.bDraggable)
    end
    self.Desc = WeaponAssemblyTool.ItemId_To_NewDesc(self.socketInfo.AttachItemId)
    RuntimeIconTool.SetIconByDesc(self.Desc, self._wtItemIcon)
    self._wtImageSwicth:SetActiveWidgetIndex(0)
  end
end

-- Original source @FastEquipItemBase.lua, lines 102-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:OnClose]
FastEquipItemBase.OnClose = function(self)
end

-- Original source @FastEquipItemBase.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:SetSelect]
FastEquipItemBase.SetSelect = function(self, bSelect)
  self.bSelected = bSelect
  self:RefreshSelectView(bSelect)
end

-- Original source @FastEquipItemBase.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:RefreshSelectView]
FastEquipItemBase.RefreshSelectView = function(self, bSelect)
end

-- Original source @FastEquipItemBase.lua, lines 117-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:LuaCall_OnItemDrop]
FastEquipItemBase.LuaCall_OnItemDrop = function(self, operation)
end

-- Original source @FastEquipItemBase.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:GetSocketInfo]
FastEquipItemBase.GetSocketInfo = function(self)
  return self.socketInfo
end

-- Original source @FastEquipItemBase.lua, lines 126-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:OnDragDetected]
FastEquipItemBase.OnDragDetected = function(self, InGeometry, InDragDropEvent, operation)
  if not self.socketInfo then
    return
  end
  if self.socketInfo.AttachItemId <= 0 then
    return
  end
  local previewItem = Module.CommonWidget:GetOrCreateDragItemView()
  local geometry = self:GetCachedGeometry()
  local viewSize = geometry:GetLocalSize()
  viewSize.X = viewSize.X * ItemView.TRIGGER_DRAG_SCALE.X
  viewSize.Y = viewSize.Y * ItemView.TRIGGER_DRAG_SCALE.Y
  if Module.CommonWidget:IsInMultiSelectedMode() then
    previewItem:SetMultipleItems(#Module.CommonWidget:GetSelectedItems(), viewSize.X, viewSize.Y)
  else
    previewItem:SetItem(self.item, viewSize.X, viewSize.Y)
  end
  operation.WidgetReference = self
  operation.DefaultDragVisual = previewItem
  return operation
end

-- Original source @FastEquipItemBase.lua, lines 157-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:OnDragEnter]
FastEquipItemBase.OnDragEnter = function(self, InGeometry, InDragDropEvent, operation)
  local dragItemView = operation.DefaultDragVisual
  if not dragItemView then
    return
  end
  local Item = dragItemView.item
  if not Item then
    return
  end
  local adapterFeature = Item:GetFeature(EFeatureType.Adapter)
  if adapterFeature and adapterFeature:IsAdapter() and self.socketInfo:CheckValidInstall(Item.id) then
    local CanEquip = Module.FastEquip:CheckFastEquip(Item, self.rootItem)
    self:SetItemState(CanEquip)
  else
    self:SetItemState(false)
  end
end

-- Original source @FastEquipItemBase.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:OnDragLeave]
FastEquipItemBase.OnDragLeave = function(self, InDragDropEvent, operation)
  self._wtStateSwicther:Collapsed()
end

-- Original source @FastEquipItemBase.lua, lines 175-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipItemBase][string:OnDrop]
FastEquipItemBase.OnDrop = function(self, InGeometry, InDragDropEvent, operation)
  self._wtStateSwicther:Collapsed()
  local dragItemView = operation.DefaultDragVisual
  if not dragItemView then
    return
  end
  local item = dragItemView.item
  if not item then
    return
  end
  local adapterFeature = item:GetFeature(EFeatureType.Adapter)
  if adapterFeature and adapterFeature:IsAdapter() then
    if not Module.FastEquip:CheckFastEquip(item, self.rootItem, true) then
      return
    end
    Module.FastEquip:FastEquip(item, self.rootItem, self.socketInfo)
  end
end

return FastEquipItemBase
