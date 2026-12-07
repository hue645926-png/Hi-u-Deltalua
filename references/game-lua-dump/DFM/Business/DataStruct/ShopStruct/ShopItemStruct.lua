-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ShopStruct.ShopItemStruct
-- Debug source: @ShopItemStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ShopStruct/ShopItemStruct.lua
-- Native chunk: module_bytecode/000107_ShopItemStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

ShopItemStruct = class("ShopItemStruct", ReObject)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
ShopItemStruct.EPropUnlockType = {
  SeasonLv = 0,
  DeviceLv = 1,
  QuestLv = 2,
  RebirthSys = 3,
  RoundNum = 4,
  None = 5
}
ShopItemStruct.EPropUnlockStrVer = {
  Normal = 0,
  Version2 = 1,
  Rich = 2
}
ShopItemStruct._config_is_pool_enable = false
require("DFM.Business.DataStruct.ShopStruct.PriceStruct")
local MAX_ShopItemStruct_ORDER = 9999999
local LARGE_ITEM_HEIGHT = 195
local SMALL_ITEM_HEIGHT = 112
local LARGE_ITEM_WIDTH = 298
local SMALL_ITEM_WIDTH = 298
local loc = {
  SeasonLvUnlock = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_SeasonLvUnlock", "行动等级{unlockSeasonLv}级解锁"),
  SeasonLvUnlockWithItemView = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_SeasonLvUnlockWithItemView", "<ItemView_White>行动等级</><ItemView_Blue>{unlockSeasonLv}</><ItemView_White>级解锁</>"),
  SeasonLvUnlockWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_SeasonLvUnlockWithCustomstyle", "行动等级<customstyle color=\"Color_Highlight01\">{unlockSeasonLv}级</>解锁"),
  SeasonLvUnlockWithCustomstyle2 = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_SeasonLvUnlockWithCustomstyle2", "行动等级<customstyle color=\"Color_Highlight01\">{unlockSeasonLv}</>级解锁"),
  PrestigeUnlock = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_PrestigeUnlock", "{prestigeName}{unlockLv}级解锁"),
  PrestigeUnlockWithItemView = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_PrestigeUnlockWithItemView", "<ItemView_White>{prestigeName}</><ItemView_Blue>{unlockLv}级</><ItemView_White>解锁</>"),
  PrestigeUnlockWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_PrestigeUnlockWithCustomstyle", "{prestigeName}<customstyle color=\"Color_Highlight01\">{unlockLv}级</>解锁"),
  QuestUnlock = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_QuestUnlock", "完成任务{questName}解锁"),
  QuestUnlockWithItemView = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_QuestUnlockWithItemView", "<ItemView_White>完成任务</><ItemView_Blue>{questName}</><ItemView_White>解锁</>"),
  QuestUnlockWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_QuestUnlockWithCustomstyle", "完成任务<customstyle color=\"Color_Highlight01\">{questName}</>解锁"),
  NotLocked = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_NotLocked", "未配置解锁信息"),
  NotLockedWithItemView = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_NotLockedWithItemView", "<ItemView_White>未配置解锁信息</>"),
  NotLockedWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_NotLockedWithCustomstyle", "<customstyle color=\"Color_Highlight01\">未配置解锁信息</>"),
  ShopRefreshMoreDayStr = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshMoreDayStr", "{day}天{hour}时后更新上架"),
  ShopRefreshMoreDayStrWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshMoreDayStrWithCustomstyle", "<customstyle color=\"Color_Highlight01\">{day}天{hour}时</>后更新上架"),
  ShopRefreshTimeStr = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshTimeStr", "{hour}时{min}分后更新上架"),
  ShopRefreshTimeStrWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshTimeStrWithCustomstyle", "<customstyle color=\"Color_Highlight01\">{hour}时{min}分</>后更新上架"),
  ShopRefreshNoTimeStr = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshNoTimeStr", "限购商品还未更新上架"),
  ShopRefreshOnceStr = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshOnceStr", "账号限购商品不再更新上架"),
  ShopRefreshHasNumLimitPerStr = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshHasNumLimitPerStr", "限量持有<customstyle color=\"Color_Highlight01\">{hasNumCurrent}/{hasNumLimit}</>"),
  ShopRefreshHasNumLimitStr = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_ShopRefreshHasNumLimitStr", "达到持有上限<customstyle color=\"Color_Highlight01\">{hasNumLimit}个</>"),
  RebirthUnlock = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_RebirthUnlock", "开启赛伊德boss系统后解锁"),
  RebirthUnlockWithItemView = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_RebirthUnlockWithItemView", "<ItemView_White>开启</><ItemView_Blue>赛伊德</><ItemView_White>boss系统后解锁</>"),
  RebirthUnlockWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_RebirthUnlockWithCustomstyle", "开启<customstyle color=\"Color_Highlight01\">赛伊德</>boss系统后解锁"),
  RoundUnlock = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_RoundUnlock", "第{round_num}轮解锁"),
  RoundUnlockWithItemView = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_RoundUnlockWithItemView", "<ItemView_White>第</><ItemView_Blue>{round_num}</><ItemView_White>轮解锁</>"),
  RoundUnlockWithCustomstyle = NSLOCTEXT("GlobalText", "Lua_ShopItemStruct_RoundUnlockWithCustomstyle", "第<customstyle color=\"Color_Highlight01\">{round_num}</>轮解锁")
}

function ShopItemStruct:Ctor(prop, localInfo)
  self:InitShopItemStruct(prop, localInfo)
end

function ShopItemStruct:Destroy()
end

function ShopItemStruct:InitShopItemStruct(prop, localInfo)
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

function ShopItemStruct:_InitItemStruct(prop)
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

function ShopItemStruct:_InitPriceStruct(prop)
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

function ShopItemStruct:_InitExchangeInfo(prop)
  self.merchantId = prop.merchant_id
  self.exchangeId = prop.exchange_id
  self.order = prop.order or MAX_ShopItemStruct_ORDER
  self.labelNo1 = prop.label_no1
  self.labelNo2 = prop.label_no2
  self:SetIsPanicSItem(prop.is_panic_buying)
end

function ShopItemStruct:InitAmountInfo(prop)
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

function ShopItemStruct:GetCurOccuSpace(curBuyNum)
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

function ShopItemStruct:_InitUnlockType(prop)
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

function ShopItemStruct:_InitLimitTimeInfo(prop)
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

function ShopItemStruct:GetLimitTimeConfig()
  return self.isLimitTime, self.startLimitTimestemp, self.endLimitTimestemp
end

function ShopItemStruct:CheckIsOnShelve()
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

function ShopItemStruct:InitUnlockType()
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

function ShopItemStruct:InitLimitInfo(limitMallInfo)
  self.item:ClientSetNum(limitMallInfo.curr_buy_limit)
  self.limitMallInfo = limitMallInfo
end

function ShopItemStruct:TryGetCycleBuyNum()
  if self.limitMallInfo and self.limitMallInfo.curr_buy_limit and self.limitMallInfo.buy_num then
    return self.limitMallInfo.curr_buy_limit + self.limitMallInfo.buy_num
  end
  return -1
end

function ShopItemStruct:TryGetLimitType()
  local limitMallInfo = self.limitMallInfo
  if limitMallInfo and limitMallInfo.limit_type then
    return limitMallInfo.limit_type
  end
  return nil
end

function ShopItemStruct:TryGetHasNumLimitTypePercent()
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

function ShopItemStruct:TryGetLimitTimeStr(withStyle)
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

function ShopItemStruct:GetLimitMallInfo()
  return self.limitMallInfo
end

function ShopItemStruct:GetOnSellNum()
  self.shopItemCount = self.item.num == -1 and math.huge or self.item.num
  return self.shopItemCount
end

function ShopItemStruct:GetItemPurchaseLimit()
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

function ShopItemStruct:GetRawProp()
  self.rawShopProp.prop_info = self.item:GetRawPropInfo()
  return self.rawShopProp
end

function ShopItemStruct:GetRawPropInfo()
  return self.item.rawPropInfo
end

function ShopItemStruct:GetRawItemNum()
  return self.item.num
end

function ShopItemStruct:GetHeight()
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

function ShopItemStruct:GetWidth()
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

function ShopItemStruct:IsLargeItem()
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

function ShopItemStruct:GetShopPropBuyPrice()
  local buyPrice, currencyClientType = self.priceItem:GetItemShopBuyPrice()
  local discount = Server.ShopServer:GetMerchantDiscount(self.merchantId)
  local finalBuyPrice = MathUtil.GetIntegerForMultiply(buyPrice, discount, 2)
  logwarning("商品ExchangeId：", self.exchangeId, "ItemId：", self.item.id, "原价:", buyPrice, "折扣:", discount, "现价:", finalBuyPrice)
  return finalBuyPrice
end

function ShopItemStruct:GetShopLocalBuyPrice()
  local buyPrice, currencyClientType = Server.ShopServer:GetShopOriginBuyPrice(self.item.id)
  local discount = Server.ShopServer:GetMerchantDiscount(self.merchantId)
  local finalBuyPrice = MathUtil.GetIntegerForMultiply(buyPrice, discount, 2)
  return finalBuyPrice
end

function ShopItemStruct:GetShopPropCurrencyClientType()
  if self.priceItem == nil then
    return 0
  end
  local _, currencyClientType = self.priceItem:GetItemShopBuyPrice()
  return currencyClientType
end

function ShopItemStruct:GetCostList()
  return self.priceItem:GetItemCostList()
end

function ShopItemStruct:GetIsCostEnough(curBuyNum)
  return self.priceItem:GetIsCostItemEnough(curBuyNum)
end

function ShopItemStruct:GetItemCostNotEnoughList(curBuyNum)
  return self.priceItem:GetItemCostNotEnoughList(curBuyNum)
end

function ShopItemStruct:CheckIsInCostList(itemId)
  return self.priceItem:CheckIsInCostItemList(itemId)
end

function ShopItemStruct:GetCostItemIdList()
  local costItemIdList = {}
  local costItemIdNumList = self.priceItem:GetItemCostList()
  for _, idNum in ipairs(costItemIdNumList) do
    table.insert(costItemIdList, idNum.itemId)
  end
  return costItemIdList
end

function ShopItemStruct:GetExchangeType()
  return self.priceItem:GetItemExchangeType()
end

function ShopItemStruct:SetIsPanicSItem(bPanic)
  self.bPanic = bPanic
end

function ShopItemStruct:GetIsPanicSItem()
  return self.bPanic or false
end

function ShopItemStruct:SetPanicWaitingNum(num)
  self.panicWaitingNum = num
end

function ShopItemStruct:GetPanicWaitingNum()
  return self.panicWaitingNum or 0
end

function ShopItemStruct:SetIsInPanicing(bInPanicing)
  self.bInPanicing = bInPanicing
end

function ShopItemStruct:GetIsInPanicing()
  return self.bInPanicing or false
end

function ShopItemStruct:GetIsSufficient()
  return self.shopItemCount > 0
end

function ShopItemStruct:GetUnlockType()
  return self.unlockType
end

function ShopItemStruct:GetIsUnlock()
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

function ShopItemStruct:GetSafeHouseUnlockInfo()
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

function ShopItemStruct:GetUnlockLvTextBase(strVer, bNoStyle, needOriginText)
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

function ShopItemStruct:GetUnlockLvText(bNoStyle, needOriginText)
  return self:GetUnlockLvTextBase(ShopItemStruct.EPropUnlockStrVer.Normal, bNoStyle, needOriginText)
end

function ShopItemStruct:GetUnlockLvTextV2(bNoStyle, needOriginText)
  return self:GetUnlockLvTextBase(ShopItemStruct.EPropUnlockStrVer.Version2, bNoStyle, needOriginText)
end

function ShopItemStruct:GetUnlockLvRichText(bNoStyle, needOriginText)
  return self:GetUnlockLvTextBase(ShopItemStruct.EPropUnlockStrVer.Rich, bNoStyle, needOriginText)
end

function ShopItemStruct:GetSeasonLvUnlockText(strVer, bNoStyle)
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

function ShopItemStruct:GetDeviceLvUnlockText(strVer, bNoStyle, prestigeName)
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

function ShopItemStruct:GetQuestUnlockText(strVer, bNoStyle, quest)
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

function ShopItemStruct:GetLockedText(strVer, bNoStyle)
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

function ShopItemStruct:GetRebirthUnlockText(strVer, bNoStyle, boss_name)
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

function ShopItemStruct:GetRoundUnlockText(strVer, bNoStyle, roundNum)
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

function ShopItemStruct:GetSampleItem(specifyNum)
  specifyNum = setdefault(specifyNum, 1)
  local tItem = ItemBase:NewIns(self.item.id, specifyNum, self.item.gid)
  local tPropinfo = clone(self.item:GetRawPropInfo())
  tPropinfo.num = specifyNum
  tItem:SetRawPropInfo(tPropinfo)
  return tItem
end

function ShopItemStruct:GetItemID()
  return self.item and self.item.id or 0
end

function ShopItemStruct:GetItemName()
  return self.item and self.item.name or ""
end

function ShopItemStruct:GetUnlockRoundNum()
  return self.unlockRound or 0
end

function ShopItemStruct:GetArenaShopLimitNum()
  return self.arenaLimitGroupTotalNum or 0
end

function ShopItemStruct:GetArenaShopLimitType()
  return self.arenaShopLimitType or 0
end

function ShopItemStruct:GetArenaShopGroupBuyedNum()
  return self.arenaShopGroupBuyNum or 0
end

function ShopItemStruct:SetArenaShopGroupBuyedNum(num)
  self.arenaShopGroupBuyNum = num
end

function ShopItemStruct:IsArenaShopGroupMaxLimit()
  if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return false
  end
  return self.arenaLimitGroupTotalNum > 0 and self.arenaShopGroupBuyNum >= self.arenaLimitGroupTotalNum
end

function ShopItemStruct:GetLimitGroupDesTxt()
  local group_config = Facade.TableManager:GetRowByKey("MallGroupArena", self.arenaShopLimitType)
  if group_config then
    return group_config.GroupDescription
  end
  return "未找到该限购组配置信息:" .. self.arenaShopLimitType
end

function ShopItemStruct:IsGrenaItem()
  return Module.LobbySOLChallenge:CheckInSOLChallengeMode()
end

function ShopItemStruct:GetSwitchModuleID()
  return Module.Shop.Config.EUnlockId2MerchantId[self.merchantId] or 0
end

function ShopItemStruct:GetCurrentStock()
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
