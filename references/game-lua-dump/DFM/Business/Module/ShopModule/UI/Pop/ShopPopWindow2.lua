-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2
-- Debug sources: @ShopPopWindow2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPopWindow2 = {}

-- Original source @ShopPopWindow2.lua, lines 23-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:Ctor]
ShopPopWindow2.Ctor = function(self)
  self._wtCommonPopWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWindow:BindCloseCallBack(fCallbackIns)
  if IsHD() then
    self._wtCommonPopWindow:OverrideGamepadSetting("Common_ButtonLeft", nil, WidgetUtil.EUINavDynamicType.Default)
    self._wtDFScrollBox = self:Wnd("DFScrollBox_92", UIWidgetBase)
  end
  local dfCommonButtons = self._wtCommonPopWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.Shop.Config.Loc.TabExchange,
      fClickCallback = self.OnPCConfirmBtnClicked,
      caller = self,
      bNeedClose = false
    }
  })
  self._wtConfirmBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
  self._wtConfirmBtn:Event("OnDeClicked", self.OnConfirmBtnDeclicked, self)
  self._wtExchangeTitle = self:Wnd("DFTextBlock_283", UIWidgetBase)
  self._wtExchangeTitle:Collapsed()
  self._wtPurchaseTitle = self:Wnd("DFTextBlock", UIWidgetBase)
  self._wtPurchaseTitle:Collapsed()
  self._wtEexchangeContent = self:Wnd("DFVerticalBox_73", UIWidgetBase)
end

-- Original source @ShopPopWindow2.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnShowBegin]
ShopPopWindow2.OnShowBegin = function(self)
  self:AddLuaEvent(Module.Shop.Config.evtCheckShopPopItem, self._OnCheckShopPopItem, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self.OnStackViewChange, self)
  self:SetConfirmBtnState()
end

-- Original source @ShopPopWindow2.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnHideBegin]
ShopPopWindow2.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.Shop.Config.evtCheckShopPopItem, self._OnCheckShopPopItem)
  self:RemoveLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self.OnStackViewChange)
  Module.ItemDetail:CloseAllPopUI()
  self:DisableNavGroup()
end

-- Original source @ShopPopWindow2.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnClose]
ShopPopWindow2.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtEexchangeContent)
  loginfo("ShopPopWindow:OnClose")
end

-- Original source @ShopPopWindow2.lua, lines 68-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnInitExtraData]
ShopPopWindow2.OnInitExtraData = function(self, itemDataList, fExchangeFinished, entranceType)
  self.originItemDataList = itemDataList
  self.fExchangeFinished = fExchangeFinished
  self.entranceType = entranceType
  if itemDataList and 1 < #itemDataList then
    self._exchangeType = ExchangeType.MultiItem
  else
    self._exchangeType = ExchangeType.SingleItem
  end
  self:ProcessItemDataList(self.originItemDataList)
end

-- Original source @ShopPopWindow2.lua, lines 80-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:_InitialzeGamepadFeature]
ShopPopWindow2.InitialzeGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtConfirmBtn then
    local validate = {
      flags = EDisplayInputActionValidateFlag.Custom,
      owner = self._wtConfirmBtn,
      fCustom = function(btn)
        if self.quickFillHandle then
          return false
        else
          return true
        end
      end
    }
    self:AddInputActionBinding("Common_ButtonLeft", EInputEvent.IE_Pressed, self._OnConfirmBtnClicked, self, EDisplayInputActionPriority.UI_Pop, validate)
  end
  if not self.navGroup then
    self.navGroup = WidgetUtil.RegisterNavigationGroup(self._wtEexchangeContent, self, "Hittest")
    if self.navGroup and self.subItemWidgets then
      for _, widget in ipairs(self.subItemWidgets) do
        self.navGroup:AddNavWidgetToArray(widget)
      end
    end
  end
  if not self._wtNavGroup and self._wtDFScrollBox then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtDFScrollBox, self, "Hittest")
    self._wtNavGroup:SetScrollRecipient(self._wtDFScrollBox)
    self._wtNavGroup:AddNavWidgetToArray(self._wtDFScrollBox)
    self._wtNavGroup:MarkIsStackControlGroup()
    WidgetUtil.BuildGroupTree(self._wtDFScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
  end
end

-- Original source @ShopPopWindow2.lua, lines 117-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:ProcessItemDataList]
ShopPopWindow2.ProcessItemDataList = function(self, itemDataList)
  self.itemIdList = {}
  self.mapItemId2SItemInfoList = {}
  local mainItemId
  local costItemIdList = {}
  local bNewFetch = false
  if itemDataList then
    if #itemDataList == 1 and self.entranceType ~= LogAnalysisTool.EMallExtranceType.Auction then
      mainItemId = itemDataList[1].id
      bNewFetch = true
    end
    for _, itemData in pairs(itemDataList) do
      if itemData.id and itemData.num > 0 then
        local shopItemList = Server.ShopServer:GetShopItemListById(itemData.id, function(shopItem)
          if shopItem:GetExchangeType() == EShopOptType.Exchange then
            return true
          end
          return false
        end)
        if shopItemList and 0 < #shopItemList then
          for _, shopItem in pairs(shopItemList) do
            local sItemInfo = {
              shopItem = shopItem,
              targetNum = math.min(math.ceil(itemData.num / shopItem.tradeContentCount), shopItem:GetOnSellNum()),
              isUnlocked = shopItem:GetIsUnlock(),
              isSufficient = shopItem:GetIsSufficient(),
              auctionResourceEnough = false,
              costItemPrice = 0,
              auctionMainItemEnough = false,
              shopItemAuctionPrice = 0,
              isSelected = false,
              targetSlotType = itemData.targetSlotType
            }
            self.mapItemId2SItemInfoList[itemData.id] = setdefault(self.mapItemId2SItemInfoList[itemData.id], {})
            table.insert(self.mapItemId2SItemInfoList[itemData.id], sItemInfo)
          end
          table.insert(self.itemIdList, itemData.id)
        end
      end
    end
  end
  local forceBuyChannel = Server.ComparePriceServer:GetForceBuyChannel()
  local bForceMall_Channel = forceBuyChannel == CheapBuyChannel.Channel_Mall
  local auctionItemIdList = {}
  for itemId, sItemInfoList in pairs(self.mapItemId2SItemInfoList) do
    for _, sItemInfo in pairs(sItemInfoList) do
      local shopItem = sItemInfo.shopItem
      local presetId = ShopLogic.GetPresetId(shopItem.item.id)
      if table.keyof(auctionItemIdList, presetId) == 0 then
        table.insert(auctionItemIdList, presetId)
      end
      for _, idNumInfo in pairs(shopItem:GetCostList()) do
        local costItemPresetId = ShopLogic.GetPresetId(idNumInfo.itemId)
        if table.keyof(auctionItemIdList, costItemPresetId) == 0 then
          table.insert(auctionItemIdList, costItemPresetId)
        end
        if bNewFetch and table.keyof(costItemIdList, costItemPresetId) == 0 then
          table.insert(costItemIdList, costItemPresetId)
        end
      end
    end
  end
  local allSaleInfos = {}
  local fFetchCallback = CreateCallBack(function(self, saleInfos)
    if saleInfos then
      for key, value in pairs(saleInfos) do
        allSaleInfos[key] = value
      end
    end
    for itemId, sItemInfoList in pairs(self.mapItemId2SItemInfoList) do
      for _, sItemInfo in pairs(sItemInfoList) do
        if sItemInfo.isUnlocked and sItemInfo.isSufficient then
          local shopItem = sItemInfo.shopItem
          if shopItem then
            local shopItemAuctionPrice = 0
            local presetId = ShopLogic.GetPresetId(shopItem.item.id)
            local saleInfo = Server.AuctionServer:GetPropSaleInfo(presetId, nil, allSaleInfos)
            shopItemAuctionPrice = math.floor(Server.AuctionServer:GetSalePriceForShop(presetId, sItemInfo.targetNum * shopItem.tradeContentCount, saleInfo))
            if shopItemAuctionPrice == 0 or bForceMall_Channel then
              sItemInfo.auctionMainItemEnough = false
            else
              sItemInfo.shopItemAuctionPrice = shopItemAuctionPrice
              sItemInfo.auctionMainItemEnough = true
            end
            local costItemPrice = 0
            for _, idNumInfo in pairs(shopItem:GetCostList()) do
              local costItemAuctionPrice = 0
              local saleInfo = Server.AuctionServer:GetPropSaleInfo(idNumInfo.itemId, nil, allSaleInfos)
              costItemAuctionPrice = Server.AuctionServer:GetSalePriceForShop(idNumInfo.itemId, idNumInfo.num * sItemInfo.targetNum, saleInfo)
              if costItemAuctionPrice == 0 or bForceMall_Channel then
                sItemInfo.auctionResourceEnough = false
              else
                sItemInfo.auctionResourceEnough = true
                costItemPrice = costItemPrice + costItemAuctionPrice
              end
            end
            if sItemInfo.auctionResourceEnough then
              sItemInfo.costItemPrice = math.floor(costItemPrice)
            end
          end
        end
      end
      table.sort(sItemInfoList, self.fSortSItemInfoList)
    end
    self:AddItemTitle()
    self:InitSelectedSItems()
    self:FreshView()
  end, self)
  if bNewFetch then
    local function fFetchCostCallback(saleInfos)
      if saleInfos then
        for key, value in pairs(saleInfos) do
          allSaleInfos[key] = value
        end
      end
      if mainItemId then
        Server.AuctionServer:DoBatchFetchSaleList({mainItemId}, fFetchCallback)
        logerror("热更ShopPopWindow:ProcessItemDataList second Fetch main", unpack({mainItemId}))
      end
    end
    
    Server.AuctionServer:DoBatchFetchSaleList(costItemIdList, fFetchCostCallback)
    logerror("热更ShopPopWindow:ProcessItemDataList first Fetch Costs", unpack(costItemIdList))
  else
    Server.AuctionServer:DoBatchFetchSaleList(auctionItemIdList, fFetchCallback)
  end
end

-- Original source @ShopPopWindow2.lua, lines 257-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:AddItemTitle]
ShopPopWindow2.AddItemTitle = function(self)
  if self.mapItemId2SItemInfoList then
    for _, sItemInfoList in pairs(self.mapItemId2SItemInfoList) do
      if sItemInfoList and 0 < #sItemInfoList then
        if self._exchangeType == ExchangeType.SingleItem then
          if 1 < #sItemInfoList then
            for _, sItemInfo in pairs(sItemInfoList) do
              local merchantId = sItemInfo.shopItem.merchantId
              if merchantId then
                local sectorInfo = ShopSectorLogic.GetSectorInfoByMid(merchantId)
                local sectorName = sectorInfo.TraderSectorTypeName
                local labelName = ""
                local sortLabelNo1DataList = Module.Shop.Field:GetSortLabelNo1DataListByMid(merchantId)
                if sortLabelNo1DataList then
                  for _, sortLabelNo1Data in pairs(sortLabelNo1DataList) do
                    if sortLabelNo1Data.mainId == sItemInfo.shopItem.labelNo1 then
                      labelName = sortLabelNo1Data.mainName or ""
                      break
                    end
                  end
                end
                sItemInfo.title = sectorName .. "-" .. labelName
              end
            end
          end
        else
          sItemInfoList[1].title = sItemInfoList[1].shopItem.item.name
        end
      end
    end
  end
end

-- Original source @ShopPopWindow2.lua, lines 293-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:InitSelectedSItems]
ShopPopWindow2.InitSelectedSItems = function(self)
  self.curSelectedSItemInfoList = {}
  if self.mapItemId2SItemInfoList then
    for _, sItemInfoList in pairs(self.mapItemId2SItemInfoList) do
      if sItemInfoList and 0 < #sItemInfoList then
        local validSItemInfo
        if self._exchangeType == ExchangeType.SingleItem then
          validSItemInfo = sItemInfoList[1]
          if 1 < #sItemInfoList then
            for idx, sItemInfo in pairs(sItemInfoList) do
              sItemInfo.bNeedCheckBox = true
            end
          else
            sItemInfoList[1].bNeedCheckBox = false
          end
        elseif self._exchangeType == ExchangeType.MultiItem then
          validSItemInfo = nil
          for idx, sItemInfo in pairs(sItemInfoList) do
            sItemInfo.bNeedCheckBox = true
            if sItemInfo.shopItem:GetIsUnlock() and sItemInfo.shopItem:GetIsSufficient() and validSItemInfo == nil then
              validSItemInfo = sItemInfo
            end
          end
        end
        if validSItemInfo then
          validSItemInfo.isSelected = true
          table.insert(self.curSelectedSItemInfoList, validSItemInfo)
        end
      end
    end
  end
end

-- Original source @ShopPopWindow2.lua, lines 326-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:fSortSItemInfoList]
ShopPopWindow2.fSortSItemInfoList = function(LSItemInfo, RSItemInfo)
  if LSItemInfo.costItemPrice ~= 0 and RSItemInfo.costItemPrice ~= 0 and LSItemInfo.costItemPrice < RSItemInfo.costItemPrice then
    return true
  end
  if LSItemInfo.isUnlocked and not RSItemInfo.isUnlocked then
    return true
  end
  if LSItemInfo.isSufficient and not RSItemInfo.isSufficient then
    return true
  end
  if LSItemInfo.auctionResourceEnough and not RSItemInfo.auctionResourceEnough then
    return true
  end
  if LSItemInfo.costItemPrice and not RSItemInfo.costItemPrice then
    return true
  end
end

-- Original source @ShopPopWindow2.lua, lines 353-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:FreshView]
ShopPopWindow2.FreshView = function(self)
  self.subItemWidgets = {}
  local weakNewShopPopItemTemp = Facade.UIManager:RemoveSubUIByParent(self, self._wtEexchangeContent)
  if self.itemIdList then
    for _, itemId in pairs(self.itemIdList) do
      local sItemInfoList = self.mapItemId2SItemInfoList[itemId]
      if sItemInfoList and 0 < #sItemInfoList then
        for idx, sItemInfo in ipairs(sItemInfoList) do
          local weakNewShopPopItemTemp = Facade.UIManager:AddSubUI(self, UIName2ID.ShopPopItem, self._wtEexchangeContent, nil, sItemInfo)
          local subItem = getfromweak(weakNewShopPopItemTemp)
          if subItem and subItem._wtCheckBox then
            table.insert(self.subItemWidgets, subItem)
            if idx == 1 and UGPInputHelper.GetCurrentInputType(GetGameInstance()) == EGPInputType.Gamepad then
              WidgetUtil.SetUserFocusToWidget(subItem._wtCheckBox, true)
            end
          end
        end
      end
    end
  end
  self:SetConfirmBtnState()
  self:_InitialzeGamepadFeature()
end

-- Original source @ShopPopWindow2.lua, lines 377-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:SetConfirmBtnState]
ShopPopWindow2.SetConfirmBtnState = function(self)
  if self.curSelectedSItemInfoList and #self.curSelectedSItemInfoList > 0 then
    for _, sItemInfo in pairs(self.curSelectedSItemInfoList) do
      if not sItemInfo.shopItem:GetIsUnlock() or not sItemInfo.shopItem:GetIsSufficient() then
        self._wtConfirmBtn:SetIsEnabledStyle(false)
        return
      end
    end
    self._wtConfirmBtn:SetIsEnabledStyle(true)
  else
    self._wtConfirmBtn:SetIsEnabledStyle(false)
  end
end

-- Original source @ShopPopWindow2.lua, lines 391-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:_OnCheckShopPopItem]
ShopPopWindow2.OnCheckShopPopItem = function(self, sItemInfo, bChecked)
  if bChecked then
    if table.keyof(self.curSelectedSItemInfoList, sItemInfo) == 0 then
      table.insert(self.curSelectedSItemInfoList, sItemInfo)
    end
  elseif table.keyof(self.curSelectedSItemInfoList, sItemInfo) ~= 0 then
    table.removebyvalue(self.curSelectedSItemInfoList, sItemInfo)
  end
  self:SetConfirmBtnState()
end

-- Original source @ShopPopWindow2.lua, lines 405-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnStackViewChange]
ShopPopWindow2.OnStackViewChange = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ShopPopWindow2.lua, lines 409-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnPCConfirmBtnClicked]
ShopPopWindow2.OnPCConfirmBtnClicked = function(self)
  if WidgetUtil.IsGamepad() then
    return
  end
  self:_OnConfirmBtnClicked()
end

-- Original source @ShopPopWindow2.lua, lines 417-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:_OnConfirmBtnClicked]
ShopPopWindow2.OnConfirmBtnClicked = function(self, bNeedShowCompleteWindow)
  loginfo("ShopPopWindow:_OnConfirmBtnClicked")
  bNeedShowCompleteWindow = setdefault(bNeedShowCompleteWindow, true)
  local validShopItemInfoList = {}
  local mapItemId2NeedNum = {}
  local costItemIdlist = {}
  if self.curSelectedSItemInfoList then
    for _, sItemInfo in pairs(self.curSelectedSItemInfoList) do
      if sItemInfo.shopItem:GetIsUnlock() and sItemInfo.shopItem:GetIsSufficient() then
        table.insert(validShopItemInfoList, {
          shopItem = sItemInfo.shopItem,
          curBuyNum = sItemInfo.targetNum,
          targetSlotType = sItemInfo.targetSlotType
        })
        if not sItemInfo.shopItem:GetIsCostEnough(sItemInfo.targetNum) then
          local costItemIdList = sItemInfo.shopItem:GetCostItemIdList()
          local mapCostItemId2NeedNum = sItemInfo.shopItem:GetItemCostNotEnoughList(sItemInfo.targetNum)
          for _, itemId in ipairs(costItemIdList) do
            local num = mapCostItemId2NeedNum[itemId] or 0
            if 0 < num then
              if mapItemId2NeedNum[itemId] then
                mapItemId2NeedNum[itemId] = mapItemId2NeedNum[itemId] + num
              else
                mapItemId2NeedNum[itemId] = num
                table.insert(costItemIdlist, itemId)
              end
            end
          end
        end
      end
    end
  end
  if mapItemId2NeedNum and next(mapItemId2NeedNum) then
    local exchangeCompleteCheapItemList = {}
    for _, itemId in ipairs(costItemIdlist) do
      local needNum = mapItemId2NeedNum[itemId]
      local cheapBuyItem = {
        id = itemId,
        num = needNum,
        targetSlotType = ESlotType.None
      }
      table.insert(exchangeCompleteCheapItemList, cheapBuyItem)
    end
    if bNeedShowCompleteWindow then
      self:ShowBatchExchangeFPWindow(exchangeCompleteCheapItemList)
    end
    loginfo("ShopPopWindow:_OnConfirmBtnClicked bNeedShowCompleteWindow=", bNeedShowCompleteWindow)
  else
    local fCallbackIns = CreateCallBack(function(self, multiPropMsg)
      local isFullySucceed = self:CheckIsTotalSucceed(multiPropMsg)
      if self.fExchangeFinished then
        self.fExchangeFinished(isFullySucceed, multiPropMsg)
      end
      Facade.UIManager:CloseUI(self)
    end, self)
    local bEnough = ExchangeLogic.CheckEnoughExchangeMultiProp(validShopItemInfoList)
    if bEnough then
      ExchangeLogic.DoExchangeMultiPropProcess(validShopItemInfoList, fCallbackIns, self.entranceType, false)
    else
      Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotEnoughCostItemTip)
    end
    loginfo("ShopPopWindow:_OnConfirmBtnClicked bEnough=", bEnough)
  end
end

-- Original source @ShopPopWindow2.lua, lines 487-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:ShowBatchExchangeFPWindow]
ShopPopWindow2.ShowBatchExchangeFPWindow = function(self, exchangeCompleteCheapItemList)
  local fOnConfirmBtnClick = CreateCallBack(function(self, confirmFluctuationList)
    local fCheapBuyBatchCallBack = CreateCallBack(function(self)
      if self.quickFillHandle then
        Facade.UIManager:CloseUIByHandle(self.quickFillHandle)
        self.quickFillHandle = nil
      end
      self:_OnConfirmBtnClicked(false)
    end, self)
    Module.ComparePrice:DoCheapBuyBatch(confirmFluctuationList, CSCheapBuyScene.CheapBuyScene_Mall, fCheapBuyBatchCallBack)
  end, self)
  local fOnCloseCallback = CreateCallBack(function(self, bConfirm)
    self.quickFillHandle = nil
  end, self)
  if self.quickFillHandle then
    Facade.UIManager:CloseUIByHandle(self.quickFillHandle)
    self.quickFillHandle = nil
  end
  self.quickFillHandle = Module.ComparePrice:ShowShopFluctuationPopWin(exchangeCompleteCheapItemList, fOnConfirmBtnClick, fOnCloseCallback)
  loginfo("ShopPopWindow:ShowBatchExchangeFPWindow ShowShopFluctuationPopWin")
end

-- Original source @ShopPopWindow2.lua, lines 512-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnConfirmBtnDeclicked]
ShopPopWindow2.OnConfirmBtnDeclicked = function(self)
  if self.curSelectedSItemInfoList and #self.curSelectedSItemInfoList > 0 then
    for _, sItemInfo in pairs(self.curSelectedSItemInfoList) do
      if not sItemInfo.shopItem:GetIsUnlock() then
        Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.LockExchangeTip)
        return
      end
      if not sItemInfo.shopItem:GetIsSufficient() then
        Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NotSufficientTip)
      end
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.NoSelectedSItemTip)
  end
end

-- Original source @ShopPopWindow2.lua, lines 528-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:CheckIsTotalSucceed]
ShopPopWindow2.CheckIsTotalSucceed = function(self, multiPropMsg)
  if multiPropMsg then
    if multiPropMsg.result ~= 0 then
      return false
    end
    if multiPropMsg.shopItemBuyInfoList and self.originItemDataList then
      for _, originItemData in pairs(self.originItemDataList) do
        local curItemDataBuySucceed = false
        for _, shopItemBuyInfo in pairs(multiPropMsg.shopItemBuyInfoList) do
          local itemData = self:FindItemDataById(originItemData.id)
          if itemData then
            local needBuyNum = itemData.num
            if shopItemBuyInfo and shopItemBuyInfo.shopItem.item.id == originItemData.id and shopItemBuyInfo.curBuyNum == needBuyNum and shopItemBuyInfo.targetSlotType == originItemData.targetSlotType then
              curItemDataBuySucceed = true
            end
          end
        end
        if not curItemDataBuySucceed then
          return false
        end
      end
    end
  end
  return true
end

-- Original source @ShopPopWindow2.lua, lines 552-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:FindItemDataById]
ShopPopWindow2.FindItemDataById = function(self, itemId)
  if self.originItemDataList then
    for _, itemData in pairs(self.originItemDataList) do
      if itemData.id == itemId then
        return itemData
      end
    end
  end
  return {}
end

-- Original source @ShopPopWindow2.lua, lines 563-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:OnNavBack]
ShopPopWindow2.OnNavBack = function(self)
  self:_OnCloseBtnClicked()
  return true
end

-- Original source @ShopPopWindow2.lua, lines 573-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopWindow2][string:DisableNavGroup]
ShopPopWindow2.DisableNavGroup = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.RemoveNavigationGroup(self)
  self.navGroup = nil
  self._wtNavGroup = nil
end

return ShopPopWindow2
