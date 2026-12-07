-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel
-- Debug sources: @ShopMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMainPanel = {}

-- Original source @ShopMainPanel.lua, lines 74-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:Ctor]
ShopMainPanel.Ctor = function(self)
  self._wtMerchantDetail = self:Wnd("WBP_Shop_MerchantDetail", ShopSingleMerchantDetail)
  self._wtSlotForContent = self:Wnd("ShopContent", UIWidgetBase)
  self._wtShopMerchantContent = self:Wnd("WBP_Shop_MerchantContent", ShopMerchantContent)
  self._wtShopMysteryContent = self:Wnd("WBP_Shop_MysteryContent", ShopMysteryContent)
  self._wtShopDropDownBox = self:Wnd("WBP_Shop_DropDownBox", ShopDropDownBox)
  self._wtSlotForMysteryMask = self:Wnd("NamedSlot_ShopMask", UINamedSlot)
  self._wtPaddingBoxDetail = self:Wnd("PlatformPaddingBox_Pc4", UIWidgetBase)
  self._wtPaddingBoxMerchant = self:Wnd("PlatformPaddingBox_Pc5", UIWidgetBase)
  self._wtItemDetailSlot = self:Wnd("CPanel_ItemDetailView", UIWidgetBase)
  self._wtContenCanvas = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self.wtArenaContentRoot = self:Wnd("DFNamedSlot_SOLChallenge", UINamedSlot)
  self._contentScrollOffset = -1
  self.limitShopItems = {}
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  end
  Module.CommonBar:RegStackUIDefaultEsc(self, true)
  self._EDetailBtnType = EDetailBtnType.CostMoney
  self._merchantHasPage2Cache = {}
  self._wtShopArenaContent = nil
  self._mysteryStateOnEnter = EMysteryState.NotRaffled
end

-- Original source @ShopMainPanel.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnOpen]
ShopMainPanel.OnOpen = function(self)
  self._wtShopDropDownBox:GenLiveTabList()
end

-- Original source @ShopMainPanel.lua, lines 119-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnInitExtraData]
ShopMainPanel.OnInitExtraData = function(self, merchantId, bForceFresh)
  self:AddShutDownEvts()
  if merchantId then
    Module.Shop.Field:SetCurTargetMerchantId(merchantId, bForceFresh)
  end
  self._labelNo1, self._labelNo2 = nil, nil
  self.limitShopItems = Server.ShopServer:GetLimitShopItemListByMid(merchantId, MallLimitType.Hour)
  if Module.CommonWidget:GetItemOperMode() ~= EItemOperaMode.Default then
    Module.CommonWidget:SetItemOperMode(EItemOperaMode.Default)
  end
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    local tab = Module.IrisSafeHouse.Config.MobileSOLChallengeMainPanelTabInfo[2]
    if tab then
      Module.CommonBar:RegStackUITopBarTitle(self, tab.name)
    end
  else
    Module.CommonBar:RegStackUITopBarTitle(self, Module.Shop.Config.Loc.MerchantTitle)
  end
  self:SetMaskView()
  if self._wtShopDropDownBox then
    self._wtShopDropDownBox:RefreshTabAndShopList()
  end
  Server.ShopServer:SetLimitClicker(true, true)
  Server.ShopServer:FetchDividedTimeConfig()
end

-- Original source @ShopMainPanel.lua, lines 159-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:AddShutDownEvts]
ShopMainPanel.AddShutDownEvts = function(self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMixShopItemsFresh, self.OnFreshCurMixShopItems, self)
  self:AddLuaEvent(Module.Shop.Config.evtTargetMerchantIdChanged, self._OnTargetMerchantChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtTargetExchangeIdChanged, self._OnTargetExchangeIdChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtSelectedMItemChanged, self._OnSelectedMItemChanged, self)
  self:AddLuaEvent(Server.ShopMysteryServer.Events.evtMysteryShopItemsRefresh, self.OnFreshCurMysteryShopItems, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopItemReGenerated, self.OnShopItemReGenerated, self)
  self:AddLuaEvent(Module.Shop.Config.evtShopDropDownListGen, self.OnShopDropDownListGen, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate, self)
  self:AddLuaEvent(ShopConfig.evtShopMerchantContentClick, self._FocusItemDetail, self)
  self:AddLuaEvent(ShopConfig.evtShopMysteryContentClick, self._FocusItemDetail, self)
end

-- Original source @ShopMainPanel.lua, lines 177-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:RemoveShutDownEvts]
ShopMainPanel.RemoveShutDownEvts = function(self)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMixShopItemsFresh, self.OnFreshCurMixShopItems)
  self:RemoveLuaEvent(Module.Shop.Config.evtTargetMerchantIdChanged, self._OnTargetMerchantChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtSelectedSItemChanged, self._OnSelectedSItemChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtTargetExchangeIdChanged, self._OnTargetExchangeIdChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtSelectedMItemChanged, self._OnSelectedMItemChanged)
  self:RemoveLuaEvent(Server.ShopMysteryServer.Events.evtMysteryShopItemsRefresh, self.OnFreshCurMysteryShopItems)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopItemReGenerated, self.OnShopItemReGenerated)
  self:RemoveLuaEvent(Module.Shop.Config.evtShopDropDownListGen, self.OnShopDropDownListGen)
  self:RemoveLuaEvent(Server.InventoryServer.Events.evtPostUpdateDeposData, self._OnDeposUpdate)
  self:RemoveLuaEvent(ShopConfig.evtShopMerchantContentClick, self._FocusItemDetail)
  self:RemoveLuaEvent(ShopConfig.evtShopMysteryContentClick, self._FocusItemDetail)
end

-- Original source @ShopMainPanel.lua, lines 191-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnShowBegin]
ShopMainPanel.OnShowBegin = function(self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.OnPrestigeLvUpgraded, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.OnSeasonLevelUpdate, self)
  self:AddLuaEvent(Server.QuestServer.Events.evtUpdateQuestState, self.OnUpdateQuestState, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtListItemClicked, self._OnItemClicked, self)
  self:AddLuaEvent(Module.ItemDetail.Config.evtItemDetailInputBoxValueChanged, self._OnItemDetailInputBoxValueChanged, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtItemClicked, self._OnItemClicked, self)
  self:AddLuaEvent(Module.Shop.Config.evtLabelNo1ConfigUpdated, self._OnLabelNo1ConfigUpdated, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtSItemFreshIsInPansicing, self._OnFreshIsInPansicing, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopFinished, self._OnShopFinished, self)
  self:AddLuaEvent(Server.ShopMysteryServer.Events.evtMysteryShopFinished, self.OnMysteryShopFinished, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantGiftFresh, self._OnMerchantGiftFresh, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtShopOptTypeChanged, self._OnShopTopTypeDataChanged, self)
  self:AddLuaEvent(Module.Shop.Config.evtShopMysteryCDUp, self.OnMysteryCDUp, self)
  self:AddLuaEvent(Module.Shop.Config.evtShopMysteryDoRaffle, self.OnMysteryDoRaffle, self)
  self:AddLuaEvent(Module.Shop.Config.evtShopMysteryContentFocus, self.OnMysteryFocus, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected, self)
  local merchantId = Module.Shop.Field:GetCurTargetMerchantId()
  self:InitGroupTab(merchantId)
  if merchantId then
    local hasPage2 = self._merchantHasPage2Cache[merchantId]
    self:SetShopContentUIType(hasPage2)
  end
  if IsHD() then
    self:_InitUINavigation()
    WidgetUtil.SetFreeAnalogCursorAutoFocusDisabled(self, true)
  end
end

-- Original source @ShopMainPanel.lua, lines 232-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnShow]
ShopMainPanel.OnShow = function(self)
end

-- Original source @ShopMainPanel.lua, lines 235-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnHideBegin]
ShopMainPanel.OnHideBegin = function(self)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self.OnPrestigeLvUpgraded)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.OnSeasonLevelUpdate)
  self:RemoveLuaEvent(Server.QuestServer.Events.evtUpdateQuestState, self.OnUpdateQuestState)
  self:RemoveLuaEvent(Module.Inventory.Config.Events.evtListItemClicked, self._OnItemClicked)
  self:RemoveLuaEvent(Module.ItemDetail.Config.evtItemDetailInputBoxValueChanged, self._OnItemDetailInputBoxValueChanged)
  self:RemoveLuaEvent(Module.CommonWidget.Config.Events.evtItemClicked, self._OnItemClicked)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtSItemFreshIsInPansicing, self._OnFreshIsInPansicing)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopFinished, self._OnShopFinished)
  self:RemoveLuaEvent(Server.ShopMysteryServer.Events.evtMysteryShopFinished, self.OnMysteryShopFinished)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantGiftFresh, self._OnMerchantGiftFresh)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtShopOptTypeChanged, self._OnShopTopTypeDataChanged)
  self:RemoveLuaEvent(Module.Shop.Config.evtShopMysteryCDUp, self.OnMysteryCDUp)
  self:RemoveLuaEvent(Module.Shop.Config.evtShopMysteryDoRaffle, self.OnMysteryDoRaffle)
  self:RemoveLuaEvent(Module.Shop.Config.evtLabelNo1ConfigUpdated, self._OnLabelNo1ConfigUpdated)
  self:RemoveLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected)
  self:RemoveLuaEvent(Module.Shop.Config.evtShopMysteryContentFocus, self.OnMysteryFocus, self)
  if IsHD() then
    self:_DisableUINavigation()
    self:_DisableItemDetailGamepadInputs()
    if self._gamepadSummaryList then
      Module.CommonBar:RecoverBottomBarInputSummaryList()
      self._gamepadSummaryList = nil
    end
    WidgetUtil.SetFreeAnalogCursorAutoFocusDisabled(self, false)
  end
end

-- Original source @ShopMainPanel.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnActivate]
ShopMainPanel.OnActivate = function(self)
  self:AddLimitItemMinuteTimer()
end

-- Original source @ShopMainPanel.lua, lines 274-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnDeactivate]
ShopMainPanel.OnDeactivate = function(self)
  self:RemoveShutDownEvts()
  self._labelNo1, self._labelNo2 = nil, nil
  Module.Shop.Field:SetCurSelectedShopItem(nil)
  Module.Shop.Field:SetCurSelectedMysteryShopItem(nil)
  Module.Shop.Field:SetTargetExchangeId(nil, false)
  Server.ShopServer:SetLimitClicker(false, false)
  self:RemoveLimitMinuteTimer()
  self:_RemoveShopContent()
  self:_RemoveMysteryMask()
  self:_RemoveItemDetailView()
  self:TryHideDetailView()
  if self._wtShopArenaContent then
    Facade.UIManager:RemoveSubUIByParent(self, self.wtArenaContentRoot)
    self._wtShopArenaContent = nil
  end
end

-- Original source @ShopMainPanel.lua, lines 294-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:AddLimitItemMinuteTimer]
ShopMainPanel.AddLimitItemMinuteTimer = function(self)
  self:RemoveLimitMinuteTimer()
  self.limitMinuteTimer = Timer:NewIns(1, -1)
  self.limitMinuteTimer:AddListener(self.LimitItemUpdate, self)
  self.limitMinuteTimer:Start()
end

-- Original source @ShopMainPanel.lua, lines 301-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:LimitItemUpdate]
ShopMainPanel.LimitItemUpdate = function(self)
  local localTimeStamp = Facade.ClockManager:GetLocalTimestamp()
  local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(localTimeStamp)
  if self.lastMinute then
    if self.lastMinute ~= min then
      self:RefreshLimitItemTxt()
      self.lastMinute = min
    end
  else
    self.lastMinute = min
  end
end

-- Original source @ShopMainPanel.lua, lines 315-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:RefreshLimitItemTxt]
ShopMainPanel.RefreshLimitItemTxt = function(self)
  Module.Shop.Config.evtLimitSItemCDChanged:Invoke()
  if self._wtTimeLimitTxt and self._wtPaddingBoxDetail:IsVisible() then
    local curShopItem = Module.Shop.Field:GetCurSelectedShopItem()
    if curShopItem then
      self._wtTimeLimitTxt:SetText(curShopItem:TryGetLimitTimeStr())
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 325-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnClose]
ShopMainPanel.OnClose = function(self)
  self._labelNo1, self._labelNo2 = nil, nil
  Module.Shop.Field:SetCurSelectedShopItem(nil)
  Module.Shop.Field:SetCurSelectedMysteryShopItem(nil)
  Module.Shop.Field:SetTargetExchangeId(nil, false)
  self:_ClearShopContent()
  self:_ClearMysteryMask()
  self:_ClearItemDetailView()
  self:ClearExchangeContent()
  self:RemoveAllLuaEvent()
end

-- Original source @ShopMainPanel.lua, lines 340-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:SetMaskView]
ShopMainPanel.SetMaskView = function(self)
  self._isMystery = Module.Shop.Field:GetIsMystery()
  if self._isMystery then
    self._wtSlotForMysteryMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:_RemoveMysteryMask()
    self._mysteryStateOnEnter = Server.ShopMysteryServer:GetMysteryState()
    self._shopMysteryMaskWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ShopMysteryMask, self._wtSlotForMysteryMask, nil)
    self:SetMysteryShowForm()
  else
    local curLabelNo1 = Module.Shop.Field:GetCurSelectedLabelNoID()
    local IsActivityLabel, startTime, endTime = Server.ShopServer:CheckIsFloatingLabelNo1(curLabelNo1)
    if IsActivityLabel then
      self._wtSlotForMysteryMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self:_RemoveMysteryMask()
      Facade.UIManager:AddSubUI(self, UIName2ID.ShopActivityMask, self._wtSlotForMysteryMask, nil, curLabelNo1, endTime)
    else
      self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self:_RemoveMysteryMask()
      if IsHD() then
        if self._gamepadSummaryList then
          Module.CommonBar:RecoverBottomBarInputSummaryList()
          self._gamepadSummaryList = nil
        end
        if not self._gamepadSummaryList then
          self._gamepadSummaryList = {
            {
              actionName = "ShopDetail",
              func = nil,
              caller = nil,
              bUIOnly = true
            },
            {
              actionName = "ShopDepartmentLevel",
              func = function()
                Module.Shop:ShowPrestigeUsagePanel(Module.Shop.Field:GetCurTargetMerchantId())
              end,
              caller = nil,
              bUIOnly = false
            }
          }
          Module.CommonBar:SetBottomBarTempInputSummaryList(self._gamepadSummaryList, false, false)
        end
      end
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 382-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:SetMysteryShowForm]
ShopMainPanel.SetMysteryShowForm = function(self)
  local mysteryState = Server.ShopMysteryServer:GetMysteryState()
  if mysteryState == EMysteryState.Raffled then
    self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtSlotForContent:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._wtSlotForMysteryMask:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ShopMainPanel.lua, lines 395-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnShopDropDownListGen]
ShopMainPanel.OnShopDropDownListGen = function(self, sortTabTxtList)
  self._isMystery = Module.Shop.Field:GetIsMystery()
  if sortTabTxtList and 0 < #sortTabTxtList then
    self:SetOffset(true)
  elseif self._isMystery then
    self:SetOffset(true)
  else
    self:SetOffset(false)
  end
  if Server.ShopServer:CheckIsFloatingLabelNo1(Module.Shop.Field:GetCurSelectedLabelNoID()) then
    self:SetOffset(true)
  end
end

-- Original source @ShopMainPanel.lua, lines 416-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnShopMainFreshUI]
ShopMainPanel.OnShopMainFreshUI = function(self)
  self:SetMaskView()
  Module.Shop.Field:SetCurSelectedShopItem(nil)
  Module.Shop.Field:SetCurSelectedMysteryShopItem(nil)
  Module.Shop.Field:SetTargetExchangeId(nil, false)
  if curShopFlitType == EShopFlitType.FliterFunction then
    Server.ShopServer:SetCurrentOptType(EShopOptType.Exchange)
    LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.ExchangeItem)
  else
    Server.ShopServer:SetCurrentOptType(EShopOptType.Purchase)
    LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.BuyItem)
  end
  self._wtContenCanvas:SetRenderOpacity(1)
end

-- Original source @ShopMainPanel.lua, lines 432-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnTargetExchangeIdChanged]
ShopMainPanel.OnTargetExchangeIdChanged = function(self, curTargetExchangId)
  if curTargetExchangId and Module.Shop.Field:GetIsForceSelectTargetExchangeId() then
    self:SetMaskView()
    local shopItem = Server.ShopServer:GetShopItemByExchangeId(curTargetExchangId)
    if shopItem then
      self:CheckTabInfo(shopItem.merchantId, shopItem.labelNo1)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 450-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:InitGroupTab]
ShopMainPanel.InitGroupTab = function(self, merchantId)
  local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
  if curShopFlitType == EShopFlitType.FliterFunction then
    Module.CommonBar:RegStackUITopBarTabGroupRegInfo(self, {})
  else
    self:_InitShoppingTab(merchantId)
  end
end

-- Original source @ShopMainPanel.lua, lines 459-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_InitShoppingTab]
ShopMainPanel.InitShoppingTab = function(self, merchantId)
  local topTabGroupRegInfo = self:GetCommonBarRegInfo(merchantId)
  Module.CommonBar:RegStackUITopBarTabGroupRegInfo(self, topTabGroupRegInfo)
end

-- Original source @ShopMainPanel.lua, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:CheckTabInfo]
ShopMainPanel.CheckTabInfo = function(self, merchantId, labelNo1)
  Module.CommonBar:CheckTopTabGroupTabLevel23(self:GetDefaultMidIdx(merchantId), self:GetDefaultLabelNo1Idx(), true, true)
end

-- Original source @ShopMainPanel.lua, lines 468-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:GetCommonBarRegInfo]
ShopMainPanel.GetCommonBarRegInfo = function(self, merchantId, labelNo1Id)
  local defalutIdx, tabTxtList, imgPathList, reddotRegItemList, reddotTrieRegItemList, tertiaryTabs, fCallback, lockDataList = self:_GetCurFirstMerchantLabelTextList(merchantId, labelNo1Id)
  local info = {
    defalutIdx = defalutIdx,
    tabTxtList = tabTxtList,
    imgPathList = imgPathList,
    fCallbackIns = fCallback,
    tabGroupSize = FVector2D(1904, 96),
    tabSpaceMargin = FMargin(0, 0, 16, 0),
    bTriggerCallback = true,
    bNewReddotTrie = true,
    reddotTrieRegItemList = reddotTrieRegItemList,
    tertiaryTabs = tertiaryTabs,
    lockDataList = lockDataList
  }
  return info
end

-- Original source @ShopMainPanel.lua, lines 489-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_GetCurFirstMerchantLabelTextList]
ShopMainPanel.GetCurFirstMerchantLabelTextList = function(self, merchantId, labelNo1Id)
  local defalutIdx = self:GetDefaultMidIdx(merchantId)
  local tabTxtList = {}
  local imgPathList = {}
  local reddotRegItemList = {}
  local reddotTrieRegItemList = {}
  local tertiaryTabs = {}
  local lockDataList = {}
  local fCallbackIns = SafeCallBack(self._OnShopMerchantIdxChanged, self)
  local midList = Server.ShopServer:GetMerchantIdList()
  local isNotArena = not Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  for idx, mid in ipairs(midList) do
    local sectorInfo = ShopSectorLogic.GetSectorInfoByMid(mid)
    table.insert(tabTxtList, sectorInfo.TraderSectorTypeName)
    local key = string.format("NewUnlock_Merchant%s", mid)
    if mid == Module.Shop.Config.ResearchMerchantId and isNotArena then
      table.insert(reddotTrieRegItemList, {
        uiNavId = UIName2ID.TopBar,
        reddotDataConfigWithStyleList = {
          {
            obType = EReddotTrieObserverType.Shop,
            key = key
          },
          {
            obType = EReddotTrieObserverType.Shop,
            key = "DoRaffle"
          }
        }
      })
    else
      table.insert(reddotTrieRegItemList, {
        uiNavId = UIName2ID.TopBar,
        reddotDataConfigWithStyleList = {
          {
            obType = EReddotTrieObserverType.Shop,
            key = key
          }
        }
      })
    end
    if DFHD_LUA == 0 then
      local merchantStruct = Server.ShopServer:GetMerchantStructById(mid)
      local prestigeConfig = merchantStruct:GetPrestigeConfig()
      local prestigePath = prestigeConfig.img_path
      if prestigePath then
        table.insert(imgPathList, prestigePath)
      else
        logerror("ShopMainPanel:_GetCurFirstMerchantLabelTextList mid = ", mid, "no prestigePath")
      end
    end
    if mid ~= merchantId then
      labelNo1Id = nil
    end
    local defalutIdx, tabTxtList, imgPathList, reddotRegItemList, reddotTrieRegItemList, fCallback = self:_GetCurSecondMid2LabelNo1IdxAndTxtList(mid, labelNo1Id)
    local length = #tabTxtList
    local size = 6 < length and FVector2D(280, 96) or FVector2D(378, 96)
    self._merchantHasPage2Cache[mid] = 1 < length
    if 1 < length then
      table.insert(tertiaryTabs, {
        defalutIdx = defalutIdx,
        tabTxtList = tabTxtList,
        imgPathList = imgPathList,
        reddotRegItemList = reddotRegItemList,
        reddotTrieRegItemList = reddotTrieRegItemList,
        fCallbackIns = fCallback,
        bNewReddotTrie = true,
        tabSingleItemSize = size
      })
      if mid == 1 then
        table.insert(lockDataList, {
          firstLockID = nil,
          secondLockID = SwitchModuleID.ModuleMallBattleStore,
          fFailedCallback = CreateCallBack(self.ShowMerchantUnlockTips, self, mid),
          failedCallbackCaller = self
        })
      elseif mid == 2 then
        table.insert(lockDataList, {
          firstLockID = nil,
          secondLockID = SwitchModuleID.ModuleMallHealStore,
          fFailedCallback = CreateCallBack(self.ShowMerchantUnlockTips, self, mid),
          failedCallbackCaller = self
        })
      elseif mid == 3 then
        table.insert(lockDataList, {
          firstLockID = nil,
          secondLockID = SwitchModuleID.ModuleMallSupportStore,
          fFailedCallback = CreateCallBack(self.ShowMerchantUnlockTips, self, mid),
          failedCallbackCaller = self
        })
      elseif mid == 4 then
        table.insert(lockDataList, {
          firstLockID = nil,
          secondLockID = SwitchModuleID.ModuleMallTacticsStore,
          fFailedCallback = CreateCallBack(self.ShowMerchantUnlockTips, self, mid),
          failedCallbackCaller = self
        })
      elseif mid == 5 then
        local second_LockID = isNotArena and SwitchModuleID.ModuleMallResearchStore or SwitchModuleID.ModuleMallSOLChallengeResearchStore
        table.insert(lockDataList, {
          firstLockID = nil,
          secondLockID = second_LockID,
          fFailedCallback = CreateCallBack(self.ShowMerchantUnlockTips, self, mid),
          failedCallbackCaller = self
        })
      end
    else
      table.insert(tertiaryTabs, {})
      table.insert(lockDataList, {})
    end
  end
  return defalutIdx, tabTxtList, imgPathList, reddotRegItemList, reddotTrieRegItemList, tertiaryTabs, fCallbackIns, lockDataList
end

-- Original source @ShopMainPanel.lua, lines 577-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:ShowMerchantUnlockTips]
ShopMainPanel.ShowMerchantUnlockTips = function(self, merchantId)
  Module.CommonTips:ShowSimpleTip(MerchantLogic.GetMerchantUnlockTipsByMId(merchantId))
end

-- Original source @ShopMainPanel.lua, lines 582-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_GetCurSecondMid2LabelNo1IdxAndTxtList]
ShopMainPanel.GetCurSecondMid2LabelNo1IdxAndTxtList = function(self, merchantId, labelNo1Id)
  local defalutIdx = self:GetDefaultLabelNo1Idx()
  local tabTxtList = {}
  local imgPathList = {}
  local reddotRegItemList = {}
  local reddotTrieRegItemList = {}
  local fCallbackIns = SafeCallBack(self._OnShopLabelNo1IdxChanged, self)
  local sortLabelNo1DataList = Module.Shop.Field:GetSortLabelNo1DataListByMid(merchantId)
  local isNotArena = not Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  for mainIdx, sortLabelNo1Data in ipairs(sortLabelNo1DataList) do
    table.insert(tabTxtList, sortLabelNo1Data.mainName)
    table.insert(imgPathList, sortLabelNo1Data.mainIconPath)
    local key = string.format("NewUnlock_Merchant%s_LabelNo1%s", merchantId, sortLabelNo1Data.mainId)
    if sortLabelNo1Data.mainId == Module.Shop.Config.ELabelNo1Type.TimeGoods and isNotArena then
      table.insert(reddotTrieRegItemList, {
        uiNavId = UIName2ID.TopBar,
        reddotDataConfigWithStyleList = {
          {
            obType = EReddotTrieObserverType.Shop,
            key = key
          },
          {
            obType = EReddotTrieObserverType.Shop,
            key = "DoRaffle"
          }
        }
      })
    else
      table.insert(reddotTrieRegItemList, {
        uiNavId = UIName2ID.TopBar,
        reddotDataConfigWithStyleList = {
          {
            obType = EReddotTrieObserverType.Shop,
            key = key
          }
        }
      })
    end
  end
  if DFHD_LUA ~= 1 then
    imgPathList = {}
  end
  return defalutIdx, tabTxtList, imgPathList, reddotRegItemList, reddotTrieRegItemList, fCallbackIns
end

-- Original source @ShopMainPanel.lua, lines 624-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:GetDefaultMidIdx]
ShopMainPanel.GetDefaultMidIdx = function(self, merchantId)
  local curMerchantId = merchantId or Module.Shop.Field:GetCurTargetMerchantId()
  if curMerchantId then
    return Module.Shop.Field:GetCurSelectedMerchantIdx(curMerchantId)
  end
  return 1
end

-- Original source @ShopMainPanel.lua, lines 632-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:GetDefaultLabelNo1Idx]
ShopMainPanel.GetDefaultLabelNo1Idx = function(self)
  if Module.Shop.Field:GetShopMainFlitType() == EShopFlitType.ExchangeId or Module.Shop.Field:GetShopMainFlitType() == EShopFlitType.MerchantId then
    return Module.Shop.Field:GetCurSelectedLabelIdx()
  else
    return 1
  end
end

-- Original source @ShopMainPanel.lua, lines 646-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnShopLabelNo1IdxChanged]
ShopMainPanel.OnShopLabelNo1IdxChanged = function(self, curActiveIndex, lastActiveIndex)
  if Module.Shop.Field:GetCurSelectedLabelIdx() ~= curActiveIndex then
    local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
    if curShopFlitType == EShopFlitType.FliterFunction then
      self:OnShopMainFreshUI()
    else
      Module.Shop.Field:SetCurSelectedLabelIdx(curActiveIndex, 1)
      self:OnShopMainFreshUI()
    end
  end
  self:SendLogAnalysis()
end

-- Original source @ShopMainPanel.lua, lines 660-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnShopMerchantIdxChanged]
ShopMainPanel.OnShopMerchantIdxChanged = function(self, curMidIdx, lastMidIdx)
  local curSelectedMidIdx = Module.Shop.Field:GetCurSelectedMerchantIdx()
  local merchantIdList = Server.ShopServer:GetMerchantIdList()
  if curSelectedMidIdx ~= curMidIdx then
    local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
    if curShopFlitType == EShopFlitType.FliterFunction then
      self:OnShopMainFreshUI()
    else
      Module.Shop.Field:SetCurSelectedShopItem(nil)
      Module.Shop.Field:SetCurSelectedMerchantIdx(curMidIdx, true)
      self:OnShopMainFreshUI()
      ShopLogic:SendLogAnalysis()
      self:InitGroupTab()
    end
    self:CheckTabInfo()
    local curMerchantId = merchantIdList[curMidIdx]
    if curMerchantId then
      local hasPage2 = self._merchantHasPage2Cache[curMerchantId]
      self:SetShopContentUIType(hasPage2)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 687-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:SendLogAnalysis]
ShopMainPanel.SendLogAnalysis = function(self)
  local buttonId
  local labelNo1 = Module.Shop.Field:GetCurSelectedLabelNoID()
  if labelNo1 then
    if DFHD_LUA == 1 then
      buttonId = ELabelNo1ToButtonIdHD[labelNo1]
    else
      buttonId = ELabelNo1ToButtonIdHD[labelNo1]
    end
    if buttonId then
      LogAnalysisTool.SignButtonClicked(buttonId)
    else
      logerror("ShopMainPanel:SendLogAnalysis()" .. labelNo1 .. "没有找到对应的ButtonId")
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 704-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnShopTopTypeDataChanged]
ShopMainPanel.OnShopTopTypeDataChanged = function(self, shopOptType)
  local targetMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
  Module.CommonBar:CheckTopTabGroup(targetMerchantId, true)
end

-- Original source @ShopMainPanel.lua, lines 710-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnTargetMerchantChanged]
ShopMainPanel.OnTargetMerchantChanged = function(self, targetMerchantId)
  self.limitShopItems = Server.ShopServer:GetLimitShopItemListByMid(targetMerchantId, MallLimitType.Hour)
end

-- Original source @ShopMainPanel.lua, lines 715-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_ClearShopContent]
ShopMainPanel.ClearShopContent = function(self)
  if self.isContentOwner then
    Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForContent)
  end
end

-- Original source @ShopMainPanel.lua, lines 721-726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_RemoveShopContent]
ShopMainPanel.RemoveShopContent = function(self)
  self.emptyContent = nil
  if self.isContentOwner then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForContent)
  end
end

-- Original source @ShopMainPanel.lua, lines 728-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_ClearMysteryMask]
ShopMainPanel.ClearMysteryMask = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForMysteryMask)
end

-- Original source @ShopMainPanel.lua, lines 732-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_RemoveMysteryMask]
ShopMainPanel.RemoveMysteryMask = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForMysteryMask)
end

-- Original source @ShopMainPanel.lua, lines 736-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_ClearItemDetailView]
ShopMainPanel.ClearItemDetailView = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtItemDetailSlot)
end

-- Original source @ShopMainPanel.lua, lines 740-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_RemoveItemDetailView]
ShopMainPanel.RemoveItemDetailView = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtItemDetailSlot)
end

-- Original source @ShopMainPanel.lua, lines 744-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnFreshCurMixShopItems]
ShopMainPanel.OnFreshCurMixShopItems = function(self, curMixShopItems)
  local count = #curMixShopItems
  if 0 < count then
    self:CreateShopContent(false)
    local curLabelNo1, curLabelNo2 = Module.Shop.Field:GetCurSelectedLabelNoID()
    local isArenaShop = Module.Shop.Field:GetShopType() == Server.ShopServer.ShopType.Arena
    if isArenaShop then
      if not self._wtShopArenaContent then
        self:_CreateArenaContent()
      end
      local arenaContent = getfromweak(self._wtShopArenaContent)
      if arenaContent and arenaContent.RefreshWithMixShopItems then
        if self._labelNo1 ~= curLabelNo1 or self._labelNo2 ~= curLabelNo2 then
          arenaContent:RefreshWithMixShopItems(curMixShopItems, true)
          self._labelNo1, self._labelNo2 = curLabelNo1, curLabelNo2
        else
          arenaContent:RefreshWithMixShopItems(curMixShopItems, false)
        end
      end
    elseif self._wtShopMerchantContent and self._wtShopMerchantContent.RefreshWithMixShopItems then
      if self._labelNo1 ~= curLabelNo1 or self._labelNo2 ~= curLabelNo2 then
        self._wtShopMerchantContent:RefreshWithMixShopItems(curMixShopItems, true)
        self._labelNo1, self._labelNo2 = curLabelNo1, curLabelNo2
      else
        self._wtShopMerchantContent:RefreshWithMixShopItems(curMixShopItems, false)
      end
    end
  else
    self:CreateShopContent(true)
  end
end

-- Original source @ShopMainPanel.lua, lines 783-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnFreshCurMysteryShopItems]
ShopMainPanel.OnFreshCurMysteryShopItems = function(self, curMysteryShopItems)
  self:SetMysteryShowForm()
  local count = #curMysteryShopItems
  if 0 < count then
    self:CreateShopContent(false, true)
    if self._wtShopMysteryContent and self._wtShopMysteryContent.RefreshWithmysteryShopItems then
      self._wtShopMysteryContent:RefreshWithmysteryShopItems(curMysteryShopItems)
    end
  else
    self:CreateShopContent(true, true)
  end
end

-- Original source @ShopMainPanel.lua, lines 796-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:CreateShopContent]
ShopMainPanel.CreateShopContent = function(self, isEmpty, isMystery)
  if isEmpty then
    if not self.emptyContent then
      self:_RemoveShopContent()
      self.emptyContent = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtSlotForContent)
      local emptyContent = getfromweak(self.emptyContent)
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(emptyContent)
      local anchors = FAnchors()
      anchors.Minimum = FVector2D(0, 0)
      anchors.Maximum = FVector2D(1, 1)
      if canvasSlot then
        canvasSlot:SetAnchors(anchors)
        canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
      end
      emptyContent:BP_SetText(Module.Shop.Config.Loc.ShopItemListNil)
      emptyContent:BP_SetTypeWithParam(1)
      emptyContent:SetRenderTranslation(FVector2D(0, -75))
      emptyContent:Visible()
      self.isContentOwner = true
    end
    self._wtShopMysteryContent:SetVisibility(ESlateVisibility.Collapsed)
    self._wtShopMerchantContent:SetVisibility(ESlateVisibility.Collapsed)
    self:_HideArenaContent()
  else
    self:_RemoveShopContent()
    self._wtShopMysteryContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    if isMystery then
      self._wtShopMerchantContent:SetVisibility(ESlateVisibility.Collapsed)
      self:_HideArenaContent()
    else
      local isArenaShop = Module.Shop.Field:GetShopType() == Server.ShopServer.ShopType.Arena
      if isArenaShop then
        if not self._wtShopArenaContent then
          self:_CreateArenaContent()
        end
        self._wtShopMerchantContent:SetVisibility(ESlateVisibility.Collapsed)
        self:_ShowArenaContent()
      else
        self._wtShopMerchantContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        self:_HideArenaContent()
      end
      self._wtShopMysteryContent:SetVisibility(ESlateVisibility.Collapsed)
    end
    if IsHD() and self._navGroups then
      self:_UpdateContentNavFocus()
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 853-906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnMerchantGiftFresh]
ShopMainPanel.OnMerchantGiftFresh = function(self, res)
  loginfo("_OnMerchantGiftFresh start")
  local curShopFlitType = Module.Shop.Field:GetShopMainFlitType()
  if curShopFlitType == EShopFlitType.MerchantId then
    local merchantId = Module.Shop.Field:GetCurTargetMerchantId()
    local gifts = Server.ShopServer:GetAllGiftListByMerchantId(merchantId)
    local new_gifts = res.new_gifts
    local bGifts = gifts and next(gifts) and 0 < #gifts
    local bShowNewGifts = false
    local giftItem
    if bGifts then
      if new_gifts and next(new_gifts) then
        local prop_info = new_gifts[#new_gifts].prop_info
        if prop_info and prop_info.id and ItemConfigTool.GetItemConfigById(prop_info.id) then
          giftItem = ItemBase:NewIns(prop_info.id, prop_info.num, prop_info.gid, false)
          giftItem:SetRawPropInfo(prop_info)
          bShowNewGifts = true
          loginfo("_OnMerchantGiftFresh new_gifts触发新礼物！！！！！")
        else
          bShowNewGifts = false
          loginfo("_OnMerchantGiftFresh 有new gifts，但不合法:", new_gifts)
        end
      else
        local lastGiftInfo = gifts[#gifts]
        local prop_info = lastGiftInfo.prop_info
        if prop_info and prop_info.id and ItemConfigTool.GetItemConfigById(prop_info.id) then
          giftItem = ItemBase:NewIns(prop_info.id, prop_info.num, prop_info.gid, false)
          giftItem:SetRawPropInfo(prop_info)
          bShowNewGifts = false
          loginfo("_OnMerchantGiftFresh new_gifts未触发, 但是有旧礼物未领取:", gifts)
        else
          bShowNewGifts = false
          loginfo("_OnMerchantGiftFresh 有gifts旧礼物，但不合法:", gifts)
        end
      end
      if bShowNewGifts then
        self:PlayWidgetAnimAt(self.Anim_BG, 0, 1, EUMGSequencePlayMode.Reverse, 1)
      else
        self:PlayWidgetAnimAt(self.Anim_BG, self.Anim_BG:GetEndTime(), 1, EUMGSequencePlayMode.Reverse)
      end
      self._wtMerchantDetail:SetIsShowNewGifts(giftItem, bShowNewGifts, bGifts)
    else
      self:PlayWidgetAnimAt(self.Anim_BG, self.Anim_BG:GetEndTime(), 1, EUMGSequencePlayMode.Reverse)
      self._wtMerchantDetail:SetIsShowNewGifts(nil, false, false)
    end
  else
    loginfo("_OnMerchantGiftFresh pageType not valid", self.pageType)
  end
end

-- Original source @ShopMainPanel.lua, lines 912-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnSelectedSItemChanged]
ShopMainPanel.OnSelectedSItemChanged = function(self, shopItem)
  self._cacheInputNum = self:_TryGetDefaultBuyNum(shopItem)
  self:FreshDetailByShopItem(shopItem, self._cacheInputNum)
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ShopMainPanel.lua, lines 919-923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnSelectedMItemChanged]
ShopMainPanel.OnSelectedMItemChanged = function(self, mysteryItem)
  self._cacheInputNum = 1
  self:FreshDetailByMysteryItem(mysteryItem, self._cacheInputNum)
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ShopMainPanel.lua, lines 925-937.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnItemDetailInputBoxValueChanged]
ShopMainPanel.OnItemDetailInputBoxValueChanged = function(self, curValue, minValue, maxValue, btnIns)
  if self:IsVisible() and self._cacheInputNum ~= curValue then
    self._cacheInputNum = curValue
    local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
    if shopItem then
      self:FreshDetailContent(shopItem, self._cacheInputNum, btnIns)
    else
      logerror("ShopMainPanel:_OnItemDetailInputBoxValueChanged 出问题，当前没有选中的商品")
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 939-962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnClickWishBtn]
ShopMainPanel.OnClickWishBtn = function(self)
  if self._bDelayDisabled then
    return
  end
  local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
  local param = {
    EWishSceneType.Shop,
    shopItem.exchangeId,
    self._cacheInputNum
  }
  local idList = {}
  local numList = {}
  local mapItemId2NeedNum = shopItem:GetItemCostNotEnoughList(self._cacheInputNum)
  local costItemIdList = shopItem:GetCostItemIdList()
  for _, id in ipairs(costItemIdList) do
    local needNum = mapItemId2NeedNum[id] or 0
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

-- Original source @ShopMainPanel.lua, lines 964-987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnClickMysteryWishBtn]
ShopMainPanel.OnClickMysteryWishBtn = function(self)
  if self._bDelayDisabled then
    return
  end
  local mysteryItem = Module.Shop.Field:SetCurSelectedMysteryShopItem()
  local idList = {}
  local numList = {}
  local mapItemId2NeedNum = mysteryItem:GetItemCostNotEnoughList()
  local costItemIdList = mysteryItem:GetCostItemIdList()
  for _, id in ipairs(costItemIdList) do
    local needNum = mapItemId2NeedNum[id] or 0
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
  Server.InventoryServer:MarkItemsLabel(idList, numList, true, nil, fOnCallback)
end

-- Original source @ShopMainPanel.lua, lines 989-993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnClickExtraBtn]
ShopMainPanel.OnClickExtraBtn = function(self)
  local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
  local curBuyNum = self._cacheInputNum
  Module.Shop:TryCompleteExchangeCostItemList(shopItem, curBuyNum)
end

-- Original source @ShopMainPanel.lua, lines 995-998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnClickMysteryExtraBtn]
ShopMainPanel.OnClickMysteryExtraBtn = function(self)
  local mysteryItem = Module.Shop.Field:GetCurSelectedMysteryItem()
  Module.Shop:TryCompleteMysteryExchangeCostItemList(mysteryItem)
end

-- Original source @ShopMainPanel.lua, lines 1006-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:FreshDetailByShopItem]
ShopMainPanel.FreshDetailByShopItem = function(self, shopItem, curBuyNum, detailMaskType)
  if shopItem then
    local itemDetailView = self:CreateItemDetailView(shopItem)
    if itemDetailView then
      local minNum = 1
      local curStepNum = shopItem.shopStepCount or 1
      if curBuyNum == curStepNum then
        minNum = curStepNum
      end
      local optType = shopItem:GetExchangeType()
      local shopBtnType, bShowBtn, btnNavId = self:_GetDetailBtnByShopOptType(optType, shopItem, curBuyNum)
      local num = shopItem:GetItemPurchaseLimit()
      local newItem = ItemBase:New(shopItem.item.id, 1, shopItem.item.gid, false)
      local propInfo = clone(shopItem.item:GetRawPropInfo())
      propInfo.num = 1
      newItem:SetRawPropInfo(propInfo)
      newItem.num = num
      local fLoadFinishCallback = CreateCallBack(self._GenDetailContentByShopOptType, self, optType, curBuyNum)
      itemDetailView:SetIsOutBtnSlot(true)
      itemDetailView:IsShowIconItem(false)
      itemDetailView:SetFromItemView(true)
      itemDetailView:UpdateItem(newItem, bShowBtn, {shopBtnType}, btnNavId, nil, fLoadFinishCallback, curBuyNum, curStepNum, minNum)
      self:HideWeaponBulletPanel(newItem, itemDetailView)
      self:FreshShopPackage(itemDetailView, shopItem)
      itemDetailView:SetCloseBtnVisible(false)
      local itemFeature = shopItem.item:GetFeature()
      if itemFeature and itemFeature:GetFeatureType() == EFeatureType.Weapon and itemFeature:IsWeapon() then
        local itemDetailContentWeapon = itemDetailView:GetDetailContent()
        if itemDetailContentWeapon then
          itemDetailContentWeapon:SetWeaponBulletVisible(false)
        end
      end
    else
      loginfo("ShopMainPanel:FreshDetailByShopItem itemDetailView创建失败")
    end
    if shopItem:GetExchangeType() == EShopOptType.Purchase then
      LogAnalysisTool.SetCurHaveItemDetailUI(LogAnalysisTool.EItemDetailFromUIType.BuyItem)
    else
      LogAnalysisTool.SetCurHaveItemDetailUI(LogAnalysisTool.EItemDetailFromUIType.ExchangeItem)
    end
    self:TryShowDetailView()
  else
    self:TryHideDetailView()
  end
end

-- Original source @ShopMainPanel.lua, lines 1072-1170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:FreshDetailByMysteryItem]
ShopMainPanel.FreshDetailByMysteryItem = function(self, mysteryItem)
  if mysteryItem then
    local itemDetailView, canvasBtnMask = self:CreateItemDetailView(mysteryItem)
    if itemDetailView then
      local curBuyNum = 1
      local obType = EShopOptType.Exchange
      local txtStyle = "%s"
      local bShowBtn = true
      local styleIndex = 0
      if not mysteryItem:GetIsSufficient() then
        styleIndex = 1
      end
      local btnNavId = UIName2ID.ItemDetailViewBtnOneBtn
      local fProcessBtnClicked = CreateCallBack(function(self, mysteryItem, itemStuct)
        if mysteryItem:GetIsCostItemEnough() then
          if mysteryItem:GetIsTekniqAlloyBuy() then
            MysteryShopLogic.DoMysteryShopPropProcess(mysteryItem)
          else
            MysteryExchangeLogic.DoExchangeMysteryPropProcess(mysteryItem, nil)
          end
        else
          self:_OnClickMysteryExtraBtn()
        end
      end, self, mysteryItem)
      local fGetShopBtnTxt = CreateCallBack(function(self, mysteryItem, itemStuct)
        if not mysteryItem:GetIsSufficient() then
          self._EDetailBtnType = EDetailBtnType.CostMoney
          return Module.Shop.Config.Loc.SellOutBtnText
        elseif mysteryItem:GetIsCostItemEnough() then
          self._EDetailBtnType = EDetailBtnType.CostMoney
          if mysteryItem:GetIsTekniqAlloyBuy() then
            local currencyIconTxt = ECurrencyClientType2RichIconTxtV2[ECurrencyClientType.OnlyUnBind]
            local costId, costNum = mysteryItem:GetTekniqAlloyBuyCost()
            local param = {
              currencyIconTxt = currencyIconTxt,
              PriceStr = MathUtil.GetNumberFormatStr(costNum)
            }
            return StringUtil.Key2StrFormat(Module.ComparePrice.Config.Loc.BuyBtnText, param)
          end
          return Module.Shop.Config.Loc.ExchangeBtnEnough
        else
          self._EDetailBtnType = EDetailBtnType.NotCostMoney
          return Module.Shop.Config.Loc.ExchangeBtnNotEnough
        end
      end, self, mysteryItem)
      local num = 1
      local newItem = ItemBase:New(mysteryItem.item.id, 1, mysteryItem.item.gid, false)
      local propInfo = clone(mysteryItem:GetRawPropInfo())
      propInfo.num = 1
      newItem:SetRawPropInfo(propInfo)
      newItem.num = num
      local shopMysteryBtnType = {
        fOnClick = fProcessBtnClicked,
        txt = fGetShopBtnTxt,
        txtStyle = txtStyle,
        styleIndex = styleIndex,
        bEnable = mysteryItem:GetIsSufficient(),
        bDisabledBtnGamepad = true
      }
      local fLoadFinishCallback
      if mysteryItem:GetIsTekniqAlloyBuy() then
        fLoadFinishCallback = CreateCallBack(self._GenDetailContentByShopOptType, self, EShopOptType.Purchase, curBuyNum)
      else
        fLoadFinishCallback = CreateCallBack(self._GenDetailMysteryContent, self)
      end
      itemDetailView:SetIsOutBtnSlot(true)
      itemDetailView:IsShowIconItem(false)
      itemDetailView:UpdateItem(newItem, bShowBtn, {shopMysteryBtnType}, btnNavId, nil, fLoadFinishCallback, curBuyNum)
      self:HideWeaponBulletPanel(newItem, itemDetailView)
      self:FreshShopPackage(itemDetailView, mysteryItem)
      itemDetailView:SetCloseBtnVisible(false)
      LogAnalysisTool.SetCurHaveItemDetailUI(LogAnalysisTool.EItemDetailFromUIType.ExchangeItem)
      self:TryShowDetailView()
    end
  else
    self:TryHideDetailView()
  end
end

-- Original source @ShopMainPanel.lua, lines 1173-1182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:HideWeaponBulletPanel]
ShopMainPanel.HideWeaponBulletPanel = function(self, item, itemDetailView)
  if item then
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsWeapon() and itemDetailView and itemDetailView.SetWeaponBulletUnEquipVisible then
      itemDetailView:SetWeaponBulletVisible(false)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1184-1231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:CreateItemDetailView]
ShopMainPanel.CreateItemDetailView = function(self, shopItem)
  local itemDetailView
  if self._itemDetailViewInstanceID then
    local weakItemDetailView = Facade.UIManager:GetSubUI(self, UIName2ID.ItemDetailView, self._itemDetailViewInstanceID)
    self._itemDetailViewWeakIns = weakItemDetailView
    itemDetailView = getfromweak(weakItemDetailView)
  end
  if not itemDetailView then
    self:_RemoveItemDetailView()
    local weakItemDetailView, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailView, self._wtItemDetailSlot)
    self._itemDetailViewWeakIns = weakItemDetailView
    itemDetailView = getfromweak(weakItemDetailView)
    self._itemDetailViewInstanceID = instanceId
  end
  if itemDetailView then
    local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(itemDetailView)
    if slot then
      local commonAnchor = FAnchors()
      commonAnchor.Minimum = FVector2D(0, 0)
      commonAnchor.Maximum = FVector2D(1, 1)
      slot:SetAnchors(commonAnchor)
      slot:SetOffsets(FMargin(0, 0, 0, 0))
    end
    itemDetailView:SelfHitTestInvisible()
  else
    logerror("ShopMainPanel:CreateItemDetailView ItemDetailView创建失败")
  end
  if itemDetailView and IsHD() then
    self:_InitItemDetailGamepadInputs(itemDetailView)
  end
  return itemDetailView
end

-- Original source @ShopMainPanel.lua, lines 1233-1247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:FreshShopPackage]
ShopMainPanel.FreshShopPackage = function(self, itemDetailView, shopItem)
  if shopItem and itemDetailView then
    local needShowNum = shopItem.tradeContentCount > 1
    if needShowNum then
      itemDetailView:SetTradeMode(ETradeMode.ShowNum)
      itemDetailView:SetCustomShowNum(shopItem.tradeContentCount)
      itemDetailView:SetPriceVisible(true)
    else
      itemDetailView:ResetCustomShowNum()
      itemDetailView:SetPriceVisible(false)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1252-1259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:FreshDetailContent]
ShopMainPanel.FreshDetailContent = function(self, shopItem, curBuyNum, btnIns)
  local optType = shopItem:GetExchangeType()
  if shopItem then
    self:RefreshOutSlotByShopOptType(optType, curBuyNum, btnIns)
  else
    self:TryHideDetailView()
  end
end

-- Original source @ShopMainPanel.lua, lines 1261-1272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_TryGetDefaultBuyNum]
ShopMainPanel.TryGetDefaultBuyNum = function(self, shopItem)
  local curDefaultBuyNum = 1
  if shopItem then
    local curStepNum = shopItem.shopStepCount and shopItem.shopStepCount or 1
    if shopItem:GetExchangeType() ~= EShopOptType.Exchange then
      local quantity = shopItem:GetOnSellNum()
      local purchaseLimit = shopItem:GetItemPurchaseLimit()
      curDefaultBuyNum = math.min(curStepNum, quantity, purchaseLimit)
    end
  end
  return curDefaultBuyNum
end

-- Original source @ShopMainPanel.lua, lines 1276-1403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_GetDetailBtnByShopOptType]
ShopMainPanel.GetDetailBtnByShopOptType = function(self, optType, shopItem, curBuyNum)
  curBuyNum = setdefault(curBuyNum, self:_TryGetDefaultBuyNum(shopItem))
  local styleIndex = 0
  local txtStyle, btnNavId, fProcessBtnClicked, fGetShopBtnTxt
  local bShowBtn = true
  local isUnlock = shopItem:GetIsUnlock()
  local bEnoughBuy = shopItem:GetIsCostEnough(curBuyNum)
  if isUnlock then
    styleIndex = 0
    if not shopItem:GetIsSufficient() or shopItem:IsArenaShopGroupMaxLimit() then
      styleIndex = 1
    end
  else
    styleIndex = 1
  end
  if optType == EShopOptType.Purchase then
    local num = shopItem:TryGetCycleBuyNum()
    if shopItem:IsGrenaItem() or shopItem:GetIsUnlock() and shopItem:GetIsSufficient() and (num == -1 or 1 < num) then
      btnNavId = UIName2ID.ItemDetailViewBtnInputBoxBtn
      fProcessBtnClicked = CreateCallBack(function(self, shopItem, itemStuct, curInputNum)
        local entranceType = Module.Shop.Field:GetTargetEntranceType()
        if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
          ShopArenaLogic.DoShopPropProcess(shopItem, curInputNum)
        else
          ShopLogic.DoShopPropProcess(shopItem, curInputNum, nil, entranceType)
        end
      end, self, shopItem)
    else
      btnNavId = UIName2ID.ItemDetailViewBtnOneBtn
      fProcessBtnClicked = CreateCallBack(function(self, shopItem, itemStuct)
        local entranceType = Module.Shop.Field:GetTargetEntranceType()
        if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
          ShopArenaLogic.DoShopPropProcess(shopItem, 1)
        else
          ShopLogic.DoShopPropProcess(shopItem, 1, nil, entranceType)
        end
      end, self, shopItem)
    end
    fGetShopBtnTxt = CreateCallBack(function(self, shopItem, itemStuct, curInputNum)
      if shopItem:GetIsUnlock() then
        if not shopItem:GetIsSufficient() then
          self._EDetailBtnType = EDetailBtnType.CostMoney
          if shopItem:IsArenaShopGroupMaxLimit() then
            return Module.Shop.Config.Loc.LimitGroupMax
          end
          return Module.Shop.Config.Loc.SellOutBtnText
        else
          self._EDetailBtnType = EDetailBtnType.CostMoney
          local richTxt = ShopHelperTool.GetShopBuyPriceRichTextByExchangeId(shopItem.exchangeId, curInputNum, false, nil)
          return richTxt
        end
      else
        self._EDetailBtnType = EDetailBtnType.CostMoney
        return Module.Shop.Config.Loc.ShopDetailBtnTxt
      end
    end, self, shopItem)
  elseif optType == EShopOptType.Exchange then
    txtStyle = "%s"
    local entranceType = Module.Shop.Field:GetTargetEntranceType()
    local num = shopItem:TryGetCycleBuyNum()
    if shopItem:GetIsUnlock() and (num == -1 or 1 < num) and shopItem:GetIsSufficient() then
      btnNavId = UIName2ID.ItemDetailViewBtnInputBoxBtn
      fProcessBtnClicked = CreateCallBack(function(self, shopItem, itemStuct, curInputNum)
        curInputNum = setdefault(curInputNum, 1)
        if shopItem:GetIsCostEnough(curInputNum) then
          ExchangeLogic.DoExchangePropProcess(shopItem, curInputNum, nil, nil, entranceType)
        else
          self:_OnClickExtraBtn()
        end
      end, self, shopItem)
    else
      btnNavId = UIName2ID.ItemDetailViewBtnOneBtn
      fProcessBtnClicked = CreateCallBack(function(self, shopItem, itemStuct)
        if shopItem:GetIsCostEnough() then
          ExchangeLogic.DoExchangePropProcess(shopItem, 1, nil, nil, entranceType)
        else
          self:_OnClickExtraBtn()
        end
      end, self, shopItem)
    end
    fGetShopBtnTxt = CreateCallBack(function(self, shopItem, itemStuct, curInputNum)
      if shopItem:GetIsUnlock() then
        if not shopItem:GetIsSufficient() then
          self._EDetailBtnType = EDetailBtnType.CostMoney
          if shopItem:IsArenaShopGroupMaxLimit() then
            return Module.Shop.Config.Loc.LimitGroupMax
          end
          return Module.Shop.Config.Loc.SellOutBtnText
        elseif shopItem:GetIsCostEnough(curInputNum) then
          self._EDetailBtnType = EDetailBtnType.CostMoney
          return Module.Shop.Config.Loc.ExchangeBtnEnough
        else
          self._EDetailBtnType = EDetailBtnType.NotCostMoney
          return Module.Shop.Config.Loc.ExchangeBtnNotEnough
        end
      else
        self._EDetailBtnType = EDetailBtnType.CostMoney
        return Module.Shop.Config.Loc.ExchangeBtnEnough
      end
    end, self, shopItem)
  end
  local shopBtnType = {
    fOnClick = fProcessBtnClicked,
    txt = fGetShopBtnTxt,
    txtStyle = txtStyle,
    styleIndex = styleIndex,
    bEnable = shopItem:GetIsUnlock() and shopItem:GetIsSufficient(),
    hideBG = shopItem:GetExchangeType() == EShopOptType.Purchase and btnNavId == UIName2ID.ItemDetailViewBtnOneBtn,
    bDisabledBtnGamepad = true
  }
  return shopBtnType, bShowBtn, btnNavId
end

-- Original source @ShopMainPanel.lua, lines 1405-1427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:TransUnlockType2MaskType]
ShopMainPanel.TransUnlockType2MaskType = function(self, shopItem)
  local EShopDetailMaskType = Module.Shop.Config.EShopDetailMaskType
  if shopItem.isMystery then
    return EShopDetailMaskType.NormalBtn
  end
  local detailMaskType = EShopDetailMaskType.NormalBtn
  if not shopItem:GetIsUnlock() then
    if shopItem:GetUnlockType() == ShopItemStruct.EPropUnlockType.SeasonLv then
      detailMaskType = EShopDetailMaskType.SeasonLock
    elseif shopItem:GetUnlockType() == ShopItemStruct.EPropUnlockType.DeviceLv then
      detailMaskType = EShopDetailMaskType.DeviceLock
    else
      detailMaskType = EShopDetailMaskType.NormalBtn
    end
  elseif shopItem:TryGetLimitType() and not shopItem:GetIsSufficient() then
    detailMaskType = EShopDetailMaskType.Limit
  else
    detailMaskType = EShopDetailMaskType.NormalBtn
  end
  return detailMaskType
end

-- Original source @ShopMainPanel.lua, lines 1432-1444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_GenDetailContentByShopOptType]
ShopMainPanel.GenDetailContentByShopOptType = function(self, optType, curBuyNum, btnIns)
  self:RefreshOutSlotByShopOptType(optType, curBuyNum, btnIns)
  self:RefreshWishBtnStatus()
  self:RefreshLimitStr(btnIns)
  if IsHD() then
    self:_SetButton(btnIns)
  end
end

-- Original source @ShopMainPanel.lua, lines 1446-1464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_GenDetailMysteryContent]
ShopMainPanel.GenDetailMysteryContent = function(self, btnIns)
  if btnIns then
    local curMysteryItem = Module.Shop.Field:GetCurSelectedMysteryItem()
    if curMysteryItem then
      self:CreateDrawExchangeContent(btnIns)
      self:UpdateDrawExchangeContent(self._wtDrawExchangeContent, curMysteryItem, 1)
    end
    local timeLimitPanel = btnIns:Wnd("TimeLimit_Slot", UIWidgetBase)
    if timeLimitPanel then
      timeLimitPanel:Collapsed()
    end
    self._wtTimeLimitTxt = nil
    if IsHD() then
      self:_SetButton(btnIns)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1466-1489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:CreateDrawExchangeContent]
ShopMainPanel.CreateDrawExchangeContent = function(self, btnIns)
  local btnSlot = btnIns.wtBtnTopSlot
  if btnSlot then
    self.exchangeContentInstanceId = setdefault(self.exchangeContentInstanceId, 1)
    if self._wtDrawExchangeContent then
      local exchangeContent = getfromweak(self._wtDrawExchangeContent)
      if hasdestroy(exchangeContent) or isinvalid(exchangeContent) then
        Facade.UIManager:ClearSubUIByParent(self, btnIns)
      else
        Facade.UIManager:RemoveSubUI(self, UIName2ID.ItemDetailContentExchange, self.exchangeContentInstanceId)
      end
      self._wtDrawExchangeContent = nil
    end
    if not self._wtDrawExchangeContent then
      self._wtDrawExchangeContent, self.exchangeContentInstanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailContentExchange, btnSlot)
    end
    if 1 < btnSlot:GetChildrenCount() then
      Facade.UIManager:ClearSubUIByParent(self, btnIns)
      self._wtDrawExchangeContent, self.exchangeContentInstanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailContentExchange, btnSlot)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1491-1510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:RefreshOutSlotByShopOptType]
ShopMainPanel.RefreshOutSlotByShopOptType = function(self, optType, curBuyNum, btnIns)
  self:_PartUpdatePaddingBoxDetail(btnIns)
  if btnIns then
    local btnSlot = btnIns.wtBtnTopSlot
    if btnSlot then
      if optType == EShopOptType.Purchase then
        btnSlot:ClearChildren()
      else
        local curShopItem = Module.Shop.Field:GetCurSelectedShopItem()
        if curShopItem then
          self:CreateDrawExchangeContent(btnIns)
          self:UpdateDrawExchangeContent(self._wtDrawExchangeContent, curShopItem, curBuyNum)
        else
          logwarning("ShopMainPanel:RefreshOutSlotByShopOptType(optType, curBuyNum) shopitem is nil")
        end
      end
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1512-1542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:RefreshLimitStr]
ShopMainPanel.RefreshLimitStr = function(self, btnIns)
  if btnIns then
    local curShopItem = Module.Shop.Field:GetCurSelectedShopItem()
    if curShopItem then
      local limitType = curShopItem:TryGetLimitType()
      local timeLimitPanel = btnIns:Wnd("TimeLimit_Slot", UIWidgetBase)
      local timeLimitTxt = btnIns:Wnd("DFRichTextBlock_0", UITextBlock)
      local isUnlock = curShopItem:GetIsUnlock()
      if limitType and limitType ~= MallLimitType.Unlimit and limitType ~= MallLimitType.Life and curShopItem:GetArenaShopLimitNum() ~= -1 then
        if timeLimitPanel then
          timeLimitPanel:SelfHitTestInvisible()
        end
        if timeLimitTxt then
          self._wtTimeLimitTxt = timeLimitTxt
          self._wtTimeLimitTxt:SetText(curShopItem:TryGetLimitTimeStr())
          if btnIns.VisibleTipsAnchor and limitType == MallLimitType.Group then
            btnIns:VisibleTipsAnchor(true, curShopItem:GetLimitGroupDesTxt())
          end
        end
      else
        if timeLimitPanel then
          self._wtTimeLimitTxt = nil
          timeLimitPanel:Collapsed()
        end
        if btnIns.VisibleTipsAnchor then
          btnIns:VisibleTipsAnchor(false)
        end
      end
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1544-1549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:RemoveLimitMinuteTimer]
ShopMainPanel.RemoveLimitMinuteTimer = function(self)
  if self.limitMinuteTimer then
    self.limitMinuteTimer:Release()
    self.limitMinuteTimer = nil
  end
end

-- Original source @ShopMainPanel.lua, lines 1558-1561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:ClearExchangeContent]
ShopMainPanel.ClearExchangeContent = function(self)
  Facade.UIManager:ClearAllSubUI(self)
  self._wtDrawExchangeContent = nil
end

-- Original source @ShopMainPanel.lua, lines 1563-1569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:CacheInputBoxBtn]
ShopMainPanel.CacheInputBoxBtn = function(self, btnIns)
  if self._wtProcessBtn and self._wtProcessBtn ~= btnIns then
    Facade.UIManager:CloseUI(self._wtProcessBtn)
    self._wtProcessBtn = nil
  end
  self._wtProcessBtn = btnIns
end

-- Original source @ShopMainPanel.lua, lines 1571-1594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:UpdateDrawExchangeContent]
ShopMainPanel.UpdateDrawExchangeContent = function(self, weakExchangeContent, curShopItem, curBuyNum)
  local exchangeContent = getfromweak(weakExchangeContent)
  if exchangeContent then
    local anchors = FAnchors()
    anchors.Minimum = FVector2D(0, 0)
    anchors.Maximum = FVector2D(1, 1)
    local canvasSlot = exchangeContent.Slot
    if canvasSlot then
      canvasSlot:SetAnchors(anchors)
      canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
      canvasSlot:SetAutoSize(true)
      exchangeContent:UpdateCostListByExchangeNum(curShopItem:GetCostList(), curBuyNum)
      exchangeContent:BindWishClickCallBack(self._OnClickWishBtn, self)
      if self._isMystery then
        exchangeContent:BindExtraBtnCallback(self._OnClickMysteryExtraBtn, self)
      else
        exchangeContent:BindExtraBtnCallback(self._OnClickExtraBtn, self)
      end
    end
    if exchangeContent and exchangeContent.HideTop then
      exchangeContent:HideTop()
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1596-1640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:RefreshWishBtnStatus]
ShopMainPanel.RefreshWishBtnStatus = function(self)
  local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
  if shopItem then
    local optType = shopItem:GetExchangeType()
    if optType == EShopOptType.Exchange then
      local param = {
        EWishSceneType.Shop,
        shopItem.exchangeId,
        self._cacheInputNum
      }
      local wishNeedItemInfos = {}
      local mapItemId2NeedNum, bNotEnough = shopItem:GetItemCostNotEnoughList(self._cacheInputNum)
      local costItemIdList = shopItem:GetCostItemIdList()
      if bNotEnough then
        for _, id in ipairs(costItemIdList) do
          if mapItemId2NeedNum[id] then
            local needNum = mapItemId2NeedNum[id] or 0
            if 0 < needNum then
              table.insert(wishNeedItemInfos, {id = id, needNum = needNum})
            end
          end
        end
        local status = Module.Inventory:CheckWishNeedItemInfos(param, wishNeedItemInfos)
        if self._wtDrawExchangeContent then
          local drawExchangeContent = getfromweak(self._wtDrawExchangeContent)
          if drawExchangeContent then
            drawExchangeContent:RefreshWishBtn(true, status)
          end
        end
      elseif self._wtDrawExchangeContent then
        local drawExchangeContent = getfromweak(self._wtDrawExchangeContent)
        if drawExchangeContent then
          drawExchangeContent:RefreshWishBtn(false, nil)
        end
      end
      self:AddLuaEvent(Server.InventoryServer.Events.evtItemMarkStatusChanged, self.RefreshWishBtnStatus, self)
    else
      if self._wtDrawExchangeContent then
        local drawExchangeContent = getfromweak(self._wtDrawExchangeContent)
        if drawExchangeContent then
          drawExchangeContent:RefreshWishBtn(false, nil)
        end
      end
      self:RemoveLuaEvent(Server.InventoryServer.Events.evtItemMarkStatusChanged)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1645-1651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:TryHideDetailView]
ShopMainPanel.TryHideDetailView = function(self)
  Module.ItemDetail:CloseAllPopUI()
  self._wtPaddingBoxDetail:SetVisibility(ESlateVisibility.Collapsed)
  self._wtPaddingBoxMerchant:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtMerchantDetail:FreshMerchantByMid(Module.Shop.Field:GetCurTargetMerchantId())
  self._wtTimeLimitTxt = nil
end

-- Original source @ShopMainPanel.lua, lines 1653-1657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:TryShowDetailView]
ShopMainPanel.TryShowDetailView = function(self)
  self._wtPaddingBoxDetail:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtPaddingBoxMerchant:SetVisibility(ESlateVisibility.Collapsed)
  self:_OnItemDetailFocus()
end

-- Original source @ShopMainPanel.lua, lines 1660-1668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnItemClicked]
ShopMainPanel.OnItemClicked = function(self, itemView)
  local item = itemView.item
  local bInMultiMode = Module.CommonWidget:IsInMultiSelectedMode()
  if not bInMultiMode then
    self:_SelectItemInWarehouse(item, itemView)
  end
end

-- Original source @ShopMainPanel.lua, lines 1671-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_SelectItemInWarehouse].<upvalue:fOnWarehouseDetailPanelLoaded>
ShopMainPanel.SelectItemInWarehouse = function(panel)
  if panel then
    panel:SetCancelItemSelectionWhenClose(true)
    if not Module.ItemDetail:CanOpenFoldDetail() then
      panel:SetHideInDraging(true)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1681-1683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_SelectItemInWarehouse]
ShopMainPanel.SelectItemInWarehouse__L1681_1683 = function(self, item, refWidget)
  Module.ItemDetail:OpenItemDetailPanel(item, refWidget, false, true, nil, nil, fOnWarehouseDetailPanelLoaded)
end

-- Original source @ShopMainPanel.lua, lines 1685-1692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnFreshIsInPansicing]
ShopMainPanel.OnFreshIsInPansicing = function(self, shopItem)
  if shopItem == Module.Shop.Field:GetCurSelectedShopItem() and self._wtPaddingBoxDetail:IsVisible() and not self:IsAnimationPlaying(self.WBP_ItemDetailViewPansic_loop) then
    self:FreshDetailByShopItem(shopItem, nil, Module.Shop.Config.EShopDetailMaskType.Pansic)
    self:PlayWidgetAnim(self.WBP_ItemDetailViewPansic_loop, 0, EUMGSequencePlayMode.Forward, 1, true)
  end
end

-- Original source @ShopMainPanel.lua, lines 1695-1757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnDeposUpdate]
ShopMainPanel.OnDeposUpdate = function(self)
  if self._wtPaddingBoxDetail:IsVisible() then
    local itemView = self:CreateItemDetailView()
    if itemView and itemView._wtDetailViewBtnIns then
      local btnIns = itemView._wtDetailViewBtnIns
      if self._isMystery then
        local curMysteryItem = Module.Shop.Field:GetCurSelectedMysteryItem()
        if curMysteryItem and btnIns and btnIns.InitCommonBtns then
          btnIns._btnTypeList[1].bEnable = curMysteryItem:GetIsSufficient()
          if not curMysteryItem:GetIsSufficient() then
            btnIns._btnTypeList[1].styleIndex = 1
          else
            btnIns._btnTypeList[1].styleIndex = 0
          end
          btnIns:InitCommonBtns(btnIns._itemStruct, btnIns._btnTypeList)
          self:_SetButton(btnIns)
          self:UpdateDrawExchangeContent(self._wtDrawExchangeContent, curMysteryItem, 1)
        end
      else
        local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
        if shopItem then
          local optType = shopItem:GetExchangeType()
          local shopBtnType, bShowBtn, btnNavId = self:_GetDetailBtnByShopOptType(optType, shopItem, self._cacheInputNum)
          local minNum = 1
          local curStepNum = shopItem.shopStepCount or 1
          if self._cacheInputNum == curStepNum then
            minNum = curStepNum
          end
          if btnIns and btnIns.InitInputData then
            local num = shopItem:GetItemPurchaseLimit()
            local newItem = ItemBase:New(shopItem.item.id, 1, shopItem.item.gid, false)
            local propInfo = clone(shopItem.item:GetRawPropInfo())
            propInfo.num = 1
            newItem:SetRawPropInfo(propInfo)
            newItem.num = num
            btnIns:InitInputData(newItem, {shopBtnType}, nil, self._cacheInputNum, curStepNum, minNum)
            self:_SetButton(btnIns)
          end
          if btnIns and btnIns.InitCommonBtns then
            btnIns._btnTypeList[1].bEnable = shopItem:GetIsSufficient() and shopItem:GetIsUnlock()
            if not shopItem:GetIsSufficient() then
              btnIns._btnTypeList[1].styleIndex = 1
            else
              btnIns._btnTypeList[1].styleIndex = 0
            end
            btnIns:InitCommonBtns(btnIns._itemStruct, btnIns._btnTypeList)
            self:_SetButton(btnIns)
          end
          if optType == EShopOptType.Exchange then
            self:UpdateDrawExchangeContent(self._wtDrawExchangeContent, shopItem, self._cacheInputNum)
          end
        end
      end
    end
  end
  self:StopWidgetAnim(self.WBP_ItemDetailViewPansic_loop)
end

-- Original source @ShopMainPanel.lua, lines 1759-1780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_PartUpdatePaddingBoxDetail]
ShopMainPanel.PartUpdatePaddingBoxDetail = function(self, btnIns)
  local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
  if shopItem and self._wtPaddingBoxDetail:IsVisible() and btnIns.UINavID == UIName2ID.ItemDetailViewBtnInputBoxBtn then
    self:FreshShopPackage(shopItem)
    local optType = shopItem:GetExchangeType()
    if optType == EShopOptType.Exchange then
      self:UpdateDrawExchangeContent(self._wtDrawExchangeContent, shopItem, self._cacheInputNum)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1782-1786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnAnimFinished]
ShopMainPanel.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Shop_Main_in then
    Module.Shop.Config.evtShopMainOpenFinish:Invoke()
  end
end

-- Original source @ShopMainPanel.lua, lines 1793-1800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnShopFinished]
ShopMainPanel.OnShopFinished = function(self, singlePropMsg)
  local shopItem = singlePropMsg.shopItemBuyInfo.shopItem
  if shopItem:GetRawItemNum() == -1 then
    self._wtShopDropDownBox:RefreshShopItems()
  end
  self:_OnDeposUpdate()
end

-- Original source @ShopMainPanel.lua, lines 1802-1804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnMysteryShopFinished]
ShopMainPanel.OnMysteryShopFinished = function(self)
  self:_OnDeposUpdate()
end

-- Original source @ShopMainPanel.lua, lines 1806-1808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnMysteryCDUp]
ShopMainPanel.OnMysteryCDUp = function(self)
  self:SetMaskView()
end

-- Original source @ShopMainPanel.lua, lines 1810-1813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnMysteryDoRaffle]
ShopMainPanel.OnMysteryDoRaffle = function(self)
  Server.ShopMysteryServer:FreshMysteryShopItems()
end

-- Original source @ShopMainPanel.lua, lines 1815-1822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnPrestigeLvUpgraded]
ShopMainPanel.OnPrestigeLvUpgraded = function(self)
  self._wtShopDropDownBox:RefreshShopItems()
  local shopItem = Module.Shop.Field:GetCurSelectedShopItem()
  if shopItem then
    self._cacheInputNum = self:_TryGetDefaultBuyNum(shopItem)
    self:FreshDetailByShopItem(shopItem, self._cacheInputNum)
  end
end

-- Original source @ShopMainPanel.lua, lines 1824-1826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnSeasonLevelUpdate]
ShopMainPanel.OnSeasonLevelUpdate = function(self)
  self._wtShopDropDownBox:RefreshShopItems()
end

-- Original source @ShopMainPanel.lua, lines 1828-1832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnUpdateQuestState]
ShopMainPanel.OnUpdateQuestState = function(self, id)
  if Server.QuestServer:GetQuestInfoById(id) and Server.QuestServer:GetQuestInfoById(id).state == QuestState.Rewarded then
    self._wtShopDropDownBox:RefreshShopItems()
  end
end

-- Original source @ShopMainPanel.lua, lines 1834-1838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnRelayConnected]
ShopMainPanel.OnRelayConnected = function(self)
  loginfo("ShopMainPanel:_OnRelayConnected ")
  self:_RemoveMysteryMask()
  self:OnShopMainFreshUI()
end

-- Original source @ShopMainPanel.lua, lines 1840-1854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnShopItemReGenerated]
ShopMainPanel.OnShopItemReGenerated = function(self)
  local curSelectedSItem = Module.Shop.Field:GetCurSelectedShopItem()
  if curSelectedSItem and not curSelectedSItem:GetIsSufficient() then
    self:FreshDetailByShopItem(curSelectedSItem)
  else
    self:_OnDeposUpdate()
  end
  if Module.Shop.Field:GetShopType() == Server.ShopServer.ShopType.Arena then
    local arenaContent = getfromweak(self._wtShopArenaContent)
    if arenaContent and arenaContent.RefreshShopVisibleItems then
      arenaContent:RefreshShopVisibleItems()
    end
  end
  self:RefreshLimitItemTxt()
end

-- Original source @ShopMainPanel.lua, lines 1856-1872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnLabelNo1ConfigUpdated]
ShopMainPanel.OnLabelNo1ConfigUpdated = function(self, updateLabelNo1List)
  if updateLabelNo1List and 0 < #updateLabelNo1List then
    loginfo("ShopMainPanel:_OnLabelNo1ConfigUpdated :", updateLabelNo1List)
    local curMerchantId = Module.Shop.Field:GetCurTargetMerchantId()
    for _, labelNo1 in ipairs(updateLabelNo1List) do
      if math.floor(tonumber(labelNo1) / 10000) == curMerchantId then
        loginfo("ShopMainPanel:_OnLabelNo1ConfigUpdated  labelNo1:", labelNo1)
        if not Server.ShopServer:CheckIsLabelNo1Available(labelNo1) then
          ShopViewLogic.PopShopMainPanel()
          Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.ActivityFinished)
          break
        end
      end
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1875-1907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_InitUINavigation]
ShopMainPanel.InitUINavigation = function(self)
  if not self:IsVisible() then
    return
  end
  self:_DisableUINavigation()
  if not self._navGroups then
    self._navGroups = {
      merchant = WidgetUtil.RegisterNavigationGroup(self._wtShopMerchantContent, self, "Hittest"),
      mystery = WidgetUtil.RegisterNavigationGroup(self._wtShopMysteryContent, self, "Hittest"),
      arena = WidgetUtil.RegisterNavigationGroup(self.wtArenaContentRoot, self, "Hittest")
    }
    self._navGroups.merchant:AddNavWidgetToArray(self._wtShopMerchantContent)
    self._navGroups.merchant:SetScrollRecipient(self._wtShopMerchantContent._wtScrollGridShopItems)
    self._navGroups.mystery:AddNavWidgetToArray(self._wtShopMysteryContent)
    self._navGroups.mystery:SetScrollRecipient(self._wtShopMysteryContent._wtScrollGridShopItems)
    local arenaContent = getfromweak(self._wtShopArenaContent)
    if arenaContent then
      self._navGroups.arena:AddNavWidgetToArray(arenaContent)
      self._navGroups.arena:SetScrollRecipient(arenaContent._wtScrollGridShopItems)
    end
    self:_UpdateContentNavFocus()
    if not self._OnDropDownBoxHandle then
      self._OnDropDownBoxHandle = self:AddInputActionBinding("OpenDropDownBox", EInputEvent.IE_Pressed, self._HandleDropDownBox, self, EDisplayInputActionPriority.UI_Pop)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1909-1919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_DisableUINavigation]
ShopMainPanel.DisableUINavigation = function(self)
  if self._navGroups then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroups = nil
    if self._OnDropDownBoxHandle then
      self:RemoveInputActionBinding(self._OnDropDownBoxHandle)
      self._OnDropDownBoxHandle = nil
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1921-1937.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_UpdateContentNavFocus]
ShopMainPanel.UpdateContentNavFocus = function(self)
  if self._navGroups then
    if self._wtShopMerchantContent:IsVisible() and not self._wtShopMerchantContent.bJumpIntoThisTime then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.merchant)
    end
    if self._mysteryStateOnEnter == EMysteryState.Raffled and self._wtShopMysteryContent:IsVisible() then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.mystery)
    end
    if self._wtShopArenaContent then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.arena)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1940-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_RestoreShopListGamepadFocusAfterDetail]
ShopMainPanel.RestoreShopListGamepadFocusAfterDetail = function(self)
  if not IsHD() or not self._navGroups then
    return
  end
  local shopType = Module.Shop.Field:GetShopType()
  if shopType == Server.ShopServer.ShopType.Arena and self.wtArenaContentRoot and self.wtArenaContentRoot:IsVisible() then
    local arenaContent = getfromweak(self._wtShopArenaContent)
    if not arenaContent or not arenaContent:TryFocusGamepadLastSelectedItemWidget() then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.arena)
    end
  elseif self._isMystery and self._wtShopMysteryContent and self._wtShopMysteryContent:IsVisible() then
    if not self._wtShopMysteryContent:TryFocusGamepadLastSelectedItemWidget() then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.mystery)
    end
  elseif self._wtShopMerchantContent and self._wtShopMerchantContent:IsVisible() and not self._wtShopMerchantContent:TryFocusGamepadLastSelectedItemWidget() then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.merchant)
  end
end

-- Original source @ShopMainPanel.lua, lines 1962-1972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:OnMysteryFocus]
ShopMainPanel.OnMysteryFocus = function(self, bFocus)
  if self._navGroups and self._wtShopMysteryContent:IsVisible() then
    if bFocus then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.mystery)
    else
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroups.merchant)
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 1974-1993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_InitItemDetailGamepadInputs]
ShopMainPanel.InitItemDetailGamepadInputs = function(self, itemDetailView)
  if not IsHD() then
    return
  end
  if not self._detailNavGroup then
    self._detailNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtItemDetailSlot, self._wtItemDetailSlot, "Hittest")
    self._detailNavGroup:AddNavWidgetToArray(itemDetailView)
    self._detailNavGroup:MarkIsStackControlGroup()
    local navStrategy = self._detailNavGroup:GetOwnerNavStrategy()
    if navStrategy then
      navStrategy:SetHittestFallbackDistanceType(EGPUINavHittestFallbackType.Vertical, EGPUINavigationDistanceType.Vertical)
    end
    local scroll = itemDetailView:Wnd("DFScrollBox_0", UIWidgetBase)
    self._detailNavGroup:SetScrollRecipient(scroll)
  end
end

-- Original source @ShopMainPanel.lua, lines 1995-2008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_DisableItemDetailGamepadInputs]
ShopMainPanel.DisableItemDetailGamepadInputs = function(self)
  if not IsHD() then
    return
  end
  if self._detailNavGroup then
    WidgetUtil.RemoveOneNavigationGroup(self._detailNavGroup)
    self._detailNavGroup = nil
  end
  if self._buyHandle then
    self:RemoveInputActionBinding(self._buyHandle)
    self._buyHandle = nil
  end
end

-- Original source @ShopMainPanel.lua, lines 2010-2017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnBuyBtnClicked]
ShopMainPanel.OnBuyBtnClicked = function(self)
  if not IsHD() then
    return
  end
  if self._BuyBtn then
    self._BuyBtn:ButtonClick()
  end
end

-- Original source @ShopMainPanel.lua, lines 2019-2050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_SetButton]
ShopMainPanel.SetButton = function(self, btnIns)
  if IsHD() and btnIns then
    local _btnBuy = btnIns:Wnd("wtBtn1", DFCommonButtonOnly)
    _btnBuy = _btnBuy or btnIns:Wnd("_wtDFCommonBtn", DFCommonButtonOnly)
    if _btnBuy then
      self._BuyBtn = _btnBuy
      if self._buyHandle then
        self:RemoveHoldInputActionBinding(self._buyHandle)
        self:RemoveInputActionBinding(self._buyHandle)
        self._buyHandle = nil
      end
      if not self._buyHandle then
        self._buyHandle = self:AddInputActionBinding(self._EDetailBtnType, EInputEvent.IE_Pressed, self._OnBuyBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
      end
      if self._EDetailBtnType == EDetailBtnType.CostMoney then
        self._BuyBtn:SetDisplayInputActionWithLongPress(self._buyHandle, self, self._EDetailBtnType, true, nil, true)
      else
        self._BuyBtn:SetDisplayInputAction(self._EDetailBtnType, false, nil, true)
      end
    end
    local _input = btnIns:Wnd("wtDFCommonAddDecInputBox", UIWidgetBase)
    if _input then
      self._detailInputBPWeakIns = makeweak(_input)
    else
      self._detailInputBPWeakIns = nil
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 2053-2057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnItemDetailFocus]
ShopMainPanel.OnItemDetailFocus = function(self)
  if not self._OnItemDetailFocusHandle then
    self._OnItemDetailFocusHandle = self:AddInputActionBinding("Confirm", EInputEvent.IE_Pressed, self._FocusItemDetail, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ShopMainPanel.lua, lines 2059-2105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_FocusItemDetail]
ShopMainPanel.FocusItemDetail = function(self)
  if IsHD() then
    self:_DisableUINavigation()
  end
  if not WidgetUtil.IsUsingFreeAnalogCursor() then
    local detailInputBPIns = getfromweak(self._detailInputBPWeakIns)
    local wtDrawExchangeContentIns = getfromweak(self._wtDrawExchangeContent)
    if detailInputBPIns and detailInputBPIns.IsVisible and detailInputBPIns:IsVisible() then
      Timer.DelayCall(0.01, function(self, detailInputBPIns)
        WidgetUtil.SetUserFocusToWidget(detailInputBPIns, true)
      end, self, detailInputBPIns)
    elseif wtDrawExchangeContentIns and wtDrawExchangeContentIns.IsVisible and wtDrawExchangeContentIns:IsVisible() then
      Timer.DelayCall(0.01, function(self, wtDrawExchangeContentIns)
        WidgetUtil.SetUserFocusToWidget(wtDrawExchangeContentIns, true)
      end, self, wtDrawExchangeContentIns)
    elseif itemDetailViewIns then
      local sourceUIIns = getfromweak(itemDetailViewIns:GetSourceWeakUIIns())
      if sourceUIIns then
        Timer.DelayCall(0.01, function(self, sourceUIIns)
          WidgetUtil.SetUserFocusToWidget(sourceUIIns, true)
        end, self, sourceUIIns)
      end
    end
  end
  if self._OnItemDetailFocusHandle then
    self:RemoveInputActionBinding(self._OnItemDetailFocusHandle)
    self._OnItemDetailFocusHandle = nil
  end
  if not self._OnItemDetailNoFocusHandle then
    self._OnItemDetailNoFocusHandle = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._LostItemDetail, self, EDisplayInputActionPriority.UI_Pop)
  end
  if IsHD() then
    if self._gamepadSummaryList then
      Module.CommonBar:RecoverBottomBarInputSummaryList()
      self._gamepadSummaryList = nil
    end
    self._wtContenCanvas:SetRenderOpacity(0.5)
  end
end

-- Original source @ShopMainPanel.lua, lines 2107-2169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_LostItemDetail]
ShopMainPanel.LostItemDetail = function(self)
  if self._OnItemDetailNoFocusHandle then
    self:RemoveInputActionBinding(self._OnItemDetailNoFocusHandle)
    self._OnItemDetailNoFocusHandle = nil
  end
  if not self._OnItemDetailFocusHandle then
    self._OnItemDetailFocusHandle = self:AddInputActionBinding("Confirm", EInputEvent.IE_Pressed, self._FocusItemDetail, self, EDisplayInputActionPriority.UI_Pop)
  end
  if IsHD() then
    if self._gamepadSummaryList then
      Module.CommonBar:RecoverBottomBarInputSummaryList()
      self._gamepadSummaryList = nil
    end
    if not self._gamepadSummaryList then
      if self._isMystery then
        local shopMysteryMasIns = getfromweak(self._shopMysteryMaskWeakIns)
        if shopMysteryMasIns and shopMysteryMasIns._ToggleTips then
          self._gamepadSummaryList = {
            {
              actionName = "ShopDetail",
              func = nil,
              caller = nil,
              bUIOnly = true
            },
            {
              actionName = "ShopDepartmentLevel",
              func = function()
                Module.Shop:ShowPrestigeUsagePanel(Module.Shop.Field:GetCurTargetMerchantId())
              end,
              caller = nil,
              bUIOnly = false
            },
            {
              actionName = "Common_ToggleTip",
              func = shopMysteryMasIns._ToggleTips,
              caller = shopMysteryMasIns,
              bUIOnly = false
            }
          }
        else
          self._gamepadSummaryList = {
            {
              actionName = "ShopDetail",
              func = nil,
              caller = nil,
              bUIOnly = true
            },
            {
              actionName = "ShopDepartmentLevel",
              func = function()
                Module.Shop:ShowPrestigeUsagePanel(Module.Shop.Field:GetCurTargetMerchantId())
              end,
              caller = nil,
              bUIOnly = false
            }
          }
          logerror("ShopMainPanel:_LostItemDetail shopMysteryMasIns is nil!")
        end
      else
        self._gamepadSummaryList = {
          {
            actionName = "ShopDetail",
            func = nil,
            caller = nil,
            bUIOnly = true
          },
          {
            actionName = "ShopDepartmentLevel",
            func = function()
              Module.Shop:ShowPrestigeUsagePanel(Module.Shop.Field:GetCurTargetMerchantId())
            end,
            caller = nil,
            bUIOnly = false
          }
        }
      end
      Module.CommonBar:SetBottomBarTempInputSummaryList(self._gamepadSummaryList, false, false)
    end
    self._wtContenCanvas:SetRenderOpacity(1)
  end
  if IsHD() then
    self:_InitUINavigation()
  end
  if IsHD() and self._navGroups then
    Timer.DelayCall(0.05, function(self)
      if not self or not self:IsVisible() then
        return
      end
      self:_RestoreShopListGamepadFocusAfterDetail()
    end, self)
  end
end

-- Original source @ShopMainPanel.lua, lines 2171-2173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_HandleDropDownBox]
ShopMainPanel.HandleDropDownBox = function(self)
  self._wtShopDropDownBox:ShowOrCloseMenu()
end

-- Original source @ShopMainPanel.lua, lines 2176-2178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:SetShopContentUIType]
ShopMainPanel.SetShopContentUIType = function(self, hasPage2)
  self:SetType(hasPage2 and 0 or 1)
end

-- Original source @ShopMainPanel.lua, lines 2181-2200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_CreateArenaContent]
ShopMainPanel.CreateArenaContent = function(self)
  Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.SOLChallengeShopPanel, true)
  Server.ShopArenaServer.Events.evtSOLChallengeShopOpenRed:Invoke(Server.TipsRecordServer.keys.SOLChallengeShopPanel)
  if not self._wtShopArenaContent then
    local ShopArenaContent = require("DFM.Business.Module.ShopModule.UI.Main.ShopArenaContent")
    self._wtShopArenaContent = Facade.UIManager:AddSubUI(self, UIName2ID.ShopArenaContent, self.wtArenaContentRoot)
    local arenaContent = getfromweak(self._wtShopArenaContent)
    if arenaContent then
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(arenaContent)
      if canvasSlot then
        local anchors = FAnchors()
        anchors.Minimum = FVector2D(0, 0)
        anchors.Maximum = FVector2D(1, 1)
        canvasSlot:SetAnchors(anchors)
        canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
      end
    end
  end
end

-- Original source @ShopMainPanel.lua, lines 2203-2207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_ShowArenaContent]
ShopMainPanel.ShowArenaContent = function(self)
  if self.wtArenaContentRoot then
    self.wtArenaContentRoot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @ShopMainPanel.lua, lines 2210-2214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_HideArenaContent]
ShopMainPanel.HideArenaContent = function(self)
  if self.wtArenaContentRoot then
    self.wtArenaContentRoot:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ShopMainPanel.lua, lines 2216-2219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnShowDesTips]
ShopMainPanel.OnShowDesTips = function(self)
  self:_OnHideDesTips()
  self._desTipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self.groupDescription, self._wtDesTipAnchor)
end

-- Original source @ShopMainPanel.lua, lines 2221-2227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMainPanel][string:_OnHideDesTips]
ShopMainPanel.OnHideDesTips = function(self)
  if self._desTipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._desTipHandle, self._wtDesTipAnchor)
    self._desTipHandle = nil
  end
end

return ShopMainPanel
