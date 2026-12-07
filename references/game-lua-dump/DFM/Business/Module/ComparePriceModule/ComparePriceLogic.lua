-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ComparePriceModule.ComparePriceLogic
-- Debug sources: @ComparePriceLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ComparePriceLogic = {}

-- Original source @ComparePriceLogic.lua, lines 127-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:OrganizeLocationsByNum]
ComparePriceLogic.OrganizeLocationsByNum = function(locations, operateNum)
  local newBuyLocations = {}
  if not locations or #locations == 0 then
    return newBuyLocations
  end
  local totalNum = 0
  table.walk(locations, function(v)
    totalNum = totalNum + v.num
  end)
  assert(operateNum <= totalNum, "数量不对，添加不了购买的位置信息")
  local remaining = operateNum
  while 0 < remaining do
    local loc = table.remove(locations)
    assert(loc, "数量不对，添加不了购买的位置信息")
    local take = math.min(loc.num, remaining)
    table.insert(newBuyLocations, {
      num = take,
      location = loc.location
    })
    if take < loc.num then
      local remainLocation = {}
      deepcopy(remainLocation, loc.location)
      table.insert(locations, {
        num = loc.num - take,
        location = remainLocation
      })
    end
    remaining = remaining - take
  end
  return newBuyLocations
end

-- Original source @ComparePriceLogic.lua, lines 157-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GetSaleInfo]
ComparePriceLogic.GetSaleInfo = function(id, durabilitylvl, saleInfos)
  local queryId = id
  local queryDurability
  if ItemHelperTool.GetMainTypeById(id) == EItemType.Receiver then
    queryId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(id)
  elseif durabilitylvl and (ItemHelperTool.GetSubTypeById(id) == EEquipmentType.Helmet or ItemHelperTool.GetSubTypeById(id) == EEquipmentType.BreastPlate) then
    queryDurability = durabilitylvl
  end
  if not queryId then
    return
  end
  return Server.AuctionServer:GetPropSaleInfo(queryId, queryDurability, saleInfos)
end

-- Original source @ComparePriceLogic.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:DefaultCurrencyType]
ComparePriceLogic.DefaultCurrencyType = function()
  return Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ECurrencyClientType.SOLChallengeCoin or ECurrencyClientType.OnlyUnBind
end

-- Original source @ComparePriceLogic.lua, lines 185-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:SimpleComparePrice]
ComparePriceLogic.SimpleComparePrice = function(id, durabilitylvl)
  loginfo("ComparePriceLogic.SimpleComparePrice [BEGIN] id=", id, " durabilitylvl=", durabilitylvl)
  local forceBuyChannel = Server.ComparePriceServer:GetForceBuyChannel()
  loginfo("ComparePriceLogic.SimpleComparePrice forceBuyChannel=", forceBuyChannel)
  if forceBuyChannel == CheapBuyChannel.Channel_Invalid then
    local channel, price, currency = ComparePriceLogic.SimpleComparePrice_All(id, durabilitylvl)
    loginfo("ComparePriceLogic.SimpleComparePrice [END] via All: channel=", channel, " price=", price, " currency=", currency)
    return channel, price, currency
  elseif forceBuyChannel == CheapBuyChannel.Channel_Mall then
    local minPrice, currencyClientType = ComparePriceLogic.SimpleComparePrice_Mall(id, durabilitylvl)
    if minPrice then
      loginfo("ComparePriceLogic.SimpleComparePrice [END] forced Mall: price=", minPrice, " currency=", currencyClientType)
      return CheapBuyChannel.Channel_Mall, minPrice, currencyClientType
    end
    loginfo("ComparePriceLogic.SimpleComparePrice [END] forced Mall: no price available")
  elseif forceBuyChannel == CheapBuyChannel.Channel_Auction then
    local minPrice, currencyClientType = ComparePriceLogic.SimpleComparePrice_Auction(id, durabilitylvl)
    if minPrice then
      loginfo("ComparePriceLogic.SimpleComparePrice [END] forced Auction: price=", minPrice, " currency=", currencyClientType)
      return CheapBuyChannel.Channel_Auction, minPrice, currencyClientType
    end
    loginfo("ComparePriceLogic.SimpleComparePrice [END] forced Auction: no price available")
  end
end

-- Original source @ComparePriceLogic.lua, lines 214-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:SimpleComparePrice_All]
ComparePriceLogic.SimpleComparePrice_All = function(id, durabilitylvl)
  loginfo("ComparePriceLogic.SimpleComparePrice_All [BEGIN] id=", id, " durabilitylvl=", durabilitylvl)
  local shopMinPrice, shopCurrencyClientType = ComparePriceLogic.SimpleComparePrice_Mall(id, durabilitylvl)
  local auctionMinPrice, auctionCurrencyClientType = ComparePriceLogic.SimpleComparePrice_Auction(id, durabilitylvl)
  loginfo("ComparePriceLogic.SimpleComparePrice_All shopMinPrice=", shopMinPrice, " auctionMinPrice=", auctionMinPrice)
  if not shopMinPrice and not auctionMinPrice then
    loginfo("ComparePriceLogic.SimpleComparePrice_All [END] no price available")
    return
  end
  local bUseAuction = not shopMinPrice or auctionMinPrice and shopMinPrice >= auctionMinPrice
  loginfo("ComparePriceLogic.SimpleComparePrice_All bUseAuction=", bUseAuction)
  if bUseAuction then
    loginfo("ComparePriceLogic.SimpleComparePrice_All [END] Auction wins: price=", auctionMinPrice, " currency=", auctionCurrencyClientType)
    return CheapBuyChannel.Channel_Auction, auctionMinPrice, auctionCurrencyClientType
  else
    loginfo("ComparePriceLogic.SimpleComparePrice_All [END] Mall wins: price=", shopMinPrice, " currency=", shopCurrencyClientType)
    return CheapBuyChannel.Channel_Mall, shopMinPrice, shopCurrencyClientType
  end
end

-- Original source @ComparePriceLogic.lua, lines 241-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:SimpleComparePrice_Mall]
ComparePriceLogic.SimpleComparePrice_Mall = function(id, durabilitylvl)
  loginfo("ComparePriceLogic.SimpleComparePrice_Mall [BEGIN] id=", id, " durabilitylvl=", durabilitylvl)
  local shopProvider = SourcingShopProvider:New()
  local providers = {shopProvider}
  local allQuotes = SourcingPolicyUtil.CollectQuotes(id, providers, durabilitylvl)
  loginfo("ComparePriceLogic.SimpleComparePrice_Mall CollectQuotes count=", allQuotes and #allQuotes or 0)
  allQuotes = SourcingPolicyUtil.FilterQuotes(allQuotes, SourcingPolicyUtil.DefaultShopQuoteFilter)
  allQuotes = SourcingPolicyUtil.FilterQuotes(allQuotes, function(q)
    return q.availableCount > 0 and q.isUnlocked
  end)
  loginfo("ComparePriceLogic.SimpleComparePrice_Mall after filter count=", allQuotes and #allQuotes or 0)
  SourcingPolicyUtil.SortQuotes(allQuotes)
  local bestQuote = allQuotes[1]
  if not (bestQuote and bestQuote.isUnlocked) or 0 >= bestQuote.availableCount then
    loginfo("ComparePriceLogic.SimpleComparePrice_Mall [END] no valid quote")
    return
  end
  loginfo("ComparePriceLogic.SimpleComparePrice_Mall [END] bestQuote unitPrice=", bestQuote.unitPrice, " currencyType=", bestQuote.currencyType, " availableCount=", bestQuote.availableCount)
  return bestQuote.unitPrice, bestQuote.currencyType
end

-- Original source @ComparePriceLogic.lua, lines 269-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:SimpleComparePrice_Auction]
ComparePriceLogic.SimpleComparePrice_Auction = function(id, durabilitylvl)
  loginfo("ComparePriceLogic.SimpleComparePrice_Auction [BEGIN] id=", id, " durabilitylvl=", durabilitylvl)
  local saleInfo = ComparePriceLogic.GetSaleInfo(id, durabilitylvl)
  local bAuctionUnlocked = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)
  loginfo("ComparePriceLogic.SimpleComparePrice_Auction bAuctionUnlocked=", bAuctionUnlocked, " saleInfo=", saleInfo and "valid" or "nil", " min_price=", saleInfo and saleInfo.min_price or "N/A")
  if not (bAuctionUnlocked and saleInfo) or saleInfo.min_price == 0 then
    loginfo("ComparePriceLogic.SimpleComparePrice_Auction [END] no valid auction price")
    return
  end
  loginfo("ComparePriceLogic.SimpleComparePrice_Auction [END] min_price=", saleInfo.min_price, " cur_num=", saleInfo.cur_num)
  return saleInfo.min_price, ECurrencyClientType.OnlyUnBind
end

-- Original source @ComparePriceLogic.lua, lines 297-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GetCheapBuyItemsCost]
ComparePriceLogic.GetCheapBuyItemsCost = function(cheapBuyItems)
  local totalPrice = 0
  if cheapBuyItems and next(cheapBuyItems) then
    for _, cheapBuyItem in ipairs(cheapBuyItems) do
      local id = cheapBuyItem.id
      local num = cheapBuyItem.num
      local durability_lvl = cheapBuyItem.durabilitylvl
      local cheapBuyChannel, minPrice, currencyClientType = ComparePriceLogic.SimpleComparePrice(id, durability_lvl)
      local curPrice = (minPrice or 0) * num
      totalPrice = totalPrice + curPrice
    end
  end
  return totalPrice
end

-- Original source @ComparePriceLogic.lua, lines 315-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:DebugCheapPriceData]
ComparePriceLogic.DebugCheapPriceData = function(tips, purchaseEntry)
  if purchaseEntry then
    local q = purchaseEntry.quote
    if q.cheapBuyChannel == CheapBuyChannel.Channel_Mall then
      loginfo(string.format("ComparePriceLogic [PurchasePlanEntry] [%s], id = %s, price = %s, num = %s, channel = %s, currency = %s, slot = %s", tips, purchaseEntry.id, q.price, purchaseEntry.num, q.cheapBuyChannel, q.currencyClientType, purchaseEntry.targetSlotType))
    elseif q.cheapBuyChannel == CheapBuyChannel.Channel_Auction then
      loginfo(string.format("ComparePriceLogic [PurchasePlanEntry] [%s], id = %s, price = %s, num = %s, channel = %s, currency = %s, slot = %s, durability_lvl = %s", tips, purchaseEntry.id, q.price, purchaseEntry.num, q.cheapBuyChannel, q.currencyClientType, purchaseEntry.targetSlotType, q.durability_lvl))
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 333-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GetOriginalCheapDataList]
ComparePriceLogic.GetOriginalCheapDataList = function(cheapBuyItems)
  loginfo("ComparePriceLogic.GetOriginalCheapDataList [BEGIN] cheapBuyItems count=", cheapBuyItems and #cheapBuyItems or 0)
  local bCanBuy = true
  local originalCheapDataList = {}

  local function fComparePriceWithNum(cheapBuyItem)
    local id = cheapBuyItem.id
    local num = cheapBuyItem.num
    local targetSlotType = cheapBuyItem.targetSlotType or ESlotType.None
    local durability_lvl = cheapBuyItem.durabilitylvl
    local itemMainType = ItemHelperTool.GetMainTypeById(id)
    local itemSubType = ItemHelperTool.GetSubTypeById(id)
    loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum id=", id, " num=", num, " targetSlotType=", targetSlotType, " durability_lvl(input)=", durability_lvl)
    if not durability_lvl then
      if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) then
        durability_lvl = 1
      else
        durability_lvl = 0
      end
      loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum durability_lvl auto-detected=", durability_lvl, " mainType=", itemMainType, " subType=", itemSubType)
    end
    local needNum = num
    local buyLocations = {}
    if cheapBuyItem.buyLocations and not table.isempty(cheapBuyItem.buyLocations) then
      deepcopy(buyLocations, cheapBuyItem.buyLocations)
    end
    loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum buyLocations count=", #buyLocations)
    if not table.isempty(buyLocations) then
      local buyLocationsNum = 0
      table.walk(buyLocations, function(v, k)
        buyLocationsNum = buyLocationsNum + v.num
      end)
      assert(buyLocationsNum == needNum, string.format("original1位置信息和数量不匹配, id = %d, needNum = %d, buyLocationsNum = %s", id, needNum, buyLocationsNum))
      loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum buyLocations total num=", buyLocationsNum)
    end
    local cheapBuyChannel, minPrice, currencyClientType = ComparePriceLogic.SimpleComparePrice(id, durability_lvl)
    loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum SimpleComparePrice result: channel=", cheapBuyChannel, " price=", minPrice, " currency=", currencyClientType)
    if cheapBuyChannel == CheapBuyChannel.Channel_Mall then
      local entry = {
        id = id,
        num = needNum,
        quote = {
          price = minPrice,
          cheapBuyChannel = CheapBuyChannel.Channel_Mall,
          currencyClientType = currencyClientType,
          durability_lvl = durability_lvl
        },
        targetSlotType = targetSlotType,
        buyLocations = buyLocations
      }
      table.insert(originalCheapDataList[id], entry)
      loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum [Mall] entry added id=", id, " price=", minPrice, " num=", needNum)
    elseif cheapBuyChannel == CheapBuyChannel.Channel_Auction then
      local saleInfo = ComparePriceLogic.GetSaleInfo(id, durability_lvl)
      loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum [Auction] saleInfo=", saleInfo and "valid" or "nil", " cur_num=", saleInfo and saleInfo.cur_num or "N/A")
      if saleInfo and 0 < saleInfo.cur_num then
        local entry = {
          id = id,
          num = needNum,
          quote = {
            price = minPrice,
            cheapBuyChannel = CheapBuyChannel.Channel_Auction,
            currencyClientType = currencyClientType,
            saleId = saleInfo.prop_id,
            durability_lvl = durability_lvl
          },
          targetSlotType = targetSlotType,
          buyLocations = buyLocations
        }
        table.insert(originalCheapDataList[id], entry)
        loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum [Auction] entry added id=", id, " price=", minPrice, " num=", needNum, " saleId=", saleInfo.prop_id)
      else
        logwarning("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum [Auction] skipped: saleInfo invalid or cur_num=0 id=", id)
      end
    else
      local entry = {
        id = id,
        num = needNum,
        quote = {
          price = 0,
          cheapBuyChannel = CheapBuyChannel.Channel_Invalid,
          currencyClientType = ECurrencyClientType.OnlyUnBind,
          durability_lvl = durability_lvl
        },
        targetSlotType = targetSlotType,
        buyLocations = buyLocations
      }
      table.insert(originalCheapDataList[id], entry)
      logwarning("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum [Invalid] no channel available id=", id, " num=", needNum)
    end
    loginfo("ComparePriceLogic.GetOriginalCheapDataList.fComparePriceWithNum done id=", id, " num=", num, " targetSlotType=", targetSlotType)
  end

  for index, cheapBuyItem in ipairs(cheapBuyItems) do
    declare_if_nil(originalCheapDataList, cheapBuyItem.id, {})
    fComparePriceWithNum(cheapBuyItem)
  end
  loginfo("ComparePriceLogic.GetOriginalCheapDataList all items processed, checking affordability")
  local curPriceValues = {}
  for id, entryList in pairs(originalCheapDataList) do
    for _, entry in ipairs(entryList) do
      local currencyClientType = entry.quote.currencyClientType
      local totalPrice = entry.quote.price * entry.num
      if not curPriceValues[currencyClientType] then
        curPriceValues[currencyClientType] = totalPrice
      else
        curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
      end
    end
  end
  for currencyClientType, value in pairs(curPriceValues) do
    local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
    loginfo("ComparePriceLogic.GetOriginalCheapDataList affordability check: currencyType=", currencyClientType, " required=", value, " owned=", currencyNum)
    if value > currencyNum then
      bCanBuy = false
      logwarning("ComparePriceLogic.GetOriginalCheapDataList insufficient currency: type=", currencyClientType, " required=", value, " owned=", currencyNum)
      break
    end
  end
  loginfo("ComparePriceLogic.GetOriginalCheapDataList [END] bCanBuy=", bCanBuy)
  return bCanBuy, originalCheapDataList
end

-- Original source @ComparePriceLogic.lua, lines 463-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GetConfirmFluctuationCheapDataList]
ComparePriceLogic.GetConfirmFluctuationCheapDataList = function(confirmFluctuationList)
  local bCanBuy = true
  local confirmFluctuationCheapDataList = {}
  for id, fluctuationList in pairs(confirmFluctuationList) do
    declare_if_nil(confirmFluctuationCheapDataList, id, {})
    for _, fluctuationData in ipairs(fluctuationList) do
      table.insert(confirmFluctuationCheapDataList[id], {
        id = fluctuationData.id,
        num = fluctuationData.num,
        quote = {
          price = fluctuationData.singlePrice,
          cheapBuyChannel = fluctuationData.cheapBuyChannel,
          currencyClientType = fluctuationData.currencyClientType,
          saleId = fluctuationData.saleId,
          durability_lvl = fluctuationData.durability_lvl
        },
        targetSlotType = fluctuationData.targetSlotType,
        buyLocations = fluctuationData.buyLocations
      })
    end
    for slotType, value in pairs(confirmFluctuationCheapDataList[id]) do
      table.sort(value, function(a, b)
        return a.quote.price < b.quote.price
      end)
    end
  end
  local curPriceValues = {}
  for id, entryList in pairs(confirmFluctuationCheapDataList) do
    for _, entry in ipairs(entryList) do
      local currencyClientType = entry.quote.currencyClientType
      local totalPrice = entry.quote.price * entry.num
      if not curPriceValues[currencyClientType] then
        curPriceValues[currencyClientType] = totalPrice
      else
        curPriceValues[currencyClientType] = totalPrice + curPriceValues[currencyClientType]
      end
    end
  end
  for currencyClientType, value in pairs(curPriceValues) do
    local currencyNum = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
    if value > currencyNum then
      bCanBuy = false
      break
    end
  end
  return bCanBuy, confirmFluctuationCheapDataList
end

-- Original source @ComparePriceLogic.lua, lines 518-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:DoCheapBuyBatch]
ComparePriceLogic.DoCheapBuyBatch = function(cheapBuyItems, scene, fCheapBuyBatchCallBack)
  scene = setdefault(scene, CSCheapBuyScene.CheapBuyScene_None)
  table.sort(cheapBuyItems, function(a, b)
    local aMainType = ItemHelperTool.GetMainTypeById(a.id)
    local bMainType = ItemHelperTool.GetMainTypeById(b.id)
    local aSortType = ComparePriceLogic.SortType[aMainType] or math.huge
    local bSortType = ComparePriceLogic.SortType[bMainType] or math.huge
    if aSortType ~= bSortType then
      return aSortType < bSortType
    else
      return a.id < b.id
    end
  end)
  ComparePriceLogic.DoCommonCheapBuyBatch(cheapBuyItems, scene, fCheapBuyBatchCallBack)
end

-- Original source @ComparePriceLogic.lua, lines 543-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:DoCommonCheapBuyBatch]
ComparePriceLogic.DoCommonCheapBuyBatch = function(cheapBuyItems, scene, fCheapBuyBatchCallBack)
  local auctionIds = ComparePriceLogic.BuildAuctionRelatedIds(cheapBuyItems)
  local bOriginalCanBuy, originalCheapDataList = ComparePriceLogic.GetOriginalCheapDataList(cheapBuyItems)
  if not bOriginalCanBuy then
    Module.CommonTips:ShowSimpleTip(ServerTipCode.MaintainanceFail)
    if fCheapBuyBatchCallBack then
      fCheapBuyBatchCallBack(false)
    end
    return
  end
  local affectedIDs = {}
  for _, cheapBuyItem in ipairs(cheapBuyItems) do
    table.insert(affectedIDs, cheapBuyItem.id)
  end
  if originalCheapDataList then
    local function fDoCheapBuyRes(res)
      ComparePriceLogic.ConditionalRefreshShopLimit(affectedIDs, function()
        Server.AuctionServer:addBougthRecordExternal(res.orders)
        
        ComparePriceLogic.ProcessBuyResultTips(res)
        if not table.isempty(auctionIds) then
          Server.AuctionServer:DoBatchFetchSaleList(auctionIds, function(saleInfos)
            ComparePriceLogic.ProcessBuyFailProcess(res, scene, saleInfos, originalCheapDataList, fCheapBuyBatchCallBack)
          end)
        else
          ComparePriceLogic.ProcessBuyFailProcess(res, scene, nil, originalCheapDataList, fCheapBuyBatchCallBack)
        end
      end)
    end
    
    if not table.isempty(originalCheapDataList) then
      ComparePriceLogic.DoCommonCheapBuy(originalCheapDataList, scene, fDoCheapBuyRes)
    elseif fCheapBuyBatchCallBack then
      fCheapBuyBatchCallBack(false)
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 602-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:DoFluctuationCheapBuyBatch]
ComparePriceLogic.DoFluctuationCheapBuyBatch = function(confirmFluctuationList, scene, fCheapBuyBatchCallBack)
  scene = setdefault(scene, CSCheapBuyScene.CheapBuyScene_None)
  local auctionIds = ComparePriceLogic.BuildAuctionRelatedIdsFromMap(confirmFluctuationList)
  local bConfirmFluctuationCanBuy, confirmFluctuationCheapDataList = ComparePriceLogic.GetConfirmFluctuationCheapDataList(confirmFluctuationList)
  if not bConfirmFluctuationCanBuy then
    Module.CommonTips:ShowSimpleTip(ServerTipCode.MaintainanceFail)
    return
  end
  local affectedIDs = table.keys(confirmFluctuationCheapDataList)
  if confirmFluctuationCheapDataList then
    local function fDoCheapBuyRes(res)
      ComparePriceLogic.ConditionalRefreshShopLimit(affectedIDs, function()
        Server.AuctionServer:addBougthRecordExternal(res.orders)
        
        ComparePriceLogic.ProcessBuyResultTips(res)
        if not table.isempty(auctionIds) then
          Server.AuctionServer:DoBatchFetchSaleList(auctionIds, function(saleInfos)
            ComparePriceLogic.ProcessBuyFailProcess(res, scene, saleInfos, confirmFluctuationCheapDataList, fCheapBuyBatchCallBack)
          end)
        else
          ComparePriceLogic.ProcessBuyFailProcess(res, scene, nil, confirmFluctuationCheapDataList, fCheapBuyBatchCallBack)
        end
      end)
    end
    
    if not table.isempty(confirmFluctuationCheapDataList) then
      ComparePriceLogic.DoCommonCheapBuy(confirmFluctuationCheapDataList, scene, fDoCheapBuyRes)
    elseif fCheapBuyBatchCallBack then
      fCheapBuyBatchCallBack(false)
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 659-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:ProcessBuyFailProcess]
ComparePriceLogic.ProcessBuyFailProcess = function(res, scene, saleInfos, originalCheapDataList, fCheapBuyBatchCallBack)
  local bIsSOLChallenge = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local fluctuationList, successList = ComparePriceLogic.GenFluctuationList(res, saleInfos, bIsSOLChallenge, originalCheapDataList)
  if not table.isempty(fluctuationList) then
    ComparePriceLogic.PopFluctuationView(fluctuationList, successList, scene, fCheapBuyBatchCallBack)
  elseif fCheapBuyBatchCallBack then
    fCheapBuyBatchCallBack(res.result == 0)
  end
end

-- Original source @ComparePriceLogic.lua, lines 678-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:PopFluctuationView]
ComparePriceLogic.PopFluctuationView = function(fluctuationList, successList, scene, fCheapBuyBatchCallBack)
  local function fOnConfirmBtnClick(confirmFluctuationList)
    ComparePriceLogic.DoFluctuationCheapBuyBatch(confirmFluctuationList, scene, fCheapBuyBatchCallBack)
  end

  if table.nums(fluctuationList) > 0 then
    Facade.UIManager:AsyncShowUI(UIName2ID.CommonFluctuationPopWindow, nil, nil, fluctuationList, successList, fOnConfirmBtnClick)
  end
end

-- Original source @ComparePriceLogic.lua, lines 696-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:BuildFailedSchemeMap]
ComparePriceLogic.BuildFailedSchemeMap = function(res, bIsSOLChallenge, originalCheapDataList)
  local failedSchemeMap = {}
  if res.result == 0 then
    return failedSchemeMap
  end
  if not bIsSOLChallenge and not ComparePriceLogic.AllowFluctuationErrorCodeType[res.result] then
    logerror("ComparePriceLogic.BuildFailedSchemeMap non-retryable error code", res.result)
    return failedSchemeMap
  end
  local originalSchemePool = {}

  local function CloneBuyLocations(sourceBuyLocations)
    if table.isempty(sourceBuyLocations) then
      return nil
    end
    local clonedBuyLocations = {}
    deepcopy(clonedBuyLocations, sourceBuyLocations)
    return clonedBuyLocations
  end

  local function NormalizeFailedId(id)
    if ItemHelperTool.GetMainTypeById(id) == EItemType.Weapon then
      return UGunPresetTableManager.Get():GetGunByItemId(id).RecId
    end
    return id
  end

  local function NormalizeFailedCount(num, buyLocations, logTag)
    local normalizedBuyLocations = CloneBuyLocations(buyLocations)
    local failLocationsNum = 0
    if not table.isempty(normalizedBuyLocations) then
      table.walk(normalizedBuyLocations, function(v)
        failLocationsNum = failLocationsNum + v.num
      end)
      if failLocationsNum ~= num then
        logwarning(string.format("ComparePriceLogic.BuildFailedSchemeMap %s fail num changed!!!  %s -> %s", logTag, num, failLocationsNum))
        num = failLocationsNum
      end
    else
      normalizedBuyLocations = nil
    end
    return num, normalizedBuyLocations
  end

  for id, entryList in pairs(originalCheapDataList) do
    originalSchemePool[id] = {}
    for _, data in ipairs(entryList) do
      table.insert(originalSchemePool[id], {
        id = data.id,
        num = data.num,
        quote = data.quote,
        targetSlotType = data.targetSlotType or ESlotType.None,
        buyLocations = CloneBuyLocations(data.buyLocations)
      })
    end
  end

  local function MatchOriginalEntry(data, matchContext, bStrictLocationMatch)
    if matchContext.cheapBuyChannel ~= nil and data.quote.cheapBuyChannel ~= matchContext.cheapBuyChannel then
      return false
    end
    if matchContext.targetSlotType ~= nil and (data.targetSlotType or ESlotType.None) ~= matchContext.targetSlotType then
      return false
    end
    if matchContext.price ~= nil and data.quote.price ~= matchContext.price then
      return false
    end
    if matchContext.durability_lvl ~= nil and data.quote.durability_lvl ~= matchContext.durability_lvl then
      return false
    end
    if bStrictLocationMatch and matchContext.requestHasPreciseLocations ~= nil then
      local hasPreciseLocations = data.buyLocations and not table.isempty(data.buyLocations)
      if hasPreciseLocations ~= matchContext.requestHasPreciseLocations then
        return false
      end
    end
    return true
  end

  local function ConsumeFailedRequest(id, num, failedLocations, matchContext, logTag)
    if num <= 0 then
      return
    end
    local entryList = originalSchemePool[id]
    if table.isempty(entryList) then
      logerror(string.format("ComparePriceLogic.BuildFailedSchemeMap no original entry to consume, tag=%s, id=%s, num=%s", logTag, id, num))
      return
    end
    local remainingNum = num
    local remainingFailedLocations = CloneBuyLocations(failedLocations)
    
    local function AppendFailedEntry(data, takeNum)
      declare_if_nil(failedSchemeMap, id, {})
      local buyLocations
      if remainingFailedLocations and not table.isempty(remainingFailedLocations) then
        buyLocations = ComparePriceLogic.OrganizeLocationsByNum(remainingFailedLocations, takeNum)
      end
      table.insert(failedSchemeMap[id], {
        id = id,
        num = takeNum,
        price = data.quote.price,
        targetSlotType = data.targetSlotType or ESlotType.None,
        durability_lvl = data.quote.durability_lvl,
        buyLocations = buyLocations
      })
      data.num = data.num - takeNum
    end
    
    local function ConsumePass(bStrictLocationMatch)
      for _, data in ipairs(entryList) do
        if remainingNum <= 0 then
          break
        end
        if 0 < data.num and MatchOriginalEntry(data, matchContext, bStrictLocationMatch) then
          local takeNum = math.min(data.num, remainingNum)
          AppendFailedEntry(data, takeNum)
          remainingNum = remainingNum - takeNum
        end
      end
    end
    
    ConsumePass(true)
    if 0 < remainingNum then
      ConsumePass(false)
    end
    if 0 < remainingNum then
      logerror(string.format("ComparePriceLogic.BuildFailedSchemeMap consume failed request incomplete, tag=%s, id=%s, remainingNum=%s", logTag, id, remainingNum))
    end
  end

  if not bIsSOLChallenge then
    for _, value in ipairs(res.auction_fail_list) do
      local requestData = value.single_auction_prop
      local id = NormalizeFailedId(requestData.prop_id)
      local failedNum, failedLocations = NormalizeFailedCount(value.failed_num or 0, value.failed_locations, "auction")
      local requestBuyLocations = CloneBuyLocations(requestData.locations)
      ConsumeFailedRequest(id, failedNum, failedLocations, {
        cheapBuyChannel = CheapBuyChannel.Channel_Auction,
        targetSlotType = requestData.to_pos or ESlotType.None,
        price = requestData.price,
        durability_lvl = requestData.durability_lvl,
        requestHasPreciseLocations = requestBuyLocations and not table.isempty(requestBuyLocations) or false
      }, "auction")
    end
  end
  for _, value in ipairs(res.mall_fail_list) do
    local id, failedNum, failedLocations, targetSlotType, requestHasPreciseLocations
    if bIsSOLChallenge then
      local propInfo = value.props.prop_info
      targetSlotType = propInfo.position or ESlotType.None
      id = NormalizeFailedId(propInfo.id)
      failedNum, failedLocations = NormalizeFailedCount(propInfo.num, ItemHelperTool.IsContainerSlotType(targetSlotType) and {
        {
          num = propInfo.num,
          location = propInfo.loc
        }
      } or nil, "mall_sol")
      requestHasPreciseLocations = failedLocations and not table.isempty(failedLocations) or false
    else
      local propInfo = value.mall_prop.prop_info
      targetSlotType = propInfo.position or ESlotType.None
      id = NormalizeFailedId(propInfo.id)
      failedNum, failedLocations = NormalizeFailedCount(value.failed_num or 0, value.failed_locations, "mall")
      requestHasPreciseLocations = ItemHelperTool.IsContainerSlotType(targetSlotType) and propInfo.loc ~= nil or false
    end
    ConsumeFailedRequest(id, failedNum, failedLocations, {
      cheapBuyChannel = CheapBuyChannel.Channel_Mall,
      targetSlotType = targetSlotType,
      requestHasPreciseLocations = requestHasPreciseLocations
    }, bIsSOLChallenge and "mall_sol" or "mall")
  end
  return failedSchemeMap
end

-- Original source @ComparePriceLogic.lua, lines 896-918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GenCurCheapDataList]
ComparePriceLogic.GenCurCheapDataList = function(id, durabilitylvl, saleInfos)
  local cheapDataList = {}
  local forceBuyChannel = Server.ComparePriceServer:GetForceBuyChannel()
  if forceBuyChannel == CheapBuyChannel.Channel_Invalid then
    ComparePriceLogic.GenCurCheapDataList_Mall(cheapDataList, id, durabilitylvl)
    ComparePriceLogic.GenCurCheapDataList_Auction(cheapDataList, id, durabilitylvl, saleInfos)
  elseif forceBuyChannel == CheapBuyChannel.Channel_Mall then
    ComparePriceLogic.GenCurCheapDataList_Mall(cheapDataList, id, durabilitylvl)
  elseif forceBuyChannel == CheapBuyChannel.Channel_Auction then
    ComparePriceLogic.GenCurCheapDataList_Auction(cheapDataList, id, durabilitylvl, saleInfos)
  end
  table.sort(cheapDataList, function(a, b)
    if a.price ~= b.price then
      return a.price < b.price
    end
    return a.cheapBuyChannel > b.cheapBuyChannel
  end)
  return cheapDataList
end

-- Original source @ComparePriceLogic.lua, lines 924-947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GenCurCheapDataList_Mall]
ComparePriceLogic.GenCurCheapDataList_Mall = function(cheapDataList, id, durabilitylvl)
  local shopItem
  if not durabilitylvl or durabilitylvl <= 1 then
    shopItem = Server.ShopServer:GetPurchaseShopItemById(id)
  end
  if shopItem and shopItem:GetExchangeType() == EShopOptType.Purchase and shopItem:GetIsUnlock() and shopItem:GetIsSufficient() then
    local shopPrice = shopItem:GetShopPropBuyPrice()
    local onSellNum = shopItem:GetOnSellNum()
    local purchaseLimitNum = shopItem:GetItemPurchaseLimit()
    loginfo(string.format("ComparePriceLogic.GenCurCheapDataList shopitemData id = %s, 在售数 = %s, 限购数 = %s", id, onSellNum, purchaseLimitNum))
    if 0 < onSellNum then
      local sortData = {
        cheapBuyChannel = CheapBuyChannel.Channel_Mall,
        num = onSellNum,
        price = shopPrice,
        currencyClientType = shopItem:GetShopPropCurrencyClientType(),
        purchaseLimitNum = purchaseLimitNum,
        durability_lvl = 1
      }
      table.insert(cheapDataList, sortData)
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 953-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GenCurCheapDataList_Auction]
ComparePriceLogic.GenCurCheapDataList_Auction = function(cheapDataList, id, durabilitylvl, saleInfos)
  local saleInfo = ComparePriceLogic.GetSaleInfo(id, durabilitylvl, saleInfos)
  if Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy) and saleInfo then
    local saleList = saleInfo.sale_lists or {}
    local durability_lvl = saleInfo and saleInfo.durability_lvl
    for index, sale in ipairs(saleList) do
      local onSellNum = sale.selling_num
      if 0 < onSellNum and 0 < sale.price then
        local sortData = {
          cheapBuyChannel = CheapBuyChannel.Channel_Auction,
          num = onSellNum,
          price = sale.price,
          currencyClientType = MapCurrencyId2ClientType[sale.price_currency],
          saleId = sale.prop.id,
          durability_lvl = durability_lvl
        }
        table.insert(cheapDataList, sortData)
      end
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 988-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GenFluctuationList]
ComparePriceLogic.GenFluctuationList = function(res, saleInfos, bIsSOLChallenge, originalCheapDataList)
  local fluctuationList = {}
  local successList = {}
  local cheapDataListMap = {}
  local originalSchemeMap = ComparePriceLogic.BuildFailedSchemeMap(res, bIsSOLChallenge, originalCheapDataList)

  local function TakeBuyLocations(data, fluctuationNum)
    if table.isempty(data.buyLocations) then
      return nil
    end
    return ComparePriceLogic.OrganizeLocationsByNum(data.buyLocations, fluctuationNum)
  end

  for id, originalScheme in pairs(originalSchemeMap) do
    for _, data in ipairs(originalScheme) do
      declare_if_nil(cheapDataListMap, id, {})
      declare_if_nil(cheapDataListMap[id], data.durability_lvl, ComparePriceLogic.GenCurCheapDataList(id, data.durability_lvl, saleInfos))
    end
  end
  local rawFluctuations = {}
  for id, originalScheme in pairs(originalSchemeMap) do
    for _, data in ipairs(originalScheme) do
      if data.num > 0 then
        local durability_lvl = data.durability_lvl
        if cheapDataListMap[id][durability_lvl] then
          local findPriceSort, index = table.find(cheapDataListMap[id][durability_lvl], function(v, k)
            return data.price == v.price
          end)
          if findPriceSort and findPriceSort.num > 0 then
            local fluctuationNum = math.min(data.num, findPriceSort.num)
            findPriceSort.num = findPriceSort.num - fluctuationNum
            data.num = data.num - fluctuationNum
            table.insert(rawFluctuations, {
              id = id,
              saleId = findPriceSort.saleId,
              num = fluctuationNum,
              price = findPriceSort.price,
              currencyClientType = findPriceSort.currencyClientType,
              fluctuationRatio = 0,
              targetSlotType = data.targetSlotType,
              durability_lvl = findPriceSort.durability_lvl,
              cheapBuyChannel = findPriceSort.cheapBuyChannel,
              buyLocations = TakeBuyLocations(data, fluctuationNum)
            })
            if findPriceSort.num == 0 then
              table.remove(cheapDataListMap[id][durability_lvl], index)
            end
          end
        else
          logerror("ComparePriceLogic.GenFluctuationList 1 no sale list for id", id)
        end
      end
    end
  end
  for id, originalScheme in pairs(originalSchemeMap) do
    for _, data in ipairs(originalScheme) do
      if data.num > 0 then
        local durability_lvl = data.durability_lvl
        if cheapDataListMap[id][durability_lvl] then
          for _, priceSort in ipairs(cheapDataListMap[id][durability_lvl]) do
            if data.num > 0 and priceSort.num > 0 then
              local fluctuationNum = math.min(data.num, priceSort.num)
              priceSort.num = priceSort.num - fluctuationNum
              data.num = data.num - fluctuationNum
              table.insert(rawFluctuations, {
                id = id,
                saleId = priceSort.saleId,
                num = fluctuationNum,
                price = priceSort.price,
                currencyClientType = priceSort.currencyClientType,
                fluctuationRatio = (priceSort.price - data.price) / data.price,
                targetSlotType = data.targetSlotType,
                durability_lvl = priceSort.durability_lvl,
                cheapBuyChannel = priceSort.cheapBuyChannel,
                buyLocations = TakeBuyLocations(data, fluctuationNum)
              })
            end
          end
        else
          logerror("ComparePriceLogic.GenFluctuationList 2 no sale list for id", id)
        end
      end
    end
  end
  for id, originalScheme in pairs(originalSchemeMap) do
    for _, data in ipairs(originalScheme) do
      if data.num > 0 then
        table.insert(rawFluctuations, {
          id = id,
          num = data.num,
          price = 0,
          currencyClientType = ECurrencyClientType.OnlyUnBind,
          fluctuationRatio = 0,
          targetSlotType = data.targetSlotType,
          durability_lvl = data.durability_lvl,
          cheapBuyChannel = CheapBuyChannel.Channel_Invalid,
          buyLocations = data.buyLocations
        })
      end
    end
  end
  for _, entry in ipairs(rawFluctuations) do
    local id = entry.id
    local singlePrice = entry.price
    local fluctuationRatio = entry.fluctuationRatio
    declare_if_nil(fluctuationList, id, {})
    logwarning(string.format("ComparePriceLogic [fluctuation] id = %s, price = %s, num = %s, channel = %s, ratio = %s, slot = %s", id, singlePrice, entry.num, entry.cheapBuyChannel, fluctuationRatio, entry.targetSlotType))
    local existing = table.find(fluctuationList[id], function(v)
      local buyLocationsStateMatches = table.isempty(v.buyLocations) and table.isempty(entry.buyLocations) or not table.isempty(v.buyLocations) and not table.isempty(entry.buyLocations)
      return v.singlePrice == singlePrice and v.targetSlotType == entry.targetSlotType and v.fluctuationRatio == fluctuationRatio and buyLocationsStateMatches
    end)
    if existing then
      existing.num = existing.num + entry.num
      existing.totalPrice = existing.totalPrice + singlePrice * entry.num
      if not table.isempty(entry.buyLocations) then
        declare_if_nil(existing, "buyLocations", {})
        table.append(existing.buyLocations, entry.buyLocations)
      end
    else
      table.insert(fluctuationList[id], {
        id = id,
        saleId = entry.saleId,
        num = entry.num,
        singlePrice = singlePrice,
        totalPrice = singlePrice * entry.num,
        fluctuationRatio = fluctuationRatio,
        cheapBuyChannel = entry.cheapBuyChannel,
        currencyClientType = entry.currencyClientType,
        targetSlotType = entry.targetSlotType,
        durability_lvl = entry.durability_lvl,
        buyLocations = entry.buyLocations
      })
    end
  end

  local function addDataChange(data)
    if data.change_type == PropChangeType.Add then
      local id = data.prop.id
      local num = data.prop.num
      if successList[id] then
        successList[id].num = successList[id].num + num
      else
        successList[id] = {
          id = id,
          num = num,
          price = 0,
          totalPrice = 0
        }
      end
    end
  end

  for _, data in ipairs(res.mall_changes.prop_changes) do
    addDataChange(data)
  end
  if not bIsSOLChallenge then
    for _, data in ipairs(res.auction_changes.prop_changes) do
      addDataChange(data)
    end
  end
  return fluctuationList, successList
end

-- Original source @ComparePriceLogic.lua, lines 1169-1238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:ProcessBuyResultTips]
ComparePriceLogic.ProcessBuyResultTips = function(res)
  local bUnderBuy = res.is_underbuy
  if not res then
    logerror("ComparePriceLogic.ProcessBuyResultTips res is nil !!!")
  end
  logwarning("ComparePriceLogic.ProcessBuyResultTips res result is ==>", res.result)
  local allItemsDataStr = ""
  local buySuccessItemsMap = {}

  local function addSuccessResult(data)
    local changeType = data.change_type
    if changeType == PropChangeType.Add then
      local id = data.prop.id
      local num = data.prop.num
      if buySuccessItemsMap[id] then
        buySuccessItemsMap[id].num = buySuccessItemsMap[id].num + num
      else
        buySuccessItemsMap[id] = {id = id, num = num}
      end
    end
  end

  for index, data in ipairs(res.mall_changes.prop_changes) do
    addSuccessResult(data)
  end
  for index, data in ipairs(res.auction_changes.prop_changes) do
    addSuccessResult(data)
  end
  local buySuccessItemsNameStr = {}
  for id, data in pairs(buySuccessItemsMap) do
    local itemName = ItemConfigTool.GetItemName(id)
    local str = StringUtil.Key2StrFormat(Module.ComparePrice.Config.Loc.ItemNumFormat, {
      itemName = itemName,
      itemNum = data.num
    })
    table.insert(buySuccessItemsNameStr, str)
  end
  if not table.isempty(buySuccessItemsNameStr) then
    allItemsDataStr = table.concat(buySuccessItemsNameStr, CommonConfig.Loc.Comma)
  end
  local param = {allItemsDataStr = allItemsDataStr}
  if res.result == 0 then
    Timer.DelayCall(0, function()
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIAHBuy)
    end)
    local locKey = bUnderBuy and Module.ComparePrice.Config.Loc.AllItemsLowerPricePurchasedSuccessfully or Module.ComparePrice.Config.Loc.AllItemsPurchasedSuccessfully
    Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(locKey, param))
    return
  end
  local bHasFailed = not table.isempty(res.auction_fail_list) or not table.isempty(res.mall_fail_list)
  local bHasSucceeded = not table.isempty(res.auction_changes.prop_changes) or not table.isempty(res.mall_changes.prop_changes)
  local bIsFluctuation = ComparePriceLogic.AllowFluctuationErrorCodeType[res.result]
  local bIsSOLChallenge = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  if bHasSucceeded and bHasFailed and (bIsFluctuation or bIsSOLChallenge) then
    Timer.DelayCall(0, function()
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIAHBuy)
    end)
    Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.ComparePrice.Config.Loc.PartItemsPurchasedSuccessfully, param))
  elseif not bHasSucceeded and bIsFluctuation then
    Module.CommonTips:ShowSimpleTip(Module.ComparePrice.Config.Loc.AllItemsPurchasedFailed)
  elseif not bIsFluctuation then
    Facade.ProtoManager:ManuelHandleErrCode(res)
  end
end

-- Original source @ComparePriceLogic.lua, lines 1247-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:ConditionalRefreshShopLimit]
ComparePriceLogic.ConditionalRefreshShopLimit = function(affectedIDs, callback)
  if table.isempty(affectedIDs) then
    if callback then
      callback()
    end
    return
  end
  local bIsSOL = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local bNeedRefresh = false
  for _, id in ipairs(affectedIDs) do
    local shopId = id
    if not bIsSOL and ItemHelperTool.GetMainTypeById(tonumber(id)) == EItemType.Weapon then
      local recId = WeaponAssemblyTool.GetFunctionIdByPresetID(id)
      if recId then
        shopId = recId
      end
    end
    local shopItem = Server.ShopServer:GetPurchaseShopItemById(shopId)
    if shopItem then
      if bIsSOL then
        if shopItem:GetArenaShopLimitType() > 0 then
          bNeedRefresh = true
          break
        end
      elseif shopItem:GetRawItemNum() ~= -1 then
        bNeedRefresh = true
        break
      end
    end
  end
  if bNeedRefresh then
    Server.ShopServer:FreshLimitGoods(callback)
  elseif callback then
    callback()
  end
end

-- Original source @ComparePriceLogic.lua, lines 1292-1307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:BuildAuctionRelatedIds]
ComparePriceLogic.BuildAuctionRelatedIds = function(cheapBuyItems)
  local mapIds = {}
  for _, cheapBuyItem in ipairs(cheapBuyItems) do
    if ItemHelperTool.GetMainTypeById(tonumber(cheapBuyItem.id)) == EItemType.Receiver then
      local presetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(cheapBuyItem.id)
      if presetId and Server.AuctionServer:CheckIsInSaleList(tonumber(presetId)) then
        mapIds[presetId] = presetId
      end
    else
      mapIds[cheapBuyItem.id] = cheapBuyItem.id
    end
  end
  return table.tolist(mapIds)
end

-- Original source @ComparePriceLogic.lua, lines 1313-1328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:BuildAuctionRelatedIdsFromMap]
ComparePriceLogic.BuildAuctionRelatedIdsFromMap = function(itemMap)
  local mapIds = {}
  for id, _ in pairs(itemMap) do
    if ItemHelperTool.GetMainTypeById(tonumber(id)) == EItemType.Receiver then
      local presetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(id)
      if presetId and Server.AuctionServer:CheckIsInSaleList(tonumber(presetId)) then
        mapIds[presetId] = presetId
      end
    else
      mapIds[id] = id
    end
  end
  return table.tolist(mapIds)
end

-- Original source @ComparePriceLogic.lua, lines 1335-1337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:DoCommonCheapBuy]
ComparePriceLogic.DoCommonCheapBuy = function(cheapBuyList, scene, fCheapBuyResCallback)
  Server.ComparePriceServer:DoCommonCheapBuy(cheapBuyList, scene, fCheapBuyResCallback)
end

-- Original source @ComparePriceLogic.lua, lines 1341-1358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GetWeaponPropInfoSimilarity]
ComparePriceLogic.GetWeaponPropInfoSimilarity = function(scrPropInfo, destPropInfo)
  local function fGetSimilarity(scrProp, destProp)
    local similarity = 0
    
    if scrProp.id == destProp.id then
      similarity = similarity + 1
    end
    for _, scrChild in ipairs(scrProp.components) do
      for _, destChild in ipairs(destProp.components) do
        if destChild.slot == scrChild.slot then
          similarity = similarity + fGetSimilarity(scrChild.prop_data, destChild.prop_data)
        end
      end
    end
    return similarity
  end

  local similarity = fGetSimilarity(scrPropInfo, destPropInfo)
  return similarity
end

-- Original source @ComparePriceLogic.lua, lines 1361-1497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GenSOLPresetWeaponPropInfo]
ComparePriceLogic.GenSOLPresetWeaponPropInfo = function(rootPropInfo, bContainInventory, invItem, fSetUsedNum, fGetUsedNum, fSetBoughtNum, fGetBoughtNum)
  if not rootPropInfo then
    logerror("ComparePriceLogic.GenSOLPresetWeaponPropInfo rootPropInfo is nil !!!")
    return false
  end
  local fitWeaponItem

  local function AttachPartInfo(propInfo, slot)
    local bFind = false
    if propInfo.InventoryGid == nil then
      propInfo.InventoryGid = 0
    end
    if propInfo.bIsEnable == nil then
      propInfo.bIsEnable = true
    end
    local slotGroup = Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL and ESlotGroup.Player or ESlotGroup.MPApply
    local mainType = ItemHelperTool.GetMainTypeById(propInfo.id)
    if propInfo.InventoryGid == 0 and mainType == EItemType.Receiver then
      if bContainInventory then
        if invItem then
          local usedNum = 0
          if fGetUsedNum then
            usedNum = fGetUsedNum(invItem.gid)
          end
          local remainNum = invItem.num - usedNum
          if 0 < remainNum then
            fitWeaponItem = invItem
            propInfo.InventoryGid = fitWeaponItem.gid
            propInfo.gid = fitWeaponItem.gid
            propInfo.bind_type = fitWeaponItem.bindType
            if fSetUsedNum then
              fSetUsedNum(fitWeaponItem.gid, 1)
            end
            bFind = true
          end
        else
          local invItems = Server.InventoryServer:GetAllRecParts(slotGroup)
          if invItems then
            local similarityList = {}
            for key, itembase in pairs(invItems) do
              if itembase.id == propInfo.id then
                local usedNum = 0
                if fGetUsedNum then
                  usedNum = fGetUsedNum(itembase.gid)
                end
                local remainNum = itembase.num - usedNum
                if 0 < remainNum then
                  local similarity = ComparePriceLogic.GetWeaponPropInfoSimilarity(rootPropInfo, itembase:GetRawPropInfo())
                  table.insert(similarityList, {item = itembase, similarity = similarity})
                end
              end
            end
            if not table.isempty(similarityList) then
              table.sort(similarityList, function(a, b)
                return a.similarity > b.similarity
              end)
              local similarityData = similarityList[1]
              fitWeaponItem = similarityData.item
              propInfo.InventoryGid = fitWeaponItem.gid
              propInfo.gid = fitWeaponItem.gid
              propInfo.bind_type = fitWeaponItem.bindType
              if fSetUsedNum then
                fSetUsedNum(fitWeaponItem.gid, 1)
              end
              bFind = true
            end
          end
        end
      end
    elseif propInfo.InventoryGid == 0 and mainType == EItemType.Adapter then
      local invItems = Server.InventoryServer:GetAllWeaponParts(slotGroup)
      for key, itembase in pairs(invItems) do
        if itembase.id == propInfo.id then
          local usedNum = 0
          if fGetUsedNum then
            usedNum = fGetUsedNum(itembase.gid)
          end
          local remainNum = itembase.num - usedNum
          if 0 < remainNum then
            local optNum = math.min(propInfo.num, remainNum)
            if propInfo.InventoryGid == 0 then
              propInfo.InventoryGid = key
              propInfo.gid = key
              propInfo.bSelected = true
            end
            if fSetUsedNum then
              fSetUsedNum(key, 1)
            end
            bFind = true
            break
          end
        end
      end
    end
    if propInfo.InventoryGid == 0 then
      propInfo.gid = GetGid()
      local id = propInfo.id
      local newGoods = GoodsItemStruct:NewIns(id)
      if newGoods then
        propInfo.goods = newGoods
        propInfo.needBuyNum = 1
        bFind = true
      else
        propInfo.bIsEnable = false
      end
    end
    for _, child in ipairs(propInfo.components) do
      if fitWeaponItem then
        local gid = WeaponAssemblyTool.Find_Gid_InPropInfo(fitWeaponItem:GetRawPropInfo(), child.prop_data.id, child.slot)
        if 0 < gid then
          child.prop_data.InventoryGid = gid
          child.prop_data.gid = gid
        else
          child.prop_data.InventoryGid = 0
        end
      end
      AttachPartInfo(child.prop_data, child.slot)
    end
  end

  AttachPartInfo(rootPropInfo)
  local bCanBuyAll, presetWeaponPropInfo, goodsList = ComparePriceLogic.GenerateFinalPresetWeapon(rootPropInfo)
  if rootPropInfo.bIsEnable then
    if rootPropInfo.bind_type ~= PropBindingType.BindingBinded then
      rootPropInfo.bind_type = 0 < #goodsList and PropBindingType.BindingBinded or PropBindingType.BindingNotBind
    end
    return true, presetWeaponPropInfo, bCanBuyAll, goodsList
  else
    return false
  end
end

-- Original source @ComparePriceLogic.lua, lines 1501-1558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GenerateFinalPresetWeapon]
ComparePriceLogic.GenerateFinalPresetWeapon = function(rootPropInfo)
  local bCanBuyAll = true
  local goodsList = {}
  local weapDesc = WeaponAssemblyTool.PropInfo_To_Desc(rootPropInfo)
  local removeSocketGUIDs = {}
  local mapId2PropInfo = {}
  local socketGUIDMap = {}

  local function fFindRemoveSocketGUIDs(propInfo)
    declare_if_nil(mapId2PropInfo, propInfo.id, {})
    table.insert(mapId2PropInfo[propInfo.id], propInfo)
    if not propInfo.bIsEnable or not ItemConfigTool.GetItemConfigById(propInfo.id) then
      declare_if_nil(socketGUIDMap, propInfo.id, {})
      local socketGUID = Module.ComparePrice:GetSocketGUID(weapDesc, propInfo.id, socketGUIDMap[propInfo.id])
      socketGUIDMap[propInfo.id][socketGUID] = true
      table.insert(removeSocketGUIDs, socketGUID)
    end
    for _, child in ipairs(propInfo.components) do
      fFindRemoveSocketGUIDs(child.prop_data)
    end
  end

  fFindRemoveSocketGUIDs(rootPropInfo)
  if not table.isempty(removeSocketGUIDs) then
    table.sort(removeSocketGUIDs, function(a, b)
      return a < b
    end)
    for _, socketGUID in ipairs(removeSocketGUIDs) do
      UAssembleWeaponDataLibrary.AutoRemoveNodeFromDescWithSocketGUID(weapDesc, socketGUID, false)
    end
  end
  local presetWeaponPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(weapDesc)
  if presetWeaponPropInfo then
    local function fAddPropInfo(propInfo)
      local originalPropInfoList = mapId2PropInfo[propInfo.id]
      
      if originalPropInfoList and not table.isempty(originalPropInfoList) then
        local originalPropInfo = table.remove(originalPropInfoList, 1)
        if originalPropInfo then
          propInfo.InventoryGid = originalPropInfo.InventoryGid
          propInfo.bIsEnable = originalPropInfo.bIsEnable
          propInfo.gid = originalPropInfo.gid
          propInfo.bind_type = originalPropInfo.bindType
          propInfo.bSelected = originalPropInfo.bSelected
          local itemRow = ItemConfigTool.GetItemConfigById(propInfo.id)
          if originalPropInfo.goods and itemRow and not itemRow.IsModelOnly then
            propInfo.goods = originalPropInfo.goods
            propInfo.needBuyNum = originalPropInfo.needBuyNum
            table.insert(goodsList, propInfo.goods)
          end
        end
      end
      for _, child in ipairs(propInfo.components) do
        fAddPropInfo(child.prop_data)
      end
    end
    
    fAddPropInfo(presetWeaponPropInfo)
  end
  return bCanBuyAll, presetWeaponPropInfo, goodsList
end

-- Original source @ComparePriceLogic.lua, lines 1562-1571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GetSocketGUID]
ComparePriceLogic.GetSocketGUID = function(desc, itemId, socketGUIDMap)
  local nodes = desc.WeaponParts
  for _, value in pairs(nodes) do
    local socketGUID = value.SocketGUID
    local itemID = value.ItemId
    if itemID == itemId and not socketGUIDMap[socketGUID] then
      return socketGUID
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 1574-1676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GenerateFinalPreset]
ComparePriceLogic.GenerateFinalPreset = function(gun, presetPropInfo, fSetUsedNum, fGetUsedNum)
  local weapDesc = WeaponAssemblyTool.PropInfo_To_Desc(presetPropInfo)
  local removeSocketGUIDs = {}
  local mapId2PropInfo = {}
  local socketGUIDMap = {}

  local function fAttachInventoryGID(propInfo)
    for _, child in ipairs(propInfo.components) do
      declare_if_nil(mapId2PropInfo, child.prop_data.id, {})
      table.insert(mapId2PropInfo[child.prop_data.id], child.prop_data)
      if child.prop_data.goods then
        child.prop_data.goods = nil
      end
      local gid = WeaponAssemblyTool.Find_Gid_InPropInfo(gun:GetRawPropInfo(), child.prop_data.id, child.slot)
      if 0 < gid then
        child.prop_data.InventoryGid = gid
        child.prop_data.gid = gid
      elseif child.prop_data.InventoryGid and child.prop_data.InventoryGid ~= 0 then
        child.prop_data.gid = child.prop_data.InventoryGid
      else
        local slotGroup = Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL and ESlotGroup.Player or ESlotGroup.MPApply
        local invItems = Server.InventoryServer:GetAllWeaponParts(slotGroup)
        for key, itembase in pairs(invItems) do
          if slotGroup == ESlotGroup.MPApply then
            if child.prop_data.InventoryGid == nil or child.prop_data.InventoryGid == 0 then
              child.prop_data.InventoryGid = key
              child.prop_data.gid = key
              child.prop_data.bSelected = true
            end
            break
          else
            local usedNum = 0
            if fGetUsedNum then
              usedNum = fGetUsedNum(key)
            end
            local remainNum = itembase.num - usedNum
            if itembase.id == child.prop_data.id and 0 < remainNum then
              if child.prop_data.InventoryGid == 0 then
                child.prop_data.InventoryGid = key
                child.prop_data.gid = key
                child.prop_data.bSelected = true
                if fSetUsedNum then
                  fSetUsedNum(key, 1)
                end
              end
              break
            end
          end
        end
        if child.prop_data.InventoryGid == 0 and not ItemConfigTool.GetItemConfigById(child.prop_data.id).IsModelOnly then
          declare_if_nil(socketGUIDMap, child.prop_data.id, {})
          local socketGUID = Module.ComparePrice:GetSocketGUID(weapDesc, child.prop_data.id, socketGUIDMap[child.prop_data.id])
          socketGUIDMap[child.prop_data.id][socketGUID] = true
          table.insert(removeSocketGUIDs, socketGUID)
        end
      end
      fAttachInventoryGID(child.prop_data)
    end
  end

  if gun and gun.gid > 0 then
    presetPropInfo.InventoryGid = gun.gid
    presetPropInfo.gid = gun.gid
    if presetPropInfo.goods then
      presetPropInfo.goods = nil
    end
  end
  fAttachInventoryGID(presetPropInfo)
  if not table.isempty(removeSocketGUIDs) then
    table.sort(removeSocketGUIDs, function(a, b)
      return a < b
    end)
    for _, socketGUID in ipairs(removeSocketGUIDs) do
      UAssembleWeaponDataLibrary.AutoRemoveNodeFromDescWithSocketGUID(weapDesc, socketGUID, false)
    end
  end
  local presetWeaponPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(weapDesc)
  if presetWeaponPropInfo then
    if gun and gun.gid > 0 then
      presetWeaponPropInfo.InventoryGid = gun.gid
      presetWeaponPropInfo.gid = gun.gid
    end
    
    local function fAddPropInfo(propInfo)
      for _, child in ipairs(propInfo.components) do
        local originalPropInfoList = mapId2PropInfo[child.prop_data.id]
        if originalPropInfoList and not table.isempty(originalPropInfoList) then
          local originalPropInfo = table.remove(originalPropInfoList, 1)
          if originalPropInfo then
            child.prop_data.InventoryGid = originalPropInfo.InventoryGid
            child.prop_data.bIsEnable = originalPropInfo.bIsEnable
            child.prop_data.gid = originalPropInfo.gid
            child.prop_data.bind_type = originalPropInfo.bindType
            child.prop_data.bSelected = originalPropInfo.bSelected
          end
        end
        fAddPropInfo(child.prop_data)
      end
    end
    
    fAddPropInfo(presetWeaponPropInfo)
  end
  return presetWeaponPropInfo
end

-- Original source @ComparePriceLogic.lua, lines 1682-1726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:TableConvertCommonFluctuationPopItemUIData]
ComparePriceLogic.TableConvertCommonFluctuationPopItemUIData = function(dataList, fluctuationList, successList)
  local bShowSimpleTitle = not table.isempty(successList)

  local function fAddData(value, buyResultsType)
    local data = FluctuationItemUIData:New()
    local itemBase = ItemBase:NewIns(value.id)
    data:SetItemBase(itemBase)
    data:InitFromFluctuationRaw(value)
    data:SetBuyResultsType(buyResultsType)
    data:SetSortTypeByID()
    data:SetSelectedByTotalPrice()
    table.insert(dataList, data)
  end

  if fluctuationList then
    for id, fluctuationDataList in pairs(fluctuationList) do
      for _, fluctuationData in ipairs(fluctuationDataList) do
        if fluctuationData.num > 0 then
          fAddData(fluctuationData, Module.ComparePrice.Config.BuyResultsType.Fail)
        end
      end
    end
    for id, sucessData in pairs(successList) do
      if sucessData.num > 0 then
        fAddData(sucessData, Module.ComparePrice.Config.BuyResultsType.Sucess)
      end
    end
    ComparePriceLogic.SortContainerBySortID(dataList)
    local lastType
    local count = #dataList
    for i = 1, count do
      local data = dataList[i]
      local curType = bShowSimpleTitle and data:GetBuyResultsType() or data:GetSortType()
      if lastType ~= curType then
        lastType = curType
        if bShowSimpleTitle then
          data:SetTitleByBuyResultsType()
        else
          data:SetTitleBySortType()
        end
      end
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 1733-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:SortContainerBySortID]
ComparePriceLogic.SortContainerBySortID = function(dataList)
  for _, value in ipairs(dataList) do
    safecall(value.BuildSortID, value)
  end
  table.sort(dataList, function(a, b)
    return a:GetSortID() > b:GetSortID()
  end)
end

-- Original source @ComparePriceLogic.lua, lines 1742-1763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:GunsmithGetLockedIDsFromWeaponDescription]
ComparePriceLogic.GunsmithGetLockedIDsFromWeaponDescription = function(weaponDescription)
  local ids, socketGUID2IDs = Module.Gunsmith:GunsmithGetLockedIDsFromWeaponDescription(weaponDescription)
  local bIsFromUserPropInfo = Module.Gunsmith:GetIsFromUserPropInfo()
  local weaponItemGUID = Module.Gunsmith:GetWeaponItemGUIDFormUser()
  local bAlreadyHasWeaponItemGUID = not bIsFromUserPropInfo or weaponItemGUID ~= nil and weaponItemGUID ~= 0
  local bRemoveWeaponItemID = socketGUID2IDs and socketGUID2IDs[0] and bAlreadyHasWeaponItemGUID
  if bRemoveWeaponItemID then
    socketGUID2IDs[0] = nil
    local weaponItemID = Module.Gunsmith:GetItemID()
    local index
    for i, itemID in ipairs(ids) do
      if itemID == weaponItemID then
        index = i
        break
      end
    end
    if index then
      table.remove(ids, index)
    end
  end
  return ids, socketGUID2IDs
end

-- Original source @ComparePriceLogic.lua, lines 1787-1854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:ConvertPlanItemsToUIData]
ComparePriceLogic.ConvertPlanItemsToUIData = function(plan, unresolvedDemands, outList)
  local ItemAcquisitionType = Module.ComparePrice.Config.ItemAcquisitionType
  local uiDataByID = {}
  local insertOrder = {}
  for _, planItem in ipairs(plan) do
    local itemID = planItem:GetItemID()
    local acquisitionType = planItem:GetAcquisitionType()
    local uiData = uiDataByID[itemID]
    if not uiData then
      uiData = BatchBuyItemUIData:New()
      local itemBase = ItemBase:NewIns(itemID)
      uiData:SetItemBase(itemBase)
      uiData:SetID(itemID)
      uiData:SetSortTypeByID()
      uiDataByID[itemID] = uiData
      table.insert(insertOrder, itemID)
    end
    local quote = planItem:GetQuote()
    local isFirstExchange = quote and acquisitionType == ItemAcquisitionType.Exchange and not uiData:GetExchangeID()
    uiData:AddPlanItem(planItem)
    if isFirstExchange then
      local ps = planItem:GetProviderSpecific()
      if ps and ps.exchangeCount then
        local ItemSourcingUtil = require("DFM.Business.Module.ComparePriceModule.ItemSourcing.ItemSourcingUtil")
        local exchangePrice, exchangeBuyList = ItemSourcingUtil.ResolveExchangeMaterialCost(quote.exchangeID, ps.exchangeCount)
        ps.exchangePrice = exchangePrice
        ps.exchangeBuyList = exchangeBuyList
      end
    end
  end
  for _, itemID in ipairs(insertOrder) do
    local uiData = uiDataByID[itemID]
    local hasInGamePickup = false
    for _, pi in ipairs(uiData:GetPlanItems()) do
      if pi:GetProviderType() == ItemAcquisitionType.InGamePickup then
        hasInGamePickup = true
        break
      end
    end
    uiData:SetSelect(not hasInGamePickup)
    table.insert(outList, uiData)
  end
  if unresolvedDemands then
    for _, demand in ipairs(unresolvedDemands) do
      ComparePriceLogic._InternalSetUnresolvedItemUIData(outList, demand.id, demand.num)
    end
  end
end

-- Original source @ComparePriceLogic.lua, lines 1863-1879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:_InternalSetUnresolvedItemUIData]
ComparePriceLogic.InternalSetUnresolvedItemUIData = function(outList, itemID, num)
  local uiData = BatchBuyItemUIData:New()
  local itemBase = ItemBase:NewIns(itemID)
  uiData:SetItemBase(itemBase)
  uiData:SetID(itemID)
  local emptyPlanItem = SourcingPlanItem:NewIns()
  emptyPlanItem:Init(itemID, num, nil)
  uiData:AddPlanItem(emptyPlanItem)
  uiData:SetSelect(false)
  uiData:SetSortTypeByID()
  table.insert(outList, uiData)
end

-- Original source @ComparePriceLogic.lua, lines 1897-1952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ComparePriceModule.ComparePriceLogic][string:ExecuteCompletionSourcing]
ComparePriceLogic.ExecuteCompletionSourcing = function(demands, providers, extraFetchIds, policyFn)
  for _, provider in ipairs(providers) do
    provider:Reset()
  end
  local ids = {}
  local idSet = {}
  for _, demand in ipairs(demands) do
    if not idSet[demand.id] then
      table.insert(ids, demand.id)
      idSet[demand.id] = true
    end
  end
  if extraFetchIds then
    for _, id in ipairs(extraFetchIds) do
      if not idSet[id] then
        table.insert(ids, id)
        idSet[id] = true
      end
    end
  end
  local activeProviders = {}
  for _, provider in ipairs(providers) do
    if provider:IsAvailable() then
      table.insert(activeProviders, provider)
    end
  end
  local resolve = policyFn or SourcingGreedyPlanResolve
  if #activeProviders == 0 then
    local plan, unresolvedDemands = resolve(demands, activeProviders)
    return Promise2.NewResolved(plan, unresolvedDemands)
  end
  local resultPromise = Promise2.New()
  local refreshPromises = {}
  for _, provider in ipairs(activeProviders) do
    table.insert(refreshPromises, provider:RefreshData(ids))
  end
  Promise2.Combine(refreshPromises, "all"):Then(function()
    local plan, unresolvedDemands = resolve(demands, activeProviders)
    resultPromise:Resolve(plan, unresolvedDemands)
  end, function(err)
    resultPromise:Reject(err)
  end)
  return resultPromise
end

return ComparePriceLogic
