-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.AuctionServer
-- Debug sources: @AuctionServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AuctionServer = {}

-- Original source @AuctionServer.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchSaleListBatchEx].<upvalue:log>
AuctionServer.FetchSaleListBatchEx = function(...)
  print("lzw", "[AuctionServer]", ...)
end

-- Original source @AuctionServer.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:_OnCSAuctionOrderChangeNtf].<upvalue:compareFunc>
AuctionServer.OnCSAuctionOrderChangeNtf = function(lhs, rhs)
  if lhs.state ~= rhs.state then
    return lhs.state > rhs.state
  elseif lhs.event_time ~= rhs.event_time then
    return lhs.event_time > rhs.event_time
  else
    return lhs.prop.gid < rhs.prop.gid
  end
end

-- Original source @AuctionServer.lua, lines 37-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:addRecord]
AuctionServer.addRecord = function(self, t, target)
  local res, resIdx = table.find(t, function(v, i)
    local srcData = os.date("*t", v.event_time)
    local destData = os.date("*t", target.event_time)
    return v.prop.id == target.prop.id and v.price_curreny == target.price_curreny and v.price == target.price and srcData.year == destData.year and srcData.month == destData.month and srcData.day == destData.day
  end)
  if res then
    res.prop.num = res.prop.num + target.prop.num
    table.remove(t, resIdx)
    table.insert(t, 1, res)
    return res
  else
    table.insert(t, 1, target)
    return t[1]
  end
end

-- Original source @AuctionServer.lua, lines 63-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:addBougthRecordExternal]
AuctionServer.addBougthRecordExternal = function(self, orders)
  if orders and not table.isempty(orders) then
    for _, order in ipairs(orders) do
      self:addBougthRecord(order)
    end
    self.Events.evtPlayerInfoChanged:Invoke()
  end
end

-- Original source @AuctionServer.lua, lines 73-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:addBougthRecord]
AuctionServer.addBougthRecord = function(self, record)
  local target = {}
  deepcopy(target, record)
  self:addRecord(self._boughtRecords, target)
end

-- Original source @AuctionServer.lua, lines 79-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:addSoldRecord]
AuctionServer.addSoldRecord = function(self, record)
  local target = {}
  deepcopy(target, record)
  self:addRecord(self._soldRecords, target)
end

-- Original source @AuctionServer.lua, lines 88-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:Ctor]
AuctionServer.Ctor = function(self)
  self._saleList = {}
  self._mapMainTypeSaleIdList = {}
  self._sellingList = {}
  self._boughtRecords = {}
  self._soldRecords = {}
  self._mapRackSlotInfo = {}
  self._mapRackSlotInfo.maxRackCnt = 1
  self._mapRackSlotInfo.initRackCnt = 1
  self._mapRackSlotInfo.gm_slot = 0
  self._mapRackSlotInfo.safehouse_slot = 0
  self._mapRackSlotInfo.right_card_slot = 0
  self._mapRackSlotInfo.right_card_expire_time = 0
  self._mapItemId2AuctionPrice = {}
  self._mapTaxConfig = {}
  self._duration = {}
  self.bDelayingFetchMail = false
  self._maxSellOrderNumPerWeek = 0
  self._curSellOrderNumPerWeek = 0
end

-- Original source @AuctionServer.lua, lines 123-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchServerData]
AuctionServer.FetchServerData = function(self)
  self._saleList = {}
  self.allIdPrefixes = {
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9
  }
  self:FetchTypeList({}, true)
  self:FetchPlayerInfo()
  self:FetchGameItemAuctionPrice()
  self:FetchAuctionSaleMail()
end

-- Original source @AuctionServer.lua, lines 133-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:RecoverServerData]
AuctionServer.RecoverServerData = function(self)
  loginfo("AuctionServer:RecoverServerData")
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bFrontEnd then
    self:FetchServerData()
  end
end

-- Original source @AuctionServer.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:OnLoadingLogin2Frontend]
AuctionServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @AuctionServer.lua, lines 153-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:OnLoadingFrontend2Game]
AuctionServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self._saleList = {}
  self._mapItemId2AuctionPrice = {}
  self._mapMainTypeSaleIdList = {}
  self._boughtRecords = {}
  self._sellingList = {}
  self._soldRecords = {}
end

-- Original source @AuctionServer.lua, lines 162-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:OnInitServer]
AuctionServer.OnInitServer = function(self)
  self.Events = {
    evtAuctionOrderChanged = LuaEvent:NewIns("AuctionServer.evtAuctionOrderChanged"),
    evtAuctionWithdrawFinished = LuaEvent:NewIns("AuctionServer.evtAuctionWithdrawFinished"),
    evtSellGoodSucceed = LuaEvent:NewIns("AuctionServer.evtSellGoodSucceed"),
    evtSellGoodFailed = LuaEvent:NewIns("AuctionServer.evtSellGoodFailed"),
    evtPullOffGoodSucceed = LuaEvent:NewIns("AuctionServer.evtPullOffGoodSucceed"),
    evtPullOffGoodFailed = LuaEvent:NewIns("AuctionServer.evtPullOffGoodFailed"),
    evtResellGoodSucceed = LuaEvent:NewIns("AuctionServer.evtResellGoodSucceed"),
    evtResellGoodFailed = LuaEvent:NewIns("AuctionServer.evtResellGoodFailed"),
    evtBuyGoodSucceed = LuaEvent:NewIns("AuctionServer.evtBuyGoodSucceed"),
    evtTypeListChanged = LuaEvent:NewIns("AuctionServer.evtTypeListChanged"),
    evtSaleListChanged = LuaEvent:NewIns("AuctionServer.evtSaleListChanged"),
    evtSaleListChangedFailed = LuaEvent:NewIns("AuctionServer.evtSaleListChangedFailed"),
    evtSaleListBatchChanged = LuaEvent:NewIns("AuctionServer.evtSaleListBatchChanged"),
    evtSaleListBatchChangedFailed = LuaEvent:NewIns("AuctionServer.evtSaleListBatchChangedFailed"),
    evtCollectListFull = LuaEvent:NewIns("AuctionServer.evtCollectListFull"),
    evtPlayerInfoChanged = LuaEvent:NewIns("AuctionServer.evtPlayerInfoChanged"),
    evtFetchPropSaleHistory = LuaEvent:NewIns("AuctionServer.evtFetchPropSaleHistory"),
    evtBatchBuyGoodPromiseAllProcess = LuaEvent:NewIns("AuctionServer.evtBatchBuyGoodPromiseAllProcess"),
    evtGenCollectionList = LuaEvent:NewIns("AuctionServer.evtGenCollectionList"),
    evtBuyPerformanceProcess = LuaEvent:NewIns("AuctionServer.evtBuyPerformanceProcess"),
    evtOnCSAuctionGetSaleListBatchRes = LuaEvent:NewIns("AuctionServer.evtOnCSAuctionGetSaleListBatchRes"),
    evtRackSlotInfoChanged = LuaEvent:NewIns("AuctionServer.evtRackSlotInfoChanged")
  }
  Facade.ProtoManager:AddNtfListener("CSAuctionOrderChangeNtf", self._OnCSAuctionOrderChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSAuctionGMNtf", self._OnCSAuctionGMNtf, self)
  self:AddLuaEvent(Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Auction, self._OnInitRackCntChange, self)
  self:AddLuaEvent(Server.CollectionServer.Events.evtCollectionUsePropSucess, self._OnCollectionUsePropSucess, self)
end

-- Original source @AuctionServer.lua, lines 196-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:OnDestroyServer]
AuctionServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self:RemoveLuaEvent(Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Auction)
  self:RemoveLuaEvent(Server.CollectionServer.Events.evtCollectionUsePropSucess)
end

-- Original source @AuctionServer.lua, lines 207-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:_OnCSAuctionOrderChangeNtf]
AuctionServer.OnCSAuctionOrderChangeNtf__L207_239 = function(self, ntf)
  loginfo("AuctionServer:_OnCSAuctionOrderChangeNtf")
  for _, order in ipairs(ntf.orders) do
    local sellingOrder = self:GetSellingOrder(order.order_id)
    if sellingOrder and order.state == OrderState.OrderSold then
      local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
      if bFrontEnd and self.bDelayingFetchMail == false then
        self.bDelayingFetchMail = true
        Timer.DelayCall(ntf.withdraw_interval, function()
          self.bDelayingFetchMail = false
          self.Events.evtPlayerInfoChanged:Invoke()
          self.Events.evtAuctionOrderChanged:Invoke(self._sellingList)
          self:FetchAuctionSaleMail()
        end, self)
      end
      local bSoldAll = order.prop.num / sellingOrder.prop.num == 1
      if bSoldAll then
        table.removebyvalue(self._sellingList, sellingOrder)
      else
        sellingOrder.prop.num = sellingOrder.prop.num - order.prop.num
      end
      self:addSoldRecord(order)
    end
  end
  table.sort(self._sellingList, compareFunc)
end

-- Original source @AuctionServer.lua, lines 242-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:_OnCSAuctionGMNtf]
AuctionServer.OnCSAuctionGMNtf = function(self, ntf)
  loginfo("AuctionServer:_OnCSAuctionGMNtf")
  self._mapRackSlotInfo.maxRackCnt = ntf.player_gm_slot_num
  self.Events.evtPlayerInfoChanged:Invoke()
end

-- Original source @AuctionServer.lua, lines 248-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:_OnInitRackCntChange]
AuctionServer.OnInitRackCntChange = function(self, changeNum)
  loginfo("AuctionServer:_OnInitRackCntChange")
  self._mapRackSlotInfo.safehouse_slot = changeNum
  self._mapRackSlotInfo.maxRackCnt = self._mapRackSlotInfo.initRackCnt + changeNum
  self.Events.evtPlayerInfoChanged:Invoke()
end

-- Original source @AuctionServer.lua, lines 255-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:_OnCollectionUsePropSucess]
AuctionServer.OnCollectionUsePropSucess = function(self, res)
  loginfo("AuctionServer:_OnCollectionUsePropSucess")
  if res and res.data_change then
    for _, propChange in ipairs(res.data_change) do
      if propChange.prop and propChange.prop.id then
        local itemSubType = ItemHelperTool.GetSubTypeById(propChange.prop.id)
        if itemSubType == ECollectableType.RightsCard then
          self:FetchQueryRackSlotsInfo()
          break
        end
      end
    end
  end
end

-- Original source @AuctionServer.lua, lines 278-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetPropSaleInfo]
AuctionServer.GetPropSaleInfo = function(self, propId, durabilitylvl, saleInfos)
  saleInfos = setdefault(saleInfos, self._saleList)
  if not saleInfos or type(saleInfos) ~= "table" then
    return nil
  end
  if not propId or not saleInfos[propId] then
    return nil
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(propId)
  local itemSubType = ItemHelperTool.GetSubTypeById(propId)
  if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.Helmet or itemSubType == EEquipmentType.BreastPlate) and #saleInfos[propId] == 3 then
    if durabilitylvl ~= 1 and durabilitylvl ~= 2 and durabilitylvl ~= 3 then
      durabilitylvl = 1
    end
    return saleInfos[propId][durabilitylvl]
  end
  durabilitylvl = 0
  return saleInfos[propId][durabilitylvl]
end

-- Original source @AuctionServer.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetEquipmentSale]
AuctionServer.GetEquipmentSale = function(self, propId)
  return propId and self._saleList[propId]
end

-- Original source @AuctionServer.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetPropSaleList]
AuctionServer.GetPropSaleList = function(self)
  return self._saleList
end

-- Original source @AuctionServer.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetPropSaleIds]
AuctionServer.GetPropSaleIds = function(self)
  return table.keys(self._saleList)
end

-- Original source @AuctionServer.lua, lines 311-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSalePrice]
AuctionServer.GetSalePrice = function(self, saleInfo, num)
  if not saleInfo then
    return 0
  end
  if not saleInfo.sale_lists or not saleInfo.sale_lists[1] then
    return 0
  end
  local totalPrice = 0
  local remain = num
  for _, order in ipairs(saleInfo.sale_lists) do
    if remain > order.selling_num then
      totalPrice = totalPrice + order.price * order.selling_num
      remain = remain - order.selling_num
    else
      totalPrice = totalPrice + order.price * remain
      remain = 0
      break
    end
  end
  return totalPrice
end

-- Original source @AuctionServer.lua, lines 333-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSalePriceForShop]
AuctionServer.GetSalePriceForShop = function(self, propId, num, saleInfo)
  if not propId or not num then
    return 0
  end
  return self:GetSalePrice(saleInfo, num)
end

-- Original source @AuctionServer.lua, lines 340-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSaleIdListFromType]
AuctionServer.GetSaleIdListFromType = function(self, mainType, subType)
  if not mainType then
    return {}
  end
  local mainTypeList = self._mapMainTypeSaleIdList[mainType] or {}
  if subType then
    local subTypeList = {}
    for _, id in pairs(mainTypeList) do
      local subType2 = ItemHelperTool.GetSubTypeById(id)
      if subType2 == subType then
        table.insert(subTypeList, id)
      end
    end
    return subTypeList
  else
    return table.keys(mainTypeList)
  end
end

-- Original source @AuctionServer.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSellingList]
AuctionServer.GetSellingList = function(self)
  return self._sellingList
end

-- Original source @AuctionServer.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetMaxRackCnt]
AuctionServer.GetMaxRackCnt = function(self)
  return self._mapRackSlotInfo.maxRackCnt
end

-- Original source @AuctionServer.lua, lines 368-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetInitRackCnt]
AuctionServer.GetInitRackCnt = function(self)
  return self._mapRackSlotInfo.initRackCnt
end

-- Original source @AuctionServer.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSafehouseRackCnt]
AuctionServer.GetSafehouseRackCnt = function(self)
  return self._mapRackSlotInfo.safehouse_slot
end

-- Original source @AuctionServer.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetRightCardRackCnt]
AuctionServer.GetRightCardRackCnt = function(self)
  return self._mapRackSlotInfo.right_card_slot
end

-- Original source @AuctionServer.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetRightCardExpireTime]
AuctionServer.GetRightCardExpireTime = function(self)
  return self._mapRackSlotInfo.right_card_expire_time
end

-- Original source @AuctionServer.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetMaxSellOrderNumPerWeek]
AuctionServer.GetMaxSellOrderNumPerWeek = function(self)
  return self._maxSellOrderNumPerWeek
end

-- Original source @AuctionServer.lua, lines 388-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetCurSellOrderNumPerWeek]
AuctionServer.GetCurSellOrderNumPerWeek = function(self)
  return self._curSellOrderNumPerWeek
end

-- Original source @AuctionServer.lua, lines 392-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetBoughtRecords]
AuctionServer.GetBoughtRecords = function(self)
  return self._boughtRecords
end

-- Original source @AuctionServer.lua, lines 396-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSoldRecords]
AuctionServer.GetSoldRecords = function(self)
  return self._soldRecords
end

-- Original source @AuctionServer.lua, lines 400-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetDurationByIndex]
AuctionServer.GetDurationByIndex = function(self, index)
  return self._duration and self._duration[index]
end

-- Original source @AuctionServer.lua, lines 406-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetShelveFee]
AuctionServer.GetShelveFee = function(self, item, curPrice, curNum, durationIndex, discount, feeArgs)
  local sysPrice = self:GetGameItemAuctionPrice(item)
  local fee = {}
  self._shelveFeeFactorI = feeArgs.ti
  self._shelveFeeFactorR = feeArgs.tr
  self._shelveFeeFactorP = feeArgs.tp
  self._shelveFeeFactorQ = feeArgs.tq
  local taxId = feeArgs.tax_id
  local tax, isMax = self:GetTax(taxId, curPrice, sysPrice)
  if isMax then
    logerror("taxCalculate isMax itemid, taxId, curPrice, sysPrice, tax = ", item.id, taxId, curPrice, sysPrice, tax)
    if item.id and taxId and curPrice and sysPrice and tax and sysPrice <= 0 then
      local errStr = string.format("taxCalculate isMax curTime, itemid, taxId, curPrice, sysPrice, tax = %s, %s, %s, %s, %s, %s", Facade.ClockManager:GetLocalTimestamp(), item.id, taxId, curPrice, sysPrice, tax)
      LogAnalysisTool.DoSendAuctionShelveFeeErrorLog(errStr, item.id)
    end
  end
  loginfo("taxCalculate taxId, curPrice, sysPrice, tax = ", taxId, curPrice, sysPrice, tax)
  local taxFee = tax and math.ceil(tax * ((100 - discount) / 100)) * curNum or 0
  loginfo("taxCalculate taxFee = tax and math.ceil(tax * ((100 - discount) / 100)) * curNum or 0 = ", taxFee)
  local managementFee = sysPrice and curPrice and self._shelveFeeFactorQ and math.max(sysPrice * 1 / 100, curPrice * self._shelveFeeFactorQ) * curNum or 0
  fee.tax = taxFee
  fee.management = math.ceil(managementFee)
  return fee
end

-- Original source @AuctionServer.lua, lines 442-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSameTypeItems]
AuctionServer.GetSameTypeItems = function(self, item)
  local targetItem = Server.InventoryServer:GetItemByGid(item.gid)
  local ret = {targetItem}
  local playerItems
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    local function conditionFunc(item)
      return item.InSlot:IsDepositorySlot()
    end
    
    playerItems = Server.InventoryServer:GetItemsByCondition(conditionFunc)
    for _, eachItem in ipairs(playerItems) do
      if eachItem.id == item.id and eachItem.gid ~= item.gid and self:CheckPropCanSell(eachItem) then
        table.insert(ret, eachItem)
      end
    end
  else
    playerItems = Server.InventoryServer:GetItemsIterator(ESlotGroup.Player)
    for _, eachItem in playerItems, nil, nil do
      if eachItem.id == item.id and eachItem.gid ~= item.gid and self:CheckPropCanSell(eachItem) then
        table.insert(ret, eachItem)
      end
    end
  end
  return ret
end

-- Original source @AuctionServer.lua, lines 470-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetItemsById]
AuctionServer.GetItemsById = function(self, id)
  local ret = {}
  local playerItems
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    local function conditionFunc(item)
      return item.InSlot:IsDepositorySlot()
    end
    
    playerItems = Server.InventoryServer:GetItemsByCondition(conditionFunc)
    for _, eachItem in ipairs(playerItems) do
      if eachItem.id == id and self:CheckPropCanSell(eachItem) then
        table.insert(ret, eachItem)
      end
    end
  else
    playerItems = Server.InventoryServer:GetItemsIterator(ESlotGroup.Player)
    for _, eachItem in playerItems, nil, nil do
      if eachItem.id == id and self:CheckPropCanSell(eachItem) then
        table.insert(ret, eachItem)
      end
    end
  end
  return ret
end

-- Original source @AuctionServer.lua, lines 497-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSameArmorItems]
AuctionServer.GetSameArmorItems = function(self, item)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local durabilityMaxValue = equipmentFeature:GetDurabilityMaxValue()
  local ret = {item}
  local playerItems
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    local function conditionFunc(item)
      return item.InSlot:IsDepositorySlot()
    end
    
    playerItems = Server.InventoryServer:GetItemsByCondition(conditionFunc)
    for _, eachItem in ipairs(playerItems) do
      if eachItem.id == item.id and eachItem.gid ~= item.gid and self:CheckPropCanSell(eachItem) and self:CheckEquipmentFullDurability(eachItem) then
        local eachEquipmentFeature = eachItem:GetFeature(EFeatureType.Equipment)
        local eachDurabilityMaxValue = eachEquipmentFeature:GetDurabilityMaxValue()
        if durabilityMaxValue == eachDurabilityMaxValue then
          table.insert(ret, eachItem)
        end
      end
    end
  else
    playerItems = Server.InventoryServer:GetItemsIterator(ESlotGroup.Player)
    for _, eachItem in playerItems, nil, nil do
      if eachItem.id == item.id and eachItem.gid ~= item.gid and self:CheckPropCanSell(eachItem) and self:CheckEquipmentFullDurability(eachItem) then
        local eachEquipmentFeature = eachItem:GetFeature(EFeatureType.Equipment)
        local eachDurabilityMaxValue = eachEquipmentFeature:GetDurabilityMaxValue()
        if durabilityMaxValue == eachDurabilityMaxValue then
          table.insert(ret, eachItem)
        end
      end
    end
  end
  return ret
end

-- Original source @AuctionServer.lua, lines 534-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckPropCanSell]
AuctionServer.CheckPropCanSell = function(self, item, bShowTip, bIgnoreDurability)
  if not item then
    loginfo("AuctionServer:CheckPropCanSell - 无效道具")
    return false
  end
  if not self:CheckIsInSaleList(item.id) then
    if bShowTip then
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SellNotAvailableForSaleAtAuctionItemNotAllowed, item.name))
    end
    return false
  end
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsPoorWeapon() then
    if bShowTip then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellPoorWeaponNotAllowed)
    end
    loginfo("AuctionServer:CheckPropCanSell - 磨损的武器不能上架拍卖行")
    return false
  end
  if item:CheckIsBind() then
    if item.components and next(item.components) then
      local bCanNotSell = true
      local itemComponents = {}
      self:GetComponents(item.components, itemComponents)
      for _, comp in pairs(itemComponents) do
        local id = comp.prop_data.id
        if not UAssembleWeaponDataLibrary.IsVirutalPartItem(id) and comp.prop_data.bind_type == PropBindingType.BindingNotBind and (not Server.ShopServer:CheckIfHasPrice(id) or not not self:CheckIsInSaleList(id)) then
          bCanNotSell = false
          break
        end
      end
      if bCanNotSell then
        if bShowTip then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellBindItemNotAllowed)
        end
        loginfo("AuctionServer:CheckPropCanSell - 物品及其组件全为绑定或不能出售，不允许出售")
        return false
      end
    else
      if bShowTip then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellBindItemNotAllowed)
      end
      loginfo("AuctionServer:CheckPropCanSell - 绑定的物品不允许出售")
      return false
    end
  end
  if not self:CheckEquipmentCanSell(item, bIgnoreDurability) then
    if bShowTip then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellLowDurabilityIsBelowTheMinimum)
    end
    return false
  end
  if not self:CheckHealthOrKeyCanSell(item) then
    if bShowTip then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellLowDurabilityItemNotAllowed)
    end
    return false
  end
  local res, _ = table.find(self._saleList, function(v, k)
    return k == item.id
  end)
  if not res then
    if bShowTip then
      local TipText = string.format(ServerTipCode.SellNotSellableItemNotAllowed, item.name)
      LuaGlobalEvents.evtServerShowTip:Invoke(TipText)
    end
    loginfo("AuctionServer:CheckPropCanSell - 不可交易")
    return false
  end
  loginfo("AuctionServer:CheckPropCanSell - 可以上架该道具")
  return true
end

-- Original source @AuctionServer.lua, lines 632-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckEquipmentLevel]
AuctionServer.CheckEquipmentLevel = function(self, item)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  local healthFeature = item:GetFeature(EFeatureType.Health)
  local keyFeature = item:GetFeature(EFeatureType.Key)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    local armorInfo
    if equipmentFeature:IsHelmet() then
      armorInfo = ItemConfigTool.GetHelmetArmorFunctionById(item.id)
    else
      armorInfo = ItemConfigTool.GetBodyArmorFunctionById(item.id)
    end
    if armorInfo then
      local rawDurability = armorInfo.MaxDurability
      local curDurability = equipmentFeature.curDurability
      local maxDurability = equipmentFeature.maxDurability
      local durabilityLvl1, durabilityLvl2, durabilityLvl3
      if rawDurability and self._saleList[item.id] and #self._saleList[item.id] == 3 and self._saleList[item.id][1].durability_ratio and self._saleList[item.id][2].durability_ratio and self._saleList[item.id][3].durability_ratio then
        durabilityLvl1 = math.floor(self._saleList[item.id][1].durability_ratio and self._saleList[item.id][1].durability_ratio * rawDurability / 100)
        durabilityLvl2 = math.floor(self._saleList[item.id][2].durability_ratio and self._saleList[item.id][2].durability_ratio * rawDurability / 100)
        durabilityLvl3 = math.floor(self._saleList[item.id][3].durability_ratio and self._saleList[item.id][3].durability_ratio * rawDurability / 100)
        if maxDurability and durabilityLvl1 and durabilityLvl2 and durabilityLvl3 then
          if maxDurability >= durabilityLvl1 then
            return 1
          elseif maxDurability >= durabilityLvl2 and maxDurability < durabilityLvl1 then
            return 2
          elseif maxDurability >= durabilityLvl3 and maxDurability < durabilityLvl2 then
            return 3
          else
            return 3
          end
        end
      end
    end
  end
  return 0
end

-- Original source @AuctionServer.lua, lines 674-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetComponents]
AuctionServer.GetComponents = function(self, itemComponentsInfo, mapComponents)
  if itemComponentsInfo and #itemComponentsInfo ~= 0 then
    for _, v in ipairs(itemComponentsInfo) do
      table.insert(mapComponents, v)
      if v.prop_data and v.prop_data.components and #v.prop_data.components ~= 0 then
        self:GetComponents(v.prop_data.components, mapComponents)
      end
    end
  end
end

-- Original source @AuctionServer.lua, lines 685-721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetPropMinimumDurability]
AuctionServer.GetPropMinimumDurability = function(self, item)
  if not self:CheckPropCanSell(item) then
    return false, nil
  end
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    local armorInfo
    if equipmentFeature:IsHelmet() then
      armorInfo = ItemConfigTool.GetHelmetArmorFunctionById(item.id)
    else
      armorInfo = ItemConfigTool.GetBodyArmorFunctionById(item.id)
    end
    if armorInfo then
      local rawDurability = armorInfo.MaxDurability
      local curDurability = equipmentFeature.curDurability
      local maxDurability = equipmentFeature.maxDurability
      local durabilityReductionRepair = armorInfo.DurabilityReductionRepair or 0
      local minimumDurability
      if not self._saleList[item.id] and self._saleList[item.id][3] and self._saleList[item.id][3].durability_ratio then
        self:FetchSaleList(item.id)
      else
        minimumDurability = math.floor(self._saleList[item.id][3].durability_ratio * rawDurability / 100)
      end
      if maxDurability and minimumDurability and maxDurability < minimumDurability then
        return false, minimumDurability
      else
        return true
      end
    else
      logerror("AuctionServer:CheckPropCanSell - 无该头盔配置", item.id, item.name)
      return true
    end
  else
    return true
  end
end

-- Original source @AuctionServer.lua, lines 724-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckIsInSaleList]
AuctionServer.CheckIsInSaleList = function(self, itemId)
  local res = self._saleList and self._saleList[itemId] or nil
  return res
end

-- Original source @AuctionServer.lua, lines 730-733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckTransactionSellIsOpenById]
AuctionServer.CheckTransactionSellIsOpenById = function(self, itemId, durabilitylvl)
  local saleInfo = self:GetPropSaleInfo(itemId, durabilitylvl)
  return self:CheckTransactionSellIsOpenBySaleInfo(saleInfo)
end

-- Original source @AuctionServer.lua, lines 735-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckTransactionSellIsOpenBySaleInfo]
AuctionServer.CheckTransactionSellIsOpenBySaleInfo = function(self, saleInfo)
  if saleInfo then
    if saleInfo.auction_vaild_time_begin and saleInfo.auction_vaild_time_end then
      if saleInfo.auction_vaild_time_begin > 0 and saleInfo.auction_vaild_time_end > 0 then
        return saleInfo.auction_vaild_time_begin <= Facade.ClockManager:GetLocalTimestamp() and Facade.ClockManager:GetLocalTimestamp() <= saleInfo.auction_vaild_time_end
      else
        return true
      end
    else
      return true
    end
  end
  return true
end

-- Original source @AuctionServer.lua, lines 750-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckEquipmentFullDurability]
AuctionServer.CheckEquipmentFullDurability = function(self, item)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) and equipmentFeature:GetDurabilityPercent() < 1 then
    return false
  else
    return true
  end
end

-- Original source @AuctionServer.lua, lines 759-791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckEquipmentCanSell]
AuctionServer.CheckEquipmentCanSell = function(self, item, bIgnoreDurability)
  bIgnoreDurability = setdefault(bIgnoreDurability, false)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    local armorInfo
    if equipmentFeature:IsHelmet() then
      armorInfo = ItemConfigTool.GetHelmetArmorFunctionById(item.id)
    else
      armorInfo = ItemConfigTool.GetBodyArmorFunctionById(item.id)
    end
    if armorInfo then
      local rawDurability = armorInfo.MaxDurability
      local curDurability = equipmentFeature.curDurability
      local maxDurability = equipmentFeature.maxDurability
      local durabilityReductionRepair = armorInfo.DurabilityReductionRepair or 0
      local durabilitylvl3
      if not self._saleList[item.id][3].durability_ratio then
        self:FetchSaleList(item.id)
      else
        durabilitylvl3 = math.floor(self._saleList[item.id][3].durability_ratio * rawDurability / 100)
      end
      if maxDurability and durabilitylvl3 and maxDurability < durabilitylvl3 and not bIgnoreDurability then
        return false
      end
    else
      logerror("AuctionServer:CheckPropCanSell - 无该头盔配置", item.id, item.name)
      return false
    end
  end
  return true
end

-- Original source @AuctionServer.lua, lines 793-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:CheckHealthOrKeyCanSell]
AuctionServer.CheckHealthOrKeyCanSell = function(self, item)
  local healthFeature = item:GetFeature(EFeatureType.Health)
  local keyFeature = item:GetFeature(EFeatureType.Key)
  if healthFeature and healthFeature.isDurabilityItem and healthFeature:GetDurabilityPercent() < 1 or keyFeature and keyFeature:GetDurabilityPercent() < 1 then
    loginfo("AuctionServer:CheckPropCanSell - 不是满耐久的物品不允许出售")
    return false
  end
  return true
end

-- Original source @AuctionServer.lua, lines 807-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSellingOrder]
AuctionServer.GetSellingOrder = function(self, orderId)
  local target = table.find(self._sellingList, function(v, i)
    return v.order_id == orderId
  end)
  return target
end

-- Original source @AuctionServer.lua, lines 814-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:_UpdateSellingList]
AuctionServer.UpdateSellingList = function(self, orders)
  for _, order in ipairs(orders) do
    local oldOrder = self:GetSellingOrder(order.order_id)
    if oldOrder then
      table.removebyvalue(self._sellingList, oldOrder)
    end
    table.insert(self._sellingList, 1, order)
  end
end

-- Original source @AuctionServer.lua, lines 828-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchPlayerInfo]
AuctionServer.FetchPlayerInfo = function(self, bOnlyRacked)
  local function OnCSAuctionGetPlayerInfoRes(res)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchPlayerInfoFailed)
      
      return
    end
    if not bOnlyRacked then
      if res.rack_slot_info then
        local rackSlotInfo = res.rack_slot_info
        self:ChangeQueryRackSlotsInfo(rackSlotInfo)
      end
      self._maxSellOrderNumPerWeek = res.max_sell_order_num_per_week and res.max_sell_order_num_per_week or self._maxSellOrderNumPerWeek
      self._curSellOrderNumPerWeek = res.cur_sell_order_num_per_weak and res.cur_sell_order_num_per_weak or self._curSellOrderNumPerWeek
      self._duration = res.durations
      self:RefreshAllOrders(res.orders)
      self._shelveFeeFactorI = math.floor(tonumber(string.format("%.4f", res.fee_arg_ti)) * 1000 + 0.5) / 1000
      self._shelveFeeFactorR = math.floor(tonumber(string.format("%.4f", res.fee_arg_tr)) * 1000 + 0.5) / 1000
    else
      self._sellingList = {}
      for _, order in ipairs(res.orders) do
        table.insert(self._sellingList, order)
      end
      table.sort(self._sellingList, compareFunc)
      self.Events.evtPlayerInfoChanged:Invoke()
      self.Events.evtAuctionOrderChanged:Invoke(self._sellingList)
    end
    self.Events.evtPlayerInfoChanged:Invoke()
  end

  bOnlyRacked = setdefault(bOnlyRacked, false)
  local Req = pb.CSAuctionGetPlayerInfoReq:New()
  Req.only_racked = bOnlyRacked
  Req:Request(OnCSAuctionGetPlayerInfoRes, {bShowErrTip = false, bNeedResendAfterReconnected = true})
end

-- Original source @AuctionServer.lua, lines 867-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:RefreshAllOrders]
AuctionServer.RefreshAllOrders = function(self, orders)
  if not orders or type(orders) ~= "table" then
    return
  end
  self._sellingList = {}
  self._boughtRecords = {}
  self._soldRecords = {}
  for _, order in ipairs(orders) do
    if order.state == OrderState.OrderBuy then
      table.insert(self._boughtRecords, order)
    elseif order.state == OrderState.OrderSold or order.state == OrderState.OrderPullOff then
      table.insert(self._soldRecords, order)
    else
      table.insert(self._sellingList, order)
    end
  end
  table.sort(self._boughtRecords, compareFunc)
  table.sort(self._soldRecords, compareFunc)
  table.sort(self._sellingList, compareFunc)
end

-- Original source @AuctionServer.lua, lines 892-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchAuctionSaleMail]
AuctionServer.FetchAuctionSaleMail = function(self)
  local function OnCSAuctionWithdrawRes(res)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchAuctionSaleMailFailed)
      
      return
    end
    if res.result == 0 then
      self.Events.evtAuctionWithdrawFinished:Invoke()
    end
  end

  local req = pb.CSAuctionWithdrawReq:New()
  req:Request(OnCSAuctionWithdrawRes, {bShowErrTip = false, bNeedResendAfterReconnected = true})
end

-- Original source @AuctionServer.lua, lines 910-963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchTypeList]
AuctionServer.FetchTypeList = function(self, propIds, withNums, callback)
  loginfo("AuctionServer:FetchTypeList")
  propIds = setdefault(propIds, {})
  withNums = setdefault(withNums, false)

  local function OnFetchTypeListRes(res)
    Server.ComparePriceServer:UpDateForceBuyChannel(res.force_buy_channel)
    if res.result ~= 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchAuctionGoodsFailed)
      logerror("AuctionServer:FetchTypeList 拉取商品列表失败 result = ", res.result)
      if callback then
        callback(res)
      end
      return
    end
    loginfo("AuctionServer:FetchTypeList 拉取商品列表成功")
    if res.type_lists then
      for _, saleType in ipairs(res.type_lists) do
        if withNums or not self._saleList[saleType.prop_id] then
          self._saleList[saleType.prop_id] = self._saleList[saleType.prop_id] or {}
          self._saleList[saleType.prop_id][saleType.durability_lvl] = self._saleList[saleType.prop_id][saleType.durability_lvl] or {}
          for k, v in pairs(saleType) do
            self._saleList[saleType.prop_id][saleType.durability_lvl][k] = v
          end
          local mainType = ItemHelperTool.GetMainTypeById(saleType.prop_id)
          declare_if_nil(self._mapMainTypeSaleIdList, mainType, {})
          self._mapMainTypeSaleIdList[mainType][saleType.prop_id] = saleType.prop_id
        end
      end
      if table.isempty(propIds) then
        self.Events.evtTypeListChanged:Invoke()
      else
        self.Events.evtTypeListChanged:Invoke(res)
      end
    end
    if res.tax_cfg then
      self:SetTaxConfig(res.tax_cfg)
    end
    if table.isempty(propIds) then
      self.Events.evtGenCollectionList:Invoke()
      loginfo("AuctionServer:FetchTypeList propIds == {}")
    end
    if callback then
      callback(res)
    end
  end

  local Req = pb.CSAuctionGetTypeListReq:New()
  Req.prop_ids = propIds
  Req.with_nums = withNums
  Req:Request(OnFetchTypeListRes, {
    bShowErrTip = false,
    bNeedResendAfterReconnected = true,
    bEnableHighFrequency = true
  })
end

-- Original source @AuctionServer.lua, lines 965-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:SetTaxConfig]
AuctionServer.SetTaxConfig = function(self, taxCfg)
  if taxCfg and type(taxCfg) == "table" and not table.isempty(taxCfg) then
    self._mapTaxConfig = {}
    for _, v in ipairs(taxCfg) do
      if v.tax_id then
        self._mapTaxConfig[v.tax_id] = self._mapTaxConfig[v.tax_id] or {}
        table.insert(self._mapTaxConfig[v.tax_id], v)
      end
    end
  end
  for _, v in pairs(self._mapTaxConfig) do
    table.sort(v, function(a, b)
      if a.percent == nil then
        return true
      elseif b.percent == nil then
        return false
      else
        return a.percent < b.percent
      end
    end)
  end
end

-- Original source @AuctionServer.lua, lines 988-996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetTax]
AuctionServer.GetTax = function(self, taxId, sellPrice, sysPrice)
  if taxId and sellPrice and sysPrice then
    local taxRate, isMax = self:GetTaxRate(taxId, sellPrice, sysPrice)
    loginfo("taxCalculate taxRate = ", taxRate)
    if taxRate then
      return math.ceil(sellPrice * taxRate / 10000), isMax
    end
  end
end

-- Original source @AuctionServer.lua, lines 998-1014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetTaxRate]
AuctionServer.GetTaxRate = function(self, taxId, sellPrice, sysPrice)
  if taxId and sellPrice and sysPrice then
    local taxConfig = self._mapTaxConfig[taxId]
    if taxConfig then
      local sellDataPercent = sellPrice / sysPrice * 100
      for i = #taxConfig, 1, -1 do
        if taxConfig[i].percent and taxConfig[i].tax_rate_ten_thousand and sellDataPercent >= taxConfig[i].percent then
          return taxConfig[i].tax_rate_ten_thousand, i == #taxConfig
        end
      end
    else
      logerror("AuctionServer:GetTaxRate taxConfig == nil, taxId = ", tostring(taxId))
    end
  end
end

-- Original source @AuctionServer.lua, lines 1020-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchGameItemAuctionPrice]
AuctionServer.FetchGameItemAuctionPrice = function(self)
  self._mapItemId2AuctionPrice = {}

  local function fOnGetSellGoodsRes(res, reqWrapperIns)
    if res.result == 0 then
      local tempItemId
      for _, prop in ipairs(res.sell_props) do
        local propItemId = prop.prop_id
        if ItemConfigTool.GetItemConfigById(propItemId) then
          if tempItemId == propItemId then
            self._mapItemId2AuctionPrice[propItemId].mapAucitonPrice[prop.durability_lvl] = {
              auctionPrice = prop.sell_price
            }
          else
            local currencyClientType = MapCurrencyId2ClientType[prop.sell_money]
            local _mapDurabilitylvlAucitonPrice = {}
            _mapDurabilitylvlAucitonPrice[prop.durability_lvl] = {
              auctionPrice = prop.sell_price
            }
            self._mapItemId2AuctionPrice[propItemId] = {currencyClientType = currencyClientType, mapAucitonPrice = _mapDurabilitylvlAucitonPrice}
            tempItemId = propItemId
          end
        end
      end
    else
      logerror("FetchGameItemAuctionPrice 拍卖行商品[出售价]协议拉取失败:")
    end
  end

  local req = pb.CSAuctionGetGameItemSellPriceReq:New()
  req:Request(fOnGetSellGoodsRes, {bShowErrTip = false, bNeedResendAfterReconnected = true})
end

-- Original source @AuctionServer.lua, lines 1054-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetGameItemAuctionPrice]
AuctionServer.GetGameItemAuctionPrice = function(self, item)
  local auctionPrice = 0
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if ItemHelperTool.GetMainTypeById(item.id) == EItemType.Receiver then
    if weaponFeature and weaponFeature:IsWeapon() then
      local function GetAuctionPriceFromPropInfo(propInfo)
        if not propInfo.num then
          loginfo("propInfo num should not be zero, id = ", propInfo.id)
          
          return 0
        end
        local num = math.max(propInfo.num, 1)
        local comTotalAuctionPrice = self:GetSimpleAuctionPrice(propInfo.id) * num
        for _, component in ipairs(propInfo.components) do
          comTotalAuctionPrice = comTotalAuctionPrice + GetAuctionPriceFromPropInfo(component.prop_data)
        end
        return comTotalAuctionPrice
      end
      
      if item.rawPropInfo then
        auctionPrice = auctionPrice + GetAuctionPriceFromPropInfo(item.rawPropInfo)
      elseif weaponFeature._rawPropInfo then
        auctionPrice = auctionPrice + GetAuctionPriceFromPropInfo(weaponFeature._rawPropInfo)
      elseif item.RawDescObj then
        auctionPrice = 0
        for key, part in pairs(item.RawDescObj:GetAllParts()) do
          auctionPrice = auctionPrice + self:GetSimpleAuctionPrice(part.ItemId) * part.Num
        end
      end
    end
  elseif equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    local durabilitylvl = self:CheckEquipmentLevel(item)
    auctionPrice = self:GetSimpleAuctionPrice(item.id, durabilitylvl)
  else
    auctionPrice = self:GetSimpleAuctionPrice(item.id)
  end
  return auctionPrice
end

-- Original source @AuctionServer.lua, lines 1094-1121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetSimpleAuctionPrice]
AuctionServer.GetSimpleAuctionPrice = function(self, itemId, durabilitylvl)
  durabilitylvl = setdefault(durabilitylvl, 0)
  local saleInfo = self:GetPropSaleInfo(itemId, durabilitylvl)
  if saleInfo then
    local itemRow = ItemConfigTool.GetItemConfigById(itemId)
    if self._mapItemId2AuctionPrice[itemId] then
      if itemRow and not itemRow.IsModelOnly then
        local sellInfo = self._mapItemId2AuctionPrice[itemId]
        if sellInfo.mapAucitonPrice[durabilitylvl] then
          if sellInfo.mapAucitonPrice[durabilitylvl].auctionPrice and 0 < sellInfo.mapAucitonPrice[durabilitylvl].auctionPrice then
            return sellInfo.mapAucitonPrice[durabilitylvl].auctionPrice
          else
            logerror("AuctionServer:GetSimpleAuctionPrice self._mapItemId2AuctionPrice[itemId] ~= nil, but self._mapItemId2AuctionPrice[itemId].mapAucitonPrice[durabilitylvl].auctionPrice <= 0, itemId = ", tostring(itemId), " auctionPrice = ", sellInfo.mapAucitonPrice[durabilitylvl].auctionPrice)
          end
        else
          logerror("AuctionServer:GetSimpleAuctionPrice self._mapItemId2AuctionPrice[itemId] ~= nil, but self._mapItemId2AuctionPrice[itemId].mapAucitonPrice[durabilitylvl] == nil, itemId = ", tostring(itemId), " durabilitylvl = ", durabilitylvl)
        end
      else
        logerror("AuctionServer:GetSimpleAuctionPrice itemRow == nil or itemRow.IsModelOnly == true, itemId = ", tostring(itemId))
      end
    else
      logerror("AuctionServer:GetSimpleAuctionPrice self._mapItemId2AuctionPrice[itemId] == nil, itemId = ", tostring(itemId))
    end
  else
    logerror("AuctionServer:GetSimpleAuctionPrice saleInfo == nil, itemId = ", tostring(itemId))
  end
  return 0
end

-- Original source @AuctionServer.lua, lines 1123-1145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:SetSimpleAuctionPrice]
AuctionServer.SetSimpleAuctionPrice = function(self, itemId, auctionPrice, guideCurrency, durabilitylvl)
  durabilitylvl = setdefault(durabilitylvl, 0)
  local itemRow = ItemConfigTool.GetItemConfigById(itemId)
  if itemRow and not itemRow.IsModelOnly then
    local sellInfo = self._mapItemId2AuctionPrice[itemId]
    if sellInfo and sellInfo.mapAucitonPrice and sellInfo.mapAucitonPrice[durabilitylvl] then
      sellInfo.mapAucitonPrice[durabilitylvl].auctionPrice = auctionPrice
    elseif sellInfo then
      sellInfo.mapAucitonPrice[durabilitylvl] = {auctionPrice = auctionPrice}
    else
      self._mapItemId2AuctionPrice[itemId] = {}
      local currencyClientType = MapCurrencyId2ClientType[guideCurrency]
      local _mapDurabilitylvlAucitonPrice = {}
      _mapDurabilitylvlAucitonPrice[durabilitylvl] = {auctionPrice = auctionPrice}
      self._mapItemId2AuctionPrice[itemId] = {currencyClientType = currencyClientType, mapAucitonPrice = _mapDurabilitylvlAucitonPrice}
    end
  end
end

-- Original source @AuctionServer.lua, lines 1150-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchQueryRackSlotsInfo]
AuctionServer.FetchQueryRackSlotsInfo = function(self)
  loginfo("AuctionServer:FetchQueryRackSlotsInfo")

  local function OnCSAuctionQueryRackSlotsInfoRes(res)
    if res.result ~= 0 then
      return
    end
    if res.info then
      local rackSlotInfo = res.info
      self:ChangeQueryRackSlotsInfo(rackSlotInfo)
      self.Events.evtRackSlotInfoChanged:Invoke()
    end
  end

  local req = pb.CSAuctionQueryRackSlotsInfoReq:New()
  req:Request(OnCSAuctionQueryRackSlotsInfoRes, {bShowErrTip = false})
end

-- Original source @AuctionServer.lua, lines 1166-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:ChangeQueryRackSlotsInfo]
AuctionServer.ChangeQueryRackSlotsInfo = function(self, rackSlotInfo)
  loginfo("AuctionServer:ChangeQueryRackSlotsInfo")
  if rackSlotInfo then
    self._mapRackSlotInfo.initRackCnt = rackSlotInfo.init_slot and rackSlotInfo.init_slot or self._mapRackSlotInfo.initRackCnt
    self._mapRackSlotInfo.gm_slot = rackSlotInfo.gm_slot and rackSlotInfo.gm_slot or self._mapRackSlotInfo.gm_slot
    self._mapRackSlotInfo.safehouse_slot = rackSlotInfo.safehouse_slot and rackSlotInfo.safehouse_slot or self._mapRackSlotInfo.safehouse_slot
    self._mapRackSlotInfo.right_card_slot = rackSlotInfo.right_card_slot and rackSlotInfo.right_card_slot or self._mapRackSlotInfo.right_card_slot
    self._mapRackSlotInfo.maxRackCnt = self._mapRackSlotInfo.initRackCnt + self._mapRackSlotInfo.gm_slot + self._mapRackSlotInfo.safehouse_slot + self._mapRackSlotInfo.right_card_slot
    self._mapRackSlotInfo.right_card_expire_time = rackSlotInfo.right_card_expire_time and rackSlotInfo.right_card_expire_time or self._mapRackSlotInfo.right_card_expire_time
  end
end

-- Original source @AuctionServer.lua, lines 1181-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchSaleListDataProcess]
AuctionServer.FetchSaleListDataProcess = function(self, saleListInfos, bChangeSelfData)
  if not saleListInfos or type(saleListInfos) ~= "table" then
    return
  end
  bChangeSelfData = setdefault(bChangeSelfData, true)
  for key, sale_list_info in ipairs(saleListInfos) do
    if sale_list_info and not table.isempty(sale_list_info.sale_lists) then
      local sale_lists = {}
      for _, order in ipairs(sale_list_info.sale_lists) do
        if order.selling_num > 0 then
          table.insert(sale_lists, order)
        end
      end
      sale_list_info.sale_lists = sale_lists
    end
  end
  local saleInfos = {}
  for key, sale_list_info in ipairs(saleListInfos) do
    self._saleList[sale_list_info.prop_id] = self._saleList[sale_list_info.prop_id] or {}
    saleInfos[sale_list_info.prop_id] = saleInfos[sale_list_info.prop_id] or {}
    if bChangeSelfData then
      self._saleList[sale_list_info.prop_id][sale_list_info.durability_lvl] = self._saleList[sale_list_info.prop_id][sale_list_info.durability_lvl] or {}
      for k, v in pairs(self._saleList[sale_list_info.prop_id][sale_list_info.durability_lvl]) do
        if sale_list_info[k] then
          self._saleList[sale_list_info.prop_id][sale_list_info.durability_lvl][k] = sale_list_info[k]
        end
      end
      local curNum = 0
      for _, v in pairs(sale_list_info.sale_lists) do
        curNum = curNum + v.selling_num
      end
      self._saleList[sale_list_info.prop_id][sale_list_info.durability_lvl].cur_num = curNum
      self._saleList[sale_list_info.prop_id][sale_list_info.durability_lvl].min_price = sale_list_info.sale_lists[1] and sale_list_info.sale_lists[1].price or 0
      self:SetSimpleAuctionPrice(sale_list_info.prop_id, sale_list_info.auction_price, sale_list_info.guide_currency, sale_list_info.durability_lvl)
    end
    saleInfos[sale_list_info.prop_id][sale_list_info.durability_lvl] = saleInfos[sale_list_info.prop_id][sale_list_info.durability_lvl] or {}
    for k, v in pairs(self._saleList[sale_list_info.prop_id][sale_list_info.durability_lvl]) do
      saleInfos[sale_list_info.prop_id][sale_list_info.durability_lvl][k] = v
    end
    for k, v in pairs(sale_list_info) do
      saleInfos[sale_list_info.prop_id][sale_list_info.durability_lvl][k] = v
    end
    local curNum = 0
    for _, v in pairs(sale_list_info.sale_lists) do
      curNum = curNum + v.selling_num
    end
    saleInfos[sale_list_info.prop_id][sale_list_info.durability_lvl].cur_num = curNum
    saleInfos[sale_list_info.prop_id][sale_list_info.durability_lvl].min_price = sale_list_info.sale_lists[1] and sale_list_info.sale_lists[1].price or 0
  end
  return saleInfos
end

-- Original source @AuctionServer.lua, lines 1249-1294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchSaleList]
AuctionServer.FetchSaleList = function(self, propId, param, fcallback)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    logerror("AuctionServer:FetchSaleList竞技场屏蔽交易行拉取")
    if fcallback then
      fcallback()
    end
    return
  end
  loginfo("AuctionServer:FetchSaleList propId:", propId)
  param = setdefault(param, {})

  local function OnCSAuctionGetSaleListRes(res)
    Server.ComparePriceServer:UpDateForceBuyChannel(res.force_buy_channel)
    if res.result ~= 0 then
      if res.result == Err.AuctionPropCanNotSell then
        logerror("AuctionServer:FetchSaleList ", propId, " Cannot sell!")
      end
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchAuctionGoodsFailed)
      self.Events.evtSaleListChangedFailed:Invoke()
      return
    end
    local saleInfos = self:FetchSaleListDataProcess(res.sale_list_infos)
    self.Events.evtSaleListChanged:Invoke(saleInfos)
    if fcallback then
      fcallback(saleInfos)
    end
  end

  if not self:CheckIsInSaleList(propId) then
    logerror("AuctionServer:FetchSaleList 该id不在拍卖行出售", propId)
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AuctionDataRequestIsEmpty)
    return
  end
  local Req = pb.CSAuctionGetSaleListReq:New()
  Req.info = pb.CSAuctionGetSaleListInfo:New()
  Req.info.prop_id = propId
  Req.info.scope = param.scope
  Req.info.attack_module = param.attackModule
  Req.info.skip = param.skip
  Req.info.limit = param.limit
  Req.prop_id = propId
  Req:Request(OnCSAuctionGetSaleListRes, {bShowErrTip = false, bEnableHighFrequency = true})
  return
end

-- Original source @AuctionServer.lua, lines 1300-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchSaleListBatch]
AuctionServer.FetchSaleListBatch = function(self, propIds, fcallback, limits, bInvokeRes, ...)
  self:FetchSaleListBatchEx(propIds, fcallback, nil, limits, bInvokeRes, ...)
end

-- Original source @AuctionServer.lua, lines 1307-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchSaleListBatchEx]
AuctionServer.FetchSaleListBatchEx__L1307_1392 = function(self, propIds, fcallback, fErrCallback, limits, bInvokeRes, ...)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    logerror("AuctionServer:FetchSaleListBatchEx竞技场屏蔽交易行拉取")
    if fcallback then
      fcallback()
    end
    return
  end
  if Server.ComparePriceServer:GetIsInAuctionFailover() then
    logwarning("AuctionServer:FetchSaleListBatchEx 容灾状态屏蔽交易行拉取")
    if fcallback then
      fcallback()
    end
    return
  end
  bInvokeRes = setdefault(bInvokeRes, true)
  log("FetchSaleListBatchEx")
  local args = {
    ...
  }
  local len_origin = select("#", ...)

  local function OnCSAuctionGetSaleListBatchRes(res)
    Server.ComparePriceServer:UpDateForceBuyChannel(res.force_buy_channel)
    if res.result ~= 0 then
      if res.result == Err.AuctionPropCanNotSell then
        logerror("AuctionServer:FetchSaleListBatchEx Cannot sell!")
      end
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.FetchAuctionGoodsFailed)
      self.Events.evtSaleListBatchChangedFailed:Invoke()
      if fErrCallback then
        fErrCallback(nil)
      end
      return
    end
    local saleInfos = self:FetchSaleListDataProcess(res.sale_lists)
    self.Events.evtSaleListBatchChanged:Invoke(saleInfos)
    if fcallback then
      fcallback(saleInfos)
    end
    if bInvokeRes then
      self.Events.evtOnCSAuctionGetSaleListBatchRes:Invoke(saleInfos, unpack(args, 1, len_origin))
    end
  end

  if propIds and limits then
    ensure(#propIds == #limits, "AuctionServer:FetchSaleListBatchEx 请求的id数量与limits数量对不上")
  end
  if propIds then
    for i = #propIds, 1, -1 do
      local id = propIds[i]
      if not self:CheckIsInSaleList(tonumber(id)) then
        logerror("AuctionServer:FetchSaleListBatchEx 该id不在拍卖行出售", id)
        table.remove(propIds, i)
        if limits and limits[i] then
          table.remove(limits, i)
        end
      end
    end
  end
  if propIds and not next(propIds) then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AuctionDataRequestIsEmpty)
    logerror("AuctionServer:FetchSaleListBatchEx 请求id数量为空")
    if fcallback then
      fcallback()
    end
    return
  end
  local Req = pb.CSAuctionGetSaleListBatchReq:New()
  Req.infos = {}
  for index, propId in ipairs(propIds) do
    local info = pb.CSAuctionGetSaleListInfo:New()
    info.prop_id = propId
    info.scope = scope
    info.attack_module = attackModule
    info.skip = skip
    info.limit = limits and limits[index] or nil
    table.insert(Req.infos, info)
  end
  Req.prop_ids = propIds
  Req:Request(OnCSAuctionGetSaleListBatchRes, {bShowErrTip = false, bEnableHighFrequency = true})
  return
end

-- Original source @AuctionServer.lua, lines 1398-1400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoBatchFetchSaleList]
AuctionServer.DoBatchFetchSaleList = function(self, propIds, fcallback, limits, groupNum)
  self:DoBatchFetchSaleListEx(propIds, fcallback, nil, limits, groupNum)
end

-- Original source @AuctionServer.lua, lines 1405-1532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoBatchFetchSaleListEx]
AuctionServer.DoBatchFetchSaleListEx = function(self, propIds, fcallback, fErrCallback, limits, groupNum)
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    logerror("AuctionServer:DoBatchFetchSaleListEx竞技场屏蔽交易行拉取")
    if fcallback then
      fcallback()
    end
    return
  end
  if Server.ComparePriceServer:GetIsInAuctionFailover() then
    logwarning("AuctionServer:DoBatchFetchSaleListEx 容灾状态屏蔽交易行拉取")
    if fcallback then
      fcallback()
    end
    return
  end
  groupNum = setdefault(groupNum, 20)

  local function splitTableIntoGroups(propIds, limits)
    local result = {}
    local group = {
      subIds = {},
      subLimits = limits and {} or nil
    }
    for i, id in ipairs(propIds) do
      local limit = limits and limits[i] or nil
      table.insert(group.subIds, id)
      if limits then
        table.insert(group.subLimits, limit)
      end
      if #group.subIds == groupNum or i == #propIds then
        table.insert(result, group)
        group = {
          subIds = {},
          subLimits = limits and {} or nil
        }
      end
    end
    return result
  end

  if propIds and limits then
    ensure(#propIds == #limits, "AuctionServer:DoBatchFetchSaleListEx 请求的id数量与limits数量对不上")
  end
  if propIds then
    for i = #propIds, 1, -1 do
      local id = propIds[i]
      if not self:CheckIsInSaleList(tonumber(id)) then
        logerror("AuctionServer:DoBatchFetchSaleListEx 该id不在拍卖行出售", id)
        table.remove(propIds, i)
        if limits and limits[i] then
          table.remove(limits, i)
        end
      end
    end
  end
  if propIds and not next(propIds) then
    logerror("AuctionServer:DoBatchFetchSaleListEx 请求id数量为空")
    if fcallback then
      fcallback()
    end
    return
  end
  local resList = {}

  local function OnCSAuctionGetSaleListBatchRes(group, res)
    local resinfo = {group = group, res = res}
    table.insert(resList, resinfo)
  end

  local promiseList = {}
  local groups = splitTableIntoGroups(propIds, limits)
  for i, group in ipairs(groups) do
    if not table.isempty(group.subIds) then
      loginfo("AuctionServer:DoBatchFetchSaleListEx Group subIds" .. i .. ": " .. table.concat(group.subIds, ", "))
      if group.subLimits then
        loginfo("AuctionServer:DoBatchFetchSaleListEx Group subLimits" .. i .. ": " .. table.concat(group.subLimits, ", "))
      end
      table.insert(promiseList, self:_PDoBatchFetchSaleListEx(group.subIds, group.subLimits):Then(function(res)
        OnCSAuctionGetSaleListBatchRes(group, res)
        loginfo("AuctionServer:_PDoBatchFetchSaleListEx 单个回包成功")
      end, function(reason)
        OnCSAuctionGetSaleListBatchRes(group, {})
        logwarning("AuctionServer:_PDoBatchFetchSaleListEx 单个回包失败")
      end))
    end
  end
  PromiseAll(promiseList):Then(function(res)
    local saleInfos = {}
    for _, resinfo in ipairs(resList) do
      if resinfo.res then
        for id, saleInfo in pairs(resinfo.res) do
          saleInfos[id] = saleInfo
        end
      end
    end
    if fcallback then
      fcallback(saleInfos)
    end
    loginfo("AuctionServer:DoBatchFetchSaleListEx 全部回包成功")
    self.Events.evtOnCSAuctionGetSaleListBatchRes:Invoke(saleInfos)
  end, function(reasons)
    local saleInfos = {}
    for _, resinfo in ipairs(resList) do
      if resinfo.res then
        for id, saleInfo in pairs(resinfo.res) do
          saleInfos[id] = saleInfo
        end
      end
    end
    logwarning("AuctionServer:DoBatchFetchSaleListEx 部分回包失败")
    if fErrCallback then
      fErrCallback(saleInfos)
    end
  end)
  return
end

-- Original source @AuctionServer.lua, lines 1536-1542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:PDoBatchFetchSaleList]
AuctionServer.PDoBatchFetchSaleList = function(self, propIds, limits)
  return Promise:NewIns(function(resolve)
    self:FetchSaleListBatch(propIds, function(res)
      resolve(res)
    end, limits, false)
  end)
end

-- Original source @AuctionServer.lua, lines 1546-1554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:_PDoBatchFetchSaleListEx]
AuctionServer.PDoBatchFetchSaleListEx = function(self, propIds, limits)
  return Promise:NewIns(function(resolve, reject)
    self:FetchSaleListBatchEx(propIds, function(saleInfos)
      resolve(saleInfos)
    end, function(errSaleInfos)
      reject(errSaleInfos)
    end, limits, false)
  end)
end

-- Original source @AuctionServer.lua, lines 1559-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoSellGoodReq]
AuctionServer.DoSellGoodReq = function(self, props, currencyId, price, sellFee, managementFee, durationIndex, portion)
  local function OnCSAuctionSellRes(res)
    if res.tax_cfg and not table.isempty(res.tax_cfg) then
      self:SetTaxConfig(res.tax_cfg)
    end
    if res.result ~= 0 then
      if res.result == 19057 then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AuctionSellLocked)
      else
        if res.update_all_orders then
          self:RefreshAllOrders(res.all_orders)
          self.Events.evtPlayerInfoChanged:Invoke()
        end
        Facade.ProtoManager:ManuelHandleErrCode(res)
        self.Events.evtSellGoodFailed:Invoke()
      end
    else
      local itemName = ItemConfigTool.GetItemConfigById(props[1].id).Name or ""
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SellGoodSuccess, itemName))
      self:_UpdateSellingList(res.orders)
      table.sort(self._sellingList, compareFunc)
      local usedShelveSlotNum = res and res.orders and #res.orders or 0
      self._curSellOrderNumPerWeek = self._curSellOrderNumPerWeek + usedShelveSlotNum
      if res.update_rack_slot and res.rack_slot_info then
        local rackSlotInfo = res.rack_slot_info
        self:ChangeQueryRackSlotsInfo(rackSlotInfo)
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHSellSuccess)
      self.Events.evtSellGoodSucceed:Invoke(res.orders)
    end
  end

  local Req = pb.CSAuctionSellReq:New()
  Req.props = props
  Req.currency_id = currencyId
  Req.price = price
  Req.sell_fee = sellFee
  Req.insurance_fee = managementFee
  Req.rack_duration = Server.AuctionServer:GetDurationByIndex(durationIndex)
  Req.price_step = math.floor(portion - 100)
  Req:Request(OnCSAuctionSellRes, {bShowErrTip = false})
end

-- Original source @AuctionServer.lua, lines 1610-1652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoBatchSellReq]
AuctionServer.DoBatchSellReq = function(self, partInfos)
  local resList = {}

  local function OnCSAuctionSellRes(key, res)
    local resinfo = {key = key, res = res}
    table.insert(resList, resinfo)
  end

  local promiseList = {}
  for key, value in pairs(partInfos) do
    table.insert(promiseList, self:PDoSingleSellGoodReq(value):Then(function(res)
      OnCSAuctionSellRes(key, res)
    end))
  end
  PromiseAll(promiseList):Then(function(res)
    local bAllSuccess = true
    for _, v in ipairs(resList) do
      if v.res.result ~= 0 then
        bAllSuccess = false
      else
        local ordersCollect = {}
        for _, order in ipairs(v.res.orders) do
          table.insert(ordersCollect, order)
        end
        self:_UpdateSellingList(v.res.orders)
        table.sort(self._sellingList, compareFunc)
        local usedShelveSlotNum = v.res.orders and #v.res.orders or 0
        self._curSellOrderNumPerWeek = self._curSellOrderNumPerWeek + usedShelveSlotNum
        self.Events.evtSellGoodSucceed:Invoke(ordersCollect)
      end
    end
    if bAllSuccess then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHSellSuccess)
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SellAllGoodSuccess, #partInfos))
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SplitSellGoodFailed)
    end
  end)
end

-- Original source @AuctionServer.lua, lines 1654-1660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:PDoSingleSellGoodReq]
AuctionServer.PDoSingleSellGoodReq = function(self, partInfo)
  return Promise:NewIns(function(resolve)
    AuctionServer:DoSingleSellGoodReq(partInfo, function(res)
      resolve(res)
    end)
  end)
end

-- Original source @AuctionServer.lua, lines 1662-1673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoSingleSellGoodReq]
AuctionServer.DoSingleSellGoodReq = function(self, partInfo, OnCSAuctionSellRes)
  local Req = pb.CSAuctionSellReq:New()
  Req.props = partInfo.props
  Req.currency_id = partInfo.currency_id
  Req.price = partInfo.price
  Req.sell_fee = partInfo.sell_fee
  Req.insurance_fee = partInfo.insurance_fee
  Req.rack_duration = Server.AuctionServer:GetDurationByIndex(partInfo.durationIndex)
  Req.price_step = math.floor(partInfo.portion - 100)
  Req:Request(OnCSAuctionSellRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @AuctionServer.lua, lines 1682-1769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoBuyGoodReq]
AuctionServer.DoBuyGoodReq = function(self, propInfo, buyNum, equipPos)
  local function OnCSAuctionBuyTRes(res)
    self.Events.evtBuyPerformanceProcess:Invoke(res)
    
    if res.result == Err.AuctionPlayerBanned then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailed)
      return
    elseif res.result == Err.DepositSpaceNotEnough or res.result == Err.AuctionDepositCheckFailed then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedNotEnough)
      return
    elseif res.result == Err.AuctionPropNotEnough then
      local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.prop.id)
      if itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedWeapon)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedLowestPrice)
      end
      self:FetchSaleList(propInfo.prop.id)
      return
    elseif res.result ~= 0 or #res.orders == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedLowestPrice)
      return
    end
    local itemInfo = ItemConfigTool.GetItemConfigById(res.orders[1].prop.id)
    local type = ItemHelperTool.GetMainTypeById(res.orders[1].prop.id)
    if type == EItemType.Weapon then
      local functionId = WeaponAssemblyTool.GetFunctionIdByPresetID(res.orders[1].prop.id, EArmedForceMode.SOL)
      itemInfo = ItemConfigTool.GetItemConfigById(functionId)
    end
    local itemName = itemInfo.Name
    local totalNum = 0
    for _, order in ipairs(res.orders) do
      self:addBougthRecord(order)
      totalNum = totalNum + order.prop.num
    end
    local tipStr = ""
    if 1 < totalNum then
      tipStr = StringUtil.Key2StrFormat(ServerTipCode.BuyAuctionItemDetail, {
        Name = itemName,
        Num = tostring(totalNum)
      })
    else
      tipStr = itemName
    end
    local tipTxt = equipPos and ServerTipCode.BuyAndEquipAuctionSuccess or ServerTipCode.BuyAuctionSuccess
    LuaGlobalEvents.evtServerShowTip:Invoke(string.format(tipTxt, tipStr))
    self.Events.evtPlayerInfoChanged:Invoke()
    self.Events.evtBuyGoodSucceed:Invoke(res)
    self:FetchSaleList(propInfo.prop.id)
  end

  local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.prop.id)
  local Req = pb.CSAuctionBuyTReq:New()
  Req.prop_id = propInfo.prop.id
  Req.currency = propInfo.price_currency
  Req.price = propInfo.price
  Req.buy_num = buyNum
  Req.to_pos = equipPos
  if itemMainType == EItemType.Receiver then
    Req.order_id = propInfo.order_id
  end
  Req.durability_lvl = propInfo.durability_lvl
  Req.spec_prop = itemMainType == EItemType.Receiver and propInfo.prop or nil
  Req:Request(OnCSAuctionBuyTRes, {bShowErrTip = false})
end

-- Original source @AuctionServer.lua, lines 1776-1908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoMultiPriceBuyReq]
AuctionServer.DoMultiPriceBuyReq = function(self, props, buyNum, preProps, preTotalPrice, fCallback)
  if #props == 0 then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedLowestPrice)
    return
  end
  local buyList = {}
  for key, value in ipairs(props) do
    local itemMainType = ItemHelperTool.GetMainTypeById(value[1].prop.id)
    local Req = pb.CSAuctionBuyTReq:New()
    Req.prop_id = value[1].prop.id
    Req.currency = value[1].price_currency
    Req.price = value[1].price
    Req.buy_num = value[2]
    if itemMainType == EItemType.Receiver then
      Req.order_id = value[1].order_id
    end
    Req.durability_lvl = value[1].prop.durability_lvl
    Req.spec_prop = itemMainType == EItemType.Receiver and value[1].prop or nil
    local propBuyReq = pb.PropBuyInfo:New()
    propBuyReq.single_auction_prop = Req
    propBuyReq.channel = CheapBuyChannel.Channel_Auction
    propBuyReq.need_keep_order = true
    table.insert(buyList, propBuyReq)
  end

  local function fResProcess(res)
    Server.ComparePriceServer:UpDateForceBuyChannel(res.force_buy_channel)
    self.Events.evtBuyPerformanceProcess:Invoke(res)
    local itemInfo = ItemConfigTool.GetItemConfigById(props[1][1].prop.id)
    local type = ItemHelperTool.GetMainTypeById(props[1][1].prop.id)
    if type == EItemType.Weapon then
      local functionId = WeaponAssemblyTool.GetFunctionIdByPresetID(props[1][1].prop.id, EArmedForceMode.SOL)
      itemInfo = ItemConfigTool.GetItemConfigById(functionId)
    end
    
    local function FormatTipsTxt(purchaseNum, tipsTxt)
      local itemName = itemInfo.Name
      local tipsNameStr = StringUtil.Key2StrFormat(ServerTipCode.BuyAuctionItemDetail, {
        Name = itemName,
        Num = tostring(purchaseNum)
      })
      return string.format(tipsTxt, tipsNameStr)
    end
    
    if res.result == Err.AuctionPlayerBanned then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailed)
      return
    elseif res.result == Err.DepositSpaceNotEnough or res.result == Err.AuctionDepositCheckFailed then
      local bAllFail = not table.isempty(res.auction_fail_list) and table.isempty(res.auction_changes.prop_changes)
      if bAllFail then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedNotEnough)
      else
        local successBuyNum = 0
        for _, order in ipairs(res.orders) do
          successBuyNum = successBuyNum + order.prop.num
        end
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionPartFailedNotEnough)
        if 0 < buyNum - successBuyNum and fCallback then
          fCallback(buyNum - successBuyNum)
        end
      end
    elseif res.result == Err.AuctionPropNotEnough then
      local itemMainType = ItemHelperTool.GetMainTypeById(props[1][1].prop.id)
      if itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedWeapon)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedLowestPrice)
      end
      self:FetchSaleList(props[1][1].prop.id)
      return
    elseif res.result == Err.AuctionBuyTransactionFailed then
      local bAllFail = not table.isempty(res.auction_fail_list) and table.isempty(res.auction_changes.prop_changes)
      if bAllFail then
        local itemName = ItemConfigTool.GetItemConfigById(props[1][1].prop.id).Name or ""
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.BuyAuctionFailedLowestPrice)
      else
        local successBuyNum = 0
        for _, order in ipairs(res.orders) do
          successBuyNum = successBuyNum + order.prop.num
        end
        LuaGlobalEvents.evtServerShowTip:Invoke(FormatTipsTxt(successBuyNum, ServerTipCode.BuyAuctionSuccessSectional))
        if 0 < buyNum - successBuyNum and fCallback then
          fCallback(buyNum - successBuyNum)
        end
      end
    elseif res.result == Err.AuctionBuyerLevelInsufficient then
      local itemName = itemInfo and itemInfo.Name or ""
      local limitLevel = not table.isempty(res.auction_fail_list) and res.auction_fail_list[1].limit_buyer_level or ""
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.AuctionBuyerLevelInsufficient, limitLevel, itemName))
      return
    elseif res.result ~= 0 then
    else
      local realBuyNum = 0
      local realBuyPrice = 0
      for _, order in ipairs(res.orders) do
        realBuyNum = realBuyNum + order.prop.num
        realBuyPrice = realBuyPrice + order.prop.num * order.buy_price
      end
      if realBuyNum == buyNum then
        if realBuyPrice == preTotalPrice then
          LuaGlobalEvents.evtServerShowTip:Invoke(FormatTipsTxt(realBuyNum, ServerTipCode.BuyAuctionSuccess))
        elseif realBuyPrice < preTotalPrice then
          LuaGlobalEvents.evtServerShowTip:Invoke(FormatTipsTxt(realBuyNum, ServerTipCode.BuyAuctionSuccessLower))
        end
      elseif realBuyNum < buyNum then
        LuaGlobalEvents.evtServerShowTip:Invoke(FormatTipsTxt(realBuyNum, ServerTipCode.BuyAuctionSuccessSectional))
        if 0 < buyNum - realBuyNum and fCallback then
          fCallback(buyNum - realBuyNum)
        end
      end
    end
    if res.orders and not table.isempty(res.orders) then
      for _, order in ipairs(res.orders) do
        self:addBougthRecord(order)
      end
    end
    self.Events.evtPlayerInfoChanged:Invoke()
    self.Events.evtBuyGoodSucceed:Invoke()
    self:FetchSaleList(props[1][1].prop.id)
  end

  Server.ComparePriceServer:DoSerialCheapBuyReq(buyList, CSCheapBuyScene.CheapBuyScene_Auction, fResProcess, true)
end

-- Original source @AuctionServer.lua, lines 1915-1941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoBatchBuyGoodReq]
AuctionServer.DoBatchBuyGoodReq = function(self, props, propIds)
  local resList = {}

  local function OnCSAuctionBuyTRes(data, res)
    local resinfo = {data = data, res = res}
    table.insert(resList, resinfo)
  end

  local promiseList = {}
  for idx, data in pairs(props) do
    local propInfo = data[1]
    local buyNum = data[2]
    table.insert(promiseList, self:PDoSimpleBuyGoodReq(propInfo, buyNum):Then(function(res)
      OnCSAuctionBuyTRes(data, res)
    end))
  end
  PromiseAll(promiseList):Then(function(res)
    self:FetchSaleListBatch(propIds)
    self.Events.evtBatchBuyGoodPromiseAllProcess:Invoke(resList)
  end)
end

-- Original source @AuctionServer.lua, lines 1948-1961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoSimpleBuyGoodReq]
AuctionServer.DoSimpleBuyGoodReq = function(self, propInfo, buyNum, OnCSAuctionBuyTRes)
  local Req = pb.CSAuctionBuyTReq:New()
  Req.prop_id = propInfo.prop.id
  Req.currency = propInfo.price_currency
  Req.price = propInfo.price
  Req.buy_num = buyNum
  Req.to_pos = equipPos
  Req.order_id = propInfo.order_id
  local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.prop.id)
  local itemSubType = ItemHelperTool.GetSubTypeById(propInfo.prop.id)
  Req.durability_lvl = propInfo.durability_lvl
  Req.spec_prop = itemMainType == EItemType.Receiver and propInfo.prop or nil
  Req:Request(OnCSAuctionBuyTRes, {bShowErrTip = false})
end

-- Original source @AuctionServer.lua, lines 1963-1969.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:PDoSimpleBuyGoodReq]
AuctionServer.PDoSimpleBuyGoodReq = function(self, propInfo, buyNum)
  return Promise:NewIns(function(resolve)
    AuctionServer:DoSimpleBuyGoodReq(propInfo, buyNum, function(res)
      resolve(res)
    end)
  end)
end

-- Original source @AuctionServer.lua, lines 1975-2037.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoPullOffGoodReq]
AuctionServer.DoPullOffGoodReq = function(self, order, pullOffNum, fReSplitSellCallback)
  local function OnCSAuctionPullOffRes(res)
    if res and res.all_racked_orders and not table.isempty(res.all_racked_orders) then
      self:ResetSellingInfo(res.all_racked_orders)
    end
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      self.Events.evtPullOffGoodFailed:Invoke()
      return
    elseif res.update_order then
      local itemId = order.prop.id
      local OrderId = order.order_id
      local itemInfo = ItemConfigTool.GetItemConfigById(itemId)
      local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
      if itemMainType == EItemType.Weapon then
        local functionId = WeaponAssemblyTool.GetFunctionIdByPresetID(itemId, EArmedForceMode.SOL)
        itemInfo = ItemConfigTool.GetItemConfigById(functionId)
      end
      local bIsAll = res.update_order.prop.num / order.prop.num == 1
      if bIsAll then
        for i, sellingOrder in ipairs(self._sellingList) do
          if sellingOrder.order_id == OrderId then
            table.remove(self._sellingList, i)
            break
          end
        end
      else
        for i, sellingOrder in ipairs(self._sellingList) do
          if sellingOrder.order_id == OrderId then
            sellingOrder.prop.num = res.update_order.prop.num
            break
          end
        end
      end
      self.Events.evtPullOffGoodSucceed:Invoke(self._sellingList)
      if res.send_by_mail then
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.PullOffGoodSuccess_Mail, itemInfo.Name))
      elseif fReSplitSellCallback then
        fReSplitSellCallback()
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.PullOffGoodSuccess, itemInfo.Name))
      end
    end
  end

  local Req = pb.CSAuctionPullOffReq:New()
  Req.order_id = order.order_id
  Req.pull_off_num = pullOffNum
  Req.prop_id = order.prop.id
  Req.prop_gid = order.prop.gid
  Req:Request(OnCSAuctionPullOffRes, {bShowErrTip = false})
end

-- Original source @AuctionServer.lua, lines 2044-2098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:DoResellGoodReq]
AuctionServer.DoResellGoodReq = function(self, order, price, sellFee, managementFee, durationIndex, portion)
  local function OnCSAuctionRenewRes(res)
    if res and res.all_racked_orders and not table.isempty(res.all_racked_orders) then
      self:ResetSellingInfo(res.all_racked_orders)
    end
    if res.result ~= 0 then
      Facade.ProtoManager:ManuelHandleErrCode(res)
      self.Events.evtResellGoodFailed:Invoke()
      return
    else
      local newOrder = res.orders[1]
      if order and newOrder then
        table.removebyvalue(self._sellingList, order)
        table.insert(self._sellingList, 1, newOrder)
        table.sort(self._sellingList, compareFunc)
        self.Events.evtResellGoodSucceed:Invoke(res.orders)
        local itemName = ItemConfigTool.GetItemConfigById(order.prop.id).Name or ""
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.ReSellGoodSuccess, itemName))
      end
    end
  end

  local Req = pb.CSAuctionRenewReq:New()
  Req.order_id = order.order_id
  Req.currency_id = order.price_currency
  Req.price = price
  Req.sell_fee = sellFee
  Req.insurance_fee = managementFee
  Req.rack_duration = Server.AuctionServer:GetDurationByIndex(durationIndex)
  Req.price_step = portion - 100
  Req.prop_id = order.prop.id
  Req.prop_gid = order.prop.gid
  Req:Request(OnCSAuctionRenewRes, {bShowErrTip = false})
end

-- Original source @AuctionServer.lua, lines 2100-2117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:ResetSellingInfo]
AuctionServer.ResetSellingInfo = function(self, orders)
  if orders and not table.isempty(orders) then
    self._soldRecords = {}
    self._sellingList = {}
    for _, order in ipairs(orders) do
      if order.state == OrderState.OrderSold or order.state == OrderState.OrderPullOff then
        table.insert(self._soldRecords, order)
      elseif order.state == OrderState.OrderRacked or order.state == OrderState.OrderExpire then
        table.insert(self._sellingList, order)
      end
    end
    table.sort(self._soldRecords, compareFunc)
    table.sort(self._sellingList, compareFunc)
    self.Events.evtPlayerInfoChanged:Invoke()
    self:FetchAuctionSaleMail()
  end
end

-- Original source @AuctionServer.lua, lines 2120-2132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:FetchPropSaleHistory]
AuctionServer.FetchPropSaleHistory = function(self, propId, durationHour)
  local function CSAuctionGetSaleHistoryRes(res)
    if res.result ~= 0 then
      print("AuctionServer:FetchPropSaleHistory return error")
      
      return
    end
    self.Events.evtFetchPropSaleHistory:Invoke(res)
  end

  local Req = pb.CSAuctionGetSaleHistoryReq:New()
  Req.prop_id = propId
  Req.duration_hour = durationHour
  Req:Request(CSAuctionGetSaleHistoryRes, {bShowErrTip = false})
end

-- Original source @AuctionServer.lua, lines 2135-2155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetArmorDurability]
AuctionServer.GetArmorDurability = function(self, id, durabilitylvl)
  local durability = 0
  if id and durabilitylvl then
    local itemSubType = ItemHelperTool.GetSubTypeById(id)
    local armorFunctionTable
    if itemSubType == EEquipmentType.Helmet then
      armorFunctionTable = ItemConfigTool.GetHelmetArmorFunctionById(id)
    elseif itemSubType == EEquipmentType.BreastPlate then
      armorFunctionTable = ItemConfigTool.GetBodyArmorFunctionById(id)
    end
    if armorFunctionTable then
      local rawDurability = armorFunctionTable.MaxDurability
      local saleInfo = Server.AuctionServer:GetPropSaleInfo(id, durabilitylvl)
      if saleInfo then
        durability = MathUtil.GetPreciseDecimal(math.floor(saleInfo.durability_ratio * rawDurability / 100), 1)
      end
    end
  end
  return durability
end

-- Original source @AuctionServer.lua, lines 2158-2192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.AuctionServer][string:GetArmorDurabilitylvlByDurability]
AuctionServer.GetArmorDurabilitylvlByDurability = function(self, id, durability)
  if not self._saleList[id] then
    logerror("AuctionServer:GetArmorDurabilitylvlByDurability self._saleList[item.id] is nil", id)
    return 0
  end
  if not durability then
    logerror("AuctionServer:GetArmorDurabilitylvlByDurability durability is nil", durability)
    return 0
  end
  local armorInfo
  local itemMainType = ItemHelperTool.GetMainTypeById(id)
  local itemSubType = ItemHelperTool.GetSubTypeById(id)
  if itemMainType == EItemType.Equipment and itemSubType == EEquipmentType.Helmet then
    armorInfo = ItemConfigTool.GetHelmetArmorFunctionById(id)
  elseif itemMainType == EItemType.Equipment and itemSubType == EEquipmentType.BreastPlate then
    armorInfo = ItemConfigTool.GetBodyArmorFunctionById(id)
  end
  if armorInfo then
    local rawDurability = armorInfo.MaxDurability
    local durabilitylvl1 = math.floor(self._saleList[id][1].durability_ratio * rawDurability / 100)
    local durabilitylvl2 = math.floor(self._saleList[id][2].durability_ratio * rawDurability / 100)
    local durabilitylvl3 = math.floor(self._saleList[id][3].durability_ratio * rawDurability / 100)
    if durability >= durabilitylvl1 then
      return 1
    elseif durability >= durabilitylvl2 then
      return 2
    elseif durability >= durabilitylvl3 then
      return 3
    else
      return 0
    end
  else
    return 0
  end
end

return AuctionServer
