-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.StoreStruct.StoreBHDBundleStruct
-- Debug source: @StoreBHDBundleStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/StoreStruct/StoreBHDBundleStruct.lua
-- Native chunk: module_bytecode/000109_StoreBHDBundleStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local StoreBHDBundleStruct = class("StoreBHDBundleStruct", LuaObject)

function StoreBHDBundleStruct:Ctor(serverInfo, clientInfo)
  self.CostNum = 0
  self:RefreshServerInfo(serverInfo)
  self:InitClientInfo(clientInfo)
end

function StoreBHDBundleStruct:InitClientInfo(clientInfo)
  self.GiftName = clientInfo.GiftName
  self.IsDiscountIntensity = clientInfo.IsDiscountIntensity
  self.ItemsSortIndex = clientInfo.ItemsSortIndex
end

function StoreBHDBundleStruct:RefreshServerInfo(serverInfo)
  if serverInfo == nil then
    logerror("[StoreLotteryItem] RefreshServerInfo serverInfo is nil")
    return
  end
  self.GoodsId = serverInfo.goods_id
  self.IsBHD = serverInfo.is_bhd
  self.OnlineTime = serverInfo.online_time
  self.OfflineTime = serverInfo.offline_time
  self.BundleItems = serverInfo.bundle_item_list
  self.CurrencyType = serverInfo.currency_type
  self.Price = serverInfo.price
  self.PricePreDis = serverInfo.price_pre_dis
  self.RedDotType = serverInfo.red_dot_type
  self.RedDotKey = serverInfo.red_dot_key
end

return StoreBHDBundleStruct
