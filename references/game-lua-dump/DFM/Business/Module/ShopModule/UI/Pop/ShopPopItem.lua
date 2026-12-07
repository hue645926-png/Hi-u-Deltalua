-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem
-- Debug sources: @ShopPopItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPopItem = {}

-- Original source @ShopPopItem.lua, lines 26-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:Ctor]
ShopPopItem.Ctor = function(self)
  self._wtCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtCheckBox:Event("OnCheckStateChanged", self._OnCheckChanged, self)
  self._wtMainItemTempleteSlot = self:Wnd("DFNamedSlot_67", UIWidgetBase)
  self._wtExchangeCostItemList = {
    [1] = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate),
    [2] = self:Wnd("WBP_CommonItemTemplate_1", IVCommonItemTemplate),
    [3] = self:Wnd("WBP_CommonItemTemplate_2", IVCommonItemTemplate),
    [4] = self:Wnd("WBP_CommonItemTemplate_3", IVCommonItemTemplate)
  }
  self._wtUnlockPanel = self:Wnd("DFVerticalBox_0", UIWidgetBase)
  self._wtPriceTxt = self:Wnd("DFRichTextBlock_1", UITextBlock)
  self._wtCompleteBtn = self:Wnd("WBP_CommonButtonV3S1_91", DFCommonButtonOnly)
  self._wtCompleteBtn:Event("OnClicked", self._OnCompleteExchangeItems, self)
  self._wtLockPanel = self:Wnd("DFHorizontalBox_99", UIWidgetBase)
  self._wtLockLevelTxt = self:Wnd("DFTextBlock_122", UITextBlock)
  self._wtSoldOutTxt = self:Wnd("DFTextBlock_133", UITextBlock)
  self._wtExchangeImg1 = self:Wnd("DFImage_378", UIWidgetBase)
  self._wtExchangeImg2 = self:Wnd("DFImage", UIWidgetBase)
end

-- Original source @ShopPopItem.lua, lines 52-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:InitShopPopItem]
ShopPopItem.InitShopPopItem = function(self, itemId, num, bNeedCheckBox, fRegCheckFunc, fFailFunc, bPurchaseItem)
  if not itemId then
    return
  end
  self.itemId = itemId
  self.curBuyNum = num
  self.fRegCheckFunc = fRegCheckFunc
  self.fFailFunc = fFailFunc
  self.bNeedCheckBox = setdefault(bNeedCheckBox, false)
  self._isPurchaseItem = setdefault(bPurchaseItem, false)
  local shopItemList = Server.ShopServer:GetShopItemListById(itemId)
  if shopItemList then
    for _, shopItem in pairs(shopItemList) do
      if bPurchaseItem and shopItem:GetExchangeType() == EShopOptType.Purchase or not bPurchaseItem and shopItem:GetExchangeType() == EShopOptType.Exchange then
        self.shopItem = shopItem
        if self.shopItem and self.shopItem.item.num == 0 then
          self:AddLimitItemMinuteTimer()
          Server.ShopServer:SetLimitClicker(true)
        end
      end
    end
  end
end

-- Original source @ShopPopItem.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:OnShow]
ShopPopItem.OnShow = function(self)
  self:RefreshShopPopItem()
end

-- Original source @ShopPopItem.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:OnShowBegin]
ShopPopItem.OnShowBegin = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate, self)
end

-- Original source @ShopPopItem.lua, lines 89-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:OnHideBegin]
ShopPopItem.OnHideBegin = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate)
  Server.ShopServer:SetLimitClicker(false)
end

-- Original source @ShopPopItem.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:OnHide]
ShopPopItem.OnHide = function(self)
  self:RemoveLimitMinuteTimer()
end

-- Original source @ShopPopItem.lua, lines 98-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:AddLimitItemMinuteTimer]
ShopPopItem.AddLimitItemMinuteTimer = function(self)
  self:RemoveLimitMinuteTimer()
  self.limitMinuteTimer = Timer:NewIns(1, -1)
  self.limitMinuteTimer:AddListener(self.LimitItemUpdate, self)
  self.limitMinuteTimer:Start()
end

-- Original source @ShopPopItem.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:RemoveLimitMinuteTimer]
ShopPopItem.RemoveLimitMinuteTimer = function(self)
  if self.limitMinuteTimer then
    self.limitMinuteTimer:Release()
    self.limitMinuteTimer = nil
  end
end

-- Original source @ShopPopItem.lua, lines 112-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:LimitItemUpdate]
ShopPopItem.LimitItemUpdate = function(self)
  local localTimeStamp = Facade.ClockManager:GetLocalTimestamp()
  local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(localTimeStamp)
  if self.lastMinute then
    if self.lastMinute ~= min then
      self.lastMinute = min
      self:SetItemStyle()
    end
  else
    self.lastMinute = min
  end
end

-- Original source @ShopPopItem.lua, lines 125-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:OnClose]
ShopPopItem.OnClose = function(self)
  loginfo("ShopPopItem:OnClose")
  Facade.UIManager:RemoveSubUI(self, UIName2ID.IVShopItemTemplate, 1)
  self._wtMainItemTemplete = nil
end

-- Original source @ShopPopItem.lua, lines 131-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:RefreshShopPopItem]
ShopPopItem.RefreshShopPopItem = function(self)
  self:SetMainItem()
  self:SetCostItems()
  self:SetItemStyle()
  self:SetCheckBox(self.bNeedCheckBox)
end

-- Original source @ShopPopItem.lua, lines 138-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:SetMainItem]
ShopPopItem.SetMainItem = function(self)
  if self.shopItem and self._wtMainItemTempleteSlot then
    if not self._wtMainItemTemplete then
      local weakItemTemp = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonItemTemplate, self._wtMainItemTempleteSlot, 1)
      if weakItemTemp then
        self._wtMainItemTemplete = getfromweak(weakItemTemp)
      end
    end
    if self._wtMainItemTemplete then
      local item = self.shopItem.item
      self._wtMainItemTemplete:InitItem(item)
      local bottomRightTxt = self._wtMainItemTemplete:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRightText, EIVCompOrder.Order1)
      bottomRightTxt:ShowTextOnly(StringUtil.Key2StrFormat(Module.Shop.Config.Loc.Suffix, {
        num = self.curBuyNum,
        propName = item.name
      }))
      if 1 < self.curBuyNum then
        self._wtMainItemTemplete:EnableComponent(EComp.BottomRightIconText, true)
      else
        self._wtMainItemTemplete:EnableComponent(EComp.BottomRightIconText, false)
      end
      local iconTextCountComp = self._wtMainItemTemplete:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
      if self.shopItem:GetIsSufficient() then
        iconTextCountComp:SetCornerStyle()
        if item.num == -1 then
          iconTextCountComp:ShowTextOnly(Module.Shop.Config.Loc.ItemNumSufficient)
          self._wtMainItemTemplete:EnableComponent(EComp.BottomLeftIconText, false)
        else
          local limitType = self.shopItem:TryGetLimitType()
          local str = limitType and MapLimitType2Str[limitType] and MapLimitType2Str[limitType] or Module.Shop.Config.Loc.ItemNumRemain
          if limitType == MallLimitType.HasNum then
            local perStr = shopItem:TryGetHasNumLimitTypePercent()
            iconTextCountComp:ShowTextOnly(string.format(str, perStr))
          else
            iconTextCountComp:ShowTextOnly(string.format(str, item.num))
          end
          self._wtMainItemTemplete:EnableComponent(EComp.BottomLeftIconText, true)
        end
      else
        self._wtMainItemTemplete:EnableComponent(EComp.BottomLeftIconText, false)
      end
      local needShowNum = 1 < self.shopItem.tradeContentCount
      if needShowNum then
        local shopPropNum = string.format(Module.CommonWidget.Config.Loc.MultiplyStr, self.shopItem.tradeContentCount)
        local iconTextContentNumComp = self._wtMainItemTemplete:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight, EIVCompOrder.DefaultOrder)
        iconTextContentNumComp:ShowTextOnly(shopPropNum)
        iconTextContentNumComp:RefreshComponent()
        self._wtMainItemTemplete:EnableComponent(EComp.TopRightIconText, true)
      else
        self._wtMainItemTemplete:EnableComponent(EComp.TopRightIconText, false)
      end
    end
  end
end

-- Original source @ShopPopItem.lua, lines 197-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:SetCostItems]
ShopPopItem.SetCostItems = function(self)
  if self._isPurchaseItem then
    return
  end
  if self.shopItem and self._wtExchangeCostItemList then
    local costItemIdNumList = self.shopItem:GetCostList()
    local costItemNum = 4 < #costItemIdNumList and 4 or #costItemIdNumList
    for idx, itemWidget in pairs(self._wtExchangeCostItemList) do
      if idx <= costItemNum then
        self:SetCostItem(itemWidget, costItemIdNumList[idx])
      else
        itemWidget:Collapsed()
      end
    end
  end
end

-- Original source @ShopPopItem.lua, lines 212-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:SetCostItem]
ShopPopItem.SetCostItem = function(self, itemWidget, costItemNumInfo)
  if itemWidget then
    local item = ItemBase:New(costItemNumInfo.itemId, costItemNumInfo.num)
    itemWidget:InitItem(item)
    local ownItemList = Server.InventoryServer:GetItemsById(item.id)
    local needNum = item.num
    local findTotalNum = 0
    for _, item in pairs(ownItemList) do
      findTotalNum = findTotalNum + item.num
    end
    local iconTextPriceComp = itemWidget:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRightText, EIVCompOrder.Order1)
    iconTextPriceComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Custom)
    needNum = needNum * self.curBuyNum
    iconTextPriceComp:ShowTextOnly(findTotalNum .. "/" .. needNum)
    local itemBottomTextColor = findTotalNum < needNum and Facade.ColorManager:GetSlateColor("LightNegative") or Facade.ColorManager:GetSlateColor("Basic_White")
    iconTextPriceComp:SetTextColorAndOpacity(itemBottomTextColor)
    iconTextPriceComp:EnableComponent(true)
    itemWidget:Visible()
  end
end

-- Original source @ShopPopItem.lua, lines 234-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:SetItemStyle]
ShopPopItem.SetItemStyle = function(self)
  if self.shopItem then
    local costItemIdNumInfoList = self.shopItem:GetCostList()
    local bCostItemsEnough = true
    for _, costItemNumInfo in pairs(costItemIdNumInfoList) do
      local bItemEnough = ShopHelperTool.GetIsItemEnough(costItemNumInfo.itemId, costItemNumInfo.num * self.curBuyNum)
      bCostItemsEnough = bCostItemsEnough and bItemEnough
      if not bCostItemsEnough then
        break
      end
    end
    if self._isPurchaseItem then
      self:UpdateDescByState(ExchangeItemState.Purchas)
      return
    end
    if not self.shopItem:GetIsUnlock() then
      self:UpdateDescByState(ExchangeItemState.LockExhcangeShopItem)
      return
    end
    if not self.shopItem:GetIsSufficient() then
      self:UpdateDescByState(ExchangeItemState.SellOut)
      return
    end
    if not bCostItemsEnough then
      loginfo("ShopPopItem:SetItemStyle 材料不够", "itemName = ", self.shopItem.item.name, "itemId = ", self.shopItem.item.id)
      self:UpdateDescByState(ExchangeItemState.CostItemNotEnough)
      return
    else
      loginfo("ShopPopItem:SetItemStyle 材料充足", "itemName = ", self.shopItem.item.name, "itemId = ", self.shopItem.item.id)
      self:UpdateDescByState(ExchangeItemState.CostItemEnough)
      return
    end
  end
end

-- Original source @ShopPopItem.lua, lines 274-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:UpdateDescByState]
ShopPopItem.UpdateDescByState = function(self, state)
  state = setdefault(state, ExchangeItemState.CostItemEnough)
  if state == ExchangeItemState.CostItemEnough then
    self._wtLockPanel:Collapsed()
    self._wtUnlockPanel:SelfHitTestInvisible()
    self._wtSoldOutTxt:Collapsed()
    self._wtCompleteBtn:Collapsed()
    self._wtPriceTxt:SelfHitTestInvisible()
    self:SetPriceTxt()
    self:SetMaskView(false)
  elseif state == ExchangeItemState.CostItemNotEnough then
    self._wtLockPanel:Collapsed()
    self._wtUnlockPanel:SelfHitTestInvisible()
    self._wtSoldOutTxt:Collapsed()
    self._wtCompleteBtn:SelfHitTestInvisible()
    self._wtCompleteBtn:SetMainTitle(Module.Shop.Config.Loc.SupplyBtnTitle)
    self._wtPriceTxt:SelfHitTestInvisible()
    self:SetPriceTxt()
    self:SetMaskView(false)
  elseif state == ExchangeItemState.LockExhcangeShopItem then
    self._wtUnlockPanel:Collapsed()
    self._wtLockPanel:SelfHitTestInvisible()
    self._wtLockLevelTxt:SetText(self.shopItem:GetUnlockLvText(true))
    self:SetMaskView(false)
  elseif state == ExchangeItemState.SellOut then
    self._wtUnlockPanel:SelfHitTestInvisible()
    self._wtLockPanel:Collapsed()
    self._wtSoldOutTxt:SelfHitTestInvisible()
    self._wtCompleteBtn:Collapsed()
    self._wtPriceTxt:SelfHitTestInvisible()
    self._wtPriceTxt:SetText(self.shopItem:TryGetLimitTimeStr(true))
    self:SetMaskView(true)
  elseif state == ExchangeItemState.Purchas then
    self._wtExchangeImg1:Collapsed()
    self._wtExchangeImg2:Collapsed()
  end
end

-- Original source @ShopPopItem.lua, lines 313-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:SetMaskView]
ShopPopItem.SetMaskView = function(self, bNeedMask)
  if self._wtMainItemTemplete then
    local maskComponent = self._wtMainItemTemplete:FindOrAdd(EComp.GreyMask, UIName2ID.IVGreyMask, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    if maskComponent then
      self._wtMainItemTemplete:EnableComponent(EComp.GreyMask, bNeedMask)
    end
  end
end

-- Original source @ShopPopItem.lua, lines 322-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:SetPriceTxt]
ShopPopItem.SetPriceTxt = function(self)
  local channel, purchasePrice = Module.ComparePrice:SimpleComparePrice(self.shopItem.item.id)
  purchasePrice = (purchasePrice or 0) * self.shopItem.tradeContentCount
  local totalExchangePrice = ShopLogic.GetCostItemSimpleComparePrice(self.shopItem)
  if purchasePrice == 0 then
    self._wtPriceTxt:SetText(StringUtil.Key2StrFormat(Module.Shop.Config.Loc.NoCompareValueStr, {value = totalExchangePrice}))
  else
    local diffPercent = math.ceil(math.abs(purchasePrice - totalExchangePrice) / purchasePrice * 100)
    local formatStr
    if purchasePrice < totalExchangePrice then
      formatStr = Module.Shop.Config.Loc.OverValueStr
    else
      formatStr = Module.Shop.Config.Loc.LessValueStr
    end
    self._wtPriceTxt:SetText(StringUtil.Key2StrFormat(formatStr, {value = totalExchangePrice, diffPercent = diffPercent}))
  end
end

-- Original source @ShopPopItem.lua, lines 340-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:SetCheckBox]
ShopPopItem.SetCheckBox = function(self, bNeedCheckBox)
  local isUnlock = self.shopItem:GetIsUnlock()
  local isSufficient = self.shopItem:GetIsSufficient()
  self._canbeChecked = true
  if self.shopItem then
    if isUnlock and isSufficient then
      if bNeedCheckBox then
        self._wtCheckBox:SelfHitTestInvisible()
        self._wtCheckBox:SetCheckedState(ECheckBoxState.Checked)
      else
        self._wtCheckBox:Collapsed()
      end
      self:_OnCheckChanged(true)
    elseif bNeedCheckBox then
      local function fCanbeChecked()
        if not isUnlock then
          Module.CommonTips:ShowSimpleTip(self.shopItem:GetUnlockLvText(true))
        else
          Module.CommonTips:ShowSimpleTip(self.shopItem:TryGetLimitTimeStr())
        end
        self._wtCheckBox:SetCheckedState(ECheckBoxState.Undetermined)
        return false
      end
      
      self._wtCheckBox:SetCanBeChecked(fCanbeChecked, self)
      self._wtCheckBox:SetCheckedState(ECheckBoxState.Undetermined)
      self._wtCheckBox:SelfHitTestInvisible()
      self._canbeChecked = false
    else
      self._wtCheckBox:Collapsed()
      self:OnShopPopItemFailed(isUnlock, isSufficient)
    end
  end
end

-- Original source @ShopPopItem.lua, lines 377-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:_OnCompleteExchangeItems]
ShopPopItem.OnCompleteExchangeItems = function(self)
  Module.Shop:TryCompleteExchangeCostItemList(self.shopItem, self.curBuyNum)
end

-- Original source @ShopPopItem.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:_OnDeposUpdate]
ShopPopItem.OnDeposUpdate = function(self)
end

-- Original source @ShopPopItem.lua, lines 385-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:_OnCheckChanged]
ShopPopItem.OnCheckChanged = function(self, bChecked)
  if self._canbeChecked then
    if self.fRegCheckFunc and self.shopItem then
      self.fRegCheckFunc(self.shopItem, bChecked)
    else
      loginfo("ShopPopItem:_OnCheckChanged(bChecked) not self.fRegCheckFunc or self.shopItem")
    end
  end
end

-- Original source @ShopPopItem.lua, lines 396-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem][string:OnShopPopItemFailed]
ShopPopItem.OnShopPopItemFailed = function(self, bUnlock, bSufficient)
  bUnlock = setdefault(bUnlock, true)
  bSufficient = setdefault(bSufficient, true)
  if self.fFailFunc then
    self.fFailFunc(self.shopItem, bUnlock, bSufficient)
  end
end

return ShopPopItem
