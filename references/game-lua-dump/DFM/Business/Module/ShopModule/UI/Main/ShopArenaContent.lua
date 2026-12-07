-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent
-- Debug sources: @ShopArenaContent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopArenaContent = {}

-- Original source @ShopArenaContent.lua, lines 21-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:Ctor]
ShopArenaContent.Ctor = function(self)
  self.slateColorUnselect = FSlateColor(self.BP_ExchangeAbleUnselectColor)
  self.slateColorDisableStr = "LightNegative_Shadow"
  self._wtScrollGridShopItems = UIUtil.WndWaterfallScrollBox(self, "ScrollGridBox_shop", self.OnGetItemCount, self.OnProcessItemWidget)
  self._wtScrollGridShopItems.OnScrollEnd:Add(self._OnScrollToEnd, self)
  self._wtScrollGridShopItems:Event("OnScrolling", self.OnScrollBoxScrolled, self)
  self._wtScrollGridShopItems:Event("OnProcessItemsUpdateFinished", self.OnItemsUpdateFinished, self)
  self._curSelectedIndex = -1
  self._isNew = true
  self._itemAnimHandlers = {}
  self._showAnimFinishList = setmetatable({}, weakmeta_key)
  self._mapItemWidgetToShopItem = setmetatable({}, weakmeta_key)
  self._mapTopRightItemToItemWidget = setmetatable({}, weakmeta_value)
  self._mapitemWidget2MiniTempInstancId = setmetatable({}, weakmeta_key)
  self.curGroupedShopItems = {}
  self._in_group_index = 0
  self.curNewUnlockMaskInfoList = {}
end

-- Original source @ShopArenaContent.lua, lines 44-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:SetCurMixShopItems]
ShopArenaContent.SetCurMixShopItems = function(self, mixShopItems)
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
    for i, shopItem in ipairs(self.curMixShopItems) do
      for _, SI in ipairs(mixShopItems) do
        if shopItem.exchangeId == SI.exchangeId then
          self.curMixShopItems[i] = SI
          break
        end
      end
    end
  else
    self.curMixShopItems = mixShopItems or {}
  end
  local curSelectedItem = Module.Shop.Field:GetCurSelectedShopItem()
  if self.curMixShopItems and curSelectedItem then
    local foundIdx = -1
    local foundShopItem
    for idx, shopItem in ipairs(self.curMixShopItems) do
      if shopItem == curSelectedItem then
        foundIdx = idx
        foundShopItem = shopItem
        break
      end
    end
    if foundIdx < 0 and curSelectedItem.exchangeId then
      for idx, shopItem in ipairs(self.curMixShopItems) do
        if shopItem.exchangeId == curSelectedItem.exchangeId then
          foundIdx = idx
          foundShopItem = shopItem
          break
        end
      end
    end
    if 0 < foundIdx then
      self._curSelectedIndex = foundIdx
      if foundShopItem and foundShopItem ~= curSelectedItem then
        Module.Shop.Field:SetCurSelectedShopItem(foundShopItem, foundIdx)
      end
    else
      self._curSelectedIndex = -1
      if curSelectedItem.item then
        Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(curSelectedItem.item, false)
      end
      Module.Shop.Field:SetCurSelectedShopItem(nil)
    end
  else
    self._curSelectedIndex = -1
  end
  self.curGroupedShopItems = ShopArenaLogic.GetArenaGroupItems(mixShopItems)
end

-- Original source @ShopArenaContent.lua, lines 122-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnGetItemCount]
ShopArenaContent.OnGetItemCount = function(self)
  local count = self.curGroupedShopItems and #self.curGroupedShopItems or 0
  loginfo("ShopArenaContent:OnGetItemCount" .. count)
  return count
end

-- Original source @ShopArenaContent.lua, lines 132-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_GetGroupIndexByRealItemIndex]
ShopArenaContent.GetGroupIndexByRealItemIndex = function(self, realItemIndex)
  if not (not (realItemIndex < 1) and self.curMixShopItems) or not self.curGroupedShopItems then
    return -1
  end
  if not self.curMixShopItems[realItemIndex] then
    return -1
  end
  local group_size = IsHD() and 3 or 2
  return math.floor(realItemIndex / group_size)
end

-- Original source @ShopArenaContent.lua, lines 144-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnProcessItemWidget]
ShopArenaContent.OnProcessItemWidget = function(self, position, itemWidget)
  local shopGroupItems = self.curGroupedShopItems[position]
  if shopGroupItems then
    local newUnlockMaskInfoList
    self._curSelectedIndex, newUnlockMaskInfoList = itemWidget:FreshItem(position, shopGroupItems, self._curSelectedIndex)
    if newUnlockMaskInfoList then
      for _, info in ipairs(newUnlockMaskInfoList) do
        table.insert(self.curNewUnlockMaskInfoList, info)
      end
    end
    local group_size = IsHD() and 3 or 2
    local gitems = shopGroupItems.items
    if gitems and 0 < #gitems then
      self.curLastPos = (position - 1) * group_size + #gitems - 1
    end
  end
end

-- Original source @ShopArenaContent.lua, lines 164-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnInitExtraData]
ShopArenaContent.OnInitExtraData = function(self, curMixShopItems)
  self.curMixShopItems = {}
  self._isNew = true
  if curMixShopItems then
    self:RefreshWithMixShopItems(curMixShopItems)
  end
end

-- Original source @ShopArenaContent.lua, lines 172-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnOpen]
ShopArenaContent.OnOpen = function(self)
  loginfo("ShopArenaContent:OnOpen()")
  self:AddShutDownListeners()
end

-- Original source @ShopArenaContent.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnShow]
ShopArenaContent.OnShow = function(self)
  self._scrollStopHandle = UIUtil.AddScrollBoxClickStopScroll(self._wtScrollGridShopItems, self)
  if not self._bRefreshFinished then
    LuaTickController:Get():RegisterTick(self)
  end
end

-- Original source @ShopArenaContent.lua, lines 191-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnShowBegin]
ShopArenaContent.OnShowBegin = function(self)
  self:AddLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtTargetExchangeIdChanged, self._OnTargetExchangeIdChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtSItemFreshIsInPansicing, self._OnFreshIsInPansicing, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopFinished, self.OnShopFinished, self)
  self:AddLuaEvent(Module.Shop.Config.evtUnlockAnimFinished, self._OnUnlockAnimFinished, self)
  self:AddLuaEvent(Server.CurrencyServer.Events.evtCurrencyNumChanged, self._OnCurrencyUpdate, self)
end

-- Original source @ShopArenaContent.lua, lines 200-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnHide]
ShopArenaContent.OnHide = function(self)
  LuaTickController:Get():RemoveTick(self)
  if self._scrollStopHandle then
    UIUtil.RemoveScrollBoxClickStopScroll(self._scrollStopHandle)
    self._scrollStopHandle = nil
  end
  if self._autUnlockAnimRetryHandle then
    Timer.CancelDelay(self._autUnlockAnimRetryHandle)
    self._autUnlockAnimRetryHandle = nil
  end
  if self._deferOpenUnlockScrollHandle then
    Timer.CancelDelay(self._deferOpenUnlockScrollHandle)
    self._deferOpenUnlockScrollHandle = nil
  end
  if self._chainUnlockScrollHandler then
    Timer.CancelDelay(self._chainUnlockScrollHandler)
    self._chainUnlockScrollHandler = nil
  end
  if self.handler then
    Timer.CancelDelay(self.handler)
    self.handler = nil
  end
end

-- Original source @ShopArenaContent.lua, lines 225-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnHideBegin]
ShopArenaContent.OnHideBegin = function(self)
  if self.curMixShopItems and self.curMixShopItems[self._curSelectedIndex] then
    local lastShopItem = self.curMixShopItems[self._curSelectedIndex]
    if lastShopItem and lastShopItem.item then
      Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(lastShopItem.item, false)
    end
  end
  self._curSelectedIndex = -1
  self:RemoveLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtTargetExchangeIdChanged, self._OnTargetExchangeIdChanged)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtSItemFreshIsInPansicing, self._OnFreshIsInPansicing)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopFinished, self.OnShopFinished)
  self:RemoveLuaEvent(Module.Shop.Config.evtUnlockAnimFinished, self._OnUnlockAnimFinished)
  self._wtScrollGridShopItems:RemoveEvent("OnScrolling")
  self:RemoveLuaEvent(Server.CurrencyServer.Events.evtCurrencyNumChanged, self._OnCurrencyUpdate, self)
end

-- Original source @ShopArenaContent.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnActivate]
ShopArenaContent.OnActivate = function(self)
  self:AddShutDownListeners()
end

-- Original source @ShopArenaContent.lua, lines 247-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnDeactivate]
ShopArenaContent.OnDeactivate = function(self)
  if self.curMixShopItems and self.curMixShopItems[self._curSelectedIndex] then
    local lastShopItem = self.curMixShopItems[self._curSelectedIndex]
    if lastShopItem and lastShopItem.item then
      Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(lastShopItem.item, false)
    end
  end
  self._curSelectedIndex = -1
  self.curMixShopItems = {}
  self.curNewUnlockMaskInfoList = {}
  self._unlockR1ScrollDone = false
  self.curLastArenaScrollRow0 = nil
  self._mapItemWidgetToShopItem = setmetatable({}, weakmeta_key)
  self:RemoveMiniTemp()
  self:RemoveShutDownListeners()
end

-- Original source @ShopArenaContent.lua, lines 266-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:TryFocusGamepadLastSelectedItemWidget]
ShopArenaContent.TryFocusGamepadLastSelectedItemWidget = function(self)
  if not (IsHD() and self._wtScrollGridShopItems) or not self._wtScrollGridShopItems.GetItemByIndex then
    return false
  end
  local realIdx = self._curSelectedIndex
  if realIdx < 1 then
    local sel = Module.Shop.Field:GetCurSelectedShopItem()
    if sel and self.curMixShopItems then
      for i, si in ipairs(self.curMixShopItems) do
        if si == sel or sel.exchangeId and si.exchangeId == sel.exchangeId then
          realIdx = i
          break
        end
      end
    end
  end
  if realIdx < 1 then
    return false
  end
  local groupIdx = self:_GetGroupIndexByRealItemIndex(realIdx)
  if groupIdx < 0 then
    return false
  end
  local rowWidget = self._wtScrollGridShopItems:GetItemByIndex(groupIdx)
  local slot_idx = self:_GetSlotIndexByRealItemIndex(realIdx, groupIdx)
  if rowWidget and rowWidget._wtGroupShopItemList and rowWidget._wtGroupShopItemList[slot_idx] then
    local itemW = rowWidget._wtGroupShopItemList[slot_idx]
    if itemW and itemW.IsVisible and itemW:IsVisible() then
      itemW:SetCppValue("bIsFocusable", true)
      WidgetUtil.SetUserFocusToWidget(itemW, true)
      return true
    end
  end
  return false
end

-- Original source @ShopArenaContent.lua, lines 305-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_GetSlotIndexByRealItemIndex]
ShopArenaContent.GetSlotIndexByRealItemIndex = function(self, realIdx, groupIdx)
  local group_size = IsHD() and 3 or 2
  return realIdx - (groupIdx - 1) * group_size
end

-- Original source @ShopArenaContent.lua, lines 310-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:AddShutDownListeners]
ShopArenaContent.AddShutDownListeners = function(self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantLvChanged, self._OnMerchantLvChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self._OnMerchantDataFresh, self)
end

-- Original source @ShopArenaContent.lua, lines 316-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:RemoveShutDownListeners]
ShopArenaContent.RemoveShutDownListeners = function(self)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantLvChanged, self._OnMerchantLvChanged)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self._OnMerchantDataFresh)
end

-- Original source @ShopArenaContent.lua, lines 325-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:RefreshWithMixShopItems]
ShopArenaContent.RefreshWithMixShopItems = function(self, curMixShopItems, bForceReset)
  local prevGroupCount = self.curGroupedShopItems and #self.curGroupedShopItems or -1
  self:ResetData()
  self:SetCurMixShopItems(curMixShopItems)
  bForceReset = setdefault(bForceReset, false)
  if bForceReset then
    self:JumpByOffset(0)
  end
  if self._deferOpenUnlockScrollHandle then
    Timer.CancelDelay(self._deferOpenUnlockScrollHandle)
    self._deferOpenUnlockScrollHandle = nil
  end
  self._deferOpenUnlockScrollPending = false
  self._deferOpenUnlockAnimUntilScrolled = false
  local preFlit = Module.Shop.Field:GetShopMainFlitType()
  local exTarget = preFlit == EShopFlitType.ExchangeId and Module.Shop.Field:GetTargetExchangeId() or nil
  if self:_FindFirstNewUnlockGroupPosition1Based() >= 1 and not exTarget then
    self._deferOpenUnlockScrollPending = true
    self._deferOpenUnlockAnimUntilScrolled = true
    self.scrollToEnd = false
  end
  local newGroupCount = self.curGroupedShopItems and #self.curGroupedShopItems or 0
  local bFullRefresh = bForceReset or prevGroupCount ~= newGroupCount
  self:RefreshShopVisibleItems(bFullRefresh)
  local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
  if curShopFlitType == EShopFlitType.ExchangeId then
    local curTargetExchangId = Module.Shop.Field:GetTargetExchangeId()
    self:JumpToTargetItemViewByExchangeId(curTargetExchangId)
  elseif Module.Shop.Field:GetCurSelectedShopItem() then
  end
  if not self.bJumpIntoThisTime and self._deferOpenUnlockScrollPending then
    self:_ScheduleTryAutoScrollToFirstNewUnlock()
  end
end

-- Original source @ShopArenaContent.lua, lines 369-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_IsShopItemPlayableNewUnlockAnim]
ShopArenaContent.IsShopItemPlayableNewUnlockAnim = function(self, shopItem)
  if not (shopItem and not shopItem:GetIsInPanicing() and shopItem:GetIsUnlock()) or not shopItem.exchangeId then
    return false
  end
  local bUnlockNew = Server.ShopServer:GetIsUnlockNewByExchangeId(shopItem.exchangeId)
  if bUnlockNew and Server.ShopServer:IsUnlockExchangeIdInDelayToDelList(shopItem.exchangeId) then
    bUnlockNew = false
  end
  if bUnlockNew and (shopItem.unlockRound or 0) == 0 then
    bUnlockNew = false
  end
  return bUnlockNew
end

-- Original source @ShopArenaContent.lua, lines 384-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_FindFirstNewUnlockGroupPosition1Based]
ShopArenaContent.FindFirstNewUnlockGroupPosition1Based = function(self)
  if not self.curGroupedShopItems then
    return -1
  end
  for position, shopGroupItems in ipairs(self.curGroupedShopItems) do
    local items = shopGroupItems.items
    if items then
      for _, shopItem in ipairs(items) do
        if self:_IsShopItemPlayableNewUnlockAnim(shopItem) then
          return position
        end
      end
    end
  end
  return -1
end

-- Original source @ShopArenaContent.lua, lines 402-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_FindNextGroup1BasedForNewUnlockAfterItem0]
ShopArenaContent.FindNextGroup1BasedForNewUnlockAfterItem0 = function(self, afterItem0)
  if afterItem0 == nil or afterItem0 < 0 or not self.curGroupedShopItems then
    return -1
  end
  local group_size = IsHD() and 3 or 2
  for position = 1, #self.curGroupedShopItems do
    local shopGroupItems = self.curGroupedShopItems[position]
    local items = shopGroupItems and shopGroupItems.items
    if items then
      for slotIndex, shopItem in ipairs(items) do
        local flat0 = (position - 1) * group_size + (slotIndex - 1)
        if afterItem0 < flat0 and self:_IsShopItemPlayableNewUnlockAnim(shopItem) then
          return position
        end
      end
    end
  end
  return -1
end

-- Original source @ShopArenaContent.lua, lines 423-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_ScheduleTryAutoScrollToFirstNewUnlock]
ShopArenaContent.ScheduleTryAutoScrollToFirstNewUnlock = function(self)
  if self._deferOpenUnlockScrollHandle then
    Timer.CancelDelay(self._deferOpenUnlockScrollHandle)
    self._deferOpenUnlockScrollHandle = nil
  end
  self._deferOpenUnlockScrollHandle = Timer.DelayCall(kOpenUnlockUiSettleDelaySec, function(self)
    self._deferOpenUnlockScrollHandle = nil
    if not self or not self._wtScrollGridShopItems then
      if self then
        self._deferOpenUnlockScrollPending = false
        self._deferOpenUnlockAnimUntilScrolled = false
        self.scrollToEnd = true
      end
      return
    end
    self:_TryAutoScrollToFirstNewUnlock()
  end, self)
end

-- Original source @ShopArenaContent.lua, lines 443-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_TryAutoScrollToFirstNewUnlock]
ShopArenaContent.TryAutoScrollToFirstNewUnlock = function(self)
  if self._autUnlockAnimRetryHandle then
    Timer.CancelDelay(self._autUnlockAnimRetryHandle)
    self._autUnlockAnimRetryHandle = nil
  end
  self._unlockCheckWaitScrollLayout = false
  local pos1 = self:_FindFirstNewUnlockGroupPosition1Based()
  if pos1 < 1 or not self._wtScrollGridShopItems then
    self._deferOpenUnlockScrollPending = false
    self._deferOpenUnlockAnimUntilScrolled = false
    self._unlockCheckWaitScrollLayout = false
    self.scrollToEnd = true
    return
  end
  self._deferOpenUnlockScrollPending = false
  self._deferOpenUnlockAnimUntilScrolled = false
  self.curNewUnlockMaskInfoList = {}
  local group0 = pos1 - 1
  self._wtScrollGridShopItems:ScrollToItem(group0, true, true, 10, 0, false)
  self.scrollToEnd = true
  self._unlockCheckWaitScrollLayout = true
  self._autUnlockAnimRetryHandle = Timer.DelayCall(kAfterScrollPlayUnlockAnimDelaySec, function(self)
    if not self or not self._wtScrollGridShopItems then
      if self then
        self._unlockCheckWaitScrollLayout = false
      end
      return
    end
    self._autUnlockAnimRetryHandle = nil
    self._unlockCheckWaitScrollLayout = false
    self.scrollToEnd = true
    self:CheckNewUnlockListAnim()
  end, self)
end

-- Original source @ShopArenaContent.lua, lines 478-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:ResetData]
ShopArenaContent.ResetData = function(self)
  self.curPageLastPosition = 0
  self.calcTime = -1
  self._curSelectedIndex = -1
  self.scrollToEnd = true
  self.curNewUnlockMaskInfoList = {}
  self._showAnimFinishList = setmetatable({}, weakmeta_key)
  self._mapTopRightItemToItemWidget = setmetatable({}, weakmeta_value)
  self.bJumpIntoThisTime = false
  self._unlockR1ScrollDone = false
  self.curLastArenaScrollRow0 = nil
  if self._autUnlockAnimRetryHandle then
    Timer.CancelDelay(self._autUnlockAnimRetryHandle)
    self._autUnlockAnimRetryHandle = nil
  end
  if self._deferOpenUnlockScrollHandle then
    Timer.CancelDelay(self._deferOpenUnlockScrollHandle)
    self._deferOpenUnlockScrollHandle = nil
  end
  self._deferOpenUnlockScrollPending = false
  self._deferOpenUnlockAnimUntilScrolled = false
  self._unlockCheckWaitScrollLayout = false
  if self._chainUnlockScrollHandler then
    Timer.CancelDelay(self._chainUnlockScrollHandler)
    self._chainUnlockScrollHandler = nil
  end
  if self.handler then
    Timer.CancelDelay(self.handler)
    self.handler = nil
  end
end

-- Original source @ShopArenaContent.lua, lines 519-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:JumpByOffset]
ShopArenaContent.JumpByOffset = function(self, offset)
  if offset ~= -1 then
    self._wtScrollGridShopItems:SetScrollOffset(offset, false, true, 15)
    return true
  end
  return false
end

-- Original source @ShopArenaContent.lua, lines 527-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnTargetExchangeIdChanged]
ShopArenaContent.OnTargetExchangeIdChanged = function(self, curTargetExchangId)
  if curTargetExchangId then
    self:JumpToTargetItemViewByExchangeId(curTargetExchangId)
  end
end

-- Original source @ShopArenaContent.lua, lines 533-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:JumpToTargetItemViewByExchangeId]
ShopArenaContent.JumpToTargetItemViewByExchangeId = function(self, curTargetExchangId)
  if not self.curMixShopItems then
    logerror("ShopArenaContent:JumpToTargetItemViewByExchangeId(curTargetExchangId)：self.curMixShopItems is nil")
    return
  end
  local bForceSelect = Module.Shop.Field:GetIsForceSelectTargetExchangeId()
  local jumpIdx = -1
  for idx, shopItem in ipairs(self.curMixShopItems) do
    if shopItem.exchangeId == curTargetExchangId then
      jumpIdx = idx
      self.bJumpIntoThisTime = true
      break
    end
  end
  if 1 <= jumpIdx and self._curSelectedIndex ~= jumpIdx then
    local groupIndex = self:_GetGroupIndexByRealItemIndex(jumpIdx)
    if bForceSelect then
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = jumpIdx
      if 0 <= groupIndex then
        self._wtScrollGridShopItems:ScrollToItem(groupIndex, true, true, 10, 0, false)
      end
      local shopItem = self.curMixShopItems[jumpIdx]
      if shopItem and shopItem.item then
        Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(shopItem.item, true)
      end
      Module.Shop.Field:SetCurSelectedShopItem(shopItem, jumpIdx)
      logwarning("JumpToTargetItemViewByExchangeId 跳转到当前商品并立刻选中 curTargetExchangId:", curTargetExchangId)
    else
      local lastIndex = self._curSelectedIndex
      self._curSelectedIndex = -1
      local shopItem = self.curMixShopItems[lastIndex]
      if shopItem and shopItem.item then
        Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(shopItem.item, false)
      end
      Module.Shop.Field:SetCurSelectedShopItem(nil)
      if 0 <= groupIndex then
        self._wtScrollGridShopItems:ScrollToItem(groupIndex, true, true, 10, 0, false)
      end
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
    local lastGroupIndex = self:_GetGroupIndexByRealItemIndex(lastIndex)
    if 0 <= lastGroupIndex then
      self._wtScrollGridShopItems:RefreshItem(lastGroupIndex)
    end
    Module.Shop.Field:SetCurSelectedShopItem(nil)
    local shopItem = Server.ShopServer:GetShopItemByExchangeId(curTargetExchangId)
    local labelNo1Id, labelNo2Id = Module.Shop.Field:GetCurSelectedLabelNoID()
    logerror("JumpToTargetItemViewByExchangeId 当前商品和页签对不上 curTargetExchangId:", curTargetExchangId, shopItem.item.name, "对应MerchantId：", shopItem.merchantId, "请检查商品所对应页签: ", shopItem.labelNo1, " ", shopItem.labelNo2, "当前页签: ", labelNo1Id, " ", labelNo2Id)
  end
  Module.Shop.Field:SetTargetExchangeId(nil, false)
end

-- Original source @ShopArenaContent.lua, lines 610-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnScrollBoxScrolled]
ShopArenaContent.OnScrollBoxScrolled = function(self)
  if self.guideExchangeIdx and Module.Guide:IsSolMainGuiding() then
    local groupIndex = self:_GetGroupIndexByRealItemIndex(self.guideExchangeIdx)
    if 0 <= groupIndex then
      self._wtScrollGridShopItems:ScrollToItem(groupIndex, true, true, 10, 0, false)
    end
  end
  if self.handler then
    Timer.CancelDelay(self.handler)
    self.handler = nil
  end
  if self._chainUnlockScrollHandler then
    Timer.CancelDelay(self._chainUnlockScrollHandler)
    self._chainUnlockScrollHandler = nil
  end
  self._unlockCheckWaitScrollLayout = false
  self.scrollToEnd = true
end

-- Original source @ShopArenaContent.lua, lines 632-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnFreshIsInPansicing]
ShopArenaContent.OnFreshIsInPansicing = function(self, shopItem)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopArenaContent.lua, lines 636-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnClose]
ShopArenaContent.OnClose = function(self)
  loginfo("ShopArenaContent:OnClose()")
  if self._autUnlockAnimRetryHandle then
    Timer.CancelDelay(self._autUnlockAnimRetryHandle)
    self._autUnlockAnimRetryHandle = nil
  end
  if self._deferOpenUnlockScrollHandle then
    Timer.CancelDelay(self._deferOpenUnlockScrollHandle)
    self._deferOpenUnlockScrollHandle = nil
  end
  if self._chainUnlockScrollHandler then
    Timer.CancelDelay(self._chainUnlockScrollHandler)
    self._chainUnlockScrollHandler = nil
  end
  if self.handler then
    Timer.CancelDelay(self.handler)
    self.handler = nil
  end
  Module.Shop.Field:SetPriorCostItemGid(nil)
  Server.ShopServer:ClearDelayToDelUnlockExchangeIdList()
  self:RemoveAllLuaEvent()
end

-- Original source @ShopArenaContent.lua, lines 660-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:ClearDisableMask]
ShopArenaContent.ClearDisableMask = function(self)
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @ShopArenaContent.lua, lines 666-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnSelectedSItemChanged]
ShopArenaContent.OnSelectedSItemChanged = function(self, shopItem, dataIdx)
  if shopItem == nil or dataIdx == 0 then
    local lastIndex = self._curSelectedIndex
    if self.curMixShopItems and self.curMixShopItems[lastIndex] then
      local lastShopItem = self.curMixShopItems[lastIndex]
      if lastShopItem and lastShopItem.item then
        Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(lastShopItem.item, false)
      end
    end
    self._curSelectedIndex = -1
    Module.Shop.Field:SetPriorCostItemGid(nil)
  else
    local curTargetExchangId = Module.Shop.Field:GetTargetExchangeId()
    if not curTargetExchangId or shopItem.exchangeId ~= curTargetExchangId then
      Module.Shop.Field:SetPriorCostItemGid(nil)
    end
  end
  if self._curSelectedIndex ~= dataIdx then
    local lastIndex = self._curSelectedIndex
    if self.curMixShopItems and self.curMixShopItems[lastIndex] then
      local lastShopItem = self.curMixShopItems[lastIndex]
      if lastShopItem and lastShopItem.item then
        Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(lastShopItem.item, false)
      end
    end
    self._curSelectedIndex = dataIdx
    if shopItem and shopItem.item then
      Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(shopItem.item, true)
    end
  end
end

-- Original source @ShopArenaContent.lua, lines 705-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnItemsUpdateFinished]
ShopArenaContent.OnItemsUpdateFinished = function(self)
  self._isNew = false
  if self._checkAnimTimerHandle then
    Timer.CancelDelay(self._checkAnimTimerHandle)
  end
  self:_AddAllRound0NewUnlockToDelayList()
  if not self._deferOpenUnlockAnimUntilScrolled and not self._unlockCheckWaitScrollLayout then
    self:CheckNewUnlockListAnim()
  end
end

-- Original source @ShopArenaContent.lua, lines 719-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_AddAllRound0NewUnlockToDelayList]
ShopArenaContent.AddAllRound0NewUnlockToDelayList = function(self)
  if not self.curMixShopItems then
    return
  end
  for _, shopItem in ipairs(self.curMixShopItems) do
    if shopItem.exchangeId and (shopItem.unlockRound or 0) == 0 and Server.ShopServer:GetIsUnlockNewByExchangeId(shopItem.exchangeId) then
      Server.ShopServer:DelayToDelUnlockExchangeId(shopItem.exchangeId)
    end
  end
end

-- Original source @ShopArenaContent.lua, lines 730-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:CheckNewUnlockListAnim]
ShopArenaContent.CheckNewUnlockListAnim = function(self)
  if not self.curNewUnlockMaskInfoList or next(self.curNewUnlockMaskInfoList) == nil then
    return
  end
  if not self.scrollToEnd then
    return
  end
  if self._chainUnlockScrollHandler then
    Timer.CancelDelay(self._chainUnlockScrollHandler)
    self._chainUnlockScrollHandler = nil
  end
  if self.handler then
    Timer.CancelDelay(self.handler)
    self.handler = nil
  end
  self.scrollToEnd = false
  local calcTime = 0
  local unlockAniTimeLength = 0
  local lastColumnIndex = -1
  local slotStagger = 0.05
  local minGroupRow1
  for _, m in pairs(self.curNewUnlockMaskInfoList) do
    if m and m.groupRow and m.delta and getfromweak(m.disableMask) and (not minGroupRow1 or minGroupRow1 > m.groupRow) then
      minGroupRow1 = m.groupRow
    end
  end
  minGroupRow1 = minGroupRow1 or 1
  local minGroupRow0 = minGroupRow1 - 1
  local playedGroupUnlockEffByRow = {}
  for _, maskInfo in pairs(self.curNewUnlockMaskInfoList) do
    local disableMask = getfromweak(maskInfo.disableMask)
    if maskInfo.delta and disableMask then
      unlockAniTimeLength = disableMask.WBP_Shop_ItemMaskView_unlockAni:GetEndTime()
      do
        local delta = maskInfo.delta + 0.1
        if disableMask then
          local groupRow0 = (maskInfo.groupRow or 1) - 1
          local relRow0 = groupRow0 - minGroupRow0
          if relRow0 < 0 then
            relRow0 = 0
          end
          local slot0 = (maskInfo.slotIndex or 1) - 1
          local delay = delta * relRow0 + slotStagger * slot0
          local soundRow = relRow0
          local gRow1 = maskInfo.groupRow or 0
          local tempAnimHandler = Timer.DelayCall(delay, function(self)
            disableMask:PlayUnlockNewAnim()
            if maskInfo.bPlayGroupUnlockEff and not playedGroupUnlockEffByRow[gRow1] then
              local arenaRow = getfromweak(maskInfo.arenaRow)
              if arenaRow and arenaRow.PlayUnlockGroupEff then
                arenaRow:PlayUnlockGroupEff(maskInfo.unlockRound)
                playedGroupUnlockEffByRow[gRow1] = true
              end
            end
            Timer.DelayCall(0.2, function(self)
              if soundRow and soundRow ~= lastColumnIndex then
                Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UIShopUnlockItem)
                Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIShopUnlockItem)
                lastColumnIndex = soundRow
              end
            end)
          end, self)
          local calc = delay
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
  local totalWait = calcTime + (unlockAniTimeLength or 0)
  if totalWait < 0.001 then
    totalWait = 0.001
  end
  if self.handler then
    Timer.CancelDelay(self.handler)
    self.handler = nil
  end
  self.handler = Timer.DelayCall(totalWait, function(self)
    self.handler = nil
    if not (self and self._wtScrollGridShopItems) or self.curLastPos == nil then
      if self then
        self.scrollToEnd = true
      end
      return
    end
    local pos1 = self:_FindNextGroup1BasedForNewUnlockAfterItem0(self.curLastPos)
    if 1 <= pos1 then
      self.curNewUnlockMaskInfoList = {}
      self._unlockCheckWaitScrollLayout = true
      self.scrollToEnd = true
      self._wtScrollGridShopItems:ScrollToItem(pos1 - 1, true, true, 10, 0, false)
      if self._chainUnlockScrollHandler then
        Timer.CancelDelay(self._chainUnlockScrollHandler)
      end
      self._chainUnlockScrollHandler = Timer.DelayCall(kAfterScrollPlayUnlockAnimDelaySec, function(s)
        if not s or not s._wtScrollGridShopItems then
          if s then
            s._unlockCheckWaitScrollLayout = false
            s.scrollToEnd = true
          end
          if s then
            s._chainUnlockScrollHandler = nil
          end
          return
        end
        s._chainUnlockScrollHandler = nil
        s._unlockCheckWaitScrollLayout = false
        s.scrollToEnd = true
        s:CheckNewUnlockListAnim()
      end, self)
    else
      self.scrollToEnd = true
    end
  end, self)
end

-- Original source @ShopArenaContent.lua, lines 862-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:GeIstNextUnlockNew]
ShopArenaContent.GeIstNextUnlockNew = function(self)
  if self.curLastPos == nil then
    return false
  end
  return self:_FindNextGroup1BasedForNewUnlockAfterItem0(self.curLastPos) >= 1
end

-- Original source @ShopArenaContent.lua, lines 869-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnScrollToEnd]
ShopArenaContent.OnScrollToEnd = function(self)
  self.scrollToEnd = true
  self:CheckNewUnlockListAnim()
end

-- Original source @ShopArenaContent.lua, lines 875-893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:RefreshShopVisibleItems]
ShopArenaContent.RefreshShopVisibleItems = function(self, bForceFullRefresh)
  self._bNewUnlockAnim = false
  self:ClearNewUnlockAnim()
  local grid = self._wtScrollGridShopItems
  if not grid then
    return
  end
  bForceFullRefresh = setdefault(bForceFullRefresh, false)
  if bForceFullRefresh then
    grid:RefreshAllItems()
  elseif type(grid.RefreshVisibleItems) == "function" then
    grid:RefreshVisibleItems()
  else
    grid:RefreshAllItems()
  end
end

-- Original source @ShopArenaContent.lua, lines 895-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:RemoveMiniTemp]
ShopArenaContent.RemoveMiniTemp = function(self)
  if self._mapitemWidget2MiniTempInstancId then
    for _, miniList in pairs(self._mapitemWidget2MiniTempInstancId) do
      for _, instanceId in pairs(miniList) do
        Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonItemTemplateMini, instanceId)
      end
    end
  end
  self._mapitemWidget2MiniTempInstancId = {}
end

-- Original source @ShopArenaContent.lua, lines 906-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnMerchantLvChanged]
ShopArenaContent.OnMerchantLvChanged = function(self)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopArenaContent.lua, lines 918-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnDeposUpdate]
ShopArenaContent.OnDeposUpdate = function(self)
  Module.Shop.Field:SetPriorCostItemGid(nil)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopArenaContent.lua, lines 923-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnItemInfoUpdate]
ShopArenaContent.OnItemInfoUpdate = function(self, item)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopArenaContent.lua, lines 927-929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnMerchantDataFresh]
ShopArenaContent.OnMerchantDataFresh = function(self, intimacyDeltas)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopArenaContent.lua, lines 931-933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:OnShopFinished]
ShopArenaContent.OnShopFinished = function(self, singlePropMsg)
  self:ClearNewUnlockAnim()
end

-- Original source @ShopArenaContent.lua, lines 935-940.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:_OnUnlockAnimFinished]
ShopArenaContent.OnUnlockAnimFinished = function(self, shopItem)
  if self._mapTopRightItemToItemWidget and self._mapTopRightItemToItemWidget[shopItem] and self._mapTopRightItemToItemWidget[shopItem].EnableComponent then
    self._mapTopRightItemToItemWidget[shopItem]:EnableComponent(EComp.TopRightIconText, true)
  end
end

-- Original source @ShopArenaContent.lua, lines 943-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:ClearNewUnlockAnim]
ShopArenaContent.ClearNewUnlockAnim = function(self, position)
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

-- Original source @ShopArenaContent.lua, lines 961-965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:Update]
ShopArenaContent.Update = function(self, dt)
  if not self._bRefreshFinished then
  end
end

-- Original source @ShopArenaContent.lua, lines 967-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent][string:RefreshScrollGridBox]
ShopArenaContent.RefreshScrollGridBox = function(self)
  if self._wtScrollGridShopItems then
    self._wtScrollGridShopItems:Visible()
    if not self._bRefreshFinished then
      self._bRefreshFinished = ShopViewLogic.SetScrollGridBoxFixedSize(self._wtScrollGridShopItems, self.ItemViewHeightOverrideHD, self.ItemViewHeightOverrideMobile)
    end
    if self._bRefreshFinished then
      self._wtScrollGridShopItems:ScrollToStart(false, false, 0)
      self:RefreshShopVisibleItems(true)
      loginfo("ShopMysteryContent:RefreshScrollGridBox 设置好啦")
    end
  end
end

return ShopArenaContent
