-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel
-- Debug sources: @WarehouseContainerPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseContainerPanel = {}

-- Original source @WarehouseContainerPanel.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:Ctor].<upvalue:fPostItemRefresh>
WarehouseContainerPanel.Ctor = function(itemView)
  itemView:EnableComponent(Module.CommonWidget.Config.EIVWarehouseTempComponent.TopLeftIconText, false)
end

-- Original source @WarehouseContainerPanel.lua, lines 28-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:Ctor]
WarehouseContainerPanel.Ctor__L28_45 = function(self)
  self.bindContainerSlot = nil
  self.bindEquipSlot = nil
  self.hoverDescription = ""
  self.hoverHandle = nil
  self.equipmentType = 0
  self._wtEquipSlotView = self:Wnd("wtEquipSlotView", WarehouseEquipSlotView)
  self._wtEquipSlotView:BindPostRefreshFunc(fPostItemRefresh)
  self._wtContainerSlotView = self:Wnd("wtContainerSlotView", InvSlotView)
  self._wtContainerSlotView:SetSlotMaxPreviewSize(self.SlotMaxPreviewSize, 0)
  self._wtCapacityText = self:Wnd("wtCapacityText", UITextBlock)
  self._wtColonText = self:Wnd("wtColonText", UITextBlock)
  self._wtHoverBtn = self:Wnd("wtHoverBtn", DFCheckBoxOnly)
  self._wtHoverBtn:SetPreciseTap()
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowDescriptionTip, self._OnHideDescriptionTip)
end

-- Original source @WarehouseContainerPanel.lua, lines 47-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:OnShow]
WarehouseContainerPanel.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtSlotSpaceChange, self._OnSlotSpaceChange, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtUpdateItemUnitSize, self._OnUnitSizeUpdate, self)
  self:RefreshView(true)
  self:_CheckContainerSlotVisibility()
  self:_CheckTipsBtnVisibility()
  self._wtHoverBtn:SetIsChecked(false)
end

-- Original source @WarehouseContainerPanel.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:OnHide]
WarehouseContainerPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self._wtHoverBtn:SetIsChecked(false)
  self:_OnHideDescriptionTip()
end

-- Original source @WarehouseContainerPanel.lua, lines 67-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:InitContainerSlot]
WarehouseContainerPanel.InitContainerSlot = function(self, containerSlotType, slotGroup)
  if self.itemSlot and self.itemSlot:GetSlotGroup() == ESlotGroup.CollectionRoom then
    return
  end
  if slotGroup == ESlotGroup.Player and Module.Looting:IsCreatingUIForCollectionRoom() then
    slotGroup = ESlotGroup.CollectionRoom
  end
  self.bindContainerSlot = Server.InventoryServer:GetSlot(containerSlotType, slotGroup)
  self._wtContainerSlotView:InitServerSlot(containerSlotType, slotGroup)
  if slotGroup == ESlotGroup.DeadBody and containerSlotType ~= ESlotType.ArchiveContainer then
    self._wtHoverBtn:Collapsed()
  else
    self._wtHoverBtn:SelfHitTestInvisible()
  end
  local equipmentType = 0
  if containerSlotType == ESlotType.Pocket or containerSlotType == ESlotType.ArchiveContainer then
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.NoEquipSlot
  elseif self.bindContainerSlot == Server.LootingServer:GetDropContainerSlot() then
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.DropContainer
  elseif slotGroup == ESlotGroup.Nearby then
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.PickupsOrBox
  elseif slotGroup == ESlotGroup.Rental_1 or slotGroup == ESlotGroup.Rental_2 or slotGroup == ESlotGroup.Rental_3 then
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.MainPickupsOrBox
  else
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.WithEquipSlot
  end
  if self.equipmentType ~= equipmentType then
    self:SetType(equipmentType)
    self.equipmentType = equipmentType
  end
  local equipSlotType = self.bindContainerSlot:GetContainerType()
  if equipSlotType then
    self.bindEquipSlot = Server.InventoryServer:GetSlot(equipSlotType, slotGroup)
    self._wtEquipSlotView:InitServerSlot(equipSlotType, slotGroup)
  end
  self.hoverDescription = InventoryConfig.MapSlotType2HoverDescription[containerSlotType]
  self:_CheckContainerSlotVisibility()
  self:RefreshView()
end

-- Original source @WarehouseContainerPanel.lua, lines 119-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:RefreshView]
WarehouseContainerPanel.RefreshView = function(self, bScrollToTop)
  local equipSlotViewPanel = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtEquipSlotView)
  local coefficient = 1.4
  local bRentalPanel = false
  if self._wtEquipSlotView:CDDL_GetSlot() then
    local slotGroup = self._wtEquipSlotView:CDDL_GetSlot():GetSlotGroup()
    if slotGroup == ESlotGroup.Rental_1 or slotGroup == ESlotGroup.Rental_2 or slotGroup == ESlotGroup.Rental_3 then
      coefficient = 1
      bRentalPanel = true
    end
  end
  equipSlotViewPanel:SetSize(FVector2D(coefficient * ItemConfig.DefaultItemViewSize, coefficient * ItemConfig.DefaultItemViewSize))
  self._wtEquipSlotView:BP_SetLineColor(bRentalPanel)
  self._wtEquipSlotView:RefreshView()
  self._wtContainerSlotView:RefreshView(bScrollToTop)
  self:_RefreshCapacity()
end

-- Original source @WarehouseContainerPanel.lua, lines 139-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_OnUnitSizeUpdate]
WarehouseContainerPanel.OnUnitSizeUpdate = function(self)
  local equipSlotViewPanel = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtEquipSlotView)
  local coefficient = 1.4
  local bRentalPanel = false
  if self._wtEquipSlotView:CDDL_GetSlot() then
    local slotGroup = self._wtEquipSlotView:CDDL_GetSlot():GetSlotGroup()
    if slotGroup == ESlotGroup.Rental_1 or slotGroup == ESlotGroup.Rental_2 or slotGroup == ESlotGroup.Rental_3 then
      coefficient = 1
      bRentalPanel = true
    end
  end
  equipSlotViewPanel:SetSize(FVector2D(coefficient * ItemConfig.DefaultItemViewSize, coefficient * ItemConfig.DefaultItemViewSize))
end

-- Original source @WarehouseContainerPanel.lua, lines 154-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:FindItemViewByGID]
WarehouseContainerPanel.FindItemViewByGID = function(self, gid)
  local item = self._wtEquipSlotView:GetEquipItem()
  if item and item.gid == gid then
    return self._wtEquipSlotView:GetMainItemView()
  end
  return self._wtContainerSlotView:GetViewByGID(gid)
end

-- Original source @WarehouseContainerPanel.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:RefreshCapacity]
WarehouseContainerPanel.RefreshCapacity = function(self)
  self:_RefreshCapacity()
end

-- Original source @WarehouseContainerPanel.lua, lines 168-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_RefreshCapacity]
WarehouseContainerPanel.RefreshCapacity__L168_177 = function(self, moveItemInfo)
  if self.bindContainerSlot then
    local capacity = self.bindContainerSlot:GetUsedCapacity()
    local totalCapacity = self.bindContainerSlot:GetTotalCapacity()
    if 0 < totalCapacity then
      self._wtCapacityText:SetText(string.format(InventoryConfig.Loc.ContainerPanelCapacityTextMobile, capacity, totalCapacity))
    end
  end
end

-- Original source @WarehouseContainerPanel.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_OnItemMove]
WarehouseContainerPanel.OnItemMove = function(self, moveItemInfo)
  self:_RefreshCapacity(moveItemInfo)
end

-- Original source @WarehouseContainerPanel.lua, lines 183-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_OnSlotSpaceChange]
WarehouseContainerPanel.OnSlotSpaceChange = function(self, targetSlot)
  if self.bindContainerSlot == targetSlot then
    self:_CheckContainerSlotVisibility()
  end
end

-- Original source @WarehouseContainerPanel.lua, lines 189-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_CheckContainerSlotVisibility]
WarehouseContainerPanel.CheckContainerSlotVisibility = function(self)
  if self.bindContainerSlot then
    local bShowContainerSlotView = self.bindContainerSlot:GetTotalCapacity() > 0
    if bShowContainerSlotView then
      self._wtContainerSlotView:Visible()
      if not Module.Looting.Config.SlotsHideCapacityText[self.bindContainerSlot.SlotType] then
        self._wtColonText:SelfHitTestInvisible()
        self._wtCapacityText:SelfHitTestInvisible()
      else
        self._wtColonText:Collapsed()
        self._wtCapacityText:Collapsed()
      end
    else
      self._wtContainerSlotView:Collapsed()
      self._wtColonText:Collapsed()
      self._wtCapacityText:Collapsed()
    end
  end
end

-- Original source @WarehouseContainerPanel.lua, lines 211-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_CheckTipsBtnVisibility]
WarehouseContainerPanel.CheckTipsBtnVisibility = function(self)
  if self.bindContainerSlot then
    local slotGroup = self.bindContainerSlot:GetSlotGroup()
    local slotType = self.bindContainerSlot.SlotType
    if slotGroup == ESlotGroup.DeadBody and slotType ~= ESlotType.ArchiveContainer then
      self._wtHoverBtn:Collapsed()
    else
      self._wtHoverBtn:SelfHitTestInvisible()
    end
  end
end

-- Original source @WarehouseContainerPanel.lua, lines 223-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_OnShowDescriptionTip]
WarehouseContainerPanel.OnShowDescriptionTip = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle)
    self.hoverHandle = nil
  end
  self.hoverHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = self.hoverDescription
      }
    }
  }, self._wtDFTipsAnchor)
  self._wtHoverBtn:SetIsChecked(true)
end

-- Original source @WarehouseContainerPanel.lua, lines 236-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_OnHideDescriptionTip]
WarehouseContainerPanel.OnHideDescriptionTip = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  self._wtHoverBtn:SetIsChecked(false)
end

-- Original source @WarehouseContainerPanel.lua, lines 244-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:_OnCheckStateChanged]
WarehouseContainerPanel.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDescriptionTip()
  else
    self:_OnHideDescriptionTip()
  end
end

-- Original source @WarehouseContainerPanel.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:GetEquipSlotView]
WarehouseContainerPanel.GetEquipSlotView = function(self)
  return self._wtEquipSlotView
end

-- Original source @WarehouseContainerPanel.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:GetContainerSlotView]
WarehouseContainerPanel.GetContainerSlotView = function(self)
  return self._wtContainerSlotView
end

-- Original source @WarehouseContainerPanel.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:GetCapacityText]
WarehouseContainerPanel.GetCapacityText = function(self)
  return self._wtCapacityText
end

-- Original source @WarehouseContainerPanel.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:PrecreateItemViews]
WarehouseContainerPanel.PrecreateItemViews = function(self, precreateNum)
  self._wtContainerSlotView:PrecreateItemViews(precreateNum)
end

-- Original source @WarehouseContainerPanel.lua, lines 273-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:SetHoverBtnVisible]
WarehouseContainerPanel.SetHoverBtnVisible = function(self, bVisible)
  if bVisible then
    self._wtHoverBtn:SelfHitTestInvisible()
  else
    self._wtHoverBtn:Collapsed()
  end
end

-- Original source @WarehouseContainerPanel.lua, lines 286-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:HideBottomRightComp]
WarehouseContainerPanel.HideBottomRightComp = function(self)
  local equipSlotView = self._wtEquipSlotView:GetMainItemView()
  if equipSlotView then
    local function hideBRComp()
      equipSlotView:EnableComponent(Module.CommonWidget.Config.EIVWarehouseTempComponent.BottomRightIconText, false)
    end
    
    equipSlotView:BindPostRefreshFunc(hideBRComp)
  end
end

-- Original source @WarehouseContainerPanel.lua, lines 296-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:BindScrollBox]
WarehouseContainerPanel.BindScrollBox = function(self, scrollBox)
  self._wtEquipSlotView:BindScrollBox(scrollBox)
  self._wtContainerSlotView:BindScrollBox(scrollBox)
end

-- Original source @WarehouseContainerPanel.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:AddLootingMezzanine]
WarehouseContainerPanel.AddLootingMezzanine = function(self, bIsBoss)
  self._wtContainerSlotView:AddLootingMezzanine(bIsBoss)
end

-- Original source @WarehouseContainerPanel.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:RemoveLootingMezzanine]
WarehouseContainerPanel.RemoveLootingMezzanine = function(self)
  self._wtContainerSlotView:RemoveLootingMezzanine()
end

-- Original source @WarehouseContainerPanel.lua, lines 309-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel][string:SetAsyncLoadSubUI]
WarehouseContainerPanel.SetAsyncLoadSubUI = function(self, bAsync)
  self._wtEquipSlotView:SetAsyncLoadSubUI(bAsync)
end

return WarehouseContainerPanel
