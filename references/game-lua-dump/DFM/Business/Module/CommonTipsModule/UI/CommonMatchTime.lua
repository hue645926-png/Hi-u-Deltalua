-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime
-- Debug sources: @CommonMatchTime.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonMatchTime = {}

-- Original source @CommonMatchTime.lua, lines 15-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:Ctor]
CommonMatchTime.Ctor = function(self)
  logerror("CommonMatchTime:Ctor")
  self._wtCancelBtn = self:Wnd("wtCancelBtn", UIButton)
  self._wtMatchTimeText = self:Wnd("wtMatchTimeText", UITextBlock)
  self._wtMapNameText = self:Wnd("wtMapText", UITextBlock)
  self._wtFxImage1 = self:Wnd("Image_fx", UIImage)
  self._wtFxImage2 = self:Wnd("Image_fx_2", UIImage)
  self._wtFxImage3 = self:Wnd("Image_fx2", UIImage)
  self._wtFxImage4 = self:Wnd("Image_fx2_1", UIImage)
  self._wtFxImage1:HitTestInvisible()
  self._wtFxImage2:HitTestInvisible()
  self._wtFxImage3:HitTestInvisible()
  self._wtPredictTimeText = self:Wnd("DFTextBlock_99", UITextBlock)
  self._wtPeopleNumText = self:Wnd("DFRichTextBlock_67", UITextBlock)
  self._wtNetworkDelayAskPanel = self:Wnd("DFCanvasPanel_2", UIWidgetBase)
  self._wtNetworkDelayText = self:Wnd("LagTips", UITextBlock)
  self._wtMatchPeopleNumBox = self:Wnd("DFHorizontalBox_193", UIWidgetBase)
  self._wtTipScaleBox = self:Wnd("DFScaleBox_1", UIWidgetBase)
  if self._wtTipScaleBox then
    local verticalBoxSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(self._wtTipScaleBox)
    if verticalBoxSlot then
      verticalBoxSlot:SetSize(FSlateChildSize(ESlateSizeRule.Fill))
    end
  end
  self._wtPeopleNumText:Collapsed()
  self._wtNetworkDelayAskPanel:Collapsed()
  self._wtNetworkDelayText:Collapsed()
  self._wtMatchPeopleNumBox:Collapsed()
  self._wtCancelBtn:Event("OnClicked", self._OnCancelBtnClicked, self)
  self.matchingInterval = 1
  self._timer = Timer:NewIns(1, 0)
  self._timer:AddListener(self.Tick, self)
  self._startTime = TimeUtil:GetCurrentTime()
  self._gameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
end

-- Original source @CommonMatchTime.lua, lines 60-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:OnOpen]
CommonMatchTime.OnOpen = function(self)
  loginfo("CommonMatchTime:OnOpen")
  if Server.TeamServer:IsMember() then
    self._wtCancelBtn:Collapsed()
  else
    self._wtCancelBtn:Visible()
  end
  self:AddLuaEvent(Server.MatchServer.Events.evtPrepareJoinMatch, self._OnPrepareJoinMatch, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtEndMatching, self._OnEndMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtShowMatchReadyWidget, self._OnShowMatchReadyWidget, self)
  self:AddLuaEvent(Module.Share.Config.Events.evtShareBeforeScreenshot, self._OnShareBeforeScreenshot, self)
  self:AddLuaEvent(Module.Share.Config.Events.evtShareAfterScreenshot, self._OnShareAfterScreenshot, self)
  self:AddLuaEvent(Module.CommonBar.Config.evtLobbyTopBarShow, self._OnLobbyTopBarShow, self)
  self:AddLuaEvent(Module.CommonBar.Config.evtLobbyTopBarHide, self._OnLobbyTopBarHide, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIChanged, self._OnPopUIChanged, self)
  self:PlayAnimation(self.Anim_In_01, 0, 1, 0, 1, true)
  self:PlayWidgetAnim(self.Anim_Loop, 0, EUMGSequencePlayMode.Forward, 1, true)
  if not Module.CommonBar:GetIsLobbyTopBarShow() or self:IsPopUIExist() then
    self:PlayWidgetAnim(self.WBP_TipsNonres_MatchTime_up)
    self:SetIsUpState(true)
  end
  self.matchingCountTime = 0
  self._hasShowedTimeoutTip = false
  self._bossMatchTipsShowedCount = 0
  self._isBossFirstTipsShowed = false
  self._isBossMode = Facade.GameFlowManager:CheckMainFlowSOL(self._gameFlow) and Server.GameModeServer:CheckMatchModeIsBossMode()
  self._timer:Start(false)
  self:ShowMapName()
  local timeMMSS = TimeUtil.GetSecondsFormatMMSSStr(0)
  self._wtMatchTimeText:SetText(timeMMSS)
end

-- Original source @CommonMatchTime.lua, lines 95-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:OnClose]
CommonMatchTime.OnClose = function(self)
  logerror("CommonMatchTime:OnClose")
  self:RemoveAllLuaEvent()
  self:StopAllAnimations()
  self._timer:Stop()
end

-- Original source @CommonMatchTime.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:ShowMapName]
CommonMatchTime.ShowMapName = function(self)
  self._wtMapNameText:SetText(Module.Match:GetMapName())
end

-- Original source @CommonMatchTime.lua, lines 110-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:Tick]
CommonMatchTime.Tick = function(self, geo, dt)
  if not Server.TeamServer:IsMatching() then
    logwarning("not in matching")
    return
  end
  local matchTime = TimeUtil:GetCurrentTime() - self._startTime
  if 10 <= matchTime then
    if not self.extended then
      local predictTime = 0
      if Facade.GameFlowManager:CheckMainFlowSOL(self._gameFlow) then
        predictTime = Module.Match:GetNextPredictTimeByCurTime(0) or 0
      else
        predictTime = Module.Match:GetMatchPredictTime()
      end
      if predictTime ~= 0 then
        self.extended = true
        self:PlayAnimation(self.Anim_In_02, 0, 1, 0, 1, false)
      end
    end
    if self.extended then
      local predictTime = 0
      local predictTimeStr = "?"
      if self._gameFlow == EGameFlowStageType.Lobby then
        predictTime = Module.Match:GetMatchPredictTime()
        predictTimeStr = string.format(Module.CommonTips.Config.Loc.PredictTime, predictTime)
      else
        predictTime = Module.Match:GetNextPredictTimeByCurTime(matchTime)
        local maxPredictTime = Module.Match:GetMaxPredictTime()
        if predictTime and maxPredictTime and predictTime == maxPredictTime then
          predictTimeStr = string.format(Module.CommonTips.Config.Loc.PredictTimeExceed, predictTime)
        else
          predictTimeStr = string.format(Module.CommonTips.Config.Loc.PredictTime, predictTime or 0)
        end
      end
      self._wtPredictTimeText:SetText(predictTimeStr)
      if self._gameFlow == EGameFlowStageType.Lobby then
        local needNum = Module.Match:GetNeedPeopleNum()
        local currentNum = Module.Match:GetCurrentPeopleNum(matchTime)
        local peopleNumText = StringUtil.SequentialFormat("{0}<customstyle color=\"Color_Highlight01\">{1}</>/{2}", Module.CommonTips.Config.Loc.PeopleNumText, currentNum, needNum)
        self._wtPeopleNumText:SetText(peopleNumText)
      else
        self._wtPeopleNumText:SetText("")
      end
    end
  end
  local timeMMSS = TimeUtil.GetSecondsFormatMMSSStr(matchTime)
  self._wtMatchTimeText:SetText(timeMMSS)
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
    if self._isBossMode and IsBuildRegionCN() then
      if matchTime > BossTipsFirstTime then
        if (matchTime - BossTipsFirstTime) % BossTipsNextTime == 0 then
          local count = (matchTime - BossTipsFirstTime) / BossTipsNextTime
          if self._bossMatchTipsShowedCount ~= count then
            self._bossMatchTipsShowedCount = count
            Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.BossTeamMatchLongTime, 3)
          end
        end
      elseif matchTime == BossTipsFirstTime and not self._isBossFirstTipsShowed then
        self._isBossFirstTipsShowed = true
        Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.BossTeamMatchLongTime, 3)
      end
    end
  else
    if matchTime == 30 then
      Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.MatchExtend, 3)
    end
    if 70 <= matchTime then
      local remainder = (matchTime - 30) % 45
      if remainder == 0 then
        Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.MatchExtend, 3)
      end
    end
  end
end

-- Original source @CommonMatchTime.lua, lines 197-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnCancelBtnClicked]
CommonMatchTime.OnCancelBtnClicked = function(self)
  if not Server.TeamServer:IsCaptial() and Server.TeamServer:GetTeamNum() > 1 then
    Module.CommonTips:ShowSimpleTip(Config.Loc.OnlyCaptain)
    return
  end
  self._wtCancelBtn:HitTestInvisible()
  Server.TeamServer:SendCancelMatching()
end

-- Original source @CommonMatchTime.lua, lines 206-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnPrepareJoinMatch]
CommonMatchTime.OnPrepareJoinMatch = function(self)
end

-- Original source @CommonMatchTime.lua, lines 214-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnEndMatching]
CommonMatchTime.OnEndMatching = function(self)
  if self:IsAnimationPlaying(self.Anim_Out) or self:IsAnimationPlaying(self.Anim_Out2) then
    logwarning("out anim not end")
    return
  end
  if self:IsAnimationPlaying(self.Anima_MatchSuccessful) then
    logwarning("match success")
    return
  end
  if Server.MatchServer:GetIsIdle() then
    self:PlayAnimation(self.Anim_Out2, 0, 1, 0, 1, false)
  end
end

-- Original source @CommonMatchTime.lua, lines 231-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:OnAnimFinished]
CommonMatchTime.OnAnimFinished = function(self, anim)
  if anim == self.Anima_MatchSuccessful then
    if self._fMatchSuccess then
      self._fMatchSuccess(self._solRoomTeamRes)
    end
    Facade.UIManager:CloseUI(self)
  elseif anim == self.Anim_Out or anim == self.Anim_Out2 then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @CommonMatchTime.lua, lines 243-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnShowMatchReadyWidget]
CommonMatchTime.OnShowMatchReadyWidget = function(self, fCallback, solRoomTeamRes)
  loginfo("CommonMatchTime:_OnShowMatchReadyWidget")
  if Module.Guide:IsNewPlayerMatchGuiding() then
    fCallback(solRoomTeamRes)
  else
    self._fMatchSuccess = fCallback
    self._solRoomTeamRes = solRoomTeamRes
    self._wtCancelBtn:HitTestInvisible()
    if self:IsAnimationPlaying(self.Anim_Loop) then
      self:StopAnimation(self.Anim_Loop)
    end
    self:PlayAnimation(self.Anima_MatchSuccessful, 0, 1, 0, 1, false)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchSuccess)
  end
end

-- Original source @CommonMatchTime.lua, lines 262-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnLobbyTopBarShow]
CommonMatchTime.OnLobbyTopBarShow = function(self)
  loginfo("CommonMatchTime:_OnLobbyTopBarShow")
  if not self:IsPopUIExist() and self._isUpState then
    self:PlayWidgetAnim(self.WBP_TipsNonres_MatchTime_down)
    self:SetIsUpState(false)
  end
end

-- Original source @CommonMatchTime.lua, lines 272-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnLobbyTopBarHide]
CommonMatchTime.OnLobbyTopBarHide = function(self)
  loginfo("CommonMatchTime:_OnLobbyTopBarHide")
  if not self._isUpState then
    self:PlayWidgetAnim(self.WBP_TipsNonres_MatchTime_up)
    self:SetIsUpState(true)
  end
end

-- Original source @CommonMatchTime.lua, lines 280-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:SetIsUpState]
CommonMatchTime.SetIsUpState = function(self, isUpState)
  loginfo("CommonMatchTime:SetIsUpState", isUpState)
  self._isUpState = isUpState
end

-- Original source @CommonMatchTime.lua, lines 285-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnPopUIChanged]
CommonMatchTime.OnPopUIChanged = function(self, lastPopIdx)
  loginfo("CommonMatchTime:_OnPopUIChanged", lastPopIdx)
  if lastPopIdx ~= 0 then
    if not self._isUpState then
      self:SetIsUpState(true)
      self:PlayWidgetAnim(self.WBP_TipsNonres_MatchTime_up)
      local popZOrder = Facade.UIManager:GetTopZOrderOfLayer(EUILayer.Pop)
      self.Slot:SetZOrder(popZOrder + 1)
    end
  elseif Module.CommonBar:GetIsLobbyTopBarShow() and self._isUpState then
    self:SetIsUpState(false)
    self:PlayWidgetAnim(self.WBP_TipsNonres_MatchTime_down)
  end
end

-- Original source @CommonMatchTime.lua, lines 305-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:IsPopUIExist]
CommonMatchTime.IsPopUIExist = function(self)
  loginfo("CommonMatchTime:IsPopUIExist")
  local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  return popController:IsPopUIExist()
end

-- Original source @CommonMatchTime.lua, lines 311-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnShareBeforeScreenshot]
CommonMatchTime.OnShareBeforeScreenshot = function(self)
  loginfo("CommonMatchTime:_OnShareBeforeScreenshot")
  self:Hide()
end

-- Original source @CommonMatchTime.lua, lines 316-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonMatchTime][string:_OnShareAfterScreenshot]
CommonMatchTime.OnShareAfterScreenshot = function(self)
  loginfo("CommonMatchTime:_OnShareAfterScreenshot")
  self:Show()
end

return CommonMatchTime
