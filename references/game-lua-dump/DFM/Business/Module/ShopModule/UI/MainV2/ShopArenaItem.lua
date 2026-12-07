-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem
-- Debug sources: @ShopArenaItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopArenaItem = {}

-- Original source @ShopArenaItem.lua, lines 17-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:Ctor]
ShopArenaItem.Ctor = function(self)
  self._wtLimitGroupNameTxt = self:Wnd("DFTextBlock_Title", UITextBlock)
  self._wtLimitGroupPanel = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtGroupDesTipCheckBox = self:Wnd("WBP_DFCommonCheckInstruction", DFCheckBoxOnly)
  self._wtDesTipAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowDesTips, self._OnHideDesTips)
  self._wtLock = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  if DFHD_LUA == 1 then
    self._wtGroupDesTipCheckBox:ClearSound()
  else
    self._wtGroupDesTipCheckBox:SetCallback(self._OnCheckStateChanged, self)
  end
  self._wtGroupShopItemList = {
    [1] = self:Wnd("WBP_ShopItemTemplate", IVCommonItemTemplate),
    [2] = self:Wnd("WBP_ShopItemTemplate_1", IVCommonItemTemplate),
    [3] = self:Wnd("WBP_ShopItemTemplate_2", IVCommonItemTemplate)
  }
  self._wtGamepadParent = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._wtThirdShopItemCanvas = self:Wnd("DFCanvasPanel_5", UIWidgetBase)
  self._mapItemWidgetToArenaShopItem = setmetatable({}, weakmeta_key)
  self._mapitemWidget2MiniTempInstancId = setmetatable({}, weakmeta_key)
end

-- Original source @ShopArenaItem.lua, lines 42-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:FreshItem]
ShopArenaItem.FreshItem = function(self, position, groupItemList, curSelectedIndex)
  self:SetGroupInfo(groupItemList)
  local curSelItemIdx = curSelectedIndex
  self._curNewUnlockMaskInfoListForGroup = {}
  local group_size = IsHD() and 3 or 2
  if groupItemList.items then
    for index, shopItemWidget in ipairs(self._wtGroupShopItemList) do
      local shopItem = groupItemList.items[index]
      if shopItem then
        shopItemWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        shopItemWidget:InitItem(shopItem.item)
        shopItemWidget:SetAnchorIfOverFlow()
        local realItemIndex = (position - 1) * group_size + index
        
        local function _IsThisShopItemSelected()
          local curSel = Module.Shop.Field:GetCurSelectedShopItem()
          if not curSel or not shopItem then
            return false
          end
          if curSel == shopItem then
            return true
          end
          if curSel.exchangeId and shopItem.exchangeId and curSel.exchangeId == shopItem.exchangeId then
            return true
          end
          return false
        end
        
        local isSelected = _IsThisShopItemSelected()
        if shopItem.item then
          Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(shopItem.item, isSelected)
        end
        local OnWidgetClickedIns = CreateCallBack(function(self, item, clickItemView)
          if not WidgetUtil.IsGamepad() then
            if not _IsThisShopItemSelected() then
              curSelItemIdx = realItemIndex
              Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, true)
              Module.Shop.Field:SetCurSelectedShopItem(shopItem, realItemIndex)
            else
              curSelItemIdx = -1
              Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, false)
              Module.Shop.Field:SetCurSelectedShopItem(nil)
            end
          else
            Module.Shop.Config.evtShopMerchantContentClick:Invoke()
          end
        end, self, shopItem.item)
        shopItemWidget:BindClickCallback(OnWidgetClickedIns)
        shopItemWidget:RemoveShopSelectedEvent()
        shopItemWidget:AddShopSelectedEvent()
        if IsHD() then
          shopItemWidget:RemoveEvent("OnAddedToFocusPathEvent")
          local OnAddedToFocusPathEvent = CreateCallBack(function(self, item)
            if WidgetUtil.IsGamepad() and curSelItemIdx ~= realItemIndex then
              local lastIndex = curSelItemIdx
              curSelItemIdx = realItemIndex
              Module.CommonWidget.Config.Events.evtItemSetSelected:Invoke(item, true)
              Module.Shop.Field:SetCurSelectedShopItem(shopItem, realItemIndex)
            end
          end, self, shopItem.item)
          shopItemWidget:Event("OnAddedToFocusPathEvent", OnAddedToFocusPathEvent, self)
        end
        if WidgetUtil.IsGamepad() then
          if curSelItemIdx == -1 then
            curSelItemIdx = 1
          end
          if curSelItemIdx == realItemIndex then
            shopItemWidget:SetCppValue("bIsFocusable", true)
            WidgetUtil.SetUserFocusToWidget(shopItemWidget, true)
            Module.Shop.Field:SetCurSelectedShopItem(shopItem, realItemIndex)
          end
        end
        self:_FreshMaskShow(position, shopItemWidget, shopItem, realItemIndex, groupItemList, index)
        local iconTextNameComp = shopItemWidget:FindOrAdd(EComp.TopLeftTwoLineText, UIName2ID.IVTextQualityComponent, EIVSlotPos.TopLeft)
        if iconTextNameComp then
          iconTextNameComp:RefreshComponent()
        else
          logerror("ShopArenaItem:FreshItem iconTextNameComp 创建失败")
        end
        ShopViewLogic.SetAnchorIfOverFlow(shopItemWidget)
        shopItemWidget:EnableComponent(EComp.TopLeftIconText, false)
        shopItemWidget:EnableComponent(EComp.TopLeftTwoLineText, true)
        self:_SetCostInfo(shopItemWidget, shopItem)
      else
        shopItemWidget:SetVisibility(ESlateVisibility.Collapsed)
        if not IsHD() and index == 3 then
          self._wtThirdShopItemCanvas:SetVisibility(ESlateVisibility.Collapsed)
        end
      end
    end
  end
  return curSelItemIdx, self._curNewUnlockMaskInfoListForGroup
end

-- Original source @ShopArenaItem.lua, lines 164-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:_SetCostInfo]
ShopArenaItem.SetCostInfo = function(self, itemWidget, shopItem)
  local optType = shopItem:GetExchangeType()
  if optType == EShopOptType.Exchange then
    if not (self._mapItemWidgetToArenaShopItem and self._mapItemWidgetToArenaShopItem[itemWidget]) or self._mapItemWidgetToArenaShopItem[itemWidget] ~= shopItem then
      self._mapItemWidgetToArenaShopItem[itemWidget] = shopItem
      local exchangePriceComp = itemWidget:FindOrAdd(EComp.BottomRightHb, UIName2ID.IVHbComponent, EIVSlotPos.BottomRight)
      if exchangePriceComp then
        if self._mapitemWidget2MiniTempInstancId[itemWidget] then
          for _, instanceId in pairs(self._mapitemWidget2MiniTempInstancId[itemWidget]) do
            Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonItemTemplateMini, instanceId)
          end
        end
        self._mapitemWidget2MiniTempInstancId[itemWidget] = {}
        local costItemIdNumList = shopItem:GetCostList()
        local maxNum = 2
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
            subItemUI:EnableComponent(EComp.TopLeftIconText, false)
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
        logerror("ShopArenaItem:_SetCostInfo exchangePriceComp 创建失败305")
      end
    else
      local exchangePriceComp = itemWidget:FindOrAdd(EComp.BottomRightHb, UIName2ID.IVHbComponent, EIVSlotPos.BottomRight)
      if exchangePriceComp then
        local costItemIdNumList = shopItem:GetCostList()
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
      local normalPrice = shopItem:GetShopPropBuyPrice()
      local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopItem.item.id)
      local iconPath = ECurrencyClientType2ImgPath[currencyClientType]
      iconTextPriceComp:ShowIconAndText(iconPath, MathUtil.GetNumberFormatStr(normalPrice))
      local bEnough = shopItem:GetIsCostEnough()
      if bEnough then
        iconTextPriceComp:SetCornerStyle()
      else
        iconTextPriceComp:SetTextColorAndOpacity(Facade.ColorManager:GetSlateColor("LightNegative"))
      end
    else
      logerror("ShopMerchantContent:_FreshPriceSelectShow iconTextPriceComp 创建失败561")
    end
    itemWidget:EnableComponent(EComp.BottomRightHb, false)
    itemWidget:EnableComponent(EComp.BottomRightIconText, true)
  end
end

-- Original source @ShopArenaItem.lua, lines 267-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:RemoveMiniTemp]
ShopArenaItem.RemoveMiniTemp = function(self)
  if self._mapitemWidget2MiniTempInstancId then
    for _, miniList in pairs(self._mapitemWidget2MiniTempInstancId) do
      for _, instanceId in pairs(miniList) do
        Facade.UIManager:RemoveSubUI(self, UIName2ID.IVCommonItemTemplateMini, instanceId)
      end
    end
  end
  self._mapitemWidget2MiniTempInstancId = setmetatable({}, weakmeta_key)
end

-- Original source @ShopArenaItem.lua, lines 278-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:SetGroupInfo]
ShopArenaItem.SetGroupInfo = function(self, groupItemList)
  local bShowGroupName = groupItemList.bShowGroupName
  if bShowGroupName and groupItemList.groupType > 0 then
    self._wtLimitGroupPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:SetType(0)
    local group_config = Facade.TableManager:GetRowByKey("MallGroupArena", groupItemList.groupType)
    self.groupDescription = group_config and group_config.GroupDescription or "没有配置该限购组文本"
    local param = {
      group_name = group_config and group_config.GroupName or "没有配置该限购组文本",
      curNum = groupItemList.curNum,
      totalNum = groupItemList.totalNum
    }
    local nameTxt = StringUtil.Key2StrFormat(Module.Shop.Config.Loc.LimitGroupName, param)
    self._wtLimitGroupNameTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtLimitGroupNameTxt:SetText(nameTxt)
    self._wtLock:SetVisibility(groupItemList.isUnlock and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtLimitGroupPanel:SetVisibility(ESlateVisibility.Collapsed)
    self:SetType(1)
  end
end

-- Original source @ShopArenaItem.lua, lines 300-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:_FreshMaskShow]
ShopArenaItem.FreshMaskShow = function(self, position, itemWidget, shopItem, realItemIndex, groupItemList, slotIndex)
  if itemWidget:GetDMInstanceId() then
    Facade.UIManager:RemoveSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetDMInstanceId())
    itemWidget:SetDMInstanceId(nil)
  end
  if not shopItem:GetIsInPanicing() and shopItem:GetIsUnlock() then
    local bUnlockNew = Server.ShopServer:GetIsUnlockNewByExchangeId(shopItem.exchangeId)
    if bUnlockNew and Server.ShopServer:IsUnlockExchangeIdInDelayToDelList(shopItem.exchangeId) then
      bUnlockNew = false
    end
    local unlockRound = shopItem.unlockRound or 0
    if bUnlockNew and unlockRound == 0 then
      Server.ShopServer:DelayToDelUnlockExchangeId(shopItem.exchangeId)
      bUnlockNew = false
    end
    if bUnlockNew then
      local disableMask, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetMaskParent(), nil, shopItem)
      disableMask = getfromweak(disableMask)
      itemWidget:SetDMInstanceId(instanceId)
      itemWidget:SetDisableMaskOffset(disableMask)
      local bPlayGroupEff = 0 < (unlockRound or 0) and groupItemList and groupItemList.bShowGroupName and groupItemList.isUnlock and 0 < (groupItemList.groupType or 0)
      table.insert(self._curNewUnlockMaskInfoListForGroup, {
        exchangeId = shopItem.exchangeId,
        pos = realItemIndex,
        groupRow = position,
        slotIndex = slotIndex or 1,
        delta = itemWidget.BP_unlockNewDelta,
        disableMask = makeweak(disableMask),
        unlockRound = unlockRound,
        bPlayGroupUnlockEff = bPlayGroupEff,
        arenaRow = makeweak(self)
      })
    else
      local isOverLimit = shopItem:IsArenaShopGroupMaxLimit()
      if not shopItem:GetIsSufficient() or isOverLimit then
        local disableMask, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetMaskParent(), nil, shopItem)
        disableMask = getfromweak(disableMask)
        itemWidget:SetDMInstanceId(instanceId)
        itemWidget:SetDisableMaskOffset(disableMask)
      end
    end
  else
    local disableMask, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ShopItemDisableMaskView, itemWidget:GetMaskParent(), nil, shopItem)
    disableMask = getfromweak(disableMask)
    itemWidget:SetDMInstanceId(instanceId)
    itemWidget:SetDisableMaskOffset(disableMask)
  end
end

-- Original source @ShopArenaItem.lua, lines 380-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:PlayUnlockGroupEff]
ShopArenaItem.PlayUnlockGroupEff = function(self, unlockRound)
  if (unlockRound or 0) <= 0 then
    return
  end
  self:PlayAnimation(self.WBP_SOLChallenge_ShopMerchantContentItem_unlock, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @ShopArenaItem.lua, lines 387-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:OnShowBegin]
ShopArenaItem.OnShowBegin = function(self)
  self:_InitializeGamepadFeature()
end

-- Original source @ShopArenaItem.lua, lines 391-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:OnHideBegin]
ShopArenaItem.OnHideBegin = function(self)
  self:_DisableGamepadFeature()
end

-- Original source @ShopArenaItem.lua, lines 395-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:OnHide]
ShopArenaItem.OnHide = function(self)
  self._mapItemWidgetToArenaShopItem = setmetatable({}, weakmeta_key)
  self:_OnHideDesTips()
end

-- Original source @ShopArenaItem.lua, lines 400-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:OnClose]
ShopArenaItem.OnClose = function(self)
end

-- Original source @ShopArenaItem.lua, lines 403-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:_InitializeGamepadFeature]
ShopArenaItem.InitializeGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._itemNavGroup then
    self._itemNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtGamepadParent, self, "Hittest")
    if self._itemNavGroup and self._wtMainItemTemplete then
      self._itemNavGroup:AddNavWidgetToArray(self._wtMainItemTemplete)
      self._itemNavGroup:AddNavWidgetToArray(self._wtGroupShopItemList[1])
      self._itemNavGroup:AddNavWidgetToArray(self._wtGroupShopItemList[2])
      self._itemNavGroup:AddNavWidgetToArray(self._wtGroupShopItemList[3])
    end
  end
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._itemNavGroup)
end

-- Original source @ShopArenaItem.lua, lines 421-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:_DisableGamepadFeature]
ShopArenaItem.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  self._itemNavGroup = nil
end

-- Original source @ShopArenaItem.lua, lines 428-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:_OnShowDesTips]
ShopArenaItem.OnShowDesTips = function(self)
  self:_OnHideDesTips()
  self._desTipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self.groupDescription, self._wtDesTipAnchor)
end

-- Original source @ShopArenaItem.lua, lines 433-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:_OnHideDesTips]
ShopArenaItem.OnHideDesTips = function(self)
  if self._desTipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._desTipHandle, self._wtDesTipAnchor)
    self._desTipHandle = nil
  end
end

-- Original source @ShopArenaItem.lua, lines 441-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:_OnCheckStateChanged]
ShopArenaItem.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDesTips()
  else
    self:_OnHideDesTips()
  end
end

-- Original source @ShopArenaItem.lua, lines 449-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopArenaItem][string:OnDeactivate]
ShopArenaItem.OnDeactivate = function(self)
  self:RemoveMiniTemp()
end

return ShopArenaItem
