-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ContainerPreviewPanel
-- Debug sources: @ContainerPreviewPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ContainerPreviewPanel = {}

-- Original source @ContainerPreviewPanel.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ContainerPreviewPanel][string:Ctor]
ContainerPreviewPanel.Ctor = function(self)
  self._wtRootWindow = self:Wnd("wtRootWindow", UIWidgetBase)
  self._wtCloseBtn = self._wtRootWindow:Wnd("wtCloseBtn", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
end

-- Original source @ContainerPreviewPanel.lua, lines 17-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ContainerPreviewPanel][string:OnInitExtraData]
ContainerPreviewPanel.OnInitExtraData = function(self, containerItem)
  local refContainerSlotType = containerItem:GetRefContainerSlotType()
  if refContainerSlotType then
    Server.InventoryServer:GetSlot(refContainerSlotType, ESlotGroup.ItemDetailPreview, containerItem.id)
    self._wtContainerSlotView:InitServerSlot(refContainerSlotType, ESlotGroup.ItemDetailPreview)
  else
    Server.InventoryServer:GetSlot(ESlotType.BagContainer, ESlotGroup.ItemDetailPreview, containerItem.id)
    self._wtContainerSlotView:InitServerSlot(ESlotType.BagContainer, ESlotGroup.ItemDetailPreview)
  end
  self._wtContainerSlotView:RefreshView()
end

-- Original source @ContainerPreviewPanel.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ContainerPreviewPanel][string:_OnCloseBtnClick]
ContainerPreviewPanel.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

return ContainerPreviewPanel
