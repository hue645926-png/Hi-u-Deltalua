-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent
-- Debug sources: @ShopMerchantContent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMerchantContent = {}

-- Original source @ShopMerchantContent.lua, lines 22-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:Ctor]
ShopMerchantContent.Ctor = function(self)
  self.slateColorSelect = FSlateColor(self.BP_ExchangeAbleSelectColor)
  self.slateColorUnselect = FSlateColor(self.BP_ExchangeAbleUnselectColor)
  self.slateColorDisableStr = "LightNegative_Shadow"
  self._wtScrollGridShopItems = UIUtil.WndScrollGridBox(self, "ScrollGridBox_shop", self.OnGetItemCount, self.OnProcessItemWidget, self.OnItemsUpdateFinished)
  self._wtScrollGridShopItems.OnScrollEnd:Add(self._OnScrollToEnd, self)
  self._wtScrollGridShopItems:Event("OnScrolling", self.OnScrollBoxScrolled, self)
  self._curSelectedIndex = -1
  self._isNew = true
  self._itemAnimHandlers = {}
  self._showAnimFinishList = setmetatable({}, weakmeta_key)
  self._mapItemWidgetToShopItem = setmetatable({}, weakmeta_key)
  self._mapTopRightItemToItemWidget = setmetatable({}, weakmeta_value)
  self._mapitemWidget2MiniTempInstancId = setmetatable({}, weakmeta_key)
end

-- Original source @ShopMerchantContent.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnInitExtraData]
ShopMerchantContent.OnInitExtraData = function(self, curMixShopItems)
  self.curMixShopItems = {}
  self._isNew = true
  if curMixShopItems then
    self:RefreshWithMixShopItems(curMixShopItems)
  end
end

-- Original source @ShopMerchantContent.lua, lines 48-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnOpen]
ShopMerchantContent.OnOpen = function(self)
  loginfo("ShopMerchantContent:OnOpen()")
  if DFHD_LUA == 1 then
    self._wtScrollGridShopItems:SetCppValue("ItemFixedSize", self.BP_V2dItemSizePC)
  else
    self._wtScrollGridShopItems:SetCppValue("ItemFixedSize", self.BP_V2dItemSizeM)
  end
  self:AddShutDownListeners()
end

-- Original source @ShopMerchantContent.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnShow]
ShopMerchantContent.OnShow = function(self)
  self._scrollStopHandle = UIUtil.AddScrollBoxClickStopScroll(self._wtScrollGridShopItems, self)
  if not self._bRefreshFinished then
    LuaTickController:Get():RegisterTick(self)
  end
end

-- Original source @ShopMerchantContent.lua, lines 75-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnShowBegin]
ShopMerchantContent.OnShowBegin = function(self)
  self:AddLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtTargetExchangeIdChanged, self._OnTargetExchangeIdChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtSItemFreshIsInPansicing, self._OnFreshIsInPansicing, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopFinished, self.OnShopFinished, self)
  self:AddLuaEvent(Module.Shop.Config.evtGMShowShopItem, self.GMOnProcessItemWidgetByMode, self)
  self:AddLuaEvent(Module.Shop.Config.evtUnlockAnimFinished, self._OnUnlockAnimFinished, self)
end

-- Original source @ShopMerchantContent.lua, lines 84-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnHide]
ShopMerchantContent.OnHide = function(self)
  LuaTickController:Get():RemoveTick(self)
  if self._scrollStopHandle then
    UIUtil.RemoveScrollBoxClickStopScroll(self._scrollStopHandle)
    self._scrollStopHandle = nil
  end
end

-- Original source @ShopMerchantContent.lua, lines 92-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnHideBegin]
ShopMerchantContent.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtTargetExchangeIdChanged, self._OnTargetExchangeIdChanged)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtSItemFreshIsInPansicing, self._OnFreshIsInPansicing)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopFinished, self.OnShopFinished)
  self:RemoveLuaEvent(Module.Shop.Config.evtGMShowShopItem)
  self:RemoveLuaEvent(Module.Shop.Config.evtUnlockAnimFinished, self._OnUnlockAnimFinished)
  self._wtScrollGridShopItems:RemoveEvent("OnScrolling")
end

-- Original source @ShopMerchantContent.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnActivate]
ShopMerchantContent.OnActivate = function(self)
  self:AddShutDownListeners()
end

-- Original source @ShopMerchantContent.lua, lines 112-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnDeactivate]
ShopMerchantContent.OnDeactivate = function(self)
  self.curMixShopItems = {}
  self.curNewUnlockMaskInfoList = {}
  self._mapItemWidgetToShopItem = setmetatable({}, weakmeta_key)
  self:RemoveMiniTemp()
  self:RemoveShutDownListeners()
end

-- Original source @ShopMerchantContent.lua, lines 120-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:AddShutDownListeners]
ShopMerchantContent.AddShutDownListeners = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantLvChanged, self._OnMerchantLvChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self._OnMerchantDataFresh, self)
end

-- Original source @ShopMerchantContent.lua, lines 126-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:RemoveShutDownListeners]
ShopMerchantContent.RemoveShutDownListeners = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantLvChanged, self._OnMerchantLvChanged)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self._OnMerchantDataFresh)
end

-- Original source @ShopMerchantContent.lua, lines 135-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:RefreshWithMixShopItems]
ShopMerchantContent.RefreshWithMixShopItems = function(self, curMixShopItems, bForceReset)
  self:ResetData()
  self:SetCurMixShopItems(curMixShopItems)
  bForceReset = setdefault(bForceReset, false)
  if bForceReset then
    self:JumpByOffset(0)
  end
  self:RefreshShopVisibleItems()
  local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
  if curShopFlitType == EShopFlitType.ExchangeId then
    local curTargetExchangId = Module.Shop.Field:GetTargetExchangeId()
    self:JumpToTargetItemViewByExchangeId(curTargetExchangId)
  elseif Module.Shop.Field:GetCurSelectedShopItem() then
  end
end

-- Original source @ShopMerchantContent.lua, lines 155-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:SetCurMixShopItems]
ShopMerchantContent.SetCurMixShopItems = function(self, mixShopItems)
  local labelNo1Id, labelNo2Id = Module.Shop.Field:GetCurSelectedLabelNoID()
  local isSameList
  if labelNo1Id == self._curLabelNo1Id and labelNo2Id == self._curLabelNo2Id then
    isSameList = true
    if self.curMixShopItems and #self.curMixShopItems ~= 0 and #self.curMixShopItems == #mixShopItems then
      for idx, shopItem in ipairs(mixShopItems) do
        if table.keyof(self.curMixShopItems, shopItem) == 0 then
          isSameList = false
          break
        end
      end
    else
      isSameList = false
    end
  else
    isSameList = false
    self._curLabelNo1Id = labelNo1Id
    self._curLabelNo2Id = labelNo2Id
  end
  if isSameList then
    for _, shopItem in ipairs(self.curMixShopItems) do
      for _, SI in ipairs(mixShopItems) do
        if shopItem.exchangeId == SI.exchangeId then
          shopItem = SI
        end
      end
    end
  else
    table.sort(mixShopItems, ItemSortTool.SortMerchantShopSItem)
    self.curMixShopItems = mixShopItems or {}
  end
  local curSelectedItem = Module.Shop.Field:GetCurSelectedShopItem()
  if self.curMixShopItems and curSelectedItem then
    for idx, shopItem in ipairs(self.curMixShopItems) do
      if shopItem == curSelectedItem then
        self._curSelectedIndex = idx - 1
        break
      end
    end
  else
    self._curSelectedIndex = -1
  end
end

-- Original source @ShopMerchantContent.lua, lines 204-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:CheckCurMixShopItems]
ShopMerchantContent.CheckCurMixShopItems = function(self, curMixShopItems)
  local count = self.curMixShopItems and #self.curMixShopItems or 0
  loginfo("ShopMerchantContent:OnGetItemCount" .. count)
end

-- Original source @ShopMerchantContent.lua, lines 209-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:ResetData]
ShopMerchantContent.ResetData = function(self)
  self.curPageLastPosition = 0
  self.calcTime = -1
  self._curSelectedIndex = -1
  self.scrollToEnd = true
  self.curNewUnlockMaskInfoList = {}
  self._showAnimFinishList = setmetatable({}, weakmeta_key)
  self._mapTopRightItemToItemWidget = setmetatable({}, weakmeta_value)
  self.bJumpIntoThisTime = false
end

-- Original source @ShopMerchantContent.lua, lines 230-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:TryFocusGamepadLastSelectedItemWidget]
ShopMerchantContent.TryFocusGamepadLastSelectedItemWidget = function(self)
  if not (IsHD() and self._wtScrollGridShopItems) or not self._wtScrollGridShopItems.GetItemByIndex then
    return false
  end
  if self._curSelectedIndex < 0 then
    return false
  end
  local w = self._wtScrollGridShopItems:GetItemByIndex(self._curSelectedIndex)
  if w and w.IsVisible and w:IsVisible() then
    w:SetCppValue("bIsFocusable", true)
    WidgetUtil.SetUserFocusToWidget(w, true)
    return true
  end
  return false
end

-- Original source @ShopMerchantContent.lua, lines 247-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:JumpByOffset]
ShopMerchantContent.JumpByOffset = function(self, offset)
  if offset ~= -1 then
    self._wtScrollGridShopItems:SetScrollOffset(offset, false, true, 15)
    return true
  end
  return false
end

-- Original source @ShopMerchantContent.lua, lines 255-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnTargetExchangeIdChanged]
ShopMerchantContent.OnTargetExchangeIdChanged = function(self, curTargetExchangId)
  if curTargetExchangId then
    self:JumpToTargetItemViewByExchangeId(curTargetExchangId)
  end
end

-- Original source @ShopMerchantContent.lua, lines 261-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:JumpToTargetItemViewByExchangeId]
ShopMerchantContent.JumpToTargetItemViewByExchangeId = function(self, curTargetExchangId)
  if not self.curMixShopItems then
    logerror("ShopMerchantContent:JumpToTargetItemViewByExchangeId(curTargetExchangId)：self.curMixShopItems is nil")
    return
  end
  local bForceSelect = Module.Shop.Field:GetIsForceSelectTargetExchangeId()
  local jumpIdx = -1
  for idx, shopItem in ipairs(self.curMixShopItems) do
    if shopItem.exchangeId == curTargetExchangId then
      jumpIdx = idx - 1
      self.bJumpIntoThisTime = true
      break
    end
  end
  if jumpIdx and self._curSelectedIndex ~= jumpIdx then
    if bForceSelect then
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = jumpIdx
      self._wtScrollGridShopItems:ScrollToItem(jumpIdx, true, true, 10, 0, false)
      local shopItem = self.curMixShopItems[jumpIdx + 1]
      if shopItem and shopItem.item then
        Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(shopItem.item, true)
      end
      Module.Shop.Field:SetCurSelectedShopItem(shopItem, jumpIdx + 1)
      logwarning("JumpToTargetItemViewByExchangeId 跳转到当前商品并立刻选中 curTargetExchangId:", curTargetExchangId)
    else
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = -1
      local shopItem = self.curMixShopItems[lastIndex + 1]
      if shopItem and shopItem.item then
        Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(shopItem.item, false)
      end
      Module.Shop.Field:SetCurSelectedShopItem(nil)
      self._wtScrollGridShopItems:ScrollToItem(jumpIdx, true, true, 10, 0, false)
      logwarning("JumpToTargetItemViewByExchangeId 跳转到当前商品但不选中 curTargetExchangId:", curTargetExchangId)
    end
    if Module.Guide:IsSolMainGuiding() then
      self.guideExchangeIdx = jumpIdx
      self._wtScrollGridShopItems:Event("OnScrolling", self.OnScrollBoxScrolled, self)
    else
    end
  elseif jumpIdx == -1 then
    local lastIndex = self._curSelectedIndex
    self._curSelectedIndex = -1
    self._wtScrollGridShopItems:RefreshItem(lastIndex)
    Module.Shop.Field:SetCurSelectedShopItem(nil)
    local shopItem = Server.ShopServer:GetShopItemByExchangeId(curTargetExchangId)
    local labelNo1Id, labelNo2Id = Module.Shop.Field:GetCurSelectedLabelNoID()
    logerror("JumpToTargetItemViewByExchangeId 当前商品和页签对不上 curTargetExchangId:", curTargetExchangId, shopItem.item.name, "对应MerchantId：", shopItem.merchantId, "请检查商品所对应页签: ", shopItem.labelNo1, " ", shopItem.labelNo2, "当前页签: ", labelNo1Id, " ", labelNo2Id)
  end
  Module.Shop.Field:SetTargetExchangeId(nil, false)
end

-- Original source @ShopMerchantContent.lua, lines 326-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnScrollBoxScrolled]
ShopMerchantContent.OnScrollBoxScrolled = function(self)
  if self.guideExchangeIdx and Module.Guide:IsSolMainGuiding() then
    self._wtScrollGridShopItems:ScrollToItem(self.guideExchangeIdx, true, true, 10, 0, false)
  end
  if self.handler then
    Timer.CancelDelay(self.handler)
  end
end

-- Original source @ShopMerchantContent.lua, lines 337-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnGetItemCount]
ShopMerchantContent.OnGetItemCount = function(self)
  if not self._bRefreshFinished then
    return 0
  end
  local count = self.curMixShopItems and #self.curMixShopItems or 0
  loginfo("ShopMerchantContent:OnGetItemCount" .. count)
  return count
end

-- Original source @ShopMerchantContent.lua, lines 344-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnProcessItemWidget]
ShopMerchantContent.OnProcessItemWidget = function(self, position, itemWidget)
  self.curPageLastPosition = position > self.curPageLastPosition and position or self.curPageLastPosition
  local shopItem = self.curMixShopItems[position + 1]
  if shopItem then
    itemWidget:InitItem(shopItem.item)
    itemWidget:SetAnchorIfOverFlow()
    local OnWidgetClickedIns = CreateCallBack(function(self, item, clickItemView)
      if not WidgetUtil.IsGamepad() then
        if self._curSelectedIndex ~= position then
          local lastIndex = self._curSelectedIndex
          self._curSelectedIndex = position
          Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, true)
          Module.Shop.Field:SetCurSelectedShopItem(shopItem, position + 1)
        else
          self._curSelectedIndex = -1
          Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, false)
          Module.Shop.Field:SetCurSelectedShopItem(nil)
        end
      else
        ShopConfig.evtShopMerchantContentClick:Invoke()
      end
    end, self, shopItem.item)
    itemWidget:BindClickCallback(OnWidgetClickedIns)
    itemWidget:RemoveShopSelectedEvent()
    itemWidget:AddShopSelectedEvent()
    if IsHD() then
      itemWidget:RemoveEvent("OnAddedToFocusPathEvent")
      local OnAddedToFocusPathEvent = CreateCallBack(function(self, item)
        if WidgetUtil.IsGamepad() and self._curSelectedIndex ~= position then
          local lastIndex = self._curSelectedIndex
          self._curSelectedIndex = position
          Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, true)
          Module.Shop.Field:SetCurSelectedShopItem(shopItem, position + 1)
        end
      end, self, shopItem.item)
      itemWidget:Event("OnAddedToFocusPathEvent", OnAddedToFocusPathEvent, self)
    end
    if WidgetUtil.IsGamepad() then
      if self._curSelectedIndex == -1 then
        self._curSelectedIndex = 0
      end
      if self._curSelectedIndex == position then
        itemWidget:SetCppValue("bIsFocusable", true)
        WidgetUtil.SetUserFocusToWidget(itemWidget, true)
        Module.Shop.Field:SetCurSelectedShopItem(shopItem, position + 1)
      end
    end
    local bSelected = self._curSelectedIndex == position
    self:OnShopPostRefreshFunc(position, itemWidget, shopItem, bSelected)
    local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.shopItem)
    if specGuideItemInfo and shopItem.item.id == tonumber(specGuideItemInfo[1]) and shopItem:GetExchangeType() == EShopOptType.Purchase then
      Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyShopItem, itemWidget)
    end
  else
    logerror("ShopMerchantContent:Missing type info for position", position)
  end
  self.curLastPos = position
end

-- Original source @ShopMerchantContent.lua, lines 418-423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnShopPostRefreshFunc]
ShopMerchantContent.OnShopPostRefreshFunc = function(self, position, itemWidget, shopItem, bSelected)
  self:_FreshShopInfoShow(itemWidget, shopItem)
  self:_FreshPriceSelectShow(position, itemWidget, shopItem, bSelected)
  self:_FreshMaskShow(position, itemWidget, shopItem)
  self:_FreshAnimShow(position, itemWidget)
end

-- Original source @ShopMerchantContent.lua, lines 425-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_FreshShopInfoShow]
ShopMerchantContent.FreshShopInfoShow = function(self, itemWidget, shopItem)
  local item = shopItem.item
  local iconTextCountComp = itemWidget:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
  if shopItem:GetIsSufficient() and iconTextCountComp then
    iconTextCountComp:SetCornerStyle()
    if item.num == -1 then
      iconTextCountComp:ShowTextOnly(Module.Shop.Config.Loc.ItemNumSufficient)
      itemWidget:EnableComponent(EComp.BottomLeftIconText, false)
    else
      local limitType = shopItem:TryGetLimitType()
      local str = limitType and MapLimitType2Str[limitType] and MapLimitType2Str[limitType] or Module.Shop.Config.Loc.ItemNumRemain
      if limitType == MallLimitType.HasNum then
        local perStr = shopItem:TryGetHasNumLimitTypePercent()
        iconTextCountComp:ShowTextOnly(string.format(str, perStr))
      else
        iconTextCountComp:ShowTextOnly(string.format(str, item.num))
      end
      itemWidget:EnableComponent(EComp.BottomLeftIconText, true)
    end
  else
    itemWidget:EnableComponent(EComp.BottomLeftIconText, false)
  end
  local iconTextNameComp = itemWidget:FindOrAdd(EComp.TopLeftTwoLineText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
  if iconTextNameComp then
    iconTextNameComp:RefreshComponent()
  else
    logerror("ShopMerchantContent:_FreshShopInfoShow iconTextNameComp 创建失败384")
  end
  itemWidget:EnableComponent(EComp.TopLeftIconText, false)
  itemWidget:EnableComponent(EComp.TopLeftTwoLineText, true)
end

-- Original source @ShopMerchantContent.lua, lines 477-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_FreshPriceSelectShow]
ShopMerchantContent.FreshPriceSelectShow = function(self, position, itemWidget, shopItem, bSelected)
  local item = shopItem.item
  local optType = shopItem:GetExchangeType()
  local bEnough = shopItem:GetIsCostEnough()
  itemWidget:SetSelected(item, bSelected)
  if optType == EShopOptType.Exchange then
    if not (self._mapItemWidgetToShopItem and self._mapItemWidgetToShopItem[itemWidget]) or self._mapItemWidgetToShopItem[itemWidget] ~= shopItem then
      self._mapItemWidgetToShopItem[itemWidget] = shopItem
      local exchangePriceComp = itemWidget:FindOrAdd(EComp.BottomRightHb, UIName2ID.IVHbComponent, EIVSlotPos.BottomRight)
      if exchangePriceComp then
        if self._mapitemWidget2MiniTempInstancId[itemWidget] then
          for _, instanceId in pairs(self._mapitemWidget2MiniTempInstancId[itemWidget]) do
            Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonItemTemplateMini, instanceId)
          end
        end
        self._mapitemWidget2MiniTempInstancId[itemWidget] = {}
        local costItemIdNumList = shopItem:GetCostList()
        local maxNum = 4
        local curNum = 0
        for _, costItemNumInfo in ipairs(costItemIdNumList) do
          local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonItemTemplateMini, exchangePriceComp._wtHb, nil)
          loginfo("ShopMerchantContent:_FreshPriceSelectShow instanceId = ", instanceId)
          table.insert(self._mapitemWidget2MiniTempInstancId[itemWidget], instanceId)
          local subItemUI = getfromweak(weakUIIns)
          if subItemUI then
            subItemUI:ChangeDefaultMode(Module.CommonWidget.Config.EIVItemViewMode.CommonViewItemViewE)
            local item = ItemBase:New(costItemNumInfo.itemId, costItemNumInfo.num)
            loginfo("ShopMerchantContent:_FreshPriceSelectShow 兑换物", item.name)
            subItemUI:InitItem(item)
            exchangePriceComp.Slot:SetAutoSize(true)
            subItemUI:SetRootSize(72, 72)
            subItemUI:SetPadding(FMargin(0, 0, 6, 0))
            subItemUI:SetAnchorIfOverFlow()
            local bItemEnough = ShopHelperTool.GetIsItemEnough(costItemNumInfo.itemId, costItemNumInfo.num)
            local rigthNumTb = subItemUI:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
            subItemUI:EnableComponent(EComp.BottomRightIconText, false)
            if subItemUI.BP_SetIsEnoughStyle then
              subItemUI:BP_SetIsEnoughStyle(bItemEnough)
            end
            if IsHD() then
              subItemUI:SetCppValue("bIsFocusable", false)
            end
            subItemUI:Show()
          else
            logerror("ShopMerchantContent:_FreshPriceSelectShow CreateIVCommonItemTemplateMini没创建出来")
          end
          curNum = curNum + 1
          if maxNum <= curNum then
            break
          end
        end
        loginfo("ShopMerchantContent:_FreshPriceSelectShow exchangePriceComp childCount", exchangePriceComp._wtHb:GetChildrenCount())
      else
        logerror("ShopMerchantContent:_FreshPriceSelectShow exchangePriceComp 创建失败501")
      end
    else
      local exchangePriceComp = itemWidget:FindOrAdd(EComp.BottomRightHb, UIName2ID.IVHbComponent, EIVSlotPos.BottomRight)
      if exchangePriceComp then
        local costItemIdNumList = shopItem:GetCostList()
        local subItemUIList = exchangePriceComp:GetHbAllChildren()
        for idx, costItemInfo in ipairs(costItemIdNumList) do
          loginfo("ShopMerchantContent:_FreshPriceSelectShow costItemInfo", costItemInfo.name)
          local bItemEnough = ShopHelperTool.GetIsItemEnough(costItemInfo.itemId, costItemInfo.num)
          if subItemUIList[idx] and subItemUIList[idx].BP_SetIsEnoughStyle then
            subItemUIList[idx]:BP_SetIsEnoughStyle(bItemEnough)
          end
        end
        loginfo("ShopMerchantContent:_FreshPriceSelectShow GetHbAllChildren", exchangePriceComp._wtHb:GetChildrenCount())
      else
        logerror("ShopMerchantContent:_FreshPriceSelectShow exchangePriceComp 创建失败526")
      end
    end
    itemWidget:EnableComponent(EComp.BottomRightHb, true)
    itemWidget:EnableComponent(EComp.BottomRightIconText, false)
  elseif optType == EShopOptType.Purchase then
    local iconTextPriceComp = itemWidget:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
    if iconTextPriceComp then
      local normalPrice = shopItem:GetShopPropBuyPrice()
      local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(item.id)
      local iconPath = ECurrencyClientType2ImgPath[currencyClientType]
      iconTextPriceComp:ShowIconAndText(iconPath, MathUtil.GetNumberFormatStr(normalPrice))
      if bEnough then
        iconTextPriceComp:SetCornerStyle()
      else
        iconTextPriceComp:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor(self.slateColorDisableStr))
      end
    else
      logerror("ShopMerchantContent:_FreshPriceSelectShow iconTextPriceComp 创建失败561")
    end
    itemWidget:EnableComponent(EComp.BottomRightHb, false)
    itemWidget:EnableComponent(EComp.BottomRightIconText, true)
  end
end

-- Original source @ShopMerchantContent.lua, lines 622-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_FreshMaskShow]
ShopMerchantContent.FreshMaskShow = function(self, position, itemWidget, shopItem)
  if itemWidget:GetDMInstanceId() then
    Facade.UIManager:RemoveSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetDMInstanceId())
    itemWidget:SetDMInstanceId(nil)
  end
  if not shopItem:GetIsInPanicing() and shopItem:GetIsUnlock() then
    local bUnlockNew = Server.ShopServer:GetIsUnlockNewByExchangeId(shopItem.exchangeId)
    if bUnlockNew then
      local disableMask, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetMaskParent(), nil, shopItem)
      disableMask = getfromweak(disableMask)
      itemWidget:SetDMInstanceId(instanceId)
      itemWidget:SetDisableMaskOffset(disableMask)
      table.insert(self.curNewUnlockMaskInfoList, {
        pos = position,
        delta = itemWidget.BP_unlockNewDelta,
        disableMask = makeweak(disableMask)
      })
      self:_FreshTopRightTxt(itemWidget, shopItem, true)
    else
      if not shopItem:GetIsSufficient() then
        local disableMask, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetMaskParent(), nil, shopItem)
        disableMask = getfromweak(disableMask)
        itemWidget:SetDMInstanceId(instanceId)
        itemWidget:SetDisableMaskOffset(disableMask)
      end
      self:_FreshTopRightTxt(itemWidget, shopItem, false)
    end
  else
    local disableMask, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetMaskParent(), nil, shopItem)
    disableMask = getfromweak(disableMask)
    itemWidget:SetDMInstanceId(instanceId)
    itemWidget:SetDisableMaskOffset(disableMask)
  end
end

-- Original source @ShopMerchantContent.lua, lines 661-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_FreshTopRightTxt]
ShopMerchantContent.FreshTopRightTxt = function(self, itemWidget, shopItem, isUnlockNew)
  local needShowNum = shopItem.tradeContentCount > 1
  if needShowNum then
    local shopPropNum = string.format(Module.CommonWidget.Config.Loc.MultiplyStr, shopItem.tradeContentCount)
    local iconTextContentNumComp = itemWidget:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight, EIVCompOrder.DefaultOrder)
    if iconTextContentNumComp then
      iconTextContentNumComp:ShowTextOnly(shopPropNum)
      iconTextContentNumComp:RefreshComponent()
    else
      logerror("ShopMerchantContent:_FreshTopRightTxt iconTextContentNumComp 创建失败618")
    end
    if isUnlockNew then
      self._mapTopRightItemToItemWidget[shopItem] = itemWidget
      itemWidget:EnableComponent(EComp.TopRightIconText, false)
    else
      itemWidget:EnableComponent(EComp.TopRightIconText, true)
    end
  else
    itemWidget:EnableComponent(EComp.TopRightIconText, false)
  end
end

-- Original source @ShopMerchantContent.lua, lines 685-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_FreshAnimShow]
ShopMerchantContent.FreshAnimShow = function(self, position, itemWidget)
  if self._isNew then
    local rowIdx = position / self._wtScrollGridShopItems.Column
    if not self._showAnimFinishList[itemWidget] then
      itemWidget:Collapsed()
      Timer.DelayCall(rowIdx * itemWidget.BP_FreshInDelta, function()
        itemWidget:SelfHitTestInvisible()
        itemWidget:PlayAnimationForward(itemWidget.WBP_ShopItemTemplate_in, 1.0, true)
      end, itemWidget)
      self._showAnimFinishList[itemWidget] = true
    end
  end
end

-- Original source @ShopMerchantContent.lua, lines 702-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnFreshIsInPansicing]
ShopMerchantContent.OnFreshIsInPansicing = function(self, shopItem)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopMerchantContent.lua, lines 706-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnClose]
ShopMerchantContent.OnClose = function(self)
  loginfo("ShopMerchantContent:OnClose()")
  Module.Shop.Field:SetPriorCostItemGid(nil)
  Server.ShopServer:ClearDelayToDelUnlockExchangeIdList()
  self:RemoveAllLuaEvent()
end

-- Original source @ShopMerchantContent.lua, lines 714-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:ClearDisableMask]
ShopMerchantContent.ClearDisableMask = function(self)
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @ShopMerchantContent.lua, lines 720-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnSelectedSItemChanged]
ShopMerchantContent.OnSelectedSItemChanged = function(self, shopItem, dataIdx)
  if shopItem == nil or dataIdx == 0 then
    self._curSelectedIndex = -1
    Module.Shop.Field:SetPriorCostItemGid(nil)
  else
    local curTargetExchangId = Module.Shop.Field:GetTargetExchangeId()
    if not curTargetExchangId or shopItem.exchangeId ~= curTargetExchangId then
      Module.Shop.Field:SetPriorCostItemGid(nil)
    end
  end
  if self._curSelectedIndex ~= dataIdx - 1 then
    local lastIndex = self._curSelectedIndex
    self._curSelectedIndex = dataIdx - 1
    if 0 < self._curSelectedIndex then
      Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(shopItem.item, true)
    end
  end
end

-- Original source @ShopMerchantContent.lua, lines 744-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnItemsUpdateFinished]
ShopMerchantContent.OnItemsUpdateFinished = function(self)
  self._isNew = false
  if self._checkAnimTimerHandle then
    Timer.CancelDelay(self._checkAnimTimerHandle)
  end
  self:CheckNewUnlockListAnim()
end

-- Original source @ShopMerchantContent.lua, lines 754-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:CheckNewUnlockListAnim]
ShopMerchantContent.CheckNewUnlockListAnim = function(self)
  if next(self.curNewUnlockMaskInfoList) ~= nil and self.scrollToEnd then
    self.scrollToEnd = false
    local calcTime = 0
    local unlockAniTimeLength = 0
    local lastColumnIndex = -1
    for pos, maskInfo in pairs(self.curNewUnlockMaskInfoList) do
      local posModCount = math.modf((pos - 1) / self._wtScrollGridShopItems.Column)
      local disableMask = getfromweak(maskInfo.disableMask)
      if maskInfo.delta and disableMask then
        unlockAniTimeLength = disableMask.WBP_Shop_ItemMaskView_unlockAni:GetEndTime()
        do
          local delta = maskInfo.delta + 0.1
          if disableMask then
            local tempAnimHandler = Timer.DelayCall(delta * posModCount, function(self)
              disableMask:PlayUnlockNewAnim()
              Timer.DelayCall(0.2, function(self)
                if posModCount and posModCount ~= lastColumnIndex then
                  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UIShopUnlockItem)
                  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopUnlockItem)
                  lastColumnIndex = posModCount
                end
              end)
            end, self)
            local calc = delta * posModCount or 0
            calcTime = calcTime > calc and calcTime or calc + 0.05
          end
        end
      end
    end
    Timer.DelayCall(calcTime, function(self)
      Server.ShopServer:ClearDelayToDelUnlockExchangeIdList()
      logwarning("刷新完成 Server.ShopServer:ClearDelayToDelUnlockExchangeIdList()")
    end, self)
    self.curNewUnlockMaskInfoList = {}
    if 0 < calcTime then
      if self.handler then
        Timer.CancelDelay(self.handler)
      end
      self.handler = Timer.DelayCall(calcTime + unlockAniTimeLength, function(self)
        local isNextUnlockNew = self:GeIstNextUnlockNew()
        if isNextUnlockNew then
          self._wtScrollGridShopItems:ScrollToItem(self.curLastPos + 1, true, true, 10, 0, false)
        end
      end, self)
    end
  end
end

-- Original source @ShopMerchantContent.lua, lines 807-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:GeIstNextUnlockNew]
ShopMerchantContent.GeIstNextUnlockNew = function(self)
  if self.curLastPos then
    local shopItem = self.curMixShopItems[self.curLastPos + 2]
    if shopItem then
      return Server.ShopServer:GetIsUnlockNewByExchangeId(shopItem.exchangeId)
    end
  end
  return false
end

-- Original source @ShopMerchantContent.lua, lines 826-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnScrollToEnd]
ShopMerchantContent.OnScrollToEnd = function(self)
  self.scrollToEnd = true
  self:CheckNewUnlockListAnim()
end

-- Original source @ShopMerchantContent.lua, lines 831-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:RefreshShopVisibleItems]
ShopMerchantContent.RefreshShopVisibleItems = function(self)
  self._bNewUnlockAnim = false
  self:ClearNewUnlockAnim()
  self._wtScrollGridShopItems:RefreshVisibleItems()
end

-- Original source @ShopMerchantContent.lua, lines 840-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:RemoveMiniTemp]
ShopMerchantContent.RemoveMiniTemp = function(self)
  if self._mapitemWidget2MiniTempInstancId then
    for _, miniList in pairs(self._mapitemWidget2MiniTempInstancId) do
      for _, instanceId in pairs(miniList) do
        Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonItemTemplateMini, instanceId)
      end
    end
  end
  self._mapitemWidget2MiniTempInstancId = {}
end

-- Original source @ShopMerchantContent.lua, lines 851-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnMerchantLvChanged]
ShopMerchantContent.OnMerchantLvChanged = function(self)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopMerchantContent.lua, lines 863-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnDeposUpdate]
ShopMerchantContent.OnDeposUpdate = function(self)
  Module.Shop.Field:SetPriorCostItemGid(nil)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopMerchantContent.lua, lines 868-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnItemInfoUpdate]
ShopMerchantContent.OnItemInfoUpdate = function(self, item)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopMerchantContent.lua, lines 872-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnMerchantDataFresh]
ShopMerchantContent.OnMerchantDataFresh = function(self, intimacyDeltas)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopMerchantContent.lua, lines 876-880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:OnShopFinished]
ShopMerchantContent.OnShopFinished = function(self, singlePropMsg)
  self:ClearNewUnlockAnim()
end

-- Original source @ShopMerchantContent.lua, lines 882-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:_OnUnlockAnimFinished]
ShopMerchantContent.OnUnlockAnimFinished = function(self, shopItem)
  if self._mapTopRightItemToItemWidget and self._mapTopRightItemToItemWidget[shopItem] and self._mapTopRightItemToItemWidget[shopItem].EnableComponent then
    self._mapTopRightItemToItemWidget[shopItem]:EnableComponent(EComp.TopRightIconText, true)
  end
end

-- Original source @ShopMerchantContent.lua, lines 890-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:ClearNewUnlockAnim]
ShopMerchantContent.ClearNewUnlockAnim = function(self, position)
  if position then
    if self._itemAnimHandlers[position] then
      Timer.CancelDelay(self._itemAnimHandlers[position])
      table.remove(self._itemAnimHandlers, position)
    else
      return
    end
  else
    for key, val in pairs(self._itemAnimHandlers) do
      Timer.CancelDelay(val)
    end
    self._itemAnimHandlers = {}
  end
end

-- Original source @ShopMerchantContent.lua, lines 908-934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:GMOnProcessItemWidget]
ShopMerchantContent.GMOnProcessItemWidget = function(self, itemId)
  local shopItem
  local position = -1
  for key, value in pairs(self.curMixShopItems) do
    if itemId == value.item.id then
      position = key - 1
      shopItem = value
    end
  end
  if shopItem then
    self:JumpToTargetItemViewByExchangeId(shopItem.exchangeId)
    if self._curSelectedIndex ~= position then
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = position
      self._wtScrollGridShopItems:RefreshItem(lastIndex)
      self._wtScrollGridShopItems:RefreshItem(self._curSelectedIndex)
      Module.Shop.Field:SetCurSelectedShopItem(shopItem, position + 1)
    else
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = -1
      self._wtScrollGridShopItems:RefreshItem(lastIndex)
      Module.Shop.Field:SetCurSelectedShopItem(nil)
    end
  else
    Module.CommonTips:ShowSimpleTip(string.format(Module.Gunsmith.Config.Loc.GMTargetItemNotExistText, itemId), 2)
  end
end

-- Original source @ShopMerchantContent.lua, lines 936-962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:GMOnProcessItemWidgetByExchangeId]
ShopMerchantContent.GMOnProcessItemWidgetByExchangeId = function(self, exchangeId)
  local shopItem
  local position = -1
  for key, value in pairs(self.curMixShopItems) do
    if exchangeId == value.exchangeId then
      position = key - 1
      shopItem = value
    end
  end
  if shopItem then
    self:JumpToTargetItemViewByExchangeId(shopItem.exchangeId)
    if self._curSelectedIndex ~= position then
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = position
      self._wtScrollGridShopItems:RefreshItem(lastIndex)
      self._wtScrollGridShopItems:RefreshItem(self._curSelectedIndex)
      Module.Shop.Field:SetCurSelectedShopItem(shopItem, position + 1)
    else
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = -1
      self._wtScrollGridShopItems:RefreshItem(lastIndex)
      Module.Shop.Field:SetCurSelectedShopItem(nil)
    end
  else
    Module.CommonTips:ShowSimpleTip(string.format(Module.Gunsmith.Config.Loc.GMTargetItemNotExistText, itemId), 2)
  end
end

-- Original source @ShopMerchantContent.lua, lines 964-970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:GMOnProcessItemWidgetByMode]
ShopMerchantContent.GMOnProcessItemWidgetByMode = function(self, mode, id)
  if mode == 1 then
    self:GMOnProcessItemWidget(id)
  elseif mode == 2 then
    self:GMOnProcessItemWidgetByExchangeId(id)
  end
end

-- Original source @ShopMerchantContent.lua, lines 972-976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:Update]
ShopMerchantContent.Update = function(self, dt)
  if not self._bRefreshFinished then
    self:RefreshScrollGridBox()
  end
end

-- Original source @ShopMerchantContent.lua, lines 978-991.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopMerchantContent][string:RefreshScrollGridBox]
ShopMerchantContent.RefreshScrollGridBox = function(self)
  if self._wtScrollGridShopItems then
    self._wtScrollGridShopItems:Visible()
    if not self._bRefreshFinished then
      self._bRefreshFinished = ShopViewLogic.SetScrollGridBoxFixedSize(self._wtScrollGridShopItems, self.ItemViewHeightOverrideHD, self.ItemViewHeightOverrideMobile)
    end
    if self._bRefreshFinished then
      self._wtScrollGridShopItems:ScrollToStart(false, false, 0)
      self:RefreshShopVisibleItems()
      loginfo("ShopMysteryContent:RefreshScrollGridBox 设置好啦")
    end
  end
end

return ShopMerchantContent
