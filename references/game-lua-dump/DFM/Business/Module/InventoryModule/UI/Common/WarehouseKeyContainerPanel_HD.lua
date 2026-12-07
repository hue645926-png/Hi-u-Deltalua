-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD
-- Debug sources: @WarehouseKeyContainerPanel_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseKeyContainerPanel_HD = {}

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_CheckInitKeyChainSlots].<upvalue:log>
WarehouseKeyContainerPanel_HD.CheckInitKeyChainSlots = function(...)
  loginfo("[WarehouseKeyContainerPanel_HD]", ...)
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 31-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:Ctor]
WarehouseKeyContainerPanel_HD.Ctor = function(self)
  self.bindContainerSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  self.bindEquipSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  self.description = InventoryConfig.Loc.HoverSafeSpaceName
  self.hoverDescription = InventoryConfig.Loc.HoverSafeSpaceDes
  self.hoverHandle = nil
  self.curShowKeyChainGID = 0
  self._allSubViewInstanceIds = {}
  self._wtEquipSlotView = self:Wnd("wtEquipSlotView", WarehouseEquipSlotView)
  self._wtKeyContainerRoot = self:Wnd("wtKeyContainerRoot", UIWidgetBase)
  self._wtMaskNamedSlot = self:Wnd("KeyContainerSlot", UIWidgetBase)
  self._wtContainerDescText = self:Wnd("wtContainerDescText", UITextBlock)
  self._wtHoverBtn = self:Wnd("wtHoverBtn", DFCheckBoxOnly)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHover, self._OnUnhovered)
  if self._wtDFTipsAnchor.AttachModeHD then
    self._TipAnchorAttachMode = self._wtDFTipsAnchor.AttachModeHD
  end
  self._bindScrollBox = nil
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 64-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:OnShow]
WarehouseKeyContainerPanel_HD.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterSellMode, self._ExpiredPanelRefresh, self)
  self:_CheckInitKeyChainSlots()
  self:RefreshView()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    self:_CreateRefreshTimer()
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 76-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:OnHide]
WarehouseKeyContainerPanel_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:ReleaseTimer()
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:OnClose]
WarehouseKeyContainerPanel_HD.OnClose = function(self)
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 85-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_OnItemMove]
WarehouseKeyContainerPanel_HD.OnItemMove = function(self, moveItemInfo)
  local newLoc = moveItemInfo.NewLoc
  if newLoc and newLoc.ItemSlot == self.bindEquipSlot then
    self:SetSafeBoxState()
    self:ReleaseTimer()
    self:_CreateRefreshTimer()
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 94-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:RefreshView]
WarehouseKeyContainerPanel_HD.RefreshView = function(self)
  self._wtEquipSlotView:RefreshView()
  for index, instanceId in pairs(self._allSubViewInstanceIds) do
    local weakIns, _ = Facade.UIManager:GetSubUI(self, UIName2ID.KeyContainerViewItem, instanceId)
    local subView = getfromweak(weakIns)
    if subView then
      subView:RefreshView()
    end
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 105-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_CheckInitKeyChainSlots]
WarehouseKeyContainerPanel_HD.CheckInitKeyChainSlots__L105_167 = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local keyChain = keyChainSlot:GetEquipItem()
  if not keyChain then
    log("WarehouseKeyContainerPanel_HD:_CheckInitKeyChainSlots ignore because not keyChain")
    return
  end
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  local currentMapId = ItemOperaTool.GetCurrentMapId()
  if not bRunWarehouseLogic and (currentMapId == 0 or currentMapId == 100) then
    log("WarehouseKeyContainerPanel_HD:_CheckInitKeyChainSlots ignore because mapid = 0")
    return
  end
  if keyChain.gid == self.curShowKeyChainGID then
    return
  end
  self.curShowKeyChainGID = keyChain.gid
  self._allSubViewInstanceIds = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtKeyContainerRoot)
  local keyChainContainer = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  if keyChainContainer:GetSpacesNum() == 0 then
    log("_CheckInitKeyChainSlots fail to create KeyContainerViewItem because keyChainContainer has no space")
    return
  end
  local allSpaces = keyChainContainer:GetAllSpaces()
  local keyChainID = keyChain.id
  local allSpaceIndexs = table.keys(allSpaces)
  table.sort(allSpaceIndexs, function(lhs, rhs)
    local lOrder = ItemConfigTool.GetKeyBoxSpaceOrder(keyChainID, lhs)
    local rOrder = ItemConfigTool.GetKeyBoxSpaceOrder(keyChainID, rhs)
    if lhs ~= rhs and lOrder and rOrder then
      return lOrder < rOrder
    else
      return lhs < rhs
    end
  end)
  local bindedScrollBox = self:GetBindScrollBox()
  for _, index in ipairs(allSpaceIndexs) do
    log("_CheckInitKeyChainSlots", index, currentMapId)
    if bRunWarehouseLogic or ItemOperaTool.CheckKeyIndexMatchCurrentMapId(index, currentMapId) then
      local weakIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.KeyContainerViewItem, self._wtKeyContainerRoot, self._allSubViewInstanceIds[#self._allSubViewInstanceIds + 1])
      local keyContainerSubView = getfromweak(weakIns)
      if keyContainerSubView then
        keyContainerSubView:InitByIndex(index)
        if bindedScrollBox then
          keyContainerSubView:GetMainSlotView():BindScrollBox(bindedScrollBox)
        end
        keyContainerSubView:RefreshView()
        self._allSubViewInstanceIds[#self._allSubViewInstanceIds + 1] = instanceId
      end
    end
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 169-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_OnHover]
WarehouseKeyContainerPanel_HD.OnHover = function(self)
  if self._wtDFTipsAnchor and WidgetUtil.IsGamepad() == false then
    if self._TipAnchorAttachMode then
      self._wtDFTipsAnchor:SetCppValue("AttachModeHD", self._TipAnchorAttachMode)
    else
      self._wtDFTipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Mouse)
    end
  end
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
  if self._wtDFTipsAnchor then
    self.hoverHandle = Module.CommonTips:ShowAssembledTips({
      {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {
          textContent = self.hoverDescription
        }
      }
    }, self._wtDFTipsAnchor)
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 193-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_OnUnhovered]
WarehouseKeyContainerPanel_HD.OnUnhovered = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 201-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:OnHoverTipByGamepad]
WarehouseKeyContainerPanel_HD.OnHoverTipByGamepad = function(self)
  if WidgetUtil.IsGamepad() and self._wtDFTipsAnchor then
    self._wtDFTipsAnchor:SetCppValue("AttachModeHD", ETipsAttachMode.Static)
  end
  self:_OnHover()
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:OnUnHoverTipByGamepad]
WarehouseKeyContainerPanel_HD.OnUnHoverTipByGamepad = function(self)
  self:_OnUnhovered()
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 217-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_ExpiredPanelRefresh]
WarehouseKeyContainerPanel_HD.ExpiredPanelRefresh = function(self, bEnterSell)
  if self._safeBoxMask then
    self._safeBoxMask:SetBtnState(not bEnterSell)
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 227-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:SetSafeBoxState]
WarehouseKeyContainerPanel_HD.SetSafeBoxState = function(self)
  local equipItem = self.bindEquipSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bExpire = equipmentFeature and equipmentFeature._expireTimes and equipmentFeature:GetExpiredStatus()
  self:_ShowExpiredState(bExpire)
  self:_ShowExpiredGridMask(bExpire, equipItem)
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 236-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_ShowExpiredState]
WarehouseKeyContainerPanel_HD.ShowExpiredState = function(self, bExpire)
  local wtMainItem = self._wtEquipSlotView:GetMainItemView(bExpire)
  if bExpire then
    wtMainItem:FindOrAdd(EComp.ExpireMask, UIName2ID.IVContainerExpiredComponent, EIVSlotPos.MaskLayer, EIVCompOrder.MaskLayerOrder)
    wtMainItem:EnableComponent(EComp.ExpireMask, true)
  elseif wtMainItem then
    wtMainItem:EnableComponent(EComp.ExpireMask, false)
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 248-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_ShowExpiredGridMask]
WarehouseKeyContainerPanel_HD.ShowExpiredGridMask = function(self, bExpire, item)
  if bExpire then
    self._wtMaskNamedSlot:Visible()
    if not self._safeBoxMask then
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ContainerMask, self._wtMaskNamedSlot, nil, item)
      self._safeBoxMask = getfromweak(weakIns)
    end
    if ItemOperaTool.bInSettlement then
      self._safeBoxMask:HideLeftBtn()
    end
    self._safeBoxMask:BindLeftBtn(SafeCallBack(function()
      local item = self.bindEquipSlot and self.bindEquipSlot:GetEquipItem()
      if not item then
        loginfo("[WarehouseKeyContainerPanel_HD]: SlotItem is nil")
        return
      end
      Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxAndKeyChainPopWindow, nil, nil, item.InSlot.SlotType, item)
    end))
    self._safeBoxMask:BindRightBtn(SafeCallBack(function()
      ItemOperaTool.TransferSlotItems(ESlotType.KeyChainContainer)
    end))
    self._safeBoxMask:Visible()
    self._safeBoxMask:InitWidget(item)
  elseif self._safeBoxMask then
    self._wtMaskNamedSlot:Collapsed()
  end
  self:_SetInvSlotViewGreyMask(bExpire)
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 285-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_SetInvSlotViewGreyMask]
WarehouseKeyContainerPanel_HD.SetInvSlotViewGreyMask = function(self, bShowMask)
  local allSubView = self._wtKeyContainerRoot:GetAllChildren()
  if bShowMask then
    for _, subView in pairs(allSubView) do
      subView:GetMainSlotView():ShowGreyMask(true)
    end
  else
    for _, subView in pairs(allSubView) do
      subView:GetMainSlotView():ShowGreyMask(false)
    end
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 299-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_CreateRefreshTimer]
WarehouseKeyContainerPanel_HD.CreateRefreshTimer = function(self)
  self._timer = Timer:NewIns(1, 0)
  self._timer:AddListener(self._UpdateStatus, self)
  self._timer:Start()
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 313-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:_UpdateStatus]
WarehouseKeyContainerPanel_HD.UpdateStatus = function(self)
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
      equipSlotView:RefreshView()
    end
    self:ReleaseTimer()
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 332-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:ReleaseTimer]
WarehouseKeyContainerPanel_HD.ReleaseTimer = function(self)
  if self._timer then
    self._timer:Release()
    self._timer = nil
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 339-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:BindScrollBox]
WarehouseKeyContainerPanel_HD.BindScrollBox = function(self, scrollBox)
  self._bindScrollBox = scrollBox
  if scrollBox then
    self._wtEquipSlotView:BindScrollBox(scrollBox)
  else
    self._wtEquipSlotView:UnBindScrollBox()
  end
end

-- Original source @WarehouseKeyContainerPanel_HD.lua, lines 348-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.WarehouseKeyContainerPanel_HD][string:GetBindScrollBox]
WarehouseKeyContainerPanel_HD.GetBindScrollBox = function(self)
  return self._bindScrollBox
end

return WarehouseKeyContainerPanel_HD
