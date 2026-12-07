-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList
-- Debug sources: @SelectionEquipSplitList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionEquipSplitList = {}

-- Original source @SelectionEquipSplitList.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnClose].<upvalue:log>
SelectionEquipSplitList.OnClose = function(...)
  loginfo("[SelectionEquipSplitList]", ...)
end

-- Original source @SelectionEquipSplitList.lua, lines 23-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:Ctor]
SelectionEquipSplitList.Ctor = function(self)
  self._curSelectedPageIndex = 1
  self._targetShowItemDatas = {}
  self._targetShowShopItemDatas = {}
  self._curSelectedItem = nil
  self._curSelectedShopItem = nil
  self._curSelectedIndex = -1
  self._wtMainSwitcher = self:Wnd("W_MainSwitcher", UIWidgetSwitcher)
  self._wtBtnProcess = self:Wnd("W_ProcessBtn", UIButton)
  self._wtBtnUnEquip = self:Wnd("W_UnEquipBtn", UIButton)
  self._wtBtnChange = self:Wnd("W_ChangeBtn", UIButton)
  self._wtLabelMarkBtn = self:Wnd("wtLabelMarkBtn", ItemLabelMarkBtn)
  self._wtItemDetail = self:Wnd("W_ItemDetail_1", UIWidgetBase)
  self._wtBtnsSwitcher = self:Wnd("WidgetSwitcher_Bths", UIWidgetSwitcher)
  self.evtSelectionListClose = LuaEvent:NewIns("evtSelectionListClose")
  self._wtItemScrollBox = UIUtil.WndScrollGridBox(self, "ItemScrollBox", self.OnGetItemCount, self.OnProcessItemWidget)
  self._wtShopItemScrollBox = UIUtil.WndScrollGridBox(self, "ShopItemScrollBox", self.OnGetShopItemCount, self.OnProcessShopItemWidget)
  self._wtMainTabs = UIGroupBox:NewOn(self:Wnd("W_MainTabs"))
  self._wtRightPanel = self:Wnd("W_RightPanel", UIWidgetBase)
  self:BindEventListeners()
end

-- Original source @SelectionEquipSplitList.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:BindEventListeners]
SelectionEquipSplitList.BindEventListeners = function(self)
  self._wtBtnProcess.Button_Common:Event("OnClicked", self.OnProcessBtnClicked, self)
  self._wtBtnUnEquip.Button_Common:Event("OnClicked", self.OnProcessBtnClicked, self)
  self._wtBtnChange.Button_Common:Event("OnClicked", self.OnAssemblyBtnClicked, self)
end

-- Original source @SelectionEquipSplitList.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnOpen]
SelectionEquipSplitList.OnOpen = function(self)
  log("OnOpen")
end

-- Original source @SelectionEquipSplitList.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnClose]
SelectionEquipSplitList.OnClose__L67_69 = function(self)
  log("OnClose")
end

-- Original source @SelectionEquipSplitList.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnGetItemCount]
SelectionEquipSplitList.OnGetItemCount = function(self)
  return #self._targetShowItemDatas
end

-- Original source @SelectionEquipSplitList.lua, lines 76-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnProcessItemWidget]
SelectionEquipSplitList.OnProcessItemWidget = function(self, position, itemWidget)
  local itemData = self._targetShowItemDatas[position + 1]
  if itemData then
    local function OnWidgetClicked()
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
    itemWidget.OnClicked = OnWidgetClicked
    self:SetCellSelected(itemWidget, position == self._curSelectedIndex)
  end
end

-- Original source @SelectionEquipSplitList.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnGetShopItemCount]
SelectionEquipSplitList.OnGetShopItemCount = function(self)
  return #self._targetShowShopItemDatas
end

-- Original source @SelectionEquipSplitList.lua, lines 106-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnProcessShopItemWidget]
SelectionEquipSplitList.OnProcessShopItemWidget = function(self, position, itemWidget)
  local shopItemData = self._targetShowShopItemDatas[position + 1]
  if shopItemData then
    local function OnWidgetClicked()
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
    itemWidget.OnClicked = OnWidgetClicked
    self:SetCellSelected(itemWidget, position == self._curSelectedIndex)
  end
end

-- Original source @SelectionEquipSplitList.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:SetCellSelected]
SelectionEquipSplitList.SetCellSelected = function(self, itemWidget, bSelected)
  itemWidget:SetSelected(bSelected)
end

-- Original source @SelectionEquipSplitList.lua, lines 137-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnAssemblyBtnClicked]
SelectionEquipSplitList.OnAssemblyBtnClicked = function(self)
  if self._curSelectedItem.itemMainType == EItemType.Receiver then
    local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
    local uiParam = GunsmithUIParam.SetFromItemBase(self._curSelectedItem, ESlotGroup.Player)
    Module.Gunsmith:OpenGunsmithMainUI(uiParam)
  end
  self.evtSelectionListClose:Invoke()
end

-- Original source @SelectionEquipSplitList.lua, lines 148-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnHide]
SelectionEquipSplitList.OnHide = function(self)
end

-- Original source @SelectionEquipSplitList.lua, lines 152-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:InitBySlotClicked]
SelectionEquipSplitList.InitBySlotClicked = function(self, itemSlot)
  self._wtMainTabs:InitGroup(self.OnMainTabClick, self, 1, false)
  self._wtCurProcessSlot = itemSlot
  self:InitDataBySlotClicked(itemSlot)
  self._wtMainTabs:Check(1)
  self:OnMainTabClick(1, 0)
end

-- Original source @SelectionEquipSplitList.lua, lines 163-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:InitDataBySlotClicked]
SelectionEquipSplitList.InitDataBySlotClicked = function(self, itemSlot)
  self._targetShowItemDatas = {}
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.Player) do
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

-- Original source @SelectionEquipSplitList.lua, lines 185-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnMainTabClick]
SelectionEquipSplitList.OnMainTabClick = function(self, curIndex, lastIndex)
  logerror(curIndex, lastIndex)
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

-- Original source @SelectionEquipSplitList.lua, lines 212-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:SelectFirstItem]
SelectionEquipSplitList.SelectFirstItem = function(self)
  if self._curSelectedPageIndex == 1 then
    if #self._targetShowItemDatas == 0 then
      self._curSelectedIndex = -1
      self:OnItemClicked(nil)
      self._wtBtnProcess:BPSetStyle(1)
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
      self._wtBtnProcess:BPSetStyle(1)
    else
      self._curSelectedItem = nil
      self._curSelectedShopItem = self._targetShowShopItemDatas[1]
      self._curSelectedIndex = 0
      self._wtShopItemScrollBox:RefreshAllItems()
      self:OnShopItemClicked(self._curSelectedShopItem)
    end
  end
end

-- Original source @SelectionEquipSplitList.lua, lines 245-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnItemClicked]
SelectionEquipSplitList.OnItemClicked = function(self, item)
  if item then
    self._wtRightPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtItemDetail:SetItem(item)
    self._wtLabelMarkBtn:SetItem(item.id)
    loginfo("[xxww] SelectionEquipSplitList:OnItemClicked")
    PartsDisplayTool.RefreshPartsDisplayObj(item)
    self:RefreshBtnByItem(item)
  else
    self._wtRightPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SelectionEquipSplitList.lua, lines 258-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:RefreshBtnByItem]
SelectionEquipSplitList.RefreshBtnByItem = function(self, item)
  local inSlot = item.inSlot
  if inSlot then
    self._wtBtnProcess:BPSetStyle(0)
    local btnText = ""
    if Server.InventoryServer:GetEditMode() == EEditMode.Preset then
      if item:IsEquipped() then
        btnText = Module.ArmedForce.Config.Loc.DetailViewRemovePresetBtnText
      else
        btnText = CommonConfig.Loc.Confirm
      end
    elseif inSlot:IsEquipableSlot() then
      btnText = ArmedForceConfig.Loc.SelectionUnEquipBtnText
      self._wtBtnsSwitcher:SetActiveWidgetIndex(1)
      if self._curSelectedItem.itemMainType == EItemType.Receiver then
        self._wtBtnChange:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      else
        self._wtBtnChange:SetVisibility(ESlateVisibility.Collapsed)
      end
    else
      btnText = ArmedForceConfig.Loc.SelectionEquipBtnText
      self._wtBtnsSwitcher:SetActiveWidgetIndex(0)
    end
    self._wtBtnProcess:SetName(btnText)
  end
end

-- Original source @SelectionEquipSplitList.lua, lines 289-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnShopItemClicked]
SelectionEquipSplitList.OnShopItemClicked = function(self, shopItem)
  if shopItem then
    self:OnItemClicked(shopItem.item)
    self:RefreshBtnByShopItem(shopItem)
  end
end

-- Original source @SelectionEquipSplitList.lua, lines 296-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:RefreshBtnByShopItem]
SelectionEquipSplitList.RefreshBtnByShopItem = function(self, shopItem)
  local btnText = ""
  if Server.InventoryServer:GetEditMode() == EEditMode.Preset then
    if shopItem.item:IsEquipped() then
      btnText = ArmedForceConfig.Loc.SelectionRemovePresetBtnText
    else
      btnText = ArmedForceConfig.Loc.SelectionUsePresetBtnText
    end
  elseif shopItem:GetIsUnlock() then
    self._wtBtnProcess:BPSetStyle(0)
    btnText = ArmedForceConfig.Loc.SelectionBuyAndEquipBtnText
  else
    self._wtBtnProcess:BPSetStyle(1)
    btnText = shopItem:GetUnlockLvText()
  end
  self._wtBtnsSwitcher:SetActiveWidgetIndex(0)
  self._wtBtnProcess:SetName(btnText)
end

-- Original source @SelectionEquipSplitList.lua, lines 317-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:OnProcessBtnClicked]
SelectionEquipSplitList.OnProcessBtnClicked = function(self)
  if Server.InventoryServer:GetEditMode() == EEditMode.Preset then
    if self._curSelectedItem then
      Module.ArmedForce:TryHandleItem(self._curSelectedItem)
      self.evtSelectionListClose:Invoke()
    end
  elseif self._curSelectedPageIndex == 1 then
    if self._curSelectedItem then
      if self._curSelectedItem:IsEquipped() then
        ItemOperaTool.DoUnEquipItem(self._curSelectedItem)
      else
        Module.CommonTips:ShowSimpleTip(string.format(Module.Shop.Config.Loc.EquipSuccess, self._curSelectedItem.name))
        ItemOperaTool.DoPlaceItem(self._curSelectedItem, self._wtCurProcessSlot)
      end
      self.evtSelectionListClose:Invoke()
    end
  elseif self._curSelectedPageIndex == 2 and self._curSelectedShopItem then
    if self._curSelectedShopItem:GetIsUnlock() then
      local entranceType = LogAnalysisTool.EMallExtranceType.Selection
      Module.Shop:DoShopProp(self._curSelectedShopItem, 1, self._wtCurProcessSlot.SlotType, entranceType)
      self.evtSelectionListClose:Invoke()
    else
      local unlockTipStr = string.format(Module.Shop.Config.Loc.NotUnlockTip, self._curSelectedShopItem.item.name)
      Module.CommonTips:ShowSimpleTip(unlockTipStr)
    end
  end
end

-- Original source @SelectionEquipSplitList.lua, lines 351-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SplitSelection.SelectionEquipSplitList][string:CheckIfModeMatch]
SelectionEquipSplitList.CheckIfModeMatch = function(self)
  local slotConfig = self._curSelectedItem.inSlot:GetSelfSlotConfig()
  local gameMode = Server.GameModeServer:GetMainMode()
  loginfo("SelectionEquipSplitList ", slotConfig.SlotType, gameMode)
  return slotConfig:IsSOLWeaponSlot() and gameMode == 2 or slotConfig:IsPVEWeaponSlot() and gameMode == 1
end

return SelectionEquipSplitList
