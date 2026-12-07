-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow
-- Debug sources: @NewExtSelectionWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NewExtSelectionWindow = {}

-- Original source @NewExtSelectionWindow.lua, lines 38-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:Ctor]
NewExtSelectionWindow.Ctor = function(self)
  self._bindIndex = 0
  self._targetShowItemDatas = {}
  self._targetShowShopItemDatas = {}
  self._lastSelectIndex = 0
  self._cacheIndex2Cell = {}
  self._allItem = {}
  self._cellsInOrder = {}
  self._wtMainWindow = self:Wnd("wtMainWindow", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._CloseSelf, self)
  self._wtMainWindow:BindCloseCallBack(fCallbackIns)
  self._wtWarehouseList = self:Wnd("wtWarehouseList", UIWidgetBase)
  self._wtShopList = self:Wnd("wtShopList", UIWidgetBase)
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "wtWaterFallList", self._OnGetItemCount, self._OnProcessItemWidget)
  self._itemIcon = self:Wnd("wtItemIcon", UIImage)
  self._itemIcon:Collapsed()
  self._wtEquipExtBoxBtn = self:Wnd("wtCommonButtonV1S1", DFCommonButtonOnly)
  self._wtEquipExtBoxBtn:Collapsed()
  self._wtExpansionWindow = self:Wnd("CanvasPanel_58", UIWidgetBase)
  self._wtNothingPanel = self:Wnd("EmptySlot", UIWidgetBase)
  self._wtItemDetailBp = self:Wnd("wtItemDetailBp")
  self._wtItemDetailBp:SetPriceVisible(false)
end

-- Original source @NewExtSelectionWindow.lua, lines 74-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_OnGetItemCount]
NewExtSelectionWindow.OnGetItemCount = function(self)
  local warehouseNum = #self._targetShowItemDatas
  local shopNum = 1
  local finalNum = math.max(warehouseNum + shopNum, 2)
  return finalNum
end

-- Original source @NewExtSelectionWindow.lua, lines 83-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_OnProcessItemWidget]
NewExtSelectionWindow.OnProcessItemWidget = function(self, position, widget)
  local warehouseNum = #self._targetShowItemDatas
  local shopNum = #self._targetShowShopItemDatas
  if warehouseNum == 0 and position == 1 then
    widget:SetAsEmpty(true)
    return
  end
  local OnShowItemClickedIns = CreateCallBack(function(self, clickItemView)
    self:ChangeExpansionState(position, warehouseNum)
  end, self)
  local tempItem
  if position <= warehouseNum then
    tempItem = self._targetShowItemDatas[position]
    widget:SetAsExtItem(tempItem, position, position == 1)
  else
    widget:SetShopItem()
    return
  end
  self._allItem[position] = tempItem
  local extItemWidget = widget:GetExtItemWidget()
  if extItemWidget then
    self._cacheIndex2Cell[position] = extItemWidget
    local bSelected = position == self._lastSelectIndex
    extItemWidget:BindClickCallback(OnShowItemClickedIns)
    extItemWidget:SetSelected(tempItem, bSelected)
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 140-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnOpen]
NewExtSelectionWindow.OnOpen = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtExtItemUpgraded, self._OnExtItemUpgraded, self)
  self:_InitData()
  self:_InitView()
  InventoryConfig.Events.evtWarehouseExpansionOpenFinish:Invoke()
end

-- Original source @NewExtSelectionWindow.lua, lines 147-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnClose]
NewExtSelectionWindow.OnClose = function(self)
  Server.ShopServer:SetCurrentOptType(EShopOptType.Purchase)
  self:RemoveAllLuaEvent()
  self:_ClearNothingContent()
end

-- Original source @NewExtSelectionWindow.lua, lines 153-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnShow]
NewExtSelectionWindow.OnShow = function(self)
  self:PlayWidgetAnim(self.Ani_in)
  self._wtMainWindow:PlayAnimation(self._wtMainWindow.Ani_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:AddLuaEvent(InventoryConfig.Events.evtJumpToShopMain, self._JumptoMerchantMain, self)
  if #self._targetShowItemDatas == 0 then
    self._wtExpansionWindow:Collapsed()
    self:_ShowNothingPanel(true)
    local dfCommonButtons = self._wtMainWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
      {
        btnText = Module.Inventory.Config.Loc.JumpToShop,
        fClickCallback = self._JumptoMerchantMain,
        caller = self
      }
    })
    self.ToMerChantBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
    self.ToMerChantBtn:RemoveEvent("OnClicked")
    self.ToMerChantBtn:Event("OnClicked", self._JumptoMerchantMain, self)
  end
  LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.ExtensionBox)
end

-- Original source @NewExtSelectionWindow.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnHide]
NewExtSelectionWindow.OnHide = function(self)
end

-- Original source @NewExtSelectionWindow.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnInitExtraData]
NewExtSelectionWindow.OnInitExtraData = function(self, index)
  self._bindIndex = index
end

-- Original source @NewExtSelectionWindow.lua, lines 184-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnShowBegin]
NewExtSelectionWindow.OnShowBegin = function(self)
  if IsHD() then
    self:_RegisterNavGroup()
    self:_InitNavConfig()
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 191-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnHideBegin]
NewExtSelectionWindow.OnHideBegin = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
    self:_RemoveNavConfig()
    self:_RemoveShortCuts()
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 212-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_ShowNothingPanel]
NewExtSelectionWindow.ShowNothingPanel = function(self, bShowPanel)
  if bShowPanel then
    if not self.emptyContent then
      self:_RemoveNothingContent()
      local emptyContentWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtNothingPanel)
      local emptyContent = getfromweak(emptyContentWeakIns)
      if emptyContent then
        local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(emptyContent)
        emptyContent:BP_SetText(Module.Inventory.Config.Loc.NoExtItemInWarehouse)
        self._wtNothingPanel:SelfHitTestInvisible()
        self.emptyContent = emptyContent
        self.isContentOwner = true
      end
    else
      self._wtNothingPanel:SelfHitTestInvisible()
    end
  else
    self._wtNothingPanel:Collapsed()
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 234-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_ClearNothingContent]
NewExtSelectionWindow.ClearNothingContent = function(self)
  if self.isContentOwner then
    Facade.UIManager:ClearSubUIByParent(self, self._wtNothingPanel)
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 240-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_RemoveNothingContent]
NewExtSelectionWindow.RemoveNothingContent = function(self)
  self.emptyContent = nil
  if self.isContentOwner then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtNothingPanel)
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 247-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_InitData]
NewExtSelectionWindow.InitData = function(self)
  self._targetShowItemDatas = {}
  local targetGroup = ESlotGroup.Player
  for _, item in Server.InventoryServer:GetItemsIterator(targetGroup) do
    if ItemBaseTool.IsExtendItem(item) and not item:IsEquipped() then
      table.insert(self._targetShowItemDatas, item)
    end
  end
  local newPlayerExtendId
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.newPlayerExtendItemId)
  if specGuideItemInfo then
    newPlayerExtendId = tonumber(specGuideItemInfo[1])
  end

  local function fExtItemSortFunc(lhs, rhs)
    local lInSlot = lhs.InSlot
    local rInSlot = rhs.InSlot
    local lIsExtSlot = lInSlot:IsExtendSlot()
    local rIsExtSlot = rInSlot:IsExtendSlot()
    if lhs.id == rhs.id then
      return false
    end
    if lhs.id == newPlayerExtendId then
      return true
    end
    if rhs.id == newPlayerExtendId then
      return false
    end
    if lIsExtSlot and rIsExtSlot then
      local lIndex = Server.InventoryServer:GetIndexByExtItem(lhs)
      local rIndex = Server.InventoryServer:GetIndexByExtItem(rhs)
      if lIndex == self._bindIndex then
        return true
      elseif rIndex == self._bindIndex then
        return false
      else
        return lIndex < rIndex
      end
    elseif lIsExtSlot then
      return true
    elseif rIsExtSlot then
      return false
    elseif lhs.quality ~= rhs.quality then
      return lhs.quality > rhs.quality
    else
      return lhs.gid < rhs.gid
    end
  end

  table.sort(self._targetShowItemDatas, fExtItemSortFunc)
end

-- Original source @NewExtSelectionWindow.lua, lines 355-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_InitView]
NewExtSelectionWindow.InitView = function(self)
  self._lastSelectIndex = 0
  if 0 < #self._targetShowItemDatas then
    self._lastSelectIndex = 1
  end
  self._wtWaterFallList:RefreshAllItems()
  local warehouseNum = #self._targetShowItemDatas
  if self._lastSelectIndex > 0 then
    self._wtItemDetailBp:SelfHitTestInvisible()
    self._itemIcon:SelfHitTestInvisible()
    self._wtEquipExtBoxBtn:SelfHitTestInvisible()
    if warehouseNum >= self._lastSelectIndex then
      local extItem = self._targetShowItemDatas[self._lastSelectIndex]
      self:_UpdateDetailByItem(extItem)
    end
  else
    self._wtItemDetailBp:Collapsed()
    self._itemIcon:Collapsed()
    self._wtEquipExtBoxBtn:Collapsed()
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 381-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_AutoSelect]
NewExtSelectionWindow.AutoSelect = function(self)
  local bindDepositId = Server.InventoryServer:GetDepositIdByIndex(self._bindIndex)
  local matchCell
  if bindDepositId ~= ESlotType.None then
    matchCell = table.find(self._cellsInOrder, function(cell)
      return cell:GetBindIndex() == self._bindIndex
    end)
  else
    matchCell = table.find(self._cellsInOrder, function(cell)
      local refExtItem = cell:GetItem()
      return refExtItem and not refExtItem:IsEquipped()
    end)
  end
  matchCell = matchCell or #self._cellsInOrder > 0 and self._cellsInOrder[1] or nil
  if matchCell then
    self._wtItemDetailBp:SelfHitTestInvisible()
    self._itemIcon:SelfHitTestInvisible()
    self:_OnCellClicked(matchCell)
  else
    self._wtItemDetailBp:Collapsed()
    self._itemIcon:Collapsed()
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 416-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_OnCellClicked]
NewExtSelectionWindow.OnCellClicked = function(self, cell)
  local index = cell:GetBindIndex()
  if self._lastSelectIndex == index then
    return
  end
  if self._lastSelectIndex ~= 0 then
    local lastCell = self._cacheIndex2Cell[self._lastSelectIndex]
    if lastCell then
      lastCell:SetSelected(false)
    end
  end
  cell:SetSelected(true)
  self._lastSelectIndex = index
  local item = cell:GetItem()
  local shopItem = cell:GetShopItem()
  if item then
    self:_UpdateDetailByItem(item)
  elseif shopItem then
    self:_UpdateDetailByShopItem(shopItem)
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 441-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_UpdateDetailByItem]
NewExtSelectionWindow.UpdateDetailByItem = function(self, item)
  LogAnalysisTool.SetCurHaveItemDetailUI(LogAnalysisTool.EItemDetailFromUIType.ExtensionBox)
  local btnTypes = {}
  if self._wtDrawExchangeContent then
    Facade.UIManager:CloseUI(self._wtDrawExchangeContent)
    self._wtDrawExchangeContent = nil
  end
  self._wtItemDetailBp:SelfHitTestInvisible()
  self._wtItemDetailBp:UpdateItem(item)
  RuntimeIconTool.SetItemIcon(item, self._itemIcon)
  self._wtEquipExtBoxBtn:RemoveEvent("OnClicked")

  local function fEquipExtItem()
    local targetExtSlot = self._bindIndex and Server.InventoryServer:GetExtSlotByIndex(self._bindIndex) or nil
    if not targetExtSlot then
      local newExtId = Server.InventoryServer:GetAvailableExtId()
      targetExtSlot = Server.InventoryServer:GetSlot(newExtId)
    end
    if targetExtSlot then
      ItemOperaTool.DoEquipExtItem(item, targetExtSlot)
    end
    self:_SyncInventory(item, EExtOperationType.Equip)
    self:_CloseSelf()
  end

  self._wtEquipExtBoxBtn:Event("OnClicked", fEquipExtItem, self)
  if IsHD() then
    self:_RemoveShortCuts()
    self:_InitShortCuts(fEquipExtItem)
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 529-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_UpdateDetailByShopItem]
NewExtSelectionWindow.UpdateDetailByShopItem = function(self, shopItem)
  LogAnalysisTool.SetCurHaveItemDetailUI(LogAnalysisTool.EItemDetailFromUIType.ExtensionBox)
  local btnTypes = {}
  local optType = shopItem:GetExchangeType()
  if self._wtDrawExchangeContent then
    Facade.UIManager:CloseUI(self._wtDrawExchangeContent)
    self._wtDrawExchangeContent = nil
  end
  if optType == EShopOptType.Purchase then
    Server.ShopServer:SetCurrentOptType(EShopOptType.Purchase)
    table.insert(btnTypes, self:_GetBuyAndEquipBtnType(shopItem))
    self._wtItemDetailBp:SetDefaultContentVisible(true)
  else
    Server.ShopServer:SetCurrentOptType(EShopOptType.Exchange)
    table.insert(btnTypes, self:_GetExchangeAndEquipBtnType(shopItem))
  end
  local fLoadFinishCallback = CreateCallBack(self._GenDetailContentByShopOptType, self, optType, curBuyNum, shopItem)
  self._wtItemDetailView:SetIsOutBtnSlot(true)
  self._wtItemDetailBp:UpdateItem(shopItem.item, true, btnTypes, UIName2ID.ItemDetailViewBtnOneBtn)
end

-- Original source @NewExtSelectionWindow.lua, lines 556-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_GenDetailContentByShopOptType]
NewExtSelectionWindow.GenDetailContentByShopOptType = function(self, optType, curBuyNum, shopItem, btnIns)
  self:RefreshOutSlotByShopOptType(optType, curBuyNum, shopItem, btnIns)
  self:RefreshWishBtnStatus()
end

-- Original source @NewExtSelectionWindow.lua, lines 563-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:RefreshOutSlotByShopOptType]
NewExtSelectionWindow.RefreshOutSlotByShopOptType = function(self, optType, curBuyNum, curShopItem, btnIns)
  if self._wtDrawExchangeContent then
    Facade.UIManager:CloseUI(self._wtDrawExchangeContent)
    self._wtDrawExchangeContent = nil
  end
  if btnIns then
    local btnSlot = btnIns.wtBtnTopSlot
    if btnSlot then
      if optType == EShopOptType.Purchase then
        btnSlot:ClearChildren()
      elseif curShopItem then
        if not self._wtDrawExchangeContent then
          self._wtDrawExchangeContent = Module.ItemDetail:CreateDrawExchange()
        end
        btnSlot:AddChild(self._wtDrawExchangeContent)
        self._wtDrawExchangeContent:UpdateCostListByExchangeNum(curShopItem:GetCostList(), curBuyNum)
        self._wtDrawExchangeContent:BindWishClickCallBack(self._OnClickWishBtn, self)
        self._wtDrawExchangeContent:BindExtraBtnCallback(self._OnClickExtraBtn, self)
      else
        logwarning("NewExtSelectionWindow:RefreshOutSlotByShopOptType(optType, curBuyNum) shopitem is nil")
      end
    end
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 591-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_OnClickWishBtn]
NewExtSelectionWindow.OnClickWishBtn = function(self, shopItem)
  if self._bDelayDisabled then
    return
  end
  local param = {
    EWishSceneType.Shop,
    shopItem.exchangeId,
    1
  }
  local idList = {}
  local numList = {}
  local mapItemId2NeedNum = shopItem:GetItemCostNotEnoughList(1)
  for id, needNum in pairs(mapItemId2NeedNum) do
    if 0 < needNum then
      table.insert(idList, id)
      table.insert(numList, needNum)
    end
  end

  local function fOnCallback()
    self._bDelayDisabled = false
    self:RefreshWishBtnStatus()
  end

  self._bDelayDisabled = true
  Server.InventoryServer:MarkItemsLabel(idList, numList, true, param, fOnCallback)
end

-- Original source @NewExtSelectionWindow.lua, lines 613-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_OnClickExtraBtn]
NewExtSelectionWindow.OnClickExtraBtn = function(self, shopItem)
  Module.Shop:TryCompleteExchangeCostItemList(shopItem, 1)
end

-- Original source @NewExtSelectionWindow.lua, lines 618-636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_GetLevelUpBtnType]
NewExtSelectionWindow.GetLevelUpBtnType = function(self, item)
  local bCanLevelUp = Server.InventoryServer:CheckExtItemCanLevelUp(item)

  local function fLevelUpExtItem(item)
    if bCanLevelUp then
      Module.Inventory:ShowLevelUpItemConfirmWindow(item)
    else
      Module.CommonTips:ShowSimpleTip(ServerTipCode.LevelUpExtItemFail_MaterialNotEnough)
    end
  end

  local levelUpBtnType = {
    fOnClick = fLevelUpExtItem,
    txt = InventoryConfig.Loc.WarehouseExtItemLevelUpBtnText,
    styleIndex = bCanLevelUp and 0 or 1,
    txtStyle = "%s"
  }
  return levelUpBtnType
end

-- Original source @NewExtSelectionWindow.lua, lines 640-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_GetEquipBtnType]
NewExtSelectionWindow.GetEquipBtnType = function(self, item)
  local function fEquipExtItem(item)
    local targetExtSlot = Server.InventoryServer:GetExtSlotByIndex(self._bindIndex)
    
    if not targetExtSlot then
      local newExtId = Server.InventoryServer:GetAvailableExtId()
      targetExtSlot = Server.InventoryServer:GetSlot(newExtId)
    end
    if targetExtSlot then
      ItemOperaTool.DoEquipExtItem(item, targetExtSlot)
    end
    self:_SyncInventory(item, EExtOperationType.Equip)
    self:_CloseSelf()
  end

  local equipBtnType = {
    fOnClick = fEquipExtItem,
    txt = InventoryConfig.Loc.WarehouseExtItemEquipBtnText,
    txtStyle = "%s"
  }
  return equipBtnType
end

-- Original source @NewExtSelectionWindow.lua, lines 663-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_GetUnEquipBtnType]
NewExtSelectionWindow.GetUnEquipBtnType = function(self, item)
  local function fUnEquipExtItem(item)
    ItemOperaTool.DoUnEquipItem(item)
    
    self:_SyncInventory(item, EExtOperationType.UnEquip)
    self:_CloseSelf()
  end

  local unEquipBtnType = {
    fOnClick = fUnEquipExtItem,
    txt = InventoryConfig.Loc.WarehouseExtItemUnEquipBtnText,
    txtStyle = "%s"
  }
  return unEquipBtnType
end

-- Original source @NewExtSelectionWindow.lua, lines 678-698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_GetReplaceBtnType]
NewExtSelectionWindow.GetReplaceBtnType = function(self, item)
  local function fReplaceExtItem(item)
    local targetExtSlot = Server.InventoryServer:GetExtSlotByIndex(self._bindIndex)
    
    if not targetExtSlot then
      local newExtId = Server.InventoryServer:GetAvailableExtId()
      targetExtSlot = Server.InventoryServer:GetSlot(newExtId)
    end
    if targetExtSlot then
      ItemOperaTool.DoEquipExtItem(item, targetExtSlot)
    end
    self:_SyncInventory(item, EExtOperationType.Replace)
    self:_CloseSelf()
  end

  local replaceBtnType = {
    fOnClick = fReplaceExtItem,
    txt = InventoryConfig.Loc.WarehouseExtItemReplaceBtnText,
    txtStyle = "%s"
  }
  return replaceBtnType
end

-- Original source @NewExtSelectionWindow.lua, lines 701-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_GetBuyAndEquipBtnType]
NewExtSelectionWindow.GetBuyAndEquipBtnType = function(self, shopItem)
  local buyNum = 1

  local function fBuyAndEquipExtItem()
    local targetExtSlot = Server.InventoryServer:GetExtSlotByIndex(self._bindIndex)
    if not targetExtSlot then
      local newExtId = Server.InventoryServer:GetAvailableExtId()
      targetExtSlot = Server.InventoryServer:GetSlot(newExtId)
    end
    if targetExtSlot then
      local entranceType = LogAnalysisTool.EMallExtranceType.Selection
      Module.Shop:DoShopProp(shopItem, buyNum, targetExtSlot.SlotType, entranceType)
    end
    self:_CloseSelf()
  end

  local function fShowConfirmBuyWindow(item)
    local sellPriceRichText = ShopHelperTool.GetShopBuyPriceRichTextByExchangeId(shopItem.exchangeId)
    local confirmText = string.format(InventoryConfig.Loc.WarehouseExtItemBuyConfirmText, sellPriceRichText, shopItem.item.name)
    Module.CommonTips:ShowConfirmWindow(confirmText, fBuyAndEquipExtItem, nil, nil, InventoryConfig.Loc.WarehouseExtItemBuyConfirmBtnText)
  end

  local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopItem.item.id)
  local singlePrice = shopItem:GetShopPropBuyPrice() or 0
  local itemPrice = StringUtil.NumberWithThousandBit(singlePrice * buyNum)
  local bEnough = shopItem:GetIsCostEnough(buyNum)
  local priceRichText = ""
  if bEnough then
    priceRichText = string.format("%s", itemPrice)
  else
    priceRichText = string.format("<BtnFirLight_Unreach>%s</>", itemPrice)
  end
  local btnText = string.format(InventoryConfig.Loc.WarehouseExtItemBuyAndEquipBtnText, ECurrencyClientType2RichIconTxt[currencyClientType], priceRichText)
  local btnTextStyle = "%s"
  local buyAndEquipBtnType = {
    fOnClick = fShowConfirmBuyWindow,
    txt = btnText,
    txtStyle = btnTextStyle
  }
  return buyAndEquipBtnType
end

-- Original source @NewExtSelectionWindow.lua, lines 747-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_GetExchangeAndEquipBtnType]
NewExtSelectionWindow.GetExchangeAndEquipBtnType = function(self, shopItem)
  local function fConfirmCallback()
    self:_CloseSelf()
  end

  local function fOnBtnClicked()
    if not shopItem:GetIsSufficient() then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseExtExchangeSoldOut)
    elseif not shopItem:GetIsCostEnough() then
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseExtExchangeMaterialNotEnough)
    else
      local newDepositId = Server.InventoryServer:GetAvailableExtId()
      local entranceType = LogAnalysisTool.EMallExtranceType.Selection
      Module.Shop:DoExchangeProp(shopItem, 1, newDepositId, fConfirmCallback, entranceType)
    end
  end

  local buyAndEquipBtnType = {
    fOnClick = fOnBtnClicked,
    txt = InventoryConfig.Loc.WarehouseExtItemExchangeAndEquipBtnText,
    styleIndex = shopItem:GetIsSufficient() and shopItem:GetIsCostEnough() and 0 or 1
  }
  return buyAndEquipBtnType
end

-- Original source @NewExtSelectionWindow.lua, lines 771-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_JumptoMerchantMain]
NewExtSelectionWindow.JumptoMerchantMain = function(self)
  Module.Shop:ShowChooseMerchantPanel()
  self:_CloseSelf()
  Module.Inventory.Field:SetOpenNewExtWindowStatus(true)
end

-- Original source @NewExtSelectionWindow.lua, lines 788-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_CloseSelf]
NewExtSelectionWindow.CloseSelf = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @NewExtSelectionWindow.lua, lines 792-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_SyncInventory]
NewExtSelectionWindow.SyncInventory = function(self, item, operationType)
  local function fExtOperationCallback(res)
    local tip2Show
    
    if res.result == 0 then
      if operationType == EExtOperationType.Equip then
      elseif operationType == EExtOperationType.UnEquip then
        tip2Show = InventoryConfig.Loc.WarehouseUnEquipExtItemSuccessTip
      elseif operationType == EExtOperationType.Replace then
        tip2Show = InventoryConfig.Loc.WarehouseReplaceExtItemSuccessTip
      end
      if tip2Show then
        Module.CommonTips:ShowSimpleTip(string.format(tip2Show, item.name))
      end
    else
      if operationType == EExtOperationType.Equip then
      elseif operationType == EExtOperationType.UnEquip then
        tip2Show = InventoryConfig.Loc.WarehouseUnEquipExtItemFailTip
      elseif operationType == EExtOperationType.Replace then
        tip2Show = InventoryConfig.Loc.WarehouseReplaceExtItemFailTip
      end
      if tip2Show then
        Module.CommonTips:ShowSimpleTip(tip2Show)
      end
    end
  end

  Server.InventoryServer:SyncInventoryChanged(fExtOperationCallback)
end

-- Original source @NewExtSelectionWindow.lua, lines 828-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_OnExtItemUpgraded]
NewExtSelectionWindow.OnExtItemUpgraded = function(self, res)
  self:_InitData()
  self:_InitView()
end

-- Original source @NewExtSelectionWindow.lua, lines 833-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnAnimFinished]
NewExtSelectionWindow.OnAnimFinished = function(self, anim)
  if anim == self.Ani_in then
    InventoryConfig.Events.evtWarehouseExpansionOpenFinish:Invoke()
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 839-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:ChangeExpansionState]
NewExtSelectionWindow.ChangeExpansionState = function(self, position, warehouseNum)
  if self._lastSelectIndex ~= position then
    local curitem = self._allItem[position]
    local lastitem = self._allItem[self._lastSelectIndex]
    self._cacheIndex2Cell[position]:SetSelected(curitem, true)
    self._cacheIndex2Cell[self._lastSelectIndex]:SetSelected(lastitem, false)
    self._lastSelectIndex = position
    if position <= warehouseNum then
      self:_UpdateDetailByItem(curitem)
    else
      local actualPos = position - math.max(warehouseNum, 1)
      local shopItem = self._targetShowShopItemDatas[actualPos]
      self:_UpdateDetailByShopItem(shopItem)
    end
  else
    return
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 865-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:OnNavBack]
NewExtSelectionWindow.OnNavBack = function(self)
  return false
end

-- Original source @NewExtSelectionWindow.lua, lines 870-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_RegisterNavGroup]
NewExtSelectionWindow.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtWaterFallList, self, "Hittest")
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(self._wtWaterFallList)
      self._NavGroup:SetScrollRecipient(self._wtWaterFallList)
      self._NavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
      if self._wtMainWindow and self._wtMainWindow._wtCanvasPanel then
        WidgetUtil.BuildGroupTree(self._wtMainWindow._wtCanvasPanel)
      end
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 890-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_RemoveNavGroup]
NewExtSelectionWindow.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @NewExtSelectionWindow.lua, lines 901-911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_InitShortCuts]
NewExtSelectionWindow.InitShortCuts = function(self, EquipBtnClick)
  if not IsHD() then
    return
  end
  if EquipBtnClick then
    self._EquipItemShortCut = self:AddInputActionBinding("CommonBar_Confirm", EInputEvent.IE_Pressed, EquipBtnClick, self, EDisplayInputActionPriority.UI_Pop)
    self._wtEquipExtBoxBtn:SetDisplayInputAction("CommonBar_Confirm", true, nil, true)
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 913-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_RemoveShortCuts]
NewExtSelectionWindow.RemoveShortCuts = function(self)
  if not IsHD() then
    return
  end
  if self._EquipItemShortCut then
    self:RemoveInputActionBinding(self._EquipItemShortCut)
    self._EquipItemShortCut = nil
  end
  if self._SourceItemShortCut then
    self:RemoveInputActionBinding(self._SourceItemShortCut)
    self._SourceItemShortCut = nil
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 930-939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_InitNavConfig]
NewExtSelectionWindow.InitNavConfig = function(self)
  if not IsHD() then
    return
  end
  if not self._NavDynamicTypeHandler then
    self._NavDynamicTypeHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  end
end

-- Original source @NewExtSelectionWindow.lua, lines 941-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Selection.NewExtSelectionWindow][string:_RemoveNavConfig]
NewExtSelectionWindow.RemoveNavConfig = function(self)
  if not IsHD() then
    return
  end
  if self._NavDynamicTypeHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavDynamicTypeHandler)
    self._NavDynamicTypeHandler = nil
  end
end

return NewExtSelectionWindow
