-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain
-- Debug sources: @SOLPeakRankSettlementMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLPeakRankSettlementMain = {}

-- Original source @SOLPeakRankSettlementMain.lua, lines 94-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:Ctor]
SOLPeakRankSettlementMain.Ctor = function(self)
  loginfo("SOLPeakRankSettlementMain:Ctor")
  self._wtVideoComponent = self:Wnd("WBP_CommonVideoComponent_1", CommonVideoComponent)
  self._wtVideoComponent:InitComponent(false)
  self._wtVideoComponent:Collapsed()
  self._wtMapName = self:Wnd("DFTextBlock_96", UITextBlock)
  self._wtGameStartTime = self:Wnd("DFTextBlock_351", UITextBlock)
  self._wtReviewCount = self:Wnd("DFTextBlock", UITextBlock)
  self._wtTeamRank = self:Wnd("wtCurStarScorePBTB_1", UITextBlock)
  self._wtCurrencyReward = self:Wnd("DFTextBlock_537", UITextBlock)
  self._wtTeamScoreRow = self:Wnd("WBP_SettlementPeak_GameItem", UIWidgetBase)
  self._wtMyPropertyRow = self:Wnd("WBP_SettlementPeak_GameItem_1", UIWidgetBase)
  self._wtMyKillCountRow = self:Wnd("WBP_SettlementPeak_GameItem_2", UIWidgetBase)
  self._TeamScoreLabel = self._wtTeamScoreRow:Wnd("DFTextBlock_74", UITextBlock)
  self._TeamScoreText = self._wtTeamScoreRow:Wnd("DFTextBlock_117", UITextBlock)
  self._wtMyPropertyLabel = self._wtMyPropertyRow:Wnd("DFTextBlock_74", UITextBlock)
  self._wtMyPropertyText = self._wtMyPropertyRow:Wnd("DFTextBlock_117", UITextBlock)
  self._wtMyKillCountLabel = self._wtMyKillCountRow:Wnd("DFTextBlock_74", UITextBlock)
  self._wtMyKillCountText = self._wtMyKillCountRow:Wnd("DFTextBlock_117", UITextBlock)
  self._wtScoreDetailItemsBox = self:Wnd("DFScrollBox_461", UIWidgetBase)
  self._wtMyRankText = self:Wnd("DFTextBlock_100", UITextBlock)
  self._wtRankStar = self:Wnd("WBP_SettlementSectionStarBar", RankStar)
  self._wtRankProgressText = self:Wnd("wtCurStarScorePBTB", UIWidgetBase)
  self._wtRankProgressBarOuter = self:Wnd("WBP_Ranking_Progressbar", UIWidgetBase)
  self._wtRankProgressBar = self._wtRankProgressBarOuter:Wnd("DFRadialImage_0", UIProgressBar)
  self._wtRankScoreDelta = self:Wnd("DFTextBlock_256", UITextBlock)
  self._wtRankIcon = self:Wnd("WBP_Common_BigFlatRank", RankIconNormal)
  self._wtNextStepCSOB = self:Wnd("wtNextStepCSOB", CommonSkipOverBg)
  self._wtNextStepCSOB:BindClickEvent(self._JumpToNextStep, self)
  self._wtNextStepCSOB._needKeepBtn = true
  self._wtNextStepCSOB:SetEnableFullScreenClickToJump(IsMobile())
  self._wtRankRuleTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_142", self._OnShowRankRuleTips, self._OnHideRankRuleTips)
  self._wtRankScoreHistoryHBox = self:Wnd("DFHorizontalBox_1", UIWidgetBase)
  self._wtRankScoreHistoryTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._OnShowRankScoreHistoryTips, self._OnHideRankScoreHistoryTips)
  self._dataCache = {}
  AnimManager.Create(self)
  self._pAnim = nil
  if IsHD() then
    self._inputMgr = InputBindingAgent.New(self)
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 168-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:BuildUIDataFromHistory].<upvalue:_FillGlobalTeamFields>
SOLPeakRankSettlementMain.BuildUIDataFromHistory = function(uiData, recordRes)
  local myPlayerId = Server.AccountServer:GetPlayerId()
  local teamIdSet = {}
  local myPeakRecord
  for _, record in ipairs(recordRes.player_record or {}) do
    if record.team_id then
      teamIdSet[record.team_id] = true
    end
    if record.player_id == myPlayerId then
      myPeakRecord = record.sol_data.peak_match_record
    end
  end
  local teamCount = 0
  for _ in pairs(teamIdSet) do
    teamCount = teamCount + 1
  end
  uiData.totalTeams = 0 < teamCount and teamCount or nil
  if myPeakRecord then
    uiData.teamRank = myPeakRecord.team_rank
    uiData.teamTotalScore = myPeakRecord.team_final_score
    uiData.preGameRankScore = myPeakRecord.rank_score_old or 0
    uiData.rankScoreDelta = myPeakRecord.rank_score_delta or 0
    uiData.rankScoreDetails = {
      rankScore = myPeakRecord.team_rank_score or 0,
      challengeScore = myPeakRecord.gap_score or 0,
      abandonPenalty = myPeakRecord.abandoned_score or 0
    }
    uiData.currencyReward = myPeakRecord.entry_fee_refunded or 0
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 212-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:BuildUIData].<upvalue:_FillTeamFieldsForUIData>
SOLPeakRankSettlementMain.BuildUIData = function(uiData, settlementData, recordRes)
  if uiData.settlementState == ESettlementState.Global then
    _FillGlobalTeamFields(uiData, recordRes)
  elseif uiData.settlementState == ESettlementState.Team then
    local teamInfo = settlementData:TeamInfo()
    uiData.teamRank = teamInfo and teamInfo.team_rank or nil
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 227-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:BuildUIData].<upvalue:_ExtractHistoryEntries>
SOLPeakRankSettlementMain.BuildUIData__L227_241 = function(historyRoomCache, historyScoreDeltaByRoomId)
  if not historyRoomCache or #historyRoomCache == 0 then
    return nil
  end
  local entries = {}
  for _, histData in ipairs(historyRoomCache) do
    local histMatchInfo = histData:GetMatchInfo()
    local roomId = histMatchInfo and histMatchInfo.room_id or 0
    entries[#entries + 1] = {
      roomId = roomId,
      mapName = Module.GameMode:GetShortMapNameByMatchModeId(histMatchInfo.mode_info.match_mode_id),
      time = TimeUtil.TransTimestamp2HHMMSSStr(histMatchInfo.start_time),
      scoreDelta = historyScoreDeltaByRoomId and historyScoreDeltaByRoomId[roomId] or nil
    }
  end
  return entries
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 257-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:BuildUIData]
SOLPeakRankSettlementMain.BuildUIData__L257_324 = function(settlementData, recordRes, reviewCur, reviewTotal, historyRoomCache, historyScoreDeltaByRoomId)
  local uiData = {
    settlementState = ESettlementState.Personal,
    mapName = "",
    gameStartTime = "",
    reviewCur = reviewCur,
    reviewTotal = reviewTotal,
    myCarryOutPrice = 0,
    myKillCount = 0,
    preGameRankScore = 0,
    rankScoreDelta = 0,
    rankScoreDetails = nil,
    currencyReward = 0,
    teamRank = nil,
    teamTotalScore = nil,
    totalTeams = nil,
    historyEntries = nil
  }
  if recordRes ~= nil then
    uiData.settlementState = ESettlementState.Global
  else
    local teammateArray = settlementData:TeammateArray()
    local anyPlaying = false
    for _, teammate in ipairs(teammateArray) do
      if teammate.type == EGspPlayerGameStatusType.kGspPlayerGameStatusTypePlaying then
        anyPlaying = true
        break
      end
    end
    uiData.settlementState = anyPlaying and ESettlementState.Personal or ESettlementState.Team
  end
  local matchInfo = settlementData:GetMatchInfo()
  uiData.mapName = Module.GameMode:GetShortMapNameByMatchModeId(matchInfo.mode_info.match_mode_id)
  uiData.gameStartTime = TimeUtil.TransTimestamp2MMDDHHMMStr(matchInfo.start_time)
  local playerInfo = settlementData:PlayerInfo()
  if playerInfo then
    local endGame = playerInfo.end_game
    if endGame then
      uiData.myCarryOutPrice = (endGame.carry_out_profit_price or 0) + (endGame.cost_price or 0)
      uiData.myKillCount = Filter.CountIf(endGame.kill_array, function(killInfo)
        return killInfo.enemy_type == EGspEnemyType.kGspEnemyTypePlayerAI or killInfo.enemy_type == EGspEnemyType.kGspEnemyTypePlayer
      end)
    end
  end
  if uiData.settlementState ~= ESettlementState.Global then
    uiData.preGameRankScore = Server.RankingServer:GetPeakRankScore()
  end
  _FillTeamFieldsForUIData(uiData, settlementData, recordRes)
  uiData.historyEntries = _ExtractHistoryEntries(historyRoomCache, historyScoreDeltaByRoomId)
  return uiData
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 357-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:BuildUIDataFromHistory]
SOLPeakRankSettlementMain.BuildUIDataFromHistory__L357_396 = function(matchInfo, solInfo, peakRec, recordRes)
  local totalPrice = solInfo.total_price or 0
  local uiData = {
    settlementState = recordRes ~= nil and ESettlementState.Global or ESettlementState.Team,
    mapName = Module.GameMode:GetShortMapNameByMatchModeId(matchInfo.match_mode and matchInfo.match_mode.match_mode_id),
    gameStartTime = TimeUtil.TransTimestamp2MMDDHHMMStr(matchInfo.match_start_time),
    reviewCur = nil,
    reviewTotal = nil,
    myCarryOutPrice = totalPrice,
    myKillCount = solInfo.killPlayer or 0,
    preGameRankScore = peakRec.rank_score_old or 0,
    rankScoreDelta = peakRec.rank_score_delta or 0,
    rankScoreDetails = {
      rankScore = peakRec.team_rank_score or 0,
      challengeScore = peakRec.gap_score or 0,
      abandonPenalty = peakRec.abandoned_score or 0
    },
    currencyReward = peakRec.entry_fee_refunded or 0,
    teamRank = nil,
    teamTotalScore = nil,
    totalTeams = nil,
    historyEntries = nil
  }
  if recordRes ~= nil then
    _FillGlobalTeamFields(uiData, recordRes)
  end
  return uiData
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 401-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_BuildDataCache].<upvalue:_BuildHistoryScoreChangeTipsText>
SOLPeakRankSettlementMain.BuildDataCache = function(historyEntries)
  if not historyEntries or #historyEntries == 0 then
    return
  end
  local Loc = Module.Settlement.Config.Loc
  local total = #historyEntries
  local lines = {}
  for i, entry in ipairs(historyEntries) do
    local titleText = StringUtil.FTextFormat(Loc.SOLPeakHistoryTipTitle, {
      mapName = entry.mapName,
      time = entry.time,
      n = i,
      total = total
    })
    if entry.scoreDelta ~= nil then
      local scoreStr = 0 <= entry.scoreDelta and string.format(Loc.plusSignText, entry.scoreDelta) or tostring(entry.scoreDelta)
      local scoreText = StringUtil.FTextFormat(Loc.SOLPeakHistoryTipScore, {score = scoreStr})
      lines[#lines + 1] = titleText .. "\n" .. scoreText
    else
      lines[#lines + 1] = titleText
    end
  end
  return table.concat(lines, [[


  ]])
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 433-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_BuildDataCache]
SOLPeakRankSettlementMain.BuildDataCache__L433_483 = function(self, uiData)
  local cache = {}
  self._dataCache = cache
  local Loc = Module.Settlement.Config.Loc
  cache.settlementState = uiData.settlementState
  cache.mapName = uiData.mapName
  cache.gameStartTime = uiData.gameStartTime
  cache.reviewCur = uiData.reviewCur
  cache.reviewTotal = uiData.reviewTotal
  cache.myCarryOutPrice = uiData.myCarryOutPrice
  cache.myKillCount = uiData.myKillCount
  cache.rankScoreBegin = uiData.preGameRankScore
  cache.rankScoreDelta = uiData.rankScoreDelta
  self:_CacheRankDisplayByScore(cache, uiData.preGameRankScore)
  if uiData.rankScoreDetails then
    cache.scoreItems = {
      {
        label = Loc.SOLPeakScoreItemRankScore,
        value = uiData.rankScoreDetails.rankScore or 0
      }
    }
    if (uiData.rankScoreDetails.abandonPenalty or 0) ~= 0 then
      cache.scoreItems[#cache.scoreItems + 1] = {
        label = Loc.SOLPeakScoreItemQuitDeduct,
        value = uiData.rankScoreDetails.abandonPenalty
      }
    end
    if (uiData.rankScoreDetails.challengeScore or 0) ~= 0 then
      cache.scoreItems[#cache.scoreItems + 1] = {
        label = Loc.SOLPeakScoreItemChallenge,
        value = uiData.rankScoreDetails.challengeScore
      }
    end
  else
    cache.scoreItems = {}
  end
  cache.currencyReward = uiData.currencyReward
  cache.teamRank = uiData.teamRank
  cache.teamTotalScore = uiData.teamTotalScore
  cache.totalTeams = uiData.totalTeams
  cache.historyScoreTipText = _BuildHistoryScoreChangeTipsText(uiData.historyEntries)
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 488-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_CacheRankDisplayByScore]
SOLPeakRankSettlementMain.CacheRankDisplayByScore = function(self, cache, rankScore)
  local minorData = Module.Ranking:GetPeakMinorDataByScore(rankScore)
  if minorData then
    cache.rankName = minorData.MinorRankName
    cache.rankStarsDivided = minorData.StarsDivided
    cache.rankStars = Module.Ranking:GetPeakStarNumByScore(rankScore)
    cache.rankLastStarPercent = Module.Ranking:GetPeakLastStarPercentByScore(rankScore)
    local currStarScore, starScoreTotal = RankInfoUtil.GetPeakStarScoreProgress(rankScore)
    cache.rankCurrStarScore = currStarScore
    cache.rankStarScoreTotal = starScoreTotal
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 508-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_UpdateUI]
SOLPeakRankSettlementMain.UpdateUI = function(self)
  local cache = self._dataCache
  local Loc = Module.Settlement.Config.Loc
  local state = cache.settlementState
  local isGlobal = state == ESettlementState.Global
  local isTeamOrGlobal = state == ESettlementState.Team or isGlobal
  self:SetType(not isGlobal)
  self._wtMapName:SetText(cache.mapName or "")
  self._wtGameStartTime:SetText(cache.gameStartTime or "")
  if cache.reviewCur and cache.reviewTotal then
    self._wtReviewCount:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtReviewCount:SetText(StringUtil.FTextFormat(Loc.SOLPeakReviewCount, {
      cur = cache.reviewCur,
      total = cache.reviewTotal
    }))
  else
    self._wtReviewCount:SetVisibility(ESlateVisibility.Collapsed)
  end
  if isTeamOrGlobal and cache.teamRank then
    if isGlobal and cache.totalTeams then
      self._wtTeamRank:SetText(string.format("%d<customstyle color=\"C002\" size=\"Size_BoldTitle04\">/%d</>", cache.teamRank, cache.totalTeams))
    else
      self._wtTeamRank:SetText(tostring(cache.teamRank))
    end
  else
    self._wtTeamRank:SetText(PLACEHOLDER_SHORT)
  end
  if isGlobal and cache.rankScoreDelta then
    local scoreDelta = cache.rankScoreDelta
    self._wtRankScoreDelta:SetText(0 <= scoreDelta and string.format(Loc.plusSignText, scoreDelta) or tostring(scoreDelta))
  else
    self._wtRankScoreDelta:SetText(PLACEHOLDER)
  end
  self._wtCurrencyReward:SetText(isGlobal and tostring(cache.currencyReward or 0) or PLACEHOLDER)
  self._TeamScoreLabel:SetText(Loc.SOLPeakTeamScore)
  self._TeamScoreText:SetText(isGlobal and tostring(cache.teamTotalScore or 0) or PLACEHOLDER)
  self._wtMyPropertyLabel:SetText(Loc.SOLPeakMyProperty)
  self._wtMyPropertyText:SetText(MathUtil.GetNumberFormatStr(cache.myCarryOutPrice or 0))
  self._wtMyKillCountLabel:SetText(Loc.SOLPeakMyKillCount)
  self._wtMyKillCountText:SetText(tostring(cache.myKillCount or 0))
  Facade.UIManager:RemoveSubUIByParent(self, self._wtScoreDetailItemsBox)
  if isGlobal then
    for _, item in ipairs(cache.scoreItems or {}) do
      Facade.UIManager:AddSubUI(self, UIName2ID.SOLPeakMatchItem, self._wtScoreDetailItemsBox, nil, item.label, item.value)
    end
  end
  if cache.rankName then
    self._wtMyRankText:SetText(cache.rankName)
  end
  local rankScoreForIcon = cache.rankScoreBegin
  if rankScoreForIcon then
    self._wtRankIcon:SetPeakIconByScore(rankScoreForIcon, false)
  else
    self._wtRankIcon:SetPeakIconNone()
  end
  local stars = cache.rankStars
  local starsDivided = cache.rankStarsDivided
  if stars and starsDivided then
    self._wtRankStar:SetRankStarNum(starsDivided, true)
    self._wtRankStar:SetRankStarState(stars)
  end
  if cache.rankLastStarPercent then
    self._wtRankProgressBar:SetPercent(cache.rankLastStarPercent)
  end
  if cache.rankCurrStarScore and cache.rankStarScoreTotal then
    self._wtRankProgressText:SetText(string.format("%d<customstyle color=\"C002\" size=\"Size_BoldTitle03\">/%d</>", math.floor(cache.rankCurrStarScore), math.floor(cache.rankStarScoreTotal)))
  end
  if cache.historyScoreTipText then
    self._wtRankScoreHistoryHBox:SelfHitTestInvisible()
  else
    self._wtRankScoreHistoryHBox:Collapsed()
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 623-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_UpdateRankDisplayForScore]
SOLPeakRankSettlementMain.UpdateRankDisplayForScore = function(self, score)
  local scoreInt = math.floor(score)
  local minorData = Module.Ranking:GetPeakMinorDataByScore(scoreInt)
  if not minorData then
    return
  end
  self._wtMyRankText:SetText(minorData.MinorRankName)
  local starsDivided = minorData.StarsDivided
  local stars = Module.Ranking:GetPeakStarNumByScore(scoreInt)
  local lastStarPercent = Module.Ranking:GetPeakLastStarPercentByScore(score)
  self._wtRankIcon:SetPeakIconByScore(scoreInt, false)
  if starsDivided then
    self._wtRankStar:SetRankStarNum(starsDivided, true)
  end
  if stars then
    self._wtRankStar:SetRankStarState(stars)
  end
  if lastStarPercent then
    self._wtRankProgressBar:SetPercent(lastStarPercent)
  end
  local currStarScore, starScoreTotal = RankInfoUtil.GetPeakStarScoreProgress(scoreInt)
  self._wtRankProgressText:SetText(string.format("%d<customstyle color=\"C002\" size=\"Size_BoldTitle03\">/%d</>", math.floor(currStarScore), math.floor(starScoreTotal)))
  loginfo("SOLPeakRankSettlementMain:_UpdateRankDisplayForScore", score, stars, currStarScore, starScoreTotal)
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 663-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_StartAnimation]
SOLPeakRankSettlementMain.StartAnimation = function(self)
  if self._pAnim then
    self._pAnim:Cancel()
  end
  local cache = self._dataCache
  if cache.settlementState ~= ESettlementState.Global then
    self._pAnim = nil
    return
  end
  local beginScore = cache.rankScoreBegin or 0
  local finalDelta = cache.rankScoreDelta or 0
  if finalDelta == 0 then
    self._pAnim = nil
    self:_JumpToAnimFinalState()
    return
  end
  local scoreDeltaPerTick = finalDelta / ANIM_TICK_STEPS
  loginfo("SOLPeakRankSettlementMain anim 1")
  self:_UpdateRankDisplayForScore(beginScore)
  local pAnim = Promise.CancellablePromise.New():UseDefaultCancel()
  self._pAnim = pAnim
  local pVideo = self:_PlayMajorRankUpVideoIfAny(beginScore, beginScore + finalDelta)
  pVideo = pVideo:Then(CreateCPlusCallBack(function()
    self._wtVideoComponent:Stop()
    self._wtVideoComponent:Collapsed()
  end, self))
  local chain = pVideo:Then(CreateCPlusCallBack(function()
    if pAnim:ShouldStop() then
      return Promise.NewRejected()
    end
    return self:PlayAnimThen(self.IntroAnim)
  end, self))
  chain = chain:Then(CreateCPlusCallBack(function()
    if pAnim:ShouldStop() then
      return Promise.NewRejected()
    end
    loginfo("SOLPeakRankSettlementMain anim 2")
    local tick = 0
    local prevStars = Module.Ranking:GetPeakStarNumByScore(beginScore)
    local audioEvent = finalDelta < 0 and DFMAudioRes.UISettlementBarDownLoop or DFMAudioRes.UISettlementBarLoop
    Facade.SoundManager:PlayUIAudioEvent(audioEvent)
    return Promise.TimerWhile(ANIM_TICK_INTERVAL, function()
      return pAnim:ShouldContinue() and tick < ANIM_TICK_STEPS
    end)(function()
      tick = tick + 1
      local currentScore = beginScore + scoreDeltaPerTick * tick
      self:_UpdateRankDisplayForScore(currentScore)
      local newStars = Module.Ranking:GetPeakStarNumByScore(math.floor(currentScore))
      if newStars ~= prevStars then
        Facade.SoundManager:PlayUIAudioEvent(finalDelta < 0 and DFMAudioRes.UISeasonDown or DFMAudioRes.UISeasonUp)
        prevStars = newStars
      end
    end)
  end, self))
  chain:PassThrough(pAnim)
  pAnim:Always(CreateCPlusCallBack(function()
    loginfo("SOLPeakRankSettlementMain anim final")
    self._pAnim = nil
    self:_JumpToAnimFinalState()
  end, self))
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 765-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_PlayMajorRankUpVideoIfAny]
SOLPeakRankSettlementMain.PlayMajorRankUpVideoIfAny = function(self, beginScore, finalScore)
  local beginMinor = Module.Ranking:GetPeakMinorDataByScore(beginScore)
  local finalMinor = Module.Ranking:GetPeakMinorDataByScore(finalScore)
  local beginMajor = beginMinor and beginMinor.MajorRankID or 0
  local finalMajor = finalMinor and finalMinor.MajorRankID or 0
  if beginMajor >= finalMajor then
    return Promise.NewResolved()
  end
  local videoKey = MajorRankVideoMap[finalMajor]
  if not videoKey or videoKey == "" then
    loginfo("SOLPeakRankSettlementMain:_PlayMajorRankUpVideoIfAny no video configured for major ", finalMajor)
    return Promise.NewResolved()
  end
  loginfo("SOLPeakRankSettlementMain:_PlayMajorRankUpVideoIfAny play ", videoKey, " major ", beginMajor, "->", finalMajor)
  self._wtVideoComponent:SelfHitTestInvisible()
  self._wtVideoComponent:Play(videoKey)
  return OnceListener.ListenLuaEventOnce(self._wtVideoComponent.evtOnMediaPlayEnd)
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 788-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_JumpToAnimFinalState]
SOLPeakRankSettlementMain.JumpToAnimFinalState = function(self)
  self:SkipAnimation(self.IntroAnim)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UISettlementBarLoop)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UISettlementBarDownLoop)
  local cache = self._dataCache
  local finalScore = (cache.rankScoreBegin or 0) + (cache.rankScoreDelta or 0)
  self:_UpdateRankDisplayForScore(finalScore)
  self:_CacheRankDisplayByScore(cache, finalScore)
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 807-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_JumpToNextStep]
SOLPeakRankSettlementMain.JumpToNextStep = function(self)
  if self._pAnim then
    self._pAnim:Cancel()
    self._pAnim = nil
    return
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 821-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_DbgMockTest]
SOLPeakRankSettlementMain.DbgMockTest = function(self, state)
  state = state or ESettlementState.Global
  local MockSOL = require("DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockingSOL")
  local settlementData, _, recordRes = MockSOL.GeneratePeakRankWithState(state)
  loginfo("SOLPeakRankSettlementMain._DbgMockTest state=", state)
  local uiData = SOLPeakRankSettlementMain.BuildUIData(settlementData, recordRes, 1, 5, nil)
  self:_BuildDataCache(uiData)
  self:_UpdateUI()
  self:_StartAnimation()
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 834-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_OnShowRankRuleTips]
SOLPeakRankSettlementMain.OnShowRankRuleTips = function(self)
  self:_OnHideRankRuleTips()
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 839-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_OnHideRankRuleTips]
SOLPeakRankSettlementMain.OnHideRankRuleTips = function(self)
  if self._rankRuleTipsHandle then
    Module.CommonTips:RemoveAssembledTips(self._rankRuleTipsHandle, self._wtRankRuleTipsAnchor)
    self._rankRuleTipsHandle = nil
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 846-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_OnShowRankScoreHistoryTips]
SOLPeakRankSettlementMain.OnShowRankScoreHistoryTips = function(self)
  self:_OnHideRankScoreHistoryTips()
  local text = self._dataCache and self._dataCache.historyScoreTipText
  if not text or text == "" then
    return
  end
  self._rankScoreHistoryTipsHandle = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {textContent = text, styleRowId = "C002"}
    }
  }, self._wtRankScoreHistoryTipsAnchor)
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 856-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:_OnHideRankScoreHistoryTips]
SOLPeakRankSettlementMain.OnHideRankScoreHistoryTips = function(self)
  if self._rankScoreHistoryTipsHandle then
    Module.CommonTips:RemoveAssembledTips(self._rankScoreHistoryTipsHandle, self._wtRankScoreHistoryTipsAnchor)
    self._rankScoreHistoryTipsHandle = nil
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 868-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:OnInitExtraData]
SOLPeakRankSettlementMain.OnInitExtraData = function(self, uiData)
  loginfo("SOLPeakRankSettlementMain.OnInitExtraData state=", tostring(uiData and uiData.settlementState), "reviewCur=", tostring(uiData and uiData.reviewCur), "reviewTotal=", tostring(uiData and uiData.reviewTotal))
  self:_BuildDataCache(uiData)
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 874-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:OnShowBegin]
SOLPeakRankSettlementMain.OnShowBegin = function(self)
  loginfo("SOLPeakRankSettlementMain.OnShowBegin settlementState=", tostring(self._dataCache and self._dataCache.settlementState or "nil"))
  if next(self._dataCache) then
    self:_UpdateUI()
    self:_StartAnimation()
  else
    logwarning("SOLPeakRankSettlementMain.OnShowBegin dataCache is empty, falling back to mock")
    self:_DbgMockTest(ESettlementState.Global)
  end
  if IsHD() then
    self._wtNextStepCSOB:AddJumpInputAction()
  end
end

-- Original source @SOLPeakRankSettlementMain.lua, lines 889-897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SOLPeakRankSettlementMain][string:OnHideBegin]
SOLPeakRankSettlementMain.OnHideBegin = function(self)
  loginfo("SOLPeakRankSettlementMain.OnHideBegin")
  self:_OnHideRankRuleTips()
  self:_OnHideRankScoreHistoryTips()
  self:_JumpToAnimFinalState()
  if IsHD() then
    self._wtNextStepCSOB:RemoveJumpInputAction()
  end
end

return SOLPeakRankSettlementMain
