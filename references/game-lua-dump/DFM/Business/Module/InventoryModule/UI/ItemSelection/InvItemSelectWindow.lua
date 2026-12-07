-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow
-- Debug sources: @InvItemSelectWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InvItemSelectWindow = {}

-- Original source @InvItemSelectWindow.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnClose].<upvalue:log>
InvItemSelectWindow.OnClose = function(...)
  loginfo("[InvItemSelectWindow]", ...)
end

-- Original source @InvItemSelectWindow.lua, lines 22-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:Ctor]
InvItemSelectWindow.Ctor = function(self)
  self._curSelectedPageIndex = 1
  self._targetShowItemDatas = {}
  self._targetShowShopItemDatas = {}
  self._curSelectedItem = nil
  self._curSelectedShopItem = nil
  self._curSelectedIndex = -1
  self._firstInitSlot = nil
  self._wtBaseWindow = self:Wnd("wtBaseWindow", UIWidgetBase)
  self._wtTitleTxt = self._wtBaseWindow:Wnd("Title", UITextBlock)
  self._wtMainSwitcher = self:Wnd("wtMainSwitcher", UIWidgetBase)
  self._wtItemDetailView = self:Wnd("wtItemDetailView", ItemDetailView)
  self._wtItemDetailView:SetModelPanelShowCallback(function()
    self:_CloseSelf()
  end)
  self.evtSelectionListClose = LuaEvent:NewIns("evtSelectionListClose")
  self._wtItemScrollBox = UIUtil.WndScrollGridBox(self, "wtItemScrollBox", self.OnGetItemCount, self.OnProcessItemWidget)
  self._wtShopItemScrollBox = UIUtil.WndScrollGridBox(self, "wtShopItemScrollBox", self.OnGetShopItemCount, self.OnProcessShopItemWidget)
  self._wtMainTabs = UIGroupBox:NewOn(self:Wnd("wtMainTabs"))
  self._wtCloseBtn = self:Wnd("wtCloseBtn", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
  self._wtCloseBtn:OverLoadSound(DFMAudioRes.UIClose)
end

-- Original source @InvItemSelectWindow.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnInitExtraData]
InvItemSelectWindow.OnInitExtraData = function(self, itemSlot)
  self._firstInitSlot = itemSlot
end

-- Original source @InvItemSelectWindow.lua, lines 68-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnOpen]
InvItemSelectWindow.OnOpen = function(self)
  log("OnOpen")
  if self._firstInitSlot then
    self:InitBySlotClicked(self._firstInitSlot)
    self._firstInitSlot = nil
  end
end

-- Original source @InvItemSelectWindow.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnClose]
InvItemSelectWindow.OnClose__L77_79 = function(self)
  log("OnClose")
end

-- Original source @InvItemSelectWindow.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnGetItemCount]
InvItemSelectWindow.OnGetItemCount = function(self)
  return #self._targetShowItemDatas
end

-- Original source @InvItemSelectWindow.lua, lines 93-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnProcessItemWidget]
InvItemSelectWindow.OnProcessItemWidget = function(self, position, itemWidget)
  local itemData = self._targetShowItemDatas[position + 1]
  if itemData then
    local function fOnWidgetClicked()
      Facade.SoundManager:PlayUIAudioEvent(GlobalUIAudioRes.UIClick)
      
      if self._curSelectedIndex ~= position then
        local lastIndex = self._curSelectedIndex
        self._curSelectedIndex = position
        self._wtItemScrollBox:RefreshItem(lastIndex)
        self._wtItemScrollBox:RefreshItem(self._curSelectedIndex)
        self._curSelectedItem = itemData
        self._curSelectedShopItem = nil
        self:OnItemClicked(itemData)
      end
    end
    
    itemWidget:InitByItem(itemData)
    itemWidget:SetCppValue("bHandleClick", true)
    itemWidget:SetCppValue("bSwallowClick", false)
    itemWidget.OnClicked = fOnWidgetClicked
    self:SetCellSelected(itemWidget, position == self._curSelectedIndex)
  end
end

-- Original source @InvItemSelectWindow.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnGetShopItemCount]
InvItemSelectWindow.OnGetShopItemCount = function(self)
  return #self._targetShowShopItemDatas
end

-- Original source @InvItemSelectWindow.lua, lines 124-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnProcessShopItemWidget]
InvItemSelectWindow.OnProcessShopItemWidget = function(self, position, itemWidget)
  local shopItemData = self._targetShowShopItemDatas[position + 1]
  if shopItemData then
    local function fOnWidgetClicked()
      if self._curSelectedIndex ~= position then
        local lastIndex = self._curSelectedIndex
        
        self._curSelectedIndex = position
        self._wtShopItemScrollBox:RefreshItem(lastIndex)
        self._wtShopItemScrollBox:RefreshItem(self._curSelectedIndex)
        self._curSelectedItem = nil
        self._curSelectedShopItem = shopItemData
        self:OnShopItemClicked(shopItemData)
      end
    end
    
    itemWidget:InitBySItem(shopItemData)
    itemWidget:SetCppValue("bHandleClick", true)
    itemWidget:SetCppValue("bSwallowClick", false)
    itemWidget.OnClicked = fOnWidgetClicked
    self:SetCellSelected(itemWidget, position == self._curSelectedIndex)
  end
end

-- Original source @InvItemSelectWindow.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:SetCellSelected]
InvItemSelectWindow.SetCellSelected = function(self, itemWidget, bSelected)
  itemWidget:SetSelected(bSelected)
end

-- Original source @InvItemSelectWindow.lua, lines 154-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnAssemblyBtnClicked]
InvItemSelectWindow.OnAssemblyBtnClicked = function(self)
  if self._curSelectedItem.itemMainType == EItemType.Receiver then
    local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
    local uiParam = GunsmithUIParam.SetFromItemBase(self._curSelectedItem, ESlotGroup.Player)
    Module.Gunsmith:OpenGunsmithMainUI(uiParam)
  end
  self.evtSelectionListClose:Invoke()
end

-- Original source @InvItemSelectWindow.lua, lines 165-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnHide]
InvItemSelectWindow.OnHide = function(self)
end

-- Original source @InvItemSelectWindow.lua, lines 168-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:InitDataBySlotClicked]
InvItemSelectWindow.InitDataBySlotClicked = function(self, itemSlot)
  self._targetShowItemDatas = {}
  local targetGroup = ESlotGroup.Player
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    if ItemMatchConditionTool.CheckItemMatchSOLCondition(item, itemSlot) then
      table.insert(self._targetShowItemDatas, item)
    end
  end
  table.sort(self._targetShowItemDatas, ItemSortTool.SortSelectionDeposItem)
  self._targetShowShopItemDatas = {}
  local curShopItems = Server.ShopServer:GetShopItems()
  for _, shopItem in pairs(curShopItems) do
    local item = shopItem.item
    if ItemMatchConditionTool.CheckItemMatchSOLCondition(item, itemSlot) then
      table.insert(self._targetShowShopItemDatas, shopItem)
    end
  end
  table.sort(self._targetShowShopItemDatas, ItemSortTool.SortSelectionShopSItem)
end

-- Original source @InvItemSelectWindow.lua, lines 191-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnMainTabClick]
InvItemSelectWindow.OnMainTabClick = function(self, curIndex, lastIndex)
  self._curSelectedPageIndex = curIndex
  local targetShowIndex = 2
  if curIndex == 1 then
    if #self._targetShowItemDatas == 0 then
      targetShowIndex = 2
    else
      targetShowIndex = 0
    end
  elseif curIndex == 2 then
    if #self._targetShowShopItemDatas == 0 then
      targetShowIndex = 2
    else
      targetShowIndex = 1
    end
  end
  self._wtMainSwitcher:SetActiveWidgetIndex(targetShowIndex)
  self:SelectFirstItem()
end

-- Original source @InvItemSelectWindow.lua, lines 217-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:SelectFirstItem]
InvItemSelectWindow.SelectFirstItem = function(self)
  if self._curSelectedPageIndex == 1 then
    if #self._targetShowItemDatas == 0 then
      self._curSelectedIndex = -1
      self:OnItemClicked(nil)
    else
      self._curSelectedItem = self._targetShowItemDatas[1]
      self._curSelectedShopItem = nil
      self._curSelectedIndex = 0
      self._wtItemScrollBox:RefreshAllItems()
      self:OnItemClicked(self._curSelectedItem)
    end
  elseif self._curSelectedPageIndex == 2 then
    if #self._targetShowShopItemDatas == 0 then
      self._curSelectedIndex = -1
      self:OnShopItemClicked(nil)
    else
      self._curSelectedItem = nil
      self._curSelectedShopItem = self._targetShowShopItemDatas[1]
      self._curSelectedIndex = 0
      self._wtShopItemScrollBox:RefreshAllItems()
      self:OnShopItemClicked(self._curSelectedShopItem)
    end
  end
end

-- Original source @InvItemSelectWindow.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnItemClicked]
InvItemSelectWindow.OnItemClicked = function(self, item)
  self:_UpdateItemDetailByItem(item)
end

-- Original source @InvItemSelectWindow.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:OnShopItemClicked]
InvItemSelectWindow.OnShopItemClicked = function(self, shopItem)
  self:_UpdateItemDetailByShopItem(shopItem)
end

-- Original source @InvItemSelectWindow.lua, lines 258-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:_UpdateItemDetailByItem]
InvItemSelectWindow.UpdateItemDetailByItem = function(self, item)
  if item then
    self._wtItemDetailView:SelfHitTestInvisible()
    PartsDisplayTool.RefreshPartsDisplayObj(item)
    local inSlot = item.InSlot
    local btnTypes = {}
    if inSlot then
      if inSlot:IsEquipableSlot() then
        local unEquipBtnType = self:_CreateCustomUnEquipBtnType(item)
        table.insert(btnTypes, unEquipBtnType)
      else
        local equipBtnType = self:_CreateCustomEquipBtnType(item)
        table.insert(btnTypes, equipBtnType)
      end
    end
    self._wtItemDetailView:UpdateItem(item, true, btnTypes)
  else
    self._wtItemDetailView:Collapsed()
  end
end

-- Original source @InvItemSelectWindow.lua, lines 284-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:_UpdateItemDetailByShopItem]
InvItemSelectWindow.UpdateItemDetailByShopItem = function(self, shopItem)
  if shopItem then
    self._wtItemDetailView:SelfHitTestInvisible()
    PartsDisplayTool.RefreshPartsDisplayObj(shopItem.item)
    local btnTypes = {}
    if shopItem:GetIsUnlock() then
      local buyAndEquipBtnType = self:_CreateBuyAndEquipBtnType(shopItem)
      table.insert(btnTypes, buyAndEquipBtnType)
    else
      local shopItemLockBtnType = {
        txt = shopItem:GetUnlockLvText(true),
        bEnable = false
      }
      table.insert(btnTypes, shopItemLockBtnType)
    end
    self._wtItemDetailView:UpdateItem(shopItem.item, true, btnTypes)
  else
    self._wtItemDetailView:Collapsed()
  end
end

-- Original source @InvItemSelectWindow.lua, lines 309-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:_CreateCustomUnEquipBtnType]
InvItemSelectWindow.CreateCustomUnEquipBtnType = function(self, item)
  local function fCustomUnEquip(refItem)
    ItemOperaTool.DoUnEquipItem(refItem)
    
    self:_CloseSelf()
  end

  local unEquipBtnType = {
    fOnClick = fCustomUnEquip,
    txt = Module.Inventory.Config.Loc.SelectionUnEquipBtnText
  }
  return unEquipBtnType
end

-- Original source @InvItemSelectWindow.lua, lines 323-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:_CreateCustomEquipBtnType]
InvItemSelectWindow.CreateCustomEquipBtnType = function(self, item)
  local function fCustomEquip(refItem)
    ItemOperaTool.DoPlaceItem(refItem, self._wtCurProcessSlot)
    
    self:_CloseSelf()
  end

  local equipBtnType = {
    fOnClick = fCustomEquip,
    txt = Module.Inventory.Config.Loc.SelectionEquipBtnText
  }
  return equipBtnType
end

-- Original source @InvItemSelectWindow.lua, lines 337-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:_CreateBuyAndEquipBtnType]
InvItemSelectWindow.CreateBuyAndEquipBtnType = function(self, shopItem)
  local function fBuyAndEquip()
    local entranceType = LogAnalysisTool.EMallExtranceType.Selection
    
    Module.Shop:DoShopProp(shopItem, 1, self._wtCurProcessSlot.SlotType, entranceType)
    self:_CloseSelf()
  end

  local buyAndEquipBtnType = {
    fOnClick = fBuyAndEquip,
    txt = Module.Inventory.Config.Loc.SelectionBuyAndEquipBtnText
  }
  return buyAndEquipBtnType
end

-- Original source @InvItemSelectWindow.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:_OnCloseBtnClick]
InvItemSelectWindow.OnCloseBtnClick = function(self)
  self:_CloseSelf()
end

-- Original source @InvItemSelectWindow.lua, lines 356-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:_CloseSelf]
InvItemSelectWindow.CloseSelf = function(self)
  Module.Inventory.Config.Events.evtNotifyDepositDetailReset:Invoke()
  Facade.UIManager:CloseUI(self)
end

-- Original source @InvItemSelectWindow.lua, lines 365-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemSelection.InvItemSelectWindow][string:InitBySlotClicked]
InvItemSelectWindow.InitBySlotClicked = function(self, itemSlot)
  self._wtMainTabs:InitGroup(self.OnMainTabClick, self, 1, false)
  self._wtCurProcessSlot = itemSlot
  self:InitDataBySlotClicked(itemSlot)
  if itemSlot:IsExtendSlot() then
    self._wtTitleTxt:SetText(Module.Inventory.Config.Loc.SelectionExtTitle)
  else
    self._wtTitleTxt:SetText(Module.Inventory.Config.Loc.SelectionDefaultTitle)
  end
  self._wtMainTabs:Check(1)
  self:OnMainTabClick(1, 0)
end

return InvItemSelectWindow
