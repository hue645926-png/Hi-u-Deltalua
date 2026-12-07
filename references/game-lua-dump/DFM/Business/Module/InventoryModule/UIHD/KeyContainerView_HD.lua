-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD
-- Debug sources: @KeyContainerView_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyContainerView_HD = {}

-- Original source @KeyContainerView_HD.lua, lines 20-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:Ctor]
KeyContainerView_HD.Ctor = function(self)
  self._bCollapsed = false
  self._allSubViews = {}
  self._showTime = 0
  self._collapsedCallback = nil
  self._wtSubViewRoot = self:Wnd("wtSubViewRoot", UIWidgetBase)
  self._wtKeysNum = self:Wnd("wtKeysNum", UITextBlock)
  self._wtBgBorder = self:Wnd("DFBorder_0", UIWidgetBase)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    self._wtBgBorder:SetBrushColor(ColorUtil.GetLinearColorByHex("#ffffff00"))
  end
  self._keyContainerCapacity = {}
end

-- Original source @KeyContainerView_HD.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:OnClose]
KeyContainerView_HD.OnClose = function(self)
end

-- Original source @KeyContainerView_HD.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:OnShow]
KeyContainerView_HD.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMoved, self)
  self:AddLuaEvent(InventoryConfig.Events.evtRefreshKeysContainerCapacity, self._OnRefreshCapacity, self)
  self:_InternalRefresh()
end

-- Original source @KeyContainerView_HD.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:OnHide]
KeyContainerView_HD.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @KeyContainerView_HD.lua, lines 66-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:GetViewByItem]
KeyContainerView_HD.GetViewByItem = function(self, item)
  for index, keySlotSubView in pairs(self._allSubViews) do
    local mainSlotView = keySlotSubView:GetMainSlotView()
    local itemView = mainSlotView:GetViewByItem(item)
    if itemView then
      return itemView
    end
  end
  return nil
end

-- Original source @KeyContainerView_HD.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:ForceCollapse]
KeyContainerView_HD.ForceCollapse = function(self, bForceCollapsed)
  self:_OnCollapsedBtnClick(bForceCollapsed)
end

-- Original source @KeyContainerView_HD.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:BindCollapseCallback]
KeyContainerView_HD.BindCollapseCallback = function(self, callback)
  self._collapsedCallback = callback
end

-- Original source @KeyContainerView_HD.lua, lines 86-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:HideTitle]
KeyContainerView_HD.HideTitle = function(self, bHideTitle)
  if bHideTitle then
    self._wtTitlePanel:Collapsed()
  else
    self._wtTitlePanel:SelfHitTestInvisible()
  end
end

-- Original source @KeyContainerView_HD.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:RefreshView]
KeyContainerView_HD.RefreshView = function(self)
  self:_InternalRefresh()
end

-- Original source @KeyContainerView_HD.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:IsCollapsed]
KeyContainerView_HD.IsCollapsed = function(self)
  return self._bCollapsed
end

-- Original source @KeyContainerView_HD.lua, lines 109-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:_InternalRefresh]
KeyContainerView_HD.InternalRefresh = function(self)
  local keyChainContainer = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  local allSpaces = keyChainContainer:GetAllSpaces()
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
    if lhs ~= rhs then
      return lOrder < rOrder
    else
      return lhs < rhs
    end
  end)
  self._wtSubViewRoot:ClearChildren()
  for _, index in ipairs(allSpaceIndexs) do
    local keyContainerSubView = self._allSubViews[index]
    if allSpaces[index].validNum == 0 then
      return
    end
    if not keyContainerSubView then
      local subViewWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.KeyContainerViewItem, self._wtSubViewRoot)
      local keyContainerSubView = getfromweak(subViewWeakIns)
      if keyContainerSubView then
        keyContainerSubView:InitBySpace(index)
        self._allSubViews[index] = keyContainerSubView
        keyContainerSubView:RefreshView(true)
      end
    else
      keyContainerSubView:RefreshView(false)
      self._wtSubViewRoot:AddChild(keyContainerSubView)
    end
  end
end

-- Original source @KeyContainerView_HD.lua, lines 158-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:_OnCollapsedBtnClick]
KeyContainerView_HD.OnCollapsedBtnClick = function(self, bForceCollapsed)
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
    if self._showTime <= KeyContainerView_HD.SHOW_HINT_TIP_TIME then
      self:_OnTitleBtnClick()
    end
  end
  if self._collapsedCallback then
    self._collapsedCallback(self._bCollapsed)
  end
end

-- Original source @KeyContainerView_HD.lua, lines 190-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:_OnTitleBtnClick]
KeyContainerView_HD.OnTitleBtnClick = function(self)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    self:PlayWidgetAnim(self.Anim_HintTip)
  end
end

-- Original source @KeyContainerView_HD.lua, lines 196-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:_OnItemMoved]
KeyContainerView_HD.OnItemMoved = function(self, itemMoveInfo)
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  if oldLoc and oldLoc.ItemSlot.SlotType == ESlotType.KeyChain or newLoc and newLoc.ItemSlot.SlotType == ESlotType.KeyChain then
    self:_InternalRefresh()
  end
end

-- Original source @KeyContainerView_HD.lua, lines 208-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UIHD.KeyContainerView_HD][string:_OnRefreshCapacity]
KeyContainerView_HD.OnRefreshCapacity = function(self, index, capacityTable)
  self._keyContainerCapacity[index] = capacityTable
  local equipped = 0
  local total = 0
  for _, value in pairs(self._keyContainerCapacity) do
    equipped = equipped + value[1]
    total = total + value[2]
  end
  self._wtKeysNum:SetText(string.format("%d/%d", equipped, total))
end

return KeyContainerView_HD
