-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow
-- Debug sources: @WarehouseBatchSellWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseBatchSellWindow = {}

-- Original source @WarehouseBatchSellWindow.lua, lines 17-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:Ctor]
WarehouseBatchSellWindow.Ctor = function(self)
  self._wtRootWindow = self:Wnd("wtMainWindow", CommonPopWindows)
  local fCloseCallback = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtRootWindow:BindCloseCallBack(fCloseCallback)
  local dfCommonButtons = self._wtRootWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
    {
      btnText = Module.Inventory.Config.Loc.CancelText,
      fClickCallback = self._OnCancelBtnClicked,
      caller = self
    },
    {
      btnText = Module.Inventory.Config.Loc.InvSellConfirmText,
      fClickCallback = self._OnSellBtnClicked,
      caller = self,
      bNeedClose = false
    }
  }, false)
  self.sellItems = {}
  self.sellNums = {}
  self.itemsNums = {}
  self.itemsInfo = {}
  self._weaponList = {}
  self._wtScrollGridSellItems = UIUtil.WndScrollGridBox(self, "ScrollGridBox_BatchSell", self.OnGetItemCount, self.OnProcessItemWidget)
  self._wtSellTxt = self:Wnd("wtMainTxt", UITextBlock)
  self._wtRecoveryTips = self:Wnd("WBP_Recovery_Tips", UIWidgetBase)
end

-- Original source @WarehouseBatchSellWindow.lua, lines 44-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:OnShow]
WarehouseBatchSellWindow.OnShow = function(self)
  self._wtRootWindow:SetTitle(Module.Inventory.Config.Loc.BatchSellTitle)
  self._wtScrollGridSellItems:RefreshAllItems()
  self:SetMainTxt()
  self:_EnableGamepadFeature()
  Module.Inventory.Config.Events.evtOnBatchSellWindowShow:Invoke()
  if Server.RecoveryServer:IsInRecoveryState() then
    self._wtRecoveryTips:Visible()
  else
    self._wtRecoveryTips:Collapsed()
  end
end

-- Original source @WarehouseBatchSellWindow.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:OnClose]
WarehouseBatchSellWindow.OnClose = function(self)
end

-- Original source @WarehouseBatchSellWindow.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:OnHide]
WarehouseBatchSellWindow.OnHide = function(self)
  self:_DisableGamepadFeature()
end

-- Original source @WarehouseBatchSellWindow.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:OnInitExtraData]
WarehouseBatchSellWindow.OnInitExtraData = function(self, sellItems, sellNums)
  self.sellItems = sellItems
  self.sellNums = sellNums
end

-- Original source @WarehouseBatchSellWindow.lua, lines 73-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:OnGetItemCount]
WarehouseBatchSellWindow.OnGetItemCount = function(self)
  local itemsInfo = {}
  for i, item in ipairs(self.sellItems) do
    if item:IsWeapon() then
      table.insert(self._weaponList, item)
    end
    if not itemsInfo[item.id] then
      itemsInfo[item.id] = true
      table.insert(self.itemsInfo, item)
    end
    self.itemsNums[item.id] = self.itemsNums[item.id] and self.itemsNums[item.id] + item.num or item.num
  end
  return #self.itemsInfo
end

-- Original source @WarehouseBatchSellWindow.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:OnProcessItemWidget]
WarehouseBatchSellWindow.OnProcessItemWidget = function(self, position, itemWidget)
  local itemInfo = self.itemsInfo[position + 1]
  itemWidget:InitItem(itemInfo, self.itemsNums[itemInfo.id], self._weaponList)
end

-- Original source @WarehouseBatchSellWindow.lua, lines 95-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:SetMainTxt]
WarehouseBatchSellWindow.SetMainTxt = function(self)
  local totalPrice = 0
  for _, item in ipairs(self.sellItems) do
    totalPrice = totalPrice + item:GetTotalMallSellPrice()
  end
  local currencyTips = ItemOperaTool.CheckRunSolChallengeMode() and Module.Inventory.Config.Loc.BatchSOLChallengeSellPopMainText or Module.Inventory.Config.Loc.BatchSellPopMainText
  self._wtSellTxt:SetText(string.format(currencyTips, MathUtil.GetNumberFormatStr(totalPrice)))
end

-- Original source @WarehouseBatchSellWindow.lua, lines 108-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:_EnableGamepadFeature]
WarehouseBatchSellWindow.EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._wtSellItemsNavGroup then
    self._wtSellItemsNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollGridSellItems, self, "Hittest")
    if self._wtSellItemsNavGroup then
      self._wtSellItemsNavGroup:AddNavWidgetToArray(self._wtScrollGridSellItems)
      self._wtSellItemsNavGroup:SetScrollRecipient(self._wtScrollGridSellItems)
      self._wtSellItemsNavGroup:MarkIsStackControlGroup()
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtSellItemsNavGroup)
    end
  end
end

-- Original source @WarehouseBatchSellWindow.lua, lines 124-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:_DisableGamepadFeature]
WarehouseBatchSellWindow.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtSellItemsNavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtSellItemsNavGroup = nil
  end
end

-- Original source @WarehouseBatchSellWindow.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:_OnCloseBtnClicked]
WarehouseBatchSellWindow.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @WarehouseBatchSellWindow.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:_OnCancelBtnClicked]
WarehouseBatchSellWindow.OnCancelBtnClicked = function(self)
  self:_OnCloseBtnClicked()
end

-- Original source @WarehouseBatchSellWindow.lua, lines 146-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:_HasLimitedItemInSellList]
WarehouseBatchSellWindow.HasLimitedItemInSellList = function(self)
  for _, item in ipairs(self.sellItems) do
    local shopItem = Server.ShopServer:GetPurchaseShopItemById(item.id)
    if shopItem and shopItem:GetArenaShopLimitType() > 0 then
      return true
    end
  end
  return false
end

-- Original source @WarehouseBatchSellWindow.lua, lines 156-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:_OnSellBtnClicked]
WarehouseBatchSellWindow.OnSellBtnClicked = function(self)
  local bIsSolChallengeMode = ItemOperaTool.CheckRunSolChallengeMode()
  local sellItems = self.sellItems
  local sellNums = self.sellNums

  local function fDoSell()
    if bIsSolChallengeMode then
      Server.ShopArenaServer:DoSellItemsReq(sellItems, sellNums)
    else
      Server.ShopServer:DoSellItemsReq(sellItems, sellNums)
    end
    Module.Inventory.Config.Events.evtTrySale:Invoke()
  end

  if bIsSolChallengeMode and self:_HasLimitedItemInSellList() then
    local confirmText = Module.Inventory.Config.Loc.BatchSOLChallengeSellLimitItemConfirmText
    local weakSelf = makeweak(self)
    Module.CommonTips:ShowConfirmWindow(confirmText, function()
      fDoSell()
      local selfIns = getfromweak(weakSelf)
      if selfIns and not hasdestroy(selfIns) then
        Facade.UIManager:CloseUI(selfIns)
      end
    end, nil, Module.Inventory.Config.Loc.InvSellCancelText, Module.Inventory.Config.Loc.InvSellConfirmText)
    return
  end
  fDoSell()
  self:OnNavBack()
end

-- Original source @WarehouseBatchSellWindow.lua, lines 205-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseBatchSellWindow][string:OnNavBack]
WarehouseBatchSellWindow.OnNavBack = function(self)
  self:_OnCloseBtnClicked()
  return true
end

return WarehouseBatchSellWindow
