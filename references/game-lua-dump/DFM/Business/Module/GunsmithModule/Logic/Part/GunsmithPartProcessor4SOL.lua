-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL
-- Debug sources: @GunsmithPartProcessor4SOL.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPartProcessor4SOL = {}

-- Original source @GunsmithPartProcessor4SOL.lua, lines 33-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:Ctor]
GunsmithPartProcessor4SOL.Ctor = function(self)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 36-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:OnResetInternalData]
GunsmithPartProcessor4SOL.OnResetInternalData = function(self)
  GunsmithPartProcessor.OnResetInternalData(self)
  self._bUnlockAuctionBuy = false
  self._purchaseList = nil
  self._validShopList = nil
  self._validAuctionList = nil
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:OnPreProcessGetPartMainListUIDatas]
GunsmithPartProcessor4SOL.OnPreProcessGetPartMainListUIDatas = function(self, dataContainer, param, missionRecordData)
  GunsmithPartProcessor.OnPreProcessGetPartMainListUIDatas(self, dataContainer, param, missionRecordData)
  self._bUnlockAuctionBuy = Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleAuctionBuy)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:GetInventoryPartItemIDList]
GunsmithPartProcessor4SOL.GetInventoryPartItemIDList = function(self)
  return GunsmithUIContextLogic.GetAllWeaponParts(ESlotGroup.Player)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:HasMission]
GunsmithPartProcessor4SOL.HasMission = function(self)
  return true
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 61-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:ProcessesGetPartMainListUIDatas4Purchase]
GunsmithPartProcessor4SOL.ProcessesGetPartMainListUIDatas4Purchase = function(self)
  local bIsEmpty = table.isempty(self._validList)
  if bIsEmpty then
    logerror("ProcessesGetPartMainListUIDatas4Purchase self._validList is empty!!! self._validList: ", self._validList)
    return
  end
  self._purchaseList = {}
  self._validShopList = self:_InternalShopUnlockInfo(self._validList)
  self._validAuctionList = self:_InternalAuctionUnlockInfo(self._validList)
  for _, itemID in pairs(self._validList) do
    self:_InternalGetPartMainListUIDatas4Purchase(itemID)
  end
  if self._bIsRange then
    return
  end
  self:ProcessesFetchingPrices()
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 83-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:ProcessesFetchingPrices]
GunsmithPartProcessor4SOL.ProcessesFetchingPrices = function(self)
  local dataContainer = self._dataContainer

  local function fCallback(matched)
    local bIsEmpty = table.isempty(matched)
    if bIsEmpty then
      logerror("GunsmithPartProcessor4SOL:ProcessesFetchingPrices --- Unable to get data!!!")
    end
    local bIsValid = isvalid(dataContainer)
    if not bIsValid then
      logerror("GunsmithPartProcessor4SOL:ProcessesFetchingPrices --- dataContainer is invalid!!!")
      return
    end
    local dataCount = dataContainer:GetCount()
    for i = 1, dataCount do
      local data = dataContainer:Get(i)
      local bIsUnlock4Inventory = data:GetIsUnlock4Inventory()
      if not bIsUnlock4Inventory then
        self:ProcessesUpdatePrice(matched, data)
      end
    end
    Module.Gunsmith.Config.Events.evtGunsmithPartFetchedPrice:Invoke()
  end

  self:_InternalGetSOLShopAndAuctionPrice(self._purchaseList, fCallback)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 113-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_InternalOnProcessesitemUIData4LockedState]
GunsmithPartProcessor4SOL.InternalOnProcessesitemUIData4LockedState = function(self, itemID, itemGUID, itemUIData)
  local bUnlock4Inventory = itemGUID and itemGUID ~= 0
  if bUnlock4Inventory then
    return
  end
  local bValidShop = false
  local bIsEmpty = table.isempty(self._validList)
  if not bIsEmpty then
    bValidShop = self._validShopList[itemID] or false
  end
  local bValidAuction = false
  bIsEmpty = table.isempty(self._validList)
  if not bIsEmpty then
    bValidAuction = self._validAuctionList[itemID] or false
  end
  if bValidShop or bValidAuction then
    table.insert(self._purchaseList, itemID)
  end
  local bLock = not bValidShop and not bValidAuction
  itemUIData:SetLocked(bLock)
  itemUIData:SetValidShop(bValidShop)
  itemUIData:SetValidAuction(bValidAuction)
  itemUIData:SetUnlockAuction(self._bUnlockAuctionBuy)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:ProcessesitemUIData4UnlockPath]
GunsmithPartProcessor4SOL.ProcessesitemUIData4UnlockPath = function(self, itemID, itemUIData)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 149-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:OnFetchingSingleItemPrice]
GunsmithPartProcessor4SOL.OnFetchingSingleItemPrice = function(self, itemUIData)
  local bIsValid = isvalid(itemUIData)
  if not bIsValid then
    return
  end
  local itemID = itemUIData:GetID()
  bIsValid = itemID and itemID ~= 0
  if not bIsValid then
    return
  end
  local bIsSaleInShop = self:_InternalShopUnlockByItemID(itemID)
  local bIsSaleInAuction = self:_InternalAuctionUnlockByItemID(itemID)
  local bNeedFetchingPrice = bIsSaleInShop or bIsSaleInAuction
  if not bNeedFetchingPrice then
    return
  end

  local function fCallback(matched)
    if table.isempty(matched) then
      logerror("GunsmithPartProcessor4SOL:OnFetchingSingleItemPrice --- Unable to get data!!!")
    end
    local bIsValid = isvalid(itemUIData)
    if not bIsValid then
      return
    end
    local bIsSale = itemUIData:GetFlag() == EGunsmithCommonDataFlag.SecondEntity
    if bIsSale then
      self:ProcessesUpdatePrice(matched, itemUIData)
    end
    Module.Gunsmith.Config.Events.evtGunsmithPartFetchedPrice:Invoke()
  end

  local purchaseList = {itemID}
  self:_InternalGetSOLShopAndAuctionPrice(purchaseList, fCallback)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 193-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_InternalShopUnlockInfo]
GunsmithPartProcessor4SOL.InternalShopUnlockInfo = function(self, validListByFilter)
  local validShopList = {}

  local function CheckShopLockState(shopItem)
    local shopCurrencyClientType = shopItem:GetShopPropCurrencyClientType()
    local currencyClientType = GunsmithUIContextLogic.GetCurrencyClientType()
    if shopCurrencyClientType ~= currencyClientType then
      return
    end
    local itemBase = shopItem.item
    local adapterFeature = shopItem.item:GetFeature(EFeatureType.Adapter)
    if adapterFeature == nil or not adapterFeature:IsAdapter() then
      return
    end
    local propinfo = itemBase.rawPropInfo
    local itemID = propinfo.id
    if not table.contains(validListByFilter, itemID) then
      return
    end
    validShopList[itemID] = true
  end

  local shopList = Server.ShopServer:GetShopItemsByMainType(EItemType.Adapter)
  for _, shopItem in pairs(shopList) do
    CheckShopLockState(shopItem)
  end
  return validShopList
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 226-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_InternalShopUnlockByItemID]
GunsmithPartProcessor4SOL.InternalShopUnlockByItemID = function(self, itemID)
  local function CheckShopLockState(shopItem)
    if not isvalid(shopItem) then
      return false
    end
    local shopCurrencyClientType = shopItem:GetShopPropCurrencyClientType()
    local currencyClientType = GunsmithUIContextLogic.GetCurrencyClientType()
    if shopCurrencyClientType ~= currencyClientType then
      return
    end
    local itemBase = shopItem.item
    local adapterFeature = shopItem.item:GetFeature(EFeatureType.Adapter)
    if adapterFeature == nil or not adapterFeature:IsAdapter() then
      return false
    end
    local propinfo = itemBase.rawPropInfo
    return isvalid(propinfo) and propinfo.id and itemID == propinfo.id
  end

  local shopList = Server.ShopServer:GetShopItemsByItermID(itemID)
  if table.isempty(shopList) then
    return false
  end
  for _, shopItem in pairs(shopList) do
    local bIsSaleInShop = CheckShopLockState(shopItem)
    if bIsSaleInShop then
      return true
    end
  end
  return false
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 260-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_InternalAuctionUnlockInfo]
GunsmithPartProcessor4SOL.InternalAuctionUnlockInfo = function(self, validListByFilter)
  local validAuctionList = {}
  for _, itemID in pairs(validListByFilter) do
    local bIsSale = self:_InternalAuctionUnlockByItemID(itemID)
    if bIsSale then
      validAuctionList[itemID] = true
    end
  end
  return validAuctionList
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_InternalAuctionUnlockByItemID]
GunsmithPartProcessor4SOL.InternalAuctionUnlockByItemID = function(self, itemID)
  return Server.AuctionServer:CheckIsInSaleList(itemID)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 281-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_GunsmithShopQuoteFilter]
GunsmithPartProcessor4SOL.GunsmithShopQuoteFilter = function(self, quote)
  if quote.providerType ~= ComparePriceConfig.ItemAcquisitionType.Shop then
    return true
  end
  local shopItem = quote.shopItem
  if shopItem == nil or shopItem.item == nil or shopItem.item.rawPropInfo == nil then
    return false
  end
  local shopCurrencyClientType = shopItem:GetShopPropCurrencyClientType()
  local currencyClientType = GunsmithUIContextLogic.GetCurrencyClientType()
  if shopCurrencyClientType ~= currencyClientType then
    return false
  end
  local adapterFeature = shopItem.item:GetFeature(EFeatureType.Adapter)
  if adapterFeature == nil or not adapterFeature:IsAdapter() then
    return false
  end
  return true
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 310-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_BuildMatchedFromProviders]
GunsmithPartProcessor4SOL.BuildMatchedFromProviders = function(self, ids, providers)
  local matched = {}
  local ItemAcquisitionType = ComparePriceConfig.ItemAcquisitionType
  for _, itemID in ipairs(ids) do
    local function fFilterFunc(quote)
      return self:_GunsmithShopQuoteFilter(quote)
    end
    
    local bestQuote, allQuotes = SourcingPolicyUtil.GetBestQuote(itemID, providers, fFilterFunc)
    if bestQuote then
      do
        local channel = CheapBuyChannel.Channel_Invalid
        if bestQuote.providerType == ItemAcquisitionType.Shop then
          channel = CheapBuyChannel.Channel_Mall
        elseif bestQuote.providerType == ItemAcquisitionType.Auction then
          channel = CheapBuyChannel.Channel_Auction
        end
        local bSoldOutShop = true
        local bSoldOutAuction = true
        for _, q in ipairs(allQuotes) do
          if q.providerType == ItemAcquisitionType.Shop and q.availableCount > 0 and q.isUnlocked then
            bSoldOutShop = false
          end
          if q.providerType == ItemAcquisitionType.Auction and q.availableCount > 0 then
            bSoldOutAuction = false
          end
        end
        local matchData = {
          GetChannel = function()
            return channel
          end,
          GetPrice = function()
            return bestQuote.unitPrice or 0
          end,
          GetShopItem = function()
            for _, q in ipairs(allQuotes) do
              if q.providerType == ItemAcquisitionType.Shop and q.shopItem then
                return q.shopItem
              end
            end
            return nil
          end,
          IsSoldOutShop = function()
            return bSoldOutShop
          end,
          IsSoldOutAuction = function()
            return bSoldOutAuction
          end
        }
        matched[itemID] = matchData
      end
    end
  end
  return matched
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 367-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_InternalGetSOLShopAndAuctionPrice]
GunsmithPartProcessor4SOL.InternalGetSOLShopAndAuctionPrice = function(self, ids, callback)
  if table.isempty(ids) then
    return callback({})
  end
  local providers = {}
  local shopProvider = Module.ComparePrice:GetOrCreateItemSourcingProvider(ComparePriceConfig.ItemAcquisitionType.Shop)
  if shopProvider then
    table.insert(providers, shopProvider)
  end
  local auctionProvider = Module.ComparePrice:GetOrCreateItemSourcingProvider(ComparePriceConfig.ItemAcquisitionType.Auction)
  if auctionProvider then
    table.insert(providers, auctionProvider)
  end
  ItemSourcingUtil.ResetProviders(providers)
  local activeProviders = ItemSourcingUtil.FilterAvailable(providers)
  if #activeProviders == 0 then
    local matched = self:_BuildMatchedFromProviders(ids, activeProviders)
    return callback(matched)
  end
  ItemSourcingUtil.RefreshProviders(activeProviders, ids):Then(function()
    local matched = self:_BuildMatchedFromProviders(ids, activeProviders)
    callback(matched)
  end, function(err)
    logerror("GunsmithPartProcessor4SOL:_InternalGetSOLShopAndAuctionPrice failed: ", tostring(err))
    callback({})
  end)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 402-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:ProcessesUpdatePrice]
GunsmithPartProcessor4SOL.ProcessesUpdatePrice = function(self, matched, itemUIData)
  itemUIData:MarkByModeDirty()
  itemUIData:MarkFocusCacheDirty()
  itemUIData:SetReceivePrice(true)
  local itemID = itemUIData:GetID()
  local matchData
  if matched and type(matched) == "table" then
    matchData = matched[itemID]
  end
  if matchData == nil then
    logerror("GunsmithPartMainItemUIData:ProcessesUpdatePrice --- matchData is nil itemID: ", itemID)
    itemUIData:SetValidShop(false)
    itemUIData:SetValidAuction(false)
    itemUIData:SetLocked(true)
    return
  end
  itemUIData:SetUpdatePrice(true)
  local curChannel = matchData:GetChannel()
  itemUIData:SetBuyChannel(curChannel)
  itemUIData:SetPrice(matchData:GetPrice())
  local shopItem = matchData:GetShopItem()
  local bIsValidShop = isvalid(shopItem)
  local bValidShop = itemUIData:IsValidShop()
  local bIsValidAuction = itemUIData:IsValidAuction()
  if bIsValidShop then
    itemUIData:SetShopItem(shopItem)
    local bUnlockShop = shopItem:GetIsUnlock()
    itemUIData:SetUnlockShop(bUnlockShop)
    local unlockLevel = shopItem:GetSafeHouseUnlockInfo().unlockLv
    local unlockText = shopItem:GetUnlockLvRichText()
    if bUnlockShop then
      unlockText = ShopHelperTool.GetShopBuyPriceRichTextByExchangeId(shopItem.exchangeId, 1, false)
    else
      local valueTextFormatTable = {}
      valueTextFormatTable.Condition = unlockText
      unlockText = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPartMainUISOLShopUnlockSuffix, valueTextFormatTable)
    end
    itemUIData:SetUnlockLevel(unlockLevel)
    itemUIData:SetUnlockText(unlockText)
  elseif bValidShop then
    logerror("GunsmithPartMainItemUIData:ProcessesUpdatePrice -- first check is ValidShop, After Lookup is NotValidShop -- itemID: ", itemID)
    itemUIData:SetValidShop(false)
    if not bIsValidAuction then
      itemUIData:SetLocked(true)
    end
  end
  local bSoldOutShop = matchData:IsSoldOutShop()
  itemUIData:SetSoldOutShop(bSoldOutShop)
  local bSoldOutAuction = matchData:IsSoldOutAuction()
  itemUIData:SetSoldOutAuction(bSoldOutAuction)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 474-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_WriteUnlockTipsByMode]
GunsmithPartProcessor4SOL.WriteUnlockTipsByMode = function(self, itemUIData)
  if not itemUIData:IsReceivePrice() then
    return
  end
  if not itemUIData:IsUpdatePrice() then
    itemUIData:SetTips(true, 3, Module.Gunsmith.Config.Loc.GunsmithPartMainUINotGet)
    return
  end
  local tipsState = self:_ResolveSOLTipsState(itemUIData)
  local text, tipsType = self:_BuildSOLTipsText(itemUIData, tipsState)
  itemUIData:SetTips(true, tipsType or 0, text)
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 487-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_ResolveSOLTipsState]
GunsmithPartProcessor4SOL.ResolveSOLTipsState = function(self, itemUIData)
  local tipsState = EGunsmithPartMainItemUIDataSOLTipsState.NotGet
  local bValidShop = itemUIData:IsValidShop()
  local bValidAuction = itemUIData:IsValidAuction()
  if bValidShop and bValidAuction then
    local bUnlockShop = itemUIData:IsUnlockShop()
    local bUnlockAuction = itemUIData:IsUnlockAuction()
    local channel = itemUIData:GetBuyChannel()
    if bUnlockShop and bUnlockAuction then
      if channel == CheapBuyChannel.Channel_Mall then
        tipsState = EGunsmithPartMainItemUIDataSOLTipsState.ShopSource
      elseif channel == CheapBuyChannel.Channel_Auction then
        tipsState = EGunsmithPartMainItemUIDataSOLTipsState.AuctionSource
      end
    elseif bUnlockShop then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.AuctionLock
    elseif bUnlockAuction then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.ShopLock
    elseif channel == CheapBuyChannel.Channel_Mall then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.ShopLock
    elseif channel == CheapBuyChannel.Channel_Auction then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.AuctionLock
    end
  elseif bValidShop then
    local bUnlockShop = itemUIData:IsUnlockShop()
    local bSoldOutShop = itemUIData:IsSoldOutShop()
    if not bUnlockShop then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.ShopLock
    elseif bSoldOutShop then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.ShopSoldOut
    else
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.ShopSource
    end
  elseif bValidAuction then
    local bUnlockAuction = itemUIData:IsUnlockAuction()
    local bSoldOutAuction = itemUIData:IsSoldOutAuction()
    if not bUnlockAuction then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.AuctionLock
    elseif bSoldOutAuction then
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.AuctionSoldOut
    else
      tipsState = EGunsmithPartMainItemUIDataSOLTipsState.AuctionSource
    end
  end
  return tipsState
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 536-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:_BuildSOLTipsText]
GunsmithPartProcessor4SOL.BuildSOLTipsText = function(self, itemUIData, tipsState)
  local tipsType = 0
  local text
  if tipsState == EGunsmithPartMainItemUIDataSOLTipsState.NotGet then
    tipsType = 3
    text = Module.Gunsmith.Config.Loc.GunsmithPartMainUINotGet
  elseif tipsState == EGunsmithPartMainItemUIDataSOLTipsState.ShopSource then
    tipsType = 3
    local valueTextFormatTable = {}
    valueTextFormatTable.Source = Module.Gunsmith.Config.Loc.GunsmithPartMainUIPriceSourceShopText
    text = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPartMainUIPriceSourceTextFormat, valueTextFormatTable)
  elseif tipsState == EGunsmithPartMainItemUIDataSOLTipsState.AuctionSource then
    tipsType = 3
    local valueTextFormatTable = {}
    valueTextFormatTable.Source = Module.Gunsmith.Config.Loc.GunsmithPartMainUIPriceSourceAuctionText
    text = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPartMainUIPriceSourceTextFormat, valueTextFormatTable)
  elseif tipsState == EGunsmithPartMainItemUIDataSOLTipsState.ShopLock then
    text = itemUIData:GetUnlockText()
  elseif tipsState == EGunsmithPartMainItemUIDataSOLTipsState.AuctionLock then
    text = self:GetModuleAuctionBuyUnlockTips()
  elseif tipsState == EGunsmithPartMainItemUIDataSOLTipsState.ShopSoldOut then
    text = Module.Gunsmith.Config.Loc.GunsmithPartMainUIShopSoldOut
  elseif tipsState == EGunsmithPartMainItemUIDataSOLTipsState.AuctionSoldOut then
    text = Module.Gunsmith.Config.Loc.GunsmithPartMainUIAuctionSoldOut
  end
  return text, tipsType
end

-- Original source @GunsmithPartProcessor4SOL.lua, lines 565-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor4SOL][string:GetModuleAuctionBuyUnlockTips]
GunsmithPartProcessor4SOL.GetModuleAuctionBuyUnlockTips = function(self)
  local LockInfo = Module.ModuleUnlock:GetModuleUnlockInfoById(SwitchModuleID.ModuleAuctionBuy)
  if LockInfo == nil or next(LockInfo) == nil or LockInfo.bIsUnlocked then
    logerror("GunsmithPartProcessor4SOL:GetModuleAuctionBuyUnlockTips Error!!! bUnlockAuctionBuy: ", (LockInfo or {}).bIsUnlocked)
    return
  end
  local valueTextFormatTable = {}
  valueTextFormatTable.Condition = LockInfo.unlock1Condition
  local unlockTips = StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPartMainUIAuctionUnlockTips, valueTextFormatTable)
  return unlockTips
end

return GunsmithPartProcessor4SOL
