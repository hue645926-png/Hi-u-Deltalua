-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoreModule.StoreModule
-- Debug sources: @StoreModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreModule = {}

-- Original source @StoreModule.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:Ctor]
StoreModule.Ctor = function(self)
end

-- Original source @StoreModule.lua, lines 30-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnInitModule]
StoreModule.OnInitModule = function(self)
  Module.Store.Field:GenTabInfo()
  self:AddLuaEvent(Server.StoreServer.Events.evtStoreFlexiblePaymentLimitRestoreNtf, self.OnEvtStoreFlexiblePaymentLimitRestoreNtf, self)
  self:AddLuaEvent(Module.Settlement.Config.Events.evtEndMpSettlementPop, self.OnFlexiblePaymentLimitRestoreAfterSettlement, self)
  self:AddLuaEvent(Module.Settlement.Config.Events.evtEndSolSettlementPop, self.OnFlexiblePaymentLimitRestoreAfterSettlement, self)
  self:AddLuaEvent(Server.PayServer.Events.evtPayQueryMidasRiskInfoLimitRes, self.onEvtPayQueryMidasRiskInfoLimitRes, self)
  self:AddLuaEvent(Server.StoreServer.Events.evtStoreLotteryInfoUpdated, self.OnStoreLotteryInfoUpdated, self)
  self:AddLuaEvent(Module.CommonBar.Config.evtLobbyTopBarShow, self.OnLobbyTopBarShow, self)
  local EventsThatNeedGameCameraCut = {
    {
      name = "evtSelectItemChange",
      keyField = "storeItemId"
    },
    {
      name = "evtStoreMandelPropItemClick",
      keyField = "id"
    },
    {
      name = "evtStoreRecommendItemClick",
      keyField = nil
    },
    {
      name = "evtStoreRecommendItemJumpClick",
      keyField = nil
    },
    {
      name = "evtStoreProductViewBundleItemClick",
      keyField = nil
    },
    {
      name = "evtStoreWeaponSkinItemClick",
      keyField = nil
    },
    {
      name = "evtStoreTimeLimitMarketItemClick",
      keyField = nil
    }
  }
  self._lastFSRCutKeyMap = {}
  for _, eventConf in ipairs(EventsThatNeedGameCameraCut) do
    local eventName = eventConf.name
    local keyField = eventConf.keyField
    local event = Module.Store.Config[eventName]
    if event == nil then
      logerror("StoreModule:OnInitModule eventName = ", eventName, " is nil")
    else
      self:AddLuaEvent(event, function(arg1)
        local curKey
        if keyField ~= nil then
          if type(arg1) == "table" then
            curKey = arg1[keyField]
          end
        else
          curKey = arg1
        end
        if curKey ~= nil and self._lastFSRCutKeyMap[eventName] == curKey then
          return
        end
        self._lastFSRCutKeyMap[eventName] = curKey
        InGameController:Get():GameCameraCutForFSR(nil, eventName)
      end)
    end
  end
end

-- Original source @StoreModule.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnStoreLotteryInfoUpdated]
StoreModule.OnStoreLotteryInfoUpdated = function(self, res)
  Module.Store.Field:SetLotteryData(res)
end

-- Original source @StoreModule.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnLobbyTopBarShow]
StoreModule.OnLobbyTopBarShow = function(self)
  Facade.SoundManager:StopUIAudioEvent(Module.Store:GetCurMandelMusicName())
  loginfo("StoreModule OnLobbyTopBarShow Facade.SoundManager:StopUIAudioEvent musicName = " .. Module.Store:GetCurMandelMusicName())
end

-- Original source @StoreModule.lua, lines 113-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnDestroyModule]
StoreModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @StoreModule.lua, lines 119-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnGameFlowChangeLeave]
StoreModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    StoreEventLogic.RemoveLobbyListeners()
  end
end

-- Original source @StoreModule.lua, lines 126-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnGameFlowChangeEnter]
StoreModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    StoreEventLogic.AddLobbyListeners()
  end
end

-- Original source @StoreModule.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnLoadingLogin2Frontend]
StoreModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  StoreLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @StoreModule.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnLoadingGame2Frontend]
StoreModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  StoreLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @StoreModule.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnLoadingFrontend2Game]
StoreModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  StoreLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @StoreModule.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowMainPanel]
StoreModule.ShowMainPanel = function(self, ...)
  return StoreLogic.ShowMainPanelProcess(...)
end

-- Original source @StoreModule.lua, lines 158-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowStoreRechargeMainPanle]
StoreModule.ShowStoreRechargeMainPanle = function(self, ...)
  if Server.MatchServer:GetIsMatching() or Server.MatchServer:GetIsWaitForGotoGame() then
    Module.CommonTips:ShowSimpleTip(Module.Match.Config.Loc.CantRechargeInMatching)
    return
  end
  local isOpen = Server.PayServer:IsEnable()
  if isOpen == false then
    Module.CommonTips:ShowSimpleTip(Module.Pay.Config.Loc.RechargeNotOpen)
    return
  end
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  if currentStackUI and currentStackUI.UINavID == UIName2ID.StoreRechargeMainPanle then
    return
  end
  if IsPS5Family() then
    local isPSShopEmpty = Server.PayServer:IsPS5ShopEmpty()
    if isPSShopEmpty then
      UDFMPlatformUtils.ShowStoreEmptyNotify()
      return
    end
  end
  return StoreLogic.ShowStoreRechargeMainPanle(...)
end

-- Original source @StoreModule.lua, lines 189-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowStoreRechargeCreatorPanel]
StoreModule.ShowStoreRechargeCreatorPanel = function(self, code)
  Facade.UIManager:AsyncShowUI(UIName2ID.StoreRechargeMainPanle, StoreLogic.OnMainPanelCreateFinished, nil)
  Facade.UIManager:AsyncShowUI(UIName2ID.PayCreatorCodeWindow, nil, nil, code)
end

-- Original source @StoreModule.lua, lines 197-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowStoreMandelOnlyPanle]
StoreModule.ShowStoreMandelOnlyPanle = function(self, ...)
  return StoreLogic.ShowStoreMandelOnlyPanle(...)
end

-- Original source @StoreModule.lua, lines 201-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:CloseMainPanel]
StoreModule.CloseMainPanel = function(self)
  return StoreLogic.CloseMainPanelProcess()
end

-- Original source @StoreModule.lua, lines 205-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowStoreProductPreview]
StoreModule.ShowStoreProductPreview = function(self, shopdata)
  if shopdata == nil then
    return
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.StoreProductPreview, nil, nil, shopdata)
end

-- Original source @StoreModule.lua, lines 214-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:Jump]
StoreModule.Jump = function(self)
  local openUINavIdList = {}
  Facade.UIManager:AsyncShowUI(UIName2ID.StoreMainPanel, StoreLogic.OnMainPanelCreateFinished)
  table.insert(openUINavIdList, UIName2ID.StoreMainPanel)
  return openUINavIdList
end

-- Original source @StoreModule.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowBuyLuckyCoinWindow]
StoreModule.ShowBuyLuckyCoinWindow = function(self, callback)
  Facade.UIManager:AsyncShowUI(UIName2ID.StoreBuyLuckyCoinWindow, nil, nil, callback)
end

-- Original source @StoreModule.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowBlindBoxDetailPage]
StoreModule.ShowBlindBoxDetailPage = function(self, itemStruct, bFromInventory)
  Facade.UIManager:AsyncShowUI(UIName2ID.StoreBlindBoxPage, nil, nil, itemStruct, bFromInventory)
end

-- Original source @StoreModule.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:LoadBlindboxPrizes]
StoreModule.LoadBlindboxPrizes = function(self, boxId, callbackIns, isAlpha)
  StorePrizeLogic.LoadBlindboxPrizes(boxId, callbackIns, isAlpha)
end

-- Original source @StoreModule.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:LoadBlindboxPrizesWithOtherInfo]
StoreModule.LoadBlindboxPrizesWithOtherInfo = function(self, boxId, callbackIns, isAlpha)
  StorePrizeLogic.LoadBlindboxPrizesWithOtherInfo(boxId, callbackIns, isAlpha)
end

-- Original source @StoreModule.lua, lines 240-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OpenStorePurchaseProps]
StoreModule.OpenStorePurchaseProps = function(self, propList, desc, defaultNum, maxNum, isPurchase, buyTips, fCallBack)
  local info = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleShop)
  if info and info.bIsUnlocked == false and info.unlocktips then
    Module.CommonTips:ShowSimpleTip(info.unlocktips)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.PurchasePropsPopWindow, nil, nil, propList, desc, defaultNum, maxNum, isPurchase, buyTips, fCallBack)
  end
end

-- Original source @StoreModule.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetStrLength]
StoreModule.GetStrLength = function(self, idx, history, info, strType)
  return StoreLogic.GetStrLength(idx, history, info, strType)
end

-- Original source @StoreModule.lua, lines 260-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:EnterSubLevel]
StoreModule.EnterSubLevel = function(self, itemId, subStageType, fAllLevelFinishCallback)
  loginfo("StoreModule:EnterSubLevel itemId = ", itemId, "subStageType = ", subStageType)
  StoreLogic.EnterSubLevel(itemId, subStageType, fAllLevelFinishCallback)
end

-- Original source @StoreModule.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetLotteryMusic]
StoreModule.GetLotteryMusic = function(self, lotteryId)
  return StoreLogic.GetLotteryMusic(lotteryId)
end

-- Original source @StoreModule.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetLotteryUIBackground]
StoreModule.SetLotteryUIBackground = function(self, lotteryId, uiIns, parentUISlot, uiTextureImage)
  return StoreLogic.SetLotteryUIBackground(lotteryId, uiIns, parentUISlot, uiTextureImage)
end

-- Original source @StoreModule.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetMandelDrawMediaBG]
StoreModule.SetMandelDrawMediaBG = function(self, lotteryId, mediaComponent)
  StoreLogic.SetMandelDrawMediaBG(lotteryId, mediaComponent)
end

-- Original source @StoreModule.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OpenStorePrizePopPanel]
StoreModule.OpenStorePrizePopPanel = function(fOnCreatePanelFunc, fOnClosePanelFunc, MandelId, isHideShowSwitchBox, inCustomRewardsLsit)
  StoreLogic.OpenStorePrizePopPanel(fOnCreatePanelFunc, fOnClosePanelFunc, MandelId, isHideShowSwitchBox, inCustomRewardsLsit)
end

-- Original source @StoreModule.lua, lines 292-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OpenStorePrizeOverviewPanel]
StoreModule.OpenStorePrizeOverviewPanel = function(fOnCreatePanelFunc, fOnClosePanelFunc, MandelId, isAlphaCard)
  local function onLoadedPrizeGroup(prizeGroup)
    local prizeGroup = prizeGroup or {}
    
    local allItem = {}
    for i, v in ipairs(prizeGroup) do
      local items = v.items
      if items and 0 < #items then
        for index, value in ipairs(items) do
          table.insert(allItem, value)
        end
      end
    end
    local customDatas = {}
    customDatas.heroId = 0
    customDatas.rewards = {}
    for idx, item in ipairs(allItem) do
      local storeItem = StoreLotteryProbDistributionItem:NewIns()
      storeItem.ID = item.id
      storeItem.SpecialItem = item.id
      storeItem.SortIndex = idx
      storeItem.RewardItem = tostring(item.id)
      storeItem.CustomId = MandelId
      storeItem.CustomItemBase = item
      table.insert(customDatas.rewards, storeItem)
    end
    Facade.UIManager:AsyncShowUI(UIName2ID.StaffLotteryPreview, nil, nil, nil, nil, customDatas, nil, isAlphaCard)
  end

  Module.Store:LoadBlindboxPrizes(MandelId, onLoadedPrizeGroup, isAlphaCard)
end

-- Original source @StoreModule.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OpenStoreMandelBuyKeysPanel]
StoreModule.OpenStoreMandelBuyKeysPanel = function(fOnPanelCreatedCallback, InSepcialItemBuyConf, inLotteryId, inMandelCount, inKeyCount, inDefaultBuyCount, fOnBuySuccessCallback)
  StoreLogic.OpenStoreMandelBuyKeysPanel(fOnPanelCreatedCallback, InSepcialItemBuyConf, inLotteryId, inMandelCount, inKeyCount, inDefaultBuyCount, fOnBuySuccessCallback)
end

-- Original source @StoreModule.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetCanPlayMusic]
StoreModule.GetCanPlayMusic = function(self)
  return self.Field:GetCanPlayMusic()
end

-- Original source @StoreModule.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetCanPlayMusic]
StoreModule.SetCanPlayMusic = function(self, canPlay)
  self.Field:SetCanPlayMusic(canPlay)
end

-- Original source @StoreModule.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetCanPlayLNMusic]
StoreModule.GetCanPlayLNMusic = function(self)
  return self.Field:GetCanPlayLNMusic()
end

-- Original source @StoreModule.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetCanPlayLNMusic]
StoreModule.SetCanPlayLNMusic = function(self, canPlay)
  self.Field:SetCanPlayLNMusic(canPlay)
end

-- Original source @StoreModule.lua, lines 354-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetReopenNMRulePop]
StoreModule.GetReopenNMRulePop = function(self)
  return self.Field:GetReopenNMRulePop()
end

-- Original source @StoreModule.lua, lines 359-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetReopenNMRulePop]
StoreModule.SetReopenNMRulePop = function(self, ReopenPop)
  self.Field:SetReopenNMRulePop(ReopenPop)
end

-- Original source @StoreModule.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetCurMusicName]
StoreModule.SetCurMusicName = function(self, musicName)
  self.Field:SetCurMusicName(musicName)
end

-- Original source @StoreModule.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetCurMusicName]
StoreModule.GetCurMusicName = function(self)
  return self.Field:GetCurMusicName()
end

-- Original source @StoreModule.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetCurMandelMusicName]
StoreModule.SetCurMandelMusicName = function(self, musicName)
  self.Field:SetCurMandelMusicName(musicName)
end

-- Original source @StoreModule.lua, lines 379-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetCurMandelMusicName]
StoreModule.GetCurMandelMusicName = function(self)
  return self.Field:GetCurMandelMusicName()
end

-- Original source @StoreModule.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SetIsToPricePool]
StoreModule.SetIsToPricePool = function(self, toPricePool)
  self.Field:SetIsToPricePool(toPricePool)
end

-- Original source @StoreModule.lua, lines 388-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:GetIsToPricePool]
StoreModule.GetIsToPricePool = function(self)
  return self.Field:GetIsToPricePool()
end

-- Original source @StoreModule.lua, lines 393-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:IsPaymentFlexibilityLimitByTypeList]
StoreModule.IsPaymentFlexibilityLimitByTypeList = function(self, tTypeList)
  return StoreLogic.IsPaymentFlexibilityLimitByTypeList(tTypeList)
end

-- Original source @StoreModule.lua, lines 397-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:IsPaymentFlexibilityLimitByType]
StoreModule.IsPaymentFlexibilityLimitByType = function(self, iType)
  return StoreLogic.IsPaymentFlexibilityLimitByType(iType)
end

-- Original source @StoreModule.lua, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:IsPaymentFlexibilityLimit]
StoreModule.IsPaymentFlexibilityLimit = function(self)
  return StoreLogic.IsPaymentFlexibilityLimit()
end

-- Original source @StoreModule.lua, lines 407-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:ShowPaymentFlexibilityLimitConfirmWindow]
StoreModule.ShowPaymentFlexibilityLimitConfirmWindow = function(self, level, solNum, solTotalNum, mpNum, mpTotalNum, cond)
  StoreLogic.ShowPaymentFlexibilityLimitConfirmWindow(level, solNum, solTotalNum, mpNum, mpTotalNum, cond)
end

-- Original source @StoreModule.lua, lines 412-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnEvtStoreFlexiblePaymentLimitRestoreNtf]
StoreModule.OnEvtStoreFlexiblePaymentLimitRestoreNtf = function(self)
  Module.CommonTips:ShowSimpleTip(Module.Store.Config.Loc.PaymentFlexibilityLimitRestore)
end

-- Original source @StoreModule.lua, lines 417-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OnFlexiblePaymentLimitRestoreAfterSettlement]
StoreModule.OnFlexiblePaymentLimitRestoreAfterSettlement = function(self)
  if Server.StoreServer:IsFlagNtfFlexiblePaymentLimitRestore() then
    self:OnEvtStoreFlexiblePaymentLimitRestoreNtf()
    Server.StoreServer:SetFlagNtfFlexiblePaymentLimitRestore(false)
  end
end

-- Original source @StoreModule.lua, lines 424-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:onEvtPayQueryMidasRiskInfoLimitRes]
StoreModule.onEvtPayQueryMidasRiskInfoLimitRes = function(self, res)
  if res.result ~= 0 or 0 >= res.level then
    logerror("[StoreModule] onEvtPayQueryMidasRiskInfoLimitRes", "result", res.result, "level", res.level)
    return
  end
  self:ShowPaymentFlexibilityLimitConfirmWindow(res.level, res.SOLMatchNum, res.SOLNeedNum, res.MPMatchNum, res.MPNeedNum, res.relation)
end

-- Original source @StoreModule.lua, lines 432-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:IsActivityMandelBrick]
StoreModule.IsActivityMandelBrick = function(self, id)
  return StoreLogic.IsActivityMandelBrick(id)
end

-- Original source @StoreModule.lua, lines 438-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OpenStaffLotteryPurchasePop]
StoreModule.OpenStaffLotteryPurchasePop = function(self, fOnCreatePanelFunc, lotteryKeyId, bNeedCount, lotteryId, lotteryRound, fOnBuySuccessCallback, fOnHideCallback)
  StoreLogic.StaffLotteryPurchasePop(fOnCreatePanelFunc, lotteryKeyId, bNeedCount, lotteryId, lotteryRound, fOnBuySuccessCallback, fOnHideCallback)
end

-- Original source @StoreModule.lua, lines 443-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:OpenStaffLotteryDownloadTipsPop]
StoreModule.OpenStaffLotteryDownloadTipsPop = function(self, fOnCreatePanelFunc, inLitePakName, bisAutoDownload, fOnClickSkipCallback, fOnCloseCallback)
  StoreLogic.OpenStaffLotteryDownloadTipsPop(fOnCreatePanelFunc, inLitePakName, bisAutoDownload, fOnClickSkipCallback, fOnCloseCallback)
end

-- Original source @StoreModule.lua, lines 447-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:HandleOnStoreMainPanelRefreshCurrencyState]
StoreModule.HandleOnStoreMainPanelRefreshCurrencyState = function(self, currencyID, inUIInstance)
  if not inUIInstance then
    logerror("[StoreModule] HandleOnStoreMainPanelRefreshCurrencyState inUIInstance is nil.")
    return
  end
  if currencyID == nil then
    Module.CommonBar:RefreshCurrencyTypeList({
      ECurrencyClientId.QuantumKey,
      ECurrencyClientId.MandelCoins,
      ECurrencyClientId.UnbindDiamond
    }, inUIInstance)
  else
    Module.CommonBar:RefreshCurrencyTypeList({
      currencyID,
      ECurrencyClientId.QuantumKey,
      ECurrencyClientId.MandelCoins,
      ECurrencyClientId.UnbindDiamond
    }, inUIInstance)
  end
end

-- Original source @StoreModule.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SortStoreItemsInPlace]
StoreModule.SortStoreItemsInPlace = function(self, itemsRef, itemSortIndex, bMallGift)
  StoreLogic.SortStoreItemsInPlace(itemsRef, itemSortIndex, bMallGift)
end

-- Original source @StoreModule.lua, lines 465-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:SortStoreDataInPlace]
StoreModule.SortStoreDataInPlace = function(self, storeDataRef, bMallGift)
  self:SortStoreItemsInPlace(storeDataRef.BundleItems, storeDataRef.ItemsSortIndex, bMallGift)
end

-- Original source @StoreModule.lua, lines 470-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreModule][string:CreatePendantCollectionCommonVideoListViewParam]
StoreModule.CreatePendantCollectionCommonVideoListViewParam = function(id)
  local paramArray = {}
  local seasonId, pendantSuitRow, suit_id, mandelBrickID
  local isMandelBrickId = StoreLogic.IsActivityMandelBrick(id)
  local isPendantId = false
  if isMandelBrickId then
    mandelBrickID = id
  else
    isPendantId = WeaponAssemblyTool.IsPendantPart(id)
    if isPendantId then
      local quanlity = ItemHelperTool.GetQualityTypeById(id)
      local isHighLevel = quanlity == 5 or quanlity == 6
      local isActivityMandelPendant = false
      local pendantDataRow = CollectionLogic.GetPendantDataRow(id)
      if pendantDataRow then
        isActivityMandelPendant = pendantDataRow.MandelBrickID and pendantDataRow.MandelBrickID > 0
      end
      if not isHighLevel or not isActivityMandelPendant then
        return nil
      end
      mandelBrickID = WeaponHelperTool.GetPendantMandelBrickID(id)
    else
      logerror("[jobsjunlin][StoreModul.CreatePendantCollectionCommonVideoListViewParam]  id is neither MandelBrickID nor PendantID. id = " .. tostring(id))
      return nil
    end
  end

  local function fillGodEffectRowFunc(paramArray, seasonId)
    pendantSuitRow = Module.Collection.Config.MysticalPendantSuitConfig[seasonId]
    if not pendantSuitRow then
      logerror("[jobsjunlin][CollectionHangingDetailPage.CreatePendantCollectionCommonVideoListViewParam] pendantSuitRow invalid, seasonId = " .. tostring(seasonId))
      return
    end
    local suitId = pendantSuitRow.SuitId
    local param = {}
    param.VideosName = pendantSuitRow.SuitEffectName
    param.VideosDesc = pendantSuitRow.SuitEffectDes
    param.VideosPath = pendantSuitRow.VideosPath
    param.BottomInfo = {}
    
    function param.BottomInfo.BtnCallback(viewWidget)
      local hasNewActive = Server.CollectionServer:GetNewPendantSuitActive(suitId)
      if hasNewActive then
        local function FOnManualActivateSuit(res)
          if res.result == 0 then
            if isvalid(viewWidget) then
              viewWidget:RefreshBottom()
            end
            Module.Collection.Config.Events.evtHangingSuitActived:Invoke()
          end
          loginfo("FOnManualActivateSuit res.result = ", res.result)
        end
        
        local req = pb.CSCollectionMysticalPendantActiveReq:New()
        req.suit_ids = {suitId}
        req:Request(FOnManualActivateSuit)
      else
        local suitData = Server.CollectionServer:GetPendantSuitDataBySeasonID(seasonId)
        local actived = suitData and suitData.actived or false
        if not actived then
          Module.CommonTips:ShowSimpleTip(Module.Store.Config.Loc.PendantActiveSuitEffctFailTips)
        end
      end
    end
    
    function param.BottomInfo.BtnEnableFunc()
      local hasNewActive = Server.CollectionServer:GetNewPendantSuitActive(suitId)
      return hasNewActive
    end
    
    function param.BottomInfo.BtnTextFunc()
      local suitData = Server.CollectionServer:GetPendantSuitDataBySeasonID(seasonId)
      local actived = suitData and suitData.actived or false
      if actived then
        return Module.Store.Config.Loc.PendantUnlocked
      else
        return Module.Store.Config.Loc.PendantUnlockEeffct
      end
    end
    
    param.BottomInfo.BtnReddotInfo = {}
    param.BottomInfo.BtnReddotInfo.Key = string.format("NewCollectionPendantActive_%s", suitId)
    param.BottomInfo.BtnReddotInfo.OBType = EReddotTrieObserverType.Collection
    local itemList = {}
    for index, itemId in ipairs(pendantSuitRow and pendantSuitRow.PendantIdsClient or {}) do
      local isOwned = Server.CollectionServer:IsOwnedHanging(itemId)
      local itemBase
      if isOwned then
        local pendantList = CollectionLogic.GetMysticalPendantInstanceListById(itemId)
        local defaultOwnedPendant = pendantList and pendantList[1] or nil
        if defaultOwnedPendant then
          itemBase = defaultOwnedPendant
        else
          logwarning("[jobsjunlin][StoreModul.CreatePendantCollectionCommonVideoListViewParam]  defaultOwnedPendant is nil. id = " .. tostring(id))
          itemBase = ItemBase:New(itemId)
        end
        itemBase.IsUnlocked = true
      else
        itemBase = ItemBase:New(itemId)
      end
      table.insert(itemList, itemBase)
    end
    param.BottomInfo.ItemList = itemList
    table.insert(paramArray, param)
  end

  local function fillPendantRowFunc(paramArray, godPendantIds)
    for index, pendantId in ipairs(godPendantIds) do
      local pendantDataRow = CollectionLogic.GetPendantDataRow(pendantId)
      if pendantDataRow then
        local param = {}
        param.VideosName = pendantDataRow.VideosName[1]
        param.VideosDesc = pendantDataRow.VideosDes[1]
        param.VideosPath = pendantDataRow.VideosPath[1]
        table.insert(paramArray, param)
      else
        logerror("[jobsjunlin][CollectionHangingDetailPage.CreatePendantCollectionCommonVideoListViewParam] pendantDataRow invalid, pendantId = " .. tostring(pendantId))
      end
    end
  end

  local function fillFPendantCabinetFunc(paramArray, seasonId)
    local cabinetShelfDataTable = Facade.TableManager:GetTable("CabinetShelfDataTable")
    if not cabinetShelfDataTable or not cabinetShelfDataTable[seasonId] then
      logerror("[jobsjunlin][StoreModul.CreatePendantCollectionCommonVideoListViewParam]  cabinetShelfDataTable is nil seasonid = " .. tostring(seasonId))
      return
    end
    local cabinetShelfData = cabinetShelfDataTable[seasonId]
    local param = {}
    param.VideosName = Module.Store.Config.Loc.PendantCabinetTitle
    param.VideosDesc = Module.Store.Config.Loc.PendantCabinetDesc
    param.VideosCDNImage = cabinetShelfData.ThemeCDNImg
    param.BottomInfo = {}
    
    function param.BottomInfo.BtnCallback(viewWidget)
      Module.Collection:ShowPendandCabinetPage()
    end
    
    function param.BottomInfo.BtnEnableFunc()
      return true
    end
    
    function param.BottomInfo.BtnTextFunc()
      return Module.Store.Config.Loc.GotoPendantCabinet
    end
    
    local itemList = {}
    local pendantIds = {}
    for _, v in pairs(cabinetShelfData.SpecificFigureIDsMap) do
      table.insert(pendantIds, v)
    end
    for index, itemId in ipairs(pendantIds) do
      local isOwned = Server.CollectionServer:IsOwnedHanging(itemId)
      local itemBase
      if isOwned then
        local pendantList = CollectionLogic.GetMysticalPendantInstanceListById(itemId)
        local defaultOwnedPendant = pendantList and pendantList[1] or nil
        if defaultOwnedPendant then
          itemBase = defaultOwnedPendant
        else
          logwarning("[jobsjunlin][StoreModul.CreatePendantCollectionCommonVideoListViewParam]  defaultOwnedPendant is nil. id = " .. tostring(id))
          itemBase = ItemBase:New(itemId)
        end
        itemBase.IsUnlocked = true
      else
        itemBase = ItemBase:New(itemId)
      end
      table.insert(itemList, itemBase)
    end
    param.BottomInfo.ItemList = itemList
    table.insert(paramArray, param)
  end

  seasonId = Server.StoreServer:GetSeasonByMandelID(mandelBrickID)
  if isMandelBrickId then
    pendantSuitRow = Module.Collection.Config.MysticalPendantSuitConfig[seasonId]
    if not pendantSuitRow then
      logerror("[jobsjunlin][StoreModul.CreatePendantCollectionCommonVideoListViewParam]  pendantSuitRow is nil. id = " .. tostring(id) .. ", seasonId = " .. tostring(seasonId))
      return nil
    end
    local godPendantIds = WeaponHelperTool.GetGodPendantListBySeasonId(seasonId)
    fillGodEffectRowFunc(paramArray, seasonId)
    fillPendantRowFunc(paramArray, godPendantIds)
    fillFPendantCabinetFunc(paramArray, seasonId)
  elseif isPendantId then
    local isGodPendant = ItemHelperTool.GetQualityTypeById(id) == 6
    if isGodPendant then
      fillPendantRowFunc(paramArray, {id})
    else
      fillGodEffectRowFunc(paramArray, seasonId)
    end
    fillFPendantCabinetFunc(paramArray, seasonId)
  end
  local videoNames = {}
  local videoDescs = {}
  local videoPaths = {}
  local bottomInfos = {}
  local videoCDNImages = {}
  for _, param in pairs(paramArray) do
    table.insert(videoNames, param.VideosName or "None")
    table.insert(videoDescs, param.VideosDesc or "None")
    table.insert(videoPaths, param.VideosPath or "None")
    table.insert(bottomInfos, param.BottomInfo or {})
    table.insert(videoCDNImages, param.VideosCDNImage or "None")
  end
  return table.pack(videoNames, videoDescs, videoPaths, bottomInfos, videoCDNImages)
end

return StoreModule
