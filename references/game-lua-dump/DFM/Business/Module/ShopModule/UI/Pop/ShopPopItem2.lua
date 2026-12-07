-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2
-- Debug sources: @ShopPopItem2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopPopItem2 = {}

-- Original source @ShopPopItem2.lua, lines 20-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:Ctor]
ShopPopItem2.Ctor = function(self)
  self._wtCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtCheckBox:Event("OnCheckStateChanged", self._OnCheckChanged, self)
  self._wtMainItemTempleteSlot = self:Wnd("DFNamedSlot_67", UIWidgetBase)
  self._wtExchangeCostItemList = {
    [1] = self:Wnd("WBP_CommonItemTemplate_1", IVCommonItemTemplate),
    [2] = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate),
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
  self._wtTitleTxt = self:Wnd("DFTextBlock_157", UITextBlock)
  self._wtGamepadParent = self:Wnd("DFCanvasPanel_179", UIWidgetBase)
end

-- Original source @ShopPopItem2.lua, lines 59-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:OnInitExtraData]
ShopPopItem2.OnInitExtraData = function(self, sItemInfo, bNeedCheckBox)
  self.sItemInfo = sItemInfo
  self.shopItem = sItemInfo.shopItem
  self.curBuyNum = sItemInfo.targetNum
  self.bNeedCheckBox = bNeedCheckBox
  if self.sItemInfo.shopItem and self.sItemInfo.shopItem:TryGetLimitType() ~= MallLimitType.Unlimit and self.sItemInfo.shopItem:TryGetLimitType() ~= MallLimitType.Life then
    self:AddLimitItemMinuteTimer()
    Server.ShopServer:SetLimitClicker(true)
  end
end

-- Original source @ShopPopItem2.lua, lines 76-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:OnShowBegin]
ShopPopItem2.OnShowBegin = function(self)
  self:RefreshShopPopItem()
  self:_InitializeGamepadFeature()
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopItemReGenerated, self._OnShopItemReGenerated, self)
  self:AddLuaEvent(Module.Shop.Config.evtCheckShopPopItem, self._OnCheckShopPopItem, self)
end

-- Original source @ShopPopItem2.lua, lines 84-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:OnHideBegin]
ShopPopItem2.OnHideBegin = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopItemReGenerated, self._OnShopItemReGenerated)
  self:RemoveLuaEvent(Module.Shop.Config.evtCheckShopPopItem, self._OnCheckShopPopItem)
  Server.ShopServer:SetLimitClicker(false)
  self:_DisableGamepadFeature()
end

-- Original source @ShopPopItem2.lua, lines 92-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:_InitializeGamepadFeature]
ShopPopItem2.InitializeGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._itemNavGroup then
    self._itemNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtGamepadParent, self, "Hittest")
    if self._itemNavGroup then
      self._itemNavGroup:AddNavWidgetToArray(self._wtCheckBox)
      if self._wtMainItemTemplete then
        self._itemNavGroup:AddNavWidgetToArray(self._wtMainItemTemplete)
        self._itemNavGroup:AddNavWidgetToArray(self._wtExchangeCostItemList[1])
        self._itemNavGroup:AddNavWidgetToArray(self._wtExchangeCostItemList[2])
        self._itemNavGroup:AddNavWidgetToArray(self._wtExchangeCostItemList[3])
        self._itemNavGroup:AddNavWidgetToArray(self._wtExchangeCostItemList[4])
      end
      self._itemNavGroup:AddNavWidgetToArray(self._wtCompleteBtn)
    end
  end
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._itemNavGroup)
end

-- Original source @ShopPopItem2.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:_DisableGamepadFeature]
ShopPopItem2.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  self._itemNavGroup = nil
end

-- Original source @ShopPopItem2.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:OnHide]
ShopPopItem2.OnHide = function(self)
  self:RemoveLimitMinuteTimer()
end

-- Original source @ShopPopItem2.lua, lines 124-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:OnClose]
ShopPopItem2.OnClose = function(self)
  loginfo("ShopPopItem:OnClose")
  Facade.UIManager:RemoveSubUI(self, UIName2ID.IVShopItemTemplate, 1)
  self._wtMainItemTemplete = nil
end

-- Original source @ShopPopItem2.lua, lines 133-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:AddLimitItemMinuteTimer]
ShopPopItem2.AddLimitItemMinuteTimer = function(self)
  self:RemoveLimitMinuteTimer()
  self.limitMinuteTimer = Timer:NewIns(1, -1)
  self.limitMinuteTimer:AddListener(self.LimitItemUpdate, self)
  self.limitMinuteTimer:Start()
end

-- Original source @ShopPopItem2.lua, lines 140-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:RemoveLimitMinuteTimer]
ShopPopItem2.RemoveLimitMinuteTimer = function(self)
  if self.limitMinuteTimer then
    self.limitMinuteTimer:Release()
    self.limitMinuteTimer = nil
  end
end

-- Original source @ShopPopItem2.lua, lines 147-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:LimitItemUpdate]
ShopPopItem2.LimitItemUpdate = function(self)
  local localTimeStamp = Facade.ClockManager:GetLocalTimestamp()
  local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(localTimeStamp)
  if self.lastMinute then
    if self.lastMinute ~= min then
      self.lastMinute = min
      self:SetDescView()
    end
  else
    self.lastMinute = min
  end
end

-- Original source @ShopPopItem2.lua, lines 166-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:_OnShopItemReGenerated]
ShopPopItem2.OnShopItemReGenerated = function(self)
  self:RefreshShopPopItem()
end

-- Original source @ShopPopItem2.lua, lines 171-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:RefreshShopPopItem]
ShopPopItem2.RefreshShopPopItem = function(self)
  self.sItemInfo.isUnlocked = self.sItemInfo.shopItem:GetIsUnlock()
  self.sItemInfo.isSufficient = self.sItemInfo.shopItem:GetIsSufficient()
  self:SetMainItem()
  self:SetTitle()
  self:SetCostItems()
  self:SetDescView()
  self:SetCheckBox()
end

-- Original source @ShopPopItem2.lua, lines 181-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetTitle]
ShopPopItem2.SetTitle = function(self)
  if self.sItemInfo and self.sItemInfo.title then
    self._wtTitleTxt:SetText(self.sItemInfo.title)
    self._wtTitleTxt:SelfHitTestInvisible()
  else
    self._wtTitleTxt:Collapsed()
  end
end

-- Original source @ShopPopItem2.lua, lines 190-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetMainItem]
ShopPopItem2.SetMainItem = function(self)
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
        num = self.curBuyNum * self.shopItem.tradeContentCount,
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

-- Original source @ShopPopItem2.lua, lines 249-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetCostItems]
ShopPopItem2.SetCostItems = function(self)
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

-- Original source @ShopPopItem2.lua, lines 263-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetCostItem]
ShopPopItem2.SetCostItem = function(self, itemWidget, costItemNumInfo)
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
    if 0 < self.curBuyNum then
      needNum = needNum * self.curBuyNum
    end
    iconTextPriceComp:ShowTextOnly(findTotalNum .. "/" .. needNum)
    local itemBottomTextColor = findTotalNum < needNum and Facade.ColorManager:GetSlateColor("LightNegative") or Facade.ColorManager:GetSlateColor("Basic_White")
    iconTextPriceComp:SetTextColorAndOpacity(itemBottomTextColor)
    iconTextPriceComp:EnableComponent(true)
    itemWidget:Visible()
  end
end

-- Original source @ShopPopItem2.lua, lines 287-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetDescView]
ShopPopItem2.SetDescView = function(self)
  if self.sItemInfo then
    local isUnlocked = self.sItemInfo.shopItem:GetIsUnlock()
    local isSufficient = self.sItemInfo.shopItem:GetIsSufficient()
    local isCostItemEnough = self.sItemInfo.shopItem:GetIsCostEnough()
    local isAuctionResourceEnough = self.sItemInfo.auctionResourceEnough
    self:UpdateDescByState(isUnlocked, isSufficient, isCostItemEnough, isAuctionResourceEnough)
  end
end

-- Original source @ShopPopItem2.lua, lines 297-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:UpdateDescByState]
ShopPopItem2.UpdateDescByState = function(self, isUnlocked, isSufficient, isCostItemEnough, isAuctionResourceEnough)
  if not isUnlocked then
    self._wtUnlockPanel:Collapsed()
    self._wtLockPanel:SelfHitTestInvisible()
    self._wtLockLevelTxt:SetText(self.shopItem:GetUnlockLvText(true))
    self:SetMaskView(false)
    return
  end
  if not isSufficient then
    self._wtUnlockPanel:SelfHitTestInvisible()
    self._wtLockPanel:Collapsed()
    self._wtSoldOutTxt:SelfHitTestInvisible()
    self._wtCompleteBtn:Collapsed()
    self._wtPriceTxt:SelfHitTestInvisible()
    self._wtPriceTxt:SetText(self.shopItem:TryGetLimitTimeStr(true))
    self:SetMaskView(true)
    return
  end
  if not isCostItemEnough then
    self._wtLockPanel:Collapsed()
    self._wtUnlockPanel:SelfHitTestInvisible()
    self._wtSoldOutTxt:Collapsed()
    self._wtCompleteBtn:SelfHitTestInvisible()
    self._wtCompleteBtn:SetMainTitle(Module.Shop.Config.Loc.SupplyBtnTitle)
    self._wtPriceTxt:SelfHitTestInvisible()
    self:SetPriceTxt()
    self:SetMaskView(false)
    return
  end
  self._wtLockPanel:Collapsed()
  self._wtUnlockPanel:SelfHitTestInvisible()
  self._wtSoldOutTxt:Collapsed()
  self._wtCompleteBtn:Collapsed()
  self._wtPriceTxt:SelfHitTestInvisible()
  self:SetPriceTxt()
  self:SetMaskView(false)
end

-- Original source @ShopPopItem2.lua, lines 342-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetMaskView]
ShopPopItem2.SetMaskView = function(self, bNeedMask)
  if self._wtMainItemTemplete then
    local maskComponent = self._wtMainItemTemplete:FindOrAdd(EComp.GreyMask, UIName2ID.IVGreyMask, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    if maskComponent then
      self._wtMainItemTemplete:EnableComponent(EComp.GreyMask, bNeedMask)
    end
  end
end

-- Original source @ShopPopItem2.lua, lines 351-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetPriceTxt]
ShopPopItem2.SetPriceTxt = function(self)
  if self.sItemInfo then
    local shopItemAuctionPrice = self.sItemInfo.shopItemAuctionPrice
    local costItemPrice = self.sItemInfo.costItemPrice
    local auctionResourceEnough = self.sItemInfo.auctionResourceEnough
    local auctionMainItemEnough = self.sItemInfo.auctionMainItemEnough
    if auctionResourceEnough and auctionMainItemEnough then
      local diffPercent = math.ceil(math.abs(shopItemAuctionPrice - costItemPrice) / shopItemAuctionPrice * 100)
      local formatStr
      if shopItemAuctionPrice < costItemPrice then
        formatStr = Module.Shop.Config.Loc.OverValueStr
      else
        formatStr = Module.Shop.Config.Loc.LessValueStr
      end
      self._wtPriceTxt:SetText(StringUtil.Key2StrFormat(formatStr, {value = costItemPrice, diffPercent = diffPercent}))
    elseif auctionResourceEnough then
      logwarning("ShopPopItem:SetPriceTxt 拍卖行主item资源不足, 显示costItems拍卖行价格")
      self._wtPriceTxt:SetText(StringUtil.Key2StrFormat(Module.Shop.Config.Loc.NoCompareValueStr, {value = costItemPrice}))
    elseif auctionMainItemEnough then
      logwarning("ShopPopItem:SetPriceTxt 拍卖行主costItem资源不足,显示主item拍卖行价格")
      self._wtPriceTxt:SetText(StringUtil.Key2StrFormat(Module.Shop.Config.Loc.NoCompareValueStr, {value = shopItemAuctionPrice}))
    else
      logwarning("ShopPopItem:SetPriceTxt 拍卖行资源不足")
      self._wtPriceTxt:SetText(Module.Shop.Config.Loc.NoAuctionPriceStr)
    end
  end
end

-- Original source @ShopPopItem2.lua, lines 387-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:SetCheckBox]
ShopPopItem2.SetCheckBox = function(self)
  if self.sItemInfo.bNeedCheckBox then
    self._wtCheckBox:SelfHitTestInvisible()
    if self.sItemInfo.isUnlocked and self.sItemInfo.isSufficient then
      if self.sItemInfo.isSelected then
        self._wtCheckBox:SetCheckedState(ECheckBoxState.Checked)
      else
      end
      self._canbeChecked = true
    else
      local function fCanbeChecked()
        if not self.sItemInfo.isUnlocked then
          Module.CommonTips:ShowSimpleTip(self.shopItem:GetUnlockLvText(true))
        elseif not self.sItemInfo.isSufficient then
          Module.CommonTips:ShowSimpleTip(self.shopItem:TryGetLimitTimeStr())
        end
        self._wtCheckBox:SetCheckedState(ECheckBoxState.Undetermined)
        return false
      end
      
      self._wtCheckBox:SetCanBeChecked(fCanbeChecked, self)
      self._wtCheckBox:SetCheckedState(ECheckBoxState.Undetermined)
      self._wtCheckBox:SelfHitTestInvisible()
      self._canbeChecked = false
    end
  else
    self._wtCheckBox:Collapsed()
  end
end

-- Original source @ShopPopItem2.lua, lines 456-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:_OnCompleteExchangeItems]
ShopPopItem2.OnCompleteExchangeItems = function(self)
  Module.Shop:TryCompleteExchangeCostItemList(self.shopItem, self.curBuyNum)
end

-- Original source @ShopPopItem2.lua, lines 464-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:_OnCheckChanged]
ShopPopItem2.OnCheckChanged = function(self, bChecked)
  if self._canbeChecked and self.shopItem then
    self.sItemInfo.isSelected = bChecked
    Module.Shop.Config.evtCheckShopPopItem:Invoke(self.sItemInfo, bChecked)
  else
    self._wtCheckBox:SetCheckedState(ECheckBoxState.Undetermined)
  end
end

-- Original source @ShopPopItem2.lua, lines 473-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.Pop.ShopPopItem2][string:_OnCheckShopPopItem]
ShopPopItem2.OnCheckShopPopItem = function(self, sItemInfo, bChecked)
  if bChecked and self.shopItem and self.shopItem ~= sItemInfo.shopItem and self.shopItem:GetItemID() == sItemInfo.shopItem:GetItemID() and self.sItemInfo.isSelected then
    self.sItemInfo.isSelected = false
    self._wtCheckBox:SetCheckedState(ECheckBoxState.Unchecked)
    Module.Shop.Config.evtCheckShopPopItem:Invoke(self.sItemInfo, self.sItemInfo.isSelected)
  end
end

return ShopPopItem2
