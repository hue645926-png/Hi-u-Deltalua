-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.MarketServer
-- Debug sources: @MarketServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MarketServer = {}

-- Original source @MarketServer.lua, lines 15-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchPlayerInfo].<upvalue:compareFunc>
MarketServer.FetchPlayerInfo = function(lhs, rhs)
  if lhs.state ~= rhs.state then
    return lhs.state > rhs.state
  elseif lhs.event_time ~= rhs.event_time then
    return lhs.event_time > rhs.event_time
  else
    return lhs.prop.gid < rhs.prop.gid
  end
end

-- Original source @MarketServer.lua, lines 37-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:Ctor]
MarketServer.Ctor = function(self)
  self._saleList = {}
  self._mandelBrickSaleList = {}
  self._mysticalSkinSaleList = {}
  self._mysticalPendantSaleList = {}
  self._meleeWeaponSaleList = {}
  self._preorderList = {}
  self._sellingList = {}
  self._mandelBrickSellingList = {}
  self._mysticalSkinSellingList = {}
  self._mysticalPendantSellingList = {}
  self._meleeWeaponSellingList = {}
  self._boughtRecords = {}
  self._mandelBrickBoughtRecords = {}
  self._mysticalSkinBoughtRecords = {}
  self._mysticalPendantBoughtRecords = {}
  self._meleeWeaponBoughtRecords = {}
  self._soldRecords = {}
  self._mandelBrickSoldRecords = {}
  self._mysticalSkinSoldRecords = {}
  self._mysticalPendantSoldRecords = {}
  self._meleeWeaponSoldRecords = {}
  self._maxMandelBrickRackCnt = 5
  self._maxMysticalSkinRackCnt = 5
  self._maxMysticalPendantRackCnt = 5
  self._maxMeleeSkinRackCnt = 5
  self._duration = {}
  self._marketOpenTime = 0
  self._marketCloseTime = 0
  self._offShelfCd = 0
  self._sellAfterBuyCd = 0
  self._mapMainTypeSaleIdList = {}
  self.bDelayingFetchMail = false
  self._marketIsOpen = true
  self._skinQueryCd = 0
  self._rollingOrdersInfo = {}
  self._rollFailedOrdersInfo = {}
  self._maxRollWaitTime = 60
  self._bIsInMarket = false
  self._marketStateTimerRefCount = 0
  self._marketStateTimerHandle = nil
  self._bMarketOpenByTimer = nil
end

-- Original source @MarketServer.lua, lines 104-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchServerData]
MarketServer.FetchServerData = function(self)
  self._saleList = {}
  self._mandelBrickSaleList = {}
  self._mysticalSkinSaleList = {}
  self._mysticalPendantSaleList = {}
  self._meleeWeaponSaleList = {}
  self._preorderList = {}
  self._rollingOrdersInfo = {}
  self._rollFailedOrdersInfo = {}
  self:FetchTypeList({}, true)
  self:FetchPlayerInfo()
  self:FetchPreorderOrder({})
  self:FetchMarketSaleMail()
end

-- Original source @MarketServer.lua, lines 123-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:OnLoadingLogin2Frontend]
MarketServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
  if self._marketStateTimerRefCount > 0 then
    self._bMarketOpenByTimer = nil
    self:_RefreshMarketOpenStateAndRearmTimer()
  end
end

-- Original source @MarketServer.lua, lines 140-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:OnLoadingFrontend2Game]
MarketServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self._saleList = {}
  self._mandelBrickSaleList = {}
  self._mysticalSkinSaleList = {}
  self._mysticalPendantSaleList = {}
  self._meleeWeaponSaleList = {}
  self._preorderList = {}
  self._rollingOrdersInfo = {}
  self._rollFailedOrdersInfo = {}
  self:_StopMarketStateTimer()
end

-- Original source @MarketServer.lua, lines 153-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:OnInitServer]
MarketServer.OnInitServer = function(self)
  self.Events = {
    evtMarketOrderChanged = LuaEvent:NewIns("MarketServer.evtMarketOrderChanged"),
    evtMarketTypeListChanged = LuaEvent:NewIns("MarketServer.evtMarketTypeListChanged"),
    evtMandelBrickTypeListChanged = LuaEvent:NewIns("MarketServer.evtMandelBrickTypeListChanged"),
    evtMysticalSkinTypeListChanged = LuaEvent:NewIns("MarketServer.evtMysticalSkinTypeListChanged"),
    evtMysticalPendantTypeListChanged = LuaEvent:NewIns("MarketServer.evtMysticalPendantTypeListChanged"),
    evtMeleeWeaponTypeListChanged = LuaEvent:NewIns("MarketServer.evtMeleeWeaponTypeListChanged"),
    evtMarketSaleListChanged = LuaEvent:NewIns("MarketServer.evtMarketSaleListChanged"),
    evtMarketSaleListForBuyChanged = LuaEvent:NewIns("MarketServer.evtMarketSaleListForBuyChanged"),
    evtMarketLoopSaleListChanged = LuaEvent:NewIns("MarketServer.evtMarketLoopSaleListChanged"),
    evtMarketTransactionInfoChanged = LuaEvent:NewIns("MarketServer.evtMarketTransactionInfoChanged"),
    evtSellMandelBrickSucceed = LuaEvent:NewIns("MarketServer.evtSellMandelBrickSucceed"),
    evtSellMysticalSkinSucceed = LuaEvent:NewIns("MarketServer.evtSellMysticalSkinSucceed"),
    evtBuyMysticalSkinSucceed = LuaEvent:NewIns("MarketServer.evtBuyMysticalSkinSucceed"),
    evtBuyMysticalSkinFailed = LuaEvent:NewIns("MarketServer.evtBuyMysticalSkinFailed"),
    evtBuyMysticalSkinRolling = LuaEvent:NewIns("MarketServer.evtBuyMysticalSkinRolling"),
    evtMarketPullOffGoodFailed = LuaEvent:NewIns("MarketServer.evtMarketPullOffGoodFailed"),
    evtMarketPullOffGoodSucceed = LuaEvent:NewIns("MarketServer.evtMarketPullOffGoodSucceed"),
    evtRealTimeTransactionChanged = LuaEvent:NewIns("MarketServer.evtRealTimeTransactionChanged"),
    evtMarketPreorderCreated = LuaEvent:NewIns("MarketServer.evtMarketPreorderCreated"),
    evtMarketPreorderRemoved = LuaEvent:NewIns("MarketServer.evtMarketPreorderRemoved"),
    evtMarketPreorderChanged = LuaEvent:NewIns("MarketServer.evtMarketPreorderChanged"),
    evtMarketOpen = LuaEvent:NewIns("MarketServer.evtMarketOpen"),
    evtMarketClose = LuaEvent:NewIns("MarketServer.evtMarketClose")
  }
  Facade.ProtoManager:AddNtfListener("CSMarketOrderChangeNtf", self._OnCSMarketOrderChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSMarketPreBuyNtf", self._CSMarketPreBuyNtf, self)
  Facade.ProtoManager:AddNtfListener("CSMarketSkinRollPointNtf", self._CSMarketSkinRollPointNtf, self)
end

-- Original source @MarketServer.lua, lines 190-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:OnDestroyServer]
MarketServer.OnDestroyServer = function(self)
  self:_StopMarketStateTimer()
  self._marketStateTimerRefCount = 0
  self._bMarketOpenByTimer = nil
end

-- Original source @MarketServer.lua, lines 206-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:_GetSpecificTimestampBySeconds]
MarketServer.GetSpecificTimestampBySeconds = function(self, seconds)
  local currentTimestamp = Facade.ClockManager:GetLocalTimestamp()
  local date, offset
  local utc_date = os.date("!*t", currentTimestamp)
  local local_date = os.date("*t", currentTimestamp)
  local_date.isdst = false
  local physical_offset = math.floor(os.difftime(os.time(local_date), os.time(utc_date)))
  if IsBuildRegionCN() then
    date = os.date("!*t", currentTimestamp + 28800)
    offset = physical_offset - 28800
  else
    date = os.date("!*t", currentTimestamp)
    offset = physical_offset
  end
  local hours = math.floor(seconds / 3600) % 24
  local minutes = math.floor(seconds % 3600 / 60)
  local secs = seconds % 60
  date.hour = hours
  date.min = minutes
  date.sec = secs
  local targetTimestamp = os.time(date) + offset
  if seconds / 3600 >= 24 then
    targetTimestamp = targetTimestamp + 86400
  end
  return targetTimestamp
end

-- Original source @MarketServer.lua, lines 234-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMarketOpenTimePeriods]
MarketServer.GetMarketOpenTimePeriods = function(self)
  local openTime = self:GetMarketOpenTime()
  local closeTime = self:GetMarketCloseTime()
  local timePeriods = {}
  if openTime == 0 and closeTime == 0 then
    local openTimestamp = self:_GetSpecificTimestampBySeconds(0)
    local closeTimestamp = self:_GetSpecificTimestampBySeconds(86400)
    table.insert(timePeriods, {openTimestamp, closeTimestamp})
    return timePeriods
  end
  if openTime / 3600 <= 24 and closeTime / 3600 <= 24 then
    local openTimestamp = self:_GetSpecificTimestampBySeconds(openTime)
    local closeTimestamp = self:_GetSpecificTimestampBySeconds(closeTime)
    table.insert(timePeriods, {openTimestamp, closeTimestamp})
    return timePeriods
  end
  if openTime / 3600 < 24 and closeTime / 3600 > 24 then
    local openTimestamp = self:_GetSpecificTimestampBySeconds(openTime)
    local closeTimestamp = self:_GetSpecificTimestampBySeconds(closeTime)
    local timePeriod = {
      self:_GetSpecificTimestampBySeconds(0),
      closeTimestamp - 86400
    }
    local timePeriod2 = {
      openTimestamp,
      self:_GetSpecificTimestampBySeconds(86400)
    }
    table.insert(timePeriods, timePeriod)
    table.insert(timePeriods, timePeriod2)
    return timePeriods
  end
  if openTime / 3600 > 24 then
    logerror("MarketServer.GetMarketOpenTimePeriods OpenTime Config is error")
  end
end

-- Original source @MarketServer.lua, lines 265-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:JudgeMarketIsOpen]
MarketServer.JudgeMarketIsOpen = function(self)
  local bOpen = false
  local marketOpenTimePeriods = self:GetMarketOpenTimePeriods()
  if marketOpenTimePeriods and not table.isempty(marketOpenTimePeriods) then
    local now = Facade.ClockManager:GetLocalTimestamp()
    for _, timePeriod in ipairs(marketOpenTimePeriods) do
      if now >= timePeriod[1] and now <= timePeriod[2] then
        bOpen = true
        break
      end
    end
  end
  return bOpen
end

-- Original source @MarketServer.lua, lines 281-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:AcquireMarketStateTimer]
MarketServer.AcquireMarketStateTimer = function(self)
  self._marketStateTimerRefCount = self._marketStateTimerRefCount + 1
  if self._marketStateTimerRefCount == 1 then
    self._bMarketOpenByTimer = nil
    self:_RefreshMarketOpenStateAndRearmTimer()
  end
end

-- Original source @MarketServer.lua, lines 290-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:ReleaseMarketStateTimer]
MarketServer.ReleaseMarketStateTimer = function(self)
  if self._marketStateTimerRefCount <= 0 then
    return
  end
  self._marketStateTimerRefCount = self._marketStateTimerRefCount - 1
  if self._marketStateTimerRefCount == 0 then
    self:_StopMarketStateTimer()
    self._bMarketOpenByTimer = nil
  end
end

-- Original source @MarketServer.lua, lines 301-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:_StopMarketStateTimer]
MarketServer.StopMarketStateTimer = function(self)
  if self._marketStateTimerHandle then
    Timer.CancelDelay(self._marketStateTimerHandle)
    self._marketStateTimerHandle = nil
  end
end

-- Original source @MarketServer.lua, lines 310-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:_RefreshMarketOpenStateAndRearmTimer]
MarketServer.RefreshMarketOpenStateAndRearmTimer = function(self)
  self:_StopMarketStateTimer()
  local marketOpenTimePeriods = self:GetMarketOpenTimePeriods()
  if not marketOpenTimePeriods or table.isempty(marketOpenTimePeriods) then
    return
  end
  local now = Facade.ClockManager:GetLocalTimestamp()
  local bOpenNow = false
  local nextSwitchDelta
  if #marketOpenTimePeriods == 1 then
    local timePeriod = marketOpenTimePeriods[1]
    if now >= timePeriod[1] and now <= timePeriod[2] then
      bOpenNow = true
      nextSwitchDelta = timePeriod[2] - now
    elseif now < timePeriod[1] then
      bOpenNow = false
      nextSwitchDelta = timePeriod[1] - now
    elseif now > timePeriod[2] then
      bOpenNow = false
      nextSwitchDelta = timePeriod[1] + 86400 - now
    end
  elseif #marketOpenTimePeriods == 2 then
    local timePeriod1 = marketOpenTimePeriods[1]
    local timePeriod2 = marketOpenTimePeriods[2]
    if now < timePeriod1[1] then
      bOpenNow = false
      nextSwitchDelta = timePeriod1[1] - now
    elseif now >= timePeriod1[1] and now <= timePeriod1[2] then
      bOpenNow = true
      nextSwitchDelta = timePeriod1[2] - now
    elseif now >= timePeriod1[2] and now <= timePeriod2[1] then
      bOpenNow = false
      nextSwitchDelta = timePeriod2[1] - now
    elseif now >= timePeriod2[1] and now <= timePeriod2[2] then
      bOpenNow = true
      nextSwitchDelta = timePeriod2[2] - now
    elseif now > timePeriod2[2] then
      bOpenNow = false
      nextSwitchDelta = timePeriod1[1] + 86400 - now
    end
  end
  if self._bMarketOpenByTimer ~= bOpenNow then
    local bPrevOpen = self._bMarketOpenByTimer
    self._bMarketOpenByTimer = bOpenNow
    if bOpenNow then
      self.Events.evtMarketOpen:Invoke()
    else
      if bPrevOpen == true then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketClosed)
      end
      self.Events.evtMarketClose:Invoke()
    end
  end
  if nextSwitchDelta then
    self._marketStateTimerHandle = Timer.DelayCall(nextSwitchDelta + 1, function()
      self:_RefreshMarketOpenStateAndRearmTimer()
    end, self)
  end
end

-- Original source @MarketServer.lua, lines 413-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:addNonhomogeneousRecord]
MarketServer.addNonhomogeneousRecord = function(self, record, target, subRecord)
  table.insert(subRecord, 1, target)
  table.insert(record, 1, target)
  return record[1]
end

-- Original source @MarketServer.lua, lines 419-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:addBougthRecord]
MarketServer.addBougthRecord = function(self, record)
  local target = {}
  deepcopy(target, record)
  if self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MandelBrick then
    self:addHomogenizedRecord(self._boughtRecords, target, self._mandelBrickBoughtRecords)
  elseif self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MysticalSkin then
    self:addNonhomogeneousRecord(self._boughtRecords, target, self._mysticalSkinBoughtRecords)
  elseif self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MysticalPendant then
    self:addNonhomogeneousRecord(self._boughtRecords, target, self._mysticalPendantBoughtRecords)
  elseif self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MeleeWeapon then
    self:addNonhomogeneousRecord(self._boughtRecords, target, self._meleeWeaponBoughtRecords)
  end
end

-- Original source @MarketServer.lua, lines 433-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:addSoldRecord]
MarketServer.addSoldRecord = function(self, record)
  local target = {}
  deepcopy(target, record)
  if self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MandelBrick then
    self:addHomogenizedRecord(self._soldRecords, target, self._mandelBrickSoldRecords)
  elseif self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MysticalSkin then
    self:addNonhomogeneousRecord(self._soldRecords, target, self._mysticalSkinSoldRecords)
  elseif self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MysticalPendant then
    self:addNonhomogeneousRecord(self._soldRecords, target, self._mysticalPendantSoldRecords)
  elseif self:GetMarketItemType(target.show_prop_id) == EMarketSubPageType.MeleeWeapon then
    self:addNonhomogeneousRecord(self._soldRecords, target, self._meleeWeaponSoldRecords)
  end
end

-- Original source @MarketServer.lua, lines 447-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:SortSellingList]
MarketServer.SortSellingList = function(self)
  table.sort(self._sellingList, compareFunc)
  table.sort(self._mandelBrickSellingList, compareFunc)
  table.sort(self._mysticalSkinSellingList, compareFunc)
  table.sort(self._mysticalPendantSellingList, compareFunc)
  table.sort(self._meleeWeaponSellingList, compareFunc)
end

-- Original source @MarketServer.lua, lines 456-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:CheckIsInSaleList]
MarketServer.CheckIsInSaleList = function(self, itemId)
  local res = self._saleList and self._saleList[itemId] or nil
  return res
end

-- Original source @MarketServer.lua, lines 465-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMarketItemType]
MarketServer.GetMarketItemType = function(self, itemId)
  if ItemHelperTool.IsMysticalSkin(itemId) then
    return EMarketSubPageType.MysticalSkin
  elseif ItemHelperTool.IsMysticalPendant(itemId) then
    return EMarketSubPageType.MysticalPendant
  else
    local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
    local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
    local itemThirdType = ItemHelperTool.GetThirdTypeById(itemId)
    if itemMainType and itemSubType and itemThirdType and itemMainType == EItemType.Gift and itemSubType == EGiftType.BlindBoxGift and itemThirdType == EMandelBrickType.DecipheredBrick then
      return EMarketSubPageType.MandelBrick
    else
      return EMarketSubPageType.MeleeWeapon
    end
    logerror("MarketServer GetMarketItemType itemId：", itemId, " is not weaponSkin or decipheredBrick")
  end
end

-- Original source @MarketServer.lua, lines 485-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMandelBrickSaleList]
MarketServer.GetMandelBrickSaleList = function(self)
  return self._mandelBrickSaleList
end

-- Original source @MarketServer.lua, lines 490-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalSkinSaleList]
MarketServer.GetMysticalSkinSaleList = function(self)
  return self._mysticalSkinSaleList
end

-- Original source @MarketServer.lua, lines 495-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalPendantSaleList]
MarketServer.GetMysticalPendantSaleList = function(self)
  return self._mysticalPendantSaleList
end

-- Original source @MarketServer.lua, lines 500-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMeleeWeaponSaleList]
MarketServer.GetMeleeWeaponSaleList = function(self)
  return self._meleeWeaponSaleList
end

-- Original source @MarketServer.lua, lines 511-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetPropSaleInfo]
MarketServer.GetPropSaleInfo = function(self, propId, saleListInfos)
  saleListInfos = setdefault(saleListInfos, self._saleList)
  if not saleListInfos or type(saleListInfos) ~= "table" then
    return nil
  end
  if not propId or not saleListInfos[propId] then
    return nil
  end
  return saleListInfos[propId]
end

-- Original source @MarketServer.lua, lines 522-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetSellingList]
MarketServer.GetSellingList = function(self)
  return self._sellingList
end

-- Original source @MarketServer.lua, lines 526-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMandelBrickSellingList]
MarketServer.GetMandelBrickSellingList = function(self)
  return self._mandelBrickSellingList
end

-- Original source @MarketServer.lua, lines 530-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalSkinSellingList]
MarketServer.GetMysticalSkinSellingList = function(self)
  return self._mysticalSkinSellingList
end

-- Original source @MarketServer.lua, lines 534-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalPendantSellingList]
MarketServer.GetMysticalPendantSellingList = function(self)
  return self._mysticalPendantSellingList
end

-- Original source @MarketServer.lua, lines 538-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMeleeWeaponSellingList]
MarketServer.GetMeleeWeaponSellingList = function(self)
  return self._meleeWeaponSellingList
end

-- Original source @MarketServer.lua, lines 542-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMaxMandelBrickRackCnt]
MarketServer.GetMaxMandelBrickRackCnt = function(self)
  return self._maxMandelBrickRackCnt
end

-- Original source @MarketServer.lua, lines 546-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMaxMysticalSkinRackCnt]
MarketServer.GetMaxMysticalSkinRackCnt = function(self)
  return self._maxMysticalSkinRackCnt
end

-- Original source @MarketServer.lua, lines 550-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMaxMysticalPendantRackCnt]
MarketServer.GetMaxMysticalPendantRackCnt = function(self)
  return self._maxMysticalPendantRackCnt
end

-- Original source @MarketServer.lua, lines 554-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMaxMeleeWeaponRackCnt]
MarketServer.GetMaxMeleeWeaponRackCnt = function(self)
  return self._maxMeleeSkinRackCnt
end

-- Original source @MarketServer.lua, lines 558-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMarketOpenTime]
MarketServer.GetMarketOpenTime = function(self)
  return self._marketOpenTime
end

-- Original source @MarketServer.lua, lines 562-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMarketCloseTime]
MarketServer.GetMarketCloseTime = function(self)
  return self._marketCloseTime
end

-- Original source @MarketServer.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetOffShelfCd]
MarketServer.GetOffShelfCd = function(self)
  return self._offShelfCd
end

-- Original source @MarketServer.lua, lines 570-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetSellAfterBuyCd]
MarketServer.GetSellAfterBuyCd = function(self)
  return self._sellAfterBuyCd
end

-- Original source @MarketServer.lua, lines 574-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMarketIsOpen]
MarketServer.GetMarketIsOpen = function(self)
  return self._marketIsOpen
end

-- Original source @MarketServer.lua, lines 578-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetIsInMarket]
MarketServer.GetIsInMarket = function(self)
  return self._bIsInMarket
end

-- Original source @MarketServer.lua, lines 582-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetSkinQueryCd]
MarketServer.GetSkinQueryCd = function(self)
  return self._skinQueryCd
end

-- Original source @MarketServer.lua, lines 588-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetItemsById]
MarketServer.GetItemsById = function(self, itemId)
  local collectionItem = Server.CollectionServer:GetCollectionItemById(itemId, 0)
  return collectionItem
end

-- Original source @MarketServer.lua, lines 595-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetSellingOrder]
MarketServer.GetSellingOrder = function(self, orderId, sellingList)
  local target = table.find(sellingList, function(v, i)
    return v.order_id == orderId
  end)
  return target
end

-- Original source @MarketServer.lua, lines 600-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMandelBrickBoughtRecords]
MarketServer.GetMandelBrickBoughtRecords = function(self)
  return self._mandelBrickBoughtRecords
end

-- Original source @MarketServer.lua, lines 604-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMandelBrickSoldRecords]
MarketServer.GetMandelBrickSoldRecords = function(self)
  return self._mandelBrickSoldRecords
end

-- Original source @MarketServer.lua, lines 608-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalPendantBoughtRecords]
MarketServer.GetMysticalPendantBoughtRecords = function(self)
  return self._mysticalPendantBoughtRecords
end

-- Original source @MarketServer.lua, lines 612-614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalSkinBoughtRecords]
MarketServer.GetMysticalSkinBoughtRecords = function(self)
  return self._mysticalSkinBoughtRecords
end

-- Original source @MarketServer.lua, lines 616-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalSkinSoldRecords]
MarketServer.GetMysticalSkinSoldRecords = function(self)
  return self._mysticalSkinSoldRecords
end

-- Original source @MarketServer.lua, lines 620-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalPendantSoldRecords]
MarketServer.GetMysticalPendantSoldRecords = function(self)
  return self._mysticalPendantSoldRecords
end

-- Original source @MarketServer.lua, lines 624-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMeleeWeaponBoughtRecords]
MarketServer.GetMeleeWeaponBoughtRecords = function(self)
  return self._meleeWeaponBoughtRecords
end

-- Original source @MarketServer.lua, lines 628-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMeleeWeaponSoldRecords]
MarketServer.GetMeleeWeaponSoldRecords = function(self)
  return self._meleeWeaponSoldRecords
end

-- Original source @MarketServer.lua, lines 632-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMandelBrickTransactionRecords]
MarketServer.GetMandelBrickTransactionRecords = function(self)
  return self:MergeTransactionRecords(self._mandelBrickBoughtRecords, self._mandelBrickSoldRecords)
end

-- Original source @MarketServer.lua, lines 636-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalSkinTransactionRecords]
MarketServer.GetMysticalSkinTransactionRecords = function(self)
  return self:MergeTransactionRecords(self._mysticalSkinBoughtRecords, self._mysticalSkinSoldRecords)
end

-- Original source @MarketServer.lua, lines 640-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMysticalPendantTransactionRecords]
MarketServer.GetMysticalPendantTransactionRecords = function(self)
  return self:MergeTransactionRecords(self._mysticalPendantBoughtRecords, self._mysticalPendantSoldRecords)
end

-- Original source @MarketServer.lua, lines 644-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMeleeWeaponTransactionRecords]
MarketServer.GetMeleeWeaponTransactionRecords = function(self)
  return self:MergeTransactionRecords(self._meleeWeaponBoughtRecords, self._meleeWeaponSoldRecords)
end

-- Original source @MarketServer.lua, lines 648-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetTransactionRecords]
MarketServer.GetTransactionRecords = function(self)
  return self:MergeTransactionRecords(self._boughtRecords, self._soldRecords)
end

-- Original source @MarketServer.lua, lines 652-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetMaxRollWaitTime]
MarketServer.GetMaxRollWaitTime = function(self)
  return self._maxRollWaitTime
end

-- Original source @MarketServer.lua, lines 656-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetRollingOrderInfo]
MarketServer.GetRollingOrderInfo = function(self)
  return self._rollingOrdersInfo
end

-- Original source @MarketServer.lua, lines 660-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetOrderRollingStartTime]
MarketServer.GetOrderRollingStartTime = function(self, order)
  if order and order.order_id then
    if self._rollingOrdersInfo[order.order_id] then
      return self._rollingOrdersInfo[order.order_id].rollStartTime
    end
  else
    return nil
  end
end

-- Original source @MarketServer.lua, lines 670-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetRollFailedOrderInfo]
MarketServer.GetRollFailedOrderInfo = function(self)
  return self._rollFailedOrdersInfo
end

-- Original source @MarketServer.lua, lines 674-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetOrderIsRollFailed]
MarketServer.GetOrderIsRollFailed = function(self, order)
  return self._rollFailedOrdersInfo[order.order_id]
end

-- Original source @MarketServer.lua, lines 680-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:MergeTransactionRecords]
MarketServer.MergeTransactionRecords = function(self, boughtRecords, soldRecords)
  local transactionRecords = {}
  local totalRecords = {}
  local tempRecords = {}
  for _, record in ipairs(boughtRecords) do
    table.insert(tempRecords, record)
  end
  for _, record in ipairs(soldRecords) do
    table.insert(tempRecords, record)
  end
  deepcopy(totalRecords, tempRecords)
  for _, record in ipairs(totalRecords) do
    local res, idx = table.find(transactionRecords, function(v, k)
      return v.prop.id == record.prop.id and v.event_time == record.event_time and v.state == record.state and self:GetMarketItemType(record.prop.id) == EMarketSubPageType.MandelBrick
    end)
    if res then
      res.prop.num = res.prop.num + record.prop.num
      table.remove(transactionRecords, idx)
      table.insert(transactionRecords, 1, res)
    else
      table.insert(transactionRecords, record)
    end
  end
  table.sort(transactionRecords, function(lhs, rhs)
    if lhs.event_time ~= rhs.event_time then
      return lhs.event_time > rhs.event_time
    elseif lhs.state ~= rhs.state then
      return lhs.state > rhs.state
    else
      return lhs.prop.gid < rhs.prop.gid
    end
  end)
  return transactionRecords
end

-- Original source @MarketServer.lua, lines 716-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:SetRollingOrder]
MarketServer.SetRollingOrder = function(self, order)
  if order and order.order_id then
    self._rollingOrdersInfo[order.order_id] = {
      rollStartTime = Facade.ClockManager:GetLocalTimestamp()
    }
  end
end

-- Original source @MarketServer.lua, lines 724-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:RemoveRollingOrder]
MarketServer.RemoveRollingOrder = function(self, order)
  if order and order.order_id and self._rollingOrdersInfo[order.order_id] then
    self._rollingOrdersInfo[order.order_id] = nil
  end
end

-- Original source @MarketServer.lua, lines 732-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:SetRollFailedOrder]
MarketServer.SetRollFailedOrder = function(self, order)
  if order and order.order_id then
    self._rollFailedOrdersInfo[order.order_id] = order
  end
end

-- Original source @MarketServer.lua, lines 738-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:RemoveRollFailedOrder]
MarketServer.RemoveRollFailedOrder = function(self, order)
  if order and order.order_id and self._rollFailedOrdersInfo[order.order_id] then
    self._rollFailedOrdersInfo[order.order_id] = nil
  end
end

-- Original source @MarketServer.lua, lines 746-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:SetIsInMarket]
MarketServer.SetIsInMarket = function(self, bIsInMarket)
  self._bIsInMarket = bIsInMarket
end

-- Original source @MarketServer.lua, lines 754-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:_OnCSMarketOrderChangeNtf]
MarketServer.OnCSMarketOrderChangeNtf = function(self, ntf)
  loginfo("MarketServer:_OnCSMarketOrderChangeNtf")
  for _, order in ipairs(ntf.orders) do
    local curSellingOrder = self:GetSellingOrder(order.order_id, self._sellingList)
    if curSellingOrder and order.state == OrderState.OrderSold then
      local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
      if bFrontEnd and self.bDelayingFetchMail == false then
        self.bDelayingFetchMail = true
        Timer.DelayCall(ntf.withdraw_interval, function()
          self.bDelayingFetchMail = false
          self.Events.evtMarketTransactionInfoChanged:Invoke()
          self.Events.evtMarketOrderChanged:Invoke(self._sellingList)
          self:FetchMarketSaleMail()
        end, self)
      end
      
      local function orderRemoveProcess()
        local sellingOrder = self:GetSellingOrder(order.order_id, self._sellingList)
        if sellingOrder then
          table.removebyvalue(self._sellingList, sellingOrder)
        end
        local mandelBrickSellingOrder = self:GetSellingOrder(order.order_id, self._mandelBrickSellingList)
        if mandelBrickSellingOrder then
          table.removebyvalue(self._mandelBrickSellingList, mandelBrickSellingOrder)
        end
        local mysticalSkinSellingOrder = self:GetSellingOrder(order.order_id, self._mysticalSkinSellingList)
        if mysticalSkinSellingOrder then
          table.removebyvalue(self._mysticalSkinSellingList, mysticalSkinSellingOrder)
        end
        local mysticalPendantSellingOrder = self:GetSellingOrder(order.order_id, self._mysticalPendantSellingList)
        if mysticalPendantSellingOrder then
          table.removebyvalue(self._mysticalPendantSellingList, mysticalPendantSellingOrder)
        end
        local meleeWeaponSellingOrder = self:GetSellingOrder(order.order_id, self._meleeWeaponSellingList)
        if meleeWeaponSellingOrder then
          table.removebyvalue(self._meleeWeaponSellingList, meleeWeaponSellingOrder)
        end
      end
      
      local bSoldAll = order.prop.num / curSellingOrder.prop.num == 1
      if bSoldAll then
        orderRemoveProcess()
      else
        curSellingOrder.prop.num = curSellingOrder.prop.num - order.prop.num
      end
      self:addSoldRecord(order)
    end
  end
  self:SortSellingList()
end

-- Original source @MarketServer.lua, lines 813-823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:_CSMarketPreBuyNtf]
MarketServer.CSMarketPreBuyNtf = function(self, ntf)
  loginfo("MarketServer:_CSMarketPreBuyNtf")
  if ntf and ntf.prebuy_orders then
    self:UpdatePreorderOrder(ntf.prebuy_orders)
    if ntf.orders and not table.isempty(ntf.orders) then
      for _, order in ipairs(ntf.orders) do
        self:addBougthRecord(order)
      end
    end
  end
end

-- Original source @MarketServer.lua, lines 829-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:_CSMarketSkinRollPointNtf]
MarketServer.CSMarketSkinRollPointNtf = function(self, ntf)
  loginfo("MarketServer:_CSMarketSkinRollPointNtf")
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bFrontEnd then
    self:BuyMysticalSkinResProcess(ntf, nil, nil, true)
  end
end

-- Original source @MarketServer.lua, lines 840-851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchMarketSaleMail]
MarketServer.FetchMarketSaleMail = function(self)
  local function OnCSMarketWithdrawRes(res)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchMarketSaleMailFailed)
      
      return
    end
    if res.result == 0 then
    end
  end

  local req = pb.CSMarketWithdrawReq:New()
  req:Request(OnCSMarketWithdrawRes, {bShowErrTip = false, bNeedResendAfterReconnected = true})
end

-- Original source @MarketServer.lua, lines 855-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:UpdateSellingList]
MarketServer.UpdateSellingList = function(self, orders)
  for _, order in ipairs(orders) do
    local function updataSellingList(sellingList)
      local oldOrder = self:GetSellingOrder(order.order_id, sellingList)
      
      if oldOrder then
        table.removebyvalue(sellingList, oldOrder)
      end
      table.insert(sellingList, 1, order)
    end
    
    updataSellingList(self._sellingList)
    if self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MandelBrick then
      updataSellingList(self._mandelBrickSellingList)
    elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalSkin then
      updataSellingList(self._mysticalSkinSellingList)
    elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalPendant then
      updataSellingList(self._mysticalPendantSellingList)
    elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MeleeWeapon then
      updataSellingList(self._meleeWeaponSellingList)
    end
  end
  self:SortSellingList()
end

-- Original source @MarketServer.lua, lines 881-993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchPlayerInfo]
MarketServer.FetchPlayerInfo__L881_993 = function(self, bOnlyRacked)
  loginfo("MarketServer:FetchPlayerInfo")

  local function OnCSMarketGetPlayerInfoRes(res)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchMarketPlayerInfoFailed)
      return
    end
    if not bOnlyRacked then
      self._maxMandelBrickRackCnt = res.max_item_rack_cnt or self._maxMandelBrickRackCnt
      self._maxMysticalSkinRackCnt = res.max_skin_rack_cnt or self._maxMysticalSkinRackCnt
      self._maxMysticalPendantRackCnt = res.max_pendant_rack_cnt or self._maxMysticalPendantRackCnt
      self._maxMeleeSkinRackCnt = res.max_melee_skin_rack_cnt or self._maxMeleeSkinRackCnt
      self._maxRollWaitTime = res.max_roll_wait_time or self._maxRollWaitTime
      self._duration = res.durations
      self._marketOpenTime = res.open_time
      self._marketCloseTime = res.close_time
      self._offShelfCd = res.off_shelf_cd
      self._sellAfterBuyCd = res.after_buy_forbid_sell_cd
      self._marketIsOpen = res.is_open
      self._skinQueryCd = res.skin_query_cd
      self._sellingList = {}
      self._mandelBrickSellingList = {}
      self._mysticalSkinSellingList = {}
      self._mysticalPendantSellingList = {}
      self._meleeWeaponSellingList = {}
      self._boughtRecords = {}
      self._mandelBrickBoughtRecords = {}
      self._mysticalSkinBoughtRecords = {}
      self._mysticalPendantBoughtRecords = {}
      self._meleeWeaponBoughtRecords = {}
      self._soldRecords = {}
      self._mandelBrickSoldRecords = {}
      self._mysticalSkinSoldRecords = {}
      self._mysticalPendantSoldRecords = {}
      self._meleeWeaponSoldRecords = {}
      for _, order in ipairs(res.orders) do
        if order.state == OrderState.OrderBuy then
          table.insert(self._boughtRecords, order)
          if self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MandelBrick then
            table.insert(self._mandelBrickBoughtRecords, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalSkin then
            table.insert(self._mysticalSkinBoughtRecords, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalPendant then
            table.insert(self._mysticalPendantBoughtRecords, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MeleeWeapon then
            table.insert(self._meleeWeaponBoughtRecords, order)
          end
        elseif order.state == OrderState.OrderSold or order.state == OrderState.OrderPullOff then
          table.insert(self._soldRecords, order)
          if self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MandelBrick then
            table.insert(self._mandelBrickSoldRecords, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalSkin then
            table.insert(self._mysticalSkinSoldRecords, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalPendant then
            table.insert(self._mysticalPendantSoldRecords, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MeleeWeapon then
            table.insert(self._meleeWeaponSoldRecords, order)
          end
        else
          table.insert(self._sellingList, order)
          if self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MandelBrick then
            table.insert(self._mandelBrickSellingList, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalSkin then
            table.insert(self._mysticalSkinSellingList, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalPendant then
            table.insert(self._mysticalPendantSellingList, order)
          elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MeleeWeapon then
            table.insert(self._meleeWeaponSellingList, order)
          end
        end
      end
      table.sort(self._boughtRecords, compareFunc)
      table.sort(self._mandelBrickBoughtRecords, compareFunc)
      table.sort(self._mysticalSkinBoughtRecords, compareFunc)
      table.sort(self._mysticalPendantBoughtRecords, compareFunc)
      table.sort(self._meleeWeaponBoughtRecords, compareFunc)
      table.sort(self._soldRecords, compareFunc)
      table.sort(self._mandelBrickSoldRecords, compareFunc)
      table.sort(self._mysticalSkinSoldRecords, compareFunc)
      table.sort(self._mysticalPendantSoldRecords, compareFunc)
      table.sort(self._meleeWeaponSoldRecords, compareFunc)
      self:SortSellingList()
    else
      self._sellingList = {}
      self._mandelBrickSellingList = {}
      self._mysticalSkinSellingList = {}
      self._mysticalPendantSellingList = {}
      self._meleeWeaponSellingList = {}
      for _, order in ipairs(res.orders) do
        table.insert(self._sellingList, order)
        if self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MandelBrick then
          table.insert(self._mandelBrickSellingList, order)
        elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalSkin then
          table.insert(self._mysticalSkinSellingList, order)
        elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MysticalPendant then
          table.insert(self._mysticalPendantSellingList, order)
        elseif self:GetMarketItemType(order.prop.id) == EMarketSubPageType.MeleeWeapon then
          table.insert(self._meleeWeaponSellingList, order)
        end
      end
      self:SortSellingList()
      self.Events.evtMarketTransactionInfoChanged:Invoke()
      self.Events.evtMarketOrderChanged:Invoke(self._sellingList)
    end
    self.Events.evtMarketTransactionInfoChanged:Invoke()
  end

  bOnlyRacked = setdefault(bOnlyRacked, false)
  local Req = pb.CSMarketGetPlayerInfoReq:New()
  Req.only_racked = bOnlyRacked
  Req:Request(OnCSMarketGetPlayerInfoRes, {bShowErrTip = false, bNeedResendAfterReconnected = true})
end

-- Original source @MarketServer.lua, lines 998-1061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchTypeList]
MarketServer.FetchTypeList = function(self, propIds, withNums)
  loginfo("MarketServer:FetchTypeList")
  propIds = setdefault(propIds, {})
  withNums = setdefault(withNums, false)

  local function OnFetchTypeListRes(res)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchMarketGoodsFailed)
      logerror("MarketServer:FetchTypeList 拉取市场商品列表失败")
      return
    end
    loginfo("MarketServer:FetchTypeList 拉取市场商品列表成功")
    if res.type_lists then
      for _, saleType in ipairs(res.type_lists) do
        if withNums or not self._saleList[saleType.prop_id] then
          self._saleList[saleType.prop_id] = self._saleList[saleType.prop_id] or {}
          for k, v in pairs(saleType) do
            self._saleList[saleType.prop_id][k] = v
          end
          if self:GetMarketItemType(saleType.prop_id) == EMarketSubPageType.MysticalSkin then
            self._mysticalSkinSaleList[saleType.prop_id] = self._mysticalSkinSaleList[saleType.prop_id] or {}
            self._mysticalSkinSaleList[saleType.prop_id] = self._saleList[saleType.prop_id]
          elseif self:GetMarketItemType(saleType.prop_id) == EMarketSubPageType.MysticalPendant then
            self._mysticalPendantSaleList[saleType.prop_id] = self._mysticalPendantSaleList[saleType.prop_id] or {}
            self._mysticalPendantSaleList[saleType.prop_id] = self._saleList[saleType.prop_id]
          elseif self:GetMarketItemType(saleType.prop_id) == EMarketSubPageType.MandelBrick then
            self._mandelBrickSaleList[saleType.prop_id] = self._mandelBrickSaleList[saleType.prop_id] or {}
            self._mandelBrickSaleList[saleType.prop_id] = self._saleList[saleType.prop_id]
          elseif self:GetMarketItemType(saleType.prop_id) == EMarketSubPageType.MeleeWeapon then
            self._meleeWeaponSaleList[saleType.prop_id] = self._meleeWeaponSaleList[saleType.prop_id] or {}
            self._meleeWeaponSaleList[saleType.prop_id] = self._saleList[saleType.prop_id]
          end
        end
      end
      if table.isempty(propIds) then
        self.Events.evtMarketTypeListChanged:Invoke()
      elseif res.type_lists[1] and self:GetMarketItemType(res.type_lists[1].prop_id) == EMarketSubPageType.MandelBrick then
        self.Events.evtMandelBrickTypeListChanged:Invoke(res)
      elseif res.type_lists[1] and self:GetMarketItemType(res.type_lists[1].prop_id) == EMarketSubPageType.MysticalSkin then
        self.Events.evtMysticalSkinTypeListChanged:Invoke(res)
      elseif res.type_lists[1] and self:GetMarketItemType(res.type_lists[1].prop_id) == EMarketSubPageType.MysticalPendant then
        self.Events.evtMysticalPendantTypeListChanged:Invoke(res)
      elseif self:GetMarketItemType(saleType.prop_id) == EMarketSubPageType.MeleeWeapon then
        self.Events.evtMeleeWeaponTypeListChanged:Invoke(res)
      end
    end
    if table.isempty(propIds) then
      loginfo("MarketServer:FetchTypeList propIds == {}")
    end
  end

  local Req = pb.CSMarketGetTypeListReq:New()
  Req.prop_ids = propIds
  Req.with_nums = withNums
  Req:Request(OnFetchTypeListRes, {
    bShowErrTip = false,
    bNeedResendAfterReconnected = true,
    bEnableHighFrequency = true
  })
end

-- Original source @MarketServer.lua, lines 1068-1152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchSaleList]
MarketServer.FetchSaleList = function(self, propId, bLoopReq, fcallback, fetchParam)
  loginfo("MarketServer:FetchSaleList propId:", propId)

  local function OnCSMarketGetSaleListRes(res)
    if res.result ~= 0 then
      if res.result == Err.MarketPropCanNotSell then
        logerror("MarketServer:FetchSaleList ", propId, " Cannot sell!")
      end
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchMarketGoodsFailed)
      return
    end
    if self._saleList[propId] and res.sale_list_info then
      local sale_lists = {}
      if res.sale_list_info.sale_lists then
        local sale_lists = {}
        for _, value in ipairs(res.sale_list_info.sale_lists) do
          if 0 < value.selling_num then
            table.insert(sale_lists, value)
          end
        end
        res.sale_list_info.sale_lists = sale_lists
      end
      local saleListInfos = {}
      for k, v in pairs(self._saleList[propId]) do
        if res.sale_list_info[k] then
          self._saleList[propId][k] = res.sale_list_info[k]
        end
      end
      self._saleList[propId].cur_num = res.sale_list_info.curr_selling_total_num or 0
      self._saleList[propId].min_price = res.sale_list_info.sale_lists[1] and res.sale_list_info.sale_lists[1].price or 0
      saleListInfos[propId] = saleListInfos[propId] or {}
      for k, v in pairs(self._saleList[propId]) do
        saleListInfos[propId][k] = v
      end
      for k, v in pairs(res.sale_list_info) do
        saleListInfos[propId][k] = v
      end
      saleListInfos[propId].cur_num = res.sale_list_info.curr_selling_total_num or 0
      saleListInfos[propId].min_price = res.sale_list_info.sale_lists[1] and res.sale_list_info.sale_lists[1].price or 0
      if bLoopReq then
        self.Events.evtMarketLoopSaleListChanged:Invoke(saleListInfos[propId])
      elseif fetchParam then
        self.Events.evtMarketSaleListForBuyChanged:Invoke(saleListInfos[propId])
      else
        self.Events.evtMarketSaleListChanged:Invoke(saleListInfos[propId])
      end
      if fcallback then
        fcallback(saleListInfos[propId])
      end
    end
  end

  if not self:CheckIsInSaleList(propId) then
    logerror("MarketServer:FetchSaleList 该id不在市场出售", propId)
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketDataRequestIsEmpty)
    return
  end
  local Req = pb.CSMarketGetSaleListReq:New()
  Req.info = pb.CSMarketGetSaleListInfo:New()
  Req.info.prop_id = propId
  Req.info.rarity = fetchParam and fetchParam.rarityId and fetchParam.rarityId or 0
  Req.info.pendant_rarity1 = fetchParam and fetchParam.colorId and fetchParam.colorId or 0
  Req.info.pendant_rarity2 = fetchParam and fetchParam.patternId and fetchParam.patternId or 0
  Req.info.pendant_rarity3 = fetchParam and fetchParam.attachmentId and fetchParam.attachmentId or 0
  Req.info.material_id_list = fetchParam and fetchParam.materialIds and fetchParam.materialIds or {}
  Req.info.color_id_list = fetchParam and fetchParam.colorIds and fetchParam.colorIds or {}
  Req.info.special_type_id = fetchParam and fetchParam.specialTypeId and fetchParam.specialTypeId or 0
  Req.info.skip = fetchParam and fetchParam.page and fetchParam.page or 1
  Req.info.wear_low = fetchParam and fetchParam.minWear and fetchParam.minWear or 0
  Req.info.wear_high = fetchParam and fetchParam.maxWear and fetchParam.maxWear or 0
  Req.info.publicity_eriod_type = fetchParam and fetchParam.noticeType and fetchParam.noticeType or 0
  Req.info.price_low = fetchParam and fetchParam.minPrice and fetchParam.minPrice or 0
  Req.info.price_high = fetchParam and fetchParam.maxPrice and fetchParam.maxPrice or 0
  Req.info.order = fetchParam and fetchParam.sortType and fetchParam.sortType or 0
  Req:Request(OnCSMarketGetSaleListRes, {bShowErrTip = false, bEnableHighFrequency = true})
  return
end

-- Original source @MarketServer.lua, lines 1160-1247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:DoMultiPriceBuyReq]
MarketServer.DoMultiPriceBuyReq = function(self, props, buyNum, preProps, preTotalPrice, fCallback)
  if #props == 0 then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyMarketFailedLowestPrice)
    return
  end

  local function OnCSMarketBatchBuyRes(res)
    if res.result == Err.MarketBuyIsLocked then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketIsLocked)
      return
    elseif res.result == Err.MarketBuyLimit then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketBuyExceedingLimit)
      return
    elseif res.result == Err.MarketIsNotOpen then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketIsNotOpen)
      return
    elseif res.result == Err.MarketPropNotEnough then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      self:FetchSaleList(props[1][1].prop.id)
      return
    elseif res.result == Err.MarketBuyTransactionFailed then
      local successBuyNum = 0
      for _, order in ipairs(res.orders) do
        successBuyNum = successBuyNum + order.prop.num
      end
      if successBuyNum == 0 then
        local itemName = ItemConfigTool.GetItemConfigById(props[1][1].prop.id).Name or ""
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.MarketTradingisBooming, itemName))
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyMarketSuccessSectional)
      end
    elseif res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      return
    else
      if res.orders and not table.isempty(res.orders) then
        for _, order in ipairs(res.orders) do
          self:addBougthRecord(order)
        end
      end
      local realBuyNum = 0
      local realBuyPrice = 0
      for _, order in ipairs(res.orders) do
        realBuyNum = realBuyNum + order.prop.num
        realBuyPrice = realBuyPrice + order.prop.num * order.buy_price
      end
      if realBuyNum == buyNum then
        if realBuyPrice == preTotalPrice then
          local itemInfo = ItemConfigTool.GetItemConfigById(props[1][1].prop.id)
          local itemName = itemInfo.Name
          local tipStr = ""
          if 1 < realBuyNum then
            tipStr = StringUtil.Key2StrFormat(ServerTipCode.BuyMarketItemDetail, {
              Name = itemName,
              Num = tostring(realBuyNum)
            })
          else
            tipStr = itemName
          end
          local tipTxt = ServerTipCode.BuyMarketSuccess
          LuaGlobalEvents.evtServerShowTip:Invoke(string.format(tipTxt, tipStr))
        elseif realBuyPrice < preTotalPrice then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyMarketSuccessLower)
        end
      elseif realBuyNum < buyNum then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyMarketSuccessSectional)
        if fCallback then
          fCallback(buyNum - realBuyNum)
        end
      else
        logerror("MarketServer:DoMultiPriceBuyReq realBuyNum exceeds buyNum:", realBuyNum, buyNum)
      end
    end
    self.Events.evtMarketTransactionInfoChanged:Invoke()
    self:FetchSaleList(props[1][1].prop.id)
  end

  local Req = pb.CSMarketBatchBuyReq:New()
  Req.buy_lists = {}
  for key, value in ipairs(props) do
    local info = pb.CSMarketBatchBuyReqInfo:New()
    info.prop_id = value[1].prop.id
    info.currency = value[1].buy_currency_id
    info.price = value[1].price
    info.total_num = value[2]
    table.insert(Req.buy_lists, info)
  end
  Req.not_transaction = true
  Req:Request(OnCSMarketBatchBuyRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1252-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:DoSellMandelBrickReq]
MarketServer.DoSellMandelBrickReq = function(self, props, sellNum, sellSinglePrice, duration, portion)
  local function OnCSMarketSellRes(res)
    if res.result ~= 0 then
      if res.result == Err.MarketSellIsLocked then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketIsLocked)
        
        return
      elseif res.result == Err.MarketIsNotOpen then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketIsNotOpen)
        return
      elseif res.result == Err.MarketSellLimit then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketSellExceedingLimit)
        return
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
        return
      end
    else
      local itemName = ItemConfigTool.GetItemConfigById(props[1].id).Name
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SellGoodSuccess, itemName))
      self:UpdateSellingList(res.orders)
      self.Events.evtSellMandelBrickSucceed:Invoke(res.orders)
      self:FetchSaleList(props[1].id)
    end
  end

  local Req = pb.CSMarketSellReq:New()
  Req.props = props
  Req.price = sellSinglePrice
  Req.rack_duration = duration * 24
  Req.price_step = math.floor(portion - 100)
  Req:Request(OnCSMarketSellRes, {bShowErrTip = false})
end

-- Original source @MarketServer.lua, lines 1290-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:DoBuyMysticalSkinReq]
MarketServer.DoBuyMysticalSkinReq = function(self, propInfo, buyNum)
  local function OnCSMarketBuyTRes(res)
    self:BuyMysticalSkinResProcess(res, propInfo, buyNum, false)
  end

  loginfo("MarketServer:DoBuyMysticalSkinReq Facade.ClockManager:GetLocalTimestamp() = ", Facade.ClockManager:GetLocalTimestamp())
  local Req = pb.CSMarketBuyTReq:New()
  Req.prop_id = propInfo.prop.id
  Req.currency = propInfo.buy_currency_id
  Req.price = propInfo.price
  Req.buy_num = buyNum
  Req.order_id = propInfo.order_id
  Req:Request(OnCSMarketBuyTRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1305-1371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:BuyMysticalSkinResProcess]
MarketServer.BuyMysticalSkinResProcess = function(self, res, propInfo, buyNum, bRollBuy)
  local function ShowServerTips(tipCode)
    if not self:GetIsInMarket() then
      return
    end
    if tipCode then
      LuaGlobalEvents.evtServerShowTip:Invoke(tipCode)
      return
    end
    if res then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      return
    end
  end

  if res.result == Err.MarketBuyIsLocked then
    ShowServerTips(ServerTipCode.MarketIsLocked)
    return
  elseif res.result == Err.MarketBuyLimit then
    ShowServerTips(ServerTipCode.MarketBuyExceedingLimit)
    return
  elseif res.result == Err.MarketIsNotOpen then
    ShowServerTips(ServerTipCode.MarketIsNotOpen)
    return
  elseif res.result == Err.MarketAddRollSuccess then
    self:SetRollingOrder(propInfo)
    self.Events.evtBuyMysticalSkinRolling:Invoke()
    return
  elseif res.result == Err.MarketPropNotEnough then
    ShowServerTips()
    self.Events.evtBuyMysticalSkinFailed:Invoke(bRollBuy, res.orders)
    return
  elseif res.result == Err.MarketSkinRollBuyFailed then
    for _, order in ipairs(res.orders) do
      self:RemoveRollingOrder(order)
    end
    if res.player_roll_point > 0 and 0 < res.max_roll_point then
      ShowServerTips(string.format(ServerTipCode.MarketRollBuyFailed, res.player_roll_point, res.max_roll_point))
    else
      ShowServerTips()
    end
    self.Events.evtBuyMysticalSkinFailed:Invoke(bRollBuy, res.orders)
    return
  elseif res.result ~= 0 or #res.orders == 0 then
    if bRollBuy then
      for _, order in ipairs(res.orders) do
        self:RemoveRollingOrder(order)
      end
    end
    ShowServerTips()
    self.Events.evtBuyMysticalSkinFailed:Invoke(bRollBuy, res.orders)
    return
  end
  if res.result == 0 then
    local itemInfo = ItemConfigTool.GetItemConfigById(res.orders[1].prop.id)
    local itemName = itemInfo and itemInfo.Name and itemInfo.Name or ""
    local totalNum = 0
    for _, order in ipairs(res.orders) do
      self:RemoveRollingOrder(order)
      self:addBougthRecord(order)
      totalNum = totalNum + order.prop.num
    end
    local tipStr = 1 < totalNum and StringUtil.Key2StrFormat(ServerTipCode.BuyMarketItemDetail, {
      Name = itemName,
      Num = tostring(totalNum)
    }) or itemName
    ShowServerTips(string.format(ServerTipCode.BuyAuctionSuccess, tipStr))
    self.Events.evtBuyMysticalSkinSucceed:Invoke(res.orders)
  end
end

-- Original source @MarketServer.lua, lines 1376-1409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:DoSellMysticalSkinReq]
MarketServer.DoSellMysticalSkinReq = function(self, props, sellNum, sellSinglePrice, duration, portion)
  local function OnCSMarketSellRes(res)
    if res.result ~= 0 then
      if res.result == Err.MarketSellIsLocked then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketIsLocked)
        
        return
      elseif res.result == Err.MarketSellLimit then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketSellExceedingLimit)
        return
      elseif res.result == Err.MarketIsNotOpen then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketIsNotOpen)
        return
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
        return
      end
    else
      local itemName = ItemConfigTool.GetItemConfigById(props[1].id).Name
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SellGoodSuccess, itemName))
      self:UpdateSellingList(res.orders)
      self.Events.evtSellMysticalSkinSucceed:Invoke(res.orders)
      self:FetchSaleList(props[1].id)
    end
  end

  local Req = pb.CSMarketSellReq:New()
  Req.props = props
  Req.price = sellSinglePrice
  Req.rack_duration = duration * 24
  Req.price_step = math.floor(portion - 100)
  Req:Request(OnCSMarketSellRes, {bShowErrTip = false})
end

-- Original source @MarketServer.lua, lines 1415-1469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:DoPullOffGoodReq]
MarketServer.DoPullOffGoodReq = function(self, order, pullOffNum)
  local function OnCSMarketPullOffRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      
      self.Events.evtMarketPullOffGoodFailed:Invoke()
      return
    elseif res.update_order then
      local itemId = order.prop.id
      local OrderId = order.order_id
      local bIsAll = res.update_order.prop.num / order.prop.num == 1
      if bIsAll then
        local function removeOrder(sellingList)
          for i, sellingOrder in ipairs(sellingList) do
            if sellingOrder.order_id == OrderId then
              table.remove(sellingList, i)
              
              break
            end
          end
        end
        
        removeOrder(self._sellingList)
        removeOrder(self._mandelBrickSellingList)
        removeOrder(self._mysticalSkinSellingList)
        removeOrder(self._mysticalPendantSellingList)
        removeOrder(self._meleeWeaponSellingList)
      else
        local function changeOrder(sellingList)
          for i, sellingOrder in ipairs(sellingList) do
            if sellingOrder.order_id == OrderId then
              sellingOrder.prop.num = res.update_order.prop.num
              
              break
            end
          end
        end
        
        changeOrder(self._sellingList)
        changeOrder(self._mandelBrickSellingList)
        changeOrder(self._mysticalSkinSellingList)
        changeOrder(self._mysticalPendantSellingList)
        changeOrder(self._meleeWeaponSellingList)
      end
      self.Events.evtMarketPullOffGoodSucceed:Invoke()
      local itemInfo = ItemConfigTool.GetItemConfigById(itemId)
      if res.send_by_mail then
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.PullOffGoodSuccess_Mail, itemInfo.Name))
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.MarketPullOffGoodSuccess, itemInfo.Name))
      end
    end
  end

  local Req = pb.CSMarketPullOffReq:New()
  Req.order_id = order.order_id
  Req.pull_off_num = pullOffNum
  Req:Request(OnCSMarketPullOffRes, {bShowErrTip = false})
end

-- Original source @MarketServer.lua, lines 1475-1487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchRealTimeTransaction]
MarketServer.FetchRealTimeTransaction = function(self, propId)
  local function OnCSMarketGetEventRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      
      return
    else
      self.Events.evtRealTimeTransactionChanged:Invoke(res)
    end
  end

  local Req = pb.CSMarketGetEventReq:New()
  Req.prop_id = propId
  Req:Request(OnCSMarketGetEventRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1494-1526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:AddMarketCollection]
MarketServer.AddMarketCollection = function(self, saleLists, isAdd, callback)
  local function OnCSMarketWatchRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      
      if callback then
        callback(not isAdd)
      end
      return
    else
      if callback then
        callback(isAdd)
      end
      for _, saleList in ipairs(saleLists) do
        saleList.watch_state = isAdd and 1 or 0
      end
      if isAdd then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketAddCollectionSuccess)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MarketDelCollectionSuccess)
      end
    end
  end

  local Req = pb.CSMarketWatchReq:New()
  Req.orders = {}
  for _, saleList in ipairs(saleLists) do
    local order = pb.WatchOrder:New()
    order.prop_id = saleList.prop.id
    order.order_id = saleList.order_id
    table.insert(Req.orders, order)
  end
  Req.option = isAdd and 1 or 0
  Req:Request(OnCSMarketWatchRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1533-1566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchCollectionList]
MarketServer.FetchCollectionList = function(self, subPageType, fetchParam)
  loginfo("MarketServer:FetchCollectionList subPageType:", subPageType)

  local function OnCSMarketGetAndUpdateWatchListRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      return
    end
    if fetchParam then
      self.Events.evtMarketSaleListForBuyChanged:Invoke(res)
    end
  end

  local listingPropType = 0
  if subPageType == EMarketSubPageType.MysticalSkin then
    listingPropType = 1
  elseif subPageType == EMarketSubPageType.MysticalPendant then
    listingPropType = 2
  end
  local Req = pb.CSMarketGetAndUpdateWatchListReq:New()
  Req.listing_prop_type = listingPropType
  Req.info = pb.CSMarketGetSaleListInfo:New()
  Req.info.prop_id = propId
  Req.info.rarity = fetchParam and fetchParam.rarityId and fetchParam.rarityId or 0
  Req.info.pendant_rarity1 = fetchParam and fetchParam.colorId and fetchParam.colorId or 0
  Req.info.pendant_rarity2 = fetchParam and fetchParam.patternId and fetchParam.patternId or 0
  Req.info.pendant_rarity3 = fetchParam and fetchParam.attachmentId and fetchParam.attachmentId or 0
  Req.info.skip = fetchParam and fetchParam.page and fetchParam.page or 1
  Req.info.wear_low = fetchParam and fetchParam.minWear and fetchParam.minWear or 0
  Req.info.wear_high = fetchParam and fetchParam.maxWear and fetchParam.maxWear or 0
  Req.info.publicity_eriod_type = fetchParam and fetchParam.noticeType and fetchParam.noticeType or 0
  Req.info.price_low = fetchParam and fetchParam.minPrice and fetchParam.minPrice or 0
  Req.info.price_high = fetchParam and fetchParam.maxPrice and fetchParam.maxPrice or 0
  Req.info.order = fetchParam and fetchParam.sortType and fetchParam.sortType or 0
  Req:Request(OnCSMarketGetAndUpdateWatchListRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1574-1595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:DoPreorderBuyReq]
MarketServer.DoPreorderBuyReq = function(self, itemId, buyNum, buyPrice, bSpecialPrice)
  loginfo("MarketServer:DoPreorderBuyReq")

  local function OnCSMarketPreBuyRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      return
    else
      self:UpdatePreorderOrder(res.orders)
      if res.orders and res.orders[1] then
        self.Events.evtMarketPreorderCreated:Invoke(res.orders[1].prop_id)
      end
    end
  end

  local saleInfo = self:GetPropSaleInfo(itemId)
  local Req = pb.CSMarketPreBuyReq:New()
  Req.prop_id = itemId
  Req.currency = saleInfo and saleInfo.buy_currency_id and saleInfo.buy_currency_id or 0
  Req.price = buyPrice
  Req.buy_num = buyNum
  Req.is_spec_price = bSpecialPrice
  Req:Request(OnCSMarketPreBuyRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1601-1627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:CancelPreorderReq]
MarketServer.CancelPreorderReq = function(self, itemIds)
  loginfo("MarketServer:CancelPreorderReq")

  local function OnCSMarketPullOffPreBuyRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      self:FetchPreorderOrder(itemIds)
      return
    else
      self:RemovePreorderOrderByOrders(res.order)
    end
  end

  local orders = {}
  for _, itemId in ipairs(itemIds) do
    if self:GetPreorderOrder(itemId) then
      local order = pb.PullOffOrderInfo:New()
      order.order_id = self:GetPreorderOrder(itemId).order_id
      order.prop_id = self:GetPreorderOrder(itemId).prop_id
      table.insert(orders, order)
    end
  end
  if table.isempty(orders) then
    return
  end
  local Req = pb.CSMarketPullOffPreBuyReq:New()
  Req.orders = orders
  Req:Request(OnCSMarketPullOffPreBuyRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1633-1647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchPreorderOrder]
MarketServer.FetchPreorderOrder = function(self, propIds)
  loginfo("MarketServer:FetchPreorderOrder")
  propIds = setdefault(propIds, {})

  local function OnCSMarketGetAndUpdatePreBuyOrderRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      return
    else
      self:SetPreorderOrder(propIds, res.orders)
    end
  end

  local Req = pb.CSMarketGetAndUpdatePreBuyOrderReq:New()
  Req.prop_ids = propIds
  Req:Request(OnCSMarketGetAndUpdatePreBuyOrderRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1650-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:SetPreorderOrder]
MarketServer.SetPreorderOrder = function(self, propIds, orders)
  if not propIds or not orders then
    return
  end
  if table.isempty(propIds) then
    self:UpdatePreorderOrder(orders)
  else
    local pendingOrderIds = {}
    for _, propId in ipairs(propIds) do
      local bFind = false
      for _, order in ipairs(orders) do
        if order.prop_id == propId then
          self._preorderList[propId] = self._preorderList[propId] or {}
          for k, v in pairs(order) do
            self._preorderList[propId][k] = v
          end
          self.Events.evtMarketPreorderChanged:Invoke(self._preorderList[propId].prop_id)
          bFind = true
        end
        if bFind then
          break
        end
      end
      if not bFind then
        table.insert(pendingOrderIds, propId)
      end
    end
    self:RemovePreorderOrderByIds(pendingOrderIds)
  end
end

-- Original source @MarketServer.lua, lines 1681-1703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:UpdatePreorderOrder]
MarketServer.UpdatePreorderOrder = function(self, orders)
  if orders then
    local finishedOrders = {}
    local unfinishedOrders = {}
    for _, order in ipairs(orders) do
      if order.succ_buy_num == order.pre_buy_num then
        table.insert(finishedOrders, order)
      else
        table.insert(unfinishedOrders, order)
      end
    end
    self:RemovePreorderOrderByOrders(finishedOrders)
    for _, unfinishedOrder in ipairs(unfinishedOrders) do
      self._preorderList[unfinishedOrder.prop_id] = self._preorderList[unfinishedOrder.prop_id] or {}
      for k, v in pairs(unfinishedOrder) do
        self._preorderList[unfinishedOrder.prop_id][k] = v
      end
      self.Events.evtMarketPreorderChanged:Invoke(self._preorderList[unfinishedOrder.prop_id].prop_id)
    end
  end
end

-- Original source @MarketServer.lua, lines 1705-1713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:RemovePreorderOrderByOrders]
MarketServer.RemovePreorderOrderByOrders = function(self, orders)
  if orders and not table.isempty(orders) then
    local pendingOrderIds = {}
    for _, order in ipairs(orders) do
      table.insert(pendingOrderIds, order.prop_id)
    end
    self:RemovePreorderOrderByIds(pendingOrderIds)
  end
end

-- Original source @MarketServer.lua, lines 1715-1722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:RemovePreorderOrderByIds]
MarketServer.RemovePreorderOrderByIds = function(self, propIds)
  if propIds and not table.isempty(propIds) then
    for _, propId in ipairs(propIds) do
      self._preorderList[propId] = nil
      self.Events.evtMarketPreorderRemoved:Invoke(propId)
    end
  end
end

-- Original source @MarketServer.lua, lines 1724-1726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:GetPreorderOrder]
MarketServer.GetPreorderOrder = function(self, itemId)
  return self._preorderList[itemId]
end

-- Original source @MarketServer.lua, lines 1728-1742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchRollResultDetail]
MarketServer.FetchRollResultDetail = function(self, orderId, fCallback)
  local function OnCSMarketGetRollResultDetailRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      
      return
    elseif fCallback then
      fCallback(res.roll_result_info)
    end
  end

  local Req = pb.CSMarketGetRollResultDetailReq:New()
  Req.order_id = orderId
  Req:Request(OnCSMarketGetRollResultDetailRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1744-1757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchRollResultList]
MarketServer.FetchRollResultList = function(self, fCallback)
  local function OnCSMarketGetRollResultListRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      
      return
    elseif fCallback then
      fCallback(res.orders)
    end
  end

  local Req = pb.CSMarketGetRollResultListReq:New()
  Req:Request(OnCSMarketGetRollResultListRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @MarketServer.lua, lines 1762-1776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MarketServer][string:FetchMarketGetSkinRank]
MarketServer.FetchMarketGetSkinRank = function(self, propId, fCallback)
  local function OnCSMarketGetSkinRankRes(res)
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      
      return
    elseif fCallback then
      fCallback(res)
    end
  end

  local Req = pb.CSMarketGetSkinRankReq:New()
  Req.prop_id = propId
  Req:Request(OnCSMarketGetSkinRankRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

return MarketServer
