-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.ShopField
-- Debug sources: @ShopField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopField = {}

-- Original source @ShopField.lua, lines 14-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:Ctor]
ShopField.Ctor = function(self)
  self._curSelectedShopItem = nil
  self._curTargetMerchantId = nil
  self._fShopItemFilterFunc = nil
  self._curTargetExchangId = nil
  self._bForceSelect = false
  self._cachedContentScrollOffset = -1
  self.mapMid2PageInfoList = {}
  self.mapMid2SortLabelNo1DataList = {}
  self._usagePanelHandle = nil
  self._prestigePanelHandle = nil
  self._mapMerchant2IsUnlockNew = {}
  self._shopType = nil
  self._curOffsetFraction = 0
  self._cachedContentScrollOffset = 0
  self:AddLuaEvent(Server.ShopServer.Events.evtMixShopItemsFresh, self.OnFieldRefreshShopItems, self)
end

-- Original source @ShopField.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:OnDeclareField]
ShopField.OnDeclareField = function(self)
  self.selectedDepType = Module.Shop.Config.EDepartmentType.Quest
end

-- Original source @ShopField.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:OnClearField]
ShopField.OnClearField = function(self)
  loginfo("ShopField:OnClearField()")
end

-- Original source @ShopField.lua, lines 47-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:OnFieldRefreshShopItems]
ShopField.OnFieldRefreshShopItems = function(self, curMixShopItems)
  local shopItems
  if self._curTargetMerchantId and curMixShopItems then
    shopItems = curMixShopItems
    local mapMainId2PageInfoList = self:GetPageInfoMapByMid(self._curTargetMerchantId)
    for idx, shopItem in pairs(shopItems) do
      self:CheckShopItemManifest(shopItem, mapMainId2PageInfoList)
    end
  else
    shopItems = Server.ShopServer:GetShopItems()
    for idx, shopItem in pairs(shopItems) do
      local mapMainId2PageInfoList = self:GetPageInfoMapByMid(shopItem.merchantId)
      self:CheckShopItemManifest(shopItem, mapMainId2PageInfoList)
    end
  end
end

-- Original source @ShopField.lua, lines 65-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:CheckShopItemManifest]
ShopField.CheckShopItemManifest = function(self, shopItem, mapMainId2PageInfoList)
  local strParts = {}
  local bFound = false
  for mainIdx, pageInfoRowList in pairs(mapMainId2PageInfoList) do
    table.insert(strParts, "【mainIdx】:")
    table.insert(strParts, tostring(mainIdx))
    for i, info in ipairs(pageInfoRowList) do
      table.insert(strParts, "LabelNo1: ")
      table.insert(strParts, tostring(info.LabelNo1))
      table.insert(strParts, "LabelNo2: ")
      table.insert(strParts, tostring(info.LabelNo2))
      if info.LabelNo1 == shopItem.labelNo1 and info.LabelNo2 == shopItem.labelNo2 then
        bFound = true
      end
    end
  end
  local str = table.concat(strParts)
  if not bFound then
    logerror("当前商品没有找到对应商人和页签 curTargetExchangId:", shopItem.exchangeId, "curMerchantId：", shopItem.merchantId, "请检查商品所对应页签: ", shopItem.labelNo1, " ", shopItem.labelNo2, "对应商人所有页签: ", str, "最终找到了吗: ", bFound)
  end
end

-- Original source @ShopField.lua, lines 91-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetCurSelectedShopItem]
ShopField.SetCurSelectedShopItem = function(self, curSelectedShopItem, dataIdx)
  dataIdx = setdefault(dataIdx, 0)
  if self._curSelectedShopItem ~= curSelectedShopItem then
    self._curSelectedShopItem = curSelectedShopItem
    if curSelectedShopItem then
      logwarning("ShopModuleJump SetCurSelectedShopItem exchangeId", curSelectedShopItem.exchangeId)
    else
      logwarning("ShopModuleJump SetCurSelectedShopItem is nil")
    end
    Module.Shop.Config.evtSelectedSItemChanged:Invoke(curSelectedShopItem, dataIdx)
    self:SetTargetEntranceType(nil)
  end
end

-- Original source @ShopField.lua, lines 106-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetCurSelectedMysteryShopItem]
ShopField.SetCurSelectedMysteryShopItem = function(self, curSelectedMysteryShopItem, dataIdx)
  dataIdx = setdefault(dataIdx, 0)
  if self._curSelectedMysteryShopItem ~= curSelectedMysteryShopItem then
    self._curSelectedMysteryShopItem = curSelectedMysteryShopItem
    if curSelectedMysteryShopItem then
      logwarning("ShopModuleJump SetCurSelectedMysteryShopItem itemId", curSelectedMysteryShopItem.itemId)
    else
      logwarning("ShopModuleJump SetCurSelectedMysteryShopItem is nil")
    end
    Module.Shop.Config.evtSelectedMItemChanged:Invoke(curSelectedMysteryShopItem, dataIdx)
  end
end

-- Original source @ShopField.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetCurSelectedShopItem]
ShopField.GetCurSelectedShopItem = function(self)
  return self._curSelectedShopItem
end

-- Original source @ShopField.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetCurSelectedMysteryItem]
ShopField.GetCurSelectedMysteryItem = function(self)
  return self._curSelectedMysteryShopItem
end

-- Original source @ShopField.lua, lines 129-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetCurTargetMerchantId]
ShopField.SetCurTargetMerchantId = function(self, curTargetMerchantId, bForceRefresh)
  bForceRefresh = setdefault(bForceRefresh, false)
  if self._curTargetMerchantId ~= curTargetMerchantId then
    self._curTargetMerchantId = curTargetMerchantId
    Module.Shop.Config.evtTargetMerchantIdChanged:Invoke(curTargetMerchantId)
    self:CheckUpdateSelectedLabel()
  elseif bForceRefresh then
    self._curLabelNo1 = 0
    self:CheckUpdateSelectedLabel()
  end
end

-- Original source @ShopField.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetCurTargetMerchantId]
ShopField.GetCurTargetMerchantId = function(self)
  return self._curTargetMerchantId
end

-- Original source @ShopField.lua, lines 146-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetTargetMerchant]
ShopField.GetTargetMerchant = function(self)
  if self._curTargetMerchantId then
    return Server.ShopServer:GetMerchantDataById(self._curTargetMerchantId)
  else
    return nil
  end
end

-- Original source @ShopField.lua, lines 163-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GenMid2PageInfoList]
ShopField.GenMid2PageInfoList = function(self)
  self.mapMid2PageInfoList = {}
  self.mapMid2SortLabelNo1DataList = {}
  self.mapLabelNo1ToIdx = {}
  self.mapLabelNo2ToIdx = {}
  local bArenaShop = self:GetShopType() == ShopServer.ShopType.Arena
  local mapMainId2MainInfo = {}
  local traderPageMainTable = bArenaShop and Module.Shop.Config.TraderPageMainArenaTable or Module.Shop.Config.TraderPageMainTable
  for pageMainId, pageMainInfoRow in pairs(traderPageMainTable) do
    mapMainId2MainInfo[pageMainInfoRow.LabelNo1] = pageMainInfoRow
  end
  local traderPageTable = bArenaShop and Module.Shop.Config.TraderPageArenaTable or Module.Shop.Config.TraderPageTable
  if traderPageTable then
    for pageId, row in pairs(traderPageTable) do
      local pageInfoRow = {
        PageID = row.PageID,
        TraderId = row.TraderId,
        ExchangeType = row.ExchangeType,
        LabelNo1 = row.LabelNo1,
        LabelNo2 = row.LabelNo2,
        LabelNo1Name = row.LabelNo1Name,
        LabelNo2Name = row.LabelNo2Name,
        LabelNo2Icon = row.LabelNo2Icon,
        PageOrder = row.PageOrder
      }
      declare_if_nil(self.mapMid2PageInfoList, row.TraderID, {})
      table.insert(self.mapMid2PageInfoList[row.TraderID], pageInfoRow)
    end
  end
  local merchantIdList = Server.ShopServer:GetMerchantIdList()
  for idx, mid in ipairs(merchantIdList) do
    local mapMainId2PageInfoList = self:GetPageInfoMapByMid(mid)
    local sortLabelNo1DataList = {}
    for mainId, pageInfoRowList in pairs(mapMainId2PageInfoList) do
      local length = #pageInfoRowList
      if 1 < length then
        local label2FirstRowInfo = {
          ExchangeType = 0,
          PageOrder = 0,
          LabelNo1 = 0,
          LabelNo2 = 0,
          LabelNo1Name = Module.Shop.Config.Loc.ShopLabel2First,
          LabelNo2Name = Module.Shop.Config.Loc.ShopLabel2First
        }
        table.insert(pageInfoRowList, 1, label2FirstRowInfo)
        local pageMainInfoRow = mapMainId2MainInfo[mainId] or pageInfoRowList[2]
        table.insert(sortLabelNo1DataList, {
          mainId = mainId,
          mainName = pageMainInfoRow.LabelNo1Name,
          mainIconPath = pageMainInfoRow.LabelNo1Icon or "",
          pageInfoRowList = pageInfoRowList
        })
      else
        local pageMainInfoRow = mapMainId2MainInfo[mainId] or pageInfoRowList[1]
        table.insert(sortLabelNo1DataList, {
          mainId = mainId,
          mainName = pageMainInfoRow.LabelNo1Name,
          mainIconPath = pageMainInfoRow.LabelNo1Icon or "",
          pageInfoRowList = pageInfoRowList
        })
      end
    end
    table.sort(sortLabelNo1DataList, function(a, b)
      return a.mainId < b.mainId
    end)
    for mainIdx, labelNo1Data in ipairs(sortLabelNo1DataList) do
      self.mapLabelNo1ToIdx[labelNo1Data.mainId] = mainIdx
      for subIdx, pageInfo in ipairs(labelNo1Data.pageInfoRowList) do
        self.mapLabelNo2ToIdx[pageInfo.LabelNo2] = subIdx
      end
    end
    self.mapMid2SortLabelNo1DataList[mid] = sortLabelNo1DataList
  end
end

-- Original source @ShopField.lua, lines 246-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetSortLabelNo1DataListByMid]
ShopField.GetSortLabelNo1DataListByMid = function(self, mid)
  if self.mapMid2SortLabelNo1DataList[mid] then
    return self.mapMid2SortLabelNo1DataList[mid]
  end
  return {}
end

-- Original source @ShopField.lua, lines 253-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetActiveLabelNo1List]
ShopField.GetActiveLabelNo1List = function(self)
  if self.mapLabelNo1ToIdx then
    return table.keys(self.mapLabelNo1ToIdx)
  end
  return {}
end

-- Original source @ShopField.lua, lines 260-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetCurSelectedLabelIdx]
ShopField.SetCurSelectedLabelIdx = function(self, labelNo1Idx, labelNo2Idx)
  if labelNo1Idx and labelNo2Idx then
    if self._curLabelNo1Idx ~= labelNo1Idx then
      labelNo2Idx = 1
    end
    self._curLabelNo1Idx = labelNo1Idx
    self._curLabelNo2Idx = labelNo2Idx
    local preLabelId1 = self._curLabelNo1
    local preLabelId2 = self._curLabelNo2
    if self:GetShopMainFlitType() == EShopFlitType.FliterFunction then
      self._curLabelNo1 = 0
      self._curLabelNo2 = 0
    else
      local mid = self._curTargetMerchantId
      local sortLabelNo1DataList = self.mapMid2SortLabelNo1DataList[mid]
      if sortLabelNo1DataList and sortLabelNo1DataList[labelNo1Idx] then
        local labelNo1Data = sortLabelNo1DataList[labelNo1Idx]
        if labelNo1Data and labelNo1Data.pageInfoRowList then
          local labelNo2RowInfo = labelNo1Data.pageInfoRowList[labelNo2Idx]
          if labelNo2RowInfo then
            self._curLabelNo1 = labelNo1Data.mainId
            self._curLabelNo2 = labelNo2RowInfo.LabelNo2
          end
        end
      end
    end
    local isArena = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
    self._isMystery = not (self._curLabelNo1 ~= Module.Shop.Config.MysteryNo1 or isArena) and true or false
    loginfo("ShopField:SetCurSelectedLabelIdx(labelNo1Idx, labelNo2Idx) isMystery", self._isMystery)
    if preLabelId1 ~= self._curLabelNo1 or preLabelId2 ~= self._curLabelNo2 then
      Module.Shop.Config.evtCurMerchanLabelIdChanged:Invoke(self._curLabelNo1, self._curLabelNo2)
    end
  else
    logwarning("ShopField:SetCurSelectedLabelIdx(labelNo1Idx, labelNo2Idx) nil")
  end
end

-- Original source @ShopField.lua, lines 300-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetIsMystery]
ShopField.GetIsMystery = function(self)
  if self._isMystery then
    return self._isMystery
  end
  return false
end

-- Original source @ShopField.lua, lines 308-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetCurSelectedMerchantIdx]
ShopField.SetCurSelectedMerchantIdx = function(self, midIdx, bForceRefresh)
  local merchantIdList = Server.ShopServer:GetMerchantIdList()
  self:SetCurTargetMerchantId(merchantIdList[midIdx], bForceRefresh)
end

-- Original source @ShopField.lua, lines 314-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:CheckUpdateSelectedLabel]
ShopField.CheckUpdateSelectedLabel = function(self, bForceRefresh)
  loginfo("ShopField:CheckUpdateSelectedLabe")
  local merchantId = self._curTargetMerchantId
  local labelNo1Idx, labelNo2Idx = 1, 1
  if self:GetShopMainFlitType() == EShopFlitType.FliterFunction then
    if self._curLabelNo1Idx ~= labelNo1Idx or self._curLabelNo2Idx ~= labelNo2Idx or bForceRefresh then
      self:SetCurSelectedLabelIdx(labelNo1Idx, labelNo2Idx)
    end
  else
    local shopItem
    if self:GetShopMainFlitType() == EShopFlitType.ExchangeId then
      shopItem = Server.ShopServer:GetShopItemByExchangeId(self._curTargetExchangId)
    else
      shopItem = self._curSelectedShopItem
    end
    if shopItem and Server.ShopServer:CheckIsLabelNo1Available(shopItem.labelNo1) and MerchantLogic.GetIsMerchantUnlocked(shopItem.merchantId) then
      labelNo1Idx = self.mapLabelNo1ToIdx[shopItem.labelNo1] or 1
      labelNo2Idx = shopItem.labelNo2 ~= 0 and self.mapLabelNo2ToIdx[shopItem.labelNo2] or 1
      if merchantId ~= shopItem.merchantId then
        self:SetCurTargetMerchantId(shopItem.merchantId)
      end
      if self._curLabelNo1Idx ~= labelNo1Idx or self._curLabelNo2Idx ~= labelNo2Idx or self._curLabelNo1 ~= shopItem.labelNo1 or bForceRefresh then
        self:SetCurSelectedLabelIdx(labelNo1Idx, labelNo2Idx)
      end
    elseif self._curLabelNo1 and self._curLabelNo1 ~= 0 then
      local midCalc = math.modf(self._curLabelNo1 / 10000)
      if midCalc == nil or midCalc ~= merchantId or bForceRefresh then
        self:SetCurSelectedLabelIdx(labelNo1Idx, labelNo2Idx)
      end
    else
      self:SetCurSelectedLabelIdx(labelNo1Idx, labelNo2Idx)
    end
  end
end

-- Original source @ShopField.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetCurSelectedLabelIdx]
ShopField.GetCurSelectedLabelIdx = function(self)
  return self._curLabelNo1Idx, self._curLabelNo2Idx
end

-- Original source @ShopField.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetCurSelectedLabelNoID]
ShopField.GetCurSelectedLabelNoID = function(self)
  return self._curLabelNo1, self._curLabelNo2
end

-- Original source @ShopField.lua, lines 360-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetCurSelectedMerchantIdx]
ShopField.GetCurSelectedMerchantIdx = function(self, merchantId)
  merchantId = merchantId or self._curTargetMerchantId
  local merchantIdList = Server.ShopServer:GetMerchantIdList()
  for idx, mid in ipairs(merchantIdList) do
    if mid == merchantId then
      return idx
    end
  end
  return 1
end

-- Original source @ShopField.lua, lines 371-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetPageInfoMapByMidAndShopOptType]
ShopField.GetPageInfoMapByMidAndShopOptType = function(self, mid, shopOptType)
  local mapMainId2PageInfoList = {}
  if self.mapMid2PageInfoList[mid] then
    for _, pageInfoRow in ipairs(self.mapMid2PageInfoList[mid]) do
      if pageInfoRow.ExchangeType == shopOptType then
        declare_if_nil(mapMainId2PageInfoList, pageInfoRow.LabelNo1, {})
        table.insert(mapMainId2PageInfoList[pageInfoRow.LabelNo1], pageInfoRow)
      end
    end
    for mainId, pageInfoList in pairs(mapMainId2PageInfoList) do
      table.sort(pageInfoList, function(row1, row2)
        return row1.PageOrder < row2.PageOrder
      end)
    end
  end
  return mapMainId2PageInfoList
end

-- Original source @ShopField.lua, lines 390-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetPageInfoMapByMid]
ShopField.GetPageInfoMapByMid = function(self, mid)
  local mapMainId2PageInfoList = {}
  if self.mapMid2PageInfoList[mid] then
    for _, pageInfoRow in ipairs(self.mapMid2PageInfoList[mid]) do
      if Server.ShopServer:CheckIsLabelNo1Available(pageInfoRow.LabelNo1) then
        declare_if_nil(mapMainId2PageInfoList, pageInfoRow.LabelNo1, {})
        table.insert(mapMainId2PageInfoList[pageInfoRow.LabelNo1], pageInfoRow)
      end
    end
    for mainId, pageInfoList in pairs(mapMainId2PageInfoList) do
      table.sort(pageInfoList, function(row1, row2)
        if row1.ExchangeType ~= row2.ExchangeType then
          return row1.ExchangeType < row2.ExchangeType
        else
          return row1.PageOrder < row2.PageOrder
        end
      end)
    end
  end
  return mapMainId2PageInfoList
end

-- Original source @ShopField.lua, lines 415-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetAllTabPageIdList]
ShopField.GetAllTabPageIdList = function(self)
  local mainTabIdList = {}
  local bArenaShop = self:GetShopType() == ShopServer.ShopType.Arena
  local traderPageTable = bArenaShop and Module.Shop.Config.TraderPageArenaTable or Module.Shop.Config.TraderPageTable
  for pageId, pageInfoRow in pairs(traderPageTable) do
    if table.keyof(mainTabIdList, pageInfoRow.LabelNo1) == 0 then
      table.insert(mainTabIdList, pageInfoRow.LabelNo1)
    end
  end
  return mainTabIdList
end

-- Original source @ShopField.lua, lines 433-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetShopMainFlitType]
ShopField.GetShopMainFlitType = function(self)
  if self._fShopItemFilterFunc then
    return EShopFlitType.FliterFunction
  elseif self._curTargetExchangId then
    return EShopFlitType.ExchangeId
  else
    return EShopFlitType.MerchantId
  end
end

-- Original source @ShopField.lua, lines 443-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetTargetExchangeId]
ShopField.SetTargetExchangeId = function(self, curTargetExchangId, bForceSelect)
  if self._curTargetExchangId ~= curTargetExchangId then
    self._curTargetExchangId = curTargetExchangId
    if curTargetExchangId then
      self:CheckUpdateSelectedLabel()
      Server.ShopServer:SetCurrentOptType(EShopOptType.Purchase)
      self._bForceSelect = setdefault(bForceSelect, true)
    else
      self._bForceSelect = false
    end
    Module.Shop.Config.evtTargetExchangeIdChanged:Invoke(curTargetExchangId)
  end
end

-- Original source @ShopField.lua, lines 457-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetTargetExchangeId]
ShopField.GetTargetExchangeId = function(self)
  return self._curTargetExchangId
end

-- Original source @ShopField.lua, lines 461-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetIsForceSelectTargetExchangeId]
ShopField.GetIsForceSelectTargetExchangeId = function(self)
  return self._bForceSelect
end

-- Original source @ShopField.lua, lines 465-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetPriorCostItemGid]
ShopField.SetPriorCostItemGid = function(self, priorCostItemGid)
  self._priorCostItemGid = priorCostItemGid
  Module.Shop.Config.evtPriorCostItemGid:Invoke(priorCostItemGid)
end

-- Original source @ShopField.lua, lines 470-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetPriorCostItemGid]
ShopField.GetPriorCostItemGid = function(self)
  return self._priorCostItemGid
end

-- Original source @ShopField.lua, lines 475-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetShopItemFliterFunc]
ShopField.SetShopItemFliterFunc = function(self, fShopItemFilterFunc)
  if self._fShopItemFilterFunc ~= fShopItemFilterFunc then
    self._fShopItemFilterFunc = fShopItemFilterFunc
    self:CheckUpdateSelectedLabel()
    if self._fShopItemFilterFunc then
      Server.ShopServer:SetCurrentOptType(EShopOptType.Exchange)
    end
  end
end

-- Original source @ShopField.lua, lines 485-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetShopItemFliterFunc]
ShopField.GetShopItemFliterFunc = function(self)
  return self._fShopItemFilterFunc
end

-- Original source @ShopField.lua, lines 492-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetPrestigeUsagePanelHandle]
ShopField.SetPrestigeUsagePanelHandle = function(self, usagePanelHandle)
  self._usagePanelHandle = usagePanelHandle
end

-- Original source @ShopField.lua, lines 496-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetPrestigeUsagePanelHandle]
ShopField.GetPrestigeUsagePanelHandle = function(self)
  return self._usagePanelHandle
end

-- Original source @ShopField.lua, lines 504-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetIsMerchantUnlockNew]
ShopField.SetIsMerchantUnlockNew = function(self, mid, isUnLockNew)
  if self._mapMerchant2IsUnlockNew and self._mapMerchant2IsUnlockNew[mid] ~= isUnLockNew then
    self._mapMerchant2IsUnlockNew[mid] = isUnLockNew
  end
end

-- Original source @ShopField.lua, lines 510-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetIsMerchantUnlockNew]
ShopField.GetIsMerchantUnlockNew = function(self, mid)
  if self._mapMerchant2IsUnlockNew and self._mapMerchant2IsUnlockNew[mid] then
    return self._mapMerchant2IsUnlockNew[mid]
  end
  return false
end

-- Original source @ShopField.lua, lines 520-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetCurSelectedDepartmentType]
ShopField.SetCurSelectedDepartmentType = function(self, departmentType)
  if departmentType then
    self.selectedDepType = departmentType
  end
end

-- Original source @ShopField.lua, lines 526-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetCurSelectedDepartmentType]
ShopField.GetCurSelectedDepartmentType = function(self)
  return self.selectedDepType
end

-- Original source @ShopField.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetShopPopWindowHandle]
ShopField.SetShopPopWindowHandle = function(self, popWindowHandle)
  self._popWindowHandle = popWindowHandle
end

-- Original source @ShopField.lua, lines 537-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetShopPopWindowHandle]
ShopField.GetShopPopWindowHandle = function(self)
  return self._popWindowHandle
end

-- Original source @ShopField.lua, lines 544-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetTargetEntranceType]
ShopField.SetTargetEntranceType = function(self, entranceType)
  self._targetEntranceType = entranceType
end

-- Original source @ShopField.lua, lines 548-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetTargetEntranceType]
ShopField.GetTargetEntranceType = function(self)
  return self._targetEntranceType or LogAnalysisTool.EMallExtranceType.ShopMain
end

-- Original source @ShopField.lua, lines 556-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:SetShopType]
ShopField.SetShopType = function(self, shopType)
  self._shopType = shopType
  if Server.ShopServer then
    Server.ShopServer:SetShopType(shopType)
    Module.Shop.Field:GenMid2PageInfoList()
  end
end

-- Original source @ShopField.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.ShopField][string:GetShopType]
ShopField.GetShopType = function(self)
  return self._shopType or ShopServer.ShopType.Normal
end

return ShopField
