-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MarketModule.Logic.MarketLogic
-- Debug sources: @MarketLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MarketLogic = {}

-- Original source @MarketLogic.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoSomeThingProcess]
MarketLogic.DoSomeThingProcess = function(...)
end

-- Original source @MarketLogic.lua, lines 25-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowMainPanelProcess]
MarketLogic.ShowMainPanelProcess = function(subPageType)
  if not MarketLogic.MarketExternalLockedProcess() then
    return
  end
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemMarket, UIName2ID.MarketMainPanel, nil, nil, nil, subPageType)
end

-- Original source @MarketLogic.lua, lines 55-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowBuyMainProcess]
MarketLogic.ShowBuyMainProcess = function(shape, mainSubPageType, subPageType, itemId, fetchParams)
  if not MarketLogic.MarketExternalLockedProcess() then
    return
  end
  if itemId and not Server.MarketServer:CheckIsInSaleList(itemId) then
    Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.ItemCanNotBuy)
    logerror("MarketLogic.ShowBuyMainProcess PropSaleInfo is nil")
    return
  end
  Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemMarket, UIName2ID.MysticalSkinBuyMain, nil, nil, nil, shape, mainSubPageType, subPageType, itemId, fetchParams)
end

-- Original source @MarketLogic.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:OnMainPanelCreateFinished]
MarketLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Market.Field:SetMainPanel(uiIns)
end

-- Original source @MarketLogic.lua, lines 72-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:CloseMainPanelProcess]
MarketLogic.CloseMainPanelProcess = function()
end

-- Original source @MarketLogic.lua, lines 80-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:MarketExternalLockedProcess]
MarketLogic.MarketExternalLockedProcess = function()
  local marketModuleUnlockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleMarket)
  if marketModuleUnlockInfo and not marketModuleUnlockInfo.bIsUnlocked then
    Module.CommonTips:ShowSimpleTip(marketModuleUnlockInfo.unlocktips)
    return false
  end
  if not Server.MarketServer:GetMarketIsOpen() then
    Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.MarketIsNotOpenByVersion)
    return false
  end
  return true
end

-- Original source @MarketLogic.lua, lines 93-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:MarketInternalLockedProcess]
MarketLogic.MarketInternalLockedProcess = function(mysticalInsItem, bShowTips)
  if mysticalInsItem then
    bShowTips = setdefault(bShowTips, true)
    if Server.MarketServer:GetMarketItemType(mysticalInsItem.id) == EMarketSubPageType.MysticalSkin then
      local remainTime = MarketLogic.GetMysticalSkinInsUnlockRemainTime(mysticalInsItem)
      if 0 < remainTime then
        if bShowTips then
          local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(remainTime)
          if day == 0 and hour == 0 and min == 0 and 0 < sec then
            Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.SellUnlockCdSec, sec))
          elseif day == 0 and hour == 0 and 0 < min then
            Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.SellUnlockCdMin, min))
          elseif day == 0 and 0 < hour then
            Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.SellUnlockCdHour, hour))
          elseif 0 < day then
            Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.SellUnlockCdDay, day))
          end
        end
        return false
      end
    elseif Server.MarketServer:GetMarketItemType(mysticalInsItem.id) == EMarketSubPageType.MysticalPendant and MarketLogic.GetmysticalPendantInsIsBanTrade(mysticalInsItem) then
      if bShowTips then
        Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.MysticalPendantBanTradeDes)
      end
      return false
    end
  end
  return true
end

-- Original source @MarketLogic.lua, lines 125-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetMysticalInsIsSaleLocked]
MarketLogic.GetMysticalInsIsSaleLocked = function(mysticalInsItem)
  if mysticalInsItem then
    if Server.MarketServer:GetMarketItemType(mysticalInsItem.id) == EMarketSubPageType.MysticalSkin then
      return MarketLogic.GetMysticalSkinInsUnlockRemainTime(mysticalInsItem) > 0
    elseif Server.MarketServer:GetMarketItemType(mysticalInsItem.id) == EMarketSubPageType.MysticalPendant then
      return MarketLogic.GetmysticalPendantInsIsBanTrade(mysticalInsItem)
    end
  end
  return false
end

-- Original source @MarketLogic.lua, lines 136-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetMysticalSkinInsUnlockRemainTime]
MarketLogic.GetMysticalSkinInsUnlockRemainTime = function(mysticalSkinInsItem)
  local rawPropInfo = mysticalSkinInsItem:GetRawPropInfo()
  local mysticalSkinInfo = rawPropInfo and mysticalSkinInsItem.GetWeaponMysticalSkinInfoFromPropInfo(rawPropInfo) or nil
  local mysticalSkinBuyTime = mysticalSkinInfo and mysticalSkinInfo.market_buy_time or nil
  local sellAfterBuyCd = Server.MarketServer:GetSellAfterBuyCd()
  return mysticalSkinBuyTime and mysticalSkinBuyTime + sellAfterBuyCd - Facade.ClockManager:GetLocalTimestamp() or 0
end

-- Original source @MarketLogic.lua, lines 144-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetmysticalPendantInsIsBanTrade]
MarketLogic.GetmysticalPendantInsIsBanTrade = function(mysticalPendantInsItem)
  if mysticalPendantInsItem then
    if Server.MarketServer:GetMarketItemType(mysticalPendantInsItem.id) == EMarketSubPageType.MysticalPendant then
      local rawPropInfo = mysticalPendantInsItem:GetRawPropInfo()
      local mysticalPendantInfo = rawPropInfo and mysticalPendantInsItem.GetWeaponMysticalPendantInfoFromPropInfo(rawPropInfo) or nil
      local mysticalPendantBuyTime = mysticalPendantInfo and mysticalPendantInfo.market_buy_time or nil
      return 0 < mysticalPendantBuyTime
    else
      return false
    end
  else
    return false
  end
end

-- Original source @MarketLogic.lua, lines 162-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:dataPointsProcessing]
MarketLogic.dataPointsProcessing = function(dataPoints, intervalNum, bFrontAdapt, bBackAdapt)
  if dataPoints and not table.isempty(dataPoints) then
    local mergeDataPoints = {}
    for _, v in ipairs(dataPoints) do
      if mergeDataPoints[v[1]] then
        mergeDataPoints[v[1]] = mergeDataPoints[v[1]] + v[2]
      else
        mergeDataPoints[v[1]] = v[2]
      end
    end
    dataPoints = {}
    for k, v in pairs(mergeDataPoints) do
      table.insert(dataPoints, {k, v})
    end
    table.sort(dataPoints, function(a, b)
      return a[1] < b[1]
    end)
    local splitDataPoints = {}
    if #dataPoints == 1 then
      table.insert(splitDataPoints, dataPoints[1])
    else
      local priceRange = dataPoints[#dataPoints][1] - dataPoints[1][1]
      local totalCount = 0
      for _, v in ipairs(dataPoints) do
        totalCount = totalCount + v[2]
      end
      intervalNum = setdefault(intervalNum, 5)
      local realIntervalNum = priceRange < intervalNum and priceRange or intervalNum
      local interval = math.floor(priceRange / realIntervalNum)
      local curTotalCount = 0
      for i = 1, realIntervalNum do
        local price = dataPoints[1][1] + (i - 1) * interval
        local intervalCount = 0
        if i == realIntervalNum then
          for k, v in ipairs(dataPoints) do
            if price <= v[1] and v[1] <= price + interval then
              intervalCount = intervalCount + v[2]
              curTotalCount = curTotalCount + v[2]
            end
          end
          if totalCount > curTotalCount then
            intervalCount = intervalCount + (totalCount - curTotalCount)
            curTotalCount = totalCount
          end
          table.insert(splitDataPoints, {
            dataPoints[#dataPoints][1],
            intervalCount
          })
        elseif i == 1 then
          for k, v in ipairs(dataPoints) do
            if price <= v[1] and v[1] < price + interval then
              intervalCount = intervalCount + v[2]
              curTotalCount = curTotalCount + v[2]
            end
          end
          table.insert(splitDataPoints, {price, 0})
          table.insert(splitDataPoints, {
            price + interval,
            intervalCount
          })
        else
          for k, v in ipairs(dataPoints) do
            if price <= v[1] and v[1] < price + interval then
              intervalCount = intervalCount + v[2]
              curTotalCount = curTotalCount + v[2]
            end
          end
          table.insert(splitDataPoints, {
            price + interval,
            intervalCount
          })
        end
      end
    end
    local min = splitDataPoints[1][2]
    local max = splitDataPoints[1][2]
    if #splitDataPoints ~= 1 then
      min = splitDataPoints[2][2]
      max = splitDataPoints[2][2]
      for k, v in ipairs(splitDataPoints) do
        if k ~= 1 then
          min = math.min(min, v[2])
          max = math.max(max, v[2])
        end
      end
    end
    local fakeDataPointsPos = {}
    local splitPriceRange = splitDataPoints[#splitDataPoints][1] - dataPoints[1][1]
    if #splitDataPoints == 1 then
      splitDataPoints = {
        {
          0,
          splitDataPoints[1][2]
        },
        {
          splitDataPoints[1][1],
          splitDataPoints[1][2]
        }
      }
      fakeDataPointsPos = {1}
    elseif 1 < #splitDataPoints and intervalNum > splitPriceRange then
      splitDataPoints[1][2] = splitDataPoints[2][2]
      fakeDataPointsPos = {1}
    else
      splitDataPoints[1][2] = splitDataPoints[2][2]
      local newDataPointEnd = {
        2 * splitDataPoints[#splitDataPoints][1] - splitDataPoints[#splitDataPoints - 1][1],
        splitDataPoints[#splitDataPoints][2]
      }
      table.insert(splitDataPoints, newDataPointEnd)
      fakeDataPointsPos = {
        1,
        #splitDataPoints
      }
    end
    return splitDataPoints, min, max, fakeDataPointsPos
  else
    return dataPoints
  end
end

-- Original source @MarketLogic.lua, lines 288-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:dataPointsProcessingForBarChar]
MarketLogic.dataPointsProcessingForBarChar = function(dataPoints, intervalNum)
  if dataPoints and not table.isempty(dataPoints) then
    local mergeDataPoints = {}
    for _, v in ipairs(dataPoints) do
      if mergeDataPoints[v[1]] then
        mergeDataPoints[v[1]] = mergeDataPoints[v[1]] + v[2]
      else
        mergeDataPoints[v[1]] = v[2]
      end
    end
    dataPoints = {}
    for k, v in pairs(mergeDataPoints) do
      table.insert(dataPoints, {k, v})
    end
    table.sort(dataPoints, function(a, b)
      return a[1] < b[1]
    end)
    local splitDataPoints = {}
    if #dataPoints == 1 then
      table.insert(splitDataPoints, {
        dataPoints[1][1],
        dataPoints[1][2],
        dataPoints[1][1]
      })
    else
      local priceRange = dataPoints[#dataPoints][1] - dataPoints[1][1]
      local totalCount = 0
      for _, v in ipairs(dataPoints) do
        totalCount = totalCount + v[2]
      end
      intervalNum = setdefault(intervalNum, 5)
      local realIntervalNum = priceRange < intervalNum and priceRange or intervalNum
      local interval = math.floor(priceRange / realIntervalNum)
      local curTotalCount = 0
      for i = 1, realIntervalNum do
        local intervalCount = 0
        local curLeftBorder = dataPoints[1][1] + (i - 1) * interval
        local curRightBorder = dataPoints[1][1] + i * interval
        if i == realIntervalNum then
          for k, v in ipairs(dataPoints) do
            if curLeftBorder <= v[1] and curRightBorder >= v[1] then
              intervalCount = intervalCount + v[2]
              curTotalCount = curTotalCount + v[2]
            end
          end
          if totalCount > curTotalCount then
            intervalCount = intervalCount + (totalCount - curTotalCount)
            curTotalCount = totalCount
          end
          table.insert(splitDataPoints, {
            curLeftBorder,
            intervalCount,
            dataPoints[#dataPoints][1]
          })
        else
          for k, v in ipairs(dataPoints) do
            if curLeftBorder <= v[1] and curRightBorder > v[1] then
              intervalCount = intervalCount + v[2]
              curTotalCount = curTotalCount + v[2]
            end
          end
          table.insert(splitDataPoints, {
            curLeftBorder,
            intervalCount,
            curRightBorder
          })
        end
      end
    end
    local min = splitDataPoints[1][2]
    local max = splitDataPoints[1][2]
    for k, v in ipairs(splitDataPoints) do
      if k ~= 1 then
        min = math.min(min, v[2])
        max = math.max(max, v[2])
      end
    end
    return splitDataPoints, min, max
  else
    return dataPoints
  end
end

-- Original source @MarketLogic.lua, lines 360-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowBuyMandelBrickPopProcess]
MarketLogic.ShowBuyMandelBrickPopProcess = function(itemId)
  if not MarketLogic.MarketExternalLockedProcess() then
    return
  end
  if itemId then
    local function onUILoaded(ui)
      ui:FetchSaleData()
    end
    
    if Server.MarketServer:CheckIsInSaleList(itemId) then
      Facade.UIManager:AsyncShowUI(UIName2ID.MandelBrickBuy, onUILoaded, nil, itemId)
    else
      Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.ItemCanNotBuy)
      logerror("MarketLogic.ShowBuyMandelBrickPopProcess PropSaleInfo is nil")
    end
  end
end

-- Original source @MarketLogic.lua, lines 377-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowSellMandelBrickPopProcess]
MarketLogic.ShowSellMandelBrickPopProcess = function(itemId)
  if not MarketLogic.MarketExternalLockedProcess() then
    return
  end
  if itemId then
    local function onUILoaded(ui)
      ui:FetchSaleData()
    end
    
    if Server.MarketServer:CheckIsInSaleList(itemId) then
      Facade.UIManager:AsyncShowUI(UIName2ID.MandelBrickSell, onUILoaded, nil, itemId)
    else
      Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.ItemCanNotSell)
      logerror("MarketLogic.ShowSellMandelBrickPopProcess PropSaleInfo is nil")
    end
  end
end

-- Original source @MarketLogic.lua, lines 394-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowBuyMysticalSkinPopProcess]
MarketLogic.ShowBuyMysticalSkinPopProcess = function(subPageType, itemId, fetchParams)
  return MarketLogic.ShowBuyMainProcess(EMysticalSkinBuyMainShape.OnSaleOnly, EMysticalSkinBuyMainSubPageType.OnSale, subPageType, itemId, fetchParams)
end

-- Original source @MarketLogic.lua, lines 399-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowSellMysticalSkinSellPageProcess]
MarketLogic.ShowSellMysticalSkinSellPageProcess = function(itemId)
  if not MarketLogic.MarketExternalLockedProcess() then
    return
  end
  if itemId then
    local function onUILoaded(ui)
      ui:FetchSaleData()
    end
    
    if Server.MarketServer:CheckIsInSaleList(itemId) then
      Facade.UIManager:AsyncShowUI(UIName2ID.MysticalSkinSell, onUILoaded, nil, itemId)
    else
      Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.ItemCanNotSell)
      logerror("MarketLogic.ShowSellMysticalSkinSellPageProcess PropSaleInfo is nil")
    end
  end
end

-- Original source @MarketLogic.lua, lines 416-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowSellMysticalSkinPopProcess]
MarketLogic.ShowSellMysticalSkinPopProcess = function(mysticalSkinInsItem)
  if not MarketLogic.MarketExternalLockedProcess() then
    return
  end
  if not MarketLogic.MarketInternalLockedProcess(mysticalSkinInsItem) then
    return
  end

  local function ProcessSell(mysticalSkinInsItem)
    if mysticalSkinInsItem and mysticalSkinInsItem.id then
      if Server.MarketServer:CheckIsInSaleList(mysticalSkinInsItem.id) then
        local function onConfirmSell(bIsChecked)
          if mysticalSkinInsItem then
            if MarketLogic.TryInterceptWhenMarketClosed() then
              return
            end
            
            local function onUILoaded(ui)
              ui:FetchSaleData()
            end
            
            Facade.UIManager:AsyncShowUI(UIName2ID.MysticalSkinConfirmSell, onUILoaded, nil, mysticalSkinInsItem)
          end
        end
        
        if Module.Market.Field:GetbShowRemoveSkinPop() then
          local function fLoadFinCallback(uiIns)
          end
          
          local text = Module.Market.Config.Loc.MysticalSkinNeedBeRemoved
          if Server.MarketServer:GetMarketItemType(mysticalSkinInsItem.id) == EMarketSubPageType.MysticalSkin then
            text = Module.Market.Config.Loc.MysticalSkinNeedBeRemoved
          elseif Server.MarketServer:GetMarketItemType(mysticalSkinInsItem.id) == EMarketSubPageType.MysticalPendant then
            text = Module.Market.Config.Loc.MysticalPendantNeedBeRemoved
          end
          local confirmText = Module.Market.Config.Loc.Confirm
          local cancelText = Module.Market.Config.Loc.Cancel
          Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, fLoadFinCallback, nil, text, noticeText, onConfirmSell, onCancel, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, nil, ignoreGc)
          Module.Market.Field:SetbShowRemoveSkinPop(false)
        else
          onConfirmSell()
        end
      else
        Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.ItemCanNotSell)
        logerror("MarketLogic.ShowSellMysticalSkinPopProcess PropSaleInfo is nil")
      end
    end
  end

  if ItemHelperTool.IsMysticalPendant(mysticalSkinInsItem.id) then
    if Server.CollectionServer:GetSuitPendantNum(mysticalSkinInsItem.id) == 1 and Server.CollectionServer:GetSuitPendantActived(mysticalSkinInsItem.id) then
      local name = mysticalSkinInsItem.name
      local customName = mysticalSkinInsItem.rawPropInfo.mystical_pendant_data.custom_name
      if customName ~= "" then
        name = customName
      end
      local str = string.format(MarketConfig.Loc.BrokenPendantHallConfirm, name)
      Module.CommonTips:ShowConfirmWindow(str, function()
        ProcessSell(mysticalSkinInsItem)
      end, function()
      end, Module.Collection.Config.Loc.Cancel, Module.Collection.Config.Loc.Confirm, nil, nil, nil, nil, nil, true)
    else
      ProcessSell(mysticalSkinInsItem)
    end
  else
    ProcessSell(mysticalSkinInsItem)
  end
end

-- Original source @MarketLogic.lua, lines 490-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ShowRecordDetailPopProcess]
MarketLogic.ShowRecordDetailPopProcess = function(curSubPageType)
  local function onUILoaded(ui)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.MarketPurchaseRecordDetail, onUILoaded, nil, curSubPageType)
end

-- Original source @MarketLogic.lua, lines 497-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:checkSaleListToBuy]
MarketLogic.checkSaleListToBuy = function(saleList, buyNum)
  if saleList and not table.isempty(saleList) and buyNum then
    local props = {}
    local numInProps = 0
    local saleListsNum = 0
    local totalPrice = 0
    for index, value in ipairs(saleList) do
      numInProps = numInProps + value.prop.num
      saleListsNum = saleListsNum + 1
      if buyNum <= numInProps then
        local data = {}
        data[1] = value
        data[2] = buyNum - numInProps + value.prop.num
        props[index] = data
        totalPrice = totalPrice + value.price * (buyNum - numInProps + value.prop.num)
        break
      else
        local data = {}
        data[1] = value
        data[2] = value.prop.num
        props[index] = data
        totalPrice = totalPrice + value.price * value.prop.num
      end
    end
    return props, totalPrice
  end
end

-- Original source @MarketLogic.lua, lines 526-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoMultiPriceBuyProcess]
MarketLogic.DoMultiPriceBuyProcess = function(saleInfo, buyNum, preProps, preTotalPrice, fCallback)
  loginfo("MarketLogic.DoMultiPriceBuyProcess")

  local function DoMultiPriceBuyCallback()
    local latestSaleList = {}
    if saleInfo and saleInfo.sale_lists and saleInfo.prop_id then
      latestSaleList = saleInfo and saleInfo.sale_lists or {}
      
      local function ASCSort(a, b)
        return a.price < b.price
      end
      
      table.insertionSort(latestSaleList, ASCSort)
      local props
      if preProps and preTotalPrice then
        props = {}
        local latestSaleNum = {}
        for key, value in pairs(latestSaleList) do
          latestSaleNum[key] = latestSaleNum[key] or {}
          latestSaleNum[key].price = value.price
          latestSaleNum[key].prop = latestSaleNum[key].prop or {}
          latestSaleNum[key].prop.num = value.prop.num
        end
        local buyNumForCount = {}
        for key, value in pairs(preProps) do
          local curPropNum = value[2]
          local curPropPrice = value[1].price
          for k, v in pairs(latestSaleNum) do
            if curPropNum == 0 then
              break
            end
            if v.prop.num ~= 0 and curPropPrice >= v.price then
              if curPropNum >= v.prop.num then
                buyNumForCount[k] = buyNumForCount[k] or 0
                buyNumForCount[k] = buyNumForCount[k] + v.prop.num
                curPropNum = curPropNum - v.prop.num
                v.prop.num = 0
              else
                buyNumForCount[k] = buyNumForCount[k] or 0
                buyNumForCount[k] = buyNumForCount[k] + curPropNum
                v.prop.num = v.prop.num - curPropNum
                break
              end
            end
          end
        end
        for key, value in pairs(latestSaleList) do
          if buyNumForCount[key] and 0 < buyNumForCount[key] then
            local data = {}
            data[1] = value
            data[2] = buyNumForCount[key]
            table.insert(props, data)
          end
        end
      else
        local totalPrice
        props, totalPrice = MarketLogic.checkSaleListToBuy(latestSaleList, buyNum)
        if #props == 0 then
          local itemInfo = ItemConfigTool.GetItemConfigById(saleInfo.prop_id)
          Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.ItemHasBeenSoldOut, itemInfo.Name))
          return
        else
          local currencyNum = Module.Currency:GetNumByItemId(props[1][1].buy_currency_id)
          if totalPrice > currencyNum then
            ShopHelperTool.ShowNotEnoughTipByCurrencyId(props[1][1].buy_currency_id)
            return
          end
        end
      end
      Server.MarketServer:DoMultiPriceBuyReq(props, buyNum, preProps, preTotalPrice, fCallback)
    end
  end

  if saleInfo and saleInfo.prop_id then
    Server.MarketServer:FetchSaleList(saleInfo.prop_id, nil, DoMultiPriceBuyCallback)
  end
end

-- Original source @MarketLogic.lua, lines 603-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoPreorderBuyProcess]
MarketLogic.DoPreorderBuyProcess = function(saleInfo, buyNum, buyPrice, bSpecialPrice)
  loginfo("MarketLogic.DoPreorderBuyProcess")
  if saleInfo then
    local saleList = saleInfo and saleInfo.sale_lists or {}
    local itemInfo = ItemConfigTool.GetItemConfigById(saleInfo.prop_id)
    if #saleList == 0 then
      Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.ItemHasBeenSoldOut, itemInfo and itemInfo.Name and itemInfo.Name or ""))
      return
    end
    local buyPrice = buyPrice or saleInfo.average_price
    if buyPrice and buyNum then
      local totalPrice = buyPrice * buyNum
      local currencyNum = Module.Currency:GetNumByItemId(saleInfo.buy_currency_id)
      if totalPrice > currencyNum then
        ShopHelperTool.ShowNotEnoughTipByCurrencyId(saleInfo.buy_currency_id)
        return
      end
      
      local function onConfirmSell()
        Server.MarketServer:DoPreorderBuyReq(saleInfo.prop_id, buyNum, buyPrice, bSpecialPrice)
      end
      
      local function fLoadFinCallback(uiIns)
      end
      
      local currencyId = Module.Currency:ConvertCurrencyIdByItemId(saleInfo.buy_currency_id)
      local currencyIcon = Module.Currency:GetRichTxtImgId(currencyId)
      local text = string.format(MarketConfig.Loc.MandelBrickBuyConfirm, buyNum, itemInfo and itemInfo.Name and itemInfo.Name or "", string.format(Module.Market.Config.Loc.CurrencyNum, 52, 52, currencyIcon, MathUtil.GetNumberFormatStr(buyNum * buyPrice + 1.0E-5)), 24)
      Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, fLoadFinCallback, nil, text, noticeText, onConfirmSell, onCancel, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, nil, ignoreGc)
    else
      logwarning("MarketLogic.DoPreorderBuyProcess buyPrice or buyNum is nil saleInfo.average_price = ", saleInfo.average_price)
    end
  else
    logwarning("MarketLogic.DoPreorderBuyProcess saleInfo is nil")
  end
end

-- Original source @MarketLogic.lua, lines 641-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoPreorderCancelProcess]
MarketLogic.DoPreorderCancelProcess = function(itemIds)
  loginfo("MarketLogic.DoPreorderCancelProcess")
  if not itemIds then
    return
  end
  if table.isempty(itemIds) then
    logwarning("MarketLogic.DoPreorderCancelProcess itemIds is empty")
    return
  end

  local function onConfirmSell()
    Server.MarketServer:CancelPreorderReq(itemIds)
  end

  local function fLoadFinCallback(uiIns)
  end

  local text = MarketConfig.Loc.ManderBrickPreorderCancelConfirm
  Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, fLoadFinCallback, nil, text, noticeText, onConfirmSell, onCancel, cancelText, confirmText, confirmSound, cancelSound, stateInGuide, nil, ignoreGc)
end

-- Original source @MarketLogic.lua, lines 661-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoSellMandelBrickProcess]
MarketLogic.DoSellMandelBrickProcess = function(itemId, sellNum, sellSinglePrice, duration, portion)
  loginfo("MarketLogic.DoSellMandelBrickProcess")
  local props = {}
  local prop = {
    id = itemId,
    num = sellNum,
    bind_type = 1
  }
  table.insert(props, prop)
  if not table.isempty(props) then
    Server.MarketServer:DoSellMandelBrickReq(props, sellNum, sellSinglePrice, duration, portion)
  end
end

-- Original source @MarketLogic.lua, lines 675-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoBuyMysticalSkinProcess]
MarketLogic.DoBuyMysticalSkinProcess = function(cellInfo, buyNum)
  loginfo("MarketLogic.DoBuyMysticalSkinProcess")
  Server.MarketServer:DoBuyMysticalSkinReq(cellInfo, buyNum)
end

-- Original source @MarketLogic.lua, lines 680-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoSellMysticalSkinProcess]
MarketLogic.DoSellMysticalSkinProcess = function(propInfo, sellNum, sellSinglePrice, duration, portion)
  loginfo("MarketLogic.DoSellMysticalSkinProcess")
  local props = {}
  table.insert(props, propInfo)
  if not table.isempty(props) then
    Server.MarketServer:DoSellMysticalSkinReq(props, sellNum, sellSinglePrice, duration, portion)
  end
end

-- Original source @MarketLogic.lua, lines 689-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:DoBuyMeleeWeaponProcess]
MarketLogic.DoBuyMeleeWeaponProcess = function(cellInfo, buyNum)
  loginfo("MarketLogic.DoBuyMeleeWeaponProcess")
  if not (cellInfo and cellInfo.prop) or not cellInfo.prop.id then
    return
  end
  local ownNumber = MarketLogic.GetMarketItemNumById(cellInfo.prop.id)
  if 0 < ownNumber then
    Module.CommonTips:ShowSimpleTip(Module.Market.Config.Loc.HasOwnTheSameMeleeWeapon)
    return
  end
  local sellingList = Server.MarketServer:GetMeleeWeaponSellingList()
  for _, order in ipairs(sellingList) do
    if order and order.prop and order.prop.id == cellInfo.prop.id then
      Module.CommonTips:ShowSimpleTip(Module.Market.Config.Loc.HasOwnTheSameMeleeWeapon)
      return
    end
  end
  Server.MarketServer:DoBuyMysticalSkinReq(cellInfo, buyNum)
end

-- Original source @MarketLogic.lua, lines 709-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ClassifyAndSortSaleLists]
MarketLogic.ClassifyAndSortSaleLists = function(mysticalSkinSaleList)
  loginfo("MarketLogic.ClassifyAndSortSaleLists")
  local saleListsCategories = {}
  local marketTabInfo = Module.Market.Field:GetMarketTabInfo()
  for _, qualitySubTabInfo in ipairs(marketTabInfo[EMarketSubPageType.MysticalSkin].subTabList[2].subTabContentList) do
    if qualitySubTabInfo.subTabContentId ~= 100 then
      saleListsCategories[qualitySubTabInfo.subTabContentTypes[1]] = {}
      for _, seasonSubTabInfo in ipairs(marketTabInfo[EMarketSubPageType.MysticalSkin].subTabList[1].subTabContentList) do
        if seasonSubTabInfo.subTabContentId ~= 100 then
          saleListsCategories[qualitySubTabInfo.subTabContentTypes[1]][seasonSubTabInfo.subTabContentTypes[1]] = {}
          for _, weaponSubTabInfo in ipairs(marketTabInfo[EMarketSubPageType.MysticalSkin].subTabList[3].subTabContentList) do
            if weaponSubTabInfo.subTabContentId ~= 100 then
              saleListsCategories[qualitySubTabInfo.subTabContentTypes[1]][seasonSubTabInfo.subTabContentTypes[1]][weaponSubTabInfo.subTabContentTypes[1]] = {}
            end
          end
        end
      end
    end
  end
  if mysticalSkinSaleList and not table.isempty(mysticalSkinSaleList) then
    for itemId, saleList in pairs(mysticalSkinSaleList) do
      if Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalSkin then
        local qualityCategory = ItemHelperTool.GetQualityTypeById(itemId)
        local seasonCategories = Server.MarketServer:GetPropSaleInfo(itemId) and Server.MarketServer:GetPropSaleInfo(itemId).season
        local weaponCategory = ItemHelperTool.GetSubTypeById(itemId)
        if qualityCategory and seasonCategories and weaponCategory and saleListsCategories[qualityCategory] and saleListsCategories[qualityCategory][seasonCategories] and saleListsCategories[qualityCategory][seasonCategories][weaponCategory] then
          table.insert(saleListsCategories[qualityCategory][seasonCategories][weaponCategory], {
            [itemId] = saleList
          })
        end
      end
    end
  end
  local finalSaleLists = {}
  for _, qualitySubTabInfo in ipairs(marketTabInfo[EMarketSubPageType.MysticalSkin].subTabList[2].subTabContentList) do
    if qualitySubTabInfo.subTabContentId ~= 100 then
      local qualitySaleLists = {}
      local qualityCategory = saleListsCategories[qualitySubTabInfo.subTabContentTypes[1]]
      for _, seasonSubTabInfo in ipairs(marketTabInfo[EMarketSubPageType.MysticalSkin].subTabList[1].subTabContentList) do
        if seasonSubTabInfo.subTabContentId ~= 100 then
          local seasonSaleLists = {}
          local seasonCategories = qualityCategory[seasonSubTabInfo.subTabContentTypes[1]]
          for _, weaponSubTabInfo in ipairs(marketTabInfo[EMarketSubPageType.MysticalSkin].subTabList[3].subTabContentList) do
            if weaponSubTabInfo.subTabContentId ~= 100 then
              local weaponSaleLists = {}
              local curSaleLists = seasonCategories[weaponSubTabInfo.subTabContentTypes[1]]
              if curSaleLists then
                for _, saleList in ipairs(curSaleLists) do
                  table.insert(weaponSaleLists, saleList)
                end
              end
              table.insert(seasonSaleLists, weaponSaleLists)
            end
          end
          table.insert(qualitySaleLists, seasonSaleLists)
        end
      end
      table.insert(finalSaleLists, qualitySaleLists)
    end
  end
  return finalSaleLists
end

-- Original source @MarketLogic.lua, lines 816-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetSeasonCategories]
MarketLogic.GetSeasonCategories = function(selectedSeasons)
  loginfo("MarketLogic.GetSeasonCategories")
  local seasonsCategories = selectedSeasons
  return seasonsCategories
end

-- Original source @MarketLogic.lua, lines 822-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetOwnedCategories]
MarketLogic.GetOwnedCategories = function(selectedOwnedIds)
  loginfo("MarketLogic.GetOwnedCategories")
  local ownedCategories = selectedOwnedIds
  return ownedCategories
end

-- Original source @MarketLogic.lua, lines 828-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetUnOwnedCategories]
MarketLogic.GetUnOwnedCategories = function(selectedUnOwnedIds)
  loginfo("MarketLogic.GetUnOwnedCategories")
  local unOwnedCategories = selectedUnOwnedIds
  return unOwnedCategories
end

-- Original source @MarketLogic.lua, lines 834-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetGradeCategories]
MarketLogic.GetGradeCategories = function(selectedGradeIds)
  loginfo("MarketLogic.GetGradeCategories")
  local gradeCategories = selectedGradeIds
  return gradeCategories
end

-- Original source @MarketLogic.lua, lines 851-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetWeaponCategories]
MarketLogic.GetWeaponCategories = function(selectedWeaponIds)
  loginfo("MarketLogic.GetWeaponCategories")
  local weaponCategories = {}
  if not table.isempty(selectedWeaponIds) then
    for _, categoryId in pairs(selectedWeaponIds) do
      for k, v in pairs(ItemConfig.EWeaponItemType) do
        if v == categoryId then
          table.insert(weaponCategories, v)
        end
      end
    end
  end
  return weaponCategories
end

-- Original source @MarketLogic.lua, lines 866-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:MysticalSkinHomepageScreeningProcess]
MarketLogic.MysticalSkinHomepageScreeningProcess = function(curSubPageType, seasonCategories, ownedCategories, unOwnedCategories, gradeCategories, weaponCategories, screeningResultCallback)
  loginfo("MarketLogic.MysticalSkinHomepageScreeningProcess")
  local itemIds = MarketLogic.GetCategorybEligibleItemIds(curSubPageType, seasonCategories, ownedCategories, unOwnedCategories, gradeCategories, weaponCategories)
  if not table.isempty(itemIds) then
    Server.MarketServer:FetchTypeList(itemIds)
  else
    Module.CommonTips:ShowSimpleTip(Module.Market.Config.Loc.ScreeningNoResult)
  end
  if screeningResultCallback then
    screeningResultCallback(itemIds)
  end
end

-- Original source @MarketLogic.lua, lines 879-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetCategorybEligibleItemIds]
MarketLogic.GetCategorybEligibleItemIds = function(curSubPageType, seasonCategories, ownedCategories, unOwnedCategories, gradeCategories, weaponCategories)
  loginfo("MarketLogic.GetCategorybEligibleItemIds")
  local itemIds = {}
  local itemSaleList = {}
  if curSubPageType == EMarketSubPageType.MysticalSkin then
    itemSaleList = Server.MarketServer:GetMysticalSkinSaleList()
  elseif curSubPageType == EMarketSubPageType.MysticalPendant then
    itemSaleList = Server.MarketServer:GetMysticalPendantSaleList()
  end
  if not table.isempty(itemSaleList) then
    for id, saleInfo in pairs(itemSaleList) do
      if MarketLogic.JudgeSeasonCategorybEligible(id, seasonCategories) and MarketLogic.JudgeOwnedCategorybEligible(id, ownedCategories, unOwnedCategories) and MarketLogic.JudgeGradeCategorybEligible(id, gradeCategories) and MarketLogic.JudgeWeaponCategorybEligible(id, weaponCategories) then
        table.insert(itemIds, id)
      end
    end
  end
  return itemIds
end

-- Original source @MarketLogic.lua, lines 901-918.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgeSeasonCategorybEligible]
MarketLogic.JudgeSeasonCategorybEligible = function(itemId, seasonCategories)
  loginfo("MarketLogic.JudgeSeasonCategorybEligible")
  if not table.isempty(seasonCategories) then
    local saleInfo = Server.MarketServer:GetPropSaleInfo(itemId)
    for k, v in ipairs(seasonCategories) do
      if v == 0 then
        return true
      elseif saleInfo and saleInfo.season and saleInfo.season == v then
        return true
      end
    end
    return false
  else
    return true
  end
end

-- Original source @MarketLogic.lua, lines 920-943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgeOwnedCategorybEligible]
MarketLogic.JudgeOwnedCategorybEligible = function(itemId, ownedCategories, unOwnedCategories)
  loginfo("MarketLogic.JudgeOwnedCategorybEligible")
  if table.isempty(ownedCategories) and table.isempty(unOwnedCategories) then
    return true
  elseif table.isempty(ownedCategories) and not table.isempty(unOwnedCategories) then
    local bEligible = false
    if Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalSkin then
      bEligible = not Server.CollectionServer:IsOwnedWeaponSkin(itemId)
    elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalPendant then
      bEligible = not Server.CollectionServer:IsOwnedHanging(itemId)
    end
    return bEligible
  elseif not table.isempty(ownedCategories) and table.isempty(unOwnedCategories) then
    local bEligible = false
    if Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalSkin then
      bEligible = Server.CollectionServer:IsOwnedWeaponSkin(itemId)
    elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalPendant then
      bEligible = Server.CollectionServer:IsOwnedHanging(itemId)
    end
    return bEligible
  else
    return true
  end
end

-- Original source @MarketLogic.lua, lines 945-981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgeGradeCategorybEligible]
MarketLogic.JudgeGradeCategorybEligible = function(itemId, gradeCategories)
  loginfo("MarketLogic.JudgeGradeCategorybEligible")
  if not table.isempty(gradeCategories) then
    local bEligible = false
    local quality
    if Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalSkin then
      quality = ItemHelperTool.GetQualityTypeById(itemId)
    elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalPendant then
      quality = ItemConfigTool.GetItemQuality(itemId)
    end
    if not table.isempty(gradeCategories) then
      for k, v in pairs(gradeCategories) do
        if v > MarketConfig.MysticalPendantHiddenEdtTypeValue then
          local bHiddenEdt = ItemHelperTool.GetQualityTypeById(itemId) == ItemDetailConfig.MysticalPendantPlusId
          bEligible = v - MarketConfig.MysticalPendantHiddenEdtTypeValue == quality and bHiddenEdt
          if bEligible then
            break
          end
        elseif v > MarketConfig.MysticalPendantUnHiddenEdtTypeValue then
          local bUnHiddenEdt = ItemHelperTool.GetQualityTypeById(itemId) ~= ItemDetailConfig.MysticalPendantPlusId
          bEligible = v - MarketConfig.MysticalPendantUnHiddenEdtTypeValue == quality and bUnHiddenEdt
          if bEligible then
            break
          end
        else
          bEligible = v == quality
          if bEligible then
            break
          end
        end
      end
    end
    return bEligible
  else
    return true
  end
end

-- Original source @MarketLogic.lua, lines 983-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgeWeaponCategorybEligible]
MarketLogic.JudgeWeaponCategorybEligible = function(itemId, weaponCategories)
  loginfo("MarketLogic.JudgeWeaponCategorybEligible")
  if not table.isempty(weaponCategories) then
    local bEligible = false
    local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
    if itemMainType and itemMainType == EItemType.WeaponSkin then
      local weaponCategory = ItemHelperTool.GetSubTypeById(itemId)
      if not table.isempty(weaponCategories) then
        for k, v in pairs(weaponCategories) do
          if v == weaponCategory then
            bEligible = true
            break
          end
        end
      end
    end
    return bEligible
  else
    return true
  end
end

-- Original source @MarketLogic.lua, lines 1005-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:MysticalSkinPurchaseScreeningProcess]
MarketLogic.MysticalSkinPurchaseScreeningProcess = function(saleLists, screeningParams)
  loginfo("MarketLogic.MysticalSkinPurchaseScreeningProcess")
  local finalSaleLists = {}
  if saleLists and not table.isempty(saleLists) then
    for _, saleList in ipairs(saleLists) do
      if MarketLogic.JudgeRaritybEligible(saleList, screeningParams) and MarketLogic.JudgeWearbEligible(saleList, screeningParams) and MarketLogic.JudgePricebEligible(saleList, screeningParams) then
        table.insert(finalSaleLists, saleList)
      end
    end
  end
  return finalSaleLists
end

-- Original source @MarketLogic.lua, lines 1022-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgeRaritybEligible]
MarketLogic.JudgeRaritybEligible = function(saleList, screeningParams)
  loginfo("MarketLogic.JudgeRaritybEligible")
  if Server.MarketServer:GetMarketItemType(saleList.prop.id) == EMarketSubPageType.MysticalSkin and ItemHelperTool.GetQualityTypeById(saleList.prop.id) < ItemConfig.EWeaponSkinQualityType.Orange then
    return true
  end
  return table.contains(screeningParams.rarityIds, saleList.prop.mystical_skin_data.rarity)
end

-- Original source @MarketLogic.lua, lines 1030-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgeWearbEligible]
MarketLogic.JudgeWearbEligible = function(saleList, screeningParams)
  loginfo("MarketLogic.JudgeWearbEligible")
  return saleList.prop.mystical_skin_data.wear / ItemConfigTool.GetMysticalWearRate() >= screeningParams.minWear and saleList.prop.mystical_skin_data.wear / ItemConfigTool.GetMysticalWearRate() <= screeningParams.maxWear
end

-- Original source @MarketLogic.lua, lines 1035-1038.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgePricebEligible]
MarketLogic.JudgePricebEligible = function(saleList, screeningParams)
  loginfo("MarketLogic.JudgePricebEligible")
  return screeningParams.minPrice <= saleList.price and saleList.price <= screeningParams.maxPrice
end

-- Original source @MarketLogic.lua, lines 1040-1086.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:OffSelfOrder]
MarketLogic.OffSelfOrder = function(order)
  loginfo("MarketLogic.OffSelfOrder")
  if order and order.state and order.prop then
    local orderId = order.order_id
    local offShelfCd = Server.MarketServer:GetOffShelfCd()
    if order.sale_begin_time and order.sale_begin_time + offShelfCd > Facade.ClockManager:GetLocalTimestamp() then
      local remainTime = order.sale_begin_time + offShelfCd - Facade.ClockManager:GetLocalTimestamp()
      local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(remainTime)
      if day == 0 and hour == 0 and min == 0 and 0 < sec then
        Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.OffShelfIsCdSec, sec))
      elseif day == 0 and hour == 0 and 0 < min then
        Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.OffShelfIsCdMin, min))
      elseif day == 0 and 0 < hour then
        Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.offShelfIsCdHour, hour))
      elseif 0 < day then
        Module.CommonTips:ShowSimpleTip(string.format(MarketConfig.Loc.offShelfIsCdDay, day))
      end
      return
    end
    if order.state == OrderState.OrderRacked then
      local itemInfo = ItemConfigTool.GetItemConfigById(order.prop.id)
      local itemName = itemInfo.Name
      local title = MarketConfig.Loc.PullOffWindowTitle
      local text = string.format(MarketConfig.Loc.PullOffWindowText, itemName)
      local cancelTxt = MarketConfig.Loc.PullOffCancel
      local confirmTxt = MarketConfig.Loc.PullOffConfirm
      local confirmSound = DFMAudioRes.UIAHOffShelfConfirm
      
      local function confirmHandle(num)
        num = num or 1
        if order.order_id ~= orderId then
          Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.OrderHasChanged)
          return
        end
        Server.MarketServer:DoPullOffGoodReq(order, order.prop.num)
      end
      
      Module.CommonTips:ShowConfirmWindow(text, confirmHandle, nil, cancelTxt, confirmTxt, confirmSound)
      return
    end
    Server.MarketServer:DoPullOffGoodReq(order, order.prop.num)
  end
end

-- Original source @MarketLogic.lua, lines 1088-1095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:SetItemViewSize]
MarketLogic.SetItemViewSize = function(wtShopItemTemplate, x, y)
  loginfo("MarketLogic.SetItemViewSize")
  local sizeBox = wtShopItemTemplate:Wnd("PlatformSizeBox_pc", UIWidgetBase)
  if sizeBox and x and y then
    sizeBox:SetWidthOverride(x)
    sizeBox:SetHeightOverride(y)
  end
end

-- Original source @MarketLogic.lua, lines 1097-1099.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:JudgeMarketIsOpen]
MarketLogic.JudgeMarketIsOpen = function()
  return Server.MarketServer:JudgeMarketIsOpen()
end

-- Original source @MarketLogic.lua, lines 1103-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:TryInterceptWhenMarketClosed]
MarketLogic.TryInterceptWhenMarketClosed = function()
  if not MarketLogic.JudgeMarketIsOpen() then
    Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.MarketIsNotOpen)
    return true
  end
  return false
end

-- Original source @MarketLogic.lua, lines 1111-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetMarketOpenTimePeriods]
MarketLogic.GetMarketOpenTimePeriods = function()
  return Server.MarketServer:GetMarketOpenTimePeriods()
end

-- Original source @MarketLogic.lua, lines 1116-1118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:getSpecificTimestampBySeconds]
MarketLogic.getSpecificTimestampBySeconds = function(seconds)
  return Server.MarketServer:_GetSpecificTimestampBySeconds(seconds)
end

-- Original source @MarketLogic.lua, lines 1121-1130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetOrderUnlockedState]
MarketLogic.GetOrderUnlockedState = function(orderInfo, itemWidget)
  if orderInfo then
    if MarketLogic.GetOrderUnlockRemainTime(orderInfo, itemWidget) >= 0 then
      return false
    else
      return true
    end
  end
  return true
end

-- Original source @MarketLogic.lua, lines 1133-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetOrderExpiredState]
MarketLogic.GetOrderExpiredState = function(orderInfo)
  if orderInfo then
    if MarketLogic.GetOrderExpiredRemainTime(orderInfo) >= 0 then
      return false
    else
      return true
    end
  end
  return false
end

-- Original source @MarketLogic.lua, lines 1145-1157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetOrderRollBuyState]
MarketLogic.GetOrderRollBuyState = function(orderInfo)
  if orderInfo and Server.MarketServer:GetOrderRollingStartTime(orderInfo) then
    if Facade.ClockManager:GetLocalTimestamp() - Server.MarketServer:GetOrderRollingStartTime(orderInfo) > Server.MarketServer:GetMaxRollWaitTime() then
      Server.MarketServer:RemoveRollingOrder(orderInfo)
      Module.CommonTips:ShowSimpleTip(MarketConfig.Loc.RollBuyFailed)
      return false
    end
    return true
  end
  return false
end

-- Original source @MarketLogic.lua, lines 1160-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetOrderRollFailedState]
MarketLogic.GetOrderRollFailedState = function(orderInfo)
  if orderInfo then
    return Server.MarketServer:GetOrderIsRollFailed(orderInfo)
  end
  return false
end

-- Original source @MarketLogic.lua, lines 1167-1181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetOrderUnlockRemainTime]
MarketLogic.GetOrderUnlockRemainTime = function(orderInfo, itemWidget)
  if orderInfo then
    if orderInfo.valid_time then
      local curTime = Facade.ClockManager:GetLocalTimestamp()
      local unlockTime = orderInfo.valid_time
      return unlockTime - curTime
    else
      logerror("MarketLogic.GetOrderUnlockRemainTime valid_time is not exist")
    end
  end
  if itemWidget then
    itemWidget:ReleaseTimer()
  end
  return 1
end

-- Original source @MarketLogic.lua, lines 1183-1194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetOrderExpiredRemainTime]
MarketLogic.GetOrderExpiredRemainTime = function(orderInfo)
  if orderInfo then
    if orderInfo.expire_time then
      local curTime = Facade.ClockManager:GetLocalTimestamp()
      local expireTime = orderInfo.expire_time
      return expireTime - curTime
    else
      logerror("MarketLogic.GetOrderExpiredRemainTime expire_time is not exist")
    end
  end
  return -1
end

-- Original source @MarketLogic.lua, lines 1196-1226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:OpenMysticalSkinModelView]
MarketLogic.OpenMysticalSkinModelView = function(itemId, propInfo)
  if itemId then
    local item = ItemBase:NewIns(itemId)
    if Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalSkin or Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MeleeWeapon then
      if propInfo then
        item = MarketLogic.CreateMysticalSkinItem(nil, propInfo)
      else
        item = MarketLogic.CreateMysticalSkinItem(itemId) or Server.CollectionServer:GetWeaponSkinIfExists(itemId) or Server.CollectionServer:GetCollectionItemById(itemId) or item
      end
      Module.Collection:ShowWeaponSkinDetailPage(item, nil, nil, nil, UIName2ID.MysticalSkinBuyMain)
    elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalPendant then
      if propInfo then
        item = MarketLogic.CreateMysticalSkinItem(nil, propInfo)
      else
        item = MarketLogic.CreateMysticalSkinItem(itemId) or Server.CollectionServer:GetHangingIfOwned(itemId) or Server.CollectionServer:GetCollectionItemById(itemId) or item
      end
      Module.Collection:ShowHangingDetailPage(item)
    end
  elseif propInfo then
    local item = MarketLogic.CreateMysticalSkinItem(nil, propInfo) or ItemBase:NewIns(propInfo.id)
    if Server.MarketServer:GetMarketItemType(propInfo.id) == EMarketSubPageType.MysticalSkin or Server.MarketServer:GetMarketItemType(propInfo.id) == EMarketSubPageType.MeleeWeapon then
      Module.Collection:ShowWeaponSkinDetailPage(item, nil, nil, nil, UIName2ID.MysticalSkinBuyMain)
    elseif Server.MarketServer:GetMarketItemType(propInfo.id) == EMarketSubPageType.MysticalPendant then
      Module.Collection:ShowHangingDetailPage(item)
    end
  else
    logwarning("MarketLogic.OpenMysticalSkinModelView itemId and propInfo are nil")
  end
end

-- Original source @MarketLogic.lua, lines 1228-1253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:CreateMysticalSkinItem]
MarketLogic.CreateMysticalSkinItem = function(itemId, propInfo)
  if propInfo then
    local mysticalSkinItem = ItemHelperTool.CreateItemByPropInfo(propInfo)
    if mysticalSkinItem and mysticalSkinItem.id and Server.MarketServer:GetMarketItemType(mysticalSkinItem.id) == EMarketSubPageType.MysticalPendant then
      MarketLogic.SetMysticalPendantSuitActive(mysticalSkinItem:GetRawPropInfo(), false)
    end
    return mysticalSkinItem
  elseif itemId then
    propInfo = {id = itemId}
    local mysticalSkinItem = ItemHelperTool.CreateItemByPropInfo(propInfo)
    if Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalSkin then
      ItemBaseTool.SetMysticalSkinItemBestAppearance(mysticalSkinItem)
    elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalPendant then
      MarketLogic.SetMysticalPendantSuitActive(mysticalSkinItem and mysticalSkinItem:GetRawPropInfo() or nil, false)
    end
    return mysticalSkinItem
  else
    logwarning("MarketLogic.CreateMysticalSkinItem itemId and propInfo are nil")
    return nil
  end
  return nil
end

-- Original source @MarketLogic.lua, lines 1255-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:SetMysticalPendantSuitActive]
MarketLogic.SetMysticalPendantSuitActive = function(propInfo, bSuitActive)
  if not (propInfo and propInfo.id) or bSuitActive == nil then
    logerror("MarketLogic.SetMysticalPendantSuitActive propInfo or bSuitActive is nil")
    return
  end
  if Server.MarketServer:GetMarketItemType(propInfo.id) == EMarketSubPageType.MysticalPendant and propInfo.mystical_pendant_data and propInfo.mystical_pendant_data.suit_active ~= nil then
    propInfo.mystical_pendant_data.suit_active = bSuitActive
  end
end

-- Original source @MarketLogic.lua, lines 1266-1268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:AddMarketCollectionProcess]
MarketLogic.AddMarketCollectionProcess = function(saleLists, isAdd, callback)
  Server.MarketServer:AddMarketCollection(saleLists, isAdd, callback)
end

-- Original source @MarketLogic.lua, lines 1270-1295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetMarketItemTypeSeasonRange]
MarketLogic.GetMarketItemTypeSeasonRange = function(subPageType)
  local saleList = {}
  if subPageType == EMarketSubPageType.MysticalSkin then
    saleList = Server.MarketServer:GetMysticalSkinSaleList()
  elseif subPageType == EMarketSubPageType.MysticalPendant then
    saleList = Server.MarketServer:GetMysticalPendantSaleList()
  else
    saleList = {}
  end
  local minSeason = 0
  local maxSeason = 0
  if not table.isempty(saleList) then
    for _, v in pairs(saleList) do
      minSeason = v.season or 0
      maxSeason = v.season or 0
      break
    end
    for _, v in pairs(saleList) do
      if v.season then
        minSeason = math.min(minSeason, v.season)
        maxSeason = math.max(maxSeason, v.season)
      end
    end
  end
  return minSeason, maxSeason
end

-- Original source @MarketLogic.lua, lines 1297-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetMarketItemNumById]
MarketLogic.GetMarketItemNumById = function(itemId)
  if not itemId then
    return 0
  end
  if Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MandelBrick then
    local collectionItem = Server.CollectionServer:GetCollectionItemById(tonumber(itemId), 0)
    local ownNumber = collectionItem and collectionItem.num and collectionItem.num or 0
    return ownNumber
  elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalSkin then
    local mysticalSkinNum = Server.CollectionServer:GetWeaponSkinInstanceNum(tonumber(itemId))
    local ownNumber = mysticalSkinNum and type(mysticalSkinNum) == "number" and mysticalSkinNum or 0
    return ownNumber
  elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MysticalPendant then
    local mysticalPendantNum = Server.CollectionServer:GetHangingInstanceNum(tonumber(itemId))
    local ownNumber = mysticalPendantNum and type(mysticalPendantNum) == "number" and mysticalPendantNum or 0
    return ownNumber
  elseif Server.MarketServer:GetMarketItemType(itemId) == EMarketSubPageType.MeleeWeapon then
    local ownNumber = 0
    if Server.CollectionServer:IsOwnedMeleeSkin(tonumber(itemId)) then
      ownNumber = 1
    else
      ownNumber = 0
    end
    return ownNumber
  else
    return 0
  end
end

-- Original source @MarketLogic.lua, lines 1326-1339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetWeaponItemBySkinProp]
MarketLogic.GetWeaponItemBySkinProp = function(skinProp)
  if not skinProp or not skinProp.id then
    return
  end
  local itembase = ItemBase:NewIns()
  itembase:SetFakeIDs(skinProp.id)
  itembase:SetCollectionRawPropInfo(skinProp)
  local weaponDesc = itembase:GetRawDescObj()
  local weaponPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDesc)
  local weaponId = Server.CollectionServer:GetBaseWeaponIdBySkinId(skinProp.id)
  local weaponItem = ItemBase:NewIns(weaponId)
  weaponItem:SetRawPropInfo(weaponPropInfo)
  return weaponItem
end

-- Original source @MarketLogic.lua, lines 1341-1350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetMysticalSkinFeatureDesc]
MarketLogic.GetMysticalSkinFeatureDesc = function(mysticalSkinId, typeId, value)
  local mysticalSkinScreeningInfo = Module.Market.Field:GetMysticalSkinScreeningInfo()
  if mysticalSkinScreeningInfo and mysticalSkinScreeningInfo[mysticalSkinId] and mysticalSkinScreeningInfo[mysticalSkinId][typeId] and mysticalSkinScreeningInfo[mysticalSkinId][typeId][value] then
    return mysticalSkinScreeningInfo[mysticalSkinId][typeId][value]
  end
  return ""
end

-- Original source @MarketLogic.lua, lines 1352-1364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:SearchSimilarMysticalSkin]
MarketLogic.SearchSimilarMysticalSkin = function(mysticalSkinItem)
  if not mysticalSkinItem or not mysticalSkinItem.id then
    logerror("MarketLogic.SearchSimilarMysticalSkin mysticalSkinItem is nil")
    return
  end
  if not ItemHelperTool.IsMysticalSkin(mysticalSkinItem.id) then
    logerror("MarketLogic.SearchSimilarMysticalSkin mysticalSkinItem is not mysticalSkin")
    return
  end

  local function onUILoaded(ui)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.MysticalSkinSimilarSkinSearch, onUILoaded, nil, mysticalSkinItem)
end

-- Original source @MarketLogic.lua, lines 1366-1377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ViewRollResultDetail]
MarketLogic.ViewRollResultDetail = function(orderId)
  local function fetchCallback(rollResultInfo)
    if not rollResultInfo then
      logerror("MarketLogic.ViewRollResultDetail rollResultInfo is nil")
      
      return
    end
    
    local function onUILoaded(ui)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.MarketRollBuyResultDetail, onUILoaded, nil, rollResultInfo)
  end

  Server.MarketServer:FetchRollResultDetail(orderId, fetchCallback)
end

-- Original source @MarketLogic.lua, lines 1379-1390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:ViewRollResultList]
MarketLogic.ViewRollResultList = function(curSubPageType)
  local function fetchCallback(marketRollRecords)
    if not marketRollRecords then
      logerror("MarketLogic.ViewRollResultList marketRollRecords is nil")
      
      return
    end
    
    local function onUILoaded(ui)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.MarketRollBuyRecordDetail, onUILoaded, nil, curSubPageType, marketRollRecords)
  end

  Server.MarketServer:FetchRollResultList(fetchCallback)
end

-- Original source @MarketLogic.lua, lines 1392-1394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MarketModule.Logic.MarketLogic][string:GetRecommenderInfo]
MarketLogic.GetRecommenderInfo = function(recommenderId)
  return Facade.TableManager:GetRowByKey("MarketRecommender", recommenderId)
end

return MarketLogic
