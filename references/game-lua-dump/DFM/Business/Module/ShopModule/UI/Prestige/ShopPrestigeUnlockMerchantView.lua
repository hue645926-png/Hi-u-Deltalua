-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView
-- Debug sources: @ShopPrestigeUnlockMerchantView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPrestigeUnlockMerchantView = {}

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 9-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:Ctor]
ShopPrestigeUnlockMerchantView.Ctor = function(self)
  self._wtImgMerchant = self:Wnd("Image_Merchant", UIImage)
  self._wtImgPrestige = self:Wnd("Image_Prestige", UIImage)
  self._wtTbPrestigeLv = self:Wnd("TextBlock_prestigeLv", UITextBlock)
  self._wtTbCenterType = self:Wnd("TextBlock_CenterType", UITextBlock)
  self._wtJumpBtn = self:Wnd("WBP_CommonButtonV1S1", CommonButton)
  self._wtJumpBtn:BindClickEvent(self._OnJumpToMerchantBtnClicked, self)
  self._curShopItems = {}
  self._curSelectedIndex = -1
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_shopItem", self.OnGetItemCount, self.OnProcessItemWidget)
  self._wtScrollGridBox:Event("OnScrollEnd", self._OnItemScrollEnd, self)
  self._wtSelectedItemView = nil
end

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 24-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:InitByData]
ShopPrestigeUnlockMerchantView.InitByData = function(self, unlockData)
  self.merchantId = unlockData.mid
  self.shopItemList = unlockData.shopItemList
  local merchantStruct = Server.ShopServer:GetMerchantStructById(self.merchantId)
  if merchantStruct and merchantStruct.traderConfig then
    self._wtImgMerchant:AsyncSetImagePath(merchantStruct.traderConfig.TraderIconPath, false)
    self._wtTbCenterType:SetText(merchantStruct.traderConfig.TraderCenterType)
    local prestigeConfig = merchantStruct:GetPrestigeConfig()
    local prestigePath = prestigeConfig.sprite_path
    self._wtImgPrestige:AsyncSetImagePath(prestigePath)
    local prestigeData = merchantStruct:GetPrestigeData()
    local lvStr = StringUtil.SequentialFormat(Module.Shop.Config.Loc.LvStr, prestigeData.level)
    self._wtTbPrestigeLv:SetText(lvStr)
  end
  local mapItemId2Unlock = {}
  self._curShopItems = {}
  for _, shopItem in ipairs(self.shopItemList) do
    local itemId = shopItem.item.id
    if not mapItemId2Unlock[itemId] then
      table.insert(self._curShopItems, shopItem)
      mapItemId2Unlock[itemId] = true
    end
  end
  self._wtScrollGridBox:RefreshAllItems()
end

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:OnGetItemCount]
ShopPrestigeUnlockMerchantView.OnGetItemCount = function(self)
  loginfo("ShopPrestigeUnlockMerchantView:OnGetItemCount")
  local count = #self._curShopItems
  return count
end

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 60-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:_OnItemScrollEnd]
ShopPrestigeUnlockMerchantView.OnItemScrollEnd = function(self)
  self._curSelectedIndex = -1
  if self._wtSelectedItemView then
    self._wtSelectedItemView:SetSelected(false)
    self._wtSelectedItemView = false
  end
end

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 70-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:OnProcessItemWidget]
ShopPrestigeUnlockMerchantView.OnProcessItemWidget = function(self, position, itemWidget)
  loginfo("ShopPrestigeUnlockMerchantView:OnProcessItemWidget", position, itemWidget)
  local shopItem = self._curShopItems[position + 1]
  if shopItem then
    itemWidget:SetInfo(shopItem.item)
    local OnWidgetClickedIns = CreateCallBack(function(self, clickItemView)
      if self._curSelectedIndex ~= position then
        local lastIndex = self._curSelectedIndex
        self._curSelectedIndex = position
        self._wtScrollGridBox:RefreshItem(lastIndex)
        self._wtScrollGridBox:RefreshItem(self._curSelectedIndex)
        Module.ItemDetail:OpenItemDetailPanel(shopItem.item, itemWidget)
      else
        local lastIndex = self._curSelectedIndex
        self._curSelectedIndex = -1
        self._wtScrollGridBox:RefreshItem(lastIndex)
        Module.ItemDetail:CloseItemDetailPanel()
      end
    end, self)
    itemWidget:BindClickCallback(OnWidgetClickedIns)
    local bSelected = self._curSelectedIndex == position
    self:OnShopPostRefreshFunc(itemWidget, shopItem, bSelected)
  else
    logerror("ShopPrestigeUnlockMerchantView:Missing type info for position", position)
  end
end

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 97-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:OnShopPostRefreshFunc]
ShopPrestigeUnlockMerchantView.OnShopPostRefreshFunc = function(self, itemWidget, shopItem, bSelected)
  itemWidget:SetSelected(bSelected)
  if bSelected then
    self._wtSelectedItemView = itemWidget
  end
end

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 104-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:_OnJumpToMerchantBtnClicked]
ShopPrestigeUnlockMerchantView.OnJumpToMerchantBtnClicked = function(self)
  Module.Shop.Config.evtToClosePrestigeReward:Invoke()
  Module.Shop:ShowMainPanel(self.merchantId)
end

-- Original source @ShopPrestigeUnlockMerchantView.lua, lines 112-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Prestige.ShopPrestigeUnlockMerchantView][string:OnClose]
ShopPrestigeUnlockMerchantView.OnClose = function(self)
end

return ShopPrestigeUnlockMerchantView
