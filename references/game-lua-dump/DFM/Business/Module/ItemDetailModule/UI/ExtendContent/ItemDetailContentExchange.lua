-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange
-- Debug sources: @ItemDetailContentExchange.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentExchange = {}

-- Original source @ItemDetailContentExchange.lua, lines 15-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:Ctor]
ItemDetailContentExchange.Ctor = function(self)
  self._wtTitleTxt = self:Wnd("wtDescText", UIWidgetBase)
  self._wtTopLine = self:Wnd("DFImage_388", UIWidgetBase)
  self._wtExtraBtn = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtExtraBtn:Event("OnClicked", self._OnExtraBtnClicked, self)
  self._wtCostScrollGridBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_Exchange", self._OnGetCostListCount, self.OnProcessCostListWidget)
  self._wtWishList = self:Wnd("WBP_ItemDetailContent_WishList", UIWidgetBase)
  self._wtWishBtn = self._wtWishList:Wnd("DFButton_83", UIButton)
  self._wtWishBtn:Event("OnClicked", self._OnWishBtnClicked, self)
  self._wtWishList:Collapsed()
  self._itemIdNumList = {}
  self._detailSource = nil
  self._fWishCallBack = nil
  self._fExtraCallbackIns = nil
end

-- Original source @ItemDetailContentExchange.lua, lines 35-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:Destroy]
ItemDetailContentExchange.Destroy = function(self)
  self._exchangeNum = nil
  self._itemIdNumList = nil
  self._detailSource = nil
  self._costSampleItemList = nil
  self._fWishCallBack = nil
  self._fExtraCallbackIns = nil
end

-- Original source @ItemDetailContentExchange.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:OnClose]
ItemDetailContentExchange.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailContentExchange.lua, lines 61-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:OnInitExtraData]
ItemDetailContentExchange.OnInitExtraData = function(self)
end

-- Original source @ItemDetailContentExchange.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:UpdateCostListByExchangeNum]
ItemDetailContentExchange.UpdateCostListByExchangeNum = function(self, costItemIdNumList, exchangeNum)
  self._exchangeNum = setdefault(exchangeNum, 1)
  self._itemIdNumList = setdefault(costItemIdNumList, {})
  self:OnProcessUIUpdate()
end

-- Original source @ItemDetailContentExchange.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:OnProcessUIUpdate]
ItemDetailContentExchange.OnProcessUIUpdate = function(self)
  self:_InternalSetCostSampleItemList()
  self:_FreshDrawItemShow()
end

-- Original source @ItemDetailContentExchange.lua, lines 79-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:_InternalSetCostSampleItemList]
ItemDetailContentExchange.InternalSetCostSampleItemList = function(self)
  self._costSampleItemList = {}
  local bIsEmpty = table.isempty(self._itemIdNumList)
  if bIsEmpty then
    return
  end
  for _, costItemNumInfo in ipairs(self._itemIdNumList) do
    local costSampleItem = ItemBase:New(costItemNumInfo.itemId, costItemNumInfo.num * self._exchangeNum, 0, false)
    table.insert(self._costSampleItemList, costSampleItem)
  end
end

-- Original source @ItemDetailContentExchange.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:SetItemDetailFromUI]
ItemDetailContentExchange.SetItemDetailFromUI = function(self, detailSource)
  self._detailSource = detailSource
end

-- Original source @ItemDetailContentExchange.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:_FreshDrawItemShow]
ItemDetailContentExchange.FreshDrawItemShow = function(self)
  self._wtCostScrollGridBox:RefreshVisibleItems()
end

-- Original source @ItemDetailContentExchange.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:_OnGetCostListCount]
ItemDetailContentExchange.OnGetCostListCount = function(self)
  return #self._costSampleItemList
end

-- Original source @ItemDetailContentExchange.lua, lines 105-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:OnProcessCostListWidget]
ItemDetailContentExchange.OnProcessCostListWidget = function(self, position, itemWidget)
  loginfo("ItemDetailContentExchange:OnProcessCostListWidget", position, itemWidget)
  local item = self._costSampleItemList[position + 1]
  local bIsValid = isvalid(item)
  if not bIsValid then
    logerror("ItemDetailContentExchange:OnProcessCostListWidget -- ShopMerchantContent:Missing type info for position", position)
    return
  end
  itemWidget:InitItem(item)
  self:OnCostPostRefreshFunc(itemWidget, item)
end

-- Original source @ItemDetailContentExchange.lua, lines 117-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:OnCostPostRefreshFunc]
ItemDetailContentExchange.OnCostPostRefreshFunc = function(self, itemWidget, inItem)
  local ownItemList = Server.InventoryServer:GetItemsById(inItem.id)
  local needNum = inItem.num
  local findTotalNum = 0
  for _, item in pairs(ownItemList) do
    findTotalNum = findTotalNum + item.num
  end
  local iconTextPriceComp = itemWidget:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRightText, EIVCompOrder.Order1)
  iconTextPriceComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Custom)
  local priceTextStr = string.format(Module.ItemDetail.Config.Loc.processText, findTotalNum, needNum)
  iconTextPriceComp:ShowTextOnly(priceTextStr)
  local bEnough = needNum > findTotalNum
  local itemBottomTextColor = bEnough and Facade.ColorManager:GetSlateColor("LightNegative") or Facade.ColorManager:GetSlateColor("Basic_White")
  iconTextPriceComp:SetTextColorAndOpacity(itemBottomTextColor)
  iconTextPriceComp:EnableComponent(true)
  itemWidget:Visible()
end

-- Original source @ItemDetailContentExchange.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:_OnWishBtnClicked]
ItemDetailContentExchange.OnWishBtnClicked = function(self)
  if self._fWishCallBack then
    self._fWishCallBack()
  end
end

-- Original source @ItemDetailContentExchange.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:BindWishClickCallBack]
ItemDetailContentExchange.BindWishClickCallBack = function(self, fCallback, caller, ...)
  self._fWishCallBack = CreateCallBack(fCallback, caller, ...)
end

-- Original source @ItemDetailContentExchange.lua, lines 149-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:RefreshWishBtn]
ItemDetailContentExchange.RefreshWishBtn = function(self, bShowWishBtn, status)
  local bIsValid = not hasdestroy(self._wtWishList) and isvalid(self._wtWishList) and self._wtWishList.Collapsed and self._wtWishList.SetVisibility
  if not bIsValid then
    return
  end
  self._wtWishList:Collapsed()
end

-- Original source @ItemDetailContentExchange.lua, lines 161-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:_OnExtraBtnClicked]
ItemDetailContentExchange.OnExtraBtnClicked = function(self)
  if self._fExtraCallbackIns then
    self._fExtraCallbackIns()
  end
end

-- Original source @ItemDetailContentExchange.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:BindExtraBtnCallback]
ItemDetailContentExchange.BindExtraBtnCallback = function(self, fOnExtraBtnClicked, caller)
  self._fExtraCallbackIns = CreateCallBack(fOnExtraBtnClicked, caller)
end

-- Original source @ItemDetailContentExchange.lua, lines 172-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ExtendContent.ItemDetailContentExchange][string:HideTop]
ItemDetailContentExchange.HideTop = function(self)
  local function fSetCollapsed(widget)
    local bIsValid = isvalid(widget) and widget.Collapsed
    
    if not bIsValid then
      return
    end
    widget:Collapsed()
  end

  fSetCollapsed(self._wtTitleTxt)
  fSetCollapsed(self._wtExtraBtn)
  fSetCollapsed(self._wtTopLine)
end

return ItemDetailContentExchange
