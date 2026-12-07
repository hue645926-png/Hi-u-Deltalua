-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL
-- Debug sources: @GunsmithPurchaseProcessor4SOL.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPurchaseProcessor4SOL = {}

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:Ctor]
GunsmithPurchaseProcessor4SOL.Ctor = function(self)
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 19-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:ProcessSinglePartBuy]
GunsmithPurchaseProcessor4SOL.ProcessSinglePartBuy = function(self, itemUIData, socketGUID)
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  local req = self:SingleItemUIData2PBCSCheapBuyRes(itemUIData, weaponGUID, socketGUID)
  if req == nil then
    logwarning("GunsmithPartMainUI:_OnButtonPurchaseAndEquipClicked --- error itemUIData")
    logtable(itemUIData)
    return
  end
  GunsmithPartMainLogic.CSSerialCheapBuyReq(req, false)
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:ProcessPartBuy]
GunsmithPurchaseProcessor4SOL.ProcessPartBuy = function(self, dataList, socketGUIDMap, fCallback)
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  local req = self:FormatItemUIData2PBCSCheapBuyRes(dataList, weaponGUID, socketGUIDMap)
  GunsmithPartMainLogic.CSSerialCheapBuyReq(req, nil, fCallback)
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 40-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:SingleItemUIData2PBCSCheapBuyRes]
GunsmithPurchaseProcessor4SOL.SingleItemUIData2PBCSCheapBuyRes = function(self, itemUIData, weaponGUID, socketGUID)
  local req = pb.CSSerialCheapBuyReq:New()
  req.buy_list = {}
  req.scene = CSCheapBuyScene.CheapBuyScene_Gunsmith
  if itemUIData == nil then
    return
  end
  local bEquip = self:_InternalGetIsEquip(socketGUID)
  local channel = itemUIData:GetBuyChannel()
  if channel == CheapBuyChannel.Channel_Mall then
    local shopItem = itemUIData:GetShopItem()
    self:_FormatBuyInfo4Mall(shopItem, req.buy_list, weaponGUID, socketGUID, 1, bEquip)
  elseif channel == CheapBuyChannel.Channel_Auction then
    self:_FormatBuyInfo4Auction(itemUIData:GetID(), itemUIData:GetPrice(), req.buy_list, weaponGUID, socketGUID, 1, bEquip)
  end
  return req
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 66-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:FormatItemUIData2PBCSCheapBuyRes]
GunsmithPurchaseProcessor4SOL.FormatItemUIData2PBCSCheapBuyRes = function(self, dataList, weaponGUID, socketGUIDMap)
  local req = pb.CSSerialCheapBuyReq:New()
  req.buy_list = {}
  req.scene = CSCheapBuyScene.CheapBuyScene_Gunsmith
  local count = #dataList
  for i = 1, count do
    local data = dataList[i]
    local socketGUID = socketGUIDMap and socketGUIDMap[data:GetID()] or nil
    self:_FormatItemUIData(data, req.buy_list, weaponGUID, socketGUID)
  end
  return req
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 81-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:_FormatItemUIData]
GunsmithPurchaseProcessor4SOL.FormatItemUIData = function(self, itemData, buy_list, weaponGUID)
  local channel = itemData:GetSaleChannelType()
  local count = itemData:GetNum()
  if count <= 0 then
    return
  end
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  if channel == ItemAcquisitionType.Shop then
    local shopItem = self:_GetShopItemFromPlanItems(itemData)
    self:_FormatBuyInfo4Mall(shopItem, buy_list, weaponGUID, socketGUID, count)
  elseif channel == ItemAcquisitionType.Auction then
    self:_FormatBuyInfo4Auction(itemData:GetID(), itemData:GetSinglePrice(), buy_list, weaponGUID, socketGUID, count)
  end
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 102-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:_FormatBuyInfo4Mall]
GunsmithPurchaseProcessor4SOL.FormatBuyInfo4Mall = function(self, shopItem, buy_list, weaponGUID, socketGUID, count, bEquip)
  if shopItem == nil then
    return
  end
  local in_mall_prop = shopItem:GetRawProp()
  if in_mall_prop == nil then
    return
  end
  local channel = setdefault(channel, CheapBuyChannel.Channel_Mall)
  local currencyItemId = setdefault(currencyItemId, ECurrencyItemId.UnBindBankNote)
  local buyinfo = pb.PropBuyInfo:New()
  buyinfo.channel = channel
  table.insert(buy_list, buyinfo)
  local mall_prop = clone(in_mall_prop)
  buyinfo.mall_prop = mall_prop
  mall_prop.prop_info.num = count
  local mall_prices = pb.PropPrice:New()
  buyinfo.mall_prices = {}
  buyinfo.mall_prices[1] = mall_prices
  mall_prices.money_type = currencyItemId
  local price = shopItem:GetShopPropBuyPrice()
  local totalPrice = price * count
  mall_prices.price = totalPrice
  local itemID = mall_prop.prop_info.id
  self:_FormatItemUIData4AssembleInfo(mall_prop, bEquip, socketGUID, itemID, weaponGUID)
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 144-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:_FormatBuyInfo4Auction]
GunsmithPurchaseProcessor4SOL.FormatBuyInfo4Auction = function(self, itemID, unitPrice, buy_list, weaponGUID, socketGUID, count, bEquip)
  local buyinfo = pb.PropBuyInfo:New()
  buyinfo.channel = CheapBuyChannel.Channel_Auction
  table.insert(buy_list, buyinfo)
  local auction_prop = pb.CSAuctionBatchBuyReqInfo:New()
  buyinfo.auction_prop = auction_prop
  local id = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(itemID)
  auction_prop.prop_id = id
  auction_prop.currency = ECurrencyItemId.UnBindBankNote
  auction_prop.price = unitPrice
  auction_prop.total_num = count
  self:_FormatItemUIData4AssembleInfo(auction_prop, bEquip, socketGUID, id, weaponGUID)
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 163-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:_FormatItemUIData4AssembleInfo]
GunsmithPurchaseProcessor4SOL.FormatItemUIData4AssembleInfo = function(self, prop, bEquip, socketGUID, itemID, weaponGUID)
  bEquip = setdefault(bEquip, false)
  if not bEquip then
    return
  end
  local assembleInfo = self:_InternalFormatItemUIData4AssembleInfo(socketGUID, itemID, weaponGUID)
  prop.assemble_info = assembleInfo
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 172-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:_InternalFormatItemUIData4AssembleInfo]
GunsmithPurchaseProcessor4SOL.InternalFormatItemUIData4AssembleInfo = function(self, socketGUID, itemID, targetGUID)
  local info = pb.AssembleInfo:New()
  info.pos_guid = socketGUID
  info.id = itemID
  info.target_gid = targetGUID
  info.num = 1
  return info
end

-- Original source @GunsmithPurchaseProcessor4SOL.lua, lines 181-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Purchase.GunsmithPurchaseProcessor4SOL][string:_InternalGetIsEquip]
GunsmithPurchaseProcessor4SOL.InternalGetIsEquip = function(self, socketGUID)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local serverItemID, serverItemGUID, serverFlag = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription, socketGUID)
  return serverItemID == nil or serverItemID == 0
end

return GunsmithPurchaseProcessor4SOL
