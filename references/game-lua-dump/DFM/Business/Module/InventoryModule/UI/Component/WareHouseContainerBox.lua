-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox
-- Debug sources: @WareHouseContainerBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WareHouseContainerBox = {}

-- Original source @WareHouseContainerBox.lua, lines 22-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:Ctor]
WareHouseContainerBox.Ctor = function(self)
  self._wtBoxCapacity = self:Wnd("wtBoxCapacity", UITextBlock)
  self._wtTipsCheckBox = self:Wnd("wtTipsCheckBox", DFCommonCheckButtonOnly)
  self._wtEquipSlotView = self:Wnd("wtEquipSlotView", WarehouseEquipSlotView)
  self._wtBoxSubSlotView = self:Wnd("wtBoxSubSlotView", InvSlotView)
  self._wtBoxTitle = self:Wnd("wtBoxTitle", UITextBlock)
  self._wtCutDownPanel = self:Wnd("Slot_Warehouse_WarehouseMask", UINamedSlot)
  self._wtHoverBtn = self:Wnd("wtTipsCheckBox", DFCheckBoxOnly)
  self._wtHoverBtn:SetPreciseTap()
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowDescriptionTip, self._OnHideDescriptionTip)
end

-- Original source @WareHouseContainerBox.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:OnClose]
WareHouseContainerBox.OnClose = function(self)
end

-- Original source @WareHouseContainerBox.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:OnShow]
WareHouseContainerBox.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtEnterSellMode, self._ExpiredPanelRefresh, self)
  self:_CreateRefreshTimer()
  self:RefreshView()
end

-- Original source @WareHouseContainerBox.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:OnHide]
WareHouseContainerBox.OnHide = function(self)
  self:ReleaseTimer()
end

-- Original source @WareHouseContainerBox.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:RefreshCapacity]
WareHouseContainerBox.RefreshCapacity = function(self)
  self:_RefreshCapacity()
end

-- Original source @WareHouseContainerBox.lua, lines 70-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_RefreshCapacity]
WareHouseContainerBox.RefreshCapacity__L70_79 = function(self)
  if self._wtBoxSubSlotView then
    local capacity = self._wtBoxSubSlotView.itemSlot:GetUsedCapacity()
    local totalCapacity = self._wtBoxSubSlotView.itemSlot:GetTotalCapacity()
    if 0 < totalCapacity then
      self._wtBoxCapacity:SetText(string.format("%d/%d", capacity, totalCapacity))
    end
  end
end

-- Original source @WareHouseContainerBox.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:GetEquipSlotView]
WareHouseContainerBox.GetEquipSlotView = function(self)
  return self._wtEquipSlotView
end

-- Original source @WareHouseContainerBox.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:GetContainerSlotView]
WareHouseContainerBox.GetContainerSlotView = function(self)
  return self._wtBoxSubSlotView
end

-- Original source @WareHouseContainerBox.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:SetBoxCapacity]
WareHouseContainerBox.SetBoxCapacity = function(self, curNum, maxNum)
  self._wtBoxCapacity:SetText(string.format("%d/%d", curNum, maxNum))
end

-- Original source @WareHouseContainerBox.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:SetBoxTitle]
WareHouseContainerBox.SetBoxTitle = function(self, title)
  self._wtBoxTitle:SetText(title)
end

-- Original source @WareHouseContainerBox.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:SetEquipSlotViewType]
WareHouseContainerBox.SetEquipSlotViewType = function(self, type)
  self._wtEquipSlotView:InitSlotType(type)
end

-- Original source @WareHouseContainerBox.lua, lines 101-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:RefreshView]
WareHouseContainerBox.RefreshView = function(self)
  local equipSlotViewPanel = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtEquipSlotView)
  local coefficient = 1.4
  equipSlotViewPanel:SetSize(FVector2D(coefficient * ItemConfig.DefaultItemViewSize, coefficient * ItemConfig.DefaultItemViewSize))
end

-- Original source @WareHouseContainerBox.lua, lines 107-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_OnShowDescriptionTip]
WareHouseContainerBox.OnShowDescriptionTip = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle)
    self.hoverHandle = nil
  end
  self.hoverHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = Module.Inventory.Config.Loc.HoverSafeSpaceDes
      }
    }
  }, self._wtDFTipsAnchor)
  self._wtHoverBtn:SetIsChecked(true)
end

-- Original source @WareHouseContainerBox.lua, lines 120-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_OnHideDescriptionTip]
WareHouseContainerBox.OnHideDescriptionTip = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  self._wtHoverBtn:SetIsChecked(false)
end

-- Original source @WareHouseContainerBox.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_OnCheckStateChanged]
WareHouseContainerBox.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDescriptionTip()
  else
    self:_OnHideDescriptionTip()
  end
end

-- Original source @WareHouseContainerBox.lua, lines 136-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_ExpiredPanelRefresh]
WareHouseContainerBox.ExpiredPanelRefresh = function(self, bEnterSell)
  if self._safeBoxMask then
    self._safeBoxMask:SetBtnState(not bEnterSell)
  end
end

-- Original source @WareHouseContainerBox.lua, lines 146-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_CreateRefreshTimer]
WareHouseContainerBox.CreateRefreshTimer = function(self)
  self._timer = Timer:NewIns(1, 0)
  self._timer:AddListener(self._UpdateStatus, self)
  self._timer:Start()
end

-- Original source @WareHouseContainerBox.lua, lines 160-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_UpdateStatus]
WareHouseContainerBox.UpdateStatus = function(self)
  local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox)
  local equipItem = safeBoxSlot and safeBoxSlot:GetEquipItem()
  local equipItemFeature = equipItem and equipItem:GetFeature(EFeatureType.Equipment)
  local equipSlotView = self._wtEquipSlotView:GetMainItemView()
  if equipItemFeature and not equipItemFeature:GetExpiredStatus() and equipItemFeature._expireTimes and equipItemFeature._expireTimes > 0 and not equipItemFeature:CheckNetBarSafeBoxIsInvalid() then
    local cutDownComponent = equipSlotView and equipSlotView:GetComponent(EComp.BottomRightIconText)
    if cutDownComponent then
      cutDownComponent:RefreshComponent()
    end
  else
    self:SetSafeBoxState()
    self:ReleaseTimer()
  end
end

-- Original source @WareHouseContainerBox.lua, lines 178-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:ReleaseTimer]
WareHouseContainerBox.ReleaseTimer = function(self)
  if self._timer then
    self._timer:Release()
    self._timer = nil
  end
end

-- Original source @WareHouseContainerBox.lua, lines 185-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:SetSafeBoxState]
WareHouseContainerBox.SetSafeBoxState = function(self)
  local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox)
  local equipItem = safeBoxSlot and safeBoxSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bExpire = equipmentFeature and not equipmentFeature:PermissionCanUse()
  self:_ShowExpiredState(bExpire)
  self:_ShowExpiredGridMask(bExpire, equipItem)
end

-- Original source @WareHouseContainerBox.lua, lines 196-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_ShowExpiredState]
WareHouseContainerBox.ShowExpiredState = function(self, bExpire)
  local wtMainItem = self._wtEquipSlotView:GetMainItemView()
  if not wtMainItem then
    return
  end
  if bExpire then
    wtMainItem:FindOrAdd(EComp.ExpireMask, UIName2ID.IVContainerExpiredComponent, EIVSlotPos.MaskLayer, EIVCompOrder.MaskLayerOrder)
    wtMainItem:EnableComponent(EComp.ExpireMask, true)
    wtMainItem:RefreshView()
  else
    wtMainItem:EnableComponent(EComp.ExpireMask, false)
  end
end

-- Original source @WareHouseContainerBox.lua, lines 210-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_ShowExpiredGridMask]
WareHouseContainerBox.ShowExpiredGridMask = function(self, bExpire, item)
  if bExpire then
    self._wtCutDownPanel:Visible()
    if not self._safeBoxMask then
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ContainerMask, self._wtCutDownPanel, nil, item)
      self._safeBoxMask = getfromweak(weakIns)
      self._safeBoxMask:BindLeftBtn(SafeCallBack(function()
        local safeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBox)
        local curItem = safeBoxSlot and safeBoxSlot:GetEquipItem()
        if not curItem then
          loginfo("[WareHouseContainerBox_HD]: SlotItem is nil")
          return
        end
        Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxAndKeyChainMain, nil, nil, curItem.InSlot.SlotType, curItem)
      end))
      self._safeBoxMask:BindRightBtn(SafeCallBack(function()
        ItemOperaTool.TransferSlotItems(ESlotType.SafeBoxContainer)
      end))
    end
    if ItemOperaTool.bInSettlement then
      self._safeBoxMask:HideLeftBtn()
    end
    self._wtBoxSubSlotView:ShowGreyMask(true)
    self._safeBoxMask:Visible()
    self._safeBoxMask:InitWidget(item)
  else
    if self._safeBoxMask then
      self._wtCutDownPanel:Collapsed()
    end
    self._wtBoxSubSlotView:ShowGreyMask(false)
  end
end

-- Original source @WareHouseContainerBox.lua, lines 244-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Component.WareHouseContainerBox][string:_OnItemMove]
WareHouseContainerBox.OnItemMove = function(self, moveItemInfo)
  local newLoc = moveItemInfo.NewLoc
  local oldLoc = moveItemInfo.OldLoc
  if newLoc and newLoc.ItemSlot == Server.InventoryServer:GetSlot(ESlotType.SafeBox) then
    self:SetSafeBoxState()
    self:ReleaseTimer()
    self:_CreateRefreshTimer()
    self:RefreshCapacity()
  elseif newLoc and newLoc.ItemSlot and newLoc.ItemSlot.SlotType == ESlotType.SafeBoxContainer or oldLoc and oldLoc.ItemSlot and oldLoc.ItemSlot.SlotType == ESlotType.SafeBoxContainer then
    self:RefreshCapacity()
  end
end

return WareHouseContainerBox
