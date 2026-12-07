-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew
-- Debug sources: @DeathDamageInfoViewNew.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeathDamageInfoViewNew = {}

-- Original source @DeathDamageInfoViewNew.lua, lines 43-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:Ctor]
DeathDamageInfoViewNew.Ctor = function(self)
  loginfo("DeathDamageInfoViewNew:Ctor")
  self._wtProtection_Head = self.HelmetImg
  self._wtProtection_Thorax = self.ArmorImg
  self._healthPartWidgetMap = {}
  self._healthPartWidgetMap[ECharacterPart.Head] = self.Healthy_Head
  self._healthPartWidgetMap[ECharacterPart.Thorax] = self.Healthy_Thorax
  self._healthPartWidgetMap[ECharacterPart.Abdomen] = self.Healthy_Abdomen
  self._healthPartWidgetMap[ECharacterPart.RightArm] = self.Healthy_RightArm
  self._healthPartWidgetMap[ECharacterPart.LeftArm] = self.Healthy_LeftArm
  self._healthPartWidgetMap[ECharacterPart.RightLeg] = self.Healthy_RightLeg
  self._healthPartWidgetMap[ECharacterPart.LeftLeg] = self.Healthy_LeftLeg
  self.hasShowWidgetAnimMap = {}
  self.hasShowWidgetAnimMap[ECharacterPart.Head] = false
  self.hasShowWidgetAnimMap[ECharacterPart.Thorax] = false
  self.hasShowWidgetAnimMap[ECharacterPart.Abdomen] = false
  self.hasShowWidgetAnimMap[ECharacterPart.RightArm] = false
  self.hasShowWidgetAnimMap[ECharacterPart.LeftArm] = false
  self.hasShowWidgetAnimMap[ECharacterPart.RightLeg] = false
  self.hasShowWidgetAnimMap[ECharacterPart.LeftLeg] = false
  if self.wtCommonButtonClose then
    self.wtCommonButtonClose.DFButton_Icon.OnClicked:Add(CreateCPlusCallBack(self.OnClickCloseBtn, self))
  end
  if self.DFButton_SwitchLeft then
    self.DFButton_SwitchLeft.OnClicked:Add(CreateCPlusCallBack(self.OnClickSwitchBtn, self))
  end
  if self.DFButton_SwitchRight then
    self.DFButton_SwitchRight.OnClicked:Add(CreateCPlusCallBack(self.OnClickSwitchBtn, self))
  end
  self._wtHeadImage = self:Wnd("Healthy_Head", UIWidgetBase):Wnd("WBP_SettlementFeedback", UIImage):Wnd("TipsIcon", UIImage)
  self._wtHeadImage:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_Armor_Icon_0102.HUD_Armor_Icon_0102'")
  if IsHD() then
    self._wtScrollBox = self:Wnd("DFScrollBox_0", UIWidgetBase)
    self._wtCommonJumpOver = self:Wnd("WBP_Common_JumpOver_Pc", UIWidgetBase)
    if self._wtCommonJumpOver then
      self._wtCommonJumpOver:SetEnableRegisterNewNavConfig(false)
      self._wtCommonJumpOver:RemoveSummaries()
    end
  end
  self.ProtectPart = {}
  self._wtContinueBtn = self:Wnd("ContinueBW", DFCommonButtonOnly)
  self._wtContinueBtn:Event("OnClicked", self.OnContinueBtnClicked, self)
  self._wtContinueBtnHD = self:Wnd("WBP_Common_JumpOver_Pc", UIWidgetBase)
  if self._wtContinueBtnHD then
    self._wtContinueBtnHD._needKeepBtn = true
    self._wtContinueBtnHD:Wnd("Button_134", UIButton):Event("OnClicked", self.OnContinueBtnClicked, self)
  end
  self._wtNewContinueTextBlock = self._wtContinueBtnHD:Wnd("wtSkipText_PCOnly", UITextBlock)
  self.CurrentDeathInfoText = self:Wnd("DFTextBlock_52", UITextBlock)
  self._wtResultTB = self:Wnd("DFTextBlock_177", UITextBlock)
  self:AddLuaEvent(Module.Settlement.Config.Events.evtSpace2NextStep, self._OnSpace2NextStep, self)
  self:_CtorHD()
  self:_CtorMobile()
  self:Ctor_Critical()
  self:TryRequestFirstDeathInfoData()
  if UGPGameplayDelegates ~= nil then
    self._fOnViewportClientActiveStatusChange = CreateCallBack(self.OnViewportClientActiveStatusChange, self)
    self._OnViewportClientActiveStatusChangeHandler = UGPGameplayDelegates.Get(GetWorld()).ViewportClientActiveStatusChange:Add(self._fOnViewportClientActiveStatusChange)
  end
  self._bAnimRefresh = false
  self._bAnimFinish = false
  self._bRefreshDeathInfoData = false
  self.CurrentDeathCount = 0
end

-- Original source @DeathDamageInfoViewNew.lua, lines 132-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_CtorHD]
DeathDamageInfoViewNew.CtorHD = function(self)
  if not IsHD() or not self._isSettlement then
    return
  end
  self._wtSkillTutorial = self:Wnd("wtSkillTutorial", DFCommonButtonOnly)
  self._wtSkillTutorial:Event("OnClicked", self._OnSkillTutorialBtnClicked, self)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 141-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_CtorMobile]
DeathDamageInfoViewNew.CtorMobile = function(self)
  if IsHD() then
    return
  end
  self._wtEliminationReplayWB = self:Wnd("wtEliminationReplayWB", DFCommonButtonOnly)
  self._wtEliminationReplayWB:Event("OnClicked", self._OnEliminationReplayBtnClicked, self)
  self._wtEliminationReplayWB:Event("OnDeClicked", self._OnEliminationReplayBtnDeClicked, self)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 151-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnDestroy]
DeathDamageInfoViewNew.OnDestroy = function(self)
  if UGPGameplayDelegates ~= nil then
    UGPGameplayDelegates.Get(GetWorld()).ViewportClientActiveStatusChange:Remove(self._OnViewportClientActiveStatusChangeHandler)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 157-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnViewportClientActiveStatusChange]
DeathDamageInfoViewNew.OnViewportClientActiveStatusChange = function(self, bNewActiveState)
  print("DeathDamageInfoViewNew:OnViewportClientActiveStatusChange() ", bNewActiveState)
  if bNewActiveState == true and self._isSettlement == true and self._bAnimFinish == false then
    self:StopAllAnimations()
    loginfo("DeathDamageInfoViewNew:StopAllAnimations 2")
    if IsHD() then
      loginfo("DeathDamageInfoViewNew:PlayAnimation 2")
      self:PlayAnimation(self.WBP_SettlementTipsFailDetail_in2_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      self:PlayAnimation(self.WBP_SettlementTipsFailDetail_in3_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
    local delayTime = 1.25
    if self._DelayPlayAnimHandle then
      Timer.CancelDelay(self._DelayPlayAnimHandle)
      self._DelayPlayAnimHandle = nil
    end
    print("DeathDamageInfoViewNew:OnViewportClientActiveStatusChange() _OnPlayAnimation2")
    self._DelayPlayAnimHandle = Timer.DelayCall(delayTime, CreateCallBack(self._OnPlayAnimation2, self))
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 183-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnInitExtraData]
DeathDamageInfoViewNew.OnInitExtraData = function(self, isSettlement)
  loginfo("DeathDamageInfoViewNew:OnInitExtraData", isSettlement)
  self._isSettlement = isSettlement
end

-- Original source @DeathDamageInfoViewNew.lua, lines 188-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnOpen]
DeathDamageInfoViewNew.OnOpen = function(self)
  loginfo("DeathDamageInfoViewNew:OnOpen")
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UISOLSettlementFailDetail)
  self:InitBtnStatus()
  self:InitResultTB()
  if self._isSettlement then
    self:_FindStep()
    self:OpenDeathInfoView()
    if IsHD() and self.WBP_CommonKeyIconBoxText then
      self.WBP_CommonKeyIconBoxText:SetVisibility(ESlateVisibility.Collapsed)
    end
    if self.wtCommonButtonClose then
      self.wtCommonButtonClose:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    if IsHD() and self.WBP_CommonKeyIconBoxText then
      self.WBP_CommonKeyIconBoxText:SetVisibility(ESlateVisibility.Visible)
    end
    if not IsHD() then
      if self.wtCommonButtonClose then
        self.wtCommonButtonClose:SetVisibility(ESlateVisibility.Visible)
      end
    elseif self.wtCommonButtonClose then
      self.wtCommonButtonClose:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if self._wtContinueBtnHD then
    self._wtContinueBtnHD:Collapsed()
  end
  local hudStateManager = UE.HUDStateManager.Get(GetWorld())
  if IsHD() and hudStateManager and hudStateManager:HasState(UE.GameHUDSate.GHS_LiveSpectate) then
    self._wtContinueBtnHD:Collapsed()
  else
    self._wtContinueBtnHD:Collapsed()
  end
  if IsHD() then
    self.wtCommonButtonV1S2:Collapsed()
    self.ContinueBW:Collapsed()
  else
    self.wtCommonButtonV1S2:Collapsed()
    if self._isSettlement == nil or not self._isSettlement then
      self.ContinueBW:Collapsed()
    end
  end
  self:RefreshDeathInfoSwitchVisibility()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 250-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshDeathInfoSwitchVisibility]
DeathDamageInfoViewNew.RefreshDeathInfoSwitchVisibility = function(self)
  local playerState = Facade.GameFlowManager:GetPlayerState()
  if isvalid(playerState) and isvalid(self.Container_DeathInfoSwitch) then
    if playerState.DeadTickNum > 1 then
      self.Container_DeathInfoSwitch:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.Container_DeathInfoSwitch:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 261-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:InitResultTB]
DeathDamageInfoViewNew.InitResultTB = function(self)
  local matchInfo = Server.SettlementServer:GetSettlementMatchInfo()
  if not matchInfo or not matchInfo.mode_info then
    return
  end
  self.bIsPrison = Server.GameModeServer:CheckMatchModeIsPrison(matchInfo.mode_info.match_mode_id)
  self._wtResultTB:SetText(self.bIsPrison and Module.Settlement.Config.Loc.EscapePrisonFailTXT or Module.Settlement.Config.Loc.EscapeFailTXT)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 272-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_SetSOLSettlementMobileFlowBtn]
DeathDamageInfoViewNew.SetSOLSettlementMobileFlowBtn = function(self)
  if not self._isSettlement or IsHD() then
    return
  end
  self:_CreateRefreshEliminationReplayBtnTimer()
  local flowBtn = self:Wnd("wtCommonButtonV1S2", DFCommonButtonOnly)
  if not flowBtn then
    return
  end
  flowBtn:RemoveEvent("OnClicked")
  if self._preStepUINavID then
    flowBtn:Visible()
    flowBtn:Event("OnClicked", self._JumpToPreStep, self)
    return
  end
  if settlementMgrIns:HasTeamMemberWatchFight() and not Module.Settlement.Field:GetCurMapIsUnload() and not Module.Settlement.Field:GetSOLEliminationReplay() then
    flowBtn:Visible()
    flowBtn:Event("OnClicked", self._OnWatchBattleBtnClicked, self)
    return
  end
  flowBtn:Collapsed()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 302-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_CreateRefreshEliminationReplayBtnTimer]
DeathDamageInfoViewNew.CreateRefreshEliminationReplayBtnTimer = function(self)
  self:_ReleaseRefreshEliminationReplayBtnTimer()
  self._refreshEliminationReplayBtnTimer = Timer:NewIns(1, 0)
  self._refreshEliminationReplayBtnTimer:AddListener(self._RefreshEliminationReplayBtnByTimer, self)
  self._refreshEliminationReplayBtnTimer:Start()
  self:_RefreshEliminationReplayBtnByTimer()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 312-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_RefreshEliminationReplayBtnByTimer]
DeathDamageInfoViewNew.RefreshEliminationReplayBtnByTimer = function(self)
  local bShow, bReady, remainTime, downloadKillCamProgress = self:_CheckSOLEliminationReplayEnabled()
  if bShow then
    self._wtEliminationReplayWB:Visible()
    if bReady then
      self:_ReleaseRefreshEliminationReplayBtnTimer()
      self._wtEliminationReplayWB:SetIsEnabledStyle(true)
      self._wtEliminationReplayWB:SetMainTitle(Module.Settlement.Config.Loc.EliminationReplay)
      return
    end
    self._wtEliminationReplayWB:SetIsEnabledStyle(false)
    if remainTime then
      self._wtEliminationReplayWB:SetMainTitle(string.format(Module.Settlement.Config.Loc.EliminationReplayWithTime, remainTime))
      return
    end
    if downloadKillCamProgress then
      self._wtEliminationReplayWB:SetMainTitle(string.format(Module.Settlement.Config.Loc.EliminationReplayWithProgress, math.round(100 * downloadKillCamProgress)))
      return
    end
    self._wtEliminationReplayWB:SetMainTitle(Module.Settlement.Config.Loc.EliminationReplay)
    return
  end
  self._wtEliminationReplayWB:Collapsed()
  self:_ReleaseRefreshEliminationReplayBtnTimer()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 345-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_ReleaseRefreshEliminationReplayBtnTimer]
DeathDamageInfoViewNew.ReleaseRefreshEliminationReplayBtnTimer = function(self)
  if not self._refreshEliminationReplayBtnTimer then
    return
  end
  self._refreshEliminationReplayBtnTimer:Release()
  self._refreshEliminationReplayBtnTimer = nil
end

-- Original source @DeathDamageInfoViewNew.lua, lines 354-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_JumpToPreStep]
DeathDamageInfoViewNew.JumpToPreStep = function(self)
  if self._preStepUINavID then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 362-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_JumpToNextStep]
DeathDamageInfoViewNew.JumpToNextStep = function(self)
  self.hasGoNextStep = true
  if not self:IsVisible() or self._bOpenEliminationReplayPop then
    return
  end
  self:_UnloadCurMap()
  if self._isSettlement and self._nextStepUINavID then
    Facade.UIManager:AsyncShowUI(self._nextStepUINavID)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 376-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_FindStep]
DeathDamageInfoViewNew.FindStep = function(self)
  self._preStepUINavID = nil
  self._nextStepUINavID = nil
  if self._isSettlement then
    self._preStepUINavID = Module.Settlement:GetGameSettlementPreUIID(UIName2ID.DeathDamageInfoViewMain)
    self._nextStepUINavID = Module.Settlement:GetGameSettlementNextUIID(UIName2ID.DeathDamageInfoViewMain)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 385-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnClose]
DeathDamageInfoViewNew.OnClose = function(self)
  loginfo("DeathDamageInfoViewNew:OnClose")
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UISOLSettlementFailDetail)
  self:RemoveAllLuaEvent()
  if self.timeHandle then
    self.timeHandle:Stop()
    self.timeHandle = nil
  end
  if not self._isSettlement then
    self._bForceRefreshOnceAfterClose = true
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 399-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnClickCloseBtn]
DeathDamageInfoViewNew.OnClickCloseBtn = function(self)
  if self._isSettlement then
    self:OnContinueBtnClicked()
  else
    self:Hide()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 408-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnClickSwitchBtn]
DeathDamageInfoViewNew.OnClickSwitchBtn = function(self)
  loginfo("DeathDamageInfoViewNew:OnClickSwitchBtn")
  local playerState = Facade.GameFlowManager:GetPlayerState()
  self._bAnimRefresh = true
  self._bRefreshDeathInfoData = true
  if isvalid(playerState) then
    if self.CurrentDeathCount > 0 then
      loginfo("DeathDamageInfoViewNew:OnClickSwitchBtn switch to first death info")
      self:InitDeathInfoData(playerState.FirstDeathDamageInfos)
    else
      loginfo("DeathDamageInfoViewNew:OnClickSwitchBtn switch to second death info")
      self:InitDeathInfoData(playerState.DeadthDamageInfos)
    end
  end
  self._bRefreshDeathInfoData = false
end

-- Original source @DeathDamageInfoViewNew.lua, lines 426-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetDeathInfoText]
DeathDamageInfoViewNew.SetDeathInfoText = function(self, deathCount)
  if not self.CurrentDeathInfoText:IsVisible() then
    return
  end
  local CurrentDeathInfoStr = ""
  if 0 < deathCount then
    CurrentDeathInfoStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_SecondDeath", ECommonTextType.InGame)
  else
    CurrentDeathInfoStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_FirstDeath", ECommonTextType.InGame)
  end
  self.CurrentDeathInfoText:SetText(CurrentDeathInfoStr)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 440-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:TryRequestFirstDeathInfoData]
DeathDamageInfoViewNew.TryRequestFirstDeathInfoData = function(self)
  loginfo("DeathDamageInfoViewNew:TryRequestFirstDeathInfoData")
  local playerState = Facade.GameFlowManager:GetPlayerState()
  if isvalid(playerState) and playerState.DeadthDamageInfos.DeathCount > 0 and playerState.FirstDeathDamageInfos.GUID == 0 then
    loginfo("DeathDamageInfoViewNew:TryRequestFirstDeathInfoData ServerRequestFirstDeathDamageInfos")
    playerState:ServerRequestFirstDeathDamageInfos()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 451-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnSpace2NextStep]
DeathDamageInfoViewNew.OnSpace2NextStep = function(self, uiNavId)
  loginfo("DeathDamageInfoViewNew:_OnSpace2NextStep")
  if self.UINavID ~= uiNavId then
    logwarning("DeathDamageInfoViewNew:_OnSpace2NextStep not self!!!")
    return
  end
  self:OnContinueBtnClicked()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 461-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnContinueBtnClicked]
DeathDamageInfoViewNew.OnContinueBtnClicked = function(self)
  self.hasGoNextStep = true
  loginfo("DeathDamageInfoViewNew:OnContinueBtnClicked")
  if not self._isSettlement then
    return
  end
  if self.timeHandle then
    self.timeHandle:Stop()
    self.timeHandle = nil
  end
  if self._wtNewContinueTextBlock then
    self._wtNewContinueTextBlock:SetText(Module.Settlement.Config.Loc.NewContinueText)
  end
  Module.Settlement.Config.Events.evtContinueClicked:Invoke()
  self:_UnloadCurMap()
  if self._isSettlement and self._nextStepUINavID then
    Facade.UIManager:AsyncShowUI(self._nextStepUINavID)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 488-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_UnloadCurMap]
DeathDamageInfoViewNew.UnloadCurMap = function(self)
  if not Module.Settlement.Field:GetCurMapIsUnload() then
    Module.Settlement.Field:SetCurMapIsUnload(true)
    SettlementLogic.UnLoadCurrentMap()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 495-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:InitDeathInfoData]
DeathDamageInfoViewNew.InitDeathInfoData = function(self, InDamageRecordViewStruct)
  print("DeathDamageInfoViewNew:InitDeathInfoData()")
  if self._isSettlement then
    loginfo("DeathDamageInfoViewNew:InitDeathInfoData, _isSettlement set, InDamageRecordViewStruct.GUID " .. tostring(InDamageRecordViewStruct.GUID))
    local CacheDamageRecordViewStruct = Module.Settlement.Field:GetDeathDamageInfo()
    if isvalid(CacheDamageRecordViewStruct) and not self._bRefreshDeathInfoData then
      InDamageRecordViewStruct = ULuautils.CopyStruct(CacheDamageRecordViewStruct)
    else
      Module.Settlement.Field:SetDeathDamageInfo(InDamageRecordViewStruct, Facade.GameFlowManager:GetPlayerUin())
    end
  elseif self.CacheDataGuid == InDamageRecordViewStruct.GUID then
    loginfo("DeathDamageInfoViewNew:InitDeathInfoData, return, InDamageRecordViewStruct.GUID " .. tostring(InDamageRecordViewStruct.GUID))
    if self._bForceRefreshOnceAfterClose then
      self:RefreshHitParts(InDamageRecordViewStruct)
      self._bForceRefreshOnceAfterClose = false
    end
    return
  end
  self.bSetStyleMap = {}
  if self._isSettlement then
    self.bPlayStartAnim = true
    self:ShowDamageDetailAnim01(InDamageRecordViewStruct)
  end
  self.CurrentDeathCount = InDamageRecordViewStruct.DeathCount
  self.CacheDataGuid = InDamageRecordViewStruct.GUID
  self:SetDeathInfoText(self.CurrentDeathCount)
  self:InitBodyWidget(InDamageRecordViewStruct)
  self:RefreshHitParts(InDamageRecordViewStruct)
  self:RefreshArmorWidget(InDamageRecordViewStruct)
  loginfo("DeathDamageInfoViewNew:InitDeathInfoData,CurrentDeathCount " .. self.CurrentDeathCount)
  self:InitDeathInfoData_Critical(InDamageRecordViewStruct)
  if self.ItemWidgetNodeList then
    for k, ItemWidgetNode in pairs(self.ItemWidgetNodeList) do
      if isvalid(self.DFVerticalBox_0) and isvalid(ItemWidgetNode) then
        self.DFVerticalBox_0:RemoveChild(ItemWidgetNode)
      end
    end
  end
  self.ItemWidgetNodeList = {}
  self:InitDeathInfoData_OtherDamage(InDamageRecordViewStruct)
  if not self._isSettlement then
    self:ShowWidgetNodeList()
  end
  if IsHD() then
    self:_EnableGamepadFeature()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 553-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_StopShowWidgetNodeListPending]
DeathDamageInfoViewNew.StopShowWidgetNodeListPending = function(self)
  if self._showItemTimerHandle then
    Timer.CancelDelay(self._showItemTimerHandle)
    self._showItemTimerHandle = nil
  end
  if self._showDeadlyTimerHandle then
    Timer.CancelDelay(self._showDeadlyTimerHandle)
    self._showDeadlyTimerHandle = nil
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 567-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:ShowWidgetNodeList]
DeathDamageInfoViewNew.ShowWidgetNodeList = function(self)
  if isinvalid(self.ItemWidgetNodeList) then
    logerror("DeathDamageInfoViewNew:ShowWidgetNodeList, isinvalid(self.ItemWidgetNodeList)")
    return
  end
  self:_StopShowWidgetNodeListPending()
  local delayTime = self.BP_ShowItemDelayTime
  if self._bAnimRefresh then
    delayTime = 0.1
  end
  self:HideWidgetNodeList()
  local count = #self.ItemWidgetNodeList
  local it = count
  if 1 <= count then
    self._showItemTimerHandle = Timer.DelayCallSomeTimes(delayTime, count, function()
      if 1 <= it and it <= #self.ItemWidgetNodeList then
        local bAttacker = self.ItemWidgetNodeList[it].bAttacker
        local WidgetNode = self.ItemWidgetNodeList[it]
        WidgetNode:SetVisibility(ESlateVisibility.Visible)
        local SpawnAnim
        if bAttacker and not self._bAnimRefresh then
          SpawnAnim = WidgetNode.WBP_SettlementUnderAttack_V2_in
        elseif bAttacker and self._bAnimRefresh then
          SpawnAnim = WidgetNode.WBP_SettlementUnderAttack_V1_refresh
        elseif not bAttacker and not self._bAnimRefresh then
          SpawnAnim = WidgetNode.WBP_SettlementUnderAttack_V1_in
        elseif not bAttacker and self._bAnimRefresh then
          SpawnAnim = WidgetNode.WBP_SettlementUnderAttack_V1_refresh
        end
        if SpawnAnim then
          self:TryPlayAnim(WidgetNode, SpawnAnim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
        end
      end
      it = it - 1
      if it == 0 then
        self._showItemTimerHandle = nil
        self._showDeadlyTimerHandle = Timer.DelayCall(delayTime, function()
          self._showDeadlyTimerHandle = nil
          self.wt_SettlementDeadly:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
          local SpawnAnim
          if self._bAnimRefresh then
            SpawnAnim = self.wt_SettlementDeadly.WBP_SettlementDeadly_refresh
          else
            SpawnAnim = self.wt_SettlementDeadly.WBP_SettlementDeadly_in
          end
          if SpawnAnim then
            self:TryPlayAnim(self.wt_SettlementDeadly, SpawnAnim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
          end
        end, self)
      end
    end, self)
  else
    self.wt_SettlementDeadly:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local SpawnAnim
    if self._bAnimRefresh then
      SpawnAnim = self.wt_SettlementDeadly.WBP_SettlementDeadly_refresh
    else
      SpawnAnim = self.wt_SettlementDeadly.WBP_SettlementDeadly_in
    end
    if SpawnAnim then
      self:TryPlayAnim(self.wt_SettlementDeadly, SpawnAnim, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 650-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetCriticalInfoItem]
DeathDamageInfoViewNew.SetCriticalInfoItem = function(self, InDamageRecordViewStruct)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 658-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnDamageInfoAction]
DeathDamageInfoViewNew.OnDamageInfoAction = function(self)
  self:Hide()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 661-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnShow]
DeathDamageInfoViewNew.OnShow = function(self)
  loginfo("DeathDamageInfoViewNew:OnShow")
  if self._isSettlement then
    self:_FindStep()
  end
  Module.Settlement.Config.Events.evtChangeSettlementUI:Invoke(self.UINavID)
  Module.Guide:SendMsg(EGuideMsgSig.DeathDamageInfoViewOnShow, self._isSettlement)
  if IsHD() then
    self:_EnableGamepadFeature()
  end
  if IsHD() then
    self:ObserveInputTypeChange(true)
  end
  self:_SetSOLSettlementPcFlowBtn()
  self:_SetSOLSettlementMobileFlowBtn()
  self:RefreshDeathInfoSwitchVisibility()
  self:TryRequestFirstDeathInfoData()
  if self.hasGoNextStep == true and self._isSettlement == true then
    self:StopAllAnimations()
    loginfo("DeathDamageInfoViewNew:StopAllAnimations 1")
    local bPlayAnimSuccess = false
    if IsHD() then
      bPlayAnimSuccess = self:TryPlayAnim(self, self.WBP_SettlementTipsFailDetail_in2_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      loginfo("DeathDamageInfoViewNew:WBP_SettlementTipsFailDetail_in2_start ", bPlayAnimSuccess)
    else
      bPlayAnimSuccess = self:TryPlayAnim(self, self.WBP_SettlementTipsFailDetail_in3_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
      loginfo("DeathDamageInfoViewNew:WBP_SettlementTipsFailDetail_in2_start ", bPlayAnimSuccess)
    end
    local delayTime = 1.25
    if self._DelayPlayAnimHandle then
      Timer.CancelDelay(self._DelayPlayAnimHandle)
      self._DelayPlayAnimHandle = nil
    end
    print("DeathDamageInfoViewNew:OnShow() _OnPlayAnimation2")
    self._DelayPlayAnimHandle = Timer.DelayCall(delayTime, CreateCallBack(self._OnPlayAnimation2, self))
    self.hasGoNextStep = false
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 725-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_SetSOLSettlementPcFlowBtn]
DeathDamageInfoViewNew.SetSOLSettlementPcFlowBtn = function(self)
  if not self._isSettlement or not IsHD() then
    return
  end
  loginfo("DeathDamageInfoViewNew:_SetSOLSettlementPcFlowBtn()")
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  local summaryList = {}
  local bShow, bReady, remainTime, downloadKillCamProgress = self:_CheckSOLEliminationReplayEnabled()
  if self._nextStepUINavID then
    table.insert(summaryList, {
      actionName = "SOLSettlementNext",
      func = CreateCallBack(self._JumpToNextStep, self)
    })
  end
  if bShow then
    table.insert(summaryList, {
      actionName = "EliminationReplay",
      func = CreateCallBack(self._OnPcEliminationReplayBtnClicked, self)
    })
  end
  if Module.Guide:IsNeedHeroSkillAgainstEntry() then
    if not IsHD() then
      self._wtSkillTutorial:Visible()
    end
    table.insert(summaryList, {
      actionName = "SkillTutorial",
      func = CreateCallBack(self._OnSkillTutorialBtnClicked, self)
    })
  end
  if self._wtBtnReport:IsVisible() then
    table.insert(summaryList, {
      actionName = "Settlement_Report",
      func = CreateCallBack(self._OnReportBtnClick, self)
    })
  end
  if settlementMgrIns:HasTeamMemberWatchFight() and not Module.Settlement.Field:GetCurMapIsUnload() and not Module.Settlement.Field:GetSOLEliminationReplay() then
    loginfo("DeathDamageInfoViewNew:_SetSOLSettlementPcFlowBtn()  1")
    table.insert(summaryList, {
      actionName = "SOLSettlementWatchBattle",
      func = CreateCallBack(self._OnWatchBattleBtnClicked, self)
    })
  else
    loginfo("DeathDamageInfoViewNew:_SetSOLSettlementPcFlowBtn()  2")
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 769-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnWatchBattleBtnClicked]
DeathDamageInfoViewNew.OnWatchBattleBtnClicked = function(self)
  if not self:IsVisible() or self._bOpenEliminationReplayPop then
    return
  end
  if settlementMgrIns:HasTeamMemberWatchFight() then
    if IsHD() then
      self:_DisableGamepadFeature()
      Module.CommonBar:SetBottomBarTempInputSummaryList({}, true, true)
    end
    SettlementLogic._SettlementEnterSpectateMode()
  else
    self:_SetSOLSettlementPcFlowBtn()
    self:_SetSOLSettlementMobileFlowBtn()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 789-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnHideBegin]
DeathDamageInfoViewNew.OnHideBegin = function(self)
  loginfo("DeathDamageInfoViewNew OnHide")
  self:_OnHideQuestionTips()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 793-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnHide]
DeathDamageInfoViewNew.OnHide = function(self)
  loginfo("DeathDamageInfoViewNew OnHide")
  self:_ReleaseRefreshEliminationReplayBtnTimer()
  if IsHD() then
    self:_DisableGamepadFeature()
  end
  if IsHD() then
    self:ObserveInputTypeChange(false)
  end
  if self.closeActionHandle then
    self:RemoveInputActionBinding(self.closeActionHandle)
    self.closeActionHandle = nil
  end
  if self._isSettlement then
    if self.timeHandle and not self._bIsFinalSettlementPanel then
      self.timeHandle:Stop()
      self.timeHandle = nil
      if IsHD() then
        self._wtNewContinueTextBlock:SetText(Module.Settlement.Config.Loc.NewContinueText)
      end
    end
    if self._DelayPlayAnimHandle then
      Timer.CancelDelay(self._DelayPlayAnimHandle)
      self._DelayPlayAnimHandle = nil
    end
    if self.playAnimTimerHandle then
      FLuaTimerHelper.ClearTimer(self.playAnimTimerHandle)
      self.playAnimTimerHandle = nil
    end
  end
  self:_OnHideQuestionTips()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 838-879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshHitParts]
DeathDamageInfoViewNew.RefreshHitParts = function(self, InDamageRecordViewStruct)
  local playerUin = self:GetPlayerUin()
  for key, value in pairs(self._healthPartWidgetMap) do
    value:Hide()
  end
  if InDamageRecordViewStruct == nil or InDamageRecordViewStruct.RecordViewItems == nil or InDamageRecordViewStruct.RecordViewItems:Num() == 0 then
    return
  end
  self.bSetStyleMap = {}
  for i, viewItem in pairs(InDamageRecordViewStruct.RecordViewItems) do
    local bLastDamageTag = i == 0
    local ViewItemCopyStruct = ULuautils.CopyStruct(viewItem)
    for j, part in pairs(ViewItemCopyStruct.CharacterParts) do
      if ViewItemCopyStruct.MakerInstigatorUin ~= playerUin and self._healthPartWidgetMap[part] then
        self._healthPartWidgetMap[part]:Show()
        self:SetHitPartStyleV2(part, bLastDamageTag)
      end
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 881-894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetHitPartStyle]
DeathDamageInfoViewNew.SetHitPartStyle = function(self, DamageItem, bLastDamageTag)
  local part = DamageItem.CharacterPart
  self._healthPartWidgetMap[part]:SetStyle(bLastDamageTag)
  if self.bSetStyleMap[part] == nil and part ~= ECharacterPart.None then
    if table.contains(self.ProtectPart, part) then
      self._healthPartWidgetMap[part]:SetProtected(true)
    else
      self._healthPartWidgetMap[part]:SetProtected(false)
    end
    self.bSetStyleMap[part] = true
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 896-919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetHitPartStyleV2]
DeathDamageInfoViewNew.SetHitPartStyleV2 = function(self, part, bLastDamageTag)
  if self._isSettlement and self._healthPartWidgetMap[part] then
    self._healthPartWidgetMap[part]:SetStyle(bLastDamageTag)
  end
  if self.bSetStyleMap[part] == nil and part ~= ECharacterPart.None and self._healthPartWidgetMap[part] then
    if not self._isSettlement and self._healthPartWidgetMap[part] then
      self._healthPartWidgetMap[part]:SetStyle(bLastDamageTag)
    end
    if table.contains(self.ProtectPart, part) then
      self._healthPartWidgetMap[part]:SetProtected(true)
    else
      self._healthPartWidgetMap[part]:SetProtected(false)
    end
    self.bSetStyleMap[part] = true
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 921-957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:InitBodyWidget]
DeathDamageInfoViewNew.InitBodyWidget = function(self, InDamageRecordViewStruct)
  local HelmetInfo = ItemConfigTool.GetHelmetArmorFunctionById(InDamageRecordViewStruct.HelmetItemId)
  local ArmorInfo = ItemConfigTool.GetBodyArmorFunctionById(InDamageRecordViewStruct.ArmorItemId)
  if ArmorInfo and ArmorInfo.ItemId ~= 0 then
    local protectName = string.lower(ArmorInfo.ProtectionPart)
    self._wtProtection_Thorax:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local ProtectPart = {}
    local index = 0
    if protectName == "light" then
      index = 0
      table.insert(ProtectPart, ECharacterPart.Thorax)
    elseif protectName == "mid" then
      index = 1
      table.insert(ProtectPart, ECharacterPart.Thorax)
      table.insert(ProtectPart, ECharacterPart.Abdomen)
    elseif protectName == "heavy" then
      index = 2
      table.insert(ProtectPart, ECharacterPart.Thorax)
      table.insert(ProtectPart, ECharacterPart.Abdomen)
      table.insert(ProtectPart, ECharacterPart.LeftArm)
      table.insert(ProtectPart, ECharacterPart.RightArm)
    end
    self.ProtectPart = ProtectPart
    local path = FLuaHelper.SoftObjectPtrToString(self.BPArmorImages:Get(index))
    self._wtProtection_Thorax:AsyncSetImagePath(path, true)
  else
    self._wtProtection_Thorax:SetVisibility(ESlateVisibility.Collapsed)
  end
  if HelmetInfo and HelmetInfo.ItemId ~= 0 then
    table.insert(self.ProtectPart, ECharacterPart.Head)
    self._wtProtection_Head:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtProtection_Head:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 959-1036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshArmorWidget]
DeathDamageInfoViewNew.RefreshArmorWidget = function(self, InDamageRecordViewStruct)
  if InDamageRecordViewStruct.HelmetItemId ~= 0 then
    local HelmetArmorHealth = InDamageRecordViewStruct.HelmetArmorHealth
    local HelmetArmorHealthMax = InDamageRecordViewStruct.HelmetArmorHealthMax
    local SrcHelmetArmorHealthMax = InDamageRecordViewStruct.SrcHelmetArmorHealthMax
    local HelmetArmorAfterDamage = HelmetArmorHealth
    self.WBP_SettlementArmorStatus_1:SetValueText(MathUtil.GetNumPrecisionOne(HelmetArmorAfterDamage))
    self.WBP_SettlementArmorStatus_1:SetPercent(HelmetArmorAfterDamage / (HelmetArmorHealthMax + 1.0E-6))
    if 0 < HelmetArmorAfterDamage then
      self.WBP_SettlementArmorStatus_1:SetType(0)
    else
      self.WBP_SettlementArmorStatus_1:SetType(1)
    end
  else
    self.WBP_SettlementArmorStatus_1:SetValueText(0)
    self.WBP_SettlementArmorStatus_1:SetPercent(0)
    self.WBP_SettlementArmorStatus_1:SetType(2)
  end
  if InDamageRecordViewStruct.ArmorItemId ~= 0 then
    local ArmorHealth = InDamageRecordViewStruct.ArmorHealth
    local ArmorHealthMax = InDamageRecordViewStruct.ArmorHealthMax
    local SrcArmorHealthMax = InDamageRecordViewStruct.SrcArmorHealthMax
    local BodyArmorAfterDamage = ArmorHealth
    self.WBP_SettlementArmorStatus:SetValueText(MathUtil.GetNumPrecisionOne(BodyArmorAfterDamage))
    self.WBP_SettlementArmorStatus:SetPercent(BodyArmorAfterDamage / (ArmorHealthMax + 1.0E-6))
    if 0 < BodyArmorAfterDamage then
      self.WBP_SettlementArmorStatus:SetType(0)
    else
      self.WBP_SettlementArmorStatus:SetType(1)
    end
  else
    self.WBP_SettlementArmorStatus:SetValueText(0)
    self.WBP_SettlementArmorStatus:SetPercent(0)
    self.WBP_SettlementArmorStatus:SetType(2)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1038-1058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:InitBtnStatus]
DeathDamageInfoViewNew.InitBtnStatus = function(self)
  if IsHD() then
    self._wtNewContinueTextBlock:SetText(Module.Settlement.Config.Loc.NewContinueText)
  elseif self._isSettlement then
    self._wtContinueBtn:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtContinueBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1060-1073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:ChangeBtnStatusHD]
DeathDamageInfoViewNew.ChangeBtnStatusHD = function(self)
  local remainTime = self._kickEndTime - TimeUtil.GetCurrentTime()
  if IsHD() then
    if self._isSettlement then
      self._wtNewContinueTextBlock:SetText(string.format(Module.Settlement.Config.Loc.NewContinueTextWithTime, remainTime))
    else
      self._wtNewContinueTextBlock:SetText(string.format(Module.Settlement.Config.Loc.CloseText))
    end
  end
  if TimeUtil.GetCurrentTime() >= self._kickEndTime then
    self:OnContinueBtnClicked()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1077-1114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:ShowDamageDetailAnim01]
DeathDamageInfoViewNew.ShowDamageDetailAnim01 = function(self, InDamageRecordViewStruct)
  print("DeathDamageInfoViewNew:ShowDamageDetailAnim01()")
  if IsHD() then
    self:TryPlayAnim(self, self.WBP_SettlementTipsFailDetail_in2_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:TryPlayAnim(self, self.WBP_SettlementTipsFailDetail_in3_start, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SOL_Settlement_FailDetail_Popup)
  self.PendingPlayAnimDamages = {}
  local playerUin = self:GetPlayerUin()
  for key, value in pairs(InDamageRecordViewStruct.RecordViewItems) do
    if value.TakerUin == playerUin and value.CharacterPart ~= ECharacterPart.None then
      table.insert(self.PendingPlayAnimDamages, value)
    end
  end
  self.CriticalParts = {}
  local CriticalDamageItem = self.PendingPlayAnimDamages[1]
  local CriticalViewItemCopyStruct = ULuautils.CopyStruct(CriticalDamageItem)
  if CriticalViewItemCopyStruct then
    for i, part in pairs(CriticalViewItemCopyStruct.CharacterParts) do
      table.insert(self.CriticalParts, part)
    end
  end
  self.PlayAnimIndex = #self.PendingPlayAnimDamages
  if 1 <= self.PlayAnimIndex then
    Timer.DelayCall(0.1, function()
      self.playAnimTimerHandle = FLuaTimerHelper.SetTimer(self.OnPlayDamageDetailAnim, self)
      FLuaTimerHelper.SetRate(self.playAnimTimerHandle, 0.1)
      FLuaTimerHelper.SetNum(self.playAnimTimerHandle, #self.PendingPlayAnimDamages)
    end)
  else
    self:OnPlayDamageDetailAnim()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1116-1211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnPlayDamageDetailAnim]
DeathDamageInfoViewNew.OnPlayDamageDetailAnim = function(self)
  print("DeathDamageInfoViewNew:OnPlayDamageDetailAnim()")
  if hasdestroy(self) then
    return
  end
  if self.PendingPlayAnimDamages[self.PlayAnimIndex] and isvalid(self.PendingPlayAnimDamages[self.PlayAnimIndex]) then
    local DamageItem = self.PendingPlayAnimDamages[self.PlayAnimIndex]
    local bLastDamageTag = self.PlayAnimIndex <= 1
    local ViewItemCopyStruct = ULuautils.CopyStruct(DamageItem)
    for i, part in pairs(ViewItemCopyStruct.CharacterParts) do
      self.hasShowWidgetAnimMap[part] = true
      if ViewItemCopyStruct.MakerInstigatorUin ~= playerUin and self._healthPartWidgetMap[part] then
        local widget = self._healthPartWidgetMap[part]
        if widget then
          widget:Show()
          widget:StopAllAnimations()
          self:SetHitPartStyleV2(part, bLastDamageTag)
          if self.PlayAnimIndex == 1 then
            self:TryPlayAnim(widget, widget.lethal, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
          else
            self:TryPlayAnim(widget, widget.wounded, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
          end
          Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SOL_Settlement_FailDetail_InjuryTip)
        end
      end
    end
    if self.PlayAnimIndex > 1 then
      local bIsCriticalPart = false
      for i, part in pairs(self.CriticalParts) do
        if part == DamageItem.CharacterPart then
          bIsCriticalPart = true
          break
        end
      end
      if not bIsCriticalPart and self.hasShowWidgetAnimMap[DamageItem.CharacterPart] == false then
        self.hasShowWidgetAnimMap[DamageItem.CharacterPart] = true
        local widget = self._healthPartWidgetMap[DamageItem.CharacterPart]
        if widget then
          widget:Show()
          widget:StopAllAnimations()
          self:TryPlayAnim(widget, widget.wounded, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
          Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SOL_Settlement_FailDetail_InjuryTip)
        end
      end
    end
    self.PlayAnimIndex = self.PlayAnimIndex - 1
  end
  if self.PlayAnimIndex < 1 then
    if self.playAnimTimerHandle then
      FLuaTimerHelper.ClearTimer(self.playAnimTimerHandle)
      self.playAnimTimerHandle = nil
    end
    if self._DelayPlayAnimHandle then
      Timer.CancelDelay(self._DelayPlayAnimHandle)
      self._DelayPlayAnimHandle = nil
    end
    print("DeathDamageInfoViewNew:OnPlayDamageDetailAnim() _OnPlayAnimation2")
    self._DelayPlayAnimHandle = Timer.DelayCall(1.8, CreateCallBack(self._OnPlayAnimation2, self))
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1213-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnPlayAnimation2]
DeathDamageInfoViewNew.OnPlayAnimation2 = function(self)
  print("DeathDamageInfoViewNew:_OnPlayAnimation2()")
  self._DelayPlayAnimHandle = nil
  self:HideWidgetNodeList()
  if IsHD() then
    self:PlayAnimation(self.WBP_SettlementTipsFailDetail_in2, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:PlayAnimation(self.WBP_SettlementTipsFailDetail_in3, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SOL_Settlement_FailDetail_Info)
  if self._isSettlement and self._wtNavGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1239-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnAnimFinished]
DeathDamageInfoViewNew.OnAnimFinished = function(self, anim)
  print("DeathDamageInfoViewNew:OnAnimFinished() ", anim)
  if self:IsValid() and (anim == self.WBP_SettlementTipsFailDetail_in2 or anim == self.WBP_SettlementTipsFailDetail_in3) and self._isSettlement then
    self:ShowWidgetNodeList()
    self.hasGoNextStep = false
    self._bAnimFinish = true
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1252-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:HideWidgetNodeList]
DeathDamageInfoViewNew.HideWidgetNodeList = function(self)
  print("DeathDamageInfoViewNew:HideWidgetNodeList")
  self.wt_SettlementDeadly:SetVisibility(ESlateVisibility.Collapsed)
  if #self.ItemWidgetNodeList >= 1 then
    for i = 1, #self.ItemWidgetNodeList do
      local WidgetNode = self.ItemWidgetNodeList[i]
      if isvalid(WidgetNode) then
        WidgetNode:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1267-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:Ctor_Critical]
DeathDamageInfoViewNew.Ctor_Critical = function(self)
  print("DeathDamageInfoViewNew:Ctor_Critical()")
  self.wt_SettlementDeadly = self:Wnd("WBP_SettlementDeadly", UIWidgetBase)
  self.wt_SettlementDeadly:SetVisibility(ESlateVisibility.Collapsed)
  self.wtKillerNameTxt = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("KillerNameTxt", UITextBlock)
  self._wtItemIcon = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("WBP_SlotCompIconImage", UIWidgetBase):Wnd("wtMainIcon", UIImage)
  self._wtHeroIcon = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("wtHeroIcon", UIImage)
  self._wtExpertIcon = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("wtExpertIcon", UIImage)
  if IsConsole() then
    self._wtKillerPlatformIcon = self.wt_SettlementDeadly:Wnd("wtPlatformIcon", UIImage)
    self._wtKillerPlatformIcon:Collapsed()
  end
  self.CharacterDamagePartsName = {}
  self.CharacterDamagePartsName[ECharacterDamagePartsName.Leg] = "CharacterDamageParts_Leg"
  self.CharacterDamagePartsName[ECharacterDamagePartsName.LegUpper] = "CharacterDamageParts_LegUpper"
  self.CharacterDamagePartsName[ECharacterDamagePartsName.Arm] = "CharacterDamageParts_Arm"
  self.CharacterDamagePartsName[ECharacterDamagePartsName.ArmUpper] = "CharacterDamageParts_ArmUpper"
  self.CharacterDamagePartsName[ECharacterDamagePartsName.Head] = "CharacterDamageParts_Head"
  self.CharacterDamagePartsName[ECharacterDamagePartsName.Thorx] = "CharacterDamageParts_Thorx"
  self.CharacterDamagePartsName[ECharacterDamagePartsName.ThorxUpper] = "CharacterDamageParts_ThorxUpper"
  self._wtBtnReport = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("ReportBtn", DFCommonButtonOnly)
  self._wtBtnReport:Event("OnClicked", self._OnReportBtnClick, self)
  self._wt_SettlementDetailHealth_Critical = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("WBP_SettlementDetailHealth_1", UIWidgetBase)
  self.wtDamageTxt = self._wt_SettlementDetailHealth_Critical.DamageTxt
  self.wtHelmetArmorDamageTxt = self._wt_SettlementDetailHealth_Critical.DamageTxt_1
  self.wtBodyArmorDamageTxt = self._wt_SettlementDetailHealth_Critical.DamageTxt_2
  self.wtHelmetArmorDamageTxtContainer = self._wt_SettlementDetailHealth_Critical.DFHorizontalBox_1
  self.wtBodyArmorDamageTxtContainer = self._wt_SettlementDetailHealth_Critical.DFHorizontalBox
  self.wtPartImgs = {}
  self.wtPartImgs[CharacterPart.Head] = self._wt_SettlementDetailHealth_Critical.HeadImg
  self.wtPartImgs[CharacterPart.Thorax] = self._wt_SettlementDetailHealth_Critical.ThroaxImg
  self.wtPartImgs[CharacterPart.Abdomen] = self._wt_SettlementDetailHealth_Critical.AbdomenImg
  self.wtPartImgs[CharacterPart.LeftArm] = self._wt_SettlementDetailHealth_Critical.LeftArmImg
  self.wtPartImgs[CharacterPart.RightArm] = self._wt_SettlementDetailHealth_Critical.RightArmImg
  self.wtPartImgs[CharacterPart.LeftLeg] = self._wt_SettlementDetailHealth_Critical.LeftLegImg
  self.wtPartImgs[CharacterPart.RightLeg] = self._wt_SettlementDetailHealth_Critical.RightLegImg
  self._wt_WeaponAndBulletNameTxt = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("SecondLineTxt", UITextBlock)
  self.AttackStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AttackStr01", ECommonTextType.InGame)
  self.wtThirdLineTxt_Critical = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("ThirdLineTxt", UITextBlock)
  self.wtFourthLineTxt = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("FourthLineTxt", UITextBlock)
  self.wtPlayerIdContent = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("wtPlayerIdContent", UIWidgetBase)
  self.wtPlayerId = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("wtPlayerId", UITextBlock)
  self.wtCopyBtn = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("DFButton_55", UIButton)
  self.wtCopyBtn:Event("OnClicked", self.OnCopyBtnClicked, self)
  self._wtWBP_ButtonQuestion = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("CanvasQuestion", UIWidgetBase)
  self._wtTipsAnchor_Question = UIUtil.WndTipsAnchor(self._wtWBP_ButtonQuestion, "wtDFTipsAnchor", self._OnShowQuestionTips, self._OnHideQuestionTips, self)
  self._bShowQuestionTip = false
  self.wtAccidentTxt = self:Wnd("WBP_SettlementDeadly", UIWidgetBase):Wnd("AccidentTxt", UITextBlock)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1348-1355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnChangeQuestionTips]
DeathDamageInfoViewNew.OnChangeQuestionTips = function(self)
  if not self._bShowQuestionTip then
    self:_OnShowQuestionTips()
  else
    self:_OnHideQuestionTips()
  end
  self._bShowQuestionTip = not self._bShowQuestionTip
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1357-1369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnShowQuestionTips]
DeathDamageInfoViewNew.OnShowQuestionTips = function(self)
  local ShowTipTxt = self.ExtendMsgTipTxt
  if ShowTipTxt == nil then
    ShowTipTxt = ""
  end
  if ShowTipTxt ~= nil then
    self._hQuestionTips = Module.CommonTips:ShowAssembledTips({
      {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {textContent = ShowTipTxt}
      }
    }, self._wtTipsAnchor_Question)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1371-1376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnHideQuestionTips]
DeathDamageInfoViewNew.OnHideQuestionTips = function(self)
  if self._hQuestionTips then
    Module.CommonTips:RemoveAssembledTips(self._hQuestionTips, self._wtTipsAnchor_Question)
    self._hQuestionTips = nil
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1378-1492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:InitDeathInfoData_Critical]
DeathDamageInfoViewNew.InitDeathInfoData_Critical = function(self, InDamageRecordViewStruct)
  if InDamageRecordViewStruct.RecordViewItems:Num() == 0 then
    return
  end
  self.LastDamageRecordItem = InDamageRecordViewStruct.RecordViewItems:Get(0)
  self.LastDamageRecordItem = ULuautils.CopyStruct(self.LastDamageRecordItem)
  local playerUin = self:GetPlayerUin()
  self.ExtendMsgTipTxt = nil
  if self.LastDamageRecordItem.MakerInstigatorUin == 0 then
    self.wt_SettlementDeadly:SetType(1)
  else
    self.wt_SettlementDeadly:SetType(0)
    loginfo("DeathDamageInfoViewNew:InitDeathInfoData_Critical,", "MakerHeroId:", self.LastDamageRecordItem.MakerHeroId, "MakerPlayerName:", self.LastDamageRecordItem.MakerInstigatorPlayerNameTEXT)
    if self.LastDamageRecordItem.MakerHeroId ~= 0 then
      HeroHelperTool.SetHeroIcon(self._wtHeroIcon, self.LastDamageRecordItem.MakerHeroId, false)
      local expertIcon = HeroHelperTool.GetHeroExpertIcon(self.LastDamageRecordItem.MakerHeroId)
      self._wtExpertIcon:AsyncSetImagePath(expertIcon, false)
      self._wtExpertIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      local aiPoolName = self.LastDamageRecordItem.MakerInstigatorPoolName
      local aiIconSoftObjectPath = UDFMAINameManager.GetHalfBodyImageByAIPoolName(aiPoolName)
      loginfo("DeathDamageInfoViewNew:InitDeathInfoData_Critical, AI IconPath:", aiIconSoftObjectPath)
      if isvalid(aiIconSoftObjectPath) and aiIconSoftObjectPath ~= FSoftObjectPath() then
        loginfo("DeathDamageInfoViewNew:InitDeathInfoData_Critical, AI IconPath exists")
        self._wtHeroIcon:AsyncSetImageBySoftObjectPath(aiIconSoftObjectPath, true, true)
      else
        loginfo("DeathDamageInfoViewNew:InitDeathInfoData_Critical, AI IconPath invalid")
        self._wtHeroIcon:Collapsed()
      end
      self._wtExpertIcon:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if self.LastDamageRecordItem.MakerInstigatorUin ~= 0 and playerUin ~= self.LastDamageRecordItem.MakerInstigatorUin and not self.LastDamageRecordItem.MakerIsRobotAI then
    self._wtBtnReport:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtBtnReport:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self.LastDamageRecordItem.MakerInstigatorUin ~= 0 then
    self.wtKillerNameTxt:SetText(self.LastDamageRecordItem.MakerInstigatorPlayerNameTEXT)
    self.wtKillerNameTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    if IsConsole() then
      local bCrossPlay = not Server.RoleInfoServer:IsCrossPlayDisabled()
      local IsAILabAI = self.LastDamageRecordItem.MakerIsAILabAI
      if bCrossPlay then
        self:_RequestAndSetKillerPlatform(self.LastDamageRecordItem.MakerInstigatorUin, IsAILabAI)
      end
    end
  else
    self.wtKillerNameTxt:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self.LastDamageRecordItem.SkillId ~= 0 then
    self:RefreshWithSkill(self.LastDamageRecordItem)
  elseif self.LastDamageRecordItem.WeaponId ~= 0 and self.LastDamageRecordItem.BuffId == 0 then
    self:RefreshWithWeapon(self.LastDamageRecordItem, InDamageRecordViewStruct.LastDamageModularWeaponInfo)
  elseif self.LastDamageRecordItem then
    self:RefreshWithOthers(self.LastDamageRecordItem)
  end
  self:SetUIDInfo(self.LastDamageRecordItem)
  self:SetArmorInfo_Critical(self.LastDamageRecordItem, self.LastDamageRecordItem.bAttacker)
  self:SetPenetrationInfo(self.LastDamageRecordItem, self.LastDamageRecordItem.bAttacker)
  self:SetDamage(self.LastDamageRecordItem)
  self:SetDamageBodyPart(self.LastDamageRecordItem)
  if (self.ExtendMsgTipTxt == nil or self.ExtendMsgTipTxt == "") and self.LastDamageRecordItem.AttackerValueId ~= 0 then
    local AttackValueData = UAttackerValueDataManager:Get():GetRow(self.LastDamageRecordItem.AttackerValueId)
    if AttackValueData then
      self.ExtendMsgTipTxt = AttackValueData.DisplayName
      if AttackValueData.DisplayName == "" then
        logwarning("DeathDamageInfoViewNew:InitDeathInfoData_Critical, [DisplayName] config empty, AttackerValueId:", self.LastDamageRecordItem.AttackerValueId)
      end
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1495-1525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_RequestAndSetKillerPlatform]
DeathDamageInfoViewNew.RequestAndSetKillerPlatform = function(self, playerId, bIsAI)
  if IsConsole() then
    local req = pb.CSAccountGetPlayerProfileReq:New()
    req.player_id = playerId
    req.client_flag = 0
    req:Request(function(res)
      if not self:IsValid() then
        return
      end
      local platIconPath = Module.Friend:GetPlatformIconPath(res.plat_id)
      if not platIconPath and bIsAI then
        if Server.MatchServer:GetClientGroup() == 1 then
          platIconPath = Module.Friend:GetPlatformIconPath(PlatIDType.Plat_PC)
        else
          platIconPath = Module.Friend:GetGamepadIconPath()
        end
      end
      if platIconPath then
        self._wtKillerPlatformIcon:AsyncSetImagePath(platIconPath, false)
        self._wtKillerPlatformIcon:SelfHitTestInvisible()
      else
        self._wtKillerPlatformIcon:Collapsed()
      end
      if not Server.AccountServer:IsCrossPlat() then
        self._wtKillerPlatformIcon:Collapsed()
      end
    end, {bEnableHighFrequency = true})
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1528-1533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:GetDamagePartsText]
DeathDamageInfoViewNew.GetDamagePartsText = function(self, CharacterDamagePartsName)
  if self.CharacterDamagePartsName[CharacterDamagePartsName] ~= nil then
    return LocalizeTool.GetCommonText(self.CharacterDamagePartsName[CharacterDamagePartsName], ECommonTextType.InGame)
  end
  return "ErrorPart"
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1535-1598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshWithWeapon]
DeathDamageInfoViewNew.RefreshWithWeapon = function(self, ViewItemData, ModularWeaponInfo)
  local subType = ItemHelperTool.GetSubTypeById(ViewItemData.WeaponId)
  local bMeleeOrEmptyHand = false
  if subType == ItemConfig.EWeaponItemType.EmptyHand then
    bMeleeOrEmptyHand = true
    self:RefreshWithWeaponCommonInfo_EmptyHand(ViewItemData, ModularWeaponInfo)
  elseif subType == ItemConfig.EWeaponItemType.Melee then
    bMeleeOrEmptyHand = true
    self:RefreshWithWeaponCommonInfo_Melee(ViewItemData, ModularWeaponInfo)
  else
    self:RefreshWithWeaponCommonInfo(ViewItemData, ModularWeaponInfo)
  end
  local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
  if AttackValueData.DamageType == EDamageSystemDamageType.Point then
    if ViewItemData.ArmorItemId ~= 0 and 0 >= ViewItemData.ArmorHealth then
      local MsgTxt = LocalizeTool.GetCommonText("DeathDamageInfoDetail_ArmorHealthEmpty", ECommonTextType.InGame)
      self.ExtendMsgTipTxt = MsgTxt
    elseif ViewItemData.ArmorItemId ~= 0 and 0 < ViewItemData.ArmorDamage and not bMeleeOrEmptyHand then
      local MsgTxt = LocalizeTool.GetCommonText("DeathDamageInfoDetail_AmmoPentrate", ECommonTextType.InGame)
      self.ExtendMsgTipTxt = MsgTxt
    elseif ViewItemData.ArmorItemId ~= 0 and 0 < ViewItemData.ArmorDamage and bMeleeOrEmptyHand then
      local MsgTxt = LocalizeTool.GetCommonText("DeathDamageInfoDetail_MeleePentrate_Text", ECommonTextType.InGame)
      self.ExtendMsgTipTxt = MsgTxt
    elseif ViewItemData.ArmorItemId == 0 then
      local MsgTxt = LocalizeTool.GetCommonText("DeathDamageInfoDetail_NoArmorInfo", ECommonTextType.InGame)
      local PartNameStr = self:GetDamagePartsText(ViewItemData.DamagePart)
      local SecondLineTxt = StringUtil.PluralTextFormat(MsgTxt, {PartsName = PartNameStr})
      self.ExtendMsgTipTxt = SecondLineTxt
    end
  elseif ViewItemData.AttackerValueId ~= 0 then
    local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
    self.ExtendMsgTipTxt = AttackValueData.DisplayName
  end
  if ViewItemData.MakerIsAILabAI or subType == ItemConfig.EWeaponItemType.Melee or subType == ItemConfig.EWeaponItemType.EmptyHand or ViewItemData.WeaponId <= 0 then
  else
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1599-1635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshWithWeaponCommonInfo]
DeathDamageInfoViewNew.RefreshWithWeaponCommonInfo = function(self, ViewItemData, ModularWeaponInfo)
  local IconPath = UAttackerValueDataManager:Get():GetDeathDetailIconPath(ViewItemData.AttackerValueId)
  loginfo("DeathDamageInfoViewNew:RefreshWithWeaponCommonInfo, AttackerValueId:", ViewItemData.AttackerValueId, "WeaponId:", ViewItemData.WeaponId, "IconPath:", IconPath)
  if IconPath ~= FSoftObjectPath() then
    self._wtItemIcon:AsyncSetImageBySoftObjectPath(IconPath, true, true)
  elseif ViewItemData.WeaponId ~= 0 then
    self.ModularDesc = UAssembleWeaponDataLibrary.GetWeaponDescFromModularInfo(ModularWeaponInfo)
    RuntimeIconTool.SetIconByDesc(self.ModularDesc, self._wtItemIcon, true)
  end
  local WeaponName = ItemConfigTool.GetItemName(ViewItemData.WeaponId)
  local BulletName = ""
  if ViewItemData.AmmoId ~= 0 then
    local AmmoName = ItemConfigTool.GetItemName(ViewItemData.AmmoId)
    BulletName = AmmoName
  else
    BulletName = string.format(Module.Settlement.Config.Loc.DeathDamageInfoView_Bullet, ViewItemData.AttackerLevel)
  end
  if BulletName ~= "" then
    WeaponName = WeaponName .. " | " .. BulletName
  end
  self._wt_WeaponAndBulletNameTxt:SetText(self.AttackStr .. WeaponName)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1636-1661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshWithWeaponCommonInfo_Melee]
DeathDamageInfoViewNew.RefreshWithWeaponCommonInfo_Melee = function(self, ViewItemData, ModularWeaponInfo)
  local WeaponName = ""
  local IconPath = UAttackerValueDataManager:Get():GetDeathDetailIconPath(ViewItemData.AttackerValueId)
  loginfo("DeathDamageInfoViewNew:RefreshWithWeaponCommonInfo_Melee, AttackerValueId:", ViewItemData.AttackerValueId, "WeaponId:", ViewItemData.WeaponId, "IconPath:", IconPath)
  if IconPath ~= FSoftObjectPath() then
    self._wtItemIcon:AsyncSetImageBySoftObjectPath(IconPath, true, true)
    local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
    WeaponName = AttackValueData.DisplayName
  elseif ViewItemData.WeaponId ~= 0 then
    self.ModularDesc = UAssembleWeaponDataLibrary.GetWeaponDescFromModularInfo(ModularWeaponInfo)
    RuntimeIconTool.SetIconByDesc(self.ModularDesc, self._wtItemIcon, true)
    WeaponName = ItemConfigTool.GetItemName(ViewItemData.WeaponId)
  end
  self._wt_WeaponAndBulletNameTxt:SetText(self.AttackStr .. WeaponName)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1662-1680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshWithWeaponCommonInfo_EmptyHand]
DeathDamageInfoViewNew.RefreshWithWeaponCommonInfo_EmptyHand = function(self, ViewItemData, ModularWeaponInfo)
  if ViewItemData.AttackerValueId ~= 0 then
    local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
    local IconPath = UAttackerValueDataManager:Get():GetDeathDetailIconPath(ViewItemData.AttackerValueId)
    if not string.isempty(IconPath.AssetPathName) then
      RuntimeIconTool.SetStaticIcon(IconPath, self._wtItemIcon)
    end
    self._wt_WeaponAndBulletNameTxt:SetText(self.AttackStr .. AttackValueData.DisplayName)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1681-1699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshWithSkill]
DeathDamageInfoViewNew.RefreshWithSkill = function(self, ViewItemData)
  if ViewItemData.SkillId ~= 0 then
    local SkillConfig = USkillConfigUtils.GetSkillConfigDataRowBySkillID(ViewItemData.SkillId)
    if SkillConfig.SkillID ~= 0 then
      RuntimeIconTool.SetStaticIcon(SkillConfig.Icon, self._wtItemIcon)
      self._wt_WeaponAndBulletNameTxt:SetText(self.AttackStr .. SkillConfig.Name)
    else
      self._wt_WeaponAndBulletNameTxt:SetText(self.AttackStr .. string.format("SkillId %d 未配置", ViewItemData.SkillId))
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1701-1744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshWithOthers]
DeathDamageInfoViewNew.RefreshWithOthers = function(self, ViewItemData)
  if ViewItemData.BuffId ~= 0 then
    local BuffEffectRow = UDFMBuffUtil.GetBuffEffectRowStruct(ViewItemData.BuffId)
    if BuffEffectRow then
      local BuffName = BuffEffectRow.DisplayName
      if BuffEffectRow.DisplayName == "" then
        BuffName = string.format("（未配置）%s", BuffEffectRow.RowDescription)
      end
      local IconPath = FLuaHelper.SoftObjectPtrToString(BuffEffectRow.BuffIconPath)
      RuntimeIconTool.SetStaticIcon(IconPath, self._wtItemIcon)
      self._wt_WeaponAndBulletNameTxt:SetText(self.AttackStr .. BuffName)
      self.wtAccidentTxt:SetText(BuffName)
    end
    return
  end
  local AttackValueData = UAttackerValueDataManager:Get():GetRow(ViewItemData.AttackerValueId)
  if ViewItemData.AttackerValueId ~= 0 then
    local IconPath = UAttackerValueDataManager:Get():GetDeathDetailIconPath(ViewItemData.AttackerValueId)
    RuntimeIconTool.SetStaticIcon(IconPath, self._wtItemIcon)
    self._wt_WeaponAndBulletNameTxt:SetText(self.AttackStr .. AttackValueData.DisplayName)
    self.wtAccidentTxt:SetText(AttackValueData.DisplayName)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1747-1782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnReportBtnClick]
DeathDamageInfoViewNew.OnReportBtnClick = function(self)
  local startTime
  local settlementMatchInfo = Server.SettlementServer:GetSettlementMatchInfo()
  if settlementMatchInfo then
    startTime = settlementMatchInfo.start_time
  else
    local gameState = InGameController:Get():GetGameState()
    if isinvalid(gameState) then
      logerror("DeathDamageInfoViewNew:_OnReportBtnClick invalid gameState")
      return
    end
    startTime = gameState.MatchInfo.MatchStartTimestamp
  end
  local dsRoomId = Server.MatchServer:GetDsRoomId()
  if self.LastDamageRecordItem and self.LastDamageRecordItem.MakerInstigatorUin ~= 0 and not self.LastDamageRecordItem.MakerIsRobotAI then
    local reportInfo = {
      nick_name = self.LastDamageRecordItem.MakerInstigatorPlayerNameTEXT,
      player_id = self.LastDamageRecordItem.MakerInstigatorUin,
      player_type = Module.Report.Config.ReportPlayerType.Killer
    }
    if reportInfo.nick_name == nil then
      reportInfo.nick_name = ""
      logwarning("DeathDamageInfoViewNew:_OnReportBtnClick() nick_name is nil")
    end
    local ReportPlayerEnd = CreateCallBack(function(self)
      self._wtBtnReport:SetIsEnabled(false)
    end, self)
    Module.Report:ReportPlayer(reportInfo, 3, dsRoomId, nil, startTime, ReportEntrance.ReportSettlementPVP, Module.Report.Config.EReportMode.ReportSol, ReportPlayerEnd)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1784-1789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:OnCopyBtnClicked]
DeathDamageInfoViewNew.OnCopyBtnClicked = function(self)
  if ULuaExtension.RoleInfoCopy2Clipboard then
    ULuaExtension.RoleInfoCopy2Clipboard(self._EncryptionIdStr)
    Module.CommonTips:ShowSimpleTip(Module.RoleInfo.Config.Loc.CopyTips)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1791-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetArmorInfo_Critical]
DeathDamageInfoViewNew.SetArmorInfo_Critical = function(self, ViewItemData, bAttacker)
  local ArmorStr = ""
  if bAttacker then
    ArmorStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_ArmorStr01", ECommonTextType.InGame)
  else
    ArmorStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_ArmorStr02", ECommonTextType.InGame)
  end
  if ViewItemData.ArmorItemId ~= 0 then
    local ArmorName = ItemConfigTool.GetItemName(ViewItemData.ArmorItemId)
    local itemSubType = ItemHelperTool.GetSubTypeById(ViewItemData.ArmorItemId)
    local ArmorLevel = 0
    if itemSubType == EEquipmentType.Helmet then
      local HelmetFunctionRow = UHelmetFunctionMgr.Get():GetRow(ViewItemData.ArmorItemId)
      ArmorLevel = HelmetFunctionRow.ArmorLevel
    elseif itemSubType == EEquipmentType.BreastPlate then
      local BodyArmorRow = UBodyArmorMgr.Get():GetRow(ViewItemData.ArmorItemId)
      ArmorLevel = BodyArmorRow.ArmorLevel
    end
    local TextKey_ArmorDetail = "DeathDamageInfoDetail_ArmorInfo"
    if 0 >= ViewItemData.ArmorDamage then
      TextKey_ArmorDetail = "DeathDamageInfoDetail_ArmorInfoNoDamage"
    end
    local ThirdLineFormatText = LocalizeTool.GetCommonText(TextKey_ArmorDetail, ECommonTextType.InGame)
    local ArmorHealthAfterDamage = math.max(0, ViewItemData.ArmorHealth - ViewItemData.ArmorDamage)
    local ThirdLineTxt = StringUtil.PluralTextFormat(ThirdLineFormatText, {
      ArmorLevel = ArmorLevel,
      ArmorName = ArmorName,
      ArmorDamage = MathUtil.GetNumPrecisionOne(ViewItemData.ArmorDamage),
      ArmorHealth = MathUtil.GetNumPrecisionOne(ArmorHealthAfterDamage),
      ArmorHealthMax = MathUtil.GetNumPrecisionOne(ViewItemData.ArmorHealthMax)
    })
    self.wtThirdLineTxt_Critical:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtThirdLineTxt_Critical:SetText(ArmorStr .. ThirdLineTxt)
  else
    self.wtThirdLineTxt_Critical:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1833-1854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetPenetrationInfo]
DeathDamageInfoViewNew.SetPenetrationInfo = function(self, ViewItemData, bAttacker)
  print("DeathDamageInfoViewNew:SetPenetrationInfo")
  if ViewItemData.bIsPenetratingDamage then
    local PenetrationStr = ""
    if ViewItemData.PenetrationLevelDecrease > 0 then
      PenetrationStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_PenetrationInfo", ECommonTextType.InGame)
    else
      PenetrationStr = LocalizeTool.GetCommonText("DeathDamageInfoDetail_PenetrationInfoNoDecrease", ECommonTextType.InGame)
    end
    local FourthLineTxt = StringUtil.PluralTextFormat(PenetrationStr, {
      DecreaseLevel = ViewItemData.PenetrationLevelDecrease
    })
    self.wtFourthLineTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtFourthLineTxt:SetText(FourthLineTxt)
  else
    self.wtFourthLineTxt:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1856-1870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetUIDInfo]
DeathDamageInfoViewNew.SetUIDInfo = function(self, ViewItemData)
  print("DeathDamageInfoViewNew:SetUIDInfo")
  if ViewItemData.MakerIsRobotAI then
    self.wtPlayerIdContent:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtPlayerIdContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local PlayerId = ViewItemData.MakerInstigatorUin
    if ViewItemData.MakerIsAILabAI then
      PlayerId = ViewItemData.MakerRobotId
    end
    self._EncryptionIdStr = Module.RoleInfo:GOpenIdEncryption(ULuautils.GetUInt64String(PlayerId))
    self.wtPlayerId:SetText(Module.RoleInfo.Config.Loc.PlayerId .. self._EncryptionIdStr)
    print("DeathDamageInfoViewNew:SetUIDInfo", ViewItemData.MakerIsAILabAI, PlayerId, self._EncryptionIdStr)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1872-1895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetDamage]
DeathDamageInfoViewNew.SetDamage = function(self, ViewItemData)
  if ViewItemData.Damage <= 0 then
    self.wtDamageTxt:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtDamageTxt:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtDamageTxt:SetText("-" .. MathUtil.GetNumPrecisionOne(ViewItemData.Damage))
  end
  if 0 >= ViewItemData.HelmetArmorDamage then
    self.wtHelmetArmorDamageTxtContainer:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtHelmetArmorDamageTxtContainer:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtHelmetArmorDamageTxt:SetText("-" .. MathUtil.GetNumPrecisionOne(ViewItemData.HelmetArmorDamage))
  end
  if 0 >= ViewItemData.BodyArmorDamage then
    self.wtBodyArmorDamageTxtContainer:SetVisibility(ESlateVisibility.Collapsed)
  else
    self.wtBodyArmorDamageTxtContainer:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.wtBodyArmorDamageTxt:SetText("-" .. MathUtil.GetNumPrecisionOne(ViewItemData.BodyArmorDamage))
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1897-1907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:SetDamageBodyPart]
DeathDamageInfoViewNew.SetDamageBodyPart = function(self, ViewItemData)
  for _, wtPartImg in pairs(self.wtPartImgs) do
    wtPartImg:SetVisibility(ESlateVisibility.Collapsed)
  end
  for _, Part in pairs(ViewItemData.CharacterParts) do
    if self.wtPartImgs[Part] then
      self.wtPartImgs[Part]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1914-1917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:InitDeathInfoData_OtherDamage]
DeathDamageInfoViewNew.InitDeathInfoData_OtherDamage = function(self, InDamageRecordViewStruct)
  self.CacheRecordViewData = InDamageRecordViewStruct
  self:RefreshView_OtherDamage()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1918-1971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:RefreshView_OtherDamage]
DeathDamageInfoViewNew.RefreshView_OtherDamage = function(self)
  if isinvalid(self.CacheRecordViewData) then
    return
  end
  self.RecordViewItems_Sorted = {}
  for key, value in pairs(self.CacheRecordViewData.RecordViewItems) do
    table.insert(self.RecordViewItems_Sorted, value)
  end
  table.sort(self.RecordViewItems_Sorted, function(a, b)
    return a.Order > b.Order
  end)
  if #self.RecordViewItems_Sorted == 0 then
    return
  end
  if not VersionUtil.IsShipping() then
    for key, value in pairs(self.RecordViewItems_Sorted) do
      local logStr = "[debug] DeathDamageInfoViewNew RecordViewItems_Sorted:" .. " index: " .. tostring(key) .. " ServerTimeSeconds: " .. tostring(value.ServerTimeSeconds) .. " Order: " .. tostring(value.Order) .. " bAttacker: " .. tostring(value.bAttacker) .. " MakerInstigatorPlayerNameTEXT: " .. tostring(value.MakerInstigatorPlayerNameTEXT) .. " TakerInstigatorPlayerNameTEXT: " .. tostring(value.TakerInstigatorPlayerNameTEXT) .. " FireId: " .. tostring(value.FireId) .. " BuffId: " .. tostring(value.BuffId) .. " TakerHealthPercent: " .. tostring(value.TakerHealthPercent) .. " TakerHealthMax: " .. tostring(value.TakerHealthMax) .. " TakerHealthAfter: " .. tostring(value.TakerHealthAfter) .. " SkillId: " .. tostring(value.SkillId) .. " DamagePart: " .. tostring(value.DamagePart) .. " Damage: " .. tostring(value.Damage) .. " ArmorDamage: " .. tostring(value.ArmorDamage)
      print(logStr)
    end
  end
  for key, value in pairs(self.RecordViewItems_Sorted) do
    if 1 < key then
      local bAttacker = value.bAttacker
      local WidgetNode = self:AddNewDamageItem(bAttacker)
      WidgetNode:SetVisibility(ESlateVisibility.Collapsed)
      WidgetNode:BindData(value)
      table.insert(self.ItemWidgetNodeList, WidgetNode)
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1975-1994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_CheckSOLEliminationReplayEnabled]
DeathDamageInfoViewNew.CheckSOLEliminationReplayEnabled = function(self)
  local ReplaySubsystem = UDFMNetworkReplaySubsystem.GetReplaySubsystem()
  if not ReplaySubsystem or Module.Settlement.Field:GetSOLEliminationReplay() or Module.Settlement.Field:GetCurMapIsUnload() or not ReplaySubsystem:IsAllowPlayKillCamReplay() then
    return
  end
  if settlementMgrIns:HasTeamMemberWatchFight() then
    local secondsSinceDeath = ReplaySubsystem:GetSecondsSinceLastDeath()
    if secondsSinceDeath < 60 then
      local remainTime = math.ceil(60 - secondsSinceDeath)
      logerror("azhengzheng:secondsSinceDeath = " .. secondsSinceDeath .. ", remainTime = " .. remainTime)
      return true, false, remainTime
    end
  end
  return true, ReplaySubsystem:IsLastKillCamReplayReady(), nil, ReplaySubsystem:GetDownloadKillCamProgress()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 1996-2002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnSkillTutorialBtnClicked]
DeathDamageInfoViewNew.OnSkillTutorialBtnClicked = function(self)
  if not self:IsVisible() then
    return
  end
  Module.Settlement.Config.Events.evtSkillTutorialClicked:Invoke()
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2004-2032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnEliminationReplayBtnClicked]
DeathDamageInfoViewNew.OnEliminationReplayBtnClicked = function(self)
  if not self:IsVisible() then
    return
  end
  self._bOpenEliminationReplayPop = true
  Module.CommonTips:ShowConfirmWindow(Module.Settlement.Config.Loc.EliminationReplayTip, function()
    self._bOpenEliminationReplayPop = nil
    local ReplaySubsystem = UDFMNetworkReplaySubsystem.GetReplaySubsystem()
    if ReplaySubsystem then
      if IsHD() then
        self:_DisableGamepadFeature()
        Module.CommonBar:SetBottomBarTempInputSummaryList({}, true, true)
      end
      SettlementLogic._OnEliminationReplayEnter()
    else
      logerror("azhengzheng:ReplaySubsystem is nil!")
    end
  end, function()
    self._bOpenEliminationReplayPop = nil
  end)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2034-2037.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnEliminationReplayBtnDeClicked]
DeathDamageInfoViewNew.OnEliminationReplayBtnDeClicked = function(self)
  local bShow, bReady, remainTime, downloadKillCamProgress = self:_CheckSOLEliminationReplayEnabled()
  self:_OnOpenEliminationReplayFailPopTip(remainTime, downloadKillCamProgress)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2039-2051.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnOpenEliminationReplayFailPopTip]
DeathDamageInfoViewNew.OnOpenEliminationReplayFailPopTip = function(self, remainTime, downloadKillCamProgress)
  if remainTime then
    Module.CommonTips:ShowSimpleTip(string.format(Module.Settlement.Config.Loc.EliminationReplayRemainTimeTip, remainTime))
    return
  end
  if downloadKillCamProgress then
    Module.CommonTips:ShowSimpleTip(string.format(Module.Settlement.Config.Loc.EliminationReplayDownloading, math.floor(downloadKillCamProgress * 100)))
    return
  end
  Module.CommonTips:ShowSimpleTip(Module.Settlement.Config.Loc.EliminationReplayReadyTip)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2053-2066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnPcEliminationReplayBtnClicked]
DeathDamageInfoViewNew.OnPcEliminationReplayBtnClicked = function(self)
  if self._bOpenEliminationReplayPop then
    return
  end
  local bShow, bReady, remainTime, downloadKillCamProgress = self:_CheckSOLEliminationReplayEnabled()
  if bReady then
    self:_OnEliminationReplayBtnClicked()
    return
  end
  self:_OnOpenEliminationReplayFailPopTip(remainTime, downloadKillCamProgress)
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2068-2074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:TryPlayAnim]
DeathDamageInfoViewNew.TryPlayAnim = function(self, Widget, InAnimation, StartAtTime, NumberOfLoops, PlayMode, PlaybackSpeed, bRestoreState)
  if self:CanPlayAnim() and Widget then
    Widget:PlayAnimation(InAnimation, StartAtTime, NumberOfLoops, PlayMode, PlaybackSpeed, bRestoreState)
    return true
  end
  return false
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2076-2082.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:CanPlayAnim]
DeathDamageInfoViewNew.CanPlayAnim = function(self)
  return true
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2084-2101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:ObserveInputTypeChange]
DeathDamageInfoViewNew.ObserveInputTypeChange = function(self, Bind)
  local playerState = Facade.GameFlowManager:GetPlayerState()
  if isvalid(playerState) and playerState.DeadTickNum > 1 then
    if Bind then
      if not self._OnNotifyInputTypeChangedHandle then
        self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
        local curInputType = WidgetUtil.GetCurrentInputType()
        self:_OnInputTypeChanged(curInputType)
      end
    else
      if self._OnNotifyInputTypeChangedHandle then
        UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
        self._OnNotifyInputTypeChangedHandle = nil
      end
      self:ProcessDisplayInput(false)
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2103-2121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:ProcessDisplayInput]
DeathDamageInfoViewNew.ProcessDisplayInput = function(self, Bind)
  if Bind then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    self._SwitchLeftHandle = inputMonitor:AddDisplayActionBinding("DeathInfo_SwitchLeft", EInputEvent.IE_Pressed, self.OnClickSwitchBtn, self, EDisplayInputActionPriority.UI_Stack)
    self._SwitchRightHandle = inputMonitor:AddDisplayActionBinding("DeathInfo_SwitchRight", EInputEvent.IE_Pressed, self.OnClickSwitchBtn, self, EDisplayInputActionPriority.UI_Stack)
  else
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    if self._SwitchLeftHandle then
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._SwitchLeftHandle)
      self._SwitchLeftHandle = nil
    end
    if self._SwitchRightHandle then
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._SwitchRightHandle)
      self._SwitchRightHandle = nil
    end
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2123-2145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_OnInputTypeChanged]
DeathDamageInfoViewNew.OnInputTypeChanged = function(self, InputType)
  if InputType == EGPInputType.Gamepad then
    if self.KeyIconLeft then
      self.KeyIconLeft:SetVisibility(ESlateVisibility.Visible)
    end
    if self.KeyIconRight then
      self.KeyIconRight:SetVisibility(ESlateVisibility.Visible)
    end
    self:ProcessDisplayInput(true)
  else
    if self.KeyIconLeft then
      self.KeyIconLeft:SetVisibility(ESlateVisibility.Collapsed)
    end
    if self.KeyIconRight then
      self.KeyIconRight:SetVisibility(ESlateVisibility.Collapsed)
    end
    self:ProcessDisplayInput(false)
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2149-2181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_EnableGamepadFeature]
DeathDamageInfoViewNew.EnableGamepadFeature = function(self)
  if not (IsHD() and self:IsVisible()) or self.CacheDataGuid == nil then
    return
  end
  if not self._wtNavGroup then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollBox, self, "Hittest")
    self._wtNavGroup:SetScrollInfo(self._wtScrollBox, EGPUINavScrollingCondition.None)
    self._wtNavGroup:MarkIsStackControlGroup()
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Loading, false)
  if not self.closeActionHandle and not self._isSettlement then
    self.closeActionHandle = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._OnDamageInfoAction, self, EDisplayInputActionPriority.UI_Stack)
  end
  if not self._navConfigHandler then
    self._navConfigHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
  end
  if self._wtCommonJumpOver and not self._isSettlement then
    self._wtCommonJumpOver:RemoveSummaries()
    self._wtCommonJumpOver:AddSummaries({
      "Back_Gamepad"
    })
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2183-2197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:_DisableGamepadFeature]
DeathDamageInfoViewNew.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.RemoveNavigationGroup(self)
  self._wtNavGroup = nil
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  self._navConfigHandler = nil
  if self._wtCommonJumpOver then
    self._wtCommonJumpOver:RemoveSummaries()
  end
end

-- Original source @DeathDamageInfoViewNew.lua, lines 2199-2201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.DeathDetail.DeathDamageInfoViewNew][string:GetPlayerUin]
DeathDamageInfoViewNew.GetPlayerUin = function(self)
  return Module.Settlement.Field:GetPlayerUin()
end

return DeathDamageInfoViewNew
