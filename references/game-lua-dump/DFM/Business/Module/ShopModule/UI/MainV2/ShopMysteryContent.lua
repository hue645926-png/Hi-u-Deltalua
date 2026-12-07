-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent
-- Debug sources: @ShopMysteryContent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMysteryContent = {}

-- Original source @ShopMysteryContent.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:Ctor]
ShopMysteryContent.Ctor = function(self)
  self._wtScrollGridShopItems = UIUtil.WndScrollGridBox(self, "ScrollGridBox_shop", self.OnGetItemCount, self.OnProcessItemWidget, self.OnItemsUpdateFinished)
  self._curSelectedIndex = -1
  self._itemAnimHandlers = {}
  self._showAnimFinishList = setmetatable({}, weakmeta_key)
  self._mapItemWidgetToMysteryShopItem = setmetatable({}, weakmeta_key)
  self._mapitemWidget2MiniTempInstancId = setmetatable({}, weakmeta_key)
end

-- Original source @ShopMysteryContent.lua, lines 28-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnOpen]
ShopMysteryContent.OnOpen = function(self)
  if DFHD_LUA == 1 then
    self._wtScrollGridShopItems:SetCppValue("ItemFixedSize", self.BP_V2dItemSizePC)
  else
    self._wtScrollGridShopItems:SetCppValue("ItemFixedSize", self.BP_V2dItemSizeM)
  end
  self:AddShutDownListeners()
end

-- Original source @ShopMysteryContent.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnShowBegin]
ShopMysteryContent.OnShowBegin = function(self)
  self:AddLuaEvent(Module.Shop.Config.evtSelectedMItemChanged, self._OnSelectedMItemChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtShopMysteryDoRaffle, self.OnMysteryDoRaffle, self)
  self:AddLuaEvent(Module.Shop.Config.evtCurMerchanLabelIdChanged, self.OnCurLabelChanged, self)
end

-- Original source @ShopMysteryContent.lua, lines 43-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnShow]
ShopMysteryContent.OnShow = function(self)
  if not self._bRefreshFinished then
    LuaTickController:Get():RegisterTick(self)
  end
end

-- Original source @ShopMysteryContent.lua, lines 50-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnHideBegin]
ShopMysteryContent.OnHideBegin = function(self)
  self:RemoveLuaEvent(Module.Shop.Config.evtSelectedMItemChanged, self._OnSelectedMItemChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtShopMysteryDoRaffle, self.OnMysteryDoRaffle)
  self:RemoveLuaEvent(Module.Shop.Config.evtCurMerchanLabelIdChanged, self.OnCurLabelChanged)
end

-- Original source @ShopMysteryContent.lua, lines 62-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnHide]
ShopMysteryContent.OnHide = function(self)
  self._mapItemWidgetToMysteryShopItem = setmetatable({}, weakmeta_key)
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @ShopMysteryContent.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnActivate]
ShopMysteryContent.OnActivate = function(self)
  self:AddShutDownListeners()
end

-- Original source @ShopMysteryContent.lua, lines 71-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnDeactivate]
ShopMysteryContent.OnDeactivate = function(self)
  self:RemoveShutDownListeners()
  self:RemoveMiniTemp()
  self._curSelectedIndex = -1
end

-- Original source @ShopMysteryContent.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:AddShutDownListeners]
ShopMysteryContent.AddShutDownListeners = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantLvChanged, self._OnMerchantLvChanged, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self._OnMerchantDataFresh, self)
  self:AddLuaEvent(Module.Shop.Config.evtFreshShopItemList, self._OnMerchantDataFresh, self)
end

-- Original source @ShopMysteryContent.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:RemoveShutDownListeners]
ShopMysteryContent.RemoveShutDownListeners = function(self)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantLvChanged, self._OnMerchantLvChanged)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self._OnMerchantDataFresh)
  self:RemoveLuaEvent(Module.Shop.Config.evtFreshShopItemList, self._OnMerchantDataFresh)
end

-- Original source @ShopMysteryContent.lua, lines 91-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnClose]
ShopMysteryContent.OnClose = function(self)
  loginfo("ShopMysteryContent:OnClose()")
  self._showAnimFinishList = setmetatable({}, weakmeta_key)
  self:RemoveAllLuaEvent()
end

-- Original source @ShopMysteryContent.lua, lines 97-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:_OnSelectedMItemChanged]
ShopMysteryContent.OnSelectedMItemChanged = function(self, mysteryItem, dataIdx)
  local lastIndex = self._curSelectedIndex
  self._curSelectedIndex = dataIdx - 1
  if self._curSelectedIndex > 0 then
    Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(mysteryItem.item, true)
  end
end

-- Original source @ShopMysteryContent.lua, lines 109-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnCurLabelChanged]
ShopMysteryContent.OnCurLabelChanged = function(self)
  self._isMystery = Module.Shop.Field:GetIsMystery()
  if not self._isMystery then
    self:StopAnimation(self.WBP_Shop_MerchantContent_huan)
  end
end

-- Original source @ShopMysteryContent.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:_OnMerchantLvChanged]
ShopMysteryContent.OnMerchantLvChanged = function(self)
  self:RefreshShopVisibleItems()
end

-- Original source @ShopMysteryContent.lua, lines 135-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:RefreshWithmysteryShopItems]
ShopMysteryContent.RefreshWithmysteryShopItems = function(self, curMysteryShopItems, bForceReset)
  self:Reset()
  self._curMysteryShopItems = curMysteryShopItems or {}
  self:RefreshShopVisibleItems()
end

-- Original source @ShopMysteryContent.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:Reset]
ShopMysteryContent.Reset = function(self)
  self._curMysteryShopItems = {}
  self._wtScrollGridShopItems:SetScrollOffset(0, false, true, 15)
end

-- Original source @ShopMysteryContent.lua, lines 146-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnMysteryDoRaffle]
ShopMysteryContent.OnMysteryDoRaffle = function(self)
  if self:IsVisible() then
    self:PlayAnimation(self.WBP_Shop_MerchantContent_huan, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
  end
end

-- Original source @ShopMysteryContent.lua, lines 152-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnAnimFinished]
ShopMysteryContent.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Shop_MerchantContent_huan then
    loginfo("wlw self.WBP_Shop_MerchantContent_huan")
  end
end

-- Original source @ShopMysteryContent.lua, lines 159-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:_OnTargetMysteryShopItemIdChanged]
ShopMysteryContent.OnTargetMysteryShopItemIdChanged = function(self, curItemId)
  if curItemId then
    self:JumpToTargetItemViewByItemId(curItemId)
  end
end

-- Original source @ShopMysteryContent.lua, lines 165-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:JumpToTargetItemViewByItemId]
ShopMysteryContent.JumpToTargetItemViewByItemId = function(self, curItemId)
  if not self._curMysteryShopItems then
    return
  end
  local bForceSelect = true
  local jumpIdx = -1
  for idx, mysteryShopItem in ipairs(self._curMysteryShopItems) do
    if mysteryShopItem.itemId == curItemId then
      jumpIdx = idx - 1
      break
    end
  end
  if jumpIdx and self._curSelectedIndex ~= jumpIdx then
    local lastIndex = self._curSelectedIndex
    self._curSelectedIndex = jumpIdx
    self._wtScrollGridShopItems:ScrollToItem(jumpIdx, true, true, 10, 0, false)
    local mysteryItem = self._curMysteryShopItems[jumpIdx + 1]
    if mysteryItem and mysteryItem.item then
      Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(mysteryItem.item, true)
    end
    Module.Shop.Field:SetCurSelectedMysteryShopItem(mysteryItem, jumpIdx + 1)
    logwarning("JumpToTargetItemViewByItemId 跳转到当前商品并立刻选中 curTargetExchangId:", curTargetExchangId)
  else
    local lastIndex = self._curSelectedIndex
    self._curSelectedIndex = -1
    local mysteryItem = self._curMysteryShopItems[jumpIdx + 1]
    if mysteryItem and mysteryItem.item then
      Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(mysteryItem.item, false)
    end
    Module.Shop.Field:SetCurSelectedMysteryShopItem(nil)
  end
end

-- Original source @ShopMysteryContent.lua, lines 205-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnGetItemCount]
ShopMysteryContent.OnGetItemCount = function(self)
  if not self._bRefreshFinished then
    return 0
  end
  local count = self._curMysteryShopItems and #self._curMysteryShopItems or 0
  return count
end

-- Original source @ShopMysteryContent.lua, lines 211-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:TryFocusGamepadLastSelectedItemWidget]
ShopMysteryContent.TryFocusGamepadLastSelectedItemWidget = function(self)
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

-- Original source @ShopMysteryContent.lua, lines 228-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnProcessItemWidget]
ShopMysteryContent.OnProcessItemWidget = function(self, position, itemWidget)
  local mysteryShopItem = self._curMysteryShopItems[position + 1]
  if mysteryShopItem then
    itemWidget:InitItem(mysteryShopItem.item)
    local OnWidgetClickedIns = CreateCallBack(function(self, item, clickItemView)
      if not WidgetUtil.IsGamepad() then
        if self._curSelectedIndex ~= position then
          local lastIndex = self._curSelectedIndex
          self._curSelectedIndex = position
          Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, true)
          Module.Shop.Field:SetCurSelectedMysteryShopItem(mysteryShopItem, position + 1)
        else
          local lastIndex = self._curSelectedIndex
          self._curSelectedIndex = -1
          Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, false)
          Module.Shop.Field:SetCurSelectedMysteryShopItem(nil)
        end
      else
        ShopConfig.evtShopMysteryContentClick:Invoke()
      end
    end, self, mysteryShopItem.item)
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
          Module.Shop.Field:SetCurSelectedMysteryShopItem(mysteryShopItem, position + 1)
        end
      end, self, mysteryShopItem.item)
      itemWidget:Event("OnAddedToFocusPathEvent", OnAddedToFocusPathEvent, self)
    end
    local bSelected = self._curSelectedIndex == position
    self:OnShopPostRefreshFunc(position, itemWidget, mysteryShopItem, bSelected)
  else
    logerror("ShopMysteryContent:Missing type info for position", position)
  end
end

-- Original source @ShopMysteryContent.lua, lines 291-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnShopPostRefreshFunc]
ShopMysteryContent.OnShopPostRefreshFunc = function(self, position, itemWidget, mysteryShopItem, bSelected)
  self:_FreshShopInfoShow(itemWidget, mysteryShopItem)
  self:_FreshPriceSelectShow(position, itemWidget, mysteryShopItem, bSelected)
  self:_FreshMaskShow(position, itemWidget, mysteryShopItem)
  self:_FreshAnimShow(position, itemWidget)
end

-- Original source @ShopMysteryContent.lua, lines 298-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:_FreshShopInfoShow]
ShopMysteryContent.FreshShopInfoShow = function(self, itemWidget, mysteryShopItem)
  local item = mysteryShopItem.item
  local iconTextCountComp = itemWidget:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
  if iconTextCountComp then
    local limitStr = Module.Shop.Config.Loc.ItemNumRemainDay
    if item:CheckIsBind() then
      iconTextCountComp:ShowIconAndText("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ItemProp_Icon_0001.Common_ItemProp_Icon_0001'", string.format(limitStr, item.num))
    else
      iconTextCountComp:ShowTextOnly(string.format(limitStr, item.num))
    end
    if mysteryShopItem:GetIsSufficient() then
      iconTextCountComp:SetCornerStyle()
      itemWidget:EnableComponent(EComp.BottomLeftIconText, true)
    else
      itemWidget:EnableComponent(EComp.BottomLeftIconText, false)
    end
    if item:CheckIsBind() then
      itemWidget:EnableComponent(EComp.BottomLeftIconText, true)
    end
  else
    logerror("ShopMysteryContent:_FreshShopInfoShow iconTextCountComp 创建失败")
  end
  local iconTextNameComp = itemWidget:FindOrAdd(EComp.TopLeftTwoLineText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  if iconTextNameComp then
    iconTextNameComp:RefreshComponent()
  else
    logerror("ShopMysteryContent:_FreshShopInfoShow iconTextNameComp 创建失败")
  end
  ShopViewLogic.SetAnchorIfOverFlow(itemWidget)
  itemWidget:EnableComponent(EComp.TopLeftIconText, false)
  itemWidget:EnableComponent(EComp.TopLeftTwoLineText, true)
  local needShowNum = mysteryShopItem.tradeContentCount > 1
  if needShowNum then
    local shopPropNum = string.format(Module.CommonWidget.Config.Loc.MultiplyStr, mysteryShopItem.tradeContentCount)
    if iconTextNameComp then
      iconTextNameComp:SetSecondText(true, shopPropNum)
    else
      logerror("ShopMysteryContent:_FreshShopInfoShow iconTextContentNumComp 创建失败")
    end
  else
    iconTextNameComp:SetSecondText(false)
  end
  if mysteryShopItem.isGreatEarn then
    local topRightComp = itemWidget:FindOrAdd(EComp.TopRightWeaponBP, UIName2ID.GreatEarn, EIVSlotPos.TopRight, EIVCompOrder.Order1)
    if topRightComp then
      topRightComp:SetComponentFullSize()
      if not topRightComp:IsAnimationPlaying(topRightComp.WBP_SlotComp_Diamond_reflash) then
        topRightComp:PlayAnimation(topRightComp.WBP_SlotComp_Diamond_reflash, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      end
    else
      logerror("ShopMysteryContent:_FreshShopInfoShow topRightComp 创建失败")
    end
    itemWidget:EnableComponent(EComp.TopRightWeaponBP, true)
  else
    itemWidget:EnableComponent(EComp.TopRightWeaponBP, false)
  end
end

-- Original source @ShopMysteryContent.lua, lines 384-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:_FreshPriceSelectShow]
ShopMysteryContent.FreshPriceSelectShow = function(self, position, itemWidget, mysteryShopItem, bSelected)
  local item = mysteryShopItem.item
  itemWidget:SetSelected(item, bSelected)
  local optType = mysteryShopItem:GetExchangeType()
  if optType == EShopOptType.Exchange then
    if not (self._mapItemWidgetToMysteryShopItem and self._mapItemWidgetToMysteryShopItem[itemWidget]) or self._mapItemWidgetToMysteryShopItem[itemWidget] ~= mysteryShopItem then
      self._mapItemWidgetToMysteryShopItem[itemWidget] = mysteryShopItem
      local exchangePriceComp = itemWidget:FindOrAdd(EComp.BottomRightHb, UIName2ID.IVHbComponent, EIVSlotPos.BottomRight)
      if exchangePriceComp then
        if self._mapitemWidget2MiniTempInstancId[itemWidget] then
          for _, instanceId in pairs(self._mapitemWidget2MiniTempInstancId[itemWidget]) do
            Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonItemTemplateMini, instanceId)
          end
        end
        self._mapitemWidget2MiniTempInstancId[itemWidget] = {}
        local costItemIdNumList = mysteryShopItem:GetCostList()
        local maxNum = 4
        local curNum = 0
        for _, costItemNumInfo in ipairs(costItemIdNumList) do
          local weakUIIns, instanceId = Module.CommonWidget:CreateIVCommonItemTemplateMini(self, exchangePriceComp._wtHb, nil, nil)
          table.insert(self._mapitemWidget2MiniTempInstancId[itemWidget], instanceId)
          local subItemUI = getfromweak(weakUIIns)
          if subItemUI then
            subItemUI:ChangeDefaultMode(Module.CommonWidget.Config.EIVItemViewMode.CommonViewItemViewE)
            local item = ItemBase:New(costItemNumInfo.itemId, costItemNumInfo.num)
            subItemUI:InitItem(item)
            exchangePriceComp.Slot:SetAutoSize(true)
            subItemUI:SetRootSize(72, 72)
            subItemUI:SetPadding(FMargin(0, 0, 6, 0))
            local leftIcon = subItemUI:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft, EIVCompOrder.Order1)
            subItemUI:EnableComponent(EComp.BottomLeftIconText, false)
            local bItemEnough = ShopHelperTool.GetIsItemEnough(costItemNumInfo.itemId, costItemNumInfo.num)
            local rigthNumTb = subItemUI:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
            subItemUI:EnableComponent(EComp.BottomRightIconText, false)
            if subItemUI.BP_SetIsEnoughStyle then
              subItemUI:BP_SetIsEnoughStyle(bItemEnough)
            end
            if IsHD() then
              subItemUI:SetCppValue("bIsFocusable", false)
            end
          end
          curNum = curNum + 1
          if maxNum <= curNum then
            break
          end
        end
      else
        logerror("ShopMysteryContent:_FreshPriceSelectShow exchangePriceComp 创建失败305")
      end
    else
      local exchangePriceComp = itemWidget:FindOrAdd(EComp.BottomRightHb, UIName2ID.IVHbComponent, EIVSlotPos.BottomRight)
      if exchangePriceComp then
        local costItemIdNumList = mysteryShopItem:GetCostList()
        local subItemUIList = exchangePriceComp:GetHbAllChildren()
        for idx, costItemInfo in ipairs(costItemIdNumList) do
          local bItemEnough = ShopHelperTool.GetIsItemEnough(costItemInfo.itemId, costItemInfo.num)
          if subItemUIList[idx] and subItemUIList[idx].BP_SetIsEnoughStyle then
            subItemUIList[idx]:BP_SetIsEnoughStyle(bItemEnough)
          end
        end
      else
        logerror("ShopMysteryContent:_FreshPriceSelectShow exchangePriceComp 创建失败320")
      end
    end
    itemWidget:EnableComponent(EComp.BottomRightHb, true)
    itemWidget:EnableComponent(EComp.BottomRightIconText, false)
  elseif optType == EShopOptType.Purchase then
    local iconTextPriceComp = itemWidget:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
    if iconTextPriceComp then
      local costItemInfo = mysteryShopItem:GetCostList()[1]
      if costItemInfo then
        local iconPath = ECurrencyClientType2ImgPath[ECurrencyClientType.OnlyUnBind]
        iconTextPriceComp:ShowIconAndText(iconPath, MathUtil.GetNumberFormatStr(costItemInfo.num))
        local bEnough = mysteryShopItem:GetIsCostItemEnough(costItemInfo.itemId, costItemInfo.num)
        if bEnough then
          iconTextPriceComp:SetCornerStyle()
        else
          iconTextPriceComp:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor(self.slateColorDisableStr))
        end
      else
        logerror("ShopMysteryContent:_FreshPriceSelectShow iconTextPriceComp 直购消耗没有")
      end
    else
      logerror("ShopMysteryContent:_FreshPriceSelectShow iconTextPriceComp 创建失败561")
    end
    itemWidget:EnableComponent(EComp.BottomRightHb, false)
    itemWidget:EnableComponent(EComp.BottomRightIconText, true)
  end
end

-- Original source @ShopMysteryContent.lua, lines 491-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:_FreshMaskShow]
ShopMysteryContent.FreshMaskShow = function(self, position, itemWidget, mysteryShopItem)
  itemWidget:RemoveShopDisableMask()
  local item = mysteryShopItem.item
  if mysteryShopItem.bought then
    itemWidget:CreateShopDisableMask(mysteryShopItem)
  end
end

-- Original source @ShopMysteryContent.lua, lines 499-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:_FreshAnimShow]
ShopMysteryContent.FreshAnimShow = function(self, position, itemWidget)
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

-- Original source @ShopMysteryContent.lua, lines 519-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:OnItemsUpdateFinished]
ShopMysteryContent.OnItemsUpdateFinished = function(self)
end

-- Original source @ShopMysteryContent.lua, lines 523-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:RefreshShopVisibleItems]
ShopMysteryContent.RefreshShopVisibleItems = function(self)
  self._wtScrollGridShopItems:RefreshVisibleItems()
end

-- Original source @ShopMysteryContent.lua, lines 527-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:RemoveMiniTemp]
ShopMysteryContent.RemoveMiniTemp = function(self)
  if self._mapitemWidget2MiniTempInstancId then
    for _, miniList in pairs(self._mapitemWidget2MiniTempInstancId) do
      for _, instanceId in pairs(miniList) do
        Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonItemTemplateMini, instanceId)
      end
    end
  end
  self._mapitemWidget2MiniTempInstancId = setmetatable({}, weakmeta_key)
end

-- Original source @ShopMysteryContent.lua, lines 538-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:Update]
ShopMysteryContent.Update = function(self, dt)
  if not self._bRefreshFinished then
    self:RefreshScrollGridBox()
  end
end

-- Original source @ShopMysteryContent.lua, lines 544-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryContent][string:RefreshScrollGridBox]
ShopMysteryContent.RefreshScrollGridBox = function(self)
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

return ShopMysteryContent
