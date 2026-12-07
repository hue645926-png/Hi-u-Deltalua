-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD
-- Debug sources: @WareHouseContainerBox_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WareHouseContainerBox_HD = {}

-- Original source @WareHouseContainerBox_HD.lua, lines 32-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:Ctor]
WareHouseContainerBox_HD.Ctor = function(self)
  self.bindContainerSlot = nil
  self.bindEquipSlot = nil
  self.hoverHandle = nil
  self.fixHoverHandle = nil
  self.hoverDescription = InventoryConfig.Loc.HoverSafeSpaceDes
  self._wtCapacityText = self:Wnd("wtBoxCapacity", UITextBlock)
  self._wtEquipSlotView = self:Wnd("wtEquipSlotView", WarehouseEquipSlotView)
  self._wtFixedCheckBox = self:Wnd("wtFixedCheckBox", UICheckBox)
  self._wtFixedCheckBox:SetCppValue("IsFocusable", false)
  self._wtFixedCheckBox:Event("OnCheckStateChanged", self.ChangeBoxState, self)
  self._wtBoxTitle = self:Wnd("wtBoxTitle", UITextBlock)
  self._wtBoxSubSlotView = self:Wnd("wtBoxSubSlotView", InvSlotView)
  self._wtSubSlotViewContent = self:Wnd("DFNamedSlot_Mask", UINamedSlot)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._TipsOnHover, self._TipsOnUnhovered)
  self._wtDFTipsAnchor_1 = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor_1", self._CheckOnHover, self._CheckOnUnhovered)
  self._wtTipsCheckBox = self:Wnd("wtTipsCheckBox", DFCommonCheckButtonOnly)
  if self._wtDFTipsAnchor.AttachModeHD then
    self._TipAnchorAttachMode = self._wtDFTipsAnchor.AttachModeHD
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:OnClose]
WareHouseContainerBox_HD.OnClose = function(self)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 80-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:OnShow]
WareHouseContainerBox_HD.OnShow = function(self)
  logwarning("InventoryNavManager.Debug.WareHouseContainerBox_HD:OnShow()")
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(InventoryConfig.Events.evtFlipFlopSafeBoxPinState, self.FlipBoxState, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterSellMode, self._ExpiredPanelRefresh, self)
  self:InitContainerBox(ESlotType.SafeBoxContainer)
  self:SetSafeBoxState()
  self:_CreateRefreshTimer()
  self:RefreshView()
  self:SetCheckBoxState()
end

-- Original source @WareHouseContainerBox_HD.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:OnHide]
WareHouseContainerBox_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:ReleaseTimer()
end

-- Original source @WareHouseContainerBox_HD.lua, lines 100-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:OnInitExtraData]
WareHouseContainerBox_HD.OnInitExtraData = function(self, InitData)
  if InitData and InitData.bIsFocusable == false then
    local wtTipsCheckBox = self._wtTipsCheckBox:Wnd("DFCheckBox_Icon", UICheckBox)
    if wtTipsCheckBox then
      wtTipsCheckBox:SetCppValue("IsFocusable", false)
    end
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 117-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_OnItemMove]
WareHouseContainerBox_HD.OnItemMove = function(self, moveItemInfo)
  local oldLoc = moveItemInfo.OldLoc
  local newLoc = moveItemInfo.NewLoc
  if oldLoc and oldLoc.ItemSlot == self.bindContainerSlot or newLoc and newLoc.ItemSlot == self.bindContainerSlot or newLoc and newLoc.ItemSlot == self.bindEquipSlot then
    self:_RefreshCapacity()
    self:SetSafeBoxState()
    self:ReleaseTimer()
    self:_CreateRefreshTimer()
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 129-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_RefreshCapacity]
WareHouseContainerBox_HD.RefreshCapacity = function(self)
  if self.bindContainerSlot then
    local capacity = self.bindContainerSlot:GetUsedCapacity()
    local totalCapacity = self.bindContainerSlot:GetTotalCapacity()
    if 0 < totalCapacity then
      self._wtCapacityText:SelfHitTestInvisible()
      self._wtCapacityText:SetText(string.format(InventoryConfig.Loc.ContainerPanelCapacityText, capacity, totalCapacity))
    else
      self._wtCapacityText:Collapsed()
    end
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 143-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_TipsOnHover]
WareHouseContainerBox_HD.TipsOnHover = function(self)
  if self._wtDFTipsAnchor and WidgetUtil.IsGamepad() == false then
    if self._TipAnchorAttachMode then
      self._wtDFTipsAnchor:SetCppValue("AttachModeHD", self._TipAnchorAttachMode)
    else
      self._wtDFTipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Mouse)
    end
  end
  if self.hoverHandle and self._wtDFTipsAnchor then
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

-- Original source @WareHouseContainerBox_HD.lua, lines 165-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_TipsOnUnhovered]
WareHouseContainerBox_HD.TipsOnUnhovered = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 173-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:OnHoverTipByGamepad]
WareHouseContainerBox_HD.OnHoverTipByGamepad = function(self)
  if WidgetUtil.IsGamepad() and self._wtDFTipsAnchor then
    self._wtDFTipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Static)
  end
  self:_TipsOnHover()
end

-- Original source @WareHouseContainerBox_HD.lua, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:OnUnHoverTipByGamepad]
WareHouseContainerBox_HD.OnUnHoverTipByGamepad = function(self)
  self:_TipsOnUnhovered()
end

-- Original source @WareHouseContainerBox_HD.lua, lines 189-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_CheckOnHover]
WareHouseContainerBox_HD.CheckOnHover = function(self)
  if self.fixHoverHandle and self._wtDFTipsAnchor_1 then
    Module.CommonTips:RemoveAssembledTips(self.fixHoverHandle, self._wtDFTipsAnchor_1)
    self.fixHoverHandle = nil
  end
  local tips
  local fixCheckState = self._wtFixedCheckBox:GetCheckedState()
  if fixCheckState == ECheckBoxState.Checked then
    tips = InventoryConfig.Loc.UnFixSafeBoxTips
  else
    tips = InventoryConfig.Loc.FixSafeBoxTips
  end
  self.fixHoverHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {textContent = tips}
    }
  }, self._wtDFTipsAnchor_1)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 208-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_CheckOnUnhovered]
WareHouseContainerBox_HD.CheckOnUnhovered = function(self)
  if self.fixHoverHandle and self._wtDFTipsAnchor_1 then
    Module.CommonTips:RemoveAssembledTips(self.fixHoverHandle, self._wtDFTipsAnchor_1)
    self.fixHoverHandle = nil
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 215-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_CreateRefreshTimer]
WareHouseContainerBox_HD.CreateRefreshTimer = function(self)
  local equipItem = self.bindEquipSlot and self.bindEquipSlot:GetEquipItem()
  if not equipItem then
    return
  end
  local equipItemFeature = equipItem:GetFeature(EFeatureType.Equipment)
  if not equipItemFeature:GetExpiredStatus() and equipItemFeature._expireTimes and equipItemFeature._expireTimes > 0 then
    self._timer = Timer:NewIns(1, 0)
    self._timer:AddListener(self._UpdateStatus, self)
    self._timer:Start()
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 235-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:InitContainerBox]
WareHouseContainerBox_HD.InitContainerBox = function(self, containerSlotType)
  self.bindContainerSlot = Server.InventoryServer:GetSlot(containerSlotType)
  assert(self.bindContainerSlot:IsContainerSlot())
  self._wtBoxSubSlotView:InitServerSlot(containerSlotType)
  local equipSlotType = self.bindContainerSlot:GetContainerType()
  self.bindEquipSlot = Server.InventoryServer:GetSlot(equipSlotType)
  self._wtEquipSlotView:InitServerSlot(equipSlotType, ESlotGroup.Player)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 245-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:RefreshView]
WareHouseContainerBox_HD.RefreshView = function(self)
  self._wtEquipSlotView:RefreshView()
  self._wtBoxSubSlotView:RefreshView()
  self:_RefreshCapacity()
  InventoryNavManager.RegisterSlotView(self._wtEquipSlotView)
  InventoryNavManager.RegisterSlotView(self._wtBoxSubSlotView)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 253-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:RefreshCapacity]
WareHouseContainerBox_HD.RefreshCapacity__L253_255 = function(self)
  self:_RefreshCapacity()
end

-- Original source @WareHouseContainerBox_HD.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:GetEquipSlotView]
WareHouseContainerBox_HD.GetEquipSlotView = function(self)
  return self._wtEquipSlotView
end

-- Original source @WareHouseContainerBox_HD.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:GetContainerSlotView]
WareHouseContainerBox_HD.GetContainerSlotView = function(self)
  return self._wtBoxSubSlotView
end

-- Original source @WareHouseContainerBox_HD.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:SetBoxCapacity]
WareHouseContainerBox_HD.SetBoxCapacity = function(self, curNum, maxNum)
  self._wtBoxCapacity:SetText(string.format("%d/%d", curNum, maxNum))
end

-- Original source @WareHouseContainerBox_HD.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:SetBoxTitle]
WareHouseContainerBox_HD.SetBoxTitle = function(self, title)
  self._wtBoxTitle:SetText(title)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:SetEquipSlotViewType]
WareHouseContainerBox_HD.SetEquipSlotViewType = function(self, type)
  self._wtEquipSlotView:InitSlotType(type)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 277-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_ExpiredPanelRefresh]
WareHouseContainerBox_HD.ExpiredPanelRefresh = function(self, bEnterSell)
  if self._safeBoxMask then
    self._safeBoxMask:SetBtnState(not bEnterSell)
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 290-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:SetSafeBoxState]
WareHouseContainerBox_HD.SetSafeBoxState = function(self)
  local equipItem = self.bindEquipSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bExpire = equipmentFeature and not equipmentFeature:PermissionCanUse()
  self:_ShowExpiredState(bExpire)
  self:_ShowExpiredGridMask(bExpire, equipItem)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 300-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_ShowExpiredState]
WareHouseContainerBox_HD.ShowExpiredState = function(self, bExpire)
  local wtMainItem = self._wtEquipSlotView:GetMainItemView()
  if not wtMainItem then
    return
  end
  if bExpire then
    wtMainItem:FindOrAdd(EComp.ExpireMask, UIName2ID.IVContainerExpiredComponent, EIVSlotPos.MaskLayer, EIVCompOrder.MaskLayerOrder)
    wtMainItem:EnableComponent(EComp.ExpireMask, true)
  else
    wtMainItem:EnableComponent(EComp.ExpireMask, false)
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 313-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_ShowExpiredGridMask]
WareHouseContainerBox_HD.ShowExpiredGridMask = function(self, bExpire, item)
  if bExpire then
    self._wtSubSlotViewContent:Visible()
    if not self._safeBoxMask then
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ContainerMask, self._wtSubSlotViewContent, nil, item)
      self._safeBoxMask = getfromweak(weakIns)
      self._safeBoxMask:BindLeftBtn(SafeCallBack(function()
        local curItem = self.bindEquipSlot and self.bindEquipSlot:GetEquipItem()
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
      self._wtSubSlotViewContent:Collapsed()
    end
    self._wtBoxSubSlotView:ShowGreyMask(false)
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 346-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:_UpdateStatus]
WareHouseContainerBox_HD.UpdateStatus = function(self)
  local equipItem = self.bindEquipSlot and self.bindEquipSlot:GetEquipItem()
  local equipItemFeature = equipItem and equipItem:GetFeature(EFeatureType.Equipment)
  local equipSlotView = self._wtEquipSlotView:GetMainItemView()
  if equipItemFeature and not equipItemFeature:GetExpiredStatus() and equipItemFeature._expireTimes and equipItemFeature._expireTimes > 0 then
    local cutDownComponent = equipSlotView and equipSlotView:GetComponent(EComp.BottomRightIconText)
    if cutDownComponent then
      cutDownComponent:RefreshComponent()
    end
  else
    self:SetSafeBoxState()
    if equipSlotView then
      self._wtEquipSlotView:GetMainItemView():RefreshView()
    end
    self:ReleaseTimer()
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 365-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:ReleaseTimer]
WareHouseContainerBox_HD.ReleaseTimer = function(self)
  if self._timer then
    self._timer:Release()
    self._timer = nil
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 378-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:SetCheckBoxState]
WareHouseContainerBox_HD.SetCheckBoxState = function(self)
  local bChecked = Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true)
  self._wtFixedCheckBox:SetIsChecked(bChecked, false)
end

-- Original source @WareHouseContainerBox_HD.lua, lines 383-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:ChangeBoxState]
WareHouseContainerBox_HD.ChangeBoxState = function(self, bChecked)
  if bChecked then
    Facade.ConfigManager:SetUserBoolean("SafeBoxbFixed", true)
    Module.Inventory.Config.Events.evtChangeSafeBoxState:Invoke(true)
  else
    Facade.ConfigManager:SetUserBoolean("SafeBoxbFixed", false)
    Module.Inventory.Config.Events.evtChangeSafeBoxState:Invoke(false)
  end
end

-- Original source @WareHouseContainerBox_HD.lua, lines 393-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.WareHouseContainerBox_HD][string:FlipBoxState]
WareHouseContainerBox_HD.FlipBoxState = function(self)
  local bChecked = Facade.ConfigManager:GetUserBoolean("SafeBoxbFixed", true)
  if bChecked then
    Facade.ConfigManager:SetUserBoolean("SafeBoxbFixed", false)
    Module.Inventory.Config.Events.evtChangeSafeBoxState:Invoke(false)
  else
    Facade.ConfigManager:SetUserBoolean("SafeBoxbFixed", true)
    Module.Inventory.Config.Events.evtChangeSafeBoxState:Invoke(true)
  end
end

return WareHouseContainerBox_HD
