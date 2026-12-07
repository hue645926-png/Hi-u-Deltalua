-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>
-- Debug sources: @SOLChallengeMatchSummary.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLCha_truncated = {}

-- Original source @SOLChallengeMatchSummary.lua, lines 38-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:StyleFromBrickCount]
SOLCha_truncated.StyleFromBrickCount = function(n)
  if n == 0 then
    return SOLChallengeMatchSummary.EBPType.Style0Bricks
  elseif n <= 3 then
    return SOLChallengeMatchSummary.EBPType.Style1to3Bricks
  elseif n <= 5 then
    return SOLChallengeMatchSummary.EBPType.Style4to5Bricks
  else
    return SOLChallengeMatchSummary.EBPType.Style6Bricks
  end
end

-- Original source @SOLChallengeMatchSummary.lua, lines 50-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:TitleFromBrickCount]
SOLCha_truncated.TitleFromBrickCount = function(n)
  if n == 0 then
    return SOLChallengeMatchSummary.TitleTextFmt.Fmt0Bricks
  elseif n <= 3 then
    return string.format(SOLChallengeMatchSummary.TitleTextFmt.Fmt1to3Bricks, n)
  else
    return string.format(SOLChallengeMatchSummary.TitleTextFmt.Title4to6Bricks, n)
  end
end

-- Original source @SOLChallengeMatchSummary.lua, lines 60-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:VideoKeyFromBrickCount]
SOLCha_truncated.VideoKeyFromBrickCount = function(n)
  if n == 0 then
    return SOLChallengeMatchSummary.VideoKeys.Video0Bricks
  elseif n <= 3 then
    return SOLChallengeMatchSummary.VideoKeys.Video1to3Bricks
  else
    return SOLChallengeMatchSummary.VideoKeys.Video4to6Bricks
  end
end

-- Original source @SOLChallengeMatchSummary.lua, lines 70-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:Ctor]
SOLCha_truncated.Ctor = function(self)
  AnimManager.Create(self)
  self._wtNonVideoGroup = self:Wnd("nonVideoGroup", UIWidgetBase)
  self._wtPlayerNick = self:Wnd("DFTextBlock_65", UITextBlock)
  self._wtItem1 = self:Wnd("WBP_SettlementPeak_GlobalGameItem_1", UIWidgetBase)
  self._wtItem2 = self:Wnd("WBP_SettlementPeak_GlobalGameItem", UIWidgetBase)
  self._wtItem3 = self:Wnd("WBP_SettlementPeak_GlobalGameItem_2", UIWidgetBase)
  self._wtPlayRoundsLabel = self._wtItem1:Wnd("DFTextBlock_74", UITextBlock)
  self._wtTotalPointsLabel = self._wtItem2:Wnd("DFTextBlock_74", UITextBlock)
  self._wtTotalKillsLabel = self._wtItem3:Wnd("DFTextBlock_74", UITextBlock)
  self._wtPlayRoundsLabel:SetText(SOLChallengeMatchSummary.ItemLabelText.PlayRounds)
  self._wtTotalPointsLabel:SetText(SOLChallengeMatchSummary.ItemLabelText.TotalPoints)
  self._wtTotalKillsLabel:SetText(SOLChallengeMatchSummary.ItemLabelText.TotalKills)
  self._wtPlayRounds = self._wtItem1:Wnd("DFTextBlock_117", UITextBlock)
  self._wtTotalPoints = self._wtItem2:Wnd("DFTextBlock_117", UITextBlock)
  self._wtTotalKills = self._wtItem3:Wnd("DFTextBlock_117", UITextBlock)
  self._wtVideoComponent = self:Wnd("WBP_CommonVideoComponent", CommonVideoComponent)
  self._wtVideoComponent:InitComponent(false)
  self._wtTitle = self:Wnd("DFTextBlock_246", UITextBlock)
  self._wtNextStepCSOB = self:Wnd("wtNextStepCSOB", CommonSkipOverBg)
  self._wtNextStepCSOB:BindClickEvent(self._OnNextStep, self)
  self._wtNextStepCSOB._needKeepBtn = true
  self._matchInfo = nil
  if IsHD() then
    self._inputMgr = InputBindingAgent.New(self)
    self._inputMgr:AddBinding("Skip", {
      actionName = "JumpOver",
      callback = self._OnNextStep,
      caller = self
    }, true)
  end
end

-- Original source @SOLChallengeMatchSummary.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:OnInitExtraData]
SOLCha_truncated.OnInitExtraData = function(self, matchInfo)
  self._matchInfo = matchInfo
end

-- Original source @SOLChallengeMatchSummary.lua, lines 128-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:Update]
SOLCha_truncated.Update = function(self, matchInfo)
  self._wtPlayerNick:SetText(matchInfo.playerNick)
  self._wtPlayRounds:SetText(string.format("%d/%d", matchInfo.playRounds, matchInfo.totalRounds))
  self._wtTotalPoints:SetText(StringUtil.NumberWithThousandBit(matchInfo.totalPoints))
  self._wtTotalKills:SetText(matchInfo.totalKills)
  local bpType = SOLChallengeMatchSummary.StyleFromBrickCount(matchInfo.totalBricks)
  self:SetType(bpType)
  local summaryTitle = SOLChallengeMatchSummary.TitleFromBrickCount(matchInfo.totalBricks)
  self._wtTitle:SetText(summaryTitle)
end

-- Original source @SOLChallengeMatchSummary.lua, lines 144-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:ParseData]
SOLCha_truncated.ParseData = function(roundInfo, localConfig)
  local matchInfo = {}
  local statInfo = roundInfo.player_stat_info
  matchInfo.playerNick = Server.RoleInfoServer.nickName
  matchInfo.totalKills = statInfo and statInfo.total_kill_playernum or 0
  matchInfo.totalPoints = roundInfo.accumulate_actv_points or 0
  matchInfo.playRounds = roundInfo.settle_sequenceid or 0
  local totalBricks = 0
  if roundInfo.player_round_infos then
    for _, seqInfo in pairs(roundInfo.player_round_infos) do
      if seqInfo.BluePrintSpecialId and seqInfo.BluePrintSpecialId ~= 0 then
        totalBricks = totalBricks + 1
      end
    end
  end
  matchInfo.totalBricks = totalBricks
  matchInfo.totalRounds = localConfig and localConfig.cfg_round_max_battletimes or 7
  return matchInfo
end

-- Original source @SOLChallengeMatchSummary.lua, lines 176-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:OnShowBegin]
SOLCha_truncated.OnShowBegin = function(self)
  if IsInEditor() and not self._matchInfo then
    self._matchInfo = SOLChallengeMatchSummary.__TestData
  end
  if not self._matchInfo then
    logerror("SOLChallengeMatchSummary:OnShowBegin, _matchInfo is nil")
    return
  end
  self:Update(self._matchInfo)
  self:PlayIntro()
end

-- Original source @SOLChallengeMatchSummary.lua, lines 191-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:PlayIntro]
SOLCha_truncated.PlayIntro = function(self)
  self._wtNonVideoGroup:HitTestInvisible()
  self._wtNonVideoGroup:SetRenderOpacity(0)
  self._wtNextStepCSOB:Collapsed()
  OnceListener.ListenLuaEventOnce(self._wtVideoComponent.evtOnMediaPlayBegin):Then(CreateCPlusCallBack(function()
    self:PlayAnimThen(self.Anim_in)
    Timer.DelayCall(0.5, CreateCallBack(function()
      self._wtNonVideoGroup:SelfHitTestInvisible()
      self._wtNonVideoGroup:SetRenderOpacity(1)
    end, self))
  end, self))
  OnceListener.ListenLuaEventOnce(self._wtVideoComponent.evtOnMediaPlayEnd):Then(CreateCPlusCallBack(function()
    self._wtVideoComponent:Play(SOLChallengeMatchSummary.VideoKeys.VideoBackgroundLoop)
    self._wtNextStepCSOB:SelfHitTestInvisible()
    if IsHD() then
      self._inputMgr:Activate("Skip")
    end
  end, self))
  self._wtVideoComponent:Play(SOLChallengeMatchSummary.VideoKeyFromBrickCount(self._matchInfo.totalBricks))
end

-- Original source @SOLChallengeMatchSummary.lua, lines 218-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:OnShow]
SOLCha_truncated.OnShow = function(self)
  if IsHD() then
    self._wtNextStepCSOB:RemoveSummaries()
    self._wtNextStepCSOB:AddSummaries({"JumpOver"})
  end
end

-- Original source @SOLChallengeMatchSummary.lua, lines 225-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:OnHideBegin]
SOLCha_truncated.OnHideBegin = function(self)
  if IsHD() then
    self._inputMgr:DeactivateAll()
  end
end

-- Original source @SOLChallengeMatchSummary.lua, lines 231-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:OnHide]
SOLCha_truncated.OnHide = function(self)
  if IsHD() then
    self._wtNextStepCSOB:RemoveSummaries()
  end
end

-- Original source @SOLChallengeMatchSummary.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLOutsideSettlement.SOLChallenge.SOLCha<truncated>][string:_OnNextStep]
SOLCha_truncated.OnNextStep = function(self)
  Facade.UIManager:CloseUI(self)
end

return SOLCha_truncated
