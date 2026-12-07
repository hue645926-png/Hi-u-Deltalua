-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ComparePriceServer
-- Debug sources: @ComparePriceServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ComparePriceServer = {}

-- Original source @ComparePriceServer.lua, lines 124-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:fSplitTable>
ComparePriceServer.DoSOLChallengeCheapBuy = function(t, n)
  local result = {}
  local group = {}
  for i, value in ipairs(t) do
    table.insert(group, value)
    if #group == n or i == #t then
      table.insert(result, group)
      group = {}
    end
  end
  return result
end

-- Original source @ComparePriceServer.lua, lines 137-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:Ctor]
ComparePriceServer.Ctor = function(self)
  self._forceBuyChannel = CheapBuyChannel.Channel_Invalid
end

-- Original source @ComparePriceServer.lua, lines 143-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:UpDateForceBuyChannel]
ComparePriceServer.UpDateForceBuyChannel = function(self, inForceBuyChannel)
  if inForceBuyChannel then
    if self._forceBuyChannel == CheapBuyChannel.Channel_Mall and inForceBuyChannel == CheapBuyChannel.Channel_Invalid then
      Server.AuctionServer:RecoverServerData()
    end
    if self._forceBuyChannel ~= inForceBuyChannel then
      Server.ShopServer:FetchUpdateGoodsVersion()
    end
    self._forceBuyChannel = inForceBuyChannel
  end
end

-- Original source @ComparePriceServer.lua, lines 157-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:GetForceBuyChannel]
ComparePriceServer.GetForceBuyChannel = function(self)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    return CheapBuyChannel.Channel_Mall
  end
  return self._forceBuyChannel
end

-- Original source @ComparePriceServer.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:GetIsInAuctionFailover]
ComparePriceServer.GetIsInAuctionFailover = function(self)
  return self._forceBuyChannel == CheapBuyChannel.Channel_Mall and not Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge)
end

-- Original source @ComparePriceServer.lua, lines 191-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:DoCommonCheapBuy]
ComparePriceServer.DoCommonCheapBuy = function(self, cheapBuyList, scene, fCheapBuyResCallback)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    ComparePriceServer:_DoSOLChallengeCheapBuy(cheapBuyList, scene, fCheapBuyResCallback)
  else
    ComparePriceServer:_DoCommonCheapBuy(cheapBuyList, scene, fCheapBuyResCallback)
  end
end

-- Original source @ComparePriceServer.lua, lines 199-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoCommonCheapBuy].<upvalue:MakeSortProxyForPurchaseData>
ComparePriceServer.DoCommonCheapBuy__L199_211 = function(x)
  local id = x.channel == CheapBuyChannel.Channel_Mall and x.mall_prop.prop_info.id or x.single_auction_prop.prop_id
  local gridSize = ItemConfigTool.GetItemConfigById(id)
  gridSize = gridSize.Length * gridSize.Width
  return {
    id = id,
    need_keep_order = x.need_keep_order,
    sort_priority_by_type = ComparePriceServer.SortType[ItemHelperTool.GetMainTypeById(id)] or math.huge,
    grid_size = gridSize
  }
end

-- Original source @ComparePriceServer.lua, lines 213-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:MakeSortProxyForPurchaseData_Challenge>
ComparePriceServer.DoSOLChallengeCheapBuy__L213_225 = function(x)
  local id = x.props.prop_info.id
  local gridSize = ItemConfigTool.GetItemConfigById(id)
  gridSize = gridSize.Length * gridSize.Width
  return {
    id = id,
    need_keep_order = x.need_keep_order,
    sort_priority_by_type = ComparePriceServer.SortType[ItemHelperTool.GetMainTypeById(id)] or math.huge,
    grid_size = gridSize
  }
end

-- Original source @ComparePriceServer.lua, lines 232-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:PurchaseItemSortProxyCompare>.<upvalue:threeWayComp>.<upvalue:threeWayFuncList>[number:1].<upvalue:lessFunc>.<upvalue:fBool>
ComparePriceServer.DoSOLChallengeCheapBuy__L232_232 = function(proxy)
  return proxy.need_keep_order
end

-- Original source @ComparePriceServer.lua, lines 238-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:MergeServerRespListHelperBatch>.<upvalue:MergeServerRespListHelper>
ComparePriceServer.DoSOLChallengeCheapBuy__L238_246 = function(dst, src, pathTable)
  local dstList = Safe.SafeGetter(dst, pathTable)
  if not dstList then
    return
  end
  local srcList = Safe.SafeGetter(src, pathTable)
  if not srcList then
    return
  end
  table.append(dstList, srcList)
end

-- Original source @ComparePriceServer.lua, lines 248-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy].<upvalue:MergeServerRespListHelperBatch>
ComparePriceServer.DoSOLChallengeCheapBuy__L248_252 = function(dst, src, pathTableList)
  for _, pathTable in ipairs(pathTableList) do
    MergeServerRespListHelper(dst, src, pathTable)
  end
end

-- Original source @ComparePriceServer.lua, lines 257-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoCommonCheapBuy]
ComparePriceServer.DoCommonCheapBuy__L257_336 = function(self, cheapBuyList, scene, fCheapBuyResCallback)
  local finalResult = {
    result = 0,
    is_underbuy = false,
    mall_changes = {
      prop_changes = {}
    },
    auction_changes = {
      prop_changes = {}
    },
    mall_fail_list = {},
    auction_fail_list = {},
    orders = {},
    force_buy_channel = CheapBuyChannel.Channel_Invalid
  }

  local function OnCommonCheapBuyRes(res)
    if res.result ~= 0 then
      finalResult.result = res.result
    end
    if res.is_underbuy then
      finalResult.is_underbuy = res.is_underbuy
    end
    if res.force_buy_channel then
      finalResult.force_buy_channel = res.force_buy_channel
      Server.ComparePriceServer:UpDateForceBuyChannel(res.force_buy_channel)
    end
    MergeServerRespListHelperBatch(finalResult, res, {
      {
        "mall_changes",
        "prop_changes"
      },
      {
        "auction_changes",
        "prop_changes"
      },
      {
        "mall_fail_list"
      },
      {
        "auction_fail_list"
      },
      {"orders"}
    })
  end

  local allBuyList = {}
  for id, purchaseDatas in pairs(cheapBuyList) do
    for _, purchaseData in ipairs(purchaseDatas) do
      local channel = purchaseData.quote.cheapBuyChannel
      if channel == CheapBuyChannel.Channel_Mall then
        self:InsetPurchaseData2BuyList_Mall(purchaseData, allBuyList)
      elseif channel == CheapBuyChannel.Channel_Auction then
        self:BuyProtocolListAddAuctionItem(purchaseData, allBuyList)
      elseif channel == CheapBuyChannel.Channel_Invalid then
        local shopItem = Server.ShopServer:GetPurchaseShopItemById(purchaseData.id)
        if Server.AuctionServer:CheckIsInSaleList(purchaseData.id) or not shopItem then
          self:BuyProtocolListAddAuctionItem(purchaseData, allBuyList)
        else
          self:InsetPurchaseData2BuyList_Mall(purchaseData, allBuyList)
        end
      end
    end
  end
  Sort.SortBy(allBuyList, MakeSortProxyForPurchaseData, table.sort, PurchaseItemSortProxyCompare)
  local promiseList = {}
  local groups = fSplitTable(allBuyList, 20)
  for i, group in ipairs(groups) do
    loginfo("ComparePriceServer:DoCommonCheapBuy Groups ======================================> group:", i)
    table.insert(promiseList, self:PDoCommonCheapBuy(group, scene):Then(function(res)
      loginfo("ComparePriceServer:PDoBatchFetchSaleList 单个回包成功 slice: " .. i .. "  回包结果: " .. res.result)
      OnCommonCheapBuyRes(res)
    end))
  end
  PromiseAll(promiseList):Then(function()
    if fCheapBuyResCallback then
      fCheapBuyResCallback(finalResult)
    end
    loginfo("ComparePriceServer:PDoCommonCheapBuy 全部回包成功")
  end)
end

-- Original source @ComparePriceServer.lua, lines 340-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:PDoCommonCheapBuy]
ComparePriceServer.PDoCommonCheapBuy = function(self, buyList, scene)
  return Promise:NewIns(function(resolve)
    self:DoSerialCheapBuyReq(buyList, scene, function(res)
      resolve(res)
    end)
  end)
end

-- Original source @ComparePriceServer.lua, lines 351-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:DoSerialCheapBuyReq]
ComparePriceServer.DoSerialCheapBuyReq = function(self, buyList, scene, fCallback, bShowTip)
  scene = setdefault(scene, CSCheapBuyScene.CheapBuyScene_None)
  bShowTip = setdefault(bShowTip, true)
  local req = pb.CSSerialCheapBuyReq:New()
  req.buy_list = buyList
  req.scene = scene
  req:Request(fCallback, {bShowErrTip = bShowTip, bEnableHighFrequency = true})
end

-- Original source @ComparePriceServer.lua, lines 364-423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:_DoSOLChallengeCheapBuy]
ComparePriceServer.DoSOLChallengeCheapBuy__L364_423 = function(self, cheapBuyList, scene, fCheapBuyResCallback)
  local finalResult = {
    result = 0,
    is_underbuy = false,
    prop_changes = {
      prop_changes = {}
    },
    auction_changes = {
      prop_changes = {}
    },
    mall_fail_list = {},
    auction_fail_list = {},
    orders = {},
    force_buy_channel = CheapBuyChannel.Channel_Mall
  }

  local function OnSOLChallengeCheapBuyRes(res)
    if res.result ~= 0 then
      finalResult.result = res.result
    end
    if res.version_info then
      Server.ShopServer:SetLimitFreshVersion(res.version_info.load_time)
    end
    MergeServerRespListHelperBatch(finalResult, res, {
      {
        "prop_changes",
        "prop_changes"
      },
      {
        "mall_fail_list"
      }
    })
  end

  local arenaPropInfo = {}
  for id, purchaseDatas in pairs(cheapBuyList) do
    for _, purchaseData in ipairs(purchaseDatas) do
      self:InsertPurchaseData2BuyList_SOLChallengeMall(purchaseData, arenaPropInfo)
    end
  end
  Sort.SortBy(arenaPropInfo, MakeSortProxyForPurchaseData_Challenge, table.sort, PurchaseItemSortProxyCompare)
  local promiseList = {}
  local groups = fSplitTable(arenaPropInfo, 20)
  for i, group in ipairs(groups) do
    loginfo("ComparePriceServer:_DoSOLChallengeCheapBuy Groups ======================================> group:", i)
    table.insert(promiseList, self:PDoSOLChallengeCheapBuy(group, scene):Then(function(res)
      loginfo("ComparePriceServer:PDoSOLChallengeCheapBuy 单个回包成功 slice: " .. i .. "  回包结果: " .. res.result)
      OnSOLChallengeCheapBuyRes(res)
    end))
  end
  PromiseAll(promiseList):Then(function()
    if fCheapBuyResCallback then
      finalResult.mall_changes = finalResult.prop_changes
      finalResult.prop_changes = nil
      fCheapBuyResCallback(finalResult)
    end
    loginfo("ComparePriceServer:PDoSOLChallengeCheapBuy 全部回包成功")
  end)
end

-- Original source @ComparePriceServer.lua, lines 427-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:PDoSOLChallengeCheapBuy]
ComparePriceServer.PDoSOLChallengeCheapBuy = function(self, arenaPropInfo, scene)
  return Promise:NewIns(function(resolve)
    self:DoSOLChallengeCheapBuyReq(arenaPropInfo, scene, function(res)
      resolve(res)
    end)
  end)
end

-- Original source @ComparePriceServer.lua, lines 437-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:DoSOLChallengeCheapBuyReq]
ComparePriceServer.DoSOLChallengeCheapBuyReq = function(self, arenaPropInfo, scene, fCallback, bShowTip)
  scene = setdefault(scene, CSCheapBuyScene.CheapBuyScene_None)
  bShowTip = setdefault(bShowTip, false)
  local req = pb.CSSolChallengeMallBatchBuyReq:New()
  req.sol_challenge_prop_info = arenaPropInfo
  req.scene = scene
  req:Request(fCallback, {bShowErrTip = bShowTip, bEnableHighFrequency = true})
end

-- Original source @ComparePriceServer.lua, lines 450-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:InsertPurchaseData2BuyList_SOLChallengeMall].<upvalue:BuyProtocolListAddShopItem_Challenge>.<upvalue:ApplyBuyDestinationToPropInfo>
ComparePriceServer.InsertPurchaseData2BuyList_SOLChallengeMall = function(propInfo, targetSlotType, buyLocation)
  if buyLocation then
    propInfo.position = buyLocation.location.pos
    propInfo.loc = buyLocation.location
  else
    propInfo.position = targetSlotType
    propInfo.loc.pos = targetSlotType
    propInfo.loc.space_id = 0
  end
end

-- Original source @ComparePriceServer.lua, lines 464-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:InsertPurchaseData2BuyList_SOLChallengeMall].<upvalue:BuyProtocolListAddShopItem_Challenge>.<upvalue:CreatePropPrice>
ComparePriceServer.InsertPurchaseData2BuyList_SOLChallengeMall__L464_469 = function(price, currencyType)
  local propPrice = pb.PropPrice:New()
  propPrice.price = price
  propPrice.money_type = currencyType
  return propPrice
end

-- Original source @ComparePriceServer.lua, lines 471-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:BuyProtocolListAddAuctionItem].<upvalue:GetNeedKeepOrderFlag>
ComparePriceServer.BuyProtocolListAddAuctionItem = function(id)
  local mainTypeById = ItemHelperTool.GetMainTypeById(id)
  local subTypeById = ItemHelperTool.GetSubTypeById(id)
  if ComparePriceServer.NeedKeepOrderTable[mainTypeById] and (table.contains(ComparePriceServer.NeedKeepOrderTable[mainTypeById], subTypeById) or table.isempty(ComparePriceServer.NeedKeepOrderTable[mainTypeById])) then
    return true
  end
  return false
end

-- Original source @ComparePriceServer.lua, lines 483-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:BuyProtocolListAddAuctionItem]
ComparePriceServer.BuyProtocolListAddAuctionItem__L483_501 = function(self, purchaseData, buy_list)
  local id = purchaseData.quote.saleId or purchaseData.id
  local buyinfo = pb.PropBuyInfo:New()
  buyinfo.need_keep_order = GetNeedKeepOrderFlag(id)
  buyinfo.channel = CheapBuyChannel.Channel_Auction
  local single_auction_prop = pb.CSAuctionBuyTReq:New()
  single_auction_prop.prop_id = id
  single_auction_prop.currency = ECurrencyItemId.UnBindBankNote
  single_auction_prop.price = purchaseData.quote.price
  single_auction_prop.buy_num = purchaseData.num
  single_auction_prop.to_pos = purchaseData.targetSlotType
  single_auction_prop.durability_lvl = purchaseData.quote.durability_lvl
  single_auction_prop.locations = purchaseData.buyLocations
  buyinfo.single_auction_prop = single_auction_prop
  table.insert(buy_list, buyinfo)
end

-- Original source @ComparePriceServer.lua, lines 508-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:InsetPurchaseData2BuyList_Mall].<upvalue:BuyProtocolListAddShopItem>
ComparePriceServer.InsetPurchaseData2BuyList_Mall = function(buy_list, in_mall_prop, purchaseData, num, buyLocation)
  local buyItem = pb.PropBuyInfo:New()
  buyItem.channel = CheapBuyChannel.Channel_Mall
  table.insert(buy_list, buyItem)
  local mall_prop = clone(in_mall_prop)
  buyItem.mall_prop = mall_prop
  mall_prop.prop_info.num = num
  ApplyBuyDestinationToPropInfo(mall_prop.prop_info, purchaseData.targetSlotType, buyLocation)
  buyItem.mall_prices = {
    CreatePropPrice(purchaseData.quote.price * num, ECurrencyItemId.UnBindBankNote)
  }
  buyItem.need_keep_order = GetNeedKeepOrderFlag(mall_prop.prop_info.id)
end

-- Original source @ComparePriceServer.lua, lines 527-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:InsertPurchaseData2BuyList_SOLChallengeMall].<upvalue:BuyProtocolListAddShopItem_Challenge>
ComparePriceServer.InsertPurchaseData2BuyList_SOLChallengeMall__L527_541 = function(buy_list, in_mall_prop, purchaseData, num, buyLocation)
  local buyItem = pb.MallBatchSolChallengeBuy:New()
  table.insert(buy_list, buyItem)
  local mall_prop = clone(in_mall_prop)
  buyItem.props = mall_prop
  mall_prop.prop_info.num = num
  ApplyBuyDestinationToPropInfo(mall_prop.prop_info, purchaseData.targetSlotType, buyLocation)
  buyItem.prices_list = {}
  table.insert(buyItem.prices_list, CreatePropPrice(purchaseData.quote.price * num, ECurrencyItemId.SOLChallengeCoin))
  buyItem.need_keep_order = GetNeedKeepOrderFlag(mall_prop.prop_info.id)
end

-- Original source @ComparePriceServer.lua, lines 543-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:InsertPurchaseData2BuyList_SOLChallengeMall].<upvalue:PopulateBuyProtocolList_ShopItems>
ComparePriceServer.InsertPurchaseData2BuyList_SOLChallengeMall__L543_566 = function(purchaseData, buy_list, shopItem, mallProp, fAddPurchaseInfo)
  if not table.isempty(purchaseData.buyLocations) then
    local buyLocationsNum = 0
    table.walk(purchaseData.buyLocations, function(v, k)
      buyLocationsNum = buyLocationsNum + v.num
    end)
    assert(buyLocationsNum == purchaseData.num, string.format("ComparePriceServer:InsertPurchaseData2BuyList_SOLChallengeMall position mismatch, id = %d, needNum = %d, buyLocationsNum = %s", purchaseData.id, purchaseData.num, buyLocationsNum))
    for _, buyLocation in ipairs(purchaseData.buyLocations) do
      fAddPurchaseInfo(buy_list, mallProp, purchaseData, buyLocation.num, buyLocation)
    end
    return
  end
  local purchaseLimit = 0
  if shopItem then
    purchaseLimit = shopItem:GetItemPurchaseLimit()
  end
  if purchaseLimit < purchaseData.num and 0 < purchaseLimit then
    fAddPurchaseInfo(buy_list, mallProp, purchaseData, purchaseLimit)
    fAddPurchaseInfo(buy_list, mallProp, purchaseData, purchaseData.num - purchaseLimit)
  else
    fAddPurchaseInfo(buy_list, mallProp, purchaseData, purchaseData.num)
  end
end

-- Original source @ComparePriceServer.lua, lines 570-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:InsertPurchaseData2BuyList_SOLChallengeMall]
ComparePriceServer.InsertPurchaseData2BuyList_SOLChallengeMall__L570_584 = function(self, purchaseData, buy_list)
  local in_mall_prop
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(purchaseData.id)
  if shopItem then
    in_mall_prop = shopItem:GetRawProp()
  else
    in_mall_prop = pb.MallPropInfo:New()
    in_mall_prop.prop_info = pb.PropInfo:New()
    in_mall_prop.prop_info.id = purchaseData.id
    in_mall_prop.prop_info.loc = pb.PropLocation:New()
  end
  PopulateBuyProtocolList_ShopItems(purchaseData, buy_list, shopItem, in_mall_prop, BuyProtocolListAddShopItem_Challenge)
end

-- Original source @ComparePriceServer.lua, lines 588-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ComparePriceServer][string:InsetPurchaseData2BuyList_Mall]
ComparePriceServer.InsetPurchaseData2BuyList_Mall__L588_596 = function(self, purchaseData, buy_list)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(purchaseData.id)
  if shopItem == nil then
    return
  end
  local in_mall_prop = shopItem:GetRawProp()
  if in_mall_prop == nil then
    return
  end
  PopulateBuyProtocolList_ShopItems(purchaseData, buy_list, shopItem, in_mall_prop, BuyProtocolListAddShopItem)
end

return ComparePriceServer
