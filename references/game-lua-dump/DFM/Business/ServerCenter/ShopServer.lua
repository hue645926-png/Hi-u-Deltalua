-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ShopServer
-- Debug sources: @ShopServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopServer = {}

-- Original source @ShopServer.lua, lines 67-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:Ctor]
ShopServer.Ctor = function(self)
  self._shopType = ShopServer.ShopType.Normal
  self._data = {}
  self.Tables = {}
  self.Events = {
    evtShopItemReGenerated = LuaEvent:NewIns("ShopServer.evtShopItemReGenerated"),
    evtMerchantDataChanged = LuaEvent:NewIns("ShopServer.evtMerchantDataChanged"),
    evtMerchantLvChanged = LuaEvent:NewIns("ShopServer.evtMerchantLvChanged"),
    evtTimeChangeFresh = LuaEvent:NewIns("ShopServer.evtTimeChangeFresh"),
    evtSItemFreshIsInPansicing = LuaEvent:NewIns("ShopServer.evtSItemFreshIsInPansicing"),
    evtShopOptTypeChanged = LuaEvent:NewIns("ShopServer.evtShopOptTypeChanged"),
    evtShopFinished = LuaEvent:NewIns("ShopServer.evtShopFinished"),
    evtPanicSItemTickFresh = LuaEvent:NewIns("ShopServer.evtPanicSItemTickFresh"),
    evtMixShopItemsFresh = LuaEvent:NewIns("ShopServer.evtMixShopItemsFresh"),
    evtMerchantGiftFresh = LuaEvent:NewIns("ShopServer.evtMerchantGiftFresh"),
    evtUnlockNewExchangeIdListChanged = LuaEvent:NewIns("ShopServer.evtUnlockNewExchangeIdListChanged"),
    evtSellRes = LuaEvent:NewIns("InventoryServer.evtSellRes"),
    evtDynamicGuidPriceFinishFetch = LuaEvent:NewIns("ShopServer.evtDynamicGuidPriceFinishFetch"),
    evtLabelNo1ConfigUpdated = LuaEvent:NewIns("ShopServer.evtLabelNo1ConfigUpdated"),
    evtFetchBuyGoodsFinish = LuaEvent:NewIns("ShopServer.evtFetchBuyGoodsFinish")
  }
  self._currentShopOptType = DEFALUT_SHOP_OPT_TYPE
  self:_InitDataNamespace(self._shopType)
  self:AddListeners()
end

-- Original source @ShopServer.lua, lines 110-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:IsDataReady]
ShopServer.IsDataReady = function(self)
  local data = self:_Data()
  return data and next(data.mallShopItemList)
end

-- Original source @ShopServer.lua, lines 120-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_InitDataNamespace]
ShopServer.InitDataNamespace = function(self, shopType)
  if not self._data[shopType] then
    self._data[shopType] = {}
  end
  local data = self._data[shopType]
  data.mallShopItemList = {}
  data._mallRefreshShopItemList = {}
  data.curMixShopItems = {}
  data._mapMerchantId2Slots = {}
  data._mapItemId2BuyPrice = {}
  data._mapExchangeID2SItem = {}
  data._mapID2ExchangeIdList = {}
  data._mapItemId2MallRecycle = {}
  data._mapItemId2PriceConfig = {}
  data._mapItemId2DynamicGuidePrice = {}
  data.cannotRecycleList = {}
  data._cacheIdDur2DynamicGuidePrice = {}
  data._cacheIdDur2MallRecyclePrice = {}
  data._cacheMapLimitValues = {}
  data._mapItemId2IsOnSell = {}
  local datatable_name = shopType == ShopServer.ShopType.Arena and "TraderPageArena" or "TraderPage"
  data._mapMainId2DividedTimeConfig = ShopHelperTool.GetTraderPageLabelConfig(datatable_name)
  data._curActiveLabelNo1List, data._curRefreshLableNo1List = self:_InitActiveAndRefreshLabelNo1List(data)
  data.curHour = self:GetCurHour()
  data.sync_digest = ""
  data._mapPrintedErrorItems = {}
  data._shopCdnVersion = nil
  data._merchantStructList = {}
  data._mapPrestigeId2Mid = {}
  data._mapMid2LimitShopItem = {}
  data._mapServerTimp2LimitSItemList = {}
  data._guidPriceCD = DEFAULT_FETCH_THRESHOld
  data._fetchVersionCD = FETCH_VERSION_INTERVAL
  data._startLimitTick = false
  data._isHardCheck = false
  data._newUnlockExchangeIdList = {}
  data._nextRefreshTimeStamp = nil
  data._mapSlotType2ShopItems = {}
  data._mapSlotType2ShopIds = {}
  data._delayToDelExchangeIdList = {}
  data._limitFreshVersion = nil
end

-- Original source @ShopServer.lua, lines 202-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_GetDataNamespace]
ShopServer.GetDataNamespace = function(self)
  local shopType = self._shopType
  if not self._data[shopType] then
    self:_InitDataNamespace(shopType)
  end
  return self._data[shopType]
end

-- Original source @ShopServer.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_Data]
ShopServer.Data = function(self)
  return self:_GetDataNamespace()
end

-- Original source @ShopServer.lua, lines 220-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_GetDataNamespaceForShopType]
ShopServer.GetDataNamespaceForShopType = function(self, shopType)
  if not self._data[shopType] then
    self:_InitDataNamespace(shopType)
  end
  return self._data[shopType]
end

-- Original source @ShopServer.lua, lines 229-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SetShopType]
ShopServer.SetShopType = function(self, shopType)
  local oldShopType = self._shopType
  self._shopType = shopType
  if not self._data[shopType] then
    self:_InitDataNamespace(shopType)
  end
  loginfo("[ShopServer] 商店类型:", oldShopType, "->", shopType)
  if self.Tables and oldShopType ~= shopType then
    self.curAvailableLabelNo1List = self:GetCurAvailableLabelNo1List()
    for tableType, config in pairs(ShopServer.TableConfig) do
      self.Tables[config.cacheKey] = nil
    end
    loginfo("[ShopServer] 商店类型切换，清空配置表缓存:", oldShopType, "->", shopType)
    self:InitMerchantDatas()
  end
  self:InvalidateNewUnlockReddotForShopType(Server.ShopServer.ShopType.Arena)
end

-- Original source @ShopServer.lua, lines 253-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopType]
ShopServer.GetShopType = function(self)
  return self._shopType
end

-- Original source @ShopServer.lua, lines 262-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_HandleResponseShopType]
ShopServer.HandleResponseShopType = function(self, res)
  if res and res.shop_type then
    local responseShopType = res.shop_type
    if responseShopType ~= self._shopType then
      loginfo("[ShopServer] 响应中的 shop_type 与当前不一致，自动切换命名空间:", "当前:", self._shopType, "响应:", responseShopType)
    end
  end
end

-- Original source @ShopServer.lua, lines 277-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_GetConfigTable]
ShopServer.GetConfigTable = function(self, tableType)
  local config = ShopServer.TableConfig[tableType]
  if not config then
    logerror("[ShopServer] 未知的表类型:", tableType)
    return nil
  end
  if self.Tables and self.Tables[config.cacheKey] then
    return self.Tables[config.cacheKey]
  end
  local tableName = config.normalTableName
  if self._shopType == ShopServer.ShopType.Arena then
    tableName = config.arenaTableName
  end
  if not self.Tables then
    self.Tables = {}
  end
  self.Tables[config.cacheKey] = Facade.TableManager:GetTable(tableName)
  return self.Tables[config.cacheKey]
end

-- Original source @ShopServer.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_GetTraderTable]
ShopServer.GetTraderTable = function(self)
  return self:_GetConfigTable("Trader")
end

-- Original source @ShopServer.lua, lines 311-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_GetMallTable]
ShopServer.GetMallTable = function(self)
  return self:_GetConfigTable("Mall")
end

-- Original source @ShopServer.lua, lines 318-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_GetSlotType2MainTypeMap]
ShopServer.GetSlotType2MainTypeMap = function(self)
  return {
    [ESlotType.MainWeaponLeft] = {
      [EItemType.Weapon] = {},
      [EItemType.Receiver] = {}
    },
    [ESlotType.MainWeaponRight] = {
      [EItemType.Weapon] = {},
      [EItemType.Receiver] = {}
    },
    [ESlotType.Pistrol] = {
      [EItemType.Weapon] = {},
      [EItemType.Receiver] = {}
    },
    [ESlotType.Medicine] = {
      [EItemType.Medicine] = {}
    },
    [ESlotType.Helmet] = {
      [EItemType.Equipment] = {
        EEquipmentType.Helmet
      }
    },
    [ESlotType.BreastPlate] = {
      [EItemType.Equipment] = {
        EEquipmentType.BreastPlate
      }
    },
    [ESlotType.ChestHanging] = {
      [EItemType.Equipment] = {
        EEquipmentType.ChestHanging
      }
    },
    [ESlotType.Bag] = {
      [EItemType.Equipment] = {
        EEquipmentType.Bag
      }
    },
    [ESlotType.SafeBox] = {
      [EItemType.Equipment] = {
        EEquipmentType.SafeBox
      }
    },
    [ESlotType.BulletLeft] = {
      [EItemType.Bullet] = {}
    },
    [ESlotType.BulletRight] = {
      [EItemType.Bullet] = {}
    },
    [ESlotType.GoodsAdapter] = {
      [EItemType.Adapter] = {}
    }
  }
end

-- Original source @ShopServer.lua, lines 341-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_UpdateSlotTypeCacheForItem]
ShopServer.UpdateSlotTypeCacheForItem = function(self, shopItem, cacheMap, idCacheMap, bIsOnSell, bNeedRebind)
  local mapSlotType2MainTypeList = self:_GetSlotType2MainTypeMap()
  local itemMainType = ItemHelperTool.GetMainTypeById(shopItem.item.id)
  for slotType, mainTypeMap in pairs(mapSlotType2MainTypeList) do
    local validSubTypes = mainTypeMap[itemMainType]
    if validSubTypes then
      local itemSubType
      if table.nums(validSubTypes) == 0 then
        itemSubType = 0
      else
        itemSubType = ItemHelperTool.GetSubTypeById(shopItem.item.id)
        if not table.contains(validSubTypes, itemSubType) then
          itemSubType = nil
        end
      end
      if itemSubType then
        cacheMap[slotType] = cacheMap[slotType] or {}
        if idCacheMap then
          idCacheMap[slotType] = idCacheMap[slotType] or {}
        end
        if bIsOnSell == nil then
          table.insert(cacheMap[slotType], shopItem)
          if idCacheMap then
            table.insert(idCacheMap[slotType], shopItem.exchangeId)
          end
        elseif bIsOnSell then
          if not table.contains(cacheMap[slotType], shopItem) then
            table.insert(cacheMap[slotType], shopItem)
          end
          if idCacheMap and not table.contains(idCacheMap[slotType], shopItem.exchangeId) then
            table.insert(idCacheMap[slotType], shopItem.exchangeId)
          end
        else
          table.removebyvalue(cacheMap[slotType], shopItem)
          if idCacheMap then
            table.removebyvalue(idCacheMap[slotType], shopItem.exchangeId)
          end
        end
      end
    end
  end
end

-- Original source @ShopServer.lua, lines 395-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_AddItemToSlotTypeCache]
ShopServer.AddItemToSlotTypeCache = function(self, shopItem, cacheMap, idCacheMap)
  self:_UpdateSlotTypeCacheForItem(shopItem, cacheMap, idCacheMap, nil, false)
end

-- Original source @ShopServer.lua, lines 402-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnInitServer]
ShopServer.OnInitServer = function(self)
  self:InitMerchantDatas()
end

-- Original source @ShopServer.lua, lines 407-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnDestroyServer]
ShopServer.OnDestroyServer = function(self)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self.buyTimerHandle = nil
end

-- Original source @ShopServer.lua, lines 417-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnLoadingLogin2Frontend]
ShopServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  local data = self:_Data()
  data.sync_digest = ""
  self:FetchServerData()
end

-- Original source @ShopServer.lua, lines 424-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnLoadingGame2Frontend]
ShopServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  if not self.Tables then
    self.Tables = {}
  end
  local data = self:_Data()
  data.sync_digest = ""
  self:FetchServerData()
end

-- Original source @ShopServer.lua, lines 435-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnLoadingFrontend2Game]
ShopServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  local data = self:_GetDataNamespace()
  data.mallShopItemList = {}
  self:PrintTableLength("进局内清理self.mallShopItemList", data.mallShopItemList)
  data._mallRefreshShopItemList = {}
  data.curMixShopItems = {}
  data._mapExchangeID2SItem = {}
  data._mapID2ExchangeIdList = {}
  data._mapMid2LimitShopItem = {}
  data._mapServerTimp2LimitSItemList = {}
  data._mapItemId2IsOnSell = {}
  self.Tables = {}
  self.buyTimerHandle = nil
  self.lastBuyTimeStamp = nil
  data._mapItemId2MallRecycle = {}
  self:PrintTableLength("进局内清理self._mapItemId2MallRecycle", data._mapItemId2MallRecycle)
  data._mapItemId2BuyPrice = {}
  data._newUnlockExchangeIdList = {}
  data._cacheMapLimitValues = {}
  self:FetchDynamicGuidePirce()
end

-- Original source @ShopServer.lua, lines 468-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:AddListeners]
ShopServer.AddListeners = function(self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.OnPrestigeLvUpgraded, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.OnSeasonLevelUpgraded, self)
  self:AddLuaEvent(Server.QuestServer.Events.evtUpdateQuestState, self.OnUpdateQuestState, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.OnJoinTeam, self)
  Facade.ProtoManager:AddNtfListener("CSMallPanicBuyNtf", self._OnCSMallPanicBuyNtf, self)
  Facade.ProtoManager:AddNtfListener("CSMallMerchantChangeNtf", self._OnCSMallMerchantChangeNtf, self)
end

-- Original source @ShopServer.lua, lines 478-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnGameFlowChangeEnter]
ShopServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    Timer.FastAddObjTimer(self, 1, 0, self.Update)
  end
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:FetchDynamicGuidePirce()
  end
  self:OnLoadingFrontEnd2MP(gameFlowType)
end

-- Original source @ShopServer.lua, lines 491-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnLoadingFrontEnd2MP]
ShopServer.OnLoadingFrontEnd2MP = function(self, gameFlowType)
  logerror("ShopServer OnGameFlowChangeEnter", table.keyof(EGameFlowStageType, gameFlowType))
  if gameFlowType == EGameFlowStageType.LobbyToGame and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    local data = self:_Data()
    data._mapItemId2PriceConfig = {}
    self:PrintTableLength("进MP清理self._mapItemId2PriceConfig", data._mapItemId2PriceConfig)
  end
end

-- Original source @ShopServer.lua, lines 500-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnGameFlowChangeLeave]
ShopServer.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    Timer.FastRemoveObjTimer(self)
  end
end

-- Original source @ShopServer.lua, lines 535-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SyncServerLimitGoods]
ShopServer.SyncServerLimitGoods = function(self)
  local data = self:_Data()
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if data._startLimitTick and data._mapServerTimp2LimitSItemList and gameflow ~= EGameFlowStageType.Login and gameflow ~= EGameFlowStageType.None and gameflow ~= EGameFlowStageType.Game then
    local curTimestamp = Facade.ClockManager:GetLocalTimestamp()
    if curTimestamp % 60 == 0 then
      for _, timeStamp in pairs(table.keys(data._mapServerTimp2LimitSItemList)) do
        if curTimestamp >= timeStamp then
          local limitSItemsList = data._mapServerTimp2LimitSItemList[timeStamp]
          if limitSItemsList and 0 < #limitSItemsList then
            for _, limitSItem in pairs(limitSItemsList) do
              if self._bForceCheck then
                self:_FetchGoodsLimit()
                data._mapServerTimp2LimitSItemList = {}
                break
              elseif limitSItem.limitMallInfo and limitSItem.limitMallInfo.buy_num and 0 < limitSItem.limitMallInfo.buy_num then
                self:_FetchGoodsLimit()
                data._mapServerTimp2LimitSItemList = {}
                break
              end
            end
          end
        end
        if data._mapServerTimp2LimitSItemList == {} then
          break
        end
      end
    end
  end
end

-- Original source @ShopServer.lua, lines 568-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SyncServerGuidPrice]
ShopServer.SyncServerGuidPrice = function(self)
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameflow ~= EGameFlowStageType.Login and gameflow ~= EGameFlowStageType.None and gameflow ~= EGameFlowStageType.Game then
    local data = self:_Data()
    data._guidPriceCD = data._guidPriceCD - 1
    if data._guidPriceCD <= 0 then
      self:FetchDynamicGuidePirce()
      data._guidPriceCD = DEFAULT_FETCH_THRESHOld
    end
  end
end

-- Original source @ShopServer.lua, lines 580-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SyncServerGoodsVersion]
ShopServer.SyncServerGoodsVersion = function(self)
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameflow ~= EGameFlowStageType.Login and gameflow ~= EGameFlowStageType.None and gameflow ~= EGameFlowStageType.Game then
    local data = self:_Data()
    data._fetchVersionCD = data._fetchVersionCD - 1
    if data._fetchVersionCD <= 0 then
      self:FetchUpdateGoodsVersion()
      data._fetchVersionCD = FETCH_VERSION_INTERVAL
    end
  end
end

-- Original source @ShopServer.lua, lines 593-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:RefreshCacheLabelConfig]
ShopServer.RefreshCacheLabelConfig = function(self)
  local data = self:_Data()
  if data._curRefreshLableNo1List and next(data._curRefreshLableNo1List) then
    local updatedLabelNo1List = {}
    for _, labelNo1 in pairs(data._curRefreshLableNo1List) do
      local refreshConfig = data._mapMainId2DividedTimeConfig[labelNo1]
      if refreshConfig and refreshConfig.bIsLimitTime == 1 then
        local curTimeStamp = Facade.ClockManager:GetLocalTimestamp()
        if table.keyof(data._curActiveLabelNo1List, labelNo1) == 0 then
          if curTimeStamp >= refreshConfig.startTime and curTimeStamp <= refreshConfig.endTime then
            table.insert(data._curActiveLabelNo1List, labelNo1)
            table.insert(updatedLabelNo1List, labelNo1)
          end
        elseif curTimeStamp > refreshConfig.endTime then
          table.removebyvalue(data._curActiveLabelNo1List, labelNo1)
          table.insert(updatedLabelNo1List, labelNo1)
          table.removebyvalue(data._curRefreshLableNo1List, labelNo1)
        end
      end
    end
    if 0 < #updatedLabelNo1List then
      self.curAvailableLabelNo1List = self:GetCurAvailableLabelNo1List()
      self.Events.evtLabelNo1ConfigUpdated:Invoke(updatedLabelNo1List)
    end
  end
end

-- Original source @ShopServer.lua, lines 626-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:RefreshCacheSItemList]
ShopServer.RefreshCacheSItemList = function(self)
  local data = self:_Data()
  if data._mallRefreshShopItemList and next(data._mallRefreshShopItemList) then
    local refreshSItemList = {}
    local bNewUnlockExchangeIdListChanged = false
    for _, sItem in pairs(data._mallRefreshShopItemList) do
      if sItem:CheckIsOnShelve() then
        if data._mapExchangeID2SItem[sItem.exchangeId] == nil then
          table.insert(data.mallShopItemList, sItem)
          data._mapExchangeID2SItem[sItem.exchangeId] = sItem
          data._mapID2ExchangeIdList = setdefault(data._mapID2ExchangeIdList, {})
          data._mapID2ExchangeIdList[sItem.item.id] = setdefault(data._mapID2ExchangeIdList[sItem.item.id], {})
          table.insert(data._mapID2ExchangeIdList[sItem.item.id], sItem.exchangeId)
          if sItem.presetId and sItem.presetId ~= 0 then
            data._mapID2ExchangeIdList[sItem.presetId] = setdefault(data._mapID2ExchangeIdList[sItem.presetId], {})
            table.insert(data._mapID2ExchangeIdList[sItem.presetId], sItem.exchangeId)
          end
          self:_UpdateSlotTypeCacheForItem(sItem, data._mapSlotType2ShopItems, data._mapSlotType2ShopIds, true, true)
          table.insert(refreshSItemList, sItem)
          if data._newUnlockExchangeIdList and table.keyof(data._newUnlockExchangeIdList, sItem.exchangeId) == 0 then
            table.insert(data._newUnlockExchangeIdList, sItem.exchangeId)
            bNewUnlockExchangeIdListChanged = true
          end
        end
      else
        if data._mapExchangeID2SItem[sItem.exchangeId] ~= nil then
          table.removebyvalue(data.mallShopItemList, sItem)
          data._mapExchangeID2SItem[sItem.exchangeId] = nil
          self:_UpdateSlotTypeCacheForItem(sItem, data._mapSlotType2ShopItems, data._mapSlotType2ShopIds, false, true)
          table.insert(refreshSItemList, sItem)
          table.removebyvalue(data._mallRefreshShopItemList, sItem)
        end
        if data._mapID2ExchangeIdList and data._mapID2ExchangeIdList[sItem.item.id] and table.keyof(data._mapID2ExchangeIdList[sItem.item.id], sItem.exchangeId) ~= 0 then
          table.removebyvalue(data._mapID2ExchangeIdList[sItem.item.id], sItem.exchangeId, true)
        end
        if data._mapID2ExchangeIdList and data._mapID2ExchangeIdList[sItem.presetId] and table.keyof(data._mapID2ExchangeIdList[sItem.presetId], sItem.exchangeId) ~= 0 then
          table.removebyvalue(data._mapID2ExchangeIdList[sItem.presetId], sItem.exchangeId, true)
        end
      end
    end
    if 0 < #refreshSItemList then
      self.Events.evtShopItemReGenerated:Invoke(refreshSItemList)
    end
    if bNewUnlockExchangeIdListChanged then
      self.Events.evtUnlockNewExchangeIdListChanged:Invoke(data._newUnlockExchangeIdList)
    end
  end
end

-- Original source @ShopServer.lua, lines 681-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SyncSItemAndLabelNo1Info]
ShopServer.SyncSItemAndLabelNo1Info = function(self)
  local data = self:_Data()
  if data._nextRefreshTimeStamp and type(data._nextRefreshTimeStamp) == "number" then
    local curTimeStamp = Facade.ClockManager:GetLocalTimestamp()
    if curTimeStamp >= data._nextRefreshTimeStamp then
      data._nextRefreshTimeStamp = nil
      self:FetchDividedTimeConfig()
    end
  end
end

-- Original source @ShopServer.lua, lines 693-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FetchDividedTimeConfig]
ShopServer.FetchDividedTimeConfig = function(self)
  self:_FetchTraderPageLabelConfig()
  self:TryCompareShopCdnVer()
end

-- Original source @ShopServer.lua, lines 698-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetCurHour]
ShopServer.GetCurHour = function(self)
  local localTimestamp = Facade.ClockManager:GetLocalTimestamp()
  local hour = 0 < localTimestamp and TimeUtil.GetCurrentHourByStamp(localTimestamp) or TimeUtil.GetCurrentHour()
  if self:IsBuildRegionCN() then
    return hour + 8
  elseif self:IsBuildRegionGlobal() or self:IsBuildRegionGA() then
    return hour
  end
  return hour
end

-- Original source @ShopServer.lua, lines 709-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:IsBuildRegionCN]
ShopServer.IsBuildRegionCN = function(self)
  return BUILD_REGION_CN or BUILD_REGION_CN_EXPER
end

-- Original source @ShopServer.lua, lines 713-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:IsBuildRegionGlobal]
ShopServer.IsBuildRegionGlobal = function(self)
  return BUILD_REGION_GLOBAL or BUILD_REGION_GLOBAL_EXPER
end

-- Original source @ShopServer.lua, lines 717-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:IsBuildRegionGA]
ShopServer.IsBuildRegionGA = function(self)
  return BUILD_REGION_GA or BUILD_REGION_GA_EXPER
end

-- Original source @ShopServer.lua, lines 722-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:AdjustTime]
ShopServer.AdjustTime = function(self, res)
  self:FreshWhenHourChanged()
end

-- Original source @ShopServer.lua, lines 726-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FreshWhenHourChanged]
ShopServer.FreshWhenHourChanged = function(self)
end

-- Original source @ShopServer.lua, lines 736-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_OnTimeChangeFromServer]
ShopServer.OnTimeChangeFromServer = function(self)
  self.Events.evtTimeChangeFresh:Invoke()
end

-- Original source @ShopServer.lua, lines 740-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_OnCSMallPanicBuyNtf]
ShopServer.OnCSMallPanicBuyNtf = function(self, ntf)
  logwarning("抢购完成！！！！")
  local bSuccess
  if ntf.change and ntf.change.add_props then
    bSuccess = true
  else
    bSuccess = false
  end
  local singlePropMsg = {
    bSuccess = bSuccess,
    shopItemBuyInfo = {
      shopItem = self.lastBuyPanicSItem,
      curBuyNum = self.lastBuyPanicNum
    },
    result = ntf.result or 0,
    prop_changes = ntf.change.add_props
  }
  self:HandleSinglePropFinished(singlePropMsg)
end

-- Original source @ShopServer.lua, lines 758-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_OnCSMallMerchantChangeNtf]
ShopServer.OnCSMallMerchantChangeNtf = function(self, ntf)
  local intimacyDeltas = {}
  local bLvChange = false
  for _, merchantData in pairs(ntf.changes) do
    if merchantData.merchant then
      local merchantDataOld = self:GetMerchantDataById(merchantData.merchant.id)
      local intimacyDelta = merchantData.merchant.intimacy - (merchantDataOld.intimacy or 0)
      if intimacyDelta ~= 0 then
        table.insert(intimacyDeltas, {
          id = merchantData.merchant.id,
          delta = intimacyDelta
        })
      end
      local vipCreditDelta = merchantData.merchant.vip_score - (merchantDataOld.vip_score or 0)
      local intiLvDelta = merchantData.merchant.intimacy_lvl - (merchantDataOld.intimacy_lvl or 0)
      local vipLvDelta = merchantData.merchant.vip_lvl - (merchantDataOld.vip_lvl or 0)
      if 0 < vipLvDelta or 0 < intiLvDelta then
        bLvChange = true
      end
      local merchantStruct = self:GetMerchantStructById(merchantData.merchant.id)
      merchantStruct:SetMerchantData(merchantData.merchant)
      loginfo("id为", merchantData.merchant.id, "的商人好感度变化为", intimacyDelta, "Vip积分变化为", vipCreditDelta)
    end
  end
  if ntf.changes then
  end
  self.Events.evtMerchantDataChanged:Invoke(intimacyDeltas, self._tempSendItem)
  self._tempSendItem = nil
  if bLvChange then
    self.Events.evtMerchantLvChanged:Invoke()
  end
end

-- Original source @ShopServer.lua, lines 798-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SetCurrentOptType]
ShopServer.SetCurrentOptType = function(self, shopOptType)
  if self._currentShopOptType ~= shopOptType then
    self._currentShopOptType = shopOptType
    self.Events.evtShopOptTypeChanged:Invoke(shopOptType)
  end
end

-- Original source @ShopServer.lua, lines 805-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckExchangeTypeEnable]
ShopServer.CheckExchangeTypeEnable = function(self, exchangeType)
  if self._currentShopOptType == EShopOptType.Purchase then
    return exchangeType == EShopOptType.Purchase or exchangeType == EShopOptType.Exchange
  elseif self._currentShopOptType == EShopOptType.Exchange then
    return exchangeType == EShopOptType.Exchange
  end
end

-- Original source @ShopServer.lua, lines 844-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:InitMerchantDatas]
ShopServer.InitMerchantDatas = function(self)
  local data = self:_Data()
  data._merchantStructList = {}
  data._mapPrestigeId2Mid = {}
  local TraderLocalTable = self:_GetTraderTable()
  loginfo("[ShopServer] InitMerchantDatas:", TraderLocalTable)
  if TraderLocalTable then
    for traderId, traderRow in pairs(TraderLocalTable) do
      local traderConfig = {
        TraderID = traderRow.TraderID,
        TraderName = traderRow.TraderName,
        TraderTitle = traderRow.TraderTitle,
        TraderCenterType = traderRow.TraderCenterType,
        TraderTypeNameList = traderRow.TraderTypeNameList,
        TraderTypeIDList = traderRow.TraderTypeIDList,
        TraderIconPath = traderRow.TraderIconPath,
        UnlockRepLv = traderRow.UnlockRepLv
      }
      local merchantStruct = MerchantStruct:NewIns(traderConfig)
      table.insert(data._merchantStructList, merchantStruct)
      data._mapPrestigeId2Mid[merchantStruct.prestigeId] = traderConfig.TraderID
    end
  end
  table.sort(data._merchantStructList, function(a, b)
    return a.merchantId < b.merchantId
  end)
end

-- Original source @ShopServer.lua, lines 874-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMerchantIdList]
ShopServer.GetMerchantIdList = function(self)
  local data = self:_Data()
  local midList = {}
  for idx, merchantStruct in ipairs(data._merchantStructList) do
    if idx <= 5 then
      table.insert(midList, merchantStruct.merchantId)
    end
  end
  return midList
end

-- Original source @ShopServer.lua, lines 885-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMerchantStructList]
ShopServer.GetMerchantStructList = function(self)
  local data = self:_Data()
  return data._merchantStructList
end

-- Original source @ShopServer.lua, lines 890-897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMerchantDataById]
ShopServer.GetMerchantDataById = function(self, merchantId)
  local data = self:_Data()
  for idx, merchantStruct in ipairs(data._merchantStructList) do
    if merchantStruct.merchantId == merchantId then
      return merchantStruct:GetMerchantData()
    end
  end
end

-- Original source @ShopServer.lua, lines 899-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMerchantStructById]
ShopServer.GetMerchantStructById = function(self, merchantId)
  local data = self:_Data()
  for idx, merchantStruct in ipairs(data._merchantStructList) do
    if merchantStruct.merchantId == merchantId then
      return merchantStruct
    end
  end
end

-- Original source @ShopServer.lua, lines 908-915.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMerchantStructByPid]
ShopServer.GetMerchantStructByPid = function(self, pid)
  local data = self:_Data()
  for idx, merchantStruct in ipairs(data._merchantStructList) do
    if merchantStruct:GetPrestigeId() == pid then
      return merchantStruct
    end
  end
end

-- Original source @ShopServer.lua, lines 922-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FetchServerData]
ShopServer.FetchServerData = function(self)
  loginfo("ShopServer:FetchServerData()")
  self:FetchMerchantsWithGoods()
end

-- Original source @ShopServer.lua, lines 927-977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FreshMerchantsOnly]
ShopServer.FreshMerchantsOnly = function(self, fCallbackIns, fErrCallbackIns)
  local data = self:_Data()
  data._mapMerchantId2Slots = {}
  if not IsCallable(fErrCallbackIns) then
    fErrCallbackIns = nil
  end

  local function fOnGetMerchantsRes(res)
    if res.result == 0 then
      local bArenaShop = ShopServer.ShopType.Arena == self._shopType
      local merchants_list = bArenaShop and res.sol_challenge_merchants or res.merchants
      loginfo("拉取商人成功, self._shopType", self._shopType, merchants_list)
      for _, merchant in ipairs(merchants_list) do
        local merchantStruct = self:GetMerchantStructById(merchant.id)
        if merchantStruct then
          merchantStruct:SetMerchantData(merchant)
        end
        data._mapMerchantId2Slots[merchant.id] = {}
        local TraderTable = self:_GetTraderTable()
        if TraderTable then
          local merchantRow = TraderTable[tostring(merchant.id)]
          if merchantRow then
            local defaultSlot = merchantRow.DefaultSlot
            table.insert(data._mapMerchantId2Slots[merchant.id], defaultSlot)
            local allMatchSlots = StringUtil.StringSplit(merchantRow.allMatchSlots, ",")
            if allMatchSlots then
              for _, Slot in pairs(allMatchSlots) do
                table.insert(data._mapMerchantId2Slots[merchant.id], Slot)
              end
            end
          end
        end
      end
      if fCallbackIns then
        fCallbackIns()
        fCallbackIns = nil
      end
    else
      logerror("拉取商人失败")
      if fErrCallbackIns then
        fErrCallbackIns()
        fErrCallbackIns = nil
      end
    end
  end

  local req = pb.CSMallGetMerchantsReq:New()
  req:Request(fOnGetMerchantsRes, {bNeedResendAfterReconnected = true})
end

-- Original source @ShopServer.lua, lines 982-991.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_ResolveShopTypeFromMallResMatchInfo]
ShopServer.ResolveShopTypeFromMallResMatchInfo = function(self, res)
  local mi = res and res.match_info
  if mi == nil then
    return ShopServer.ShopType.Normal
  end
  if self:CheckIsSOLChalleng(mi) then
    return ShopServer.ShopType.Arena
  end
  return ShopServer.ShopType.Normal
end

-- Original source @ShopServer.lua, lines 998-1053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_FetchTraderPageLabelConfig]
ShopServer.FetchTraderPageLabelConfig = function(self, fCallback)
  local function fOnGetTraderPageLabelConfigRes(res)
    if res.result == 0 then
      local responseShopType = self:_ResolveShopTypeFromMallResMatchInfo(res)
      
      local data = self:_GetDataNamespaceForShopType(responseShopType)
      local deltaTipLabelNo1List = {}
      local oldVisibleLabelNo1List
      if res.cfg_list then
        oldVisibleLabelNo1List = {}
        for _, id in ipairs(self:GetCurAvailableLabelNo1List(data)) do
          table.insert(oldVisibleLabelNo1List, id)
        end
        data._mapMainId2DividedTimeConfig = {}
        for _, sconfig in ipairs(res.cfg_list) do
          data._mapMainId2DividedTimeConfig[sconfig.label_no1] = {
            bIsLimitTime = sconfig.limit_time,
            startTime = sconfig.start_time,
            endTime = sconfig.end_time
          }
        end
        data._curActiveLabelNo1List, data._curRefreshLableNo1List = self:_InitActiveAndRefreshLabelNo1List(data)
      end
      if res.next_get_time and res.next_get_time ~= 0 then
        data._nextRefreshTimeStamp = res.next_get_time
      else
        data._nextRefreshTimeStamp = setdefault(data._nextRefreshTimeStamp, Facade.ClockManager:GetLocalTimestamp())
        data._nextRefreshTimeStamp = data._nextRefreshTimeStamp + 3600
        logerror("ShopServer:_FetchTraderPageLabelConfig res.next_get_time invalid =", res.next_get_time, "客户端自增self._nextRefreshTimeStamp =", data._nextRefreshTimeStamp)
      end
      if responseShopType == self._shopType then
        self.curAvailableLabelNo1List = self:GetCurAvailableLabelNo1List()
      end
      if res.cfg_list and oldVisibleLabelNo1List then
        local curTimeStamp = Facade.ClockManager:GetLocalTimestamp()
        local newVisible = self:GetCurAvailableLabelNo1List(data, responseShopType)
        for _, labelNo1 in ipairs(oldVisibleLabelNo1List) do
          if table.keyof(newVisible, labelNo1) == 0 then
            local newCfg = data._mapMainId2DividedTimeConfig[labelNo1]
            if newCfg and newCfg.bIsLimitTime == 1 and curTimeStamp > newCfg.endTime then
              table.insert(deltaTipLabelNo1List, labelNo1)
            end
          end
        end
      end
      if fCallback then
        fCallback()
      end
      if responseShopType == self._shopType then
        self.Events.evtLabelNo1ConfigUpdated:Invoke(deltaTipLabelNo1List)
      end
    end
  end

  local req = pb.CSMallGetLabelNo1ConfigReq:New()
  req.match_info = self:GetMatchModelInfo()
  req:Request(fOnGetTraderPageLabelConfigRes)
end

-- Original source @ShopServer.lua, lines 1058-1067.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckIsFloatingLabelNo1]
ShopServer.CheckIsFloatingLabelNo1 = function(self, labelNo1)
  local data = self:_Data()
  if labelNo1 and data._mapMainId2DividedTimeConfig then
    local labelConfig = data._mapMainId2DividedTimeConfig[labelNo1]
    if labelConfig.bIsLimitTime == 1 then
      return true, labelConfig.startTime, labelConfig.endTime
    end
  end
  return false, 0, 0
end

-- Original source @ShopServer.lua, lines 1070-1088.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_InitActiveAndRefreshLabelNo1List]
ShopServer.InitActiveAndRefreshLabelNo1List = function(self, dataOverride)
  local data = dataOverride or self:_Data()
  local activeLabelNo1List = {}
  local refreshLabelNo1List = {}
  if data._mapMainId2DividedTimeConfig then
    for mainId, labelConfig in pairs(data._mapMainId2DividedTimeConfig) do
      if labelConfig.bIsLimitTime == 1 then
        local curTimeStamp = Facade.ClockManager:GetLocalTimestamp()
        if curTimeStamp >= labelConfig.startTime and curTimeStamp <= labelConfig.endTime then
          table.insert(activeLabelNo1List, mainId)
        end
        table.insert(refreshLabelNo1List, mainId)
      else
        table.insert(activeLabelNo1List, mainId)
      end
    end
  end
  return activeLabelNo1List, refreshLabelNo1List
end

-- Original source @ShopServer.lua, lines 1091-1112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetCurAvailableLabelNo1List]
ShopServer.GetCurAvailableLabelNo1List = function(self, dataOverride, shopType)
  local data = dataOverride or self:_Data()
  local activeLabelNo1List = {}
  local shop_Type = shopType or self._shopType
  local datatable_name = shop_Type == ShopServer.ShopType.Arena and "TraderPageArena" or "TraderPage"
  if data._mapMainId2DividedTimeConfig then
    for mainId, limitTimeInfo in pairs(data._mapMainId2DividedTimeConfig) do
      if ShopHelperTool.CheckLabelNo1Valid(mainId, datatable_name) then
        if limitTimeInfo.bIsLimitTime == 0 then
          table.insert(activeLabelNo1List, mainId)
        else
          local curTimeStemp = Facade.ClockManager:GetLocalTimestamp()
          if curTimeStemp >= limitTimeInfo.startTime and curTimeStemp <= limitTimeInfo.endTime then
            table.insert(activeLabelNo1List, mainId)
          end
        end
      end
    end
  end
  return activeLabelNo1List
end

-- Original source @ShopServer.lua, lines 1114-1126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckIsLabelNo1Available]
ShopServer.CheckIsLabelNo1Available = function(self, curLabelNo1)
  if not self.curAvailableLabelNo1List then
    self.curAvailableLabelNo1List = self:GetCurAvailableLabelNo1List()
  end
  if curLabelNo1 then
    for _, lableNo1 in pairs(self.curAvailableLabelNo1List) do
      if lableNo1 == curLabelNo1 then
        return true
      end
    end
  end
  return false
end

-- Original source @ShopServer.lua, lines 1129-1131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FetchMerchantsWithGoods]
ShopServer.FetchMerchantsWithGoods = function(self, fOnFetchGoodsCallback)
  self:FetchMerchantsWithGoodsEx(fOnFetchGoodsCallback, nil)
end

-- Original source @ShopServer.lua, lines 1135-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FetchMerchantsWithGoodsEx]
ShopServer.FetchMerchantsWithGoodsEx = function(self, fOnFetchGoodsCallback, fErrCallback)
  if Server.ShopArenaServer:IsSolChallengFinish() then
    loginfo("ShopServer:FetchMerchantsWithGoodsEx 挑战已结束")
    if fErrCallback then
      fErrCallback()
    end
    return
  end

  local function fOnFetchAllGoods()
    self:_PartFetchAllGoods(fOnFetchGoodsCallback)
  end

  self:FreshMerchantsOnly(fOnFetchAllGoods, fErrCallback)
  self:_FetchTraderPageLabelConfig()
  self:_PartFetchDynamicGuidePirce()
end

-- Original source @ShopServer.lua, lines 1155-1201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:TryCompareShopCdnVer]
ShopServer.TryCompareShopCdnVer = function(self, bOnlyGoods)
  if self.isFetchingBuyGoods then
    logerror("ShopServer:TryCompareShopCdnVer 正在拉取商品列表中")
    return
  end
  bOnlyGoods = setdefault(bOnlyGoods, true)

  local function fOnPartResCallback(res, reqWrapperIns)
    if res.version_info ~= nil then
      local responseShopType = self:_ResolveShopTypeFromMallResMatchInfo(res)
      local data = self:_GetDataNamespaceForShopType(responseShopType)
      if res.version_info.load_time == data._shopCdnVersion then
        reqWrapperIns:Reset()
        logwarning("[ShopServer Cdn Version] TryCompareShopCdnVer fOnPartResCallback version_info has no change:", data._shopCdnVersion)
      else
        logerror("[ShopServer Cdn Version] TryCompareShopCdnVer fOnPartResCallback version_info changed:", data._shopCdnVersion, " ====> ", res.version_info.load_time)
        reqWrapperIns:Reset()
        if bOnlyGoods then
          self:_PartTwoFetchBuyGoods()
        else
          self:FetchMerchantsWithGoods()
        end
      end
    end
  end

  local function fOnSuccessCallback(time)
    logwarning("[ShopServer Cdn Version] TryCompareShopCdnVer fOnSuccessCallback total times:", time)
  end

  local function fOnFailureCallback(time)
    logerror("[ShopServer Cdn Version] TryCompareShopCdnVer fOnFailureCallback get times:", time)
  end

  local req = pb.CSMallGetBuyGoodsReq:New()
  req.match_info = self:GetMatchModelInfo()
  local partParam = {
    start_index = 0,
    get_num = 0,
    time = 0,
    reqIns = req,
    fOnSuccessCallback = fOnSuccessCallback,
    fOnFailureCallback = fOnFailureCallback
  }
  req:PartRequest(fOnPartResCallback, {maxWaitTime = 10}, nil, partParam)
end

-- Original source @ShopServer.lua, lines 1205-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_PartFetchAllGoods]
ShopServer.PartFetchAllGoods = function(self, fOnFetchGoodsCallback)
  self:_PartOneFetchRecycleGoods()
  self:_PartTwoFetchBuyGoods(fOnFetchGoodsCallback)
end

-- Original source @ShopServer.lua, lines 1210-1333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_PartOneFetchRecycleGoods]
ShopServer.PartOneFetchRecycleGoods = function(self)
  if self.reqInsRecycleRunning then
    self.reqInsRecycleRunning:Reset()
    self.reqInsRecycleRunning = nil
  end
  local clearShopType = self._shopType
  local dataClear = self:_GetDataNamespaceForShopType(clearShopType)
  dataClear.cannotRecycleList = {}

  local function fOnGetRecycleGoodsRes(res, reqWrapperIns)
    if res.result == 0 then
      local responseShopType = self:_ResolveShopTypeFromMallResMatchInfo(res)
      local data = self:_GetDataNamespaceForShopType(responseShopType)
      if res.recyle_props then
        for _, prop in ipairs(res.recyle_props) do
          local propItemId = prop.prop_info.id
          if ItemConfigTool.GetItemConfigById(propItemId) then
            if prop.exchange_type == EShopOptType.Purchase then
              local priceInfo = prop.prices[1]
              if priceInfo then
                local currencyClientType = MapCurrencyId2ClientType[priceInfo.money_type]
                data._mapItemId2PriceConfig[propItemId] = setdefault(data._mapItemId2PriceConfig[propItemId], PriceConfigInfoDefine:new())
                data._mapItemId2PriceConfig[propItemId][EItemId2RecyclePriceID.currencyClientType] = currencyClientType
                data._mapItemId2PriceConfig[propItemId][EItemId2RecyclePriceID.recyclePricePercent] = prop.recycle_price_percent
                data._mapItemId2MallRecycle[propItemId] = prop.mall_recycle_price
                if data._cacheIdDur2MallRecyclePrice[propItemId] then
                  data._cacheIdDur2MallRecyclePrice[propItemId] = nil
                end
                if prop.cannot_recycle == true then
                  table.insert(data.cannotRecycleList, propItemId)
                end
              elseif not VersionUtil.EnablePerformanceMode() then
                loginfo("[Sell Item Log]id 为" .. propItemId .. "的商品回收价格为空")
              end
            end
          elseif not VersionUtil.EnablePerformanceMode() then
            loginfo("[Sell Item Log]Item表不存在ID为" .. propItemId .. "的行")
          end
        end
      else
        logerror("[Sell Item Log]ShopServer:_PartOneFetchRecycleGoods() res.recyle_props is nil")
      end
      if res.is_finish then
        if self.reqInsRecycleRunning then
          self.reqInsRecycleRunning:Reset()
          self.reqInsRecycleRunning = nil
        end
        self:PrintTableLength("self._mapItemId2PriceConfig", data._mapItemId2PriceConfig)
        self:PrintTableLength("self._mapItemId2MallRecycle", data._mapItemId2MallRecycle)
      end
    elseif res.result ~= -1 then
      if self.reqInsRecycleRunning then
        self.reqInsRecycleRunning:Reset()
        self.reqInsRecycleRunning = nil
      end
      logerror("ShopServer:_PartOneFetchRecycleGoods 商品[回收]协议拉取失败", res.result)
    else
      logerror("ShopServer:_PartOneFetchRecycleGoods 商品[回收]协议拉取超时，保留reqIns 等待重连重拉")
    end
  end

  local function fOnSuccessCallback(time)
    loginfo("[Sell Item Log] _PartOneFetchRecycleGoods [分段拉取 - 回收] 已完成, 总共拉取次数:", time)
  end

  local function fOnFailureCallback(time)
    logerror("[Sell Item Log] _PartOneFetchRecycleGoods 商品[回收]协议拉取失败, 已经拉取次数:", time)
  end

  local req = pb.CSMallGetRecycleGoodsReq:New()
  req.match_info = self:GetMatchModelInfo()
  local partParam = {
    start_index = 0,
    get_num = 500,
    time = 0,
    reqIns = req,
    fOnSuccessCallback = fOnSuccessCallback,
    fOnFailureCallback = fOnFailureCallback
  }
  self.reqInsRecycleRunning = req:PartRequest(fOnGetRecycleGoodsRes, {bNeedResendAfterReconnected = true, maxWaitTime = 10}, nil, partParam)
end

-- Original source @ShopServer.lua, lines 1335-1459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_PartTwoFetchBuyGoods]
ShopServer.PartTwoFetchBuyGoods = function(self, fOnFetchGoodsCallback)
  if self.reqInsBuyRunning then
    self.reqInsBuyRunning:Reset()
    self.reqInsBuyRunning = nil
  end
  local tempMapItemId2IsOnSell = {}
  local tempMallShopItemList = {}
  local tempMapItemId2BuyPrice = {}
  local tempRefreshShopItemList = {}
  local tempMapExchangeId2SItem = {}
  local tempMapId2ExchangeIdList = {}
  local tempMapSlotType2ShopItems = {}
  local tempMapSlotType2ShopIds = {}

  local function fOnGetBuyGoodsRes(res)
    local responseShopType = self:_ResolveShopTypeFromMallResMatchInfo(res)
    local savedShopType = self._shopType
    self._shopType = responseShopType
    if res.result == 0 then
      self.isFetchingBuyGoods = true
      for _, prop in ipairs(res.buy_props) do
        local newShopItem = self:GenShopItemByProp(prop)
        if newShopItem then
          local purchasePriceConfig, isOnSell = self:GenItemPurchasePriceByProp(prop)
          if newShopItem:CheckIsOnShelve() then
            table.insert(tempMallShopItemList, newShopItem)
            tempMapExchangeId2SItem[prop.exchange_id] = newShopItem
            declare_if_nil(tempMapId2ExchangeIdList, prop.prop_info.id, {})
            if table.keyof(tempMapId2ExchangeIdList[prop.prop_info.id], prop.exchange_id) == 0 then
              table.insert(tempMapId2ExchangeIdList[prop.prop_info.id], prop.exchange_id)
            end
            if prop.preset_id ~= 0 then
              declare_if_nil(tempMapId2ExchangeIdList, prop.preset_id, {})
              if table.keyof(tempMapId2ExchangeIdList[prop.preset_id], prop.exchange_id) == 0 then
                table.insert(tempMapId2ExchangeIdList[prop.preset_id], prop.exchange_id)
              end
            end
            if newShopItem:GetExchangeType() == EShopOptType.Purchase and isOnSell then
              self:_AddItemToSlotTypeCache(newShopItem, tempMapSlotType2ShopItems, tempMapSlotType2ShopIds)
            end
          end
          if newShopItem.isLimitTime == 1 then
            table.insert(tempRefreshShopItemList, newShopItem)
          end
          if newShopItem:GetExchangeType() == EShopOptType.Purchase and next(purchasePriceConfig) then
            tempMapItemId2BuyPrice[newShopItem:GetItemID()] = purchasePriceConfig
            if isOnSell then
              tempMapItemId2IsOnSell[newShopItem:GetItemID()] = isOnSell
            end
          end
        else
          logerror("ShopServer:_PartTwoFetchBuyGoods 生成ShopItem失败exchangeId=", prop.exchange_id)
        end
      end
      if res.is_finish then
        local data = self:_GetDataNamespaceForShopType(responseShopType)
        data.mallShopItemList = tempMallShopItemList
        data._mapItemId2BuyPrice = tempMapItemId2BuyPrice
        data._mapItemId2IsOnSell = tempMapItemId2IsOnSell
        data._mallRefreshShopItemList = tempRefreshShopItemList
        data._mapExchangeID2SItem = tempMapExchangeId2SItem
        data._mapID2ExchangeIdList = tempMapId2ExchangeIdList
        data._mapSlotType2ShopItems = tempMapSlotType2ShopItems
        data._mapSlotType2ShopIds = tempMapSlotType2ShopIds
        self:PrintTableLength("self.mallShopItemList", data.mallShopItemList)
        if res.version_info ~= nil then
          data._shopCdnVersion = res.version_info.load_time
          logwarning("[ShopServer Cdn Version] 当前商店 cdn更新为 version_info.load_time:", data._shopCdnVersion)
        end
        self:_FetchGoodsLimit(fOnFetchGoodsCallback, responseShopType)
        self.isFetchingBuyGoods = false
        self:_FetchUnlockExchangeIdList()
        if self.reqInsBuyRunning then
          self.reqInsBuyRunning:Reset()
          self.reqInsBuyRunning = nil
        end
        logwarning("[分段拉取 - 购买] 已完成 总商品数：", #data.mallShopItemList)
        self.Events.evtFetchBuyGoodsFinish:Invoke(data.mallShopItemList)
      end
    elseif res.result ~= -1 then
      self.isFetchingBuyGoods = false
      if self.reqInsBuyRunning then
        self.reqInsBuyRunning:Reset()
        self.reqInsBuyRunning = nil
      end
      logerror("商品[售卖]协议拉取失败", res.result)
    else
      logerror("ShopServer:_PartTwoFetchBuyGoods 商品[售卖]协议拉取超时，保留reqIns 等待重连重拉")
    end
    self._shopType = savedShopType
  end

  local req = pb.CSMallGetBuyGoodsReq:New()
  req.match_info = self:GetMatchModelInfo()
  self.reqInsBuyRunning = req:PartRequest(fOnGetBuyGoodsRes, {bNeedResendAfterReconnected = true, maxWaitTime = 10})
end

-- Original source @ShopServer.lua, lines 1461-1483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GenShopItemByProp]
ShopServer.GenShopItemByProp = function(self, prop)
  local newShopItem
  if prop then
    local tbMall = self:_GetMallTable()
    if prop.for_sale then
      do
        local propItemId = prop.prop_info.id
        if ItemConfigTool.GetItemConfigById(propItemId) then
          local localInfo = tbMall[tostring(prop.exchange_id)]
          local propExchangeId = prop.exchange_id
          newShopItem = ShopItemStruct:NewIns(prop, localInfo)
        else
          if not VersionUtil.EnablePerformanceMode() then
            loginfo("Item表不存在ID为" .. propItemId .. "的行")
          else
          end
        end
      end
    end
  else
    logerror("ShopServer:GenShopItemByProp prop is nil ")
  end
  return newShopItem
end

-- Original source @ShopServer.lua, lines 1489-1530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GenItemPurchasePriceByProp]
ShopServer.GenItemPurchasePriceByProp = function(self, prop)
  local priceConfig = {}
  local isOnSell = false
  local propItemId = prop.prop_info.id
  if prop and prop.for_sale and ItemConfigTool.GetItemConfigById(propItemId) then
    if prop.exchange_type == EShopOptType.Purchase then
      local propExchangeId = prop.exchange_id
      if prop.prices[1] and prop.prices[1].price then
        local money_type = prop.prices[1].money_type
        local price = prop.prices[1].price
        local currencyClientType = MapCurrencyId2ClientType[money_type]
        local currencyId = Server.CurrencyServer:ConvertCurrencyIdByItemId(money_type)
        currencyId = Server.CurrencyServer:ConvertCurrencyId(currencyId, ECurrencyBindType.BindAndUnbind)
        priceConfig = {
          currencyClientType = currencyClientType,
          currencyId = currencyId,
          num = price
        }
        if 0 < price then
          isOnSell = true
        end
      else
        local tbMall = self:_GetMallTable()
        if tbMall then
          local isArenna = self._shopType == ShopServer.ShopType.Arena
          priceConfig = {
            currencyClientType = isArenna and ECurrencyClientType.SOLChallengeCoin or ECurrencyClientType.OnlyUnBind,
            currencyId = isArenna and ECurrencyClientId.SOLChallengeCoin or ECurrencyClientId.Tina,
            num = tbMall[tostring(propExchangeId)] and tbMall[tostring(propExchangeId)].CostItem1Num or 0
          }
        end
      end
    end
  else
    logerror("ShopServer:GetShpItemPrice prop is nil ")
  end
  if self._shopType == ShopServer.ShopType.Arena then
    isOnSell = true
  end
  return priceConfig, isOnSell
end

-- Original source @ShopServer.lua, lines 1536-1541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:ForceUpdateDynamicGuidePrice]
ShopServer.ForceUpdateDynamicGuidePrice = function(self)
  local data = self:_Data()
  data.sync_digest = ""
  self:_PartFetchDynamicGuidePirce()
  loginfo("ShopServer:ForceUpdateDynamicGuidePrice 强制刷新动态指导价")
end

-- Original source @ShopServer.lua, lines 1543-1555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FetchDynamicGuidePirce]
ShopServer.FetchDynamicGuidePirce = function(self)
  local data = self:_Data()
  if data._lastDynamicGuidePriceFetchedTimestamp then
    local delta = Facade.ClockManager:GetLocalTimestamp() - data._lastDynamicGuidePriceFetchedTimestamp
    if delta < DEFAULT_CHECK_THRESHOld then
      return
    end
  end
  self:_PartFetchDynamicGuidePirce()
  data = self:_Data()
  data._guidPriceCD = DEFAULT_FETCH_THRESHOld
end

-- Original source @ShopServer.lua, lines 1557-1636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_PartFetchDynamicGuidePirce]
ShopServer.PartFetchDynamicGuidePirce = function(self)
  local requestShopType = self._shopType
  local bIsArenaRequest = requestShopType == ShopServer.ShopType.Arena
  loginfo("ShopServer:FetchDynamicGuidePirce", "requestShopType=", requestShopType, "past_stable_price=", bIsArenaRequest)
  if self.reqInsAutoPriceRunning then
    self.reqInsAutoPriceRunning:Reset()
    self.reqInsAutoPriceRunning = nil
  end
  local bIsUpdated = false

  local function fOnGetAutoPriceRes(res)
    if res.result == 0 then
      local data = self:_GetDataNamespaceForShopType(requestShopType)
      if res.past_stable_price and not bIsArenaRequest then
        loginfo("ShopServer:FetchDynamicGuidePirce res.past_stable_price 与当前请求模式不一致，忽略", requestShopType, res.past_stable_price)
      end
      if res.price_list then
        for _, prop in pairs(res.price_list) do
          data._mapItemId2DynamicGuidePrice = setdefault(data._mapItemId2DynamicGuidePrice, {})
          if data._mapItemId2DynamicGuidePrice[prop.prop_id] and data._mapItemId2DynamicGuidePrice[prop.prop_id] ~= prop.price and not bIsUpdated then
            bIsUpdated = true
          end
          data._mapItemId2DynamicGuidePrice[prop.prop_id] = prop.price
          if data._cacheIdDur2DynamicGuidePrice[prop.prop_id] then
            data._cacheIdDur2DynamicGuidePrice[prop.prop_id] = nil
          end
        end
      end
      if res.finish then
        data._lastDynamicGuidePriceFetchedTimestamp = Facade.ClockManager:GetLocalTimestamp()
        self.Events.evtDynamicGuidPriceFinishFetch:Invoke(bIsUpdated)
        if self.reqInsAutoPriceRunning then
          self.reqInsAutoPriceRunning:Reset()
          self.reqInsAutoPriceRunning = nil
        end
        self:PrintTableLength("self._mapItemId2DynamicGuidePrice", data._mapItemId2DynamicGuidePrice)
      end
      if res.new_sync_digest then
        data.sync_digest = res.new_sync_digest
      end
    elseif res.result ~= -1 then
      local data = self:_GetDataNamespaceForShopType(requestShopType)
      data._lastDynamicGuidePriceFetchedTimestamp = Facade.ClockManager:GetLocalTimestamp()
      self.Events.evtDynamicGuidPriceFinishFetch:Invoke(bIsUpdated)
      if self.reqInsAutoPriceRunning then
        self.reqInsAutoPriceRunning:Reset()
        self.reqInsAutoPriceRunning = nil
      end
      logerror("ShopServer:_PartFetchDynamicGuidePirce 动态指导价协议拉取失败", res.result)
    else
      logerror("ShopServer:_PartFetchDynamicGuidePirce 动态指导价协议拉取超时，保留reqIns 等待重连重拉")
    end
  end

  local function fOnSuccessCallback(res)
    loginfo("[Sell Item Log] _PartFetchDynamicGuidePirce [分段拉取 - 回收] 已完成")
  end

  local function fOnFailureCallback(res)
    logerror("[Sell Item Log] _PartFetchDynamicGuidePirce 商品[回收]协议拉取失败, 最终digest", res.new_sync_digest)
  end

  local req = pb.CSAuctionAutoLoadGuidePriceReq:New()
  local data = self:_GetDataNamespaceForShopType(requestShopType)
  local partParam = {
    reqIns = req,
    start_digest = data.sync_digest or "",
    fOnPartResCallback = fOnGetAutoPriceRes,
    fOnSuccessCallback = fOnSuccessCallback,
    fOnFailureCallback = fOnFailureCallback
  }
  local reqPartDigestWrapper = ReqPartDigestWrapper:NewIns(req, partParam)
  req.past_stable_price = bIsArenaRequest
  self.reqInsAutoPriceRunning = req:PartRequest(fOnGetAutoPriceRes, {bNeedResendAfterReconnected = true, maxWaitTime = 10}, reqPartDigestWrapper, partParam)
end

-- Original source @ShopServer.lua, lines 1638-1645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnPrestigeLvUpgraded]
ShopServer.OnPrestigeLvUpgraded = function(self, mapPid2LvChange)
  local data = self:_Data()
  if not self.isFetchingBuyGoods and next(data._mapExchangeID2SItem) and self._shopType ~= ShopServer.ShopType.Arena then
    self:_FetchUnlockExchangeIdList()
  end
end

-- Original source @ShopServer.lua, lines 1647-1653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnSeasonLevelUpgraded]
ShopServer.OnSeasonLevelUpgraded = function(self, seasonLevel, preSeasonLevel)
  if not self.isFetchingBuyGoods and self._shopType ~= ShopServer.ShopType.Arena then
    self:_FetchUnlockExchangeIdList()
  end
end

-- Original source @ShopServer.lua, lines 1655-1661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnUpdateQuestState]
ShopServer.OnUpdateQuestState = function(self, id)
  if Server.QuestServer:GetQuestInfoById(id) and Server.QuestServer:GetQuestInfoById(id).state == QuestState.Rewarded and not self.isFetchingBuyGoods and self._shopType ~= ShopServer.ShopType.Arena then
    self:_FetchUnlockExchangeIdList()
  end
end

-- Original source @ShopServer.lua, lines 1663-1668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:OnJoinTeam]
ShopServer.OnJoinTeam = function(self)
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(gameflow) then
    self:FetchDynamicGuidePirce()
  end
end

-- Original source @ShopServer.lua, lines 1671-1729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_FreshShopItemsByLimit]
ShopServer.FreshShopItemsByLimit = function(self, limit_items, shopTypeOverride)
  local deltaExchangeIdList = {}
  local deltaStr = ""
  local illExchangeIdList = {}
  local data = self:_GetDataNamespaceForShopType(shopTypeOverride or self._shopType)
  data._mapServerTimp2LimitSItemList = {}
  for k, v in pairs(limit_items) do
    local shopItem = data._mapExchangeID2SItem[v.exchange_id]
    local alreadyBuyNum = v.buy_num
    local alreadyRecycleNum = v.recycle_num_daily
    if shopItem then
      local prop = shopItem:GetRawProp()
      if shopItem:GetRawItemNum() ~= -1 then
        shopItem:InitLimitInfo(v)
        shopItem:InitAmountInfo(prop)
        shopItem:SetArenaShopGroupBuyedNum(v.buy_num_group)
        local exchangeId = shopItem.exchangeId
        local curLimitNum = prop.prop_info.num
        local cacheNum = data._cacheMapLimitValues[exchangeId]
        if cacheNum and cacheNum ~= curLimitNum then
          table.insert(deltaExchangeIdList, exchangeId)
          if curLimitNum and exchangeId then
            deltaStr = deltaStr .. "exchangeId:" .. exchangeId .. " curLimitNum:" .. curLimitNum
          end
        end
        data._cacheMapLimitValues[exchangeId] = curLimitNum
      end
      data._mapMid2LimitShopItem[shopItem.merchantId] = setdefault(data._mapMid2LimitShopItem[shopItem.merchantId], {})
      local key = table.keyof(data._mapMid2LimitShopItem[shopItem.merchantId], shopItem)
      if key == 0 then
        table.insert(data._mapMid2LimitShopItem[shopItem.merchantId], shopItem)
      else
        data._mapMid2LimitShopItem[shopItem.merchantId][key] = shopItem
      end
      data._mapServerTimp2LimitSItemList = setdefault(data._mapServerTimp2LimitSItemList, {})
      if shopItem and shopItem.limitMallInfo and shopItem.limitMallInfo.next_period_start and shopItem.limitMallInfo.next_period_start ~= 0 then
        data._mapServerTimp2LimitSItemList[shopItem.limitMallInfo.next_period_start] = setdefault(data._mapServerTimp2LimitSItemList[shopItem.limitMallInfo.next_period_start], {})
        table.insert(data._mapServerTimp2LimitSItemList[shopItem.limitMallInfo.next_period_start], shopItem)
      end
    else
      table.insert(illExchangeIdList, v.exchange_id)
    end
  end
  loginfo("限量商品数量更新！", deltaStr)
end

-- Original source @ShopServer.lua, lines 1731-1746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetLimitShopItemListByMid]
ShopServer.GetLimitShopItemListByMid = function(self, mid, limitType)
  local data = self:_Data()
  local limitTimes = {}
  if mid and data._mapMid2LimitShopItem and data._mapMid2LimitShopItem[mid] then
    if not limitType then
      return data._mapMid2LimitShopItem[mid]
    else
      for _, SItem in pairs(data._mapMid2LimitShopItem[mid]) do
        if SItem:TryGetLimitType() == limitType then
          table.insert(limitTimes, SItem)
        end
      end
    end
  end
  return limitTimes
end

-- Original source @ShopServer.lua, lines 1748-1750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FreshLimitGoods]
ShopServer.FreshLimitGoods = function(self, fOnFreshLimitGoodsCallback)
  self:_FetchGoodsLimit(fOnFreshLimitGoodsCallback)
end

-- Original source @ShopServer.lua, lines 1753-1785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_FetchGoodsLimit]
ShopServer.FetchGoodsLimit = function(self, fOnFetchGoodsLimitCallback, shopTypeOverride)
  if Server.ShopArenaServer:IsSolChallengFinish() then
    loginfo("ShopServer:_FetchGoodsLimit IsSolChallengFinish")
    return
  end
  local shopType = shopTypeOverride or self._shopType

  local function fOnGetAllLimitRes(res)
    if res.result == 0 then
      self:_FreshShopItemsByLimit(res.limit_items, shopType)
      self.Events.evtShopItemReGenerated:Invoke()
      if fOnFetchGoodsLimitCallback then
        fOnFetchGoodsLimitCallback(res.limit_items)
        fOnFetchGoodsLimitCallback = nil
      end
      local data = self:_GetDataNamespaceForShopType(shopType)
      if res.version_info ~= nil and data._limitFreshVersion ~= res.version_info.load_time then
        data._limitFreshVersion = res.version_info.load_time
      end
    else
      logerror("商品Limit数量协议拉取失败")
    end
  end

  local req
  if shopType == ShopServer.ShopType.Arena then
    req = pb.CSMallGetSolChallengePlayerDailyLimitGoodsReq:New()
  else
    req = pb.CSMallGetPlayerDailyLimitGoodsReq:New()
  end
  req:Request(fOnGetAllLimitRes, {bEnableHighFrequency = true})
end

-- Original source @ShopServer.lua, lines 1787-1790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetSlotListByMerchantId]
ShopServer.GetSlotListByMerchantId = function(self, merchant_id)
  local data = self:_Data()
  return data._mapMerchantId2Slots[merchant_id]
end

-- Original source @ShopServer.lua, lines 1792-1798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetAllGiftListByMerchantId]
ShopServer.GetAllGiftListByMerchantId = function(self, merchant_id)
  local merchantData = self:GetMerchantDataById(merchant_id)
  if merchantData then
    return merchantData.gifts or {}
  end
  return {}
end

-- Original source @ShopServer.lua, lines 1800-1809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMerchantIdBySlotId]
ShopServer.GetMerchantIdBySlotId = function(self, slot_id)
  local data = self:_Data()
  for mid, slotList in pairs(data._mapMerchantId2Slots) do
    for _, slotId in pairs(slotList) do
      if slotId == tostring(slot_id) then
        return mid
      end
    end
  end
end

-- Original source @ShopServer.lua, lines 1814-1827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FreshPageShopItems]
ShopServer.FreshPageShopItems = function(self, mainPageId, subPageId)
  if subPageId == 0 then
    subPageId = nil
  end
  local data = self:_Data()
  if data.mallShopItemList and 0 < #data.mallShopItemList then
    self:_DoFreshMixPageShopItems(mainPageId, subPageId)
  else
    local function fOnFetchGoodsCallback()
      self:_DoFreshMixPageShopItems(mainPageId, subPageId)
    end
    
    self:FetchMerchantsWithGoods(fOnFetchGoodsCallback)
  end
end

-- Original source @ShopServer.lua, lines 1829-1839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_CheckIsMatchPage]
ShopServer.CheckIsMatchPage = function(self, shopItem, mainPageId, subPageId)
  local bMatchMain = true
  local bMatchSub = true
  if mainPageId then
    bMatchMain = shopItem.labelNo1 == mainPageId
  end
  if subPageId then
    bMatchSub = shopItem.labelNo2 == subPageId
  end
  return bMatchMain and bMatchSub
end

-- Original source @ShopServer.lua, lines 1841-1855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_DoFreshMixPageShopItems]
ShopServer.DoFreshMixPageShopItems = function(self, mainPageId, subPageId)
  local data = self:_Data()
  data.curMixShopItems = {}
  for _, shopItem in ipairs(data.mallShopItemList) do
    if self:CheckExchangeTypeEnable(shopItem:GetExchangeType()) and self:_CheckIsMatchPage(shopItem, mainPageId, subPageId) then
      table.insert(data.curMixShopItems, shopItem)
    end
  end
  loginfo("_DoFreshMixPageShopItems self.curMixShopItems 商品数量", #data.curMixShopItems)
  self.Events.evtMixShopItemsFresh:Invoke(data.curMixShopItems)
end

-- Original source @ShopServer.lua, lines 1857-1878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FreshFliterPageShopItems]
ShopServer.FreshFliterPageShopItems = function(self, allPageIdList, fShopItemFilterFunc)
  local data = self:_Data()
  data.curMixShopItems = {}
  for _, shopItem in ipairs(data.mallShopItemList) do
    if self:CheckExchangeTypeEnable(shopItem:GetExchangeType()) then
      if fShopItemFilterFunc then
        if fShopItemFilterFunc(shopItem) then
          table.insert(data.curMixShopItems, shopItem)
        end
      else
        table.insert(data.curMixShopItems, shopItem)
      end
    end
  end
  loginfo("FreshFliterPageShopItems self.curMixShopItems 商品数量", #data.curMixShopItems)
  self.Events.evtMixShopItemsFresh:Invoke(data.curMixShopItems)
end

-- Original source @ShopServer.lua, lines 1880-1883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetCurMixShopItems]
ShopServer.GetCurMixShopItems = function(self)
  local data = self:_Data()
  return data.curMixShopItems
end

-- Original source @ShopServer.lua, lines 1893-1938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_FetchUnlockExchangeIdList]
ShopServer.FetchUnlockExchangeIdList = function(self)
  if Server.ShopArenaServer:IsSolChallengFinish() then
    loginfo("ShopServer:_FetchUnlockExchangeIdList IsSolChallengFinish")
    return
  end

  local function fOnFetchUnlockExchangeIdList(res)
    if res.result == 0 then
      local curUnlockExchangeIdList = {}
      for idx, exchangeId in pairs(res.unlock_exchange_ids) do
        local shopItem = self:GetShopItemByExchangeId(exchangeId)
        if shopItem then
          table.insert(curUnlockExchangeIdList, exchangeId)
        end
      end
      
      local function fCallback(clickedRes)
        local responseShopType = self:_ResolveShopTypeFromMallResMatchInfo(clickedRes)
        local data = self:_GetDataNamespaceForShopType(responseShopType)
        data._newUnlockExchangeIdList = {}
        local clickedList = clickedRes.clicked_exchange_ids
        if clickedList then
          for _, unlockedEId in ipairs(curUnlockExchangeIdList) do
            if table.keyof(clickedList, unlockedEId) == 0 then
              table.insert(data._newUnlockExchangeIdList, unlockedEId)
            end
          end
        end
        self.Events.evtUnlockNewExchangeIdListChanged:Invoke(data._newUnlockExchangeIdList)
      end
      
      self:_FetchClickedExchangeIdList(fCallback)
    else
      logerror("ShopServer:_FetchUnlockExchangeIdList 拉取失败")
    end
  end

  local req
  if self._shopType == ShopServer.ShopType.Arena then
    req = pb.CSMallGetSolChallengeUnlockExchangeIdReq:New()
  else
    req = pb.CSMallGetUnlockExchangeIdReq:New()
  end
  req:Request(fOnFetchUnlockExchangeIdList)
end

-- Original source @ShopServer.lua, lines 1941-1957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_FetchClickedExchangeIdList]
ShopServer.FetchClickedExchangeIdList = function(self, fCallback)
  local function fOnFetchClickedExchangeIdList(res)
    if res.result == 0 and fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSMallGetClickedExchangeIdReq:New()
  req.match_info = self:GetMatchModelInfo()
  req:Request(fOnFetchClickedExchangeIdList)
end

-- Original source @ShopServer.lua, lines 1959-1968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetAllUnlockExchangeIdList]
ShopServer.GetAllUnlockExchangeIdList = function(self)
  local data = self:_Data()
  if data._newUnlockExchangeIdList then
    return data._newUnlockExchangeIdList
  end
  return {}
end

-- Original source @ShopServer.lua, lines 1971-1980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DebugClearAllUnlockExchangeIdList]
ShopServer.DebugClearAllUnlockExchangeIdList = function(self)
  local data = self:_Data()
  if data._newUnlockExchangeIdList then
    data._newUnlockExchangeIdList = {}
  end
  return {}
end

-- Original source @ShopServer.lua, lines 1982-2002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetIsUnlockNewByMid]
ShopServer.GetIsUnlockNewByMid = function(self, mid)
  local data = self:_Data()
  if data._newUnlockExchangeIdList ~= nil then
    for idx, exchangeId in ipairs(data._newUnlockExchangeIdList) do
      local shopItem = self:GetShopItemByExchangeId(exchangeId)
      if not shopItem then
        logerror("ShopServer:GetIsUnlockNewByMid 该解锁商品不存在于商品列表中", exchangeId)
      else
        if not self:CheckIsLabelNo1Available(shopItem.labelNo1) then
          logerror("ShopServer:GetIsUnlockNewByMid 该解锁商品页签未上架", exchangeId)
        end
        if shopItem and self:CheckIsLabelNo1Available(shopItem.labelNo1) and shopItem.merchantId == mid and Server.ShopArenaServer:_ShouldCountNewUnlockForShopReddot(shopItem, self._shopType) then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @ShopServer.lua, lines 2004-2024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetIsUnlockNewByLabelNo1]
ShopServer.GetIsUnlockNewByLabelNo1 = function(self, labelNo1)
  local data = self:_Data()
  if data._newUnlockExchangeIdList ~= nil then
    for idx, exchangeId in ipairs(data._newUnlockExchangeIdList) do
      local shopItem = self:GetShopItemByExchangeId(exchangeId)
      if not shopItem then
        logerror("ShopServer:GetIsUnlockNewByMid 该解锁商品不存在于商品列表中", exchangeId)
      else
        if not self:CheckIsLabelNo1Available(shopItem.labelNo1) then
          logerror("ShopServer:GetIsUnlockNewByMid 该解锁商品页签未上架", exchangeId)
        end
        if shopItem and self:CheckIsLabelNo1Available(shopItem.labelNo1) and shopItem.labelNo1 == labelNo1 and Server.ShopArenaServer:_ShouldCountNewUnlockForShopReddot(shopItem, self._shopType) then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @ShopServer.lua, lines 2026-2046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetIsUnlockNewByLabelNo2]
ShopServer.GetIsUnlockNewByLabelNo2 = function(self, labelNo2)
  local data = self:_Data()
  if data._newUnlockExchangeIdList ~= nil then
    for idx, exchangeId in ipairs(data._newUnlockExchangeIdList) do
      local shopItem = self:GetShopItemByExchangeId(exchangeId)
      if not shopItem then
        logerror("ShopServer:GetIsUnlockNewByMid 该解锁商品不存在于商品列表中", exchangeId)
      else
        if not self:CheckIsLabelNo1Available(shopItem.labelNo1) then
          logerror("ShopServer:GetIsUnlockNewByMid 该解锁商品页签未上架", exchangeId)
        end
        if shopItem and self:CheckIsLabelNo1Available(shopItem.labelNo1) and shopItem.labelNo2 == labelNo2 then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @ShopServer.lua, lines 2049-2058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetIsUnlockNewByExchangeId]
ShopServer.GetIsUnlockNewByExchangeId = function(self, exchangeId)
  local data = self:_Data()
  if data._newUnlockExchangeIdList and table.keyof(data._newUnlockExchangeIdList, exchangeId) ~= 0 then
    return true
  end
  return false
end

-- Original source @ShopServer.lua, lines 2060-2065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DelayToDelUnlockExchangeId]
ShopServer.DelayToDelUnlockExchangeId = function(self, exchangeId)
  local data = self:_Data()
  if table.keyof(data._delayToDelExchangeIdList, exchangeId) == 0 then
    table.insert(data._delayToDelExchangeIdList, exchangeId)
  end
end

-- Original source @ShopServer.lua, lines 2068-2077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:IsUnlockExchangeIdInDelayToDelList]
ShopServer.IsUnlockExchangeIdInDelayToDelList = function(self, exchangeId)
  if not exchangeId then
    return false
  end
  local data = self:_Data()
  if not data._delayToDelExchangeIdList then
    return false
  end
  return table.keyof(data._delayToDelExchangeIdList, exchangeId) ~= 0
end

-- Original source @ShopServer.lua, lines 2079-2088.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:ClearDelayToDelUnlockExchangeIdList]
ShopServer.ClearDelayToDelUnlockExchangeIdList = function(self)
  local data = self:_Data()
  if data._delayToDelExchangeIdList and next(data._delayToDelExchangeIdList) then
    local fOnResCallback = CreateCallBack(function(self, res)
      local data = self:_Data()
      data._delayToDelExchangeIdList = {}
    end, self)
    self:DoReqDelUnlockExchangeIdList(data._delayToDelExchangeIdList, fOnResCallback)
  end
end

-- Original source @ShopServer.lua, lines 2090-2119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoReqDelUnlockExchangeIdList]
ShopServer.DoReqDelUnlockExchangeIdList = function(self, delExchangeIdList, fOnResCallback)
  local function fOnFetchUnlockExchangeIdList(res)
    if res.result == 0 then
      local data = self:_Data()
      
      for idx, exchangeId in ipairs(delExchangeIdList) do
        table.removebyvalue(data._newUnlockExchangeIdList, exchangeId)
      end
      if fOnResCallback then
        fOnResCallback(res)
      end
      self.Events.evtUnlockNewExchangeIdListChanged:Invoke(self._unlockedExchangeIdList)
    else
    end
  end

  local req = pb.CSMallDelUnlockExchangeIdReq:New()
  req.unlock_exchange_ids = delExchangeIdList
  req.match_info = self:GetMatchModelInfo()
  req:Request(fOnFetchUnlockExchangeIdList, {bEnableHighFrequency = true})
end

-- Original source @ShopServer.lua, lines 2124-2140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMerchantDiscount]
ShopServer.GetMerchantDiscount = function(self, merchantId)
  return 1
end

-- Original source @ShopServer.lua, lines 2144-2152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopLocalBuyPrice]
ShopServer.GetShopLocalBuyPrice = function(self, itemId)
  local shopItem = self:GetPurchaseShopItemById(itemId)
  local currencyClientType = self:GetClientCurrencyTypeById(itemId)
  if shopItem then
    local finalBuyPrice = shopItem:GetShopLocalBuyPrice()
    return finalBuyPrice, currencyClientType
  end
  return 0, currencyClientType
end

-- Original source @ShopServer.lua, lines 2156-2166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopOriginBuyPrice]
ShopServer.GetShopOriginBuyPrice = function(self, itemId)
  local data = self:_Data()
  local buyPriceInfo = data._mapItemId2BuyPrice[itemId]
  if buyPriceInfo then
    return buyPriceInfo.num, buyPriceInfo.currencyClientType
  else
    logwarning("商品表中无法找到id为" .. itemId .. "的商品")
    return 0, ECurrencyClientType.OnlyUnBind
  end
  return 0, ECurrencyClientType.OnlyUnBind
end

-- Original source @ShopServer.lua, lines 2170-2186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopBuyPriceById]
ShopServer.GetShopBuyPriceById = function(self, itemId)
  local shopItem = self:GetPurchaseShopItemById(itemId)
  local currencyClientType = self:GetClientCurrencyTypeById(itemId)
  local currencyId = self:GetClientCurrencyIdById(itemId)
  if shopItem then
    local buyPrice = shopItem:GetShopPropBuyPrice()
    if buyPrice then
      return buyPrice, currencyClientType, currencyId
    else
      logwarning("ItemId为" .. itemId .. "的商品尚未上架")
      return 0, currencyClientType, currencyId
    end
  else
    logwarning("ItemId为" .. itemId .. "的商品ShopItem不存在")
    return 0, currencyClientType, currencyId
  end
end

-- Original source @ShopServer.lua, lines 2190-2206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopBuyPriceByExchangeId]
ShopServer.GetShopBuyPriceByExchangeId = function(self, exchangeId)
  local shopItem = self:GetPurchaseShopItemByExchangeId(exchangeId)
  local currencyClientType = ECurrencyClientType.OnlyUnBind
  if shopItem then
    local buyPrice = shopItem:GetShopPropBuyPrice()
    local currencyClientType = self:GetClientCurrencyTypeById(shopItem.item.id)
    if buyPrice then
      return buyPrice, currencyClientType
    else
      logwarning("ExchangeId为" .. exchangeId .. "的商品尚未上架")
      return 0, currencyClientType
    end
  else
    logwarning("ExchangeId为" .. exchangeId .. "的商品ShopItem不存在")
    return 0, currencyClientType
  end
end

-- Original source @ShopServer.lua, lines 2210-2263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopBuyPriceByItem]
ShopServer.GetShopBuyPriceByItem = function(self, item)
  local buyPrice = 0
  local currencyClientType = ECurrencyClientType.OnlyUnBind
  local currencyId = ECurrencyClientId.Tina
  local data = self:_Data()
  if not self:CheckIfHasPrice(item.id) then
    if not VersionUtil.EnablePerformanceMode() and not data._mapPrintedErrorItems[item.id] then
      data._mapPrintedErrorItems[item.id] = 1
      logwarning("item:", item.name, "仅表现物品，不存在商品购买价格")
    end
    return buyPrice, currencyClientType, currencyId
  end
  local findShopItem = self:TryGetShopItemByItem(item)
  if findShopItem then
    return self:GetShopBuyPriceByExchangeId(findShopItem.exchangeId)
  end
  if self:CheckItemBuyable(item, true) then
    local itemIdPrice, currencyClientType, currencyId = Server.ShopServer:GetShopBuyPriceById(item.id)
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsWeapon() then
      local function GetShopBuyPriceFromPropInfo(propInfo)
        if not propInfo.num then
          loginfo("propInfo num should not be zero, id = ", propInfo.id)
          
          return 0
        end
        local num = math.max(propInfo.num, 1)
        local comTotalBuyPrice = self:GetShopBuyPriceById(propInfo.id)
        for _, component in ipairs(propInfo.components) do
          comTotalBuyPrice = comTotalBuyPrice + GetShopBuyPriceFromPropInfo(component.prop_data)
        end
        return comTotalBuyPrice
      end
      
      if item.rawPropInfo then
        buyPrice = buyPrice + GetShopBuyPriceFromPropInfo(item.rawPropInfo)
      elseif item.RawDescObj then
        for key, part in pairs(item.RawDescObj:GetAllParts()) do
          buyPrice = buyPrice + self:GetShopBuyPriceById(part.ItemId) * part.Num
        end
      end
    else
      buyPrice = self:GetShopBuyPriceById(item.id)
    end
    buyPrice = MathUtil.GetRoundingNum(buyPrice)
    logwarning("item:", item.name, "未找到完全符合当前Item的商品表对应的武器商品，递归得出该武器商人购买价格")
    return buyPrice, currencyClientType, currencyId
  else
    logwarning("item:", item.name, "未找到完全符合当前Item的商品表对应的商品，用id找商品代替")
    local buyPrice, currencyClientType, currencyId = Server.ShopServer:GetShopBuyPriceById(item.id)
    return buyPrice, currencyClientType, currencyId
  end
end

-- Original source @ShopServer.lua, lines 2268-2274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckIfHasPrice]
ShopServer.CheckIfHasPrice = function(self, itemId)
  if ItemConfigTool.GetItemConfigById(itemId) and ItemConfigTool.GetItemConfigById(itemId).IsModelOnly or math.floor(itemId / 1.0E9) == EItemType.Hero or math.floor(itemId / 1.0E9) == EItemType.Fashion then
    return false
  else
    return true
  end
end

-- Original source @ShopServer.lua, lines 2276-2286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckIsCanRecycle]
ShopServer.CheckIsCanRecycle = function(self, itemId)
  local data = self:_Data()
  if data.cannotRecycleList and itemId then
    for _, id in ipairs(data.cannotRecycleList) do
      if id == itemId then
        return false
      end
    end
  end
  return true
end

-- Original source @ShopServer.lua, lines 2291-2309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_CalcDynamicGuidePriceByItemId]
ShopServer.CalcDynamicGuidePriceByItemId = function(self, itemId, zeroRecyclePrice, dynamicGuidePrice, durabilityPer)
  local finalDynamicGuidePrice = 0
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  if itemMainType == EItemType.Equipment and (itemSubType == EEquipmentType.BreastPlate or itemSubType == EEquipmentType.Helmet) then
    finalDynamicGuidePrice = dynamicGuidePrice * durabilityPer
    if not VersionUtil.EnablePerformanceMode() then
      loginfo("[Sell Item Log] [Rule 1:zeroPrice + (dynamicGuidePrice - zeroPrice) * durabilityPer] itemId ", itemId, "表格满耐久回收价格为: ", dynamicGuidePrice, ", 表格0耐久回收价格为: ", zeroRecyclePrice, "当前耐久及当前回收价为: ", durabilityPer, finalDynamicGuidePrice)
    end
  else
    finalDynamicGuidePrice = dynamicGuidePrice * (RECYCLE_PARAM + (1 - RECYCLE_PARAM) * durabilityPer)
    if not VersionUtil.EnablePerformanceMode() then
    end
  end
  return finalDynamicGuidePrice
end

-- Original source @ShopServer.lua, lines 2314-2340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GenSellPropAndMallRecyclePriceForReq]
ShopServer.GenSellPropAndMallRecyclePriceForReq = function(self, items, sellNums)
  local sellProps = {}
  local prices = {}
  for i, item in ipairs(items) do
    if not Server.ShopServer:CheckIsCanRecycle(item.id) then
      logwarning("[Sell Item Log] DoSellItemsReq failed, cant recycle")
      return LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.CannotRecycleItem)
    end
    local propInfo = clone(item.rawPropInfo)
    if sellNums and sellNums[i] then
      propInfo.num = sellNums[i]
    end
    table.insert(sellProps, propInfo)
    local mallRecyclePriceCurNum = item:GetSingleMallSellPrice() * sellNums[i]
    local currencyId = self:GetRecycleCurrencyIdByItem(item)
    table.insert(prices, {money_type = currencyId, price = mallRecyclePriceCurNum})
    loginfo("[Sell Item Log] 名为：", item.name, "的道具出售数目为:", propInfo.num, " Mall最终回收价为：", mallRecyclePriceCurNum, " 回收货币：", currencyId)
  end
  return sellProps, prices
end

-- Original source @ShopServer.lua, lines 2343-2345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoSellItemReq]
ShopServer.DoSellItemReq = function(self, item, sellNum, fSellResultCallback)
  self:DoSellItemsReq({item}, {sellNum}, fSellResultCallback)
end

-- Original source @ShopServer.lua, lines 2348-2404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoSellItemsReq]
ShopServer.DoSellItemsReq = function(self, items, sellNums, fSellResultCallback)
  for _, item in pairs(items) do
    if Server.GuideServer:IsGuideItemDisableOp(item.id) then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.CantSellGuideItem)
      return
    end
  end
  local req = pb.CSMallSellReq:New()
  req.merchant_id = 1
  local sellProps, prices = self:GenSellPropAndMallRecyclePriceForReq(items, sellNums)
  req.sell_props = sellProps
  req.prices = prices

  local function fSellReqCallback(res)
    if res.result == 0 then
      local currencyRtStr = ""
      if res.get_moneys then
        for _, money in ipairs(res.get_moneys) do
          if table.contains(ECurrencyItemId, money.money_type) then
            local currencyClientType = MapCurrencyId2ClientType[money.money_type]
            local iconRtStr = ECurrencyClientType2RichIconTxt[currencyClientType]
            currencyRtStr = string.format("%s %s%s", currencyRtStr, iconRtStr, MathUtil.GetTheThreePositionGradingMethod(money.price))
          end
        end
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILobbyWHSellSuccess)
      if not Server.RecoveryServer:IsInRecoveryState(true) then
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SellSuccess, currencyRtStr))
      end
      if fSellResultCallback then
        fSellResultCallback(true, res)
      end
    else
      if res.result == Err.MallCallDeposit then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellFailMallCallDeposit)
      elseif res.result == Err.DepositCurrencyOverFlow then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellFailMallCallDeposit)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SellFail)
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIWHSellError)
      if fSellResultCallback then
        fSellResultCallback(false)
      end
    end
    self.Events.evtSellRes:Invoke(res)
  end

  req:Request(fSellReqCallback, {bShowErrTip = true, iDefaultSendNum = 0})
end

-- Original source @ShopServer.lua, lines 2416-2472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopDynamicGuidePrice]
ShopServer.GetShopDynamicGuidePrice = function(self, itemId, durabilityPer, bMallRecycle)
  bMallRecycle = setdefault(bMallRecycle, false)
  durabilityPer = setdefault(durabilityPer, 1.0)
  local data = self:_Data()
  local dynamicGuidePrice = 0
  local zeroRecyclePrice = 0
  local currencyClientType = ECurrencyClientType.OnlyUnBind
  if not self:CheckIfHasPrice(itemId) then
    if not VersionUtil.EnablePerformanceMode() and not data._mapPrintedErrorItems[itemId] then
      data._mapPrintedErrorItems[itemId] = 1
      logwarning("[Sell Item Log]itemId:", itemId, "仅表现物品，不存在商品回收价格")
    end
    return dynamicGuidePrice, currencyClientType
  end
  if bMallRecycle then
    declare_if_nil(data._cacheIdDur2MallRecyclePrice, itemId, {})
    local cachePrice = data._cacheIdDur2MallRecyclePrice[itemId][durabilityPer]
    if cachePrice then
      return cachePrice.finalDynamicGuidePrice, cachePrice.currencyClientType
    end
  else
    declare_if_nil(data._cacheIdDur2DynamicGuidePrice, itemId, {})
    local cachePrice = data._cacheIdDur2DynamicGuidePrice[itemId][durabilityPer]
    if cachePrice then
      return cachePrice.finalDynamicGuidePrice, cachePrice.currencyClientType
    end
  end
  dynamicGuidePrice, zeroRecyclePrice, currencyClientType = self:_ReadItemId2RecyclePrice(itemId, bMallRecycle, dynamicGuidePrice, zeroRecyclePrice, currencyClientType)
  local finalDynamicGuidePrice = self:_CalcDynamicGuidePriceByItemId(itemId, zeroRecyclePrice, dynamicGuidePrice, durabilityPer)
  if bResultValid then
    if bMallRecycle then
      data._cacheIdDur2MallRecyclePrice[itemId][durabilityPer] = {currencyClientType = currencyClientType, finalDynamicGuidePrice = finalDynamicGuidePrice}
    else
      data._cacheIdDur2DynamicGuidePrice[itemId][durabilityPer] = {currencyClientType = currencyClientType, finalDynamicGuidePrice = finalDynamicGuidePrice}
    end
  else
  end
  return finalDynamicGuidePrice, currencyClientType
end

-- Original source @ShopServer.lua, lines 2475-2478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetRecycleCurrencyTypeByItem]
ShopServer.GetRecycleCurrencyTypeByItem = function(self, item)
  local currencyClientType = self._shopType == ShopServer.ShopType.Arena and ECurrencyClientType.SOLChallengeCoin or ECurrencyClientType.OnlyUnBind
  return currencyClientType
end

-- Original source @ShopServer.lua, lines 2482-2491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetRecycleCurrencyIdByItem]
ShopServer.GetRecycleCurrencyIdByItem = function(self, item)
  local currencyType = self:GetRecycleCurrencyTypeByItem(item)
  local currencyIds = MapCurrencyClientType2Ids[currencyType]
  if currencyIds and next(currencyIds) then
    return currencyIds[1]
  else
    logerror("[Sell Item Log] 不存在此道具的回收货币类型配置, 使用默认非绑定", item.nam)
    return ECurrencyItemId.UnBindBankNote
  end
end

-- Original source @ShopServer.lua, lines 2495-2504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetClientCurrencyTypeById]
ShopServer.GetClientCurrencyTypeById = function(self, itemId)
  local data = self:_Data()
  local currencyClientType
  if data._mapItemId2BuyPrice and data._mapItemId2BuyPrice[itemId] then
    currencyClientType = data._mapItemId2BuyPrice[itemId].currencyClientType
  else
    currencyClientType = ECurrencyClientType.OnlyUnBind
  end
  return currencyClientType
end

-- Original source @ShopServer.lua, lines 2508-2517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetClientCurrencyIdById]
ShopServer.GetClientCurrencyIdById = function(self, itemId)
  local data = self:_Data()
  local currencyId
  if data._mapItemId2BuyPrice and data._mapItemId2BuyPrice[itemId] then
    currencyId = data._mapItemId2BuyPrice[itemId].currencyId
  else
    currencyId = ECurrencyClientId.Tina
  end
  return currencyId
end

-- Original source @ShopServer.lua, lines 2522-2526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopStackDynamicGuidePriceByItem]
ShopServer.GetShopStackDynamicGuidePriceByItem = function(self, item, durabilityPer, bMallRecycle)
  local singleDynamicGuidePrice = self:GetShopSingleDynamicGuidePriceByItem(item, durabilityPer, bMallRecycle)
  singleDynamicGuidePrice = MathUtil.GetRoundingNum(singleDynamicGuidePrice * item.num)
  return singleDynamicGuidePrice
end

-- Original source @ShopServer.lua, lines 2531-2667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopSingleDynamicGuidePriceByItem]
ShopServer.GetShopSingleDynamicGuidePriceByItem = function(self, item, durabilityPer, bMallRecycle, bCalcBullets)
  local itemFeature = item:GetFeature()
  local isArenna = self._shopType == ShopServer.ShopType.Arena
  if isArenna then
    bMallRecycle = false
  end
  if durabilityPer == nil then
    local curDurability, maxDurability, maxDurabilityOrigin = 0, 0, 0
    if itemFeature.IsHelmet and itemFeature:IsHelmet() or itemFeature.IsBreastPlate and itemFeature:IsBreastPlate() or itemFeature.IsMedicine and itemFeature.IsDurabilityMedicine and itemFeature:IsMedicine() and itemFeature.isDurabilityItem or itemFeature.IsKey and itemFeature:IsKey() then
      if itemFeature.GetDurabilityValue then
        curDurability, maxDurability = itemFeature:GetDurabilityValue()
      end
      if itemFeature.GetDurabilityValueOriginal then
        curDurability, maxDurabilityOrigin = itemFeature:GetDurabilityValueOriginal()
      end
      curDurability = setdefault(curDurability, 0)
      maxDurability = setdefault(maxDurability, 0)
      maxDurabilityOrigin = setdefault(maxDurabilityOrigin, 0)
      local durability = 1
      if curDurability == 0 and maxDurability == 0 then
        loginfo("ShopServer:GetShopSingleDynamicGuidePriceByItem(item, durabilityPer, bMallRecycle, bCalcBullets)  name =", item.name, " 异常耐久度 maxDurability = 0，curDurability = 0", "price = ", 1)
        return 1
      else
        maxDurabilityOrigin = maxDurabilityOrigin == 0 and (maxDurability == 0 and 1 or maxDurability) or maxDurabilityOrigin
        local priceConfig = self:GetDefaultPriceConfig(item.id)
        if itemFeature:GetFeatureType() == EFeatureType.Equipment and (itemFeature:IsHelmet() or itemFeature:IsBreastPlate()) and priceConfig then
          local recyclePricePercent = priceConfig[EItemId2RecyclePriceID.recyclePricePercent] or 0
          if bMallRecycle then
            if recyclePricePercent then
              durabilityPer = (recyclePricePercent * maxDurability + (1 - recyclePricePercent) * curDurability) / maxDurabilityOrigin
            else
              logerror("ShopServer:GetShopSingleDynamicGuidePriceByItem ", item.id, "没配recyclePricePercent")
            end
            loginfo("ShopServer:GetShopSingleDynamicGuidePriceByItem(item, durabilityPer, bMallRecycle, bCalcBullets) name =", item.name, "有耐久度且是头盔护甲 recyclePricePercent= ", recyclePricePercent, "maxDurability = ", maxDurability, "curDurability = ", curDurability, "maxDurabilityOrigin = ", maxDurabilityOrigin, "durabilityPer = ", durabilityPer)
          else
            local modifyParam = isArenna and (item.modifyParamArena or 0) or item.modifyParam or 0
            local modifyParam2 = isArenna and (item.modifyParam2Arena or 0) or item.modifyParam2 or 0
            if recyclePricePercent then
              local n = MathUtil.GetNumPrecision((maxDurability / maxDurabilityOrigin - 1) * modifyParam, 3)
              local factor = MathUtil.GetNumPrecision(math.exp(n), 3)
              local n2 = MathUtil.GetNumPrecision((curDurability / maxDurabilityOrigin - 1) * modifyParam2, 3)
              local factor2 = MathUtil.GetNumPrecision(math.exp(n2), 3)
              durabilityPer = curDurability * (1 - recyclePricePercent) / maxDurabilityOrigin * factor2 + maxDurability * recyclePricePercent / maxDurabilityOrigin * factor
            else
              logerror("ShopServer:GetShopSingleDynamicGuidePriceByItem ", item.id, "没配recyclePricePercent")
            end
            loginfo("ShopServer:GetShopSingleDynamicGuidePriceByItem(item, durabilityPer, bMallRecycle, bCalcBullets) name =", item.name, "有耐久度且是头盔护甲 recyclePricePercent= ", recyclePricePercent, "maxDurability = ", maxDurability, "curDurability = ", curDurability, "maxDurabilityOrigin = ", maxDurabilityOrigin, "durabilityPer = ", durabilityPer, "ModifyParam = ", modifyParam)
          end
        else
          durabilityPer = curDurability / maxDurabilityOrigin
          loginfo("ShopServer:GetShopSingleDynamicGuidePriceByItem(item, durabilityPer, bMallRecycle, bCalcBullets)  name =", item.name, "有耐久但不是头盔护甲 curDurability= ", curDurability, "maxDurabilityOrigin = ", maxDurabilityOrigin, "durabilityPer = ", durabilityPer)
        end
      end
    else
      durabilityPer = 1
    end
  end
  local totalDynamicGuidePrice = 0
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    if weaponFeature:IsShowPoorWeapon() then
      totalDynamicGuidePrice = self:GetShopDynamicGuidePrice(weaponFeature:GetPoorWeaponId(), durabilityPer, bMallRecycle)
    else
      local function GetSellPriceFromPropInfo(propInfo)
        if not propInfo.num then
          loginfo("[Sell Item Log] propInfo num should not be zero, id = ", propInfo.id)
          
          return 0
        end
        local num = math.max(propInfo.num, 1)
        local comTotalDynamicGuidePrice = self:GetShopDynamicGuidePrice(propInfo.id, durabilityPer, bMallRecycle) * num
        if propInfo.components then
          for _, component in ipairs(propInfo.components) do
            comTotalDynamicGuidePrice = comTotalDynamicGuidePrice + GetSellPriceFromPropInfo(component.prop_data)
          end
        end
        bCalcBullets = setdefault(bCalcBullets, true)
        if propInfo.weapon and propInfo.weapon.load_bullets and bCalcBullets then
          for _, bullet in ipairs(propInfo.weapon.load_bullets) do
            comTotalDynamicGuidePrice = comTotalDynamicGuidePrice + GetSellPriceFromPropInfo(bullet)
          end
        end
        return comTotalDynamicGuidePrice
      end
      
      if item.rawPropInfo then
        totalDynamicGuidePrice = totalDynamicGuidePrice + GetSellPriceFromPropInfo(item.rawPropInfo)
      elseif item.RawDescObj then
        totalDynamicGuidePrice = 0
        for key, part in pairs(item.RawDescObj:GetAllParts()) do
          totalDynamicGuidePrice = totalDynamicGuidePrice + self:GetShopDynamicGuidePrice(part.ItemId, durabilityPer, bMallRecycle) * part.Num
        end
      end
    end
  else
    totalDynamicGuidePrice = self:GetShopDynamicGuidePrice(item.id, durabilityPer, bMallRecycle)
    if item.IsPokerBox and item:IsPokerBox() then
      if ItemOperaTool.CheckRunWarehouseLogic() then
        if item.rawPropInfo and item.rawPropInfo.poker_list then
          for _, pokerProp in ipairs(item.rawPropInfo.poker_list) do
            if pokerProp and pokerProp.id then
              local pokerNum = math.max(pokerProp.num or 1, 1)
              totalDynamicGuidePrice = totalDynamicGuidePrice + self:GetShopDynamicGuidePrice(pokerProp.id, durabilityPer, bMallRecycle) * pokerNum
            end
          end
        end
      else
        totalDynamicGuidePrice = totalDynamicGuidePrice + (item._rawCppInfo and item._rawCppInfo.PokerTotalPrice or 0)
      end
    end
  end
  if bMallRecycle then
    totalDynamicGuidePrice = MathUtil.GetRoundingNum(totalDynamicGuidePrice)
  else
    totalDynamicGuidePrice = math.floor(totalDynamicGuidePrice)
  end
  return totalDynamicGuidePrice
end

-- Original source @ShopServer.lua, lines 2678-2731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoDesignatedSinglePropReq]
ShopServer.DoDesignatedSinglePropReq = function(self, shopItem, curBuyNum, finalPriceList, targetSlotType, entranceType)
  if self.lastBuyTimeStamp and TimeUtil.GetCurrentTimeMillis() - self.lastBuyTimeStamp < 0.5 then
    logerror("ShopServer:DoBuySinglePropReq 0.5s高频发送拦截")
    return
  end
  self.lastBuyTimeStamp = TimeUtil.GetCurrentTimeMillis()
  entranceType = setdefault(entranceType, LogAnalysisTool.EMallExtranceType.ShopMain)
  if not shopItem then
    logwarning("shopitem is nil")
    return false
  end
  local bEnoughBuy = shopItem:GetIsCostEnough(curBuyNum)
  if not bEnoughBuy then
    logwarning("cant enough buy")
    return false
  end
  local req = pb.CSMallBuyReq:New()
  req.mall_prop = clone(shopItem:GetRawProp())
  req.mall_prop.prop_info.num = curBuyNum
  req.exchange_type = shopItem:GetExchangeType()
  req.entrance_type = entranceType
  if ItemHelperTool.IsBuyToSlotType(targetSlotType) then
    req.mall_prop.prop_info.position = targetSlotType
    req.mall_prop.prop_info.loc.pos = targetSlotType
    req.mall_prop.prop_info.loc.space_id = 0
  end
  req.prices = finalPriceList

  local function fOnDesignatedSinglePropRes(res)
    local singlePropMsg = {
      bSuccess = true,
      shopItemBuyInfo = {
        shopItem = shopItem,
        curBuyNum = curBuyNum,
        targetSlotType = targetSlotType
      },
      result = res.result,
      prop_changes = res.prop_changes
    }
    if res.result == 0 then
      if res.prop_changes and res.prop_changes.prop_changes and #res.prop_changes.prop_changes > 0 then
        singlePropMsg.bSuccess = true
      else
        singlePropMsg.bSuccess = false
      end
    else
      singlePropMsg.bSuccess = false
    end
    self:HandleSinglePropFinished(singlePropMsg)
  end

  req:Request(fOnDesignatedSinglePropRes, {bEnableHighFrequency = false})
  return true
end

-- Original source @ShopServer.lua, lines 2737-2743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:ShopReqPriceHandler][number:0]
ShopServer.ShopReqPriceHandler = function(self, req, shopItem, curBuyNum)
  local totalBuyPrice = shopItem:GetShopPropBuyPrice() * curBuyNum
  local currencyType = self:GetClientCurrencyTypeById(shopItem.item.id)
  req.prices = self:GenTotalPricesForReq(totalBuyPrice, currencyType)
  logwarning("[ ArmedForce ]-------------------buy--------------", shopItem.item.name)
  return req
end

-- Original source @ShopServer.lua, lines 2744-2747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:ShopReqPriceHandler][number:1]
ShopServer.ShopReqPriceHandler__L2744_2747 = function(self, req, shopItem, curBuyNum)
  return req
end

-- Original source @ShopServer.lua, lines 2748-2780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:ShopReqPriceHandler][number:2]
ShopServer.ShopReqPriceHandler__L2748_2780 = function(self, req, shopItem, curBuyNum)
  local costItemIdNums = shopItem:GetCostList()
  for _, costItemIdNumInfo in pairs(costItemIdNums) do
    if table.contains(ECurrencyItemId, costItemIdNumInfo.itemId) then
      local prices = self:GenTotalPricesForReq(costItemIdNumInfo.num * curBuyNum)
      for _, price in pairs(prices) do
        table.insert(req.prices, price)
      end
    else
      local needNum = costItemIdNumInfo.num * curBuyNum
      local ownItemList = Server.InventoryServer:GetItemsById(costItemIdNumInfo.itemId)
      table.sort(ownItemList, ItemSortTool.SortShopCostItems)
      local findNum = 0
      local findGid = 0
      for _, item in pairs(ownItemList) do
        findGid = item.gid
        if 0 < needNum then
          findNum = item.num
          if needNum > findNum then
            table.insert(req.prices, {
              money_type = costItemIdNumInfo.itemId,
              price = findNum,
              gid = findGid
            })
          else
            findNum = needNum
            table.insert(req.prices, {
              money_type = costItemIdNumInfo.itemId,
              price = needNum,
              gid = findGid
            })
          end
          needNum = needNum - findNum
        else
          break
        end
      end
    end
  end
  return req
end

-- Original source @ShopServer.lua, lines 2785-2823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:ShopReqTotalPriceHandler][number:2]
ShopServer.ShopReqTotalPriceHandler = function(self, req, shopItemExchangeInfoList)
  local costItemId2Num = {}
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
      end
    end
  end
  for itemId, needNum in pairs(costItemId2Num) do
    local ownItemList = Server.InventoryServer:GetItemsById(itemId)
    table.sort(ownItemList, ItemSortTool.SortShopCostItems)
    local findNum = 0
    local findGid = 0
    for _, item in pairs(ownItemList) do
      findGid = item.gid
      if 0 < needNum then
        findNum = item.num
        if needNum > findNum then
          table.insert(req.total_prices, {
            money_type = itemId,
            price = findNum,
            gid = findGid
          })
        else
          findNum = needNum
          table.insert(req.total_prices, {
            money_type = itemId,
            price = needNum,
            gid = findGid
          })
        end
        needNum = needNum - findNum
      else
        break
      end
    end
  end
end

-- Original source @ShopServer.lua, lines 2826-2836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GenTotalPricesForReq]
ShopServer.GenTotalPricesForReq = function(self, totalPrice, currencyClientType, optPrices)
  currencyClientType = setdefault(currencyClientType, ECurrencyClientType.OnlyUnBind)
  local prices = setdefault(optPrices, {})
  if 0 <= totalPrice then
    local currencyIds = MapCurrencyClientType2Ids[currencyClientType]
    if currencyIds and next(currencyIds) then
      table.insert(prices, {
        money_type = currencyIds[1],
        price = totalPrice
      })
    end
  end
  return prices
end

-- Original source @ShopServer.lua, lines 2843-2912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoBuySinglePropReq]
ShopServer.DoBuySinglePropReq = function(self, shopItem, curBuyNum, targetSlotType, entranceType, bShowSuccessTip)
  if self.lastBuyTimeStamp and TimeUtil.GetCurrentTimeMillis() - self.lastBuyTimeStamp < 0.5 then
    logerror("ShopServer:DoBuySinglePropReq 0.5s高频发送拦截", TimeUtil.GetCurrentTimeMillis(), "self=", self.lastBuyTimeStamp)
    return
  end
  self.lastBuyTimeStamp = TimeUtil.GetCurrentTimeMillis()
  bShowSuccessTip = setdefault(bShowSuccessTip, true)
  entranceType = setdefault(entranceType, LogAnalysisTool.EMallExtranceType.ShopMain)
  if not shopItem then
    logwarning("shopitem is nil")
    return
  end
  if shopItem:GetIsPanicSItem() then
    if not self:IsAnyPanicSItemBuying() then
      self.lastBuyPanicSItem = shopItem
      self.lastBuyPanicNum = curBuyNum
      self.lastBuyPanicSItem:SetIsInPanicing(true)
      self.Events.evtSItemFreshIsInPansicing:Invoke(self.lastBuyPanicSItem)
    else
      logwarning("cant pansic buy two shopitems")
      return
    end
  end
  local bEnoughBuy = shopItem:GetIsCostEnough(curBuyNum)
  if not bEnoughBuy then
    logwarning("cant enough buy")
    return
  end
  local req = pb.CSMallBuyReq:New()
  req.mall_prop = clone(shopItem:GetRawProp())
  req.mall_prop.prop_info.num = curBuyNum
  req.exchange_type = shopItem:GetExchangeType()
  req.entrance_type = entranceType
  if ItemHelperTool.IsBuyToSlotType(targetSlotType) then
    req.mall_prop.prop_info.position = targetSlotType
    req.mall_prop.prop_info.loc.pos = targetSlotType
    req.mall_prop.prop_info.loc.space_id = 0
  end
  local optType = shopItem:GetExchangeType()
  req.prices = {}
  req = ShopServer.ShopReqPriceHandler[optType](self, req, shopItem, curBuyNum)

  local function fOnSinglePropRes(res)
    local singlePropMsg = {
      bSuccess = true,
      shopItemBuyInfo = {
        shopItem = shopItem,
        curBuyNum = curBuyNum,
        targetSlotType = targetSlotType
      },
      result = res.result,
      prop_changes = res.prop_changes,
      bShowSuccessTip = bShowSuccessTip
    }
    if res.result == 0 then
      if res.prop_changes and res.prop_changes.prop_changes and #res.prop_changes.prop_changes > 0 then
        singlePropMsg.bSuccess = true
        self:HandleSinglePropFinished(singlePropMsg)
      else
        logwarning("抢购中！！！！")
      end
    else
      singlePropMsg.bSuccess = false
      self:HandleSinglePropFinished(singlePropMsg)
    end
  end

  req:Request(fOnSinglePropRes, {bEnableHighFrequency = true})
end

-- Original source @ShopServer.lua, lines 2915-2982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:HandleSinglePropFinished]
ShopServer.HandleSinglePropFinished = function(self, singlePropMsg)
  local shopItemBuyInfo = singlePropMsg.shopItemBuyInfo
  local shopItem = shopItemBuyInfo.shopItem
  local targetSlotType = shopItemBuyInfo.targetSlotType
  local bBuyAndEquip = ItemHelperTool.IsBuyToSlotType(targetSlotType)
  local bShowSuccessTip = singlePropMsg.bShowSuccessTip
  local shopPropName = shopItem.item.name
  local needShowNum = shopItem.tradeContentCount > 1
  if needShowNum then
    shopPropName = shopPropName .. string.format("x%s", shopItem.tradeContentCount)
  end
  if singlePropMsg.bSuccess then
    if bShowSuccessTip then
      if shopItem then
        if shopItem:GetIsPanicSItem() then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.PanicSuccess)
        else
          local optType = shopItem:GetExchangeType()
          local isCollectionItem = false
          if shopItem.item and (shopItem.item.itemMainType == EItemType.WeaponSkin or shopItem.item.itemMainType == EItemType.CollectionProp) then
            isCollectionItem = true
          end
          if optType == EShopOptType.Exchange then
            if bBuyAndEquip then
              LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.ExchangeAndEquipSuccess, shopPropName))
            elseif isCollectionItem then
              LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.ExchangeCollectionSuccess, shopPropName))
            else
              LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.ExchangeSuccess, shopPropName))
            end
          elseif bBuyAndEquip then
            LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.BuyAndEquipSuccess, shopPropName))
          elseif isCollectionItem then
            LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.BuyCollectionSuccess, shopPropName))
          else
            LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.BuySuccess, shopPropName))
          end
        end
      else
        logwarning(" shop item is nil, but buy success")
      end
    else
      loginfo("ShopServer:HandleSinglePropFinished(singlePropMsg) dont show successTip")
    end
  else
    if shopItem then
      if singlePropMsg.result ~= Err.DepositSpaceNotEnough then
        if shopItem:GetIsPanicSItem() then
          LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.PanicFail, shopPropName))
        else
          LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.BuyFail, shopPropName))
        end
      end
    else
      logwarning(" shop item is nil, buy failed")
    end
    self:TryCompareShopCdnVer()
  end
  self.Events.evtShopFinished:Invoke(singlePropMsg)
  self:_ResetPanicSItem(shopItem)
  if shopItem:GetRawItemNum() ~= -1 then
    self:_FetchGoodsLimit()
  end
end

-- Original source @ShopServer.lua, lines 2984-2990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_CheckIsBuyToEquipPos]
ShopServer.CheckIsBuyToEquipPos = function(self, targetSlotType)
  if targetSlotType and (targetSlotType < ESlotType.DepositoryStart or targetSlotType > ESlotType.DepositoryEnd) then
    return true
  end
  return false
end

-- Original source @ShopServer.lua, lines 2992-3005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_CheckIsAutoUseGift]
ShopServer.CheckIsAutoUseGift = function(self, shopItem, curBuyNum, prop_changes)
  if Server.RewardServer:GetIsGiftAutoUse(shopItem.item.id) and prop_changes.prop_changes then
    for idx, propInfoArray in ipairs(prop_changes.prop_changes) do
      local propInfo = propInfoArray.prop
      local newAddItem = Server.InventoryServer:GetItemByGid(propInfo.gid)
      local rewardFeature = newAddItem:GetFeature(EFeatureType.Reward)
      if rewardFeature and rewardFeature:IsRandomGift() then
        Server.RewardServer:UseGift(newAddItem)
      end
    end
  end
end

-- Original source @ShopServer.lua, lines 3007-3013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:IsAnyPanicSItemBuying]
ShopServer.IsAnyPanicSItemBuying = function(self)
  if self.lastBuyPanicSItem then
    return true
  else
    return false
  end
end

-- Original source @ShopServer.lua, lines 3016-3023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_ResetPanicSItem]
ShopServer.ResetPanicSItem = function(self, shopItem)
  if shopItem == self.lastBuyPanicSItem then
    self.lastBuyPanicSItem:SetIsInPanicing(false)
    self.Events.evtSItemFreshIsInPansicing:Invoke(self.lastBuyPanicSItem)
    self.lastBuyPanicSItem = nil
    self.lastBuyPanicNum = nil
  end
end

-- Original source @ShopServer.lua, lines 3026-3041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_DoFreshPansicShopItem]
ShopServer.DoFreshPansicShopItem = function(self, exchangeId)
  local req = pb.CSMallGetPanicBuyStateReq:New()
  req.exchange_id = exchangeId

  local function OnGetPanicBuyStateRes(res)
    if res.result == 0 then
      local data = self:_Data()
      data._mapExchangeID2SItem[exchangeId]:SetPanicWaitingNum(res.waiting_num)
      local pansicDataMsg = {
        shopItem = data._mapExchangeID2SItem[exchangeId],
        WaitingNum = res.waiting_num
      }
      self.Events.evtPanicSItemTickFresh:Invoke(pansicDataMsg)
    end
  end

  req:Request(OnGetPanicBuyStateRes, {bShowLoading = false})
end

-- Original source @ShopServer.lua, lines 3063-3151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoBuySinglePropReqWithCallback]
ShopServer.DoBuySinglePropReqWithCallback = function(self, shopItem, curBuyNum, targetSlotType, fCallbackIns, entranceType)
  if self.lastBuyTimeStamp and TimeUtil.GetCurrentTimeMillis() - self.lastBuyTimeStamp < 0.5 then
    logerror("ShopServer:DoBuySinglePropReq 0.5s高频发送拦截")
    return
  end
  self.lastBuyTimeStamp = TimeUtil.GetCurrentTimeMillis()
  entranceType = setdefault(entranceType, LogAnalysisTool.EMallExtranceType.ShopMain)
  local singlePropMsg = {}
  if not shopItem then
    logwarning("shopitem is nil")
    if fCallbackIns then
      singlePropMsg.bSuccess = false
      fCallbackIns(singlePropMsg)
      fCallbackIns = nil
    end
    return
  end
  if shopItem:GetIsPanicSItem() then
    if not self:IsAnyPanicSItemBuying() then
      self.lastBuyPanicSItem = shopItem
      self.lastBuyPanicNum = curBuyNum
      self.lastBuyPanicSItem:SetIsInPanicing(true)
      self.Events.evtSItemFreshIsInPansicing:Invoke(self.lastBuyPanicSItem)
    else
      logwarning("cant pansic buy two shopitems")
      if fCallbackIns then
        singlePropMsg.bSuccess = false
        fCallbackIns(singlePropMsg)
        fCallbackIns = nil
      end
      return
    end
  end
  local bEnoughBuy = shopItem:GetIsCostEnough(curBuyNum)
  if not bEnoughBuy then
    logwarning("cant enough buy")
    if fCallbackIns then
      singlePropMsg.bSuccess = false
      fCallbackIns(singlePropMsg)
      fCallbackIns = nil
    end
    return
  end
  local req = pb.CSMallBuyReq:New()
  req.mall_prop = clone(shopItem:GetRawProp())
  req.mall_prop.prop_info.num = curBuyNum
  req.exchange_type = shopItem:GetExchangeType()
  req.entrance_type = entranceType
  if ItemHelperTool.IsBuyToSlotType(targetSlotType) then
    req.mall_prop.prop_info.position = targetSlotType
    req.mall_prop.prop_info.loc.pos = targetSlotType
    req.mall_prop.prop_info.loc.space_id = 0
  end
  req.prices = {}
  local optType = shopItem:GetExchangeType()
  req = ShopServer.ShopReqPriceHandler[optType](self, req, shopItem, curBuyNum)

  local function OnMallBuyRes(res)
    singlePropMsg = {
      bSuccess = true,
      shopItemBuyInfo = {
        shopItem = shopItem,
        curBuyNum = curBuyNum,
        targetSlotType = targetSlotType
      },
      result = res.result,
      prop_changes = res.prop_changes
    }
    if res.result == 0 then
      if res.prop_changes and res.prop_changes.prop_changes and #res.prop_changes.prop_changes > 0 then
        singlePropMsg.bSuccess = true
        if fCallbackIns then
          fCallbackIns(singlePropMsg)
          fCallbackIns = nil
        end
      end
    else
      singlePropMsg.bSuccess = false
      self:TryCompareShopCdnVer()
      if fCallbackIns then
        fCallbackIns(singlePropMsg)
        fCallbackIns = nil
      end
    end
  end

  req:Request(OnMallBuyRes, {bEnableHighFrequency = true})
end

-- Original source @ShopServer.lua, lines 3170-3252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoBuyMultiPropReq]
ShopServer.DoBuyMultiPropReq = function(self, shopItemBuyInfoList, fCallbackIns, bEnoughBuy, needCurrencyIds, currencyId2CostNum, entranceType, bShowErrTip)
  entranceType = setdefault(entranceType, LogAnalysisTool.EMallExtranceType.Equipment)
  bShowErrTip = setdefault(bShowErrTip, true)
  local multiPropMsg = {}
  if not bEnoughBuy then
    logwarning("cant enough batch buy")
    multiPropMsg.bSuccess = false
    self:HandleMultiPropFinished(multiPropMsg, fCallbackIns)
    return
  end
  if not VersionUtil.EnablePerformanceMode() then
    for k, v in ipairs(shopItemBuyInfoList) do
      if v.shopItem:GetExchangeType() ~= EShopOptType.Purchase then
        logwarning("cant batch exchange Items , please check shop opt type")
        multiPropMsg.bSuccess = false
        self:HandleMultiPropFinished(multiPropMsg, fCallbackIns)
        return
      end
    end
  end
  local buyReq = pb.CSMallBatchBuyReq:New()
  buyReq.props = {}
  buyReq.total_prices = {}
  buyReq.send_drug_to_chesthang = false
  buyReq.exchange_type = DEFALUT_SHOP_OPT_TYPE
  buyReq.entrance_type = entranceType
  if shopItemBuyInfoList and next(shopItemBuyInfoList) then
    for _, shopItemInfo in ipairs(shopItemBuyInfoList) do
      local shopItem = shopItemInfo.shopItem
      local buyNum = shopItemInfo.curBuyNum
      local purchaseLimit = shopItem:GetItemPurchaseLimit()
      local targetSlotType = shopItemInfo.targetSlotType
      local bSendDrugToChesthang = shopItemInfo.bSendDrugToChesthang
      if buyNum > purchaseLimit and 0 < purchaseLimit then
        while 0 < buyNum do
          local num = math.min(purchaseLimit, buyNum)
          local mallPropInfo = self:_GenMultiPropInfoForReq(shopItem, targetSlotType, bSendDrugToChesthang, buyReq)
          mallPropInfo.prop_info.num = num
          table.insert(buyReq.props, mallPropInfo)
          buyNum = buyNum - num
        end
      else
        local mallPropInfo = self:_GenMultiPropInfoForReq(shopItem, targetSlotType, bSendDrugToChesthang, buyReq)
        mallPropInfo.prop_info.num = buyNum
        table.insert(buyReq.props, mallPropInfo)
      end
    end
    local prices = {}
    for currencyId, totalBuyPrice in pairs(currencyId2CostNum) do
      prices = self:GenTotalPricesForReq(totalBuyPrice, currencyId, prices)
    end
    buyReq.total_prices = prices
    
    local function fOnMultiBuyCallback(res)
      loginfo("ShopServer:OnBuyMultiPropRes", shopItemBuyInfoList, fCallbackIns, res)
      local multiPropMsg = {}
      if res.result == 0 then
        multiPropMsg = {
          bSuccess = true,
          result = res.result,
          shopItemBuyInfoList = shopItemBuyInfoList,
          prop_changes = res.prop_changes
        }
      else
        multiPropMsg.bSuccess = false
      end
      self:HandleMultiPropFinished(multiPropMsg, fCallbackIns)
    end
    
    buyReq:Request(fOnMultiBuyCallback, {bShowErrTip = bShowErrTip})
  else
    multiPropMsg.bSuccess = false
    self:HandleMultiPropFinished(multiPropMsg, fCallbackIns)
  end
end

-- Original source @ShopServer.lua, lines 3254-3269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_GenMultiPropInfoForReq]
ShopServer.GenMultiPropInfoForReq = function(self, shopItem, targetSlotType, bSendDrugToChesthang, buyReq)
  local mallPropInfo = clone(shopItem:GetRawProp())
  if ItemHelperTool.IsBuyToSlotType(targetSlotType) then
    mallPropInfo.prop_info.position = targetSlotType
    mallPropInfo.prop_info.loc.pos = targetSlotType
    mallPropInfo.prop_info.loc.space_id = 0
  end
  if bSendDrugToChesthang then
    mallPropInfo.prop_info.position = targetSlotType
    if not buyReq.send_drug_to_chesthang then
      buyReq.send_drug_to_chesthang = true
    end
  end
  return mallPropInfo
end

-- Original source @ShopServer.lua, lines 3271-3348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoExchangeMutiPropReq]
ShopServer.DoExchangeMutiPropReq = function(self, shopItemExchangeInfoList, fCallbackIns, bEnoughExchange, entranceType, bShowErrTip, bAlwaysShowFullTip)
  entranceType = setdefault(entranceType, LogAnalysisTool.EMallExtranceType.Equipment)
  bShowErrTip = setdefault(bShowErrTip, true)
  local multiPropMsg = {}
  if not bEnoughExchange then
    logwarning("ShopServer:DoExchangeMutiPropReq cant enough batch exchange")
    multiPropMsg.bSuccess = false
    self:HandleMultiPropFinished(multiPropMsg, fCallbackIns)
    return
  end
  if not VersionUtil.EnablePerformanceMode() then
    for k, v in ipairs(shopItemExchangeInfoList) do
      if v.shopItem:GetExchangeType() ~= EShopOptType.Exchange then
        logwarning("cant batch purchase Items , please check shop opt type")
        multiPropMsg.bSuccess = false
        self:HandleMultiPropFinished(multiPropMsg, fCallbackIns)
        return
      end
    end
  end
  local buyReq = pb.CSMallBatchBuyReq:New()
  buyReq.props = {}
  buyReq.total_prices = {}
  buyReq.send_drug_to_chesthang = false
  buyReq.exchange_type = EShopOptType.Exchange
  buyReq.entrance_type = entranceType
  if shopItemExchangeInfoList and next(shopItemExchangeInfoList) then
    for _, shopItemInfo in ipairs(shopItemExchangeInfoList) do
      local shopItem = shopItemInfo.shopItem
      local buyNum = shopItemInfo.curBuyNum
      local purchaseLimit = shopItem:GetItemPurchaseLimit()
      local targetSlotType = shopItemInfo.targetSlotType
      local bSendDrugToChesthang = shopItemInfo.bSendDrugToChesthang
      if buyNum > purchaseLimit and 0 < purchaseLimit then
        while 0 < buyNum do
          local num = math.min(purchaseLimit, buyNum)
          local mallPropInfo = self:_GenMultiPropInfoForReq(shopItem, targetSlotType, bSendDrugToChesthang, buyReq)
          mallPropInfo.prop_info.num = num
          table.insert(buyReq.props, mallPropInfo)
          buyNum = buyNum - num
        end
      else
        local mallPropInfo = self:_GenMultiPropInfoForReq(shopItem, targetSlotType, bSendDrugToChesthang, buyReq)
        mallPropInfo.prop_info.num = buyNum
        table.insert(buyReq.props, mallPropInfo)
      end
    end
    ShopServer.ShopReqTotalPriceHandler[EShopOptType.Exchange](self, buyReq, shopItemExchangeInfoList)
    
    local function fOnMutiExchangeCallback(res)
      loginfo("ShopServer:DoExchangeMutiPropReq", shopItemExchangeInfoList, fCallbackIns)
      local multiPropMsg = {}
      if res.result == 0 then
        multiPropMsg = {
          bSuccess = true,
          result = res.result,
          shopItemBuyInfoList = shopItemExchangeInfoList,
          prop_changes = res.prop_changes
        }
      else
        multiPropMsg.bSuccess = false
        multiPropMsg.result = res.result
      end
      self:HandleMultiPropFinished(multiPropMsg, fCallbackIns, bAlwaysShowFullTip, true)
    end
    
    buyReq:Request(fOnMutiExchangeCallback, {bShowErrTip = bShowErrTip})
  else
    multiPropMsg.bSuccess = false
    self:HandleMultiPropFinished(multiPropMsg, fCallbackIns, bAlwaysShowFullTip, true)
  end
end

-- Original source @ShopServer.lua, lines 3351-3396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:HandleMultiPropFinished]
ShopServer.HandleMultiPropFinished = function(self, multiPropMsg, fCallbackIns, bAlwaysShowFullTip, bExchange)
  if multiPropMsg.bSuccess then
    local shopItemBuyInfoList = multiPropMsg.shopItemBuyInfoList
    local nameStr = ""
    local nameStrTable = {}
    local bHasAutoEquiped = false
    if shopItemBuyInfoList and next(shopItemBuyInfoList) then
      for _, shopItemInfo in ipairs(shopItemBuyInfoList) do
        local shopItem = shopItemInfo.shopItem
        local buyNum = shopItemInfo.curBuyNum
        local targetSlotType = shopItemInfo.targetSlotType
        local bBuyAndEquip = ItemHelperTool.IsBuyToSlotType(shopItemInfo.targetSlotType)
        if bBuyAndEquip or bAlwaysShowFullTip then
          table.insert(nameStrTable, tostring(shopItem.item.name))
        end
      end
      nameStrTable = table.unique(nameStrTable, true)
      nameStr = table.concat(nameStrTable, "、")
      if #shopItemBuyInfoList == 1 then
        local serverTip = bExchange and ServerTipCode.MultiExchangeSingleSuccess or ServerTipCode.MultiBuySingleSuccess
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(serverTip, nameStr))
      else
        nameStr = ""
        local serverTip = bExchange and ServerTipCode.MultiExchangeSuccess or ServerTipCode.MultiBuySuccess
        LuaGlobalEvents.evtServerShowTip:Invoke(string.format(serverTip, nameStr))
      end
      if bExchange then
        self:_FetchGoodsLimit()
      end
    end
  else
    if multiPropMsg.result == Err.DepositSpaceNotEnough then
      if bExchange then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MultiExchangeNoSpaceFail)
      end
    else
      local serverTip = bExchange and ServerTipCode.MultiExchangeFail or ServerTipCode.MultiBuyFail
      LuaGlobalEvents.evtServerShowTip:Invoke(serverTip)
    end
    self:TryCompareShopCdnVer()
  end
  if fCallbackIns then
    fCallbackIns(multiPropMsg)
    fCallbackIns = nil
  end
end

-- Original source @ShopServer.lua, lines 3398-3427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckEnoughBuyMultiProp]
ShopServer.CheckEnoughBuyMultiProp = function(self, shopItemBuyInfoList)
  local currencyType2CostNum = {}
  local bEnoughBuy = true
  local needCurrencyTypes = {}
  for _, shopItemInfo in ipairs(shopItemBuyInfoList) do
    local shopItem = shopItemInfo.shopItem
    local buyNum = shopItemInfo.curBuyNum
    local currencyClientType = self:GetClientCurrencyTypeById(shopItem.item.id)
    declare_if_nil(currencyType2CostNum, currencyClientType, 0)
    currencyType2CostNum[currencyClientType] = currencyType2CostNum[currencyClientType] + shopItem:GetShopPropBuyPrice() * buyNum
  end
  if next(currencyType2CostNum) then
    for currencyClientType, totalBuyPrice in pairs(currencyType2CostNum) do
      if totalBuyPrice > Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType) then
        table.insert(needCurrencyTypes, currencyClientType)
      end
    end
  else
    for _, currencyClientType in pairs(ECurrencyClientType) do
      currencyType2CostNum[currencyClientType] = 0
    end
  end
  if 0 < #needCurrencyTypes then
    bEnoughBuy = false
  end
  return bEnoughBuy, needCurrencyTypes, currencyType2CostNum
end

-- Original source @ShopServer.lua, lines 3442-3470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:DoBuyAssemblyWeaponReq]
ShopServer.DoBuyAssemblyWeaponReq = function(self, assemblyItem, targetSlotType, fCallbackIns)
  local weaponFeature = assemblyItem:GetFeature(EFeatureType.Weapon)
  assertlog(weaponFeature, "DoBuyAssemblyWeaponReq only can be used for weapon")
  local req = pb.CSMallBuyPlayerDesignWeaponReq:New()
  req.gun_prop = assemblyItem:GetRawPropInfo()
  local buyPrice, currencyClientType = self:GetShopBuyPriceByItem(assemblyItem)
  local prices = self:GenTotalPricesForReq(buyPrice)
  req.total_prices = prices
  req.posID = targetSlotType

  local function fOnBuyDesignWeaponCallback(res)
    local assemblyPropMsg = {
      assemblyItem = assemblyItem,
      targetSlotType = targetSlotType,
      result = res.result
    }
    if res.result == 0 then
      logwarning("[ ArmedForce ]-------------DoBuyAssemblyWeaponReq Success")
      assemblyPropMsg.bSuccess = true
      assemblyPropMsg.prop_changes = res.change.prop_changes
    else
      assemblyPropMsg.bSuccess = false
    end
    self:HandleAssemblyPropFinished(assemblyPropMsg, fCallbackIns)
  end

  req:Request(fOnBuyDesignWeaponCallback)
end

-- Original source @ShopServer.lua, lines 3473-3485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:HandleAssemblyPropFinished]
ShopServer.HandleAssemblyPropFinished = function(self, assemblyPropMsg, fCallbackIns)
  local nameStr = assemblyPropMsg.assemblyItem.name
  if assemblyPropMsg.bSuccess then
    LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.AssemblyBuySuccess, nameStr))
  else
    LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.AssemblyBuyFail, nameStr))
    self:TryCompareShopCdnVer()
  end
  if fCallbackIns then
    fCallbackIns(assemblyPropMsg)
    fCallbackIns = nil
  end
end

-- Original source @ShopServer.lua, lines 3492-3515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemListById]
ShopServer.GetShopItemListById = function(self, id, fOptionalFilterFunc)
  local data = self:_Data()
  local shopItemList = {}
  if data._mapID2ExchangeIdList and next(data._mapID2ExchangeIdList) then
    local exchangeIdList = data._mapID2ExchangeIdList[id]
    if exchangeIdList then
      for _, exchangeId in ipairs(exchangeIdList) do
        if data._mapExchangeID2SItem then
          local shopItem = data._mapExchangeID2SItem[exchangeId]
          if shopItem then
            if fOptionalFilterFunc then
              if fOptionalFilterFunc(shopItem) then
                table.insert(shopItemList, shopItem)
              end
            else
              table.insert(shopItemList, shopItem)
            end
          end
        end
      end
    end
  end
  return shopItemList
end

-- Original source @ShopServer.lua, lines 3519-3535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetPurchaseShopItemById]
ShopServer.GetPurchaseShopItemById = function(self, id)
  local data = self:_Data()
  if data._mapID2ExchangeIdList and next(data._mapID2ExchangeIdList) then
    local exchangeIdList = data._mapID2ExchangeIdList[id]
    if exchangeIdList then
      for _, exchangeId in ipairs(exchangeIdList) do
        local shopItem = data._mapExchangeID2SItem[exchangeId]
        if shopItem and shopItem:GetExchangeType() == EShopOptType.Purchase then
          return shopItem
        end
      end
    end
  end
  logwarning("ShopServer:GetPurchaseShopItemById无法找到[itemId]为", id, "的商品")
  return nil
end

-- Original source @ShopServer.lua, lines 3538-3553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetExchangeShopItemListById]
ShopServer.GetExchangeShopItemListById = function(self, id)
  local exchangeSItemList = {}
  local data = self:_Data()
  if data._mapID2ExchangeIdList and next(data._mapID2ExchangeIdList) then
    local exchangeIdList = data._mapID2ExchangeIdList[id]
    if exchangeIdList then
      for _, exchangeId in ipairs(exchangeIdList) do
        local shopItem = data._mapExchangeID2SItem[exchangeId]
        if shopItem and shopItem:GetExchangeType() == EShopOptType.Exchange then
          table.insert(exchangeSItemList, shopItem)
        end
      end
    end
  end
  return exchangeSItemList
end

-- Original source @ShopServer.lua, lines 3556-3564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemByExchangeId]
ShopServer.GetShopItemByExchangeId = function(self, exchangeId)
  local data = self:_Data()
  if data._mapExchangeID2SItem[exchangeId] then
    return data._mapExchangeID2SItem[exchangeId]
  end
  return nil
end

-- Original source @ShopServer.lua, lines 3566-3575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetSItemDetailStructByExchangeId]
ShopServer.GetSItemDetailStructByExchangeId = function(self, exchangeId)
  return self:GetShopItemByExchangeId(exchangeId)
end

-- Original source @ShopServer.lua, lines 3577-3586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemByQuestId]
ShopServer.GetShopItemByQuestId = function(self, questId)
  local questShopItems = {}
  local data = self:_Data()
  for _, shopItem in pairs(data.mallShopItemList) do
    if shopItem.unlockQuestId ~= 0 and shopItem.unlockQuestId == questId then
      table.insert(questShopItems, shopItem)
    end
  end
  return questShopItems
end

-- Original source @ShopServer.lua, lines 3589-3609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetPurchaseShopItemByExchangeId]
ShopServer.GetPurchaseShopItemByExchangeId = function(self, exchangeId)
  local data = self:_Data()
  if data._mapExchangeID2SItem[exchangeId] and data._mapExchangeID2SItem[exchangeId]:GetExchangeType() == EShopOptType.Purchase then
    return data._mapExchangeID2SItem[exchangeId]
  end
  for _, shopItem in ipairs(data.mallShopItemList) do
    if shopItem.exchangeId == exchangeId and shopItem:GetExchangeType() == EShopOptType.Purchase then
      local shopItem = shopItem
      return shopItem
    end
  end
  for _, shopItem in ipairs(data.curMixShopItems) do
    if shopItem.exchangeId == exchangeId and shopItem:GetExchangeType() == EShopOptType.Purchase then
      local shopItem = shopItem
      return shopItem
    end
  end
  return nil
end

-- Original source @ShopServer.lua, lines 3618-3652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckShopItemListById]
ShopServer.CheckShopItemListById = function(self, id)
  local bCanBuyOrExchange = false
  local hasAnyUnlockItem = false
  local data = self:_Data()
  local hasAnyNotSufficientItem = false
  if data._mapID2ExchangeIdList and next(data._mapID2ExchangeIdList) then
    local exchangeIdList = data._mapID2ExchangeIdList[id]
    if exchangeIdList then
      for _, exchangeId in ipairs(exchangeIdList) do
        local shopItem = data._mapExchangeID2SItem[exchangeId]
        if shopItem then
          bCanBuyOrExchange = true
          local isUnlock = shopItem:GetIsUnlock()
          local isSufficient = shopItem:GetIsSufficient()
          if isUnlock and isSufficient then
            return true, true, true, true
          end
          if not isUnlock then
            hasAnyUnlockItem = true
          end
          if not isSufficient then
            hasAnyNotSufficientItem = true
          end
        end
      end
    end
  end
  if not bCanBuyOrExchange then
    return false, false, false, false
  end
  return false, true, hasAnyUnlockItem, hasAnyNotSufficientItem
end

-- Original source @ShopServer.lua, lines 3656-3662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckItemPurchasePriceById]
ShopServer.CheckItemPurchasePriceById = function(self, id)
  local shopItem = self:GetPurchaseShopItemById(id)
  if shopItem then
    return shopItem:GetShopPropBuyPrice()
  end
  return nil
end

-- Original source @ShopServer.lua, lines 3664-3685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:TryGetShopItemByItem]
ShopServer.TryGetShopItemByItem = function(self, item, bIgnoreEnoughBuy, bIgnoreSpaceEnough)
  local findShopItem
  local shopItem = self:GetPurchaseShopItemById(item.id)
  if shopItem and self:CheckShopItemBuyableWithReason(shopItem, 1, nil, bIgnoreEnoughBuy) and ItemBaseTool.CompareItem(shopItem.item, item) then
    findShopItem = shopItem
    return findShopItem
  else
    local fOptionalFilterFunc = SafeCallBack(function(shopItem)
      local bCanBuy = self:CheckShopItemBuyableWithReason(shopItem, 1, nil, bIgnoreEnoughBuy, bIgnoreSpaceEnough)
      local bPurchase = shopItem:GetExchangeType() == EShopOptType.Purchase
      return bCanBuy and bPurchase
    end)
    local shopItemList = self:GetShopItemListById(item.id, fOptionalFilterFunc)
    for k, v in ipairs(shopItemList) do
      if ItemBaseTool.CompareItem(v.item, item) then
        findShopItem = v
        return findShopItem
      end
    end
  end
  return findShopItem
end

-- Original source @ShopServer.lua, lines 3688-3697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItems]
ShopServer.GetShopItems = function(self)
  local curTypeShopItems = {}
  local data = self:_Data()
  for _, shopItem in ipairs(data.mallShopItemList) do
    if self:CheckExchangeTypeEnable(shopItem:GetExchangeType()) and self:CheckItemIdIsOnSell(shopItem.item.id) then
      table.insert(curTypeShopItems, shopItem)
    end
  end
  return curTypeShopItems
end

-- Original source @ShopServer.lua, lines 3700-3712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemsByMainType]
ShopServer.GetShopItemsByMainType = function(self, curMainType)
  local curTypeShopItems = {}
  local data = self:_Data()
  for _, shopItem in ipairs(data.mallShopItemList) do
    if self:CheckExchangeTypeEnable(shopItem:GetExchangeType()) and self:CheckItemIdIsOnSell(shopItem.item.id) then
      local itemMainType = ItemHelperTool.GetMainTypeById(shopItem.item.id)
      if itemMainType == curMainType then
        table.insert(curTypeShopItems, shopItem)
      end
    end
  end
  return curTypeShopItems
end

-- Original source @ShopServer.lua, lines 3714-3726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemsByItermID]
ShopServer.GetShopItemsByItermID = function(self, itemID)
  local curTypeShopItems = {}
  local data = self:_Data()
  for _, shopItem in ipairs(data.mallShopItemList) do
    if self:CheckExchangeTypeEnable(shopItem:GetExchangeType()) and self:CheckItemIdIsOnSell(shopItem.item.id) then
      local itemMainType = ItemHelperTool.GetMainTypeById(shopItem.item.id)
      if shopItem.item.id == itemID then
        table.insert(curTypeShopItems, shopItem)
      end
    end
  end
  return curTypeShopItems
end

-- Original source @ShopServer.lua, lines 3731-3762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemsForSlotType]
ShopServer.GetShopItemsForSlotType = function(self, slotType, bNeedUnlock)
  local data = self:_Data()
  local mapSlotType2MainTypeList = self:_GetSlotType2MainTypeMap()
  loginfo("ShopServer:GetShopItemsForSlotType 开始获取SlotType=" .. slotType)
  if mapSlotType2MainTypeList[slotType] then
    local cachedItems = data._mapSlotType2ShopItems[slotType]
    if cachedItems then
      if bNeedUnlock then
        local unlock_items = {}
        for key, shopItem in pairs(cachedItems) do
          if shopItem:GetIsUnlock() then
            table.insert(unlock_items, shopItem)
          end
        end
        return unlock_items
      else
        return cachedItems
      end
    else
      logwarning("ShopServer:GetShopItemsForSlotType 缓存不存在，返回空列表 SlotType=" .. slotType)
      return {}
    end
  else
    logerror("ShopServer:GetShopItemsForSlotType(slotType) slotType 未对应 itemType")
    return {}
  end
end

-- Original source @ShopServer.lua, lines 3768-3789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopIdsForSlotType]
ShopServer.GetShopIdsForSlotType = function(self, slotType)
  local data = self:_Data()
  local mapSlotType2MainTypeList = self:_GetSlotType2MainTypeMap()
  loginfo("ShopServer:GetShopIdsForSlotType 开始获取SlotType=" .. slotType)
  if mapSlotType2MainTypeList[slotType] then
    local cachedIds = data._mapSlotType2ShopIds[slotType]
    if cachedIds then
      loginfo("ShopServer:GetShopIdsForSlotType 从缓存获取 SlotType=" .. slotType .. " 商品ID数量=" .. #cachedIds)
      return cachedIds
    else
      logwarning("ShopServer:GetShopIdsForSlotType 缓存不存在，返回空列表 SlotType=" .. slotType)
      return {}
    end
  else
    logerror("ShopServer:GetShopIdsForSlotType(slotType) slotType 未对应 itemType")
    return {}
  end
end

-- Original source @ShopServer.lua, lines 3792-3832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemsForOutfit]
ShopServer.GetShopItemsForOutfit = function(self)
  local validTypes = {
    [EItemType.Weapon] = {},
    [EItemType.Bullet] = {},
    [EItemType.Equipment] = {
      EEquipmentType.Helmet,
      EEquipmentType.BreastPlate,
      EEquipmentType.ChestHanging,
      EEquipmentType.Bag,
      EEquipmentType.SafeBox
    },
    [EItemType.Medicine] = {},
    [EItemType.Receiver] = {}
  }
  local curTypeShopItems = {}
  local data = self:_Data()
  for _, shopItem in ipairs(data.mallShopItemList) do
    local itemMainType = ItemHelperTool.GetMainTypeById(shopItem.item.id)
    local validSubTypes = validTypes[itemMainType]
    if validSubTypes then
      local itemSubType
      if table.nums(validSubTypes) == 0 then
        itemSubType = 0
      else
        itemSubType = ItemHelperTool.GetSubTypeById(shopItem.item.id)
        if not table.contains(validSubTypes, itemSubType) then
          itemSubType = nil
        end
      end
      if itemSubType and shopItem:GetExchangeType() == EShopOptType.Purchase and self:CheckItemIdIsOnSell(shopItem.item.id) and shopItem:GetIsUnlock() then
        curTypeShopItems[itemMainType] = curTypeShopItems[itemMainType] or {}
        curTypeShopItems[itemMainType][itemSubType] = curTypeShopItems[itemMainType][itemSubType] or {}
        table.insert(curTypeShopItems[itemMainType][itemSubType], shopItem)
      end
    end
  end
  return curTypeShopItems
end

-- Original source @ShopServer.lua, lines 3834-3855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetShopItemsForExchange]
ShopServer.GetShopItemsForExchange = function(self)
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  local exchangeShopItems = {}
  local data = self:_Data()
  if bFrontEnd then
    for _, shopItem in ipairs(data.mallShopItemList) do
      if shopItem:GetExchangeType() == EShopOptType.Exchange then
        table.insert(exchangeShopItems, shopItem)
      end
    end
  else
  end
  return exchangeShopItems
end

-- Original source @ShopServer.lua, lines 3857-3886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GeUnlockShopItemMapByPrestigeLvUp]
ShopServer.GeUnlockShopItemMapByPrestigeLvUp = function(self, mapPid2LvChange)
  local upgradedMids = {}
  local data = self:_Data()
  for prestigeId, lvChange in pairs(mapPid2LvChange) do
    local mid = data._mapPrestigeId2Mid[prestigeId]
    if mid then
      upgradedMids[mid] = lvChange
    end
  end
  local mapMid2UnlockedShopItems = {}
  local mid2MerchantStruct = {}
  for _, shopItem in ipairs(data.mallShopItemList) do
    local mid = shopItem.merchantId
    local merchantStruct = mid2MerchantStruct[mid] or self:GetMerchantStructById(mid)
    declare_if_nil(mid2MerchantStruct, mid, merchantStruct)
    local lvChange = upgradedMids[mid]
    if lvChange and shopItem.unlockLv > lvChange.oldLv and shopItem.unlockLv <= lvChange.newLv then
      declare_if_nil(mapMid2UnlockedShopItems, mid, {})
      table.insert(mapMid2UnlockedShopItems[mid], shopItem)
    end
  end
  for mid, lvChange in pairs(upgradedMids) do
    if mapMid2UnlockedShopItems[mid] == nil then
      mapMid2UnlockedShopItems[mid] = {}
    end
  end
  return mapMid2UnlockedShopItems
end

-- Original source @ShopServer.lua, lines 3892-3896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckItemIdIsOnSell]
ShopServer.CheckItemIdIsOnSell = function(self, itemId)
  local data = self:_Data()
  local bOnSell = data._mapItemId2IsOnSell[itemId] or false
  return bOnSell
end

-- Original source @ShopServer.lua, lines 3900-3904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckItemIdIsExchangeAble]
ShopServer.CheckItemIdIsExchangeAble = function(self, id)
  local shopItemList = self:GetShopItemListById(id)
  local bExchangeAble = 0 < #shopItemList
  return bExchangeAble
end

-- Original source @ShopServer.lua, lines 3909-3996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckShopItemBuyableWithReason]
ShopServer.CheckShopItemBuyableWithReason = function(self, shopItem, curBuyNum, targetSlotType, bIgnoreEnoughBuy, bIgnoreSpaceEnough)
  curBuyNum = setdefault(curBuyNum, 1)
  local bCanBuy, reason
  if shopItem and self:CheckItemIdIsExchangeAble(shopItem.item.id) then
    if shopItem:GetIsUnlock() then
      if shopItem:GetIsSufficient() then
        local totalPrice = shopItem:GetShopPropBuyPrice() * curBuyNum
        local bEnoughBuy = shopItem:GetIsCostEnough(curBuyNum)
        if shopItem:IsArenaShopGroupMaxLimit() then
          return false, ECantBuyReason.GroupMaxLimit
        end
        if bEnoughBuy or bIgnoreEnoughBuy then
          local bSpaceEnough
          if not bIgnoreSpaceEnough then
            if not ShopHelperTool.CheckSItemBelongToCollection(shopItem) then
              local slots
              if targetSlotType then
                slots = {}
                slots[1] = Server.InventoryServer:GetSlot(targetSlotType)
                local equipItem = slots[1]:GetEquipItem()
                if equipItem then
                  bSpaceEnough = Server.InventoryServer:GetItemAvaiableDepositSlot(equipItem)
                end
              else
                slots = Server.InventoryServer:GetAllItemAvaiableDepositSlots(shopItem.item)
              end
              if not bSpaceEnough then
                if not slots then
                  bSpaceEnough = false
                else
                  local totalNum = 0
                  for _, slot in ipairs(slots) do
                    local num = slot:CalNumOfItemCanPlaced(shopItem.item.id)
                    totalNum = totalNum + num
                  end
                  local occupySpace = 1
                  if shopItem.GetCurOccuSpace then
                    occupySpace = shopItem:GetCurOccuSpace(curBuyNum)
                  end
                  if totalNum and totalNum >= occupySpace then
                    bSpaceEnough = true
                  else
                    bSpaceEnough = false
                  end
                end
              end
            else
              bSpaceEnough = true
            end
            if shopItem.item and (shopItem.item.itemMainType == EItemType.WeaponSkin or shopItem.item.itemMainType == EItemType.CollectionProp) then
              bIgnoreSpaceEnough = true
            end
            if bSpaceEnough then
              bCanBuy = true
              reason = ECantBuyReason.None
            else
              bCanBuy = false
              reason = ECantBuyReason.NoSpace
            end
          else
            bCanBuy = true
            reason = ECantBuyReason.None
          end
        else
          bCanBuy = false
          reason = ECantBuyReason.NotEnoughCost
        end
      else
        if shopItem:IsArenaShopGroupMaxLimit() then
          return false, ECantBuyReason.GroupMaxLimit
        end
        bCanBuy = false
        reason = ECantBuyReason.SellOut
      end
    else
      bCanBuy = false
      reason = ECantBuyReason.Locked
    end
  else
    bCanBuy = false
    reason = ECantBuyReason.NotOnSell
  end
  return bCanBuy, reason
end

-- Original source @ShopServer.lua, lines 3998-4001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckItemIdBuyableWithReason]
ShopServer.CheckItemIdBuyableWithReason = function(self, itemId, bIgnoreEnoughBuy)
  local shopItem = self:GetPurchaseShopItemById(itemId)
  return self:CheckShopItemBuyableWithReason(shopItem, 1, nil, bIgnoreEnoughBuy)
end

-- Original source @ShopServer.lua, lines 4004-4050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckItemBuyable]
ShopServer.CheckItemBuyable = function(self, item, bIgnoreEnoughBuy)
  local bFinalCanBuy = true
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local function CheckBuyableFromPropInfo(propInfo, bIgnoreEnoughBuy)
      if not propInfo.num then
        loginfo("propInfo num should not be zero, id = ", propInfo.id)
        
        return 0
      end
      local bCanBuy = true
      if self:CheckIfHasPrice(propInfo.id) then
        bCanBuy = self:CheckItemIdBuyableWithReason(propInfo.id, bIgnoreEnoughBuy)
      end
      for _, component in ipairs(propInfo.components) do
        if bCanBuy then
          bCanBuy = bCanBuy and CheckBuyableFromPropInfo(component.prop_data, bIgnoreEnoughBuy)
        else
          break
        end
      end
      return bCanBuy
    end
    
    local function CheckBuyableFromRawDescParts(rawDesParts, bIgnoreEnoughBuy)
      local bCanBuy = self:CheckItemIdBuyableWithReason(item.id, bIgnoreEnoughBuy)
      for key, part in pairs(rawDesParts) do
        if not bCanBuy then
          bCanBuy = bCanBuy and self:CheckItemIdBuyableWithReason(part.ItemId, bIgnoreEnoughBuy)
        else
          break
        end
      end
    end
    
    if item.rawPropInfo then
      bFinalCanBuy = CheckBuyableFromPropInfo(item.rawPropInfo, bIgnoreEnoughBuy)
    elseif item.RawDescObj then
      bFinalCanBuy = CheckBuyableFromRawDescParts(item.RawDescObj:GetAllParts(), bIgnoreEnoughBuy)
    end
  else
    bFinalCanBuy = self:CheckItemIdBuyableWithReason(item.id, bIgnoreEnoughBuy)
  end
  loginfo("[ ArmedForce ]-------------------check [item] buyable ", item.name, item.id, bFinalCanBuy)
  return bFinalCanBuy
end

-- Original source @ShopServer.lua, lines 4053-4060.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetItemMallProp]
ShopServer.GetItemMallProp = function(self, itemId)
  local shopItem = self:GetPurchaseShopItemById(itemId)
  if shopItem then
    return shopItem:GetRawProp()
  else
    return false
  end
end

-- Original source @ShopServer.lua, lines 4074-4085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GenerateInGameItemDetailInfo]
ShopServer.GenerateInGameItemDetailInfo = function(self)
  self._mapExchangeId2SItemDetail = {}
  local data = self:_Data()
  if data._mapExchangeID2SItem then
    for exchangeId, sItem in pairs(data._mapExchangeID2SItem) do
      local sItemDetailStruct = ShopItemDetailStruct:NewIns(sItem)
      table.insert(self._mapExchangeId2SItemDetail, sItemDetailStruct)
    end
  end
end

-- Original source @ShopServer.lua, lines 4087-4130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:_ReadItemId2RecyclePrice]
ShopServer.ReadItemId2RecyclePrice = function(self, itemID, bMallRecycle, dynamicGuidePrice, zeroRecyclePrice, currencyClientType)
  local data = self:_Data()
  if bMallRecycle then
    local config = ItemConfigTool.GetItemConfigById(itemID)
    if config and config.MallRecyclePrice and config.RecycleMoney then
      dynamicGuidePrice = config.MallRecyclePrice
      currencyClientType = MapCurrencyId2ClientType[tonumber(config.RecycleMoney)]
    else
      logerror("[ShopServer:_ReadItemId2RecyclePrice]请删除商城中已被道具表删除的道具，ID:", itemID)
    end
    if Facade.GameFlowManager:CheckIsInFrontEnd() then
      if data._mapItemId2MallRecycle and data._mapItemId2MallRecycle[itemID] then
        dynamicGuidePrice = data._mapItemId2MallRecycle[itemID] or dynamicGuidePrice
      else
        logerror("ShopServer:_ReadItemId2RecyclePrice 指定道具没有商店回收价", itemID, "读本地配置dynamicGuidePrice=", dynamicGuidePrice, "currencyClientType=", currencyClientType)
      end
      local priceConfig = self:GetDefaultPriceConfig(itemID)
      if priceConfig and priceConfig[EItemId2RecyclePriceID.currencyClientType] then
        currencyClientType = priceConfig[EItemId2RecyclePriceID.currencyClientType] or currencyClientType
      end
    end
  else
    local config = ItemConfigTool.GetItemConfigById(itemID)
    if config and config.InitialGuidePrice and config.RecycleMoney then
      dynamicGuidePrice = config.InitialGuidePrice
      currencyClientType = MapCurrencyId2ClientType[tonumber(config.RecycleMoney)]
    else
      logerror("[ShopServer:_ReadItemId2RecyclePrice]请删除商城中已被道具表删除的道具，ID:", itemID)
    end
    if data._mapItemId2DynamicGuidePrice and data._mapItemId2DynamicGuidePrice[itemID] then
      dynamicGuidePrice = data._mapItemId2DynamicGuidePrice[itemID] or dynamicGuidePrice
    else
      logerror("ShopServer:_ReadItemId2RecyclePrice 指定道具没有动态指导价", itemID, "读本地配置dynamicGuidePrice=", dynamicGuidePrice, "currencyClientType=", currencyClientType)
    end
    local priceConfig = self:GetDefaultPriceConfig(itemID)
    currencyClientType = priceConfig and priceConfig[EItemId2RecyclePriceID.currencyClientType] and priceConfig[EItemId2RecyclePriceID.currencyClientType] or currencyClientType
  end
  return dynamicGuidePrice, zeroRecyclePrice, currencyClientType
end

-- Original source @ShopServer.lua, lines 4132-4150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetDefaultPriceConfig]
ShopServer.GetDefaultPriceConfig = function(self, itemID)
  if itemID then
    local data = self:_Data()
    local priceConfig = data._mapItemId2PriceConfig and data._mapItemId2PriceConfig[itemID] or nil
    if not priceConfig then
      local config = ItemConfigTool.GetItemConfigById(itemID)
      if config and config.RecycleMoney and config.RecyclePricePercent then
        priceConfig = PriceConfigInfoDefine:new()
        priceConfig[EItemId2RecyclePriceID.currencyClientType] = MapCurrencyId2ClientType[tonumber(config.RecycleMoney)]
        priceConfig[EItemId2RecyclePriceID.recyclePricePercent] = config.RecyclePricePercent
        logerror("ShopServer:GetDefaultPriceConfig itemID = ", itemID, "没有缓存的后台价格配置，读本地配置")
      else
        logerror("ShopServer:GetDefaultPriceConfig itemID = ", itemID, "没有本地GameItem配置")
      end
    end
    return priceConfig
  end
  return nil
end

-- Original source @ShopServer.lua, lines 4153-4161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SetLimitClicker]
ShopServer.SetLimitClicker = function(self, isOpen, bForceCheck)
  local data = self:_Data()
  data._startLimitTick = isOpen
  self._bForceCheck = bForceCheck
  self._bForceCheck = setdefault(self._bForceCheck, false)
  if isOpen then
    self:FreshLimitGoods()
  end
end

-- Original source @ShopServer.lua, lines 4163-4172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:PrintTableLength]
ShopServer.PrintTableLength = function(self, prefix, targetTable)
  prefix = setdefault(prefix, "")
  local count = 0
  if targetTable then
    for _, val in pairs(targetTable) do
      count = count + 1
    end
  end
  logerror("ShopServer:PrintTableLength " .. prefix .. " count = ", count)
end

-- Original source @ShopServer.lua, lines 4174-4184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetMatchModelInfo]
ShopServer.GetMatchModelInfo = function(self)
  if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    return
  end
  local curMatchModeId = Server.LobbySOLChallengeServer:GetPlayerCurMatchModeId()
  if 0 < curMatchModeId then
    return Module.GameMode:GenMatchModeByMatchModeId(curMatchModeId)
  else
    logerror("Server.LobbySOLChallengeServer:GetPlayerCurMatchModeId() curMatchModeId is 0 ")
  end
end

-- Original source @ShopServer.lua, lines 4187-4190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:GetLimitFreshVersion]
ShopServer.GetLimitFreshVersion = function(self)
  local data = self:_Data()
  return data._limitFreshVersion
end

-- Original source @ShopServer.lua, lines 4192-4200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SetLimitFreshVersion]
ShopServer.SetLimitFreshVersion = function(self, limit_version, fCallback)
  if limit_version ~= nil then
    local data = self:_Data()
    if data._limitFreshVersion ~= limit_version then
      data._limitFreshVersion = limit_version
      self:FreshLimitGoods(fCallback)
    end
  end
end

-- Original source @ShopServer.lua, lines 4203-4211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:CheckIsSOLChalleng]
ShopServer.CheckIsSOLChalleng = function(self, match_info)
  if match_info and match_info.game_mode == MatchGameMode.WorldGameMode and match_info.game_rule == MatchGameRule.SOLChallengeRule and match_info.sub_mode == MatchSubMode.SOLChallenge then
    return true
  end
  return false
end

-- Original source @ShopServer.lua, lines 4217-4230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:SendTournamentWatchActionReq]
ShopServer.SendTournamentWatchActionReq = function(self, schedule_id, action, fCallback)
  local req = pb.CSShopTournamentWatchActionReq:New()
  req.schedule_id = schedule_id or ""
  req.action = action or 0

  local function OnTournamentWatchActionRes(res)
    if res.result ~= 0 then
      logerror("ShopServer:SendTournamentWatchActionReq failed, result =", res.result)
    end
    if fCallback then
      fCallback(res)
    end
  end

  req:Request(OnTournamentWatchActionRes)
end

-- Original source @ShopServer.lua, lines 4232-4236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:InvalidateNewUnlockReddotForShopType]
ShopServer.InvalidateNewUnlockReddotForShopType = function(self, shopType)
  local data = self:_GetDataNamespaceForShopType(shopType)
  data._newUnlockExchangeIdList = {}
  self.Events.evtUnlockNewExchangeIdListChanged:Invoke(data._newUnlockExchangeIdList)
end

-- Original source @ShopServer.lua, lines 4239-4257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FetchUpdateGoodsVersion]
ShopServer.FetchUpdateGoodsVersion = function(self, fCallback)
  local req = pb.CSMallGetCfgVersionReq:New()

  local function OnMallGetCfgVersionRes(res)
    if res.result == 0 and res.version_info ~= nil then
      local responseShopType = self:_ResolveShopTypeFromMallResMatchInfo(res)
      local data = self:_GetDataNamespaceForShopType(responseShopType)
      if res.version_info.load_time ~= data._shopCdnVersion then
        logwarning("[ShopServer] FetchUpdateGoodsVersion OnMallGetCfgVersionRes version_info has changed:", data._shopCdnVersion)
        self:TryCompareShopCdnVer()
      end
    end
    if fCallback then
      fCallback(res)
    end
  end

  req:Request(OnMallGetCfgVersionRes)
end

-- Original source @ShopServer.lua, lines 4262-4278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:FetchMediaCDNMapping]
ShopServer.FetchMediaCDNMapping = function(self, module, fCallback)
  local req = pb.CSShopGetMediaCDNMappingReq:New()
  req.Module = module or ""

  local function OnGetMediaCDNMappingRes(res)
    if res.result == 0 then
      if fCallback then
        fCallback(true, res.mappings or {})
      end
    else
      logerror("ShopServer:FetchMediaCDNMapping failed, result =", res.result)
      if fCallback then
        fCallback(false, {})
      end
    end
  end

  req:Request(OnGetMediaCDNMappingRes)
end

-- Original source @ShopServer.lua, lines 4282-4296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ShopServer][string:ReportMediaPlayStats]
ShopServer.ReportMediaPlayStats = function(self, stats)
  if not stats then
    logerror("ShopServer:ReportMediaPlayStats, stats is nil")
    return
  end
  local flow = pb.StreamMediaPlayStatsFlow:New()
  flow.VMediaUrl = stats.MediaUrl or ""
  flow.FStartupCostSec = stats.StartupCostSec or 0
  flow.IStallCount = stats.StallCount or 0
  flow.FPlayedDurationSec = stats.PlayedDurationSec or 0
  flow.FStalledDurationSec = stats.StalledDurationSec or 0
  flow.FRealDurationSec = stats.RealDurationSec or 0
  flow.FPlayEfficiency = stats.PlayEfficiency or 0
  LogAnalysisTool.AddTglog(flow)
end

return ShopServer
