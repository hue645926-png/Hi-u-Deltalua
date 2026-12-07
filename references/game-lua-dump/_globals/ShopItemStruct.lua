-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ShopItemStruct.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopItemStruct = {}

-- Original source @ShopItemStruct.lua, lines 77-79.
-- First live path: PRIMARY._G[string:ShopItemStruct][string:Ctor]
ShopItemStruct.ShopItemStruct_Ctor = function(self, prop, localInfo)
  self:InitShopItemStruct(prop, localInfo)
end

-- Original source @ShopItemStruct.lua, lines 81-82.
-- First live path: PRIMARY._G[string:ShopItemStruct][string:Destroy]
ShopItemStruct.ShopItemStruct_Destroy = function(self)
end

-- Original source @ShopItemStruct.lua, lines 95-115.
-- First live path: PRIMARY._G[string:ShopItemStruct][string:InitShopItemStruct]
ShopItemStruct.ShopItemStruct_InitShopItemStruct = function(self, prop, localInfo)
  self:_InitItemStruct(prop)
  self:_InitPriceStruct(prop)
  self:_InitExchangeInfo(prop)
  self:InitAmountInfo(prop)
  self:_InitUnlockType(prop)
  self:_InitLimitTimeInfo(prop)
  if localInfo == nil then
    logerror("服务器下发了商品表中不包含的商品，id为：" .. prop.exchange_id .. "，道具名称为：", self.item.name)
  end
end

-- Original source @ShopItemStruct.lua, lines 118-134.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:_InitItemStruct]
ShopItemStruct.ShopItemDetailStruct_InitItemStruct = function(self, prop)
  local propInfo = prop.prop_info
  if propInfo.gid == 0 then
    propInfo.gid = GetGid()
  end
  if self.item == nil then
    local newItem = ItemHelperTool.CreateItemByPropInfo(propInfo, nil, true)
    self.item = newItem
  else
    self.item:SetRawPropInfo(propInfo)
  end
  self.rawShopProp = prop
  self.presetId = prop.preset_id or 0
end

-- Original source @ShopItemStruct.lua, lines 137-151.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:_InitPriceStruct]
ShopItemStruct.ShopItemDetailStruct_InitPriceStruct = function(self, prop)
  local param = {
    itemId = prop.prop_info.id,
    prices = prop.prices,
    exchangeId = prop.exchange_id,
    exchangeType = prop.exchange_type,
    merchantId = prop.merchant_id
  }
  if self.priceItem == nil then
    local newPriceItem = PriceStruct:NewIns(param)
    self.priceItem = newPriceItem
  else
    self.priceItem:InitPriceStruct(param)
  end
end

-- Original source @ShopItemStruct.lua, lines 154-166.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:_InitExchangeInfo]
ShopItemStruct.ShopItemDetailStruct_InitExchangeInfo = function(self, prop)
  self.merchantId = prop.merchant_id
  self.exchangeId = prop.exchange_id
  self.order = prop.order or MAX_ShopItemStruct_ORDER
  self.labelNo1 = prop.label_no1
  self.labelNo2 = prop.label_no2
  self:SetIsPanicSItem(prop.is_panic_buying)
end

-- Original source @ShopItemStruct.lua, lines 168-203.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:InitAmountInfo]
ShopItemStruct.ShopItemDetailStruct_InitAmountInfo = function(self, prop)
  local propInfo = prop.prop_info
  self.shopItemCount = propInfo.num == -1 and math.huge or propInfo.num
  self.purchaseLimit = prop.purchase_limit > 0 and prop.purchase_limit or 1
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(propInfo.id)
  self.tradeContentCount = prop.exchange_num and 0 < prop.exchange_num and prop.exchange_num or 1
  if 1 < self.tradeContentCount and self:GetExchangeType() ~= EShopOptType.Exchange then
    self.tradeContentCount = 1
  end
  self.shopStepCount = 0 < prop.step_size and prop.step_size or 1
  local itemFeature = self.item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Bullet and self:GetExchangeType() == EShopOptType.Exchange then
    logwarning("子弹包兑换tradeContentNum为：" .. self.tradeContentCount .. "，道具名称为：", self.item.name)
  end
  self.arenaShopLimitType = prop.limit_group or 0
  self.arenaLimitGroupTotalNum = prop.limit_num or 0
  self.arenaShopGroupBuyNum = 0
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self.limitMallInfo = {}
    self.limitMallInfo.limit_type = MallLimitType.Group
  end
end

-- Original source @ShopItemStruct.lua, lines 205-221.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetCurOccuSpace]
ShopItemStruct.ShopItemDetailStruct_GetCurOccuSpace = function(self, curBuyNum)
  local occupySpaceResult = 1
  curBuyNum = setdefault(curBuyNum, 1)
  local tradeContentCount = setdefault(self.tradeContentCount, 1)
  if self.item and self.item.id and ItemConfigTool.GetMaxStacksNumById then
    local maxStackNum = ItemConfigTool.GetMaxStacksNumById(self.item.id)
    if not maxStackNum or maxStackNum == 0 then
      maxStackNum = 1
    end
    local occupySpace = curBuyNum * tradeContentCount / maxStackNum
    if occupySpace and type(occupySpace) == "number" then
      occupySpaceResult = math.ceil(occupySpace)
    else
      occupySpaceResult = 1
    end
    loginfo("ShopMysteryItemStruct:GetCurOccuSpace(curBuyNum) item.name", self.item.name, "curBuyNum=", curBuyNum, "tradeContentCount=", tradeContentCount, "maxStackNum=", maxStackNum, "occupySpaceResult", occupySpaceResult)
  end
  return occupySpaceResult
end

-- Original source @ShopItemStruct.lua, lines 224-240.
-- First live path: PRIMARY._G[string:ShopItemStruct][string:_InitUnlockType]
ShopItemStruct.ShopItemStruct_InitUnlockType = function(self, prop)
  self.unlockSeasonLv = prop.unlock_lv or 0
  self.unlockCondition = prop.unlock_condition
  self.unlockQuestId = prop.unlock_quest_id or 0
  self.unlockRebirthSys = prop.unlock_for_rebirth and 1 or 0
  self.unlockRound = prop.unlock_roll or 0
  local prestigeLvInfo = StringUtil.StringSplit(self.unlockCondition, ":")
  if prestigeLvInfo then
    self.prestigeId = tonumber(prestigeLvInfo[1])
    self.unlockLv = tonumber(prestigeLvInfo[2]) or 0
  else
    self.prestigeId = 0
    self.unlockLv = 0
  end
  self:InitUnlockType()
end

-- Original source @ShopItemStruct.lua, lines 242-258.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:_InitLimitTimeInfo]
ShopItemStruct.ShopItemDetailStruct_InitLimitTimeInfo = function(self, prop)
  if prop.limit_time then
    self.isLimitTime = prop.limit_time
  else
    self.isLimitTime = 0
  end
  if prop.start_limit_unix then
    self.startLimitTimestemp = prop.start_limit_unix
  else
    self.startLimitTimestemp = 0
  end
  if prop.end_limit_unix then
    self.endLimitTimestemp = prop.end_limit_unix
  else
    self.endLimitTimestemp = 0
  end
end

-- Original source @ShopItemStruct.lua, lines 260-262.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetLimitTimeConfig]
ShopItemStruct.ShopItemDetailStruct_GetLimitTimeConfig = function(self)
  return self.isLimitTime, self.startLimitTimestemp, self.endLimitTimestemp
end

-- Original source @ShopItemStruct.lua, lines 264-275.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:CheckIsOnShelve]
ShopItemStruct.ShopItemDetailStruct_CheckIsOnShelve = function(self)
  if self.isLimitTime == 1 then
    local curTimeStamp = Facade.ClockManager:GetLocalTimestamp()
    if curTimeStamp >= self.startLimitTimestemp and curTimeStamp <= self.endLimitTimestemp then
      return true
    else
      return false
    end
  else
    return true
  end
end

-- Original source @ShopItemStruct.lua, lines 277-299.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:InitUnlockType]
ShopItemStruct.ShopItemDetailStruct_InitUnlockType = function(self)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self.unlockType = ShopItemStruct.EPropUnlockType.RoundNum
  elseif self.unlockSeasonLv ~= 0 and self.unlockLv ~= 0 and self.unlockQuestId ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.SeasonLv | ShopItemStruct.EPropUnlockType.QuestLv | ShopItemStruct.EPropUnlockType.DeviceLv
  elseif self.unlockSeasonLv ~= 0 and self.unlockLv ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.SeasonLv | ShopItemStruct.EPropUnlockType.DeviceLv
  elseif self.unlockSeasonLv ~= 0 and self.unlockQuestId ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.SeasonLv | ShopItemStruct.EPropUnlockType.QuestLv
  elseif self.unlockLv ~= 0 and self.unlockQuestId ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.DeviceLv | ShopItemStruct.EPropUnlockType.QuestLv
  elseif self.unlockSeasonLv ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.SeasonLv
  elseif self.unlockLv ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.DeviceLv
  elseif self.unlockQuestId ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.QuestLv
  elseif self.unlockRebirthSys ~= 0 then
    self.unlockType = ShopItemStruct.EPropUnlockType.RebirthSys
  else
    self.unlockType = ShopItemStruct.EPropUnlockType.None
  end
end

-- Original source @ShopItemStruct.lua, lines 334-337.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:InitLimitInfo]
ShopItemStruct.ShopItemDetailStruct_InitLimitInfo = function(self, limitMallInfo)
  self.item:ClientSetNum(limitMallInfo.curr_buy_limit)
  self.limitMallInfo = limitMallInfo
end

-- Original source @ShopItemStruct.lua, lines 339-344.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:TryGetCycleBuyNum]
ShopItemStruct.ShopItemDetailStruct_TryGetCycleBuyNum = function(self)
  if self.limitMallInfo and self.limitMallInfo.curr_buy_limit and self.limitMallInfo.buy_num then
    return self.limitMallInfo.curr_buy_limit + self.limitMallInfo.buy_num
  end
  return -1
end

-- Original source @ShopItemStruct.lua, lines 346-352.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:TryGetLimitType]
ShopItemStruct.ShopItemDetailStruct_TryGetLimitType = function(self)
  local limitMallInfo = self.limitMallInfo
  if limitMallInfo and limitMallInfo.limit_type then
    return limitMallInfo.limit_type
  end
  return nil
end

-- Original source @ShopItemStruct.lua, lines 354-364.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:TryGetHasNumLimitTypePercent]
ShopItemStruct.ShopItemDetailStruct_TryGetHasNumLimitTypePercent = function(self)
  local limitMallInfo = self.limitMallInfo
  local alreadyBuyNum = limitMallInfo.buy_num
  local currentBuyLimit = limitMallInfo.curr_buy_limit
  if alreadyBuyNum and currentBuyLimit and currentBuyLimit ~= -1 then
    local totalLimitNum = currentBuyLimit + alreadyBuyNum
    return alreadyBuyNum .. "/" .. totalLimitNum
  else
    return "0/0"
  end
end

-- Original source @ShopItemStruct.lua, lines 366-428.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:TryGetLimitTimeStr]
ShopItemStruct.ShopItemDetailStruct_TryGetLimitTimeStr = function(self, withStyle)
  withStyle = setdefault(withStyle, false)
  local limitMallInfo = self.limitMallInfo
  local showStr = loc.ShopRefreshNoTimeStr
  if limitMallInfo and limitMallInfo.limit_type then
    if limitMallInfo.limit_type == MallLimitType.Unlimit then
      showStr = loc.ShopRefreshNoTimeStr
    elseif limitMallInfo.limit_type == MallLimitType.HasNum then
      local alreadyBuyNum = limitMallInfo.buy_num
      local currentBuyLimit = limitMallInfo.curr_buy_limit
      if alreadyBuyNum and currentBuyLimit and currentBuyLimit ~= -1 then
        local totalLimitNum = currentBuyLimit + alreadyBuyNum
        if currentBuyLimit <= 0 then
          showStr = StringUtil.Key2StrFormat(loc.ShopRefreshHasNumLimitStr, {hasNumLimit = totalLimitNum})
        else
          showStr = StringUtil.Key2StrFormat(loc.ShopRefreshHasNumLimitPerStr, {hasNumCurrent = alreadyBuyNum, hasNumLimit = totalLimitNum})
        end
      else
        logwarning("ShopItemStruct:TryGetLimitTimeStr() curr_buy_limit, 限量持有的配置不对 alreadyBuyNum & currentBuyLimit:", alreadyBuyNum, currentBuyLimit)
      end
    elseif limitMallInfo.limit_type == MallLimitType.Group then
      showStr = StringUtil.Key2StrFormat(Module.Shop.Config.Loc.ItemNumGroupLimit, {
        curNum = self.arenaShopGroupBuyNum,
        maxNum = self.arenaLimitGroupTotalNum
      })
    elseif limitMallInfo.limit_type ~= MallLimitType.Life then
      local nextAttendTime = limitMallInfo.next_period_start
      local serverTimeStamp = Facade.ClockManager:GetLocalTimestamp()
      if serverTimeStamp <= 0 or nextAttendTime <= 0 then
        logwarning("ShopItemStruct:TryGetLimitTimeStr() 时间戳异常,显示默认文字:", serverTimeStamp, nextAttendTime)
      else
        local timeSpan = nextAttendTime - serverTimeStamp
        if 0 < timeSpan then
          local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(timeSpan)
          if 0 < day then
            if withStyle then
              showStr = StringUtil.Key2StrFormat(loc.ShopRefreshMoreDayStrWithCustomstyle, {day = day, hour = hour})
            else
              showStr = StringUtil.Key2StrFormat(loc.ShopRefreshMoreDayStr, {day = day, hour = hour})
            end
          else
            if 0 < sec then
              min = min + 1
            end
            if min == 60 then
              hour = hour + 1
              min = 0
            end
            if withStyle then
              showStr = StringUtil.Key2StrFormat(loc.ShopRefreshTimeStrWithCustomstyle, {hour = hour, min = min})
            else
              showStr = StringUtil.Key2StrFormat(loc.ShopRefreshTimeStr, {hour = hour, min = min})
            end
          end
        else
          logwarning("ShopItemStruct:TryGetLimitTimeStr() 时间戳异常,已经更新但数量不足,显示默认文字:", serverTimeStamp, nextAttendTime)
        end
      end
    else
      showStr = ""
    end
  else
    showStr = loc.ShopRefreshNoTimeStr
  end
  return showStr
end

-- Original source @ShopItemStruct.lua, lines 430-432.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetLimitMallInfo]
ShopItemStruct.ShopItemDetailStruct_GetLimitMallInfo = function(self)
  return self.limitMallInfo
end

-- Original source @ShopItemStruct.lua, lines 434-437.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetOnSellNum]
ShopItemStruct.ShopItemDetailStruct_GetOnSellNum = function(self)
  self.shopItemCount = self.item.num == -1 and math.huge or self.item.num
  return self.shopItemCount
end

-- Original source @ShopItemStruct.lua, lines 440-451.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetItemPurchaseLimit]
ShopItemStruct.ShopItemDetailStruct_GetItemPurchaseLimit = function(self)
  local num = math.min(self.shopItemCount, self.purchaseLimit)
  if self.item then
    if self.item.num == -1 then
      num = self.purchaseLimit
    else
      num = math.min(self.item.num, self.purchaseLimit)
    end
    num = math.min(self.shopItemCount, self.purchaseLimit)
  end
  return num
end

-- Original source @ShopItemStruct.lua, lines 453-456.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetRawProp]
ShopItemStruct.ShopItemDetailStruct_GetRawProp = function(self)
  self.rawShopProp.prop_info = self.item:GetRawPropInfo()
  return self.rawShopProp
end

-- Original source @ShopItemStruct.lua, lines 458-460.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetRawPropInfo]
ShopItemStruct.ShopItemDetailStruct_GetRawPropInfo = function(self)
  return self.item.rawPropInfo
end

-- Original source @ShopItemStruct.lua, lines 462-464.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetRawItemNum]
ShopItemStruct.ShopItemDetailStruct_GetRawItemNum = function(self)
  return self.item.num
end

-- Original source @ShopItemStruct.lua, lines 466-482.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetHeight]
ShopItemStruct.ShopItemDetailStruct_GetHeight = function(self)
  local item = self.item
  local isContainerItem = false
  local isWeapon = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    isContainerItem = itemFeature:IsContainerItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  end
  if isWeapon or isContainerItem then
    return LARGE_ITEM_HEIGHT
  else
    return LARGE_ITEM_HEIGHT
  end
end

-- Original source @ShopItemStruct.lua, lines 484-500.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetWidth]
ShopItemStruct.ShopItemDetailStruct_GetWidth = function(self)
  local item = self.item
  local isContainerItem = false
  local isWeapon = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    isContainerItem = itemFeature:IsContainerItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  end
  if isWeapon or isContainerItem then
    return LARGE_ITEM_WIDTH
  else
    return SMALL_ITEM_WIDTH
  end
end

-- Original source @ShopItemStruct.lua, lines 502-518.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:IsLargeItem]
ShopItemStruct.ShopItemDetailStruct_IsLargeItem = function(self)
  local item = self.item
  local isContainerItem = false
  local isWeapon = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Equipment then
    isContainerItem = itemFeature:IsContainerItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
  end
  if isWeapon or isContainerItem then
    return true
  else
    return false
  end
end

-- Original source @ShopItemStruct.lua, lines 524-530.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetShopPropBuyPrice]
ShopItemStruct.ShopItemDetailStruct_GetShopPropBuyPrice = function(self)
  local buyPrice, currencyClientType = self.priceItem:GetItemShopBuyPrice()
  local discount = Server.ShopServer:GetMerchantDiscount(self.merchantId)
  local finalBuyPrice = MathUtil.GetIntegerForMultiply(buyPrice, discount, 2)
  logwarning("商品ExchangeId：", self.exchangeId, "ItemId：", self.item.id, "原价:", buyPrice, "折扣:", discount, "现价:", finalBuyPrice)
  return finalBuyPrice
end

-- Original source @ShopItemStruct.lua, lines 533-539.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetShopLocalBuyPrice]
ShopItemStruct.ShopItemDetailStruct_GetShopLocalBuyPrice = function(self)
  local buyPrice, currencyClientType = Server.ShopServer:GetShopOriginBuyPrice(self.item.id)
  local discount = Server.ShopServer:GetMerchantDiscount(self.merchantId)
  local finalBuyPrice = MathUtil.GetIntegerForMultiply(buyPrice, discount, 2)
  return finalBuyPrice
end

-- Original source @ShopItemStruct.lua, lines 543-549.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetShopPropCurrencyClientType]
ShopItemStruct.ShopItemDetailStruct_GetShopPropCurrencyClientType = function(self)
  if self.priceItem == nil then
    return 0
  end
  local _, currencyClientType = self.priceItem:GetItemShopBuyPrice()
  return currencyClientType
end

-- Original source @ShopItemStruct.lua, lines 554-556.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetCostList]
ShopItemStruct.ShopItemDetailStruct_GetCostList = function(self)
  return self.priceItem:GetItemCostList()
end

-- Original source @ShopItemStruct.lua, lines 559-561.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetIsCostEnough]
ShopItemStruct.ShopItemDetailStruct_GetIsCostEnough = function(self, curBuyNum)
  return self.priceItem:GetIsCostItemEnough(curBuyNum)
end

-- Original source @ShopItemStruct.lua, lines 564-566.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetItemCostNotEnoughList]
ShopItemStruct.ShopItemDetailStruct_GetItemCostNotEnoughList = function(self, curBuyNum)
  return self.priceItem:GetItemCostNotEnoughList(curBuyNum)
end

-- Original source @ShopItemStruct.lua, lines 569-571.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:CheckIsInCostList]
ShopItemStruct.ShopItemDetailStruct_CheckIsInCostList = function(self, itemId)
  return self.priceItem:CheckIsInCostItemList(itemId)
end

-- Original source @ShopItemStruct.lua, lines 574-581.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetCostItemIdList]
ShopItemStruct.ShopItemDetailStruct_GetCostItemIdList = function(self)
  local costItemIdList = {}
  local costItemIdNumList = self.priceItem:GetItemCostList()
  for _, idNum in ipairs(costItemIdNumList) do
    table.insert(costItemIdList, idNum.itemId)
  end
  return costItemIdList
end

-- Original source @ShopItemStruct.lua, lines 586-588.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetExchangeType]
ShopItemStruct.ShopItemDetailStruct_GetExchangeType = function(self)
  return self.priceItem:GetItemExchangeType()
end

-- Original source @ShopItemStruct.lua, lines 593-595.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:SetIsPanicSItem]
ShopItemStruct.ShopItemDetailStruct_SetIsPanicSItem = function(self, bPanic)
  self.bPanic = bPanic
end

-- Original source @ShopItemStruct.lua, lines 597-599.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetIsPanicSItem]
ShopItemStruct.ShopItemDetailStruct_GetIsPanicSItem = function(self)
  return self.bPanic or false
end

-- Original source @ShopItemStruct.lua, lines 601-603.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:SetPanicWaitingNum]
ShopItemStruct.ShopItemDetailStruct_SetPanicWaitingNum = function(self, num)
  self.panicWaitingNum = num
end

-- Original source @ShopItemStruct.lua, lines 605-607.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetPanicWaitingNum]
ShopItemStruct.ShopItemDetailStruct_GetPanicWaitingNum = function(self)
  return self.panicWaitingNum or 0
end

-- Original source @ShopItemStruct.lua, lines 609-611.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:SetIsInPanicing]
ShopItemStruct.ShopItemDetailStruct_SetIsInPanicing = function(self, bInPanicing)
  self.bInPanicing = bInPanicing
end

-- Original source @ShopItemStruct.lua, lines 613-615.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetIsInPanicing]
ShopItemStruct.ShopItemDetailStruct_GetIsInPanicing = function(self)
  return self.bInPanicing or false
end

-- Original source @ShopItemStruct.lua, lines 620-622.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetIsSufficient]
ShopItemStruct.ShopItemDetailStruct_GetIsSufficient = function(self)
  return self.shopItemCount > 0
end

-- Original source @ShopItemStruct.lua, lines 627-629.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetUnlockType]
ShopItemStruct.ShopItemDetailStruct_GetUnlockType = function(self)
  return self.unlockType
end

-- Original source @ShopItemStruct.lua, lines 631-682.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetIsUnlock]
ShopItemStruct.ShopItemDetailStruct_GetIsUnlock = function(self)
  local isUnlock = true
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    local isUnlock_Round = Server.LobbySOLChallengeServer:GetCurRound() >= self.unlockRound
    return isUnlock_Round
  end
  if self.unlockSeasonLv ~= 0 then
    isUnlock = isUnlock and Server.RoleInfoServer.seasonLevel >= tonumber(self.unlockSeasonLv)
  end
  if self.unlockLv ~= 0 then
    if self.unlockCondition then
      if self.prestigeId then
        local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
        if curPrestigeData and curPrestigeData.level and curPrestigeData.level >= tonumber(self.unlockLv) then
          isUnlock = isUnlock and true
        else
          isUnlock = false
        end
      else
        isUnlock = isUnlock and true
      end
    else
      isUnlock = isUnlock and true
    end
  end
  if self.unlockQuestId ~= 0 then
    local quest = Server.QuestServer:GetQuestInfoById(self.unlockQuestId)
    if quest and quest.state == QuestState.Rewarded then
      isUnlock = isUnlock and true
    else
      isUnlock = false
    end
  end
  if self.unlockRebirthSys ~= 0 then
    local isUnlock_RebirthSys = Server.RebornGrowthLineServer:IsPrerequestFinished()
    isUnlock = isUnlock and isUnlock_RebirthSys
  end
  return isUnlock
end

-- Original source @ShopItemStruct.lua, lines 684-703.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetSafeHouseUnlockInfo]
ShopItemStruct.ShopItemDetailStruct_GetSafeHouseUnlockInfo = function(self)
  if self.unlockType == ShopItemStruct.EPropUnlockType.SeasonLv then
    logwarning("该商品不是设备解锁，而是优先赛季解锁，请检查", self.exchangeId)
  end
  if self.unlockType == ShopItemStruct.EPropUnlockType.QuestLv then
    logwarning("该商品不是设备解锁，而是任务解锁，请检查", self.exchangeId)
  end
  if self.unlockCondition then
    local prestigeLvInfo = StringUtil.StringSplit(self.unlockCondition, ":")
    if prestigeLvInfo then
      local prestigeId = checknumber(prestigeLvInfo[1])
      local unlockLv = checknumber(prestigeLvInfo[2])
      return {prestigeId = prestigeId, unlockLv = unlockLv}
    end
  end
  return {prestigeId = 0, unlockLv = 0}
end

-- Original source @ShopItemStruct.lua, lines 705-763.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetUnlockLvTextBase]
ShopItemStruct.ShopItemDetailStruct_GetUnlockLvTextBase = function(self, strVer, bNoStyle, needOriginText)
  local unlockLvText = ""
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    if unlockLvText ~= "" then
      unlockLvText = unlockLvText .. "\n"
    end
    unlockLvText = unlockLvText .. self:GetRoundUnlockText(strVer, bNoStyle, self.unlockRound)
    return unlockLvText
  end
  if self.unlockSeasonLv ~= 0 then
    if needOriginText then
      unlockLvText = unlockLvText .. self:GetSeasonLvUnlockText(strVer, bNoStyle)
    elseif Server.RoleInfoServer.seasonLevel < self.unlockSeasonLv then
      unlockLvText = unlockLvText .. self:GetSeasonLvUnlockText(strVer, bNoStyle)
    end
  end
  if self.unlockLv ~= 0 then
    if unlockLvText ~= "" then
      unlockLvText = unlockLvText .. "\n"
    end
    local curPrestigeData = Server.RoleInfoServer:GetRoleQualityDataByCardId(self.prestigeId)
    local prestigeName = Server.RoleInfoServer:GetPrestigeNameById(self.prestigeId)
    if needOriginText then
      unlockLvText = unlockLvText .. self:GetDeviceLvUnlockText(strVer, bNoStyle, prestigeName)
    elseif curPrestigeData and curPrestigeData.level and curPrestigeData.level < tonumber(self.unlockLv) then
      unlockLvText = unlockLvText .. self:GetDeviceLvUnlockText(strVer, bNoStyle, prestigeName)
    end
  end
  if self.unlockQuestId ~= 0 then
    if unlockLvText ~= "" then
      unlockLvText = unlockLvText .. "\n"
    end
    local quest = Server.QuestServer:GetQuestInfoById(self.unlockQuestId)
    if quest ~= nil then
      if needOriginText then
        unlockLvText = unlockLvText .. self:GetQuestUnlockText(strVer, bNoStyle, quest)
      elseif quest.state ~= QuestState.Rewarded then
        unlockLvText = unlockLvText .. self:GetQuestUnlockText(strVer, bNoStyle, quest)
      end
    else
      unlockLvText = unlockLvText .. self:GetLockedText(strVer, bNoStyle)
    end
  end
  if self.unlockRebirthSys ~= 0 then
    if unlockLvText ~= "" then
      unlockLvText = unlockLvText .. "\n"
    end
    unlockLvText = unlockLvText .. self:GetRebirthUnlockText(strVer, bNoStyle)
  end
  if self.unlockSeasonLv == 0 and self.unlockLv == 0 and self.unlockQuestId == 0 and self.unlockRebirthSys == 0 then
    unlockLvText = unlockLvText .. self:GetLockedText(strVer, bNoStyle)
  end
  return unlockLvText
end

-- Original source @ShopItemStruct.lua, lines 765-767.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetUnlockLvText]
ShopItemStruct.ShopItemDetailStruct_GetUnlockLvText = function(self, bNoStyle, needOriginText)
  return self:GetUnlockLvTextBase(ShopItemStruct.EPropUnlockStrVer.Normal, bNoStyle, needOriginText)
end

-- Original source @ShopItemStruct.lua, lines 769-771.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetUnlockLvTextV2]
ShopItemStruct.ShopItemDetailStruct_GetUnlockLvTextV2 = function(self, bNoStyle, needOriginText)
  return self:GetUnlockLvTextBase(ShopItemStruct.EPropUnlockStrVer.Version2, bNoStyle, needOriginText)
end

-- Original source @ShopItemStruct.lua, lines 773-775.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetUnlockLvRichText]
ShopItemStruct.ShopItemDetailStruct_GetUnlockLvRichText = function(self, bNoStyle, needOriginText)
  return self:GetUnlockLvTextBase(ShopItemStruct.EPropUnlockStrVer.Rich, bNoStyle, needOriginText)
end

-- Original source @ShopItemStruct.lua, lines 777-788.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetSeasonLvUnlockText]
ShopItemStruct.ShopItemDetailStruct_GetSeasonLvUnlockText = function(self, strVer, bNoStyle)
  if bNoStyle then
    return StringUtil.Key2StrFormat(loc.SeasonLvUnlock, {
      unlockSeasonLv = self.unlockSeasonLv
    })
  end
  if strVer == ShopItemStruct.EPropUnlockStrVer.Normal then
    return StringUtil.Key2StrFormat(loc.SeasonLvUnlockWithItemView, {
      unlockSeasonLv = self.unlockSeasonLv
    })
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Version2 then
    return StringUtil.Key2StrFormat(loc.SeasonLvUnlockWithCustomstyle, {
      unlockSeasonLv = self.unlockSeasonLv
    })
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Rich then
    return StringUtil.Key2StrFormat(loc.SeasonLvUnlockWithCustomstyle2, {
      unlockSeasonLv = self.unlockSeasonLv
    })
  end
end

-- Original source @ShopItemStruct.lua, lines 790-801.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetDeviceLvUnlockText]
ShopItemStruct.ShopItemDetailStruct_GetDeviceLvUnlockText = function(self, strVer, bNoStyle, prestigeName)
  if bNoStyle then
    return StringUtil.Key2StrFormat(loc.PrestigeUnlock, {
      prestigeName = prestigeName,
      unlockLv = self.unlockLv
    })
  end
  if strVer == ShopItemStruct.EPropUnlockStrVer.Normal then
    return StringUtil.Key2StrFormat(loc.PrestigeUnlockWithItemView, {
      prestigeName = prestigeName,
      unlockLv = self.unlockLv
    })
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Version2 then
    return StringUtil.Key2StrFormat(loc.PrestigeUnlockWithCustomstyle, {
      prestigeName = prestigeName,
      unlockLv = self.unlockLv
    })
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Rich then
    return StringUtil.Key2StrFormat(loc.PrestigeUnlockWithCustomstyle, {
      prestigeName = prestigeName,
      unlockLv = self.unlockLv
    })
  end
end

-- Original source @ShopItemStruct.lua, lines 803-814.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetQuestUnlockText]
ShopItemStruct.ShopItemDetailStruct_GetQuestUnlockText = function(self, strVer, bNoStyle, quest)
  if bNoStyle then
    return StringUtil.Key2StrFormat(loc.QuestUnlock, {
      questName = quest.name
    })
  end
  if strVer == ShopItemStruct.EPropUnlockStrVer.Normal then
    return StringUtil.Key2StrFormat(loc.QuestUnlockWithItemView, {
      questName = quest.name
    })
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Version2 then
    return StringUtil.Key2StrFormat(loc.QuestUnlockWithItemView, {
      questName = quest.name
    })
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Rich then
    return StringUtil.Key2StrFormat(loc.QuestUnlockWithCustomstyle, {
      questName = quest.name
    })
  end
end

-- Original source @ShopItemStruct.lua, lines 816-825.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetLockedText]
ShopItemStruct.ShopItemDetailStruct_GetLockedText = function(self, strVer, bNoStyle)
  if bNoStyle then
    return loc.NotLocked
  end
  if strVer == ShopItemStruct.EPropUnlockStrVer.Normal then
    return loc.NotLockedWithItemView
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Version2 then
    return loc.NotLockedWithCustomstyle
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Rich then
    return loc.NotLockedWithCustomstyle
  end
end

-- Original source @ShopItemStruct.lua, lines 827-842.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetRebirthUnlockText]
ShopItemStruct.ShopItemDetailStruct_GetRebirthUnlockText = function(self, strVer, bNoStyle, boss_name)
  if bNoStyle then
    return loc.RebirthUnlock
  end
  if strVer == ShopItemStruct.EPropUnlockStrVer.Normal then
    return loc.RebirthUnlockWithItemView
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Version2 then
    return loc.RebirthUnlockWithItemView
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Rich then
    return loc.RebirthUnlockWithCustomstyle
  end
end

-- Original source @ShopItemStruct.lua, lines 844-855.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetRoundUnlockText]
ShopItemStruct.ShopItemDetailStruct_GetRoundUnlockText = function(self, strVer, bNoStyle, roundNum)
  if bNoStyle then
    return StringUtil.Key2StrFormat(loc.RoundUnlock, {round_num = roundNum})
  end
  if strVer == ShopItemStruct.EPropUnlockStrVer.Normal then
    return StringUtil.Key2StrFormat(loc.RoundUnlockWithItemView, {round_num = roundNum})
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Version2 then
    return StringUtil.Key2StrFormat(loc.RoundUnlockWithItemView, {round_num = roundNum})
  elseif strVer == ShopItemStruct.EPropUnlockStrVer.Rich then
    return StringUtil.Key2StrFormat(loc.RoundUnlockWithCustomstyle, {round_num = roundNum})
  end
end

-- Original source @ShopItemStruct.lua, lines 859-866.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetSampleItem]
ShopItemStruct.ShopItemDetailStruct_GetSampleItem = function(self, specifyNum)
  specifyNum = setdefault(specifyNum, 1)
  local tItem = ItemBase:NewIns(self.item.id, specifyNum, self.item.gid)
  local tPropinfo = clone(self.item:GetRawPropInfo())
  tPropinfo.num = specifyNum
  tItem:SetRawPropInfo(tPropinfo)
  return tItem
end

-- Original source @ShopItemStruct.lua, lines 868-870.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetItemID]
ShopItemStruct.ShopItemDetailStruct_GetItemID = function(self)
  return self.item and self.item.id or 0
end

-- Original source @ShopItemStruct.lua, lines 872-874.
-- First live path: PRIMARY._G[string:ShopItemStruct][string:GetItemName]
ShopItemStruct.ShopItemStruct_GetItemName = function(self)
  return self.item and self.item.name or ""
end

-- Original source @ShopItemStruct.lua, lines 877-879.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetUnlockRoundNum]
ShopItemStruct.ShopItemDetailStruct_GetUnlockRoundNum = function(self)
  return self.unlockRound or 0
end

-- Original source @ShopItemStruct.lua, lines 882-884.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetArenaShopLimitNum]
ShopItemStruct.ShopItemDetailStruct_GetArenaShopLimitNum = function(self)
  return self.arenaLimitGroupTotalNum or 0
end

-- Original source @ShopItemStruct.lua, lines 887-889.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetArenaShopLimitType]
ShopItemStruct.ShopItemDetailStruct_GetArenaShopLimitType = function(self)
  return self.arenaShopLimitType or 0
end

-- Original source @ShopItemStruct.lua, lines 892-894.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetArenaShopGroupBuyedNum]
ShopItemStruct.ShopItemDetailStruct_GetArenaShopGroupBuyedNum = function(self)
  return self.arenaShopGroupBuyNum or 0
end

-- Original source @ShopItemStruct.lua, lines 897-899.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:SetArenaShopGroupBuyedNum]
ShopItemStruct.ShopItemDetailStruct_SetArenaShopGroupBuyedNum = function(self, num)
  self.arenaShopGroupBuyNum = num
end

-- Original source @ShopItemStruct.lua, lines 902-907.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:IsArenaShopGroupMaxLimit]
ShopItemStruct.ShopItemDetailStruct_IsArenaShopGroupMaxLimit = function(self)
  if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return false
  end
  return self.arenaLimitGroupTotalNum > 0 and self.arenaShopGroupBuyNum >= self.arenaLimitGroupTotalNum
end

-- Original source @ShopItemStruct.lua, lines 910-916.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetLimitGroupDesTxt]
ShopItemStruct.ShopItemDetailStruct_GetLimitGroupDesTxt = function(self)
  local group_config = Facade.TableManager:GetRowByKey("MallGroupArena", self.arenaShopLimitType)
  if group_config then
    return group_config.GroupDescription
  end
  return "未找到该限购组配置信息:" .. self.arenaShopLimitType
end

-- Original source @ShopItemStruct.lua, lines 918-920.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:IsGrenaItem]
ShopItemStruct.ShopItemDetailStruct_IsGrenaItem = function(self)
  return Module.LobbySOLChallenge:CheckInSOLChallengeMode()
end

-- Original source @ShopItemStruct.lua, lines 922-924.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetSwitchModuleID]
ShopItemStruct.ShopItemDetailStruct_GetSwitchModuleID = function(self)
  return Module.Shop.Config.EUnlockId2MerchantId[self.merchantId] or 0
end

-- Original source @ShopItemStruct.lua, lines 927-948.
-- First live path: PRIMARY._G[string:ShopItemDetailStruct][string:GetCurrentStock]
ShopItemStruct.ShopItemDetailStruct_GetCurrentStock = function(self)
  if not self:GetIsUnlock() or not self:CheckIsOnShelve() then
    return 0
  end
  local stockCount = self:GetOnSellNum()
  local purchaseLimit = self:GetItemPurchaseLimit()
  local arenaRemaining = math.huge
  if self.arenaLimitGroupTotalNum and 0 < self.arenaLimitGroupTotalNum then
    local boughtCount = self:GetArenaShopGroupBuyedNum() or 0
    arenaRemaining = self.arenaLimitGroupTotalNum - boughtCount
    if arenaRemaining < 0 then
      arenaRemaining = 0
    end
  end
  local result = math.min(stockCount, purchaseLimit, arenaRemaining)
  return result
end

return ShopItemStruct
