-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.ExchangeLogic
-- Debug sources: @ExchangeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExchangeLogic = {}

-- Original source @ExchangeLogic.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:DoExchangePropProcess].<upvalue:xxww_>
ExchangeLogic.DoExchangePropProcess = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @ExchangeLogic.lua, lines 22-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:DoExchangePropProcess]
ExchangeLogic.DoExchangePropProcess__L22_73 = function(shopItem, curBuyNum, targetSlotType, fConfirmCallback, entranceType)
  curBuyNum = setdefault(curBuyNum, 1)

  local function CheckBeforeShopWithTips(shopItem, curBuyNum, targetSlotType)
    if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      return ShopArenaLogic.CheckBeforeShopWithTips(shopItem, curBuyNum, targetSlotType, nil, nil)
    else
      return ShopLogic.CheckBeforeShopWithTips(shopItem, curBuyNum, targetSlotType, nil, nil)
    end
  end

  if CheckBeforeShopWithTips(shopItem, curBuyNum, targetSlotType) then
    local function confirmHandle()
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        Module.Shop:DoArenaShopProp(shopItem, curBuyNum, nil, nil)
      else
        ShopLogic.DoShopPropProcess(shopItem, curBuyNum, targetSlotType, entranceType, nil)
      end
      if fConfirmCallback then
        fConfirmCallback()
      end
    end
    
    local costItemIdNumList = shopItem:GetCostList()
    local needItemIdAndCount = {}
    for _, costItemNumInfo in ipairs(costItemIdNumList) do
      local itemIdNumInfo = {
        itemId = costItemNumInfo.itemId,
        num = costItemNumInfo.num * curBuyNum
      }
      needItemIdAndCount[itemIdNumInfo.itemId] = itemIdNumInfo.num
    end
    local hasArchive = false
    for itemId, num in pairs(needItemIdAndCount) do
      local itemBase = ItemBase:NewIns(itemId, 1, GetGid())
      local defaultFeature = itemBase:GetFeature(EFeatureType.Default)
      if defaultFeature and defaultFeature:IsArchiveItem() then
        hasArchive = true
      end
    end
    xxww_("ExchangeLogic.DoExchangePropProcess hasArchive ", hasArchive)
    if hasArchive then
      local exchangeInfo = {
        shopItem = shopItem,
        curBuyNum = curBuyNum,
        confirmHandle = confirmHandle
      }
      Module.Shop.Field:SetCurSelectedShopItem(nil)
      Facade.UIManager:AsyncShowUI(UIName2ID.ChangeArchiveView, nil, nil, needItemIdAndCount, exchangeInfo)
    else
      ExchangeLogic._ShowConfirmDoExchange(shopItem, curBuyNum, confirmHandle)
    end
  end
end

-- Original source @ExchangeLogic.lua, lines 75-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:_ShowConfirmDoExchange]
ExchangeLogic.ShowConfirmDoExchange = function(shopItem, curBuyNum, confirmHandle)
  curBuyNum = setdefault(curBuyNum, 1)
  local costItemIdNumList = shopItem:GetCostList()
  local itemIdNumList = {}
  for _, costItemNumInfo in ipairs(costItemIdNumList) do
    local itemIdNumInfo = {
      itemId = costItemNumInfo.itemId,
      num = costItemNumInfo.num * curBuyNum
    }
    table.insert(itemIdNumList, itemIdNumInfo)
  end
  local shopPropName = shopItem.item.name
  local totalNum = 0
  if 1 < curBuyNum or 1 < shopItem.tradeContentCount then
    totalNum = curBuyNum * shopItem.tradeContentCount
  end
  if totalNum ~= 0 then
    shopPropName = shopPropName .. string.format(Module.CommonWidget.Config.Loc.MultiplyStr, totalNum)
  end
  local confirmStr = string.format(Module.Shop.Config.Loc.ConfirmExchange, shopPropName)
  Module.CommonTips:ShowConfirmItemsWindow(confirmStr, confirmHandle, nil, nil, nil, itemIdNumList, true)
end

-- Original source @ExchangeLogic.lua, lines 100-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:_ShowConfirmDoMutiExchange]
ExchangeLogic.ShowConfirmDoMutiExchange = function(shopItemExchangeInfoList, costIdNumList, confirmHandle)
  if shopItemExchangeInfoList then
    local fullExchangeItemStr = ""
    for idx, exchangeInfo in pairs(shopItemExchangeInfoList) do
      local exchangeItemStr = ""
      if exchangeInfo.curBuyNum == 1 then
        exchangeItemStr = exchangeInfo.shopItem.item.name
      else
        exchangeItemStr = StringUtil.Key2StrFormat(Module.Shop.Config.Loc.Suffix, {
          num = exchangeInfo.curBuyNum,
          propName = exchangeInfo.shopItem.item.name
        })
      end
      fullExchangeItemStr = fullExchangeItemStr .. exchangeItemStr
      if 1 < #shopItemExchangeInfoList and idx ~= #shopItemExchangeInfoList then
        fullExchangeItemStr = fullExchangeItemStr .. "、"
      end
    end
    local confirmStr = string.format(Module.Shop.Config.Loc.ConfirmExchange, fullExchangeItemStr)
    Module.CommonTips:ShowConfirmItemsWindow(confirmStr, confirmHandle, nil, nil, nil, costIdNumList, true)
  end
end

-- Original source @ExchangeLogic.lua, lines 120-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:TryCompleteExchangeCostItemList]
ExchangeLogic.TryCompleteExchangeCostItemList = function(shopItem, curBuyNum, fOnConfirmCallback)
  logwarning("ExchangeLogic.TryCompleteExchangeCostItemList try")
  curBuyNum = setdefault(curBuyNum, 1)
  local entranceType = LogAnalysisTool.EMallExtranceType.ShopMain
  local bCanBuy, reason = Server.ShopServer:CheckShopItemBuyableWithReason(shopItem, curBuyNum, nil, nil, true)
  if reason == ECantBuyReason.NotEnoughCost and shopItem:GetExchangeType() == EShopOptType.Exchange then
    local bUnlock = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)
    if bUnlock then
      logwarning("ExchangeLogic.TryCompleteExchangeCostItemList success")
      ExchangeLogic._DoCompleteExchangeCostItemList(shopItem, curBuyNum, false, fOnConfirmCallback)
      return
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.AuctionIsLock)
    end
  else
    local bCanBuy = false
    if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      bCanBuy = ShopArenaLogic.CheckBeforeShopWithTips(shopItem, curBuyNum)
    else
      bCanBuy = ShopLogic.CheckBeforeShopWithTips(shopItem, curBuyNum)
    end
    if bCanBuy then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.GotAllEnoughExThing)
    end
  end
  logwarning("ExchangeLogic.TryCompleteExchangeCostItemList fail")
end

-- Original source @ExchangeLogic.lua, lines 148-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:_DoCompleteExchangeCostItemList]
ExchangeLogic.DoCompleteExchangeCostItemList = function(shopItem, curBuyNum, bShopWhenPurchaseSuccess, fCheapBuyBatchCallBack)
  local mapItemId2NeedNum, bNotEnough = shopItem:GetItemCostNotEnoughList(curBuyNum)
  local costItemIdList = shopItem:GetCostItemIdList()
  local exchangeCompleteCheapItemList = {}
  if bNotEnough then
    for _, itemId in ipairs(costItemIdList) do
      local needNum = mapItemId2NeedNum[itemId] or 0
      if 0 < needNum then
        local cheapBuyItem = {
          id = itemId,
          num = needNum,
          targetSlotType = ESlotType.None
        }
        table.insert(exchangeCompleteCheapItemList, cheapBuyItem)
      end
    end
    ExchangeLogic.ShowConfirmCompleteExchangeCostItems(shopItem, curBuyNum, exchangeCompleteCheapItemList, bShopWhenPurchaseSuccess, fCheapBuyBatchCallBack)
  end
end

-- Original source @ExchangeLogic.lua, lines 169-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:ShowConfirmCompleteExchangeCostItems]
ExchangeLogic.ShowConfirmCompleteExchangeCostItems = function(shopItem, curBuyNum, exchangeCompleteCheapItemList, bShopWhenPurchaseSuccess, fCheapBuyBatchCallBack)
  local windowRef

  local function refreshOrClose()
    local uiIns = getfromweak(windowRef)
    if not uiIns then
      return
    end
    local mapItemId2NeedNum, bNotEnough = shopItem:GetItemCostNotEnoughList(curBuyNum)
    if bNotEnough then
      local costItemIdList = shopItem:GetCostItemIdList()
      local newCheapItemList = {}
      for _, itemId in ipairs(costItemIdList) do
        local needNum = mapItemId2NeedNum[itemId] or 0
        if 0 < needNum then
          table.insert(newCheapItemList, {
            id = itemId,
            num = needNum,
            targetSlotType = ESlotType.None
          })
        end
      end
      uiIns:RefreshWithNewDemandList(newCheapItemList)
    else
      if bShopWhenPurchaseSuccess then
        local entranceType = LogAnalysisTool.EMallExtranceType.ShopMain
        Module.Shop:DoExchangeProp(shopItem, curBuyNum, ESlotType.None, nil, entranceType)
      end
      Facade.UIManager:CloseUI(uiIns)
    end
  end

  local function fOnConfirmBtnClick(confirmFluctuationList, uiIns)
    windowRef = makeweak(uiIns)
    ExchangeLogic.CompleteExchangeCostItems4SItem(shopItem, curBuyNum, confirmFluctuationList, function(bSuccess)
      refreshOrClose()
      if fCheapBuyBatchCallBack then
        fCheapBuyBatchCallBack(bSuccess)
      end
    end)
  end

  local init_data = {
    style = Module.ComparePrice.BuildCommonCompletionPopStyle(Module.ComparePrice.Config.CommonCompletionSysID.ShopFluctuation),
    demandItemList = exchangeCompleteCheapItemList,
    targetItem = shopItem,
    targetItemNum = curBuyNum,
    fOnConfirm = fOnConfirmBtnClick,
    sourcingConfig = {
      providerTypes = {
        Module.ComparePrice.Config.ItemAcquisitionType.Shop,
        Module.ComparePrice.Config.ItemAcquisitionType.Auction
      }
    }
  }
  Module.ComparePrice:ShowCommonCompletionPopWindow(init_data)
end

-- Original source @ExchangeLogic.lua, lines 229-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:CompleteExchangeCostItems4SItem]
ExchangeLogic.CompleteExchangeCostItems4SItem = function(shopItem, curBuyNum, exchangeCompleteCheapItemList, fCheapBuyBatchCallBack)
  Module.ComparePrice:DoCheapBuyBatch(exchangeCompleteCheapItemList, CSCheapBuyScene.CheapBuyScene_Mall, fCheapBuyBatchCallBack)
end

-- Original source @ExchangeLogic.lua, lines 238-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:DoExchangeMultiPropProcess]
ExchangeLogic.DoExchangeMultiPropProcess = function(shopItemExchangeInfoList, fCallbackIns, entranceType, bShowErrTip)
  entranceType = setdefault(entranceType, LogAnalysisTool.EMallExtranceType.Assembly)
  local bEnough, mapCostItemId2Num = ExchangeLogic.CheckEnoughExchangeMultiProp(shopItemExchangeInfoList)
  if bEnough then
    local function comfirmHandle()
      Server.ShopServer:DoExchangeMutiPropReq(shopItemExchangeInfoList, fCallbackIns, bEnough, entranceType, bShowErrTip, true)
    end
    
    local costIdNumList = {}
    for itemId, num in pairs(mapCostItemId2Num) do
      local costData = {itemId = itemId, num = num}
      table.insert(costIdNumList, costData)
    end
    ExchangeLogic._ShowConfirmDoMutiExchange(shopItemExchangeInfoList, costIdNumList, comfirmHandle)
  else
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughCostItemTip)
  end
end

-- Original source @ExchangeLogic.lua, lines 266-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:CheckEnoughExchangeMultiProp]
ExchangeLogic.CheckEnoughExchangeMultiProp = function(shopItemExchangeInfoList)
  local costItemId2Num = {}
  local bEnoughExchange = true
  for _, exchangeInfo in pairs(shopItemExchangeInfoList) do
    local shopItem = exchangeInfo.shopItem
    local exchangeNum = exchangeInfo.curBuyNum
    local costItemList = shopItem:GetCostList()
    for _, costItemNumInfo in pairs(costItemList) do
      if costItemNumInfo and costItemNumInfo.itemId and costItemNumInfo.num then
        if costItemId2Num[costItemNumInfo.itemId] then
          costItemId2Num[costItemNumInfo.itemId] = costItemId2Num[costItemNumInfo.itemId] + costItemNumInfo.num * exchangeNum
        else
          costItemId2Num[costItemNumInfo.itemId] = costItemNumInfo.num * exchangeNum
        end
      else
        logerror("ShopServer:CheckEnoughExchangeMultiProp(shopItemExchangeInfoList) costItemNumInfo not complete")
        editordump(costItemList)
      end
    end
  end
  for costItemId, num in pairs(costItemId2Num) do
    local bEnough = ShopHelperTool.GetIsItemEnough(costItemId, num)
    if not bEnough then
      bEnoughExchange = false
      break
    end
  end
  return bEnoughExchange, costItemId2Num
end

-- Original source @ExchangeLogic.lua, lines 298-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.ExchangeLogic][string:CheckMutiExchangePropEnoughSpace]
ExchangeLogic.CheckMutiExchangePropEnoughSpace = function(shopItemExchangeInfoList)
  shopItemExchangeInfoList = setdefault(shopItemExchangeInfoList, {})
  local bEnoghSpace = true
  local mapTargetSlotType2ExchangeItemInfo = {}
  for _, exchangeInfo in pairs(shopItemExchangeInfoList) do
    if exchangeInfo.targetSlotType then
      mapTargetSlotType2ExchangeItemInfo[exchangeInfo.targetSlotType] = setdefault(mapTargetSlotType2ExchangeItemInfo[exchangeInfo.targetSlotType], {})
      table.insert(mapTargetSlotType2ExchangeItemInfo[exchangeInfo.targetSlotType], exchangeInfo)
    end
  end
  return bEnoghSpace
end

return ExchangeLogic
