-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic
-- Debug sources: @MysteryExchangeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MysteryExchangeLogic = {}

-- Original source @MysteryExchangeLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic][string:DoExchangeMysteryPropProcess].<upvalue:log>
MysteryExchangeLogic.DoExchangeMysteryPropProcess = function(...)
  loginfo("[MysteryExchangeLogic] ", ...)
end

-- Original source @MysteryExchangeLogic.lua, lines 14-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic][string:DoExchangeMysteryPropProcess]
MysteryExchangeLogic.DoExchangeMysteryPropProcess__L14_51 = function(mysteryItem, fConfirmCallback)
  if MysteryShopLogic.CheckMysteryItemBeforeBuyWithTips(mysteryItem) then
    local function confirmHandle()
      MysteryShopLogic.DoMysteryShopPropProcess(mysteryItem)
      
      if fConfirmCallback then
        fConfirmCallback()
      end
    end
    
    local costItemIdNumList = mysteryItem:GetCostList()
    local needItemIdAndCount = {}
    for _, costItemNumInfo in ipairs(costItemIdNumList) do
      local itemIdNumInfo = {
        itemId = costItemNumInfo.itemId,
        num = costItemNumInfo.num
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
    log(" DoExchangePropProcess hasArchive ", hasArchive)
    if hasArchive then
      local exchangeInfo = {
        shopItem = mysteryItem,
        curBuyNum = 1,
        confirmHandle = confirmHandle
      }
      Module.Shop.Field:SetCurSelectedShopItem(nil)
      Facade.UIManager:AsyncShowUI(UIName2ID.ChangeArchiveView, nil, nil, needItemIdAndCount, exchangeInfo)
    else
      MysteryExchangeLogic._ShowConfirmDoExchange(mysteryItem, confirmHandle)
    end
  end
end

-- Original source @MysteryExchangeLogic.lua, lines 53-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic][string:_ShowConfirmDoExchange]
MysteryExchangeLogic.ShowConfirmDoExchange = function(mysteryItem, confirmHandle)
  local costItemIdNumList = mysteryItem:GetCostList()
  local itemIdNumList = {}
  for _, costItemNumInfo in ipairs(costItemIdNumList) do
    local itemIdNumInfo = {
      itemId = costItemNumInfo.itemId,
      num = costItemNumInfo.num
    }
    table.insert(itemIdNumList, itemIdNumInfo)
  end
  local shopPropName = mysteryItem.item.name
  local needShowNum = mysteryItem.tradeContentCount > 1
  if needShowNum then
    shopPropName = shopPropName .. string.format(Module.CommonWidget.Config.Loc.MultiplyStr, mysteryItem.tradeContentCount)
  end
  local confirmStr = string.format(Module.Shop.Config.Loc.ConfirmExchange, shopPropName)
  Module.CommonTips:ShowConfirmItemsWindow(confirmStr, confirmHandle, nil, nil, nil, itemIdNumList, true)
end

-- Original source @MysteryExchangeLogic.lua, lines 73-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic][string:TryCompleteMysteryExchangeCostItemList]
MysteryExchangeLogic.TryCompleteMysteryExchangeCostItemList = function(mysteryItem, fOnConfirmCallback)
  logwarning("MysteryExchangeLogic.TryCompleteMysteryExchangeCostItemList")
  local bCanBuy, reason = Server.ShopMysteryServer:CheckMysteryItemBuyableWithReason(mysteryItem)
  if reason == ECantBuyReason.NotEnoughCost then
    local bUnlock = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)
    if bUnlock then
      local function fDoComplete()
        logwarning("ExchangeLogic.TryCompleteMysteryExchangeCostItemList success")
        
        MysteryExchangeLogic._DoCompleteExchangeCostItemList(mysteryItem, false, fOnConfirmCallback)
      end
      
      local function fFinalConfirm(isChecked)
        if fDoComplete then
          fDoComplete()
        end
        if isChecked then
          Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.ShopMysteryDoubleConfirm, true)
        end
      end
      
      if mysteryItem.item and mysteryItem.item:CheckIsBind() and not Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.ShopMysteryDoubleConfirm) then
        Module.CommonTips:ShowConfirmWindow(Module.Shop.Config.Loc.MysteryBindConfirmTxt, fFinalConfirm, nil, nil, nil, nil, nil, nil, Module.Shop.Config.Loc.NeverShowTip)
      elseif fDoComplete then
        fDoComplete()
      end
      return
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.AuctionIsLock)
    end
  else
    local bCanBuy = MysteryShopLogic.CheckBeforeShopWithTips(mysteryItem)
    if bCanBuy then
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.GotAllEnoughExThing)
    end
  end
  logwarning("MysteryExchangeLogic.TryCompleteMysteryExchangeCostItemList fail")
end

-- Original source @MysteryExchangeLogic.lua, lines 111-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic][string:_DoCompleteExchangeCostItemList]
MysteryExchangeLogic.DoCompleteExchangeCostItemList = function(mysteryItem, bShopWhenPurchaseSuccess, fCheapBuyBatchCallBack)
  local mapItemId2NeedNum, bNotEnough = mysteryItem:GetItemCostNotEnoughList()
  local costItemIdList = mysteryItem:GetCostItemIdList()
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
    MysteryExchangeLogic.ShowConfirmCompleteExchangeCostItems(mysteryItem, 1, exchangeCompleteCheapItemList, bShopWhenPurchaseSuccess, fCheapBuyBatchCallBack)
  end
end

-- Original source @MysteryExchangeLogic.lua, lines 131-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic][string:ShowConfirmCompleteExchangeCostItems]
MysteryExchangeLogic.ShowConfirmCompleteExchangeCostItems = function(mysteryItem, exchangeNum, exchangeCompleteCheapItemList, bShopWhenPurchaseSuccess, fCheapBuyBatchCallBack)
  local windowRef

  local function refreshOrClose()
    local uiIns = getfromweak(windowRef)
    if not uiIns then
      return
    end
    local mapItemId2NeedNum, bNotEnough = mysteryItem:GetItemCostNotEnoughList()
    if bNotEnough then
      local costItemIdList = mysteryItem:GetCostItemIdList()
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
    elseif bShopWhenPurchaseSuccess then
      local function fConfirmCallback()
        local win = getfromweak(windowRef)
        
        if win then
          Facade.UIManager:CloseUI(win)
        end
      end
      
      Module.Shop:DoExchangeMysteryPropProcess(mysteryItem, fConfirmCallback)
    else
      Facade.UIManager:CloseUI(uiIns)
    end
  end

  local function fOnConfirmBtnClick(confirmFluctuationList, uiIns)
    windowRef = makeweak(uiIns)
    MysteryExchangeLogic.CompleteExchangeCostItems4SItem(mysteryItem, exchangeNum, confirmFluctuationList, function(bSuccess)
      refreshOrClose()
      if fCheapBuyBatchCallBack then
        fCheapBuyBatchCallBack(bSuccess)
      end
    end)
  end

  local init_data = {
    style = Module.ComparePrice.BuildCommonCompletionPopStyle(Module.ComparePrice.Config.CommonCompletionSysID.ShopFluctuation),
    demandItemList = exchangeCompleteCheapItemList,
    targetItem = mysteryItem,
    targetItemNum = exchangeNum,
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

-- Original source @MysteryExchangeLogic.lua, lines 195-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.Logic.Mystery.MysteryExchangeLogic][string:CompleteExchangeCostItems4SItem]
MysteryExchangeLogic.CompleteExchangeCostItems4SItem = function(mysteryItem, exchangeNum, exchangeCompleteCheapItemList, fCheapBuyBatchCallBack)
  Module.ComparePrice:DoCheapBuyBatch(exchangeCompleteCheapItemList, CSCheapBuyScene.CheapBuyScene_Mall, fCheapBuyBatchCallBack)
end

return MysteryExchangeLogic
