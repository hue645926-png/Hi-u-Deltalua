-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD
-- Debug sources: @WarehouseContainerPanel_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseContainerPanel_HD = {}

-- Original source @WarehouseContainerPanel_HD.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:Ctor].<upvalue:fPostItemRefresh>
WarehouseContainerPanel_HD.Ctor = function(itemView)
  itemView:EnableComponent(Module.CommonWidget.Config.EIVWarehouseTempComponent.TopLeftIconText, false)
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 44-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:Ctor]
WarehouseContainerPanel_HD.Ctor__L44_74 = function(self)
  self.bindContainerSlot = nil
  self.bindEquipSlot = nil
  self.description = ""
  self.hoverDescription = ""
  self.hoverHandle = nil
  self._wtEquipSlotView = self:Wnd("wtEquipSlotView", WarehouseEquipSlotView)
  self._wtEquipSlotView:BindPostRefreshFunc(fPostItemRefresh)
  self._wtContainerSlotView = self:Wnd("wtContainerSlotView", InvSlotView)
  self._wtContainerSlotView:SetSlotMaxPreviewSize(self.SlotMaxPreviewSize, 0)
  self._wtCapacityText = self:Wnd("wtCapacityText", UITextBlock)
  self._wtColonText = self:Wnd("wtColonText", UITextBlock)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHover, self._OnUnhovered)
  if self._wtDFTipsAnchor.AttachModeHD then
    self._TipAnchorAttachMode = self._wtDFTipsAnchor.AttachModeHD
  end
  self._wtHoverBtn = self:Wnd("wtHoverBtn", DFCheckBoxOnly)
  self._wtHoverBtn._wtCheckBox:SetCppValue("IsFocusable", false)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtContainerSlotView)
  self.defaultContainerPos = canvasSlot:GetPosition()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 76-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:OnShow]
WarehouseContainerPanel_HD.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtSlotSpaceChange, self._OnSlotSpaceChange, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIChanged, self._OnPopUIChanged, self)
  self:RefreshView(true)
  self:_CheckContainerSlotVisibility()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:OnHide]
WarehouseContainerPanel_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 90-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:InitContainerSlot]
WarehouseContainerPanel_HD.InitContainerSlot = function(self, containerSlotType, slotGroup)
  if self.bindContainerSlot and self.bindContainerSlot:GetSlotGroup() == ESlotGroup.CollectionRoom then
    return
  end
  if slotGroup == ESlotGroup.Player then
    if Module.Looting:IsCreatingUIForCollectionRoom() then
      slotGroup = ESlotGroup.CollectionRoom
    elseif ItemOperaTool.CheckRunSolChallengeMode() then
      slotGroup = ESlotGroup.SOLChallenge
    end
  end
  self.bindContainerSlot = Server.InventoryServer:GetSlot(containerSlotType, slotGroup)
  self._wtContainerSlotView:InitServerSlot(containerSlotType, slotGroup)
  if slotGroup == ESlotGroup.DeadBody and containerSlotType ~= ESlotType.ArchiveContainer then
    self._wtHoverBtn:Collapsed()
  else
    self._wtHoverBtn:Visible()
  end
  local equipmentType = 0
  if containerSlotType == ESlotType.Pocket or containerSlotType == ESlotType.ArchiveContainer then
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.NoEquipSlot
  elseif self.bindContainerSlot == Server.LootingServer:GetDropContainerSlot() then
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.DropContainer
  elseif slotGroup == ESlotGroup.Nearby then
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.PickupsOrBox
  else
    equipmentType = LootingConfig.WarehouseContainerPanelTypeIndex.WithEquipSlot
  end
  self:SetCppValue("Type Equipment", equipmentType)
  self:BP_SetStyle()
  local equipSlotType = self.bindContainerSlot:GetContainerType()
  if containerSlotType ~= ESlotType.Pocket and containerSlotType ~= ESlotType.ArchiveContainer and equipSlotType then
    self.bindEquipSlot = Server.InventoryServer:GetSlot(equipSlotType, slotGroup)
    self._wtEquipSlotView:InitServerSlot(equipSlotType, slotGroup)
  end
  self.hoverDescription = InventoryConfig.MapSlotType2HoverDescription[containerSlotType]
  self:_CheckContainerSlotVisibility()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 139-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:RefreshView]
WarehouseContainerPanel_HD.RefreshView = function(self, bScrollToTop)
  self._wtEquipSlotView:RefreshView()
  self._wtContainerSlotView:RefreshView(bScrollToTop)
  self:_RefreshCapacity()
  InventoryNavManager.RegisterSlotView(self._wtEquipSlotView)
  InventoryNavManager.RegisterSlotView(self._wtContainerSlotView)
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 147-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:FindItemViewByGID]
WarehouseContainerPanel_HD.FindItemViewByGID = function(self, gid)
  local item = self._wtEquipSlotView:GetEquipItem()
  if item and item.gid == gid then
    return self._wtEquipSlotView:GetMainItemView()
  end
  return self._wtContainerSlotView:GetViewByGID(gid)
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:RefreshCapacity]
WarehouseContainerPanel_HD.RefreshCapacity = function(self)
  self:_RefreshCapacity()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 161-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:_RefreshCapacity]
WarehouseContainerPanel_HD.RefreshCapacity__L161_170 = function(self, moveItemInfo)
  if self.bindContainerSlot then
    local capacity = self.bindContainerSlot:GetUsedCapacity()
    local totalCapacity = self.bindContainerSlot:GetTotalCapacity()
    if 0 < totalCapacity then
      self._wtCapacityText:SetText(string.format(InventoryConfig.Loc.ContainerPanelCapacityText, capacity, totalCapacity))
    end
  end
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:_OnItemMove]
WarehouseContainerPanel_HD.OnItemMove = function(self, moveItemInfo)
  self:_RefreshCapacity(moveItemInfo)
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 176-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:_OnSlotSpaceChange]
WarehouseContainerPanel_HD.OnSlotSpaceChange = function(self, targetSlot)
  if self.bindContainerSlot == targetSlot then
    self:_CheckContainerSlotVisibility()
  end
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 182-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:_CheckContainerSlotVisibility]
WarehouseContainerPanel_HD.CheckContainerSlotVisibility = function(self)
  if self.bindContainerSlot then
    local bShowContainerSlotView = self.bindContainerSlot:GetTotalCapacity() > 0
    if bShowContainerSlotView then
      self._wtContainerSlotView:Visible()
      if not Module.Looting.Config.SlotsHideCapacityText[self.bindContainerSlot.SlotType] then
        self._wtCapacityText:SelfHitTestInvisible()
        self._wtColonText:SelfHitTestInvisible()
      else
        self._wtCapacityText:Collapsed()
        self._wtColonText:Collapsed()
      end
    else
      self._wtContainerSlotView:Collapsed()
      self._wtCapacityText:Collapsed()
      self._wtColonText:Collapsed()
    end
  end
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 204-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:_OnHover]
WarehouseContainerPanel_HD.OnHover = function(self)
  if self._wtDFTipsAnchor and WidgetUtil.IsGamepad() == false then
    if self._TipAnchorAttachMode then
      self._wtDFTipsAnchor:SetCppValue("AttachModeHD", self._TipAnchorAttachMode)
    else
      self._wtDFTipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Mouse)
    end
  end
  if not self._wtDFTipsAnchor then
    return
  end
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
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
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 228-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:_OnUnhovered]
WarehouseContainerPanel_HD.OnUnhovered = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 236-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:OnHoverTipByGamepad]
WarehouseContainerPanel_HD.OnHoverTipByGamepad = function(self)
  if WidgetUtil.IsGamepad() and self._wtDFTipsAnchor then
    self._wtDFTipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Static)
  end
  self:_OnHover()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:OnUnHoverTipByGamepad]
WarehouseContainerPanel_HD.OnUnHoverTipByGamepad = function(self)
  self:_OnUnhovered()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:GetEquipSlotView]
WarehouseContainerPanel_HD.GetEquipSlotView = function(self)
  return self._wtEquipSlotView
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:GetContainerSlotView]
WarehouseContainerPanel_HD.GetContainerSlotView = function(self)
  return self._wtContainerSlotView
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:GetCapacityText]
WarehouseContainerPanel_HD.GetCapacityText = function(self)
  return self._wtCapacityText
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:PrecreateItemViews]
WarehouseContainerPanel_HD.PrecreateItemViews = function(self, precreateNum)
  self._wtContainerSlotView:PrecreateItemViews(precreateNum)
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 268-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:SetHoverBtnVisible]
WarehouseContainerPanel_HD.SetHoverBtnVisible = function(self, bVisible)
  if bVisible then
    self._wtHoverBtn:SelfHitTestInvisible()
  else
    self._wtHoverBtn:Collapsed()
  end
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 282-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:HideBottomRightComp]
WarehouseContainerPanel_HD.HideBottomRightComp = function(self)
  local equipSlotView = self._wtEquipSlotView:GetMainItemView()
  if equipSlotView then
    local function hideBRComp()
      equipSlotView:EnableComponent(Module.CommonWidget.Config.EIVWarehouseTempComponent.BottomRightIconText, false)
    end
    
    equipSlotView:BindPostRefreshFunc(hideBRComp)
  end
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 292-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:BindScrollBox]
WarehouseContainerPanel_HD.BindScrollBox = function(self, scrollBox)
  self._wtEquipSlotView:BindScrollBox(scrollBox)
  self._wtContainerSlotView:BindScrollBox(scrollBox)
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:AddLootingMezzanine]
WarehouseContainerPanel_HD.AddLootingMezzanine = function(self, bIsBoss)
  self._wtContainerSlotView:AddLootingMezzanine(bIsBoss)
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:RemoveLootingMezzanine]
WarehouseContainerPanel_HD.RemoveLootingMezzanine = function(self)
  self._wtContainerSlotView:RemoveLootingMezzanine()
end

-- Original source @WarehouseContainerPanel_HD.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD][string:SetAsyncLoadSubUI]
WarehouseContainerPanel_HD.SetAsyncLoadSubUI = function(self, bAsync)
  self._wtEquipSlotView:SetAsyncLoadSubUI(bAsync)
end

return WarehouseContainerPanel_HD
