-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ShopLogic
-- Debug sources: @ShopLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopLogic = {}

-- Original source @ShopLogic.lua, lines 18-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:DoShopPropProcess]
ShopLogic.DoShopPropProcess = function(shopItem, curBuyNum, targetSlotType, entranceType, bIgnoreEnoughBuy, bIgnoreSpaceEnough)
  if ShopLogic.CheckBeforeShopWithTips(shopItem, curBuyNum, targetSlotType, nil, bIgnoreEnoughBuy, bIgnoreSpaceEnough) then
    if shopItem:GetIsPanicSItem() and Server.ShopServer:IsAnyPanicSItemBuying() then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.CantPanicTwo)
      return
    end
    local priorCostItemGid = Module.Shop.Field:GetPriorCostItemGid()
    local bPriorExchange = false
    if priorCostItemGid and shopItem:GetExchangeType() == EShopOptType.Exchange then
      bPriorExchange = ShopLogic.DoPriorCostItemGidPropProcess(shopItem, curBuyNum, priorCostItemGid, targetSlotType, entranceType)
    end
    if bPriorExchange == false then
      local bNeedRewardPanel = ShopHelperTool.CheckIsNeedPopRewardPanel(shopItem)
      local bExtendItem = ShopHelperTool.CheckIsExtendItem(shopItem)
      if bNeedRewardPanel then
        Module.Reward:EnableNTFCall("Hero", false)
      end
      Server.ShopServer:DoBuySinglePropReq(shopItem, curBuyNum, targetSlotType, entranceType, not bNeedRewardPanel and not bExtendItem)
    end
  end
end

-- Original source @ShopLogic.lua, lines 48-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:DoShopMultiPropProcess]
ShopLogic.DoShopMultiPropProcess = function(shopItemBuyInfoList, fCallbackIns, entranceType, bShowErrTip)
  local bEnoughBuy, needCurrencyTypes, currencyType2NeedNum = Server.ShopServer:CheckEnoughBuyMultiProp(shopItemBuyInfoList)
  if bEnoughBuy then
    Server.ShopServer:DoBuyMultiPropReq(shopItemBuyInfoList, fCallbackIns, bEnoughBuy, needCurrencyTypes, currencyType2NeedNum, entranceType, bShowErrTip)
  else
    for k, v in ipairs(needCurrencyTypes) do
      if v == ECurrencyClientType.AimenGold then
        Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughGold)
        if fCallbackIns then
          local multiPropMsg = {bSuccess = false}
          fCallbackIns(multiPropMsg)
        end
        return
      end
    end
    local totalBankNoteCost = 0
    for currencyClientType, price in pairs(currencyType2NeedNum) do
      if ShopHelperTool.CheckIsAllBankNote(currencyClientType) then
        totalBankNoteCost = totalBankNoteCost + price
      end
    end
    local needBankNoteNum = totalBankNoteCost - Server.InventoryServer:GetPlayerCurrencyNum(ECurrencyClientType.OnlyUnBind)
    if 0 < needBankNoteNum then
      local OnBuyMoneyCallBack = SafeCallBack(function()
        local bEnoughBuy, needCurrencyTypes, currencyType2NeedNum = Server.ShopServer:CheckEnoughBuyMultiProp(shopItemBuyInfoList)
        Server.ShopServer:DoBuyMultiPropReq(shopItemBuyInfoList, fCallbackIns, bEnoughBuy, needCurrencyTypes, currencyType2NeedNum, entranceType, bShowErrTip)
      end)
      ShopHelperTool.ShowNotEnoughConfirmByPrice(totalBankNoteCost, ECurrencyClientType.OnlyUnBind, OnBuyMoneyCallBack)
    else
      ShopHelperTool.ShowNotEnoughTipByCurrencyType(ECurrencyClientType.AimenGold)
    end
  end
end

-- Original source @ShopLogic.lua, lines 118-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:DoShopPropCallbackProcess]
ShopLogic.DoShopPropCallbackProcess = function(shopItem, curBuyNum, targetSlotType, fCallbackIns, entranceType)
  if ShopLogic.CheckBeforeShopWithTips(shopItem, curBuyNum, targetSlotType, fCallbackIns) then
    if shopItem:GetIsPanicSItem() and Server.ShopServer:IsAnyPanicSItemBuying() then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.CantPanicTwo)
      local singlePropMsg = {bSuccess = false}
      fCallbackIns(singlePropMsg)
      return
    end
    Server.ShopServer:DoBuySinglePropReqWithCallback(shopItem, curBuyNum, targetSlotType, fCallbackIns, entranceType)
  elseif fCallbackIns then
    local singlePropMsg = {bSuccess = false}
    fCallbackIns(singlePropMsg)
  end
end

-- Original source @ShopLogic.lua, lines 143-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:CheckBeforeShopWithTips]
ShopLogic.CheckBeforeShopWithTips = function(shopItem, curBuyNum, targetSlotType, fCallbackIns, bIgnoreEnoughBuy, bIgnoreSpace)
  local bCanBuy, reason = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, curBuyNum, targetSlotType, bIgnoreEnoughBuy, bIgnoreSpace)
  if reason == ECantBuyReason.NotOnSell then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.PreseNotLaunchedText)
  elseif reason == ECantBuyReason.Locked then
    local unlockTipStr = string.format(Module.Shop.Config.Loc.NotUnlockTip, shopItem.item.name)
    Module.CommonTips:ShowSimpleTip(unlockTipStr)
  elseif reason == ECantBuyReason.NotEnoughCost then
    local notEnoughCostTipStr
    if shopItem:GetExchangeType() == EShopOptType.Exchange then
      notEnoughCostTipStr = Module.Shop.Config.Loc.NotEnoughExThing
      Module.CommonTips:ShowSimpleTip(notEnoughCostTipStr)
    elseif fCallbackIns then
      ShopHelperTool.ShowNotEnoughConfirmByShopItemWithCallback(shopItem, curBuyNum, targetSlotType, fCallbackIns)
    else
      ShopHelperTool.ShowNotEnoughConfirmByShopItem(shopItem, curBuyNum, targetSlotType)
    end
  elseif reason == ECantBuyReason.SellOut then
    if shopItem:TryGetLimitType() == MallLimitType.HasNum then
      local function fOnFreshLimitGoodsCallback()
        logwarning("ShopLogic.CheckBeforeShopWithTips SellOut 类型为HasNum , 刷新限购商品")
      end
      
      Server.ShopServer:FreshLimitGoods(fOnFreshLimitGoodsCallback)
      local sellOutTipStr = string.format(Module.Shop.Config.Loc.SellOutTipHasNum, shopItem.item.name)
      Module.CommonTips:ShowSimpleTip(sellOutTipStr)
    else
      local sellOutTipStr = string.format(Module.Shop.Config.Loc.SellOutTip, shopItem.item.name)
      Module.CommonTips:ShowSimpleTip(sellOutTipStr)
    end
  else
    if reason == ECantBuyReason.NoSpace then
      local noSpaceForShopStr = string.format(Module.Shop.Config.Loc.NoSpaceForShop, shopItem.item.name)
      Module.CommonTips:ShowSimpleTip(noSpaceForShopStr)
    else
    end
  end
  return bCanBuy
end

-- Original source @ShopLogic.lua, lines 193-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:DoDesignatedPropProcess]
ShopLogic.DoDesignatedPropProcess = function(shopItem, curBuyNum, finalPriceList, targetSlotType, entranceType)
  if ShopLogic.CheckBeforeDesignatedShopWithTips(shopItem, curBuyNum, finalPriceList, targetSlotType) then
    Server.ShopServer:DoDesignatedSinglePropReq(shopItem, curBuyNum, finalPriceList, targetSlotType, entranceType)
  end
end

-- Original source @ShopLogic.lua, lines 202-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:CheckBeforeDesignatedShopWithTips]
ShopLogic.CheckBeforeDesignatedShopWithTips = function(shopItem, curBuyNum, finalPriceList, targetSlotType)
  local needCostItemList = shopItem:GetCostList()
  for _, costItemIdNumInfo in ipairs(needCostItemList) do
    local needNum = costItemIdNumInfo.num * curBuyNum
    for _, priceInfo in ipairs(finalPriceList) do
      if priceInfo.money_type == costItemIdNumInfo.itemId then
        local findItem = Server.InventoryServer:GetItemByGid(priceInfo.gid, ESlotGroup.Player)
        if findItem then
          needNum = needNum - findItem.num
        else
          logerror("找不到消耗列表中gid为", priceInfo.gid, "的item")
          Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.CommitItemFail)
          return false
        end
      end
    end
    if 0 < needNum then
      logerror("所需要消耗的item[", costItemIdNumInfo.itemId, "]数量不足以购买", curBuyNum, "个商品", shopItem.item.name, "，请检查")
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.CommitItemFail)
      return false
    end
  end
  return true
end

-- Original source @ShopLogic.lua, lines 227-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:DoPriorCostItemGidPropProcess]
ShopLogic.DoPriorCostItemGidPropProcess = function(shopItem, curBuyNum, priorItemGid, targetSlotType, entranceType)
  local findItem = Server.InventoryServer:GetItemByGid(priorItemGid, ESlotGroup.Player)
  if findItem == nil then
    logerror("找不到消耗列表中gid为", priorItemGid, "的item")
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.CommitItemFail)
    return false
  end
  local needCostItemList = shopItem:GetCostList()
  local finalPriceList = {}
  for _, costItemIdNumInfo in pairs(needCostItemList) do
    if table.contains(ECurrencyItemId, costItemIdNumInfo.itemId) then
      local prices = Server.ShopServer:GenTotalPricesForReq(costItemIdNumInfo.num * curBuyNum)
      for _, price in pairs(prices) do
        table.insert(finalPriceList, price)
      end
    else
      local needNum = costItemIdNumInfo.num * curBuyNum
      local findNum = 0
      local ownItemList = Server.InventoryServer:GetItemsById(costItemIdNumInfo.itemId)
      if priorItemGid then
        table.sort(ownItemList, function(aItem, bItem)
          if aItem.gid ~= bItem.gid then
            return aItem.gid == priorItemGid
          else
            return ItemSortTool.SortBindPriority(aItem, bItem)
          end
        end)
      else
        table.sort(ownItemList, ItemSortTool.SortBindPriority)
      end
      priorItemGid = nil
      for _, item in pairs(ownItemList) do
        if 0 < needNum then
          findNum = item.num
          if needNum > findNum then
            table.insert(finalPriceList, {
              money_type = item.id,
              price = findNum,
              gid = item.gid
            })
          else
            findNum = needNum
            table.insert(finalPriceList, {
              money_type = item.id,
              price = needNum,
              gid = item.gid
            })
          end
          needNum = needNum - findNum
        else
          break
        end
      end
      if 0 < needNum then
        logerror("所需要消耗的item[", costItemIdNumInfo.itemId, "]数量不足以购买", curBuyNum, "个商品", shopItem.item.name, "，请检查")
        Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.CommitItemFail)
        return false
      end
    end
  end
  return Server.ShopServer:DoDesignatedSinglePropReq(shopItem, curBuyNum, finalPriceList, targetSlotType, entranceType)
end

-- Original source @ShopLogic.lua, lines 287-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:DoAssemblyWeaponPropProcess]
ShopLogic.DoAssemblyWeaponPropProcess = function(assemblyItem, targetSlotType, fCallbackIns)
  if ShopLogic.CheckBeforeAssemblyWeaponShopWithTips(assemblyItem, targetSlotType) then
    Server.ShopServer:DoBuyAssemblyWeaponReq(assemblyItem, targetSlotType, fCallbackIns)
  end
end

-- Original source @ShopLogic.lua, lines 293-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:CheckBeforeAssemblyWeaponShopWithTips]
ShopLogic.CheckBeforeAssemblyWeaponShopWithTips = function(assemblyItem, targetSlotType)
  if Server.ShopServer:CheckItemBuyable(assemblyItem) then
    return true
  else
    logerror("包含无法购买的非虚空配件")
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.AssemblyItemContainsCantShop)
    return false
  end
end

-- Original source @ShopLogic.lua, lines 412-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:CheckBatchExchangeChannel]
ShopLogic.CheckBatchExchangeChannel = function(itemIdList)
  local hasExchangeChannel = false
  local mapId2SItemList = {}
  if itemIdList then
    for _, itemId in pairs(itemIdList) do
      local sItemList = Server.ShopServer:GetExchangeShopItemListById(itemId)
      if sItemList and 0 < #sItemList then
        hasExchangeChannel = true
        mapId2SItemList[itemId] = sItemList
      end
    end
  end
  return hasExchangeChannel, mapId2SItemList
end

-- Original source @ShopLogic.lua, lines 430-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:CheckExchangeChannel]
ShopLogic.CheckExchangeChannel = function(itemDataList, fCallback, bIncludePurchase)
  local auctionItemIdList = {}
  local mapId2SItemList = {}
  local mapId2cheapestShopInfo = {}
  local hasShopChannel = false
  local mainItemId
  local costItemIdList = {}
  local bNewFetch = false
  bIncludePurchase = setdefault(bIncludePurchase, false)
  if itemDataList then
    if #itemDataList == 1 and not bIncludePurchase then
      bNewFetch = true
      mainItemId = itemDataList[1].id
    end
    for _, itemData in pairs(itemDataList) do
      local shopItemList = Server.ShopServer:GetShopItemListById(itemData.id, function(shopItem)
        if (not bIncludePurchase and shopItem:GetExchangeType() == EShopOptType.Exchange or bIncludePurchase) and shopItem:GetIsUnlock() and shopItem:GetIsSufficient() then
          return true
        end
        return false
      end)
      if 0 < #shopItemList then
        mapId2SItemList[itemData.id] = shopItemList
        hasShopChannel = true
      end
      for _, shopItem in pairs(shopItemList) do
        local presetId = ShopLogic.GetPresetId(shopItem.item.id)
        if table.keyof(auctionItemIdList, presetId) == 0 then
          table.insert(auctionItemIdList, presetId)
        end
        if shopItem:GetExchangeType() == EShopOptType.Exchange then
          for _, idNumInfo in pairs(shopItem:GetCostList()) do
            local costItemPresetId = ShopLogic.GetPresetId(idNumInfo.itemId)
            if table.keyof(auctionItemIdList, costItemPresetId) == 0 then
              table.insert(auctionItemIdList, costItemPresetId)
            end
            if bNewFetch and table.keyof(costItemIdList, costItemPresetId) == 0 then
              table.insert(costItemIdList, costItemPresetId)
            end
          end
        end
      end
    end
  end
  if hasShopChannel then
    ShopLogic._CalcCheaperShopItem(mapId2SItemList, auctionItemIdList, bIncludePurchase, mapId2cheapestShopInfo, fCallback, bNewFetch, costItemIdList, mainItemId)
  elseif fCallback then
    fCallback(hasShopChannel, false, mapId2cheapestShopInfo)
    return
  end
end

-- Original source @ShopLogic.lua, lines 492-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:_CalcCheaperShopItem]
ShopLogic.CalcCheaperShopItem = function(mapId2SItemList, auctionItemIdList, bIncludePurchase, mapId2cheapestShopInfo, fCallback, bNewFetch, costItemIdList, mainItemId)
  local allSaleInfos = {}

  local function fFetchCallback(saleInfos)
    if saleInfos then
      for key, value in pairs(saleInfos) do
        allSaleInfos[key] = value
      end
    end
    local isCheaper = false
    for itemId, shopItemList in pairs(mapId2SItemList) do
      local mainItemPrice = 0
      if not bIncludePurchase then
        local buyChannel, price = Module.ComparePrice:SimpleComparePrice(itemId)
        mainItemPrice = price or 0
      else
        local saleInfo = Server.AuctionServer:GetPropSaleInfo(itemId, nil, allSaleInfos)
        mainItemPrice = Server.AuctionServer:GetSalePriceForShop(itemId, 1, saleInfo)
      end
      local cheapestShopItem, cheapestPrice = ShopLogic.GetCheapestShopItem(shopItemList)
      if mainItemPrice ~= 0 and cheapestPrice ~= 0 and mainItemPrice > cheapestPrice then
        mapId2cheapestShopInfo[itemId] = {
          exchangeId = cheapestShopItem.exchangeId,
          purchaseType = cheapestShopItem:GetExchangeType()
        }
        isCheaper = true
      end
    end
    if fCallback then
      fCallback(true, isCheaper, mapId2cheapestShopInfo)
    end
  end

  if bNewFetch then
    local function fFetchCostCallback(saleInfos)
      if saleInfos then
        for key, value in pairs(saleInfos) do
          allSaleInfos[key] = value
        end
      end
      if mainItemId then
        Server.AuctionServer:DoBatchFetchSaleList({mainItemId}, fFetchCallback)
        logerror("热更ShopLogic.CheckExchangeChannel second Fetch main", unpack({mainItemId}))
      end
    end
    
    Server.AuctionServer:DoBatchFetchSaleList(costItemIdList, fFetchCostCallback)
    logerror("热更ShopLogic.CheckExchangeChannel first Fetch Costs", unpack(costItemIdList))
  else
    Server.AuctionServer:DoBatchFetchSaleList(auctionItemIdList, fFetchCallback)
  end
end

-- Original source @ShopLogic.lua, lines 547-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:GetCheapestShopItem]
ShopLogic.GetCheapestShopItem = function(shopItemList)
  local cheapestPrice = 0
  local cheapestShopItem = 0
  for _, shopItem in pairs(shopItemList) do
    local costItemPrice = 0
    if shopItem:GetExchangeType() == EShopOptType.Exchange then
      costItemPrice = ShopLogic.GetCostItemSimpleComparePrice(shopItem) / shopItem.tradeContentCount
    elseif shopItem:GetExchangeType() == EShopOptType.Purchase then
      costItemPrice = shopItem:GetShopPropBuyPrice() / shopItem.tradeContentCount
    end
    if costItemPrice ~= 0 and cheapestPrice == 0 then
      cheapestPrice = costItemPrice
      cheapestShopItem = shopItem
    elseif costItemPrice ~= 0 and cheapestPrice ~= 0 and costItemPrice < cheapestPrice then
      cheapestPrice = costItemPrice
      cheapestShopItem = shopItem
    end
  end
  return cheapestShopItem, cheapestPrice
end

-- Original source @ShopLogic.lua, lines 574-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:GetCostItemSimpleComparePrice]
ShopLogic.GetCostItemSimpleComparePrice = function(shopItem)
  local costItemIdNumList = shopItem:GetCostList()
  local totalExchangePrice = 0
  for _, costItemIdNumInfo in pairs(costItemIdNumList) do
    local buyChannel, price = Module.ComparePrice:SimpleComparePrice(costItemIdNumInfo.itemId)
    if price and price ~= 0 then
      totalExchangePrice = totalExchangePrice + costItemIdNumInfo.num * price
    else
      return 0
    end
  end
  return totalExchangePrice
end

-- Original source @ShopLogic.lua, lines 589-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:SendLogAnalysis]
ShopLogic.SendLogAnalysis = function(self, merchantId)
  merchantId = merchantId or Module.Shop.Field:GetCurTargetMerchantId()
  local EMerchantId2ButtonId = Module.Shop.Config.EMerchantId2ButtonId
  local buttonId = EMerchantId2ButtonId[merchantId]
  if buttonId then
    LogAnalysisTool.SignButtonClicked(buttonId)
  else
    logerror("ShopSingleMerchantView:SendLogAnalysis()", self.merchantId, "没有对应的buttonId")
  end
end

-- Original source @ShopLogic.lua, lines 600-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ShopLogic][string:GetPresetId]
ShopLogic.GetPresetId = function(id)
  local item = ItemBase:NewIns(id)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  local type = ItemHelperTool.GetMainTypeById(item.id)
  if weaponFeature and weaponFeature:IsWeapon() and type == EItemType.Receiver then
    local presetID = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(id, EArmedForceMode.SOL)
    if presetID then
      return presetID
    end
  end
  return id
end

return ShopLogic
