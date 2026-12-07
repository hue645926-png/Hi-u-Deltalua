-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow
-- Debug sources: @AucSellConfirmWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AucSellConfirmWindow = {}

-- Original source @AucSellConfirmWindow.lua, lines 24-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:Ctor]
AucSellConfirmWindow.Ctor = function(self)
  self._wtRootWindow = self:Wnd("wtRootWindow", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtRootWindow:BindCloseCallBack(fCallbackIns)
  self._wtCloseBtn = self._wtRootWindow:Wnd("wtCloseBtn", UIButton)
  self._wtCloseBtn:Event("OnClicked", self._OnCloseBtnClick, self)
  self._wtItemIconBp = self:Wnd("wtItemIconBp", UIWidgetBase)
  self._wtItemIcon = self._wtItemIconBp:Wnd("ItemIcon", UIImage)
  self._wtNormalSellRoot = self:Wnd("wtNormalSellRoot", UIWidgetBase)
  self._wtNormalPrice = self:Wnd("wtNormalPrice", UITextBlock)
  self._wtNormalPriceIcon = self:Wnd("wtNormalPriceIcon", UIImage)
  self._wtNormalSellBtn = self:Wnd("wtNormalSellBtn", CommonButton)
  self._wtNormalSellBtn:Event("OnClicked", self._OnNormalSellBtnClick, self)
  self._wtAuctionSellRoot = self:Wnd("wtAuctionSellRoot", UIWidgetBase)
  self._wtAuctionPriceRoot = self:Wnd("wtAuctionPriceRoot", UIWidgetBase)
  self._wtAuctionPrice = self:Wnd("wtAuctionPrice", UITextBlock)
  self._wtAuctionPriceIcon = self:Wnd("wtAuctionPriceIcon", UIImage)
  self._wtAuctionSellBtn = self:Wnd("wtAuctionSellBtn", CommonButton)
  Module.ModuleUnlock:SetButtonModuleUnlock(self._wtAuctionSellBtn, {
    moduleID = SwitchModuleID.ModuleAuctionSell,
    fOnClickCallback = self._OnAuctionBtnClick,
    caller = self,
    bGrey = true,
    bShowUnlockTips = true,
    bIntercept = true
  })
  self._wtAuctionRecentPriceTitle = self:Wnd("wtAuctionRecentPriceTitle", UITextBlock)
  self._wtAuctionRecentText = self:Wnd("wtAuctionRecentText", UITextBlock)
  self._wtCloseBtn:OverLoadSound(DFMAudioRes.UIClose)
  self._wtNormalSellBtn:OverLoadSound(DFMAudioRes.UIWHSellConfirm)
  self._wtAuctionSellBtn:OverLoadSound(DFMAudioRes.UIAHOpen)
end

-- Original source @AucSellConfirmWindow.lua, lines 57-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:OnInitExtraData]
AucSellConfirmWindow.OnInitExtraData = function(self, items, sellNums)
  self._items = items
  self._sellNums = sellNums
  local item = self._items[1]
  self:_FetchItemAuctionHistory(item)
end

-- Original source @AucSellConfirmWindow.lua, lines 65-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:OnOpen]
AucSellConfirmWindow.OnOpen = function(self)
  self:AddLuaEvent(Server.AuctionServer.Events.evtFetchPropSaleHistory, self._OnFetchPropSaleHistory, self)
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtAuctionPriceRoot)
  self._targetPos = slot:GetPosition()
  slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtAuctionRecentText)
  self._sourcePos = slot:GetPosition()
end

-- Original source @AucSellConfirmWindow.lua, lines 75-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:OnClose]
AucSellConfirmWindow.OnClose = function(self)
  self:RemoveAllLuaEvent()
  Module.ModuleUnlock:RemoveWidgetByModuleID(self._wtAuctionSellBtn, SwitchModuleID.ModuleAuctionSell)
end

-- Original source @AucSellConfirmWindow.lua, lines 80-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:OnShow]
AucSellConfirmWindow.OnShow = function(self)
  local item = self._items[1]
  local sellNum = self._sellNums[1]
  self:_InitSellTxtShow(item, sellNum)
  self:_InitItem(item, sellNum)
end

-- Original source @AucSellConfirmWindow.lua, lines 88-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:_InitItem]
AucSellConfirmWindow.InitItem = function(self, item, sellNum)
  local auctionServer = Server.AuctionServer
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
  local bCanSellInAuction = auctionServer:CheckPropCanSell(item, false)
  if bCanSellInAuction then
    self._wtAuctionSellRoot:SelfHitTestInvisible()
  else
    self._wtAuctionSellRoot:Collapsed()
  end
end

-- Original source @AucSellConfirmWindow.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:_FetchItemAuctionHistory]
AucSellConfirmWindow.FetchItemAuctionHistory = function(self, item)
  Server.AuctionServer:FetchPropSaleHistory(item.id, AucSellConfirmWindow.AUCTION_HISTORY_DURATION_HOUR)
end

-- Original source @AucSellConfirmWindow.lua, lines 107-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:_OnFetchPropSaleHistory]
AucSellConfirmWindow.OnFetchPropSaleHistory = function(self, res)
  if res.result == 0 then
    local aucPrice = res.avg_sale_price
    local aucCount = res.sale_cnt
    self._wtAuctionPrice:SetText(tostring(aucPrice))
    local recentNumText = string.format(InventoryConfig.Loc.AucSellConfirmWindowRecentNumText, AucSellConfirmWindow.AUCTION_HISTORY_DURATION_HOUR, aucCount)
    self._wtAuctionRecentText:SetText(recentNumText)
    local recentPriceText = string.format(InventoryConfig.Loc.AucSellConfirmWindowRecentPriceText, AucSellConfirmWindow.AUCTION_HISTORY_DURATION_HOUR)
    self._wtAuctionRecentPriceTitle:SetText(recentPriceText)
    local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtAuctionRecentText)
    if 0 < aucCount then
      self._wtAuctionPriceRoot:SelfHitTestInvisible()
      slot:SetPosition(self._sourcePos)
    else
      self._wtAuctionPriceRoot:Collapsed()
      slot:SetPosition(self._targetPos)
    end
  else
  end
end

-- Original source @AucSellConfirmWindow.lua, lines 134-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:_InitSellTxtShow]
AucSellConfirmWindow.InitSellTxtShow = function(self, item, sellNum)
  local sellPrice = item:GetSingleSellPrice() * sellNum
  self._wtNormalPrice:SetText(tostring(StringUtil.NumberWithThousandBit(sellPrice)))
  self._wtRootWindow:SetTitle(string.format("%s x %d", item.name, sellNum))
  local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  local currencyIconPath = ECurrencyClientType2ImgPath[currencyClientType]
  self._wtNormalPriceIcon:AsyncSetImagePath(currencyIconPath, false)
end

-- Original source @AucSellConfirmWindow.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:_OnCloseBtnClick]
AucSellConfirmWindow.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @AucSellConfirmWindow.lua, lines 148-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:_OnNormalSellBtnClick]
AucSellConfirmWindow.OnNormalSellBtnClick = function(self)
  Server.ShopServer:DoSellItemsReq(self._items, self._sellNums)
  Facade.UIManager:CloseUI(self)
end

-- Original source @AucSellConfirmWindow.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:_OnAuctionBtnClick]
AucSellConfirmWindow.OnAuctionBtnClick = function(self)
  if #self._items == 1 then
    local item = self._items[1]
    Module.Auction:JumpToSellPage(item)
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @AucSellConfirmWindow.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.AucSellConfirmWindow][string:OnNavBack]
AucSellConfirmWindow.OnNavBack = function(self)
  return false
end

return AucSellConfirmWindow
