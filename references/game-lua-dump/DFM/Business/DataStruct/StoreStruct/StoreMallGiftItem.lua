-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.StoreStruct.StoreMallGiftItem
-- Debug source: @StoreMallGiftItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/StoreStruct/StoreMallGiftItem.lua
-- Native chunk: module_bytecode/000113_StoreMallGiftItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local StoreMallGiftItem = class("StoreMallGiftItem", LuaObject)

function StoreMallGiftItem:Ctor(serverInfo, clientInfo)
  self:RefreshServerInfo(serverInfo)
  self:InitClientInfo(clientInfo)
end

function StoreMallGiftItem:InitClientInfo(clientInfo)
  if clientInfo == nil then
    return
  end
  self.GiftName = clientInfo.GiftName
  self.IamgeSource = clientInfo.IamgeSource
  self.ItemsSortIndex = clientInfo.ItemsSortIndex
  self.BannerName = clientInfo.BannerName
  self.IamgeSourceSmall = clientInfo.IamgeSourceSmall
  self.IamgeSourceBig = clientInfo.IamgeSourceBig
  self.TextROI = clientInfo.TextROI
  self.TextComposition = clientInfo.TextComposition
end

function StoreMallGiftItem:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[StoreMallGiftItem] RefreshServerInfo serverInfo is nil")
    return
  end
  self.IsDisplayCountdown = serverInfo.IsDisplayCountdown
  self.IsDiscountIntensity = serverInfo.IsDiscountIntensity
  self.IsBlocked = serverInfo.is_blocked
  self.SortIndex = serverInfo.Sortindex
  self.GoodsId = serverInfo.goods_id
  self.GoodsType = serverInfo.goods_type
  self.OnlineTime = serverInfo.online_time
  self.OfflineTime = serverInfo.offline_time
  self.IsCash = serverInfo.is_cash
  self.LimitType = serverInfo.limit_type
  self.LimitAmount = serverInfo.limit_amount
  self.midas_product_id = serverInfo.midas_product_id
  self.CurrencyType = serverInfo.currency_type
  self.Price = serverInfo.price
  self.PricePreDis = serverInfo.price_pre_dis
  self.Discount = serverInfo.discount
  if self.Discount == 0 and serverInfo.price_pre_dis ~= 0 then
    self.Discount = (serverInfo.price_pre_dis - serverInfo.price) / serverInfo.price_pre_dis
  end
  self.BundleItems = serverInfo.bundle_item_list
  self.RedDotType = serverInfo.red_dot_type
  self.RedDotKey = serverInfo.red_dot_key
  self.apple_item_id = serverInfo.apple_item_id
  self.google_item_id = serverInfo.google_item_id
  self.pc_item_id = serverInfo.pc_item_id
  self.UpType = serverInfo.up_type
  self.ShowProductID = self.midas_product_id
  if IsBuildRegionGA() then
    if PLATFORM_IOS then
      self.ProductID = self.apple_item_id
    elseif PLATFORM_ANDROID then
      self.ProductID = self.google_item_id
    elseif PLATFORM_OPENHARMONY then
      self.ProductID = self.google_item_id
    else
      self.ProductID = self.pc_item_id
    end
  else
    self.ProductID = self.midas_product_id
  end
  self.IsSeasonSpecial = serverInfo.is_season_special
  if self.IsSeasonSpecial == 1 then
    self.SortIndex = 1
    self.GiftName = self.BannerName
    if self.Price ~= self.PricePreDis then
      self.IsDisplayCountdown = 1
      self.IsDiscountIntensity = 1
    end
  end
  self.TabId = serverInfo.goods_id
end

function StoreMallGiftItem:IsSellOut()
  local record = Server.StoreServer:GetGetMallGiftRecordByGoodsId(self.GoodsId)
  local ret = false
  if self.LimitAmount > 0 and record then
    ret = record.num >= self.LimitAmount
  end
  return ret
end

function StoreMallGiftItem:GetRecord()
  return Server.StoreServer:GetGetMallGiftRecordByGoodsId(self.GoodsId)
end

return StoreMallGiftItem
