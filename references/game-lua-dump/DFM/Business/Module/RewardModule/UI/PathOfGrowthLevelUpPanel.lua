-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel
-- Debug sources: @PathOfGrowthLevelUpPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PathOfGrowthLevelUpPanel = {}

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 22-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:Ctor]
PathOfGrowthLevelUpPanel.Ctor = function(self)
  self._wtSkipBtn = self:Wnd("wtSkipBtn", CommonSkipOverBg)
  self._wtSkipBtn:SetKeepSelfOnClick(true)
  self._wtExpBar = self:Wnd("wtExpBar", UIWidgetBase)
  self._wtTitleText = self:Wnd("wtTitleText", UITextBlock)
  self._wtPreLevelText = self:Wnd("wtPreLevelText", UITextBlock)
  self._wtLevelArrow_1 = self:Wnd("wtLevelArrow_1", UIImage)
  self._wtLevelArrow_2 = self:Wnd("wtLevelArrow_2", UIImage)
  self._wtLevelArrow_3 = self:Wnd("wtLevelArrow_3", UIImage)
  self._wtCurrentLevelText = self:Wnd("wtCurrentLevelText", UITextBlock)
  self._wtExpText = self:Wnd("wtExpText", UITextBlock)
  self._wtLevelExpText = self:Wnd("wtLevelExpText", UITextBlock)
  self._wtTotalExpText = self:Wnd("wtTotalExpText", UITextBlock)
  self._wtExpBar = self:Wnd("wtExpBar", UIWidgetBase)
  self._wtRewardGroupList = UIUtil.WndWaterfallScrollBox(self, "wtRewardGroupList", self._OnGetGroupCount, self._OnProcessGroupWidget, nil, self._OnGetItemSize)
  self._wtRewardGroupList:Event("OnProcessItemsUpdateFinished", self._OnProcessItemsUpdateFinished, self)
  self._wtRewardGroupList:SetConsumeMouseWheel(EConsumeMouseWheel.Never)
  self._wtTipCheckBtn = self:Wnd("wtTipCheckBtn", DFCheckBoxOnly)
  self._wtTipCheckBtn:Event("OnCheckStateChanged", self._OnShowTipCheckBoxStateChanged, self)
  self._wtTipAnchor = UIUtil.WndTipsAnchor(self, "wtTipAnchor", self._OnShowInstruction, self._OnHideInstruction)
  self._wtExpBufTxt = self:Wnd("wtExpBufTxt", UITextBlock)
  self._wtEffectPanel = self:Wnd("wtEffectPanel", UIWidgetBase)
  self._wtEffectPanel2 = self:Wnd("wtEffectPanel2", UIWidgetBase)
  self._preLevel = 1
  self._currentLevel = 1
  self._unlockInfo = nil
  self._level = 0
  self._scrollLevel = 1
  self._exp = 0
  self._levelExp = 0
  self._targetExp = 0
  self._percent = 0
  self._progress = 0
  self._scrollEffectStepValue = 0.01
  self._closeClickCount = -1
  self._unlockList = {}
  self._bIsInitalUpdate = true
  self.bExpBonusTipsShown = false
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 65-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnInitExtraData]
PathOfGrowthLevelUpPanel.OnInitExtraData = function(self, bIsMP, currentLevel, preLevel, unlockInfo, bContinueSettlement, settlementData)
  self._bContinueSettlement = bContinueSettlement
  self._bIsMP = bIsMP or false
  self._preLevel = preLevel or 1
  self._currentLevel = currentLevel or 1
  self._unlockInfo = unlockInfo or {}
  self._maxLevel = #self._unlockInfo
  local solData = SettlementDataSOL.Cast(settlementData)
  solData = solData or Server.SettlementServer:GetCachedSOLData()
  if solData then
    local seasonExpDetailList = Server.RoleInfoServer.seasonExpDetail or {}
    local expBattle = 0
    local expSearch = 0
    local expAction = 0
    local expMandel = 0
    local expEscape = 0
    local expFix = 0
    local bufTeam = math.round(solData:GetFriendAddExpBuf() * 100)
    local bufSafeHouse = math.round(solData:GetSafehouseAddExpBuf() * 100)
    local channel = Server.SDKInfoServer:GetChannel()
    local bufAccount = 0
    if channel == EChannelType.kChannelQQ or channel == EChannelType.kChannelWechat then
      bufAccount = math.round(solData:GetAccountAddExpBuf() * 100)
    end
    local bufCybercafe = math.round(solData:GetCybercafeSettlementBuff() * 100)
    local bufUniversity = math.round(solData:GetUniversitySettlementBuff() * 100)
    self._seasonExpDetailText = ""
    for index, expDetail in ipairs(seasonExpDetailList) do
      if expDetail.reason == EAddExpReason.kAddExpReasonKill or expDetail.reason == EAddExpReason.kAddExpReasonKillAI or expDetail.reason == EAddExpReason.kAddExpReasonKillEliteAI or expDetail.reason == EAddExpReason.kAddExpReasonKillBoss then
        expBattle = expBattle + expDetail.add_exp
      elseif expDetail.reason == EAddExpReason.AddExpReasonProduce or expDetail.reason == EAddExpReason.kAddExpReasonFirstLoot or expDetail.reason == EAddExpReason.kAddExpReasonFirstArea or expDetail.reason == EAddExpReason.kAddExpReasonProduce then
        expSearch = expSearch + expDetail.add_exp
      elseif expDetail.reason == EAddExpReason.kAddExpReasonContract then
        expAction = expAction + expDetail.add_exp
      elseif expDetail.reason == EAddExpReason.kAddExpReasonBluePrint then
        expMandel = expMandel + expDetail.add_exp
      elseif expDetail.reason == EAddExpReason.kAddExpReasonGameEscape then
        expEscape = expEscape + expDetail.add_exp
      elseif expDetail.reason == EAddExpReason.kAddExpReasonFix then
        expFix = expFix + expDetail.add_exp
      end
    end
    if 0 < expFix then
      self._seasonExpDetailText = string.format(Module.Settlement.Config.Loc.KAddExpReasonFix, expFix)
    else
      local escapeTxt = ""
      local _escape = solData:EscapeResultType()
      if _escape == EGspPlayerResultType.kGspPlayerResultEscaped then
        escapeTxt = string.format(Module.Settlement.Config.Loc.AddExpByEscapeSuccess, expEscape)
      elseif _escape == EGspPlayerResultType.kGspPlayerResultMissing then
        escapeTxt = string.format(Module.Settlement.Config.Loc.AddExpByEscapeMissing, expEscape)
      else
        escapeTxt = string.format(Module.Settlement.Config.Loc.AddExpByEscapeFail, expEscape)
      end
      self._seasonExpDetailText = string.format([[
  %s
  %s
  %s
  %s
  %s]], string.format(Module.Settlement.Config.Loc.ExpBattle, expBattle), string.format(Module.Settlement.Config.Loc.ExpSearch, expSearch), string.format(Module.Settlement.Config.Loc.ExpAction, expAction), string.format(Module.Settlement.Config.Loc.ExpMandel, expMandel), escapeTxt)
    end
    if 0 < bufTeam then
      self._seasonExpBufText = string.format(Module.Settlement.Config.Loc.TeamAddPercent, bufTeam)
    end
    if 0 < bufSafeHouse then
      if self._seasonExpBufText == nil then
        self._seasonExpBufText = string.format(Module.Settlement.Config.Loc.SafeHouseAddPercent, bufSafeHouse)
      else
        self._seasonExpBufText = StringUtil.Key2StrFormat(Module.Reward.Config.Loc.ExpBuf, {
          ExpBufOne = self._seasonExpBufText,
          ExpBufTwo = string.format(Module.Settlement.Config.Loc.SafeHouseAddPercent, bufSafeHouse)
        })
      end
    end
    if 0 < bufAccount then
      if self._seasonExpBufText == nil then
        if Server.SDKInfoServer:GetChannel() == EChannelType.kChannelWechat then
          self._seasonExpBufText = "<dfmrichtext type=\"img\" id=\"Wechat\"/>" .. string.format(Module.Settlement.Config.Loc.WechatAccountAddPercent, bufAccount)
        elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ then
          self._seasonExpBufText = "<dfmrichtext type=\"img\" id=\"QQ\"/>" .. string.format(Module.Settlement.Config.Loc.QQAccountAddPercent, bufAccount)
        end
      elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelWechat then
        self._seasonExpBufText = StringUtil.Key2StrFormat(Module.Reward.Config.Loc.ExpBuf, {
          ExpBufOne = self._seasonExpBufText,
          ExpBufTwo = "<dfmrichtext type=\"img\" id=\"Wechat\"/>" .. string.format(Module.Settlement.Config.Loc.WechatAccountAddPercent, bufAccount)
        })
      elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ then
        self._seasonExpBufText = StringUtil.Key2StrFormat(Module.Reward.Config.Loc.ExpBuf, {
          ExpBufOne = self._seasonExpBufText,
          ExpBufTwo = "<dfmrichtext type=\"img\" id=\"QQ\"/>" .. string.format(Module.Settlement.Config.Loc.QQAccountAddPercent, bufAccount)
        })
      end
    end
    if 0 < bufCybercafe then
      if self._seasonExpBufText == nil then
        self._seasonExpBufText = "<dfmrichtext type=\"img\" id=\"Cybercafe\"/>" .. string.format(Module.Settlement.Config.Loc.CybercafeBuff, bufCybercafe)
      else
        self._seasonExpBufText = StringUtil.Key2StrFormat(Module.Reward.Config.Loc.ExpBuf, {
          ExpBufOne = self._seasonExpBufText,
          ExpBufTwo = "<dfmrichtext type=\"img\" id=\"Cybercafe\"/>" .. string.format(Module.Settlement.Config.Loc.CybercafeBuff, bufCybercafe)
        })
      end
    end
    if 0 < bufUniversity then
      if self._seasonExpBufText == nil then
        self._seasonExpBufText = "<dfmrichtext type=\"img\" id=\"School\"/>" .. string.format(Module.Settlement.Config.Loc.UniversityBuff, bufUniversity)
      else
        self._seasonExpBufText = StringUtil.Key2StrFormat(Module.Reward.Config.Loc.ExpBuf, {
          ExpBufOne = self._seasonExpBufText,
          ExpBufTwo = "<dfmrichtext type=\"img\" id=\"School\"/>" .. string.format(Module.Settlement.Config.Loc.UniversityBuff, bufUniversity)
        })
      end
    end
  end
  if self._bIsMP then
    self._preRelativeExp = Server.RoleInfoServer.preAccountRelativeExp or 0
    self._currentRelativeExp = Server.RoleInfoServer.accountRelativeExp or 0
    self._totalExpChange = Server.RoleInfoServer.accountDeltaExp or 0
    Server.RoleInfoServer.accountDeltaExp = 0
  else
    self._preRelativeExp = Server.RoleInfoServer.preSeasonExp or 0
    self._currentRelativeExp = Server.RoleInfoServer.seasonExp or 0
    self._totalExpChange = Server.RoleInfoServer.deltaExp or 0
    Server.RoleInfoServer.deltaExp = 0
    Server.RoleInfoServer.seasonExpDetail = {}
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 203-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnOpen]
PathOfGrowthLevelUpPanel.OnOpen = function(self)
  Module.Reward.Config.Events.evtOpenLevelUpUI:Invoke(EPauseGuideUIKey.PathOfGrowthLevelUpPanel)
  Module.Reward.Config.Events.evtPathOfGrowthLevelUpPanelOpen:Invoke(self._preLevel, self._currentLevel, self._bIsMP)
  Facade.SoundManager:PlayUIAudioEvent("UI_Common_Popup")
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 211-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnClose]
PathOfGrowthLevelUpPanel.OnClose = function(self)
  if self._TimerHandle then
    self._TimerHandle:Release()
    self._TimerHandle = nil
  end
  Facade.SoundManager:StopUIAudioEvent("UI_Settlement_Bar_Loop")
  Facade.SoundManager:StopUIAudioEvent("UI_Growing_Success_Loop")
  if self._effectTimerHandle then
    self._effectTimerHandle:Release()
  end
  Module.Reward.Config.Events.evtCloseLevelUpUI:Invoke(EPauseGuideUIKey.PathOfGrowthLevelUpPanel)
  if self._bExecuteClose ~= true then
    self._bExecuteClose = true
    Module.Reward:ShowNextRewards(self._bContinueSettlement == true, true, nil)
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 231-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnShow]
PathOfGrowthLevelUpPanel.OnShow = function(self)
  if IsHD() and not self._hActionSkip then
    self._hActionSkip = self:AddInputActionBinding("SOLSettlementNext", EInputEvent.IE_Pressed, self._OnSkipBtnClick, self, EDisplayInputActionPriority.UI_Pop)
  end
  self._wtSkipBtn:BindClickEvent(self._OnSkipBtnClick, self)
  self:SetCPPValue("WantedInputMode", EGPInputModeType.GameAndUI)
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 246-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnHide]
PathOfGrowthLevelUpPanel.OnHide = function(self)
  self:_OnHideInstruction()
  if self._hActionSkip then
    self:RemoveInputActionBinding(self._hActionSkip)
    self._hActionSkip = nil
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 254-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnShowBegin]
PathOfGrowthLevelUpPanel.OnShowBegin = function(self)
  self:_RefreshWidget()
  self:HandleTransition(false)
  if not self._inputTypeChangedHandle then
    self._inputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_EnableGamepadFeature()
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 263-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnHideBegin]
PathOfGrowthLevelUpPanel.OnHideBegin = function(self)
  if self._inputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
    self._inputTypeChangedHandle = nil
  end
  self:_DisableGamepadFeature()
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 271-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnAnimFinished]
PathOfGrowthLevelUpPanel.OnAnimFinished = function(self, anim)
  if anim == self.WBP_PathofGrowth_LevelUp_In then
    if self._bStopAnim ~= true then
      self:_PlayExpBarAnim()
    end
  elseif anim == self.WBP_PathofGrowth_LevelUp_Out and self._bExecuteClose ~= true then
    self._bExecuteClose = true
    Module.Reward:ShowNextRewards(self._bContinueSettlement == true, false, nil)
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 285-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_EnableGamepadFeature]
PathOfGrowthLevelUpPanel.EnableGamepadFeature = function(self)
  if not IsHD() or not WidgetUtil.IsGamepad() then
    return
  end
  if not self._wtNavGroupRewardGroupList then
    self._wtNavGroupRewardGroupList = WidgetUtil.RegisterNavigationGroup(self._wtRewardGroupList, self, "Hittest")
    if self._wtNavGroupRewardGroupList then
      self._wtNavGroupRewardGroupList:AddNavWidgetToArray(self._wtRewardGroupList)
      self._wtNavGroupRewardGroupList:MarkIsStackControlGroup()
    end
  end
  if self._seasonExpDetailText ~= nil and not self._scorePromptHandle then
    self._scorePromptHandle = self:AddInputActionBinding("ScorePrompt", EInputEvent.IE_Pressed, self.OnTipsStateChanged_GamePad, self, EDisplayInputActionPriority.UI_Pop)
  end
  if self._seasonExpDetailText ~= nil then
    self._wtSkipBtn:AddSummaries({
      "SOLSettlementNext",
      "ScorePrompt"
    })
  else
    self._wtSkipBtn:AddSummaries({
      "SOLSettlementNext"
    })
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 311-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_DisableGamepadFeature]
PathOfGrowthLevelUpPanel.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._scorePromptHandle then
    self:RemoveInputActionBinding(self._scorePromptHandle)
    self._scorePromptHandle = nil
  end
  self._wtSkipBtn:RemoveSummaries()
  self._wtNavGroupRewardGroupList = nil
  self.bExpBonusTipsShown = false
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 325-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnInputTypeChanged]
PathOfGrowthLevelUpPanel.OnInputTypeChanged = function(self, inputType)
  if IsHD() and inputType == EGPInputType.Gamepad then
    self:_EnableGamepadFeature()
  else
    self:_DisableGamepadFeature()
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 335-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_RefreshWidget]
PathOfGrowthLevelUpPanel.RefreshWidget = function(self)
  if self._closeClickCount < 1 then
    self._closeClickCount = self._closeClickCount + 1
  end
  self._wtTitleText:SetText(self._bIsMP == true and Module.Reward.Config.Loc.BattlefieldLevel or Module.Reward.Config.Loc.SeasonLevel)
  self._wtTipCheckBtn:Collapsed()
  self._wtTipAnchor:Collapsed()
  self._wtExpBufTxt:Collapsed()
  if self._seasonExpDetailText or self._seasonExpBufText then
    if self._seasonExpDetailText ~= nil then
      self._wtTipCheckBtn:SelfHitTestInvisible()
      self._wtTipAnchor:SelfHitTestInvisible()
      self:_EnableGamepadFeature()
    end
    if self._seasonExpBufText ~= nil then
      self._wtExpBufTxt:SetText(self._seasonExpBufText)
      self._wtExpBufTxt:SelfHitTestInvisible()
    end
  end
  if self._preLevel + 10 >= self._currentLevel then
    self._level = self._preLevel
    self._exp = self._preRelativeExp
  else
    self._level = self._currentLevel
    self._exp = 0
  end
  self._scrollLevel = self._level + 1
  if not IsInEditor() then
    self._wtRewardGroupList:RefreshAllItems()
  end
  local levelInfo = self._bIsMP == true and Facade.TableManager:GetRowByKey("AccountLevel", tostring(self._level)) or Facade.TableManager:GetRowByKey("SeasonLevel", tostring(self._level))
  self._levelExp = levelInfo ~= nil and tonumber(self._bIsMP == true and levelInfo.Exp or levelInfo.Experience) or 0
  if self._preLevel + 10 >= self._currentLevel then
    self._targetExp = self._levelExp
  else
    self._targetExp = self._currentRelativeExp
  end
  if 0 < self._levelExp and self._level < self._maxLevel then
    self._wtExpText:SetText(StringUtil.NumberWithThousandBit(self._exp))
    self._wtLevelExpText:SetText(string.format("/%s", StringUtil.NumberWithThousandBit(self._levelExp)))
    self._wtTotalExpText:SetText(StringUtil.Key2StrFormat(Module.Reward.Config.Loc.Exp, {
      ExpValue = StringUtil.NumberWithThousandBit(self._totalExpChange)
    }))
  else
    self._wtExpText:SetText(Module.Reward.Config.Loc.MaxLevel)
    self._wtLevelExpText:Collapsed()
    self._wtTotalExpText:Collapsed()
    self._exp = 0
    self._levelExp = 100
    self._targetExp = 100
  end
  self._wtPreLevelText:SetText(tostring(self._preLevel))
  self._wtCurrentLevelText:SetText(tostring(self._level))
  self._percent = math.min(self._exp / self._levelExp, 1)
  self._progress = math.min(self._exp / self._levelExp, 1)
  self._wtExpBar:SetPercent(self._percent)
  if self._closeClickCount < 1 then
    self:PlayAnimation(self.WBP_PathofGrowth_LevelUp_In, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._effectTimerHandle = Timer:NewIns(0.001, 0)
  self._effectTimerHandle:AddListener(self._UpdateSpecialEffects, self)
  self._effectTimerHandle:Start()
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 400-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnSkipBtnClick]
PathOfGrowthLevelUpPanel.OnSkipBtnClick = function(self)
  Facade.SoundManager:StopUIAudioEvent("UI_Settlement_Bar_Loop")
  Facade.SoundManager:StopUIAudioEvent("UI_Growing_Success_Loop")
  Facade.SoundManager:StopUIAudioEvent("UI_Growing_Success")
  if self._closeClickCount == 1 then
    self._closeClickCount = 2
    self:HandleTransition(true)
    Facade.SoundManager:StopUIAudioEvent("UI_Common_Popup")
    self:PlayAnimation(self.WBP_PathofGrowth_LevelUp_Out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif self._closeClickCount == 0 then
    self._bStopAnim = true
    self._closeClickCount = 1
    self:SkipAnimation(self.WBP_PathofGrowth_LevelUp_In)
    self:StopAnimation(self.WBP_PathofGrowth_LevelUp_Move)
    if self._TimerHandle then
      self._TimerHandle:Release()
      self._TimerHandle = nil
    end
    self._level = self._currentLevel
    self._wtCurrentLevelText:SetText(tostring(self._level))
    self._exp = self._currentRelativeExp
    local levelInfo = self._bIsMP == true and Facade.TableManager:GetRowByKey("AccountLevel", tostring(self._level)) or Facade.TableManager:GetRowByKey("SeasonLevel", tostring(self._level))
    self._levelExp = levelInfo ~= nil and tonumber(self._bIsMP == true and levelInfo.Exp or levelInfo.Experience) or 0
    if 0 < self._levelExp and self._level < self._maxLevel then
      self._wtExpText:SetText(StringUtil.NumberWithThousandBit(self._exp))
      self._wtLevelExpText:SetText(string.format("/%s", StringUtil.NumberWithThousandBit(self._levelExp)))
    else
      self._wtExpText:SetText(Module.Reward.Config.Loc.MaxLevel)
      self._wtLevelExpText:Collapsed()
      self._exp = 100
      self._levelExp = 100
    end
    self._percent = math.min(self._exp / self._levelExp, 1)
    self._progress = math.min(self._exp / self._levelExp, 1)
    self._wtExpBar:SetPercent(self._percent)
    self._scrollLevel = self._level + 1
    self._wtRewardGroupList:RefreshItem(self._scrollLevel - 1)
    if self._scrollLevel <= self._maxLevel then
      self._wtRewardGroupList:RefreshItem(self._scrollLevel)
      self._wtRewardGroupList:ScrollToIndexToScreen(self._scrollLevel, 0.5, 0.5)
    else
      self._wtRewardGroupList:ScrollToIndexToScreen(self._maxLevel, 0.5, 0.5)
    end
    self._wtRewardGroupList:SetConsumeMouseWheel(EConsumeMouseWheel.WhenScrollingPossible)
    if self._wtNavGroupRewardGroupList then
      self._wtNavGroupRewardGroupList:SetScrollRecipient(self._wtRewardGroupList)
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroupRewardGroupList)
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 451-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_PlayExpBarAnim]
PathOfGrowthLevelUpPanel.PlayExpBarAnim = function(self)
  if self._bStopAnim ~= true then
    self._wtCurrentLevelText:SetText(tostring(math.min(self._level, self._currentLevel)))
    if not hasdestroy(self) and self._level <= self._currentLevel and self._level <= self._maxLevel then
      if self._level == self._preLevel then
        self._exp = self._preRelativeExp
      else
        self._exp = 0
      end
      local levelInfo = self._bIsMP == true and Facade.TableManager:GetRowByKey("AccountLevel", tostring(self._level)) or Facade.TableManager:GetRowByKey("SeasonLevel", tostring(self._level))
      self._levelExp = levelInfo ~= nil and tonumber(self._bIsMP == true and levelInfo.Exp or levelInfo.Experience) or 0
      self._targetExp = self._level < self._currentLevel and self._levelExp or self._currentRelativeExp
      if 0 < self._levelExp and self._level < self._maxLevel then
        self._wtExpText:SetText(StringUtil.NumberWithThousandBit(self._exp))
        self._wtLevelExpText:SetText(string.format("/%s", StringUtil.NumberWithThousandBit(self._levelExp)))
      else
        self._wtExpText:SetText(Module.Reward.Config.Loc.MaxLevel)
        self._wtLevelExpText:Collapsed()
        self._exp = 0
        self._levelExp = 100
        self._targetExp = 100
      end
      self._percent = math.min(self._exp / self._levelExp, 1)
      self._wtExpBar:SetPercent(self._percent)
      Facade.SoundManager:PlayUIAudioEvent("UI_Settlement_Bar_Loop")
      self._TimerHandle = Timer:NewIns(0.02, 0)
      self._TimerHandle:AddListener(self._ExpBarLerpAnim, self)
      self._TimerHandle:Start()
    else
      Facade.SoundManager:StopUIAudioEvent("UI_Settlement_Bar_Loop")
      if self._preLevel + 10 >= self._currentLevel then
        self._level = self._preLevel
      else
        self._level = self._currentLevel
      end
      self:_PlayScrollProgressAnim()
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 492-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_ExpBarLerpAnim]
PathOfGrowthLevelUpPanel.ExpBarLerpAnim = function(self)
  if self._exp < self._targetExp and self._bStopAnim ~= true then
    self._exp = math.min(self._exp + self._levelExp * 0.02, self._targetExp)
    self._percent = math.min(self._exp / self._levelExp, 1)
    if self._level >= self._maxLevel then
      self._wtExpText:SetText(Module.Reward.Config.Loc.MaxLevel)
      self._wtLevelExpText:Collapsed()
    else
      self._wtExpText:SetText(StringUtil.NumberWithThousandBit(self._exp))
      self._wtLevelExpText:SetText(string.format("/%s", StringUtil.NumberWithThousandBit(self._levelExp)))
    end
    self._wtExpBar:SetPercent(self._percent)
  else
    if self._TimerHandle then
      self._TimerHandle:Release()
      self._TimerHandle = nil
    end
    Facade.SoundManager:StopUIAudioEvent("UI_Settlement_Bar_Loop")
    if self._bStopAnim ~= true then
      if self._level < self._currentLevel then
        self:PlayAnimation(self.WBP_PathofGrowth_LevelUp_Number, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      end
      self._level = self._level + 1
      self:_PlayExpBarAnim()
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 521-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_PlayScrollProgressAnim]
PathOfGrowthLevelUpPanel.PlayScrollProgressAnim = function(self)
  if self._bStopAnim ~= true then
    if not hasdestroy(self) and self._level <= self._currentLevel and self._level <= self._maxLevel then
      if self._level == self._preLevel then
        self._exp = self._preRelativeExp
      else
        self._exp = 0
      end
      self._scrollLevel = self._level + 1
      local itemWidget = self._wtRewardGroupList:GetItemByIndex(self._scrollLevel < self._maxLevel and self._scrollLevel or self._maxLevel)
      if itemWidget then
        itemWidget:SetStyle(false, true)
        self._wtRewardGroupList:ScrollWidgetIntoView(itemWidget, true, EDescendantScrollDestination.Center)
      end
      local levelInfo = self._bIsMP == true and Facade.TableManager:GetRowByKey("AccountLevel", tostring(self._level)) or Facade.TableManager:GetRowByKey("SeasonLevel", tostring(self._level))
      self._levelExp = levelInfo ~= nil and tonumber(self._bIsMP == true and levelInfo.Exp or levelInfo.Experience) or 0
      self._targetExp = self._level < self._currentLevel and self._levelExp or self._currentRelativeExp
      if 0 < self._levelExp and self._level < self._maxLevel then
      else
        self._exp = 0
        self._levelExp = 100
        self._targetExp = 100
      end
      self._progress = math.min(self._exp / self._levelExp, 1)
      self:PlayAnimation(self.WBP_PathofGrowth_LevelUp_Move, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      Facade.SoundManager:PlayUIAudioEvent("UI_Growing_Success_Loop")
      self._TimerHandle = Timer:NewIns(0.02, 0)
      self._TimerHandle:AddListener(self._ScrollLerp, self)
      self._TimerHandle:Start()
    else
      Facade.SoundManager:StopUIAudioEvent("UI_Growing_Success_Loop")
      self:StopAnimation(self.WBP_PathofGrowth_LevelUp_Move)
      self._wtRewardGroupList:SetConsumeMouseWheel(EConsumeMouseWheel.WhenScrollingPossible)
      if self._wtNavGroupRewardGroupList then
        self._wtNavGroupRewardGroupList:SetScrollRecipient(self._wtRewardGroupList)
        WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroupRewardGroupList)
      end
      if 1 > self._closeClickCount then
        self._closeClickCount = self._closeClickCount + 1
      end
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 576-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_ScrollLerp]
PathOfGrowthLevelUpPanel.ScrollLerp = function(self)
  if self._exp < self._targetExp and self._bStopAnim ~= true then
    self._exp = math.min(self._exp + self._levelExp * self._scrollEffectStepValue, self._targetExp)
    self._scrollEffectStepValue = math.min(self._scrollEffectStepValue + (self._preLevel + 10 >= self._currentLevel and self._scrollLevel - self._preLevel or 1) ^ 2 * 0.0012, self._targetExp / 10)
    self._progress = math.min(self._exp / self._levelExp, 1)
    if self._targetExp >= self._levelExp and self._progress > 0.8 and self._bPlayedGrowingEffect ~= true then
      self._bPlayedGrowingEffect = true
      self:PlayAnimation(self.WBP_PathofGrowth_LevelUp_Shake, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      local itemWidget = self._wtRewardGroupList:GetItemByIndex(self._scrollLevel < self._maxLevel and self._scrollLevel or self._maxLevel)
      if itemWidget then
        Facade.SoundManager:PlayUIAudioEvent("UI_Growing_Success")
        itemWidget:PlayHightLight()
      end
    end
  else
    if self._TimerHandle then
      self._TimerHandle:Release()
      self._TimerHandle = nil
    end
    Facade.SoundManager:StopUIAudioEvent("UI_Growing_Success_Loop")
    if self._bStopAnim ~= true then
      self._level = self._level + 1
      self._bPlayedGrowingEffect = false
      self:_PlayScrollProgressAnim()
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 604-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnShowTipCheckBoxStateChanged]
PathOfGrowthLevelUpPanel.OnShowTipCheckBoxStateChanged = function(self, bChecked)
  if not IsHD() then
    if bChecked then
      self:_OnShowInstruction()
    else
      self:_OnHideInstruction()
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 614-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnShowInstruction]
PathOfGrowthLevelUpPanel.OnShowInstruction = function(self)
  local datas = {}
  table.insert(datas, {
    textContent = self._seasonExpDetailText,
    styleRowId = "C000"
  })
  self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtTipAnchor)
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 623-631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnHideInstruction]
PathOfGrowthLevelUpPanel.OnHideInstruction = function(self, reason)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtTipAnchor)
    self._tipHandle = nil
    if reason ~= ETipsTriggerReason.Click then
      self._wtTipCheckBtn:SetSelectState(false, false)
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 634-636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnGetGroupCount]
PathOfGrowthLevelUpPanel.OnGetGroupCount = function(self)
  return #self._unlockInfo
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 639-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnGetItemSize]
PathOfGrowthLevelUpPanel.OnGetItemSize = function(self, position)
  local items = self._unlockInfo[position].items
  if not items then
    return FVector2D.ZeroVector
  end
  local oneItemInGroupX = IsHD() and 532 or 382
  local oneItemInGroupY = IsHD() and 723 or 457
  local oneItemX = IsHD() and 456 or 302
  return FVector2D(oneItemInGroupX + (math.max(#items, 1) - 1) * oneItemX, oneItemInGroupY)
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 650-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnProcessGroupWidget]
PathOfGrowthLevelUpPanel.OnProcessGroupWidget = function(self, position, itemWidget)
  local index = position
  local items = self._unlockInfo[index].items
  local level = self._unlockInfo[index].level
  itemWidget:SetCppValue("bIsFocusable", true)
  itemWidget:SetCppValue("bHandleClick", false)
  itemWidget:SetGroupData(items, level, index == #self._unlockInfo, level < self._scrollLevel, self._scrollLevel == level)
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 660-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnProcessItemsUpdateFinished]
PathOfGrowthLevelUpPanel.OnProcessItemsUpdateFinished = function(self)
  if self._bIsInitalUpdate == true then
    self._bIsInitalUpdate = false
    if self._scrollLevel <= self._maxLevel then
      self._wtRewardGroupList:ScrollToIndexToScreen(self._scrollLevel, 0.5, 0.5)
    else
      self._wtRewardGroupList:ScrollToIndexToScreen(self._maxLevel, 0.5, 0.5)
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 685-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_UpdateSpecialEffects]
PathOfGrowthLevelUpPanel.UpdateSpecialEffects = function(self)
  if self._wtEffectPanelSlot == nil then
    self._wtEffectPanelSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtEffectPanel)
  end
  if self._wtEffectPanelSlot2 == nil then
    self._wtEffectPanelSlot2 = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtEffectPanel2)
  end
  if self._wtEffectPanelSlot ~= nil and self._wtEffectPanelSlot2 ~= nil then
    local widget = self._wtRewardGroupList:GetItemByIndex(self._scrollLevel < self._maxLevel and self._scrollLevel or self._maxLevel)
    if widget then
      self._wtEffectPanel:HitTestInvisible()
      self._wtEffectPanel2:HitTestInvisible()
      local pos, size = RewardViewLogic.GetGlobalPosAndSizeByWidget(widget)
      local imgPos2, imgSize2 = RewardViewLogic.GetLocalPosAndSize(self._wtEffectPanel2:GetParent(), pos, size)
      if imgPos2 and imgSize2 then
        local targetlPosX = imgPos2.X + imgSize2.X * self._progress
        local panelWidth = self._wtEffectPanelSlot:GetSize().X
        finalPosX = math.min(targetlPosX, panelWidth)
        self._wtEffectPanelSlot:SetPosition(FVector2D(finalPosX, self._wtEffectPanelSlot:GetPosition().Y))
        self._wtEffectPanelSlot2:SetPosition(FVector2D(finalPosX, self._wtEffectPanelSlot2:GetPosition().Y))
      end
    end
  end
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 711-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:_OnScrolling]
PathOfGrowthLevelUpPanel.OnScrolling = function(self)
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 715-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnNavBack]
PathOfGrowthLevelUpPanel.OnNavBack = function(self)
  self:_OnSkipBtnClick()
  return true
end

-- Original source @PathOfGrowthLevelUpPanel.lua, lines 721-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.PathOfGrowthLevelUpPanel][string:OnTipsStateChanged_GamePad]
PathOfGrowthLevelUpPanel.OnTipsStateChanged_GamePad = function(self)
  if not IsHD() then
    return
  end
  if self.bExpBonusTipsShown then
    self:_OnHideInstruction()
  else
    self:_OnShowInstruction()
  end
  self.bExpBonusTipsShown = not self.bExpBonusTipsShown
end

return PathOfGrowthLevelUpPanel
