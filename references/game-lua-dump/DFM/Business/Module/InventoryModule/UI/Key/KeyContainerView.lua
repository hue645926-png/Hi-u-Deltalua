-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView
-- Debug sources: @KeyContainerView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyContainerView = {}

-- Original source @KeyContainerView.lua, lines 25-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:Ctor]
KeyContainerView.Ctor = function(self)
  self._bCollapsed = false
  self._allSubViews = {}
  self._showTime = 0
  self._collapsedCallback = nil
  self._wtSubViewRoot = self:Wnd("wtSubViewRoot", UIWidgetBase)
  self._wtTitlePanel = self:Wnd("wtTitlePanel", UIWidgetBase)
  self._wtKeysNum = self:Wnd("wtKeysNum", UITextBlock)
  self._wtEquipSlotView = self:Wnd("keyEquipSlotView", WarehouseEquipSlotView)
  self._wtCutDownPanel = self:Wnd("KeyContainerSlot", UINamedSlot)
  self._wtGridPanel = self:Wnd("wtGridPanel", UIWidgetBase)
  self._bShowGridPanel = false
  self._wtManagerBtn = self:Wnd("wtManagerBtn", DFCommonButtonOnly)
  self._wtManagerBtn:Event("OnClicked", self._OnManagerBtnClicked, self)
  self._wtExpandBtn = self:Wnd("wtExpandBtn", DFCommonButtonOnly)
  self._wtExpandBtn:Event("OnClicked", self._OnExpandBtnClicked, self)
  self._wtExChangeBtn = self:Wnd("wtExChangeBtn", DFCommonButtonOnly)
  self._wtExChangeBtn:Event("OnClicked", self._OnExchangeBtnClicked, self)
  self._wtHoverBtn = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  self._wtHoverBtn:SetPreciseTap()
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowDescriptionTip, self._OnHideDescriptionTip)
  self._keyContainerCapacity = {}
  self._scrollBox = nil
end

-- Original source @KeyContainerView.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:OnOpen]
KeyContainerView.OnOpen = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    self:ArrowCheckStyle(false)
  end
end

-- Original source @KeyContainerView.lua, lines 71-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:OnClose]
KeyContainerView.OnClose = function(self)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  self._allSubViews = {}
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @KeyContainerView.lua, lines 77-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:OnShow]
KeyContainerView.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMoved, self)
  self:AddLuaEvent(InventoryConfig.Events.evtEnterSellMode, self._ExpiredPanelRefresh, self)
  self:AddLuaEvent(InventoryConfig.Events.evtKeyContainerExpandChanged, self._OnKeyContainerExpandChanged, self)
  self:_InternalRefresh()
  self:_CreateRefreshTimer()
  self:_SetPanelType()
  self:_SetExpandBtnType()
end

-- Original source @KeyContainerView.lua, lines 88-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:OnHide]
KeyContainerView.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:ReleaseTimer()
end

-- Original source @KeyContainerView.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:OnInitExtraData]
KeyContainerView.OnInitExtraData = function(self)
end

-- Original source @KeyContainerView.lua, lines 102-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:GetViewByItem]
KeyContainerView.GetViewByItem = function(self, item)
  for index, keySlotSubView in pairs(self._allSubViews) do
    local mainSlotView = keySlotSubView:GetMainSlotView()
    local itemView = mainSlotView:GetViewByItem(item)
    if itemView then
      return itemView
    end
  end
  return nil
end

-- Original source @KeyContainerView.lua, lines 114-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:ForceCollapse]
KeyContainerView.ForceCollapse = function(self, bForceCollapsed)
  self:ArrowCheckStyle(false)
end

-- Original source @KeyContainerView.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:BindCollapseCallback]
KeyContainerView.BindCollapseCallback = function(self, callback)
  self._collapsedCallback = callback
end

-- Original source @KeyContainerView.lua, lines 124-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:HideTitle]
KeyContainerView.HideTitle = function(self, bHideTitle)
  if bHideTitle then
    self._wtTitlePanel:Collapsed()
  else
    self._wtTitlePanel:SelfHitTestInvisible()
  end
end

-- Original source @KeyContainerView.lua, lines 132-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:SetTitleStatus]
KeyContainerView.SetTitleStatus = function(self, bInteractive)
  if bInteractive then
    self._wtTitlePanel:SelfHitTestInvisible()
  else
    self._wtTitlePanel:HitTestInvisible()
  end
end

-- Original source @KeyContainerView.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:RefreshView]
KeyContainerView.RefreshView = function(self)
  self:_InternalRefresh()
end

-- Original source @KeyContainerView.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:IsCollapsed]
KeyContainerView.IsCollapsed = function(self)
  return self._bCollapsed
end

-- Original source @KeyContainerView.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:SetGridPanelExpand]
KeyContainerView.SetGridPanelExpand = function(self, bExpand)
  self:_OnExpandBtnClicked(bExpand)
end

-- Original source @KeyContainerView.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:SetEquipSlotViewType]
KeyContainerView.SetEquipSlotViewType = function(self, type)
  self._wtEquipSlotView:InitSlotType(type)
end

-- Original source @KeyContainerView.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:GetEquipSlotView]
KeyContainerView.GetEquipSlotView = function(self)
  return self._wtEquipSlotView
end

-- Original source @KeyContainerView.lua, lines 161-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnShowDescriptionTip]
KeyContainerView.OnShowDescriptionTip = function(self)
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
end

-- Original source @KeyContainerView.lua, lines 173-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnHideDescriptionTip]
KeyContainerView.OnHideDescriptionTip = function(self)
  if self.hoverHandle then
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @KeyContainerView.lua, lines 180-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnCheckStateChanged]
KeyContainerView.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDescriptionTip()
  else
    self:_OnHideDescriptionTip()
  end
end

-- Original source @KeyContainerView.lua, lines 188-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_ExpiredPanelRefresh]
KeyContainerView.ExpiredPanelRefresh = function(self, bEnterSell)
  if self._safeBoxMask then
    self._safeBoxMask:SetBtnState(not bEnterSell)
  end
end

-- Original source @KeyContainerView.lua, lines 203-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_CreateRefreshTimer]
KeyContainerView.CreateRefreshTimer = function(self)
  self._timer = Timer:NewIns(1, 0)
  self._timer:AddListener(self._UpdateStatus, self)
  self._timer:Start()
end

-- Original source @KeyContainerView.lua, lines 217-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_UpdateStatus]
KeyContainerView.UpdateStatus = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local equipItem = keyChainSlot and keyChainSlot:GetEquipItem()
  local equipItemFeature = equipItem and equipItem:GetFeature(EFeatureType.Equipment)
  local equipSlotView = self._wtEquipSlotView:GetMainItemView()
  if equipItemFeature and not equipItemFeature:GetExpiredStatus() and equipItemFeature._expireTimes and equipItemFeature._expireTimes > 0 then
    local cutDownComponent = equipSlotView and equipSlotView:GetComponent(EComp.BottomRightIconText)
    if cutDownComponent then
      cutDownComponent:RefreshComponent()
    end
  else
    self:SetSafeBoxState()
    self:ReleaseTimer()
  end
end

-- Original source @KeyContainerView.lua, lines 234-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:ReleaseTimer]
KeyContainerView.ReleaseTimer = function(self)
  if self._timer then
    self._timer:Release()
    self._timer = nil
  end
end

-- Original source @KeyContainerView.lua, lines 241-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_InternalRefresh]
KeyContainerView.InternalRefresh = function(self)
  Facade.LuaFramingManager:CancelAllFrameTasks(self)
  local keyChainContainer = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  local allSpaces = keyChainContainer:GetAllSpaces()
  self.keyChainContainerSlot = keyChainContainer
  local equipSlotViewPanel = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtEquipSlotView)
  local coefficient = 1.4
  equipSlotViewPanel:SetSize(FVector2D(coefficient * ItemConfig.DefaultItemViewSize, coefficient * ItemConfig.DefaultItemViewSize))
  self._wtEquipSlotView:RefreshView()
  self._wtSubViewRoot:ClearChildren()
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local keyChain = keyChainSlot:GetEquipItem()
  if not keyChain then
    return
  end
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
  for _, index in ipairs(allSpaceIndexs) do
    Facade.LuaFramingManager:RegisterFrameTask(self._FrameProcessSubView, self, {index, allSpaces})
  end
end

-- Original source @KeyContainerView.lua, lines 282-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_FrameProcessSubView]
KeyContainerView.FrameProcessSubView = function(self, index, allSpaces)
  local spaceData = allSpaces and allSpaces[index]
  if not spaceData then
    return
  end
  local keyContainerSubView = self._allSubViews[index]
  if not keyContainerSubView then
    local subViewWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.KeyContainerViewItem, self._wtSubViewRoot)
    keyContainerSubView = getfromweak(subViewWeakIns)
    if keyContainerSubView then
      keyContainerSubView:InitByIndex(index)
      self._allSubViews[index] = keyContainerSubView
      if self._scrollBox then
        keyContainerSubView:GetMainSlotView():BindScrollBox(self._scrollBox)
      end
      keyContainerSubView:RefreshView(true)
    else
      loginfo("KeyContainerView.keyContainerSubView is nil")
    end
  else
    keyContainerSubView:InitByIndex(index)
    if self._scrollBox then
      keyContainerSubView:GetMainSlotView():BindScrollBox(self._scrollBox)
    end
    keyContainerSubView:RefreshView(false)
    self._wtSubViewRoot:AddChild(keyContainerSubView)
  end
end

-- Original source @KeyContainerView.lua, lines 315-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_SetPanelType]
KeyContainerView.SetPanelType = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local equipItem = keyChainSlot and keyChainSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bExpire = equipmentFeature and not equipmentFeature:PermissionCanUse()
  if bExpire == nil then
    bExpire = true
    logerror("KeyContainerView:_SetPanelType()  --  bExpire == nil")
  end
  self:SetType(bExpire)
  if self._wtManagerBtn then
    if bExpire then
      self._wtManagerBtn:SetMainTitle(InventoryConfig.Loc.TransferAll)
    else
      self._wtManagerBtn:SetMainTitle(InventoryConfig.Loc.KeyChainManage)
    end
  end
end

-- Original source @KeyContainerView.lua, lines 338-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_SetExpandBtnType]
KeyContainerView.SetExpandBtnType = function(self)
  local bExpanded = Facade.ConfigManager:GetBoolean("KeyContainerView_GridPanelExpanded", true)
  self:_RefrshExpandState(bExpanded)
end

-- Original source @KeyContainerView.lua, lines 344-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnManagerBtnClicked]
KeyContainerView.OnManagerBtnClicked = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local equipItem = keyChainSlot and keyChainSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bCanUse = equipmentFeature and equipmentFeature:PermissionCanUse() or false
  if bCanUse then
    Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseKeyChainManager, nil, nil)
  else
    ItemOperaTool.TransferSlotItems(ESlotType.KeyChainContainer)
  end
end

-- Original source @KeyContainerView.lua, lines 362-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnExchangeBtnClicked]
KeyContainerView.OnExchangeBtnClicked = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local keyChain = keyChainSlot and keyChainSlot:GetEquipItem()
  if not keyChain then
    loginfo("[KeyContainerView]: _OnExchangeBtnClicked keyChain is nil")
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxAndKeyChainPopWindow, nil, nil, keyChainSlot.SlotType, keyChain)
end

-- Original source @KeyContainerView.lua, lines 373-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnExpandBtnClicked]
KeyContainerView.OnExpandBtnClicked = function(self, bForceExpand, bInvoke)
  local currentExpandedState = Facade.ConfigManager:GetBoolean("KeyContainerView_GridPanelExpanded", true)
  local newExpandedState
  if bForceExpand == nil then
    newExpandedState = not currentExpandedState
  else
    if currentExpandedState == bForceExpand then
      return
    end
    newExpandedState = bForceExpand
  end
  Facade.ConfigManager:SetBoolean("KeyContainerView_GridPanelExpanded", newExpandedState)
  self:_RefrshExpandState(newExpandedState)
  if not bInvoke then
    InventoryConfig.Events.evtKeyContainerExpandBtnClicked:Invoke(newExpandedState)
  end
end

-- Original source @KeyContainerView.lua, lines 400-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnKeyContainerExpandChanged]
KeyContainerView.OnKeyContainerExpandChanged = function(self, bExpand)
  self:_OnExpandBtnClicked(bExpand, true)
end

-- Original source @KeyContainerView.lua, lines 406-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_RefrshExpandState]
KeyContainerView.RefrshExpandState = function(self, bExpand)
  local imagePath = ""
  if bExpand then
    self._wtGridPanel:Visible()
    self._bShowGridPanel = true
    imagePath = "PaperSprite'/Game/UI/UIAtlas/System/Warehouse/BakedSprite/Warehouse_Icon_01.Warehouse_Icon_01'"
  else
    self._wtGridPanel:Collapsed()
    self._bShowGridPanel = false
    imagePath = "PaperSprite'/Game/UI/UIAtlas/System/Warehouse/BakedSprite/Warehouse_Icon_02.Warehouse_Icon_02'"
  end
  local SoftPath = FSoftObjectPath()
  SoftPath:SetPath(imagePath)
  self._wtExpandBtn:SetImageSoftPath(SoftPath, SoftPath)
end

-- Original source @KeyContainerView.lua, lines 424-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:OnDragEnter]
KeyContainerView.OnDragEnter = function(self, InGeometry, InDragDropEvent, Operation)
  if self._bShowGridPanel then
    return
  end
  local dragItemView = Operation and Operation.DefaultDragVisual
  local dragItem = dragItemView and dragItemView.item
  if not dragItem then
    return
  end
  local keyFeature = dragItem:GetFeature(EFeatureType.Key)
  if not keyFeature then
    return
  end
  self:_OnExpandBtnClicked(true)
end

-- Original source @KeyContainerView.lua, lines 446-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:BindScrollBox]
KeyContainerView.BindScrollBox = function(self, scrollBox)
  self._scrollBox = scrollBox
  if scrollBox then
    self._wtEquipSlotView:BindScrollBox(scrollBox)
  else
    self._wtEquipSlotView:UnBindScrollBox()
  end
end

-- Original source @KeyContainerView.lua, lines 456-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnCollapsedBtnClick]
KeyContainerView.OnCollapsedBtnClick = function(self, bForceCollapsed)
  if bForceCollapsed ~= nil then
    self._bCollapsed = bForceCollapsed
  else
    self._bCollapsed = not self._bCollapsed
  end
  if self._bCollapsed then
    self._wtCollapsedBtnText:SetText(InventoryConfig.Loc.WarehouseExpandBtnText)
    self._wtArrowIcon:SetRenderTransformAngle(180)
    self._wtSubViewRoot:Collapsed()
    self._wtHintTip:Collapsed()
  else
    self._wtCollapsedBtnText:SetText(InventoryConfig.Loc.WarehouseCollapsedBtnText)
    self._wtArrowIcon:SetRenderTransformAngle(0)
    self._wtSubViewRoot:SelfHitTestInvisible()
    self._wtHintTip:SelfHitTestInvisible()
    self._showTime = self._showTime + 1
    if self._showTime <= KeyContainerView.SHOW_HINT_TIP_TIME then
      self:_OnTitleBtnClick()
    end
  end
  if self._collapsedCallback then
    self._collapsedCallback(self._bCollapsed)
  end
end

-- Original source @KeyContainerView.lua, lines 488-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnTitleBtnClick]
KeyContainerView.OnTitleBtnClick = function(self)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    self:PlayWidgetAnim(self.Anim_HintTip)
  end
end

-- Original source @KeyContainerView.lua, lines 494-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnItemMoved]
KeyContainerView.OnItemMoved = function(self, itemMoveInfo)
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  if oldLoc and oldLoc.ItemSlot.SlotType == ESlotType.KeyChain or newLoc and newLoc.ItemSlot.SlotType == ESlotType.KeyChain then
    self:_InternalRefresh()
    self:SetSafeBoxState()
    self:ReleaseTimer()
    self:_CreateRefreshTimer()
  elseif oldLoc and oldLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer or newLoc and newLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer then
    self:_OnExpandBtnClicked(true)
  end
end

-- Original source @KeyContainerView.lua, lines 512-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_OnRefreshCapacity]
KeyContainerView.OnRefreshCapacity = function(self, index, capacityTable)
  self._keyContainerCapacity[index] = capacityTable
  local equipped = 0
  local total = 0
  for _, value in pairs(self._keyContainerCapacity) do
    equipped = equipped + value[1]
    total = total + value[2]
  end
  self._wtKeysNum:SetText(string.format("%d/%d", equipped, total))
end

-- Original source @KeyContainerView.lua, lines 532-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:SetSafeBoxState]
KeyContainerView.SetSafeBoxState = function(self)
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local equipItem = keyChainSlot and keyChainSlot:GetEquipItem()
  local equipmentFeature = equipItem and equipItem:GetFeature()
  local bExpire = equipmentFeature and equipmentFeature._expireTimes and equipmentFeature:GetExpiredStatus()
  self:_ShowExpiredState(bExpire)
  self:_SetInvSlotViewGreyMask(bExpire)
  self:_SetPanelType()
end

-- Original source @KeyContainerView.lua, lines 544-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_ShowExpiredState]
KeyContainerView.ShowExpiredState = function(self, bExpire)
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

-- Original source @KeyContainerView.lua, lines 558-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_ShowExpiredGridMask]
KeyContainerView.ShowExpiredGridMask = function(self, bExpire, item)
  if bExpire then
    self._wtCutDownPanel:Visible()
    if not self._safeBoxMask then
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ContainerMask, self._wtCutDownPanel, nil, item)
      self._safeBoxMask = getfromweak(weakIns)
      self._safeBoxMask:BindLeftBtn(SafeCallBack(function()
        local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
        local keyChain = keyChainSlot and keyChainSlot:GetEquipItem()
        if not keyChain then
          loginfo("[WareHouseContainerBox_HD]: SlotItem is nil")
          return
        end
        Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxAndKeyChainPopWindow, nil, nil, keyChainSlot.SlotType, keyChain)
      end))
      self._safeBoxMask:BindRightBtn(SafeCallBack(function()
        ItemOperaTool.TransferSlotItems(ESlotType.KeyChainContainer)
      end))
    end
    if ItemOperaTool.bInSettlement then
      self._safeBoxMask:HideLeftBtn()
    end
    self._safeBoxMask:Visible()
    self._safeBoxMask:InitWidget(item)
  elseif self._safeBoxMask then
    self._wtCutDownPanel:Collapsed()
  end
  self:_SetInvSlotViewGreyMask(bExpire)
end

-- Original source @KeyContainerView.lua, lines 591-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyContainerView][string:_SetInvSlotViewGreyMask]
KeyContainerView.SetInvSlotViewGreyMask = function(self, bShowMask)
  local allSubView = self._wtSubViewRoot:GetAllChildren()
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

return KeyContainerView
