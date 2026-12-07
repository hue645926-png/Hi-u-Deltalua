-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.RewardPanel
-- Debug sources: @RewardPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardPanel = {}

-- Original source @RewardPanel.lua, lines 16-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:Ctor]
RewardPanel.Ctor = function(self)
  self._wtRewardBgPanel = self:Wnd("wtRewardBgPanel", UIWidgetBase)
  self._wtRewardBgPanel:BindCloseCallback(self._OnSkipBtnClick, self)
  self._wtRewardBgPanel:SelfHitTestInvisible()
  self._wtTitleText = self:Wnd("wtTitleText", UITextBlock)
  self._wtPreLevelText = self:Wnd("wtPreLevelText", UITextBlock)
  self._wtLevelSplitImg = self:Wnd("wtLevelSplitImg", UIImage)
  self._wtCurrentLevelText = self:Wnd("wtCurrentLevelText", UITextBlock)
  self._wtTipTxt = self:Wnd("wtTipTxt", UITextBlock)
  self._wtRewardsScrollBox = self:Wnd("wtRewardsScrollBox", UIWidgetBase)
  self._wtRewardsScrollBox:SetConsumeMouseWheel(EConsumeMouseWheel.Never)
  self._wtConversionPanel = self:Wnd("wtConversionPanel", UIWidgetBase)
  self._wtConversionItem_1 = self:Wnd("wtConversionItem_1", UIWidgetBase)
  self._wtConversionItem_2 = self:Wnd("wtConversionItem_2", UIWidgetBase)
  self._wtRecoveryPanel = self:Wnd("DFHorizontalBox_43", UIWidgetBase)
  self._wtRecoveryText = self:Wnd("wtConversionItem", UITextBlock)
  self._wtDFVerticalBox_147 = self:Wnd("DFVerticalBox_147", UIWidgetBase)
  self._closeClickCount = -1
  self._showItemInterval = Module.Reward.Config.ShowItemInterval or 0.1
  self._items = {}
end

-- Original source @RewardPanel.lua, lines 42-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnInitExtraData]
RewardPanel.OnInitExtraData = function(self, title, tip, items, currentLevel, preLevel, conversion, backgroundType)
  self._title = title
  if not self._title then
    logerror("[dexzhou] RewardPanel:OnInitExtraData title is nil")
    self._title = ""
  end
  self._tip = tip
  self._items = items or self._items
  local msg = "\n"
  for i, item in ipairs(self._items or {}) do
    msg = string.format("%s%s:%s\n", msg, item.id, item.num)
  end
  self._currentLevel = currentLevel
  self._preLevel = preLevel
  self._conversion = conversion
  self._backgroundType = backgroundType
  loginfo("[dexzhou] RewardPanel:OnInitExtraData", title, tip, currentLevel, preLevel, conversion, backgroundType, msg)
end

-- Original source @RewardPanel.lua, lines 63-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnOpen]
RewardPanel.OnOpen = function(self)
  self:AddListeners()
  Module.Reward.Config.Events.evtOpenRewardPanel:Invoke()
  LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.TaskReward)
end

-- Original source @RewardPanel.lua, lines 69-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnClose]
RewardPanel.OnClose = function(self)
  self._bShouldCancel = true
  if self._groupInstanceId then
    local weakIns, instanceID = Facade.UIManager:GetSubUI(self, UIName2ID.RewardItemsList, self._groupInstanceId)
    local uiIns = getfromweak(weakIns)
    if not hasdestroy(uiIns) then
      logerror("[v_dzhanshen] RewardPanel:OnClose CancelAnim")
      uiIns:CancelAnim()
    end
  end
  self._items = nil
  Module.Reward.Config.Events.evtCloseLevelUpUI:Invoke()
  Module.Reward.Config.Events.evtCloseRewardPanel:Invoke()
  self:RemoveAllLuaEvent()
  Facade.UIManager:ClearSubUIByParent(self, self._wtRewardsScrollBox)
  if self._bExecuteClose ~= true then
    self._bExecuteClose = true
    Module.Reward:ShowNextRewards(self._bStopPopUp == true, true)
  end
  self._bShouldSkipOnShow = false
end

-- Original source @RewardPanel.lua, lines 91-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnShowBegin]
RewardPanel.OnShowBegin = function(self)
  if not self._bShouldSkipOnShow then
    self._bShouldSkipOnShow = true
    self:_RefreshWidget()
    Facade.SoundManager:PlayUIAudioEvent("UI_Common_Popup")
    self:HandleTransition(false)
  end
  if not self._inputTypeChangedHandle then
    self._inputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_EnableGamepadFeature()
end

-- Original source @RewardPanel.lua, lines 104-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnHideBegin]
RewardPanel.OnHideBegin = function(self)
  if self._inputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
    self._inputTypeChangedHandle = nil
  end
  self:_DisableGamepadFeature()
end

-- Original source @RewardPanel.lua, lines 112-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnShow]
RewardPanel.OnShow = function(self)
  if IsHD() and not self._hActionSkip then
    self._hActionSkip = self:AddInputActionBinding("JumpOver", EInputEvent.IE_Pressed, self._OnSkipBtnClick, self, EDisplayInputActionPriority.UI_Pop)
  end
  self:SetCPPValue("WantedInputMode", EGPInputModeType.GameAndUI)
end

-- Original source @RewardPanel.lua, lines 127-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnHide]
RewardPanel.OnHide = function(self)
  if self._hActionSkip then
    self:RemoveInputActionBinding(self._hActionSkip)
    self._hActionSkip = nil
  end
  Module.Reward.Config.Events.evtQuestCloseRewardPanel:Invoke()
  local GameletLogic = require("DFM.Business.Module.GameletModule.Logic.GameletLogic")
  GameletLogic.SendAllUIReadyAppPandoraGameEvent("PopUIHide ", 2)
end

-- Original source @RewardPanel.lua, lines 139-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnAnimFinished]
RewardPanel.OnAnimFinished = function(self, anim)
  if anim == self.WBP_RewardPanel_in then
    if self._closeClickCount < 2 then
      self._closeClickCount = self._closeClickCount + 1
    end
  elseif anim == self.WBP_RewardPanel_out and self._bExecuteClose ~= true then
    self._bExecuteClose = true
    Module.Reward:ShowNextRewards(self._bStopPopUp == true)
  end
end

-- Original source @RewardPanel.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:AddListeners]
RewardPanel.AddListeners = function(self)
  self:AddLuaEvent(Module.Reward.Config.Events.evtCloseAndStopPopUp, self._OnTabPressed, self)
  self:AddLuaEvent(Module.IrisSafeHouse.Config.evtTabBackToSafeHouseHD, self._OnTabPressed, self)
  self:AddLuaEvent(Module.Reward.Config.Events.evtOpenWeaponSkinGainPop, self._SetVisible, self)
  self:AddLuaEvent(Module.Reward.Config.Events.evtOpenCollectionDetailPage, self._SetVisible, self)
  self:AddLuaEvent(Module.Recovery.Config.Events.evtUpdateRecoveryBatch, self._UpdateRecoveryText, self)
end

-- Original source @RewardPanel.lua, lines 161-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_EnableGamepadFeature]
RewardPanel.EnableGamepadFeature = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not self._rewardsScrollBoxNavGroup then
    self._rewardsScrollBoxNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtRewardsScrollBox, self, "Hittest")
    if self._rewardsScrollBoxNavGroup then
      self._rewardsScrollBoxNavGroup:AddNavWidgetToArray(self._wtRewardsScrollBox)
      self._rewardsScrollBoxNavGroup:MarkIsStackControlGroup()
      if self._closeClickCount >= 2 then
        self._rewardsScrollBoxNavGroup:SetScrollRecipient(self._wtRewardsScrollBox)
      end
    end
  end
  self._wtRewardBgPanel._wtSkipBtn:RemoveSummaries()
  self._wtRewardBgPanel._wtSkipBtn:AddSummaries({
    "Reward_Continue_Gamepad"
  }, {
    CreateCallBack(self._OnSkipBtnClick, self)
  })
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoDpad_NoA, self, WidgetUtil.ENavConfigPriority.UI_Pop)
  if not self._scrollHandle then
    self._scrollHandle = self:AddAxisInputActionBinding("Common_RightStickY_Gamepad", self._OnGamepadRightStickY, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @RewardPanel.lua, lines 183-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_DisableGamepadFeature]
RewardPanel.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._scrollHandle then
    self:RemoveInputActionBinding(self._scrollHandle)
    self._scrollHandle = nil
  end
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  self._rewardsScrollBoxNavGroup = nil
  self._groupWidgetNavGroup = nil
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @RewardPanel.lua, lines 197-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_OnInputTypeChanged]
RewardPanel.OnInputTypeChanged = function(self, inputType)
  if IsHD() and inputType == EGPInputType.Gamepad then
    self:_EnableGamepadFeature()
  else
    self:_DisableGamepadFeature()
  end
end

-- Original source @RewardPanel.lua, lines 205-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_OnSkipBtnClick]
RewardPanel.OnSkipBtnClick = function(self)
  if self._closeClickCount == 2 then
    self._closeClickCount = 3
    self:HandleTransition(true)
    Facade.SoundManager:StopUIAudioEvent("UI_Common_Popup")
    self:PlayAnimation(self.WBP_RewardPanel_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif self._closeClickCount == 0 or self._closeClickCount == 1 then
    if self._groupInstanceId then
      local weakIns, instanceID = Facade.UIManager:GetSubUI(self, UIName2ID.RewardItemsList, self._groupInstanceId)
      local uiIns = getfromweak(weakIns)
      if not hasdestroy(uiIns) then
        uiIns:StopAnim()
      end
    end
    self._wtRewardsScrollBox:SetConsumeMouseWheel(EConsumeMouseWheel.WhenScrollingPossible)
    if self._rewardsScrollBoxNavGroup then
      self._rewardsScrollBoxNavGroup:SetScrollRecipient(self._wtRewardsScrollBox)
    end
    self:SkipAnimation(self.WBP_RewardPanel_in)
    if self.UINavID == UIName2ID.RewardPanel and self._wtRewardBgPanel.Anim_NewReward then
      self._wtRewardBgPanel:SkipAnimation(self._wtRewardBgPanel.Anim_NewReward)
    end
    self._closeClickCount = 2
  end
end

-- Original source @RewardPanel.lua, lines 231-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_OnGamepadRightStickY]
RewardPanel.OnGamepadRightStickY = function(self, axis)
  if not IsHD() then
    return
  end
  if not WidgetUtil.IsGamepad() or WidgetUtil.IsEquipZero(axis) then
    return
  end
  WidgetUtil.ScrollByAxis(self._wtRewardsScrollBox, axis)
end

-- Original source @RewardPanel.lua, lines 242-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_UpdateRecoveryText]
RewardPanel.UpdateRecoveryText = function(self, batchInfo)
  local gain, recovered = Module.Recovery:GetTotalBatchAmount(batchInfo)
  local icon = " <dfmrichtext type=\"img\" id=\"bankNote\" align=\"0\"/>"
  local rate = Server.RecoveryServer:GetRecoveryRate()
  local params = {
    icon = "<dfmrichtext type=\"img\" id=\"bankNote\" align=\"0\"/>",
    rate = Server.RecoveryServer:GetRecoveryRate() * 100,
    recoveredAmount = recovered,
    gainedAmount = gain - recovered
  }
  self._wtRecoveryText:SetText(StringUtil.Key2StrFormat(Module.Reward.Config.Loc.RecoveryText, params))
  Module.Recovery:ClearBatchInfo()
end

-- Original source @RewardPanel.lua, lines 260-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_RefreshWidget]
RewardPanel.RefreshWidget = function(self)
  if not self._backgroundType and #self._items > 0 then
    for index, item in ipairs(self._items) do
      if item.quality == 6 then
        self._backgroundType = 4
        break
      end
    end
  end
  self._wtRewardBgPanel:SetBgType(self._backgroundType or 3)
  self._wtRewardBgPanel:SetTitle(self._title)
  self._wtTitleText:SetText(self._title)
  self._wtRewardBgPanel:SelfHitTestInvisible()
  if self._currentLevel ~= nil and self._preLevel ~= nil then
    self._wtPreLevelText:SetText("Lv." .. self._preLevel)
    self._wtPreLevelText:Visible()
    self._wtLevelSplitImg:Visible()
    self._wtCurrentLevelText:SetText("Lv." .. self._currentLevel)
    self._wtCurrentLevelText:Visible()
  else
    self._wtPreLevelText:Collapsed()
    self._wtLevelSplitImg:Collapsed()
    self._wtCurrentLevelText:Collapsed()
  end
  if self._tip ~= nil then
    self._wtTipTxt:SetText(self._tip)
    self._wtTipTxt:SelfHitTestInvisible()
  else
    self._wtTipTxt:Collapsed()
  end
  if self._conversion then
    self._wtConversionItem_1:Collapsed()
    self._wtConversionItem_2:Collapsed()
    self._wtConversionPanel:SelfHitTestInvisible()
    local counter = 1
    for currencyId, num in pairs(self._conversion) do
      if 2 < counter then
        break
      end
      if counter == 1 then
        self._wtConversionItem_1:SetText(ECurrencyClientType2RichIconTxtV2[MapCurrencyId2ClientType[currencyId]] .. tostring(num))
        self._wtConversionItem_1:SelfHitTestInvisible()
      elseif counter == 2 then
        self._wtConversionItem_2:SetText(ECurrencyClientType2RichIconTxtV2[MapCurrencyId2ClientType[currencyId]] .. tostring(num))
        self._wtConversionItem_2:SelfHitTestInvisible()
      end
      counter = counter + 1
    end
  else
    self._wtConversionPanel:Collapsed()
  end
  if Server.RecoveryServer:IsInRecoveryState(true) then
    local hasCoin = false
    for index, item in pairs(self._items) do
      logerror("[Jackielili] RewardPanel HotFix For Item Id")
      if RewardViewLogic.CheckIsMoneyPaper(item.id) then
        hasCoin = true
        break
      end
    end
    if hasCoin or self._conversion then
      local batchInfo = Module.Recovery:GetLatestBatchInfo()
      if batchInfo and 0 < #batchInfo then
        self:_UpdateRecoveryText(batchInfo)
      else
        self._wtRecoveryText:SetText(Module.Reward.Config.Loc.RecoveryTextTip)
      end
      self._wtRecoveryPanel:Visible()
    else
      self._wtRecoveryPanel:Collapsed()
    end
  else
    self._wtRecoveryPanel:Collapsed()
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRewardsScrollBox)
  if #self._items > 0 then
    self._wtRewardsScrollBox:SelfHitTestInvisible()
    self:_CreateGroupUI()
  else
    self._wtRewardsScrollBox:Collapsed()
  end
  self:PlayAnimation(self.WBP_RewardPanel_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  if self.UINavID == UIName2ID.RewardPanel and self._wtRewardBgPanel.Anim_NewReward then
    self._wtRewardBgPanel:PlayAnimation(self._wtRewardBgPanel.Anim_NewReward, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  if 2 > self._closeClickCount then
    self._closeClickCount = self._closeClickCount + 1
  end
end

-- Original source @RewardPanel.lua, lines 356-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_CreateGroupUI]
RewardPanel.CreateGroupUI = function(self)
  if self._bShouldCancel == true then
    return
  end
  local listUICreatedNum = self._wtRewardsScrollBox:GetChildrenCount()
  if #self._items > 0 and listUICreatedNum < 1 then
    if hasdestroy(self._wtRewardsScrollBox) then
      return
    end
    self._showItemInterval = #self._items > 40 and 0 or self._showItemInterval
    local fCreateItemCallbackIns = SafeCallBack(self._OnCreateItemUI, self)
    local fCreateGroupCallbackIns = SafeCallBack(self._CreateGroupUI, self)
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.RewardItemsList, self._wtRewardsScrollBox, nil, self._items, self._showItemInterval, fCreateItemCallbackIns, fCreateGroupCallbackIns)
    self._groupInstanceId = instanceId
  else
    if self._closeClickCount < 2 then
      self._closeClickCount = self._closeClickCount + 1
    end
    self._wtRewardsScrollBox:SetConsumeMouseWheel(EConsumeMouseWheel.WhenScrollingPossible)
    if self._rewardsScrollBoxNavGroup then
      self._rewardsScrollBoxNavGroup:SetScrollRecipient(self._wtRewardsScrollBox)
    end
  end
end

-- Original source @RewardPanel.lua, lines 383-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_OnCreateItemUI]
RewardPanel.OnCreateItemUI = function(self)
  if self._showItemInterval > 0 then
    self._wtRewardsScrollBox:ScrollToEnd()
  end
end

-- Original source @RewardPanel.lua, lines 389-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_SetVisible]
RewardPanel.SetVisible = function(self, bStackUIVisible)
  if bStackUIVisible == true then
    self:Hide(true)
  else
    self:Show(false)
  end
end

-- Original source @RewardPanel.lua, lines 397-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:OnNavBack]
RewardPanel.OnNavBack = function(self)
  self:_OnSkipBtnClick()
  return true
end

-- Original source @RewardPanel.lua, lines 402-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardPanel][string:_OnTabPressed]
RewardPanel.OnTabPressed = function(self)
  self._bStopPopUp = true
  self:SkipAnimation(self.WBP_RewardPanel_in)
  if self.UINavID == UIName2ID.RewardPanel and self._wtRewardBgPanel.Anim_NewReward then
    self._wtRewardBgPanel:SkipAnimation(self._wtRewardBgPanel.Anim_NewReward)
  end
  Facade.SoundManager:StopUIAudioEvent("UI_Common_Popup")
  self:PlayAnimation(self.WBP_RewardPanel_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

return RewardPanel
