-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow
-- Debug sources: @SelectionEquipToSlotWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SelectionEquipToSlotWindow = {}

-- Original source @SelectionEquipToSlotWindow.lua, lines 18-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:Ctor]
SelectionEquipToSlotWindow.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self.OnCloseBtnClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtItemIcon = self:Wnd("WBP_Itemview_Image", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtDeposNumTb = self:Wnd("TextBlock_DeposNum", UITextBlock)
  self._carryNum = 0
  self._wtBtnLeft = self:Wnd("Button_Left", UIButton)
  self._wtBtnLeft:Event("OnClicked", self.OnLeftBtnClick, self)
  self._wtBtnRight = self:Wnd("Button_Right", UIButton)
  self._wtBtnRight:Event("OnClicked", self.OnRightBtnClick, self)
  self._wtTargetTb = self:Wnd("TextBlock_target", UITextBlock)
  self._wtBtnCarry = self:Wnd("CarryBtn", CommonButton)
  self._wtBtnUnCarry = self:Wnd("UnCarryBtn", CommonButton)
  self._wtBtnCancel = self:Wnd("CancelBtn", CommonButton)
  self._wtBtnConfirm = self:Wnd("ConfirmBtn", CommonButton)
  self._wtBtnCarry:BindClickEvent(self.OnCarryBtnClick, self)
  self._wtBtnUnCarry:BindClickEvent(self.OnUnCarryBtnClick, self)
  self._wtBtnCancel:BindClickEvent(self.OnCancelBtnClick, self)
  self._wtBtnConfirm:BindClickEvent(self.OnConfirmBtnClick, self)
  self._wtHbCancelConfirm = self:Wnd("Hb_cancelConfirm", UIWidgetBase)
  self._wtTbCarry = self._wtBtnCarry:Wnd("RichTextBlock_Common", UITextBlock)
  self._wtTbConfirm = self._wtBtnConfirm:Wnd("RichTextBlock_Common", UITextBlock)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 52-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnInitExtraData]
SelectionEquipToSlotWindow.OnInitExtraData = function(self, mergeDataInfo, fixedSlot)
  local slotGroup
  if Server.InventoryServer:GetEditMode() == EEditMode.Player then
    slotGroup = ESlotGroup.Player
  elseif Server.InventoryServer:GetEditMode() == EEditMode.Preset then
    slotGroup = ESlotGroup.Preset
  end
  local item = mergeDataInfo:GetRepresentativeItem()
  local defalutCarrySlot = Server.InventoryServer:GetItemAvaiableCarrySlot(item, slotGroup)
  local defaultCanUseSlot, allCanUseSlots = Server.InventoryServer:GetItemCanUseCarrySlot(item, slotGroup, true)
  if defaultCanUseSlot:GetRemainingSpaceSize() < item:GetSizeInSlot(defaultCanUseSlot.SlotType) then
    table.sort(allCanUseSlots, function(a, b)
      return a:GetRemainingSpaceSize() > b:GetRemainingSpaceSize()
    end)
  end
  self._mergeDataInfo = mergeDataInfo
  self._targetItem = item
  self._targetSlot = allCanUseSlots[1]
  self._fixedSlot = fixedSlot
  self._availableSlotList = allCanUseSlots
  self._chosenSlotIdx = 1
  if 1 < #self._availableSlotList then
    self._wtBtnLeft:Visible()
    self._wtBtnRight:Visible()
  else
    self._wtBtnLeft:Collapsed()
    self._wtBtnRight:Collapsed()
  end
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 83-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnOpen]
SelectionEquipToSlotWindow.OnOpen = function(self)
  self:RegisterEventListeners()
  self:OnTargetSlotChanged()
  self:InitItemInfo()
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 89-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:RegisterEventListeners]
SelectionEquipToSlotWindow.RegisterEventListeners = function(self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtMergeDataInfoChanged, self.OnMergeDataInfoChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtMergeDataListGenerated, self.OnMergeDataInfoChanged, self)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 98-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:InitItemInfo]
SelectionEquipToSlotWindow.InitItemInfo = function(self)
  RuntimeIconTool.SetItemIcon(self._targetItem, self._wtItemIcon)
  self._wtCommonPopWinV2:SetTitle(Module.ArmedForce.Config.Loc.CarryOnText .. self._targetItem.name)
  local deposSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  local deposNum = self._mergeDataInfo:GetEquipedNumBySlot(deposSlot)
  local equipNum = self._mergeDataInfo:GetEquipedNumBySlot(self._fixedSlot)
  local totalCanMoveNum = self._mergeDataInfo:GetOwnTotalNum() - equipNum
  self._wtDeposNumTb:SetText(Module.ArmedForce.Config.Loc.StockOfWareHouse .. totalCanMoveNum)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 111-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:FreshCurrentNum]
SelectionEquipToSlotWindow.FreshCurrentNum = function(self)
  local deposSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  local deposNum = self._mergeDataInfo:GetEquipedNumBySlot(deposSlot)
  local equipNum = self._mergeDataInfo:GetEquipedNumBySlot(self._fixedSlot)
  local carryNum = self._mergeDataInfo:GetEquipedNumBySlot(self._targetSlot)
  print("equipNum:", equipNum, "carryNum:", carryNum, "deposNum:", deposNum)
  local totalCarryNum = self._mergeDataInfo:GetOwnTotalNum() - equipNum - deposNum
  print("当前slot carry num:", carryNum, "全部container slot carry num:", totalCarryNum)
  self._carryNum = carryNum
  local minChooseNum, maxChooseNum = CalcSpaceLogic.GetRangeNum(self._mergeDataInfo, self._targetSlot)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(self._mergeDataInfo.itemId)
  local bUnlock = shopItem and shopItem:GetIsUnlock()
  if bUnlock then
    local maxFillTargetNum = CalcSpaceLogic.GetApplicationMaxMergeFillNumById(self._mergeDataInfo.itemId, {
      self._targetSlot.SlotType
    })
    maxChooseNum = maxFillTargetNum + carryNum
    print("目前容器可容纳上限：", maxChooseNum)
  end
  local containerType = self._targetSlot.SlotType
  local containerStr = Module.Inventory.Config.SlotContainerNameMapping[containerType] or ""
  self._wtTargetTb:SetText(Module.ArmedForce.Config.Loc.PutInText .. containerStr)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnNumChangeData]
SelectionEquipToSlotWindow.OnNumChangeData = function(self, curNum, changeNum)
  self:CalcCarryBuyData(curNum, changeNum)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 147-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:CalcCarryBuyData]
SelectionEquipToSlotWindow.CalcCarryBuyData = function(self, curNum, changeNum)
  local equipNum = self._mergeDataInfo:GetEquipedNumBySlot(self._fixedSlot)
  local ownNum = self._mergeDataInfo:GetOwnTotalNum()
  local buyNum = curNum - (ownNum - equipNum)
  if 0 < buyNum then
    self.buyPrice = Server.ShopServer:GetShopBuyPriceById(self._mergeDataInfo.itemId) * buyNum
  else
    self.buyPrice = 0
  end
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 158-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnNumChangeView]
SelectionEquipToSlotWindow.OnNumChangeView = function(self, curNum, changeNum)
  loginfo("[add dec view change]curNum:", curNum)
  self:OnFreshBtnState(curNum)
  self:OnFreshContainerPreviewHighlight(curNum)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 164-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnAddItemDisBtnClick]
SelectionEquipToSlotWindow.OnAddItemDisBtnClick = function(self)
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(self._mergeDataInfo.itemId)
  local bUnlock = shopItem and shopItem:GetIsUnlock()
  if bUnlock then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SelectionSlotFullTip)
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.SelectionDeposCostAllTip)
  end
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnDecItemDisBtnClick]
SelectionEquipToSlotWindow.OnDecItemDisBtnClick = function(self)
  Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SelectionEmptyTip)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 178-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnFreshContainerPreviewHighlight]
SelectionEquipToSlotWindow.OnFreshContainerPreviewHighlight = function(self, curNum)
  local changeNum = curNum - self._carryNum
  local containerType = self._targetSlot.SlotType
  local checkFilterFunc = CreateCallBack(function(self, checkItem)
    local curDurability = 0
    local itemFeature = checkItem:GetFeature()
    if itemFeature and itemFeature.GetDurabilityCurValue then
      curDurability = itemFeature:GetDurabilityCurValue()
    end
    local checkDurability = curDurability and curDurability or 0
    if self._mergeDataInfo.itemId == checkItem.id and self._mergeDataInfo.bBind == checkItem:CheckIsBind() and self._mergeDataInfo.durability == checkDurability then
      return true
    else
      return false
    end
  end, self)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 197-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:SwitchToBtn]
SelectionEquipToSlotWindow.SwitchToBtn = function(self, btnIdx)
  if btnIdx == 0 then
    self._wtBtnCarry:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtBtnUnCarry:SetVisibility(ESlateVisibility.Collapsed)
    self._wtHbCancelConfirm:SetVisibility(ESlateVisibility.Collapsed)
  elseif btnIdx == 1 then
    self._wtBtnCarry:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnUnCarry:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtHbCancelConfirm:SetVisibility(ESlateVisibility.Collapsed)
  elseif btnIdx == 2 then
    self._wtBtnCarry:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnUnCarry:SetVisibility(ESlateVisibility.Collapsed)
    self._wtHbCancelConfirm:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 213-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnFreshBtnState]
SelectionEquipToSlotWindow.OnFreshBtnState = function(self, curNum)
  local item = self._mergeDataInfo:GetRepresentativeItem()
  local currencyClientType = Server.ShopServer:GetRecycleCurrencyTypeByItem(item)
  local changeNum = curNum - self._carryNum
  if changeNum ~= 0 then
    if self._carryNum == 0 then
      self:SwitchToBtn(0)
      if 0 < self.buyPrice then
        local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(self._mergeDataInfo.itemId)
        local str = string.format(ArmedForceConfig.Loc.SelectionCarryBtnText, self.buyPrice)
        self._wtTbCarry:SetText(ECurrencyClientType2RichIconTxtV2[currencyClientType] .. str)
      else
        local str = string.format(ArmedForceConfig.Loc.SelectionCarryBtnText, "")
        self._wtTbCarry:SetText(str)
      end
    else
      self:SwitchToBtn(2)
      if 0 < self.buyPrice then
        local currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(self._mergeDataInfo.itemId)
        local str = string.format(ArmedForceConfig.Loc.SelectionConfirmBtnText, self.buyPrice)
        self._wtTbConfirm:SetText(ECurrencyClientType2RichIconTxtV2[currencyClientType] .. str)
      else
        local str = string.format(ArmedForceConfig.Loc.SelectionConfirmBtnText, "")
        self._wtTbConfirm:SetText(str)
      end
    end
  elseif self._carryNum > 0 then
    self:SwitchToBtn(1)
  else
    self:SwitchToBtn(3)
  end
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 249-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnTargetSlotChanged]
SelectionEquipToSlotWindow.OnTargetSlotChanged = function(self)
  if self._targetSlot then
    local containerType = self._targetSlot.SlotType
    self:FreshCurrentNum()
  end
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 258-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnCloseBtnClick]
SelectionEquipToSlotWindow.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 262-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnLeftBtnClick]
SelectionEquipToSlotWindow.OnLeftBtnClick = function(self)
  if self._chosenSlotIdx == 1 then
    self._chosenSlotIdx = #self._availableSlotList
  else
    self._chosenSlotIdx = self._chosenSlotIdx - 1
  end
  self._targetSlot = self._availableSlotList[self._chosenSlotIdx]
  self:OnTargetSlotChanged()
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 272-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnRightBtnClick]
SelectionEquipToSlotWindow.OnRightBtnClick = function(self)
  if self._chosenSlotIdx == #self._availableSlotList then
    self._chosenSlotIdx = 1
  else
    self._chosenSlotIdx = self._chosenSlotIdx + 1
  end
  self._targetSlot = self._availableSlotList[self._chosenSlotIdx]
  self:OnTargetSlotChanged()
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnCarryBtnClick]
SelectionEquipToSlotWindow.OnCarryBtnClick = function(self)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 290-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnCancelBtnClick]
SelectionEquipToSlotWindow.OnCancelBtnClick = function(self)
  self:OnTargetSlotChanged()
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 294-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnMergeDataInfoChanged]
SelectionEquipToSlotWindow.OnMergeDataInfoChanged = function(self)
  self:OnTargetSlotChanged()
  loginfo("mergeinfo list刷新")
  local curNum = 0
  self:OnFreshBtnState(curNum)
  self:OnFreshContainerPreviewHighlight(curNum)
end

-- Original source @SelectionEquipToSlotWindow.lua, lines 307-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.SelectionEquipToSlotWindow][string:OnClose]
SelectionEquipToSlotWindow.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return SelectionEquipToSlotWindow
