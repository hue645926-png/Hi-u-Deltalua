-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView
-- Debug sources: @ItemDetailOpenConditonView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailOpenConditonView = {}

-- Original source @ItemDetailOpenConditonView.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:Ctor]
ItemDetailOpenConditonView.Ctor = function(self)
  self:InitWidget()
end

-- Original source @ItemDetailOpenConditonView.lua, lines 13-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:InitWidget]
ItemDetailOpenConditonView.InitWidget = function(self)
  self._wtBtnClose = self:Wnd("Button_321", UIButton)
  self._wtBtnClose:Collapsed()
  self._wtIKnow = self:Wnd("CommonButton_V1_01", UIWidgetBase)
  self._wtIKnowBtn = self._wtIKnow:Wnd("Button_Common", UIButton)
  self._wtIKnowBtn:Event("OnClicked", self._IknowClick, self)
  self._wtIKnowBtnText = self:Wnd("CommonButton_V1_01", UIWidgetBase):Wnd("RichTextBlock_Common", UITextBlock)
  self._wtConfirmOpenBtn = self:Wnd("CommonButton_V1_02", UIWidgetBase):Wnd("Button_Common", UIButton)
  self._wtConfirmOpenBtn:Event("OnClicked", self._ConfirmOpenClick, self)
  self._wtIKnowBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtConfirmOpenBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtTitle = self:Wnd("G_Common_PopWindows_01", UIWidgetBase):Wnd("Title", UITextBlock)
  self._wtRightPanelSlotViewSwitcher = {}
  for i = 1, 3 do
    local textSwitcher = self:Wnd("WidgetSwitcher_" .. i, UIWidgetSwitcher)
    table.insert(self._wtRightPanelSlotViewSwitcher, textSwitcher)
  end
  self._wtConsumeMoneyDesc = self:Wnd("TextBlock_3", UITextBlock)
  self._wtSafeHouseDeviceDesc = self:Wnd("TextBlock_302", UITextBlock)
  self._wtSafeHouseDeviceCanvas = self:Wnd("CanvasPanel_329", UIWidgetBase)
  self._wtConsumablePropsCanvas = self:Wnd("CanvasPanel", UIWidgetBase)
  self._wtConsumeMoneyCanvas = self:Wnd("CanvasPanel_1", UIWidgetBase)
end

-- Original source @ItemDetailOpenConditonView.lua, lines 38-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:OnOpen]
ItemDetailOpenConditonView.OnOpen = function(self)
  self._wtTitle:SetText(Module.ItemDetail.Config.Loc.openTheBlindBox)
  if self._isOpen then
    self._wtIKnowBtnText:SetText(string.format(Module.ItemDetail.Config.Loc.defaultBtnStyle, CommonConfig.Loc.Cancel))
  else
    self._wtConfirmOpenBtn:Collapsed()
    local playerViewPos = FVector2D(150, 0)
    self._wtIKnow:SetRenderTranslation(playerViewPos)
  end
  self:_RefreshItem(self._isOpen)
end

-- Original source @ItemDetailOpenConditonView.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:OnInitExtraData]
ItemDetailOpenConditonView.OnInitExtraData = function(self, item, isOpen)
  self._item = item
  self._isOpen = isOpen
end

-- Original source @ItemDetailOpenConditonView.lua, lines 55-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:_GetRewardPool]
ItemDetailOpenConditonView.GetRewardPool = function(self)
  local lotteryTable = Facade.TableManager:GetTable("BlindBox")
  for _, v in pairs(lotteryTable) do
    if self._item.id == tonumber(v.ItemId) then
      return v.ItemName, v.ConditionType, v.ConditionArg, v.ConditionArg2, v.ConditionArg3, v.ConditionArg4
    end
  end
end

-- Original source @ItemDetailOpenConditonView.lua, lines 64-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:_RefreshItem]
ItemDetailOpenConditonView.RefreshItem = function(self, isOpen)
  local _, conditionType, conditionArg1, conditionArg2, conditionArg3, conditionArg4 = self:_GetRewardPool()
  local moneyConditions = ""
  local deviceConditions = ""
  local playerMoney = 0
  local playerdeviceLv = 0
  if conditionType == Module.ItemDetail.Config.EConditionType.Money then
    local currencyClientType = MapCurrencyId2ClientType[tonumber(conditionArg1)]
    playerMoney = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
    moneyConditions = playerMoney .. "/" .. conditionArg2
    self._wtConsumeMoneyDesc:SetText(conditionArg2)
    self._wtSafeHouseDeviceCanvas:Collapsed()
    self._wtConsumablePropsCanvas:Collapsed()
  elseif conditionType == Module.ItemDetail.Config.EConditionType.SafeHouseDevice then
    local currencyClientType = MapCurrencyId2ClientType[tonumber(conditionArg3)]
    playerMoney = Server.InventoryServer:GetPlayerCurrencyNum(currencyClientType)
    moneyConditions = playerMoney .. "/" .. conditionArg4
    local deviceTable = Facade.TableManager:GetTable("SafeHouse/SafeHouseDevice")[tostring(conditionArg1)]
    local deviceInfo = Module.BlackSite:GetDeviceData(tonumber(conditionArg1))
    if deviceInfo then
      playerdeviceLv = deviceInfo:GetLevel()
      deviceConditions = playerdeviceLv .. "/" .. conditionArg2
      local text = string.format(Module.ItemDetail.Config.Loc.safeHouseDeviceDesc, deviceTable.Name, conditionArg2)
      self._wtSafeHouseDeviceDesc:SetText(text)
      self._wtConsumeMoneyDesc:SetText(conditionArg4)
    end
    self._wtConsumablePropsCanvas:Collapsed()
  elseif conditionType == Module.ItemDetail.Config.EConditionType.ConsumableProps then
    self._wtSafeHouseDeviceCanvas:Collapsed()
    self._wtConsumeMoneyCanvas:Collapsed()
  end
  if isOpen then
    self._wtRightPanelSlotViewSwitcher[1]:SetActiveWidgetIndex(1)
    self._wtRightPanelSlotViewSwitcher[2]:SetActiveWidgetIndex(1)
    self._wtRightPanelSlotViewSwitcher[3]:SetActiveWidgetIndex(1)
    self._wtRightPanelSlotViewSwitcher[2]:Wnd("TextBlock_5", UITextBlock):SetText(deviceConditions)
    self._wtRightPanelSlotViewSwitcher[3]:Wnd("TextBlock_6", UITextBlock):SetText(moneyConditions)
  else
    self._wtRightPanelSlotViewSwitcher[1]:SetActiveWidgetIndex(0)
    if conditionType == Module.ItemDetail.Config.EConditionType.ConsumableProps then
    elseif conditionType == Module.ItemDetail.Config.EConditionType.SafeHouseDevice then
      self:_SetMoney(playerMoney, conditionArg4, moneyConditions)
      self:_SetDevice(playerdeviceLv, conditionArg2, deviceConditions)
    else
      self:_SetMoney(playerMoney, conditionArg2, moneyConditions)
    end
  end
end

-- Original source @ItemDetailOpenConditonView.lua, lines 123-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:_SetMoney]
ItemDetailOpenConditonView.SetMoney = function(self, playerMoney, needMoney, money)
  if playerMoney < needMoney then
    self._wtRightPanelSlotViewSwitcher[3]:SetActiveWidgetIndex(0)
    self._wtRightPanelSlotViewSwitcher[3]:Wnd("TextBlock_2", UITextBlock):SetText(money)
  else
    self._wtRightPanelSlotViewSwitcher[3]:SetActiveWidgetIndex(1)
    self._wtRightPanelSlotViewSwitcher[3]:Wnd("TextBlock_6", UITextBlock):SetText(money)
  end
end

-- Original source @ItemDetailOpenConditonView.lua, lines 133-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:_SetDevice]
ItemDetailOpenConditonView.SetDevice = function(self, playerDeviceLv, needDeviceLv, device)
  if playerDeviceLv < needDeviceLv then
    self._wtRightPanelSlotViewSwitcher[2]:SetActiveWidgetIndex(0)
    self._wtRightPanelSlotViewSwitcher[2]:Wnd("TextBlock_528", UITextBlock):SetText(device)
  else
    self._wtRightPanelSlotViewSwitcher[2]:SetActiveWidgetIndex(1)
    self._wtRightPanelSlotViewSwitcher[2]:Wnd("TextBlock_5", UITextBlock):SetText(device)
  end
end

-- Original source @ItemDetailOpenConditonView.lua, lines 143-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:_IknowClick]
ItemDetailOpenConditonView.IknowClick = function(self)
  Module.ItemDetail.Config.evtBlindBoxCancleBtn:Invoke(self._item)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ItemDetailOpenConditonView.lua, lines 148-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:_ConfirmOpenClick]
ItemDetailOpenConditonView.ConfirmOpenClick = function(self)
  local rewardFeature = self._item:GetFeature(EFeatureType.Reward)
  if not rewardFeature or not rewardFeature:IsBlindBox() then
    return
  end
  local open = Server.RewardServer:GetBlindBoxCanBeOpen(self._item)
  if open then
    Server.RewardServer:OpenBlindBox(self._item)
  else
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errOpenBlindBoxFail, 3)
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @ItemDetailOpenConditonView.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailOpenConditonView][string:OnClose]
ItemDetailOpenConditonView.OnClose = function(self)
  Module.CommonWidget:SingleSelectItem(self._item, false)
end

return ItemDetailOpenConditonView
