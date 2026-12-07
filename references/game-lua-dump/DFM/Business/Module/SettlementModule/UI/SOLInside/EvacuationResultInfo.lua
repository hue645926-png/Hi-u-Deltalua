-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo
-- Debug sources: @EvacuationResultInfo.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EvacuationResultInfo = {}

-- Original source @EvacuationResultInfo.lua, lines 32-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:Ctor]
EvacuationResultInfo.Ctor = function(self)
  self._highLightKillList = {}
  self._highLighAchievementsList = {}
  self._wtMapInfoCP = self:Wnd("wtMapInfoCP", UIWidgetBase)
  self._wtStartTimeBox = self:Wnd("PlatformSizeBox_6", UIWidgetBase)
  self._wtMapDifficultyTB = self:Wnd("wtMapDifficultyTB", UITextBlock)
  self._wtMapNameTB = self:Wnd("wtMapNameTB", UITextBlock)
  self._wtResultTB = self:Wnd("wtResultTB", UITextBlock)
  self._wtPlaceOrDeathTipCP = self:Wnd("wtPlaceOrDeathTipCP", UIWidgetBase)
  self._wtTitleTB = self:Wnd("wtTitleTB", UITextBlock)
  self._wtDescTB = self:Wnd("wtDescTB", UITextBlock)
  self._wtPlayTimeTB = self:Wnd("wtPlayTimeTB", UITextBlock)
  self._wtPlayStartTimeTB = self:Wnd("wtPlayTimeTB_1", UITextBlock)
  self._wtMandelPSB = self:Wnd("wtMandelPSB", UIWidgetBase)
  self._wtCarryOutProfitPrice = self:Wnd("wtCarryOutProfitPrice", UITextBlock)
  self._wtGains = self:Wnd("wtGains", DFCommonButtonOnly)
  self._wtGains:Event("OnClicked", self._OpenSolGainDetailClicked, self)
  self._wtOpenKillDetailCBO = self:Wnd("wtOpenKillDetailCBO", DFCommonButtonOnly)
  self._wtOpenKillDetailCBO:Event("OnClicked", self._OnOpenKillDetailClicked, self)
  self._wtKillCountTB = self:Wnd("wtKillCountTB", UITextBlock)
  self._wtHighLightHB = self:Wnd("wtHighLightHB", UIWidgetBase)
  self._wtHighLightTitleTB = self:Wnd("wtHighLightTitleTB", UITextBlock)
  self._wtChangeHighLightWB = self:Wnd("wtChangeHighLightWB", DFCommonButtonOnly)
  self._wtChangeHighLightWB:Event("OnClicked", self._OnChangeHighLightClicked, self)
  self._wtHightLightKillSB = self:Wnd("wtHightLightKillSB", UIWidgetBase)
  self._wtHighLightAchievementSGB = UIUtil.WndScrollBox(self, "wtHighLightAchievementBox", self._OnGetHighLightAchievementsCount, self._OnProcessHighLightAchievementsWidget)
  if IsHD() then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  else
    self._wtFlowBtnHB = self:Wnd("wtFlowBtnHB", UIWidgetBase)
    self._wtPreFlowWB = self:Wnd("wtPreFlowWB", DFCommonButtonOnly)
    self._wtNextFlowWB = self:Wnd("wtNextFlowWB", DFCommonButtonOnly)
    self._wtNextFlowWB:Event("OnClicked", self._OnNextFlowClicked, self)
    self._wtEvacuateTeachingWB = self:Wnd("wtEvacuateTeachingWB", DFCommonButtonOnly)
    self._wtEvacuateTeachingWB:Event("OnClicked", self._OnPlayEvacuateTeachingBtnClick, self)
    self._wtEvacuateTeachingWB:Collapsed()
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  end
  self._wtHeroCardWB = self:Wnd("wtHeroCardWB", HeroCommonCardBase)
  self._wtHeroCardWB._dontClearLuaInject = true
  self._wtShareWB = self:Wnd("wtShareWB", UIWidgetBase)
  self._wtShareTipCP = self._wtShareWB:Wnd("DFCanvasPanel_ShareTips", UIWidgetBase)
  self._wtShareTip = self._wtShareWB:Wnd("RichTextBlock", UITextBlock)
  self._wtShareBtn = self._wtShareWB:Wnd("wtShareBtn", DFCommonButtonOnly)
  self._wtShareBtn:Event("OnClicked", self._OnShareBtnClicked, self)
  self._bNoKillArray = false
  Module.CommonBar:RegStackUIDefaultEsc(self, false)
  self._wtBgImage = self:Wnd("DFImage_156", UIImage)
end

-- Original source @EvacuationResultInfo.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:OnOpen]
EvacuationResultInfo.OnOpen = function(self)
  logerror("EvacuationResultInfo:OnOpen()")
end

-- Original source @EvacuationResultInfo.lua, lines 101-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:OnShowBegin]
EvacuationResultInfo.OnShowBegin = function(self)
  self:_PlayOpenUIAudio()
  if not IsHD() then
    self._wtEvacuateTeachingWB:Collapsed()
  end
  Module.Guide:SetIsEvacuateTeachingPlaying()
  Module.Settlement.Config.Events.evtEvacuationResultInfoOnShowBegin:Invoke()
  logerror("EvacuationResultInfo:OnShowBegin()")
  self:_SetSettlementInfo()
  self:_SetHighLight()
  self:_FindFlow()
  self:_SetFlowBtn()
  self:_InitShareBtn()
  self.subMode = setdefault(self.subMode, 1)
  local isPeakRank = self.subMode == Module.Settlement.Config.SOLEscapeResultType.PeakRank
  self:SetPeak(isPeakRank)
  local overrideBgPath
  if Module.Settlement:CheckIsRebornBossTypeSaeedPath() then
    overrideBgPath = Module.Settlement.Config.EvacuateBgImage.Saeed
  elseif isPeakRank then
    overrideBgPath = Module.Settlement.Config.EvacuateBgImage.PeakRank
  end
  if overrideBgPath then
    loginfo("EvacuationResultInfo:OnShowBegin bg path=", overrideBgPath)
    self._wtBgImage:AsyncSetImagePath(overrideBgPath, true)
  end
end

-- Original source @EvacuationResultInfo.lua, lines 136-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:OnHideBegin]
EvacuationResultInfo.OnHideBegin = function(self)
  if IsHD() and self._NavConfigHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigHandler)
    self._NavConfigHandler = nil
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
  end
end

-- Original source @EvacuationResultInfo.lua, lines 147-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:OnShow]
EvacuationResultInfo.OnShow = function(self)
  self:AddLuaEvent(Module.Share.Config.Events.evtShareFlowFinish, self._InitShareBtn, self)
  if not IsHD() then
    Module.CommonBar:SetTopBarVisible(false)
    self._wtEvacuateTeachingWB:Collapsed()
  end
  logerror("EvacuationResultInfo:OnShow()")
  self:_SetFlowBtn()
  self:_SetPcFlowBtn()
end

-- Original source @EvacuationResultInfo.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:OnHide]
EvacuationResultInfo.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @EvacuationResultInfo.lua, lines 167-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:OnClose]
EvacuationResultInfo.OnClose = function(self)
  self:RemoveAllLuaEvent()
  if SettlementLogic.NeedToUnLoadMap() then
    settlementMgrIns:SetLowFrequency()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_PlayOpenUIAudio]
EvacuationResultInfo.PlayOpenUIAudio = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UISettlementPopup)
end

-- Original source @EvacuationResultInfo.lua, lines 178-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetPcFlowBtn]
EvacuationResultInfo.SetPcFlowBtn = function(self)
  if IsHD() then
    Module.CommonBar:RecoverBottomBarInputSummaryList()
    local summaryList = {}
    logerror("EvacuationResultInfo:_SetPcFlowBtn()")
    if self._nextFlowUINavID then
      table.insert(summaryList, {
        actionName = "SOLSettlementNext",
        func = CreateCallBack(self._OnNextFlowClicked, self)
      })
    else
      table.insert(summaryList, {
        actionName = "SOLSettlementBackLobby",
        func = CreateCallBack(self._OnNextFlowClicked, self)
      })
    end
    if settlementMgrIns:HasTeamMemberWatchFight() and not Module.Settlement.Field:GetCurMapIsUnload() and not Module.Settlement.Field:GetSOLEliminationReplay() then
      loginfo("EvacuationResultInfo:_SetPcFlowBtn()  SOLSettlementWatchBattle")
      table.insert(summaryList, {
        actionName = "SOLSettlementWatchBattle",
        func = CreateCallBack(self._OnWatchBattleClicked, self)
      })
    elseif self._preFlowUINavID then
      table.insert(summaryList, {
        actionName = "SOLSettlementPre",
        func = CreateCallBack(self._JumpToPreStep, self)
      })
    end
    table.insert(summaryList, {
      actionName = "Settlement_GetInfo",
      func = CreateCallBack(self._OpenGetDetailInfo, self)
    })
    table.insert(summaryList, {
      actionName = "Settlement_OpenKillDetail",
      func = CreateCallBack(self._ShortcutEventOnOpenKillDetail, self)
    })
    if Module.Settlement:CheckSOLTeachingVideoCanPlay() then
      table.insert(summaryList, {
        actionName = "SettlementEvacuateTeaching",
        func = CreateCallBack(self._OnPlayEvacuateTeachingBtnClick, self)
      })
    end
    if self._wtChangeHighLightWB:IsVisible() and #self._highLightKillList ~= 0 and #self._highLighAchievementsList ~= 0 then
      table.insert(summaryList, {
        actionName = "Settlement_ToggleDisplayInfo",
        func = CreateCallBack(self._ShortcutEventOnChangeHighLightClicked, self)
      })
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
    if not self._NavConfigHandler then
      self._NavConfigHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    end
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtHighLightAchievementSGB, self, "Hittest")
      self._wtNavGroup:AddNavWidgetToArray(self._wtHighLightAchievementSGB)
      self._wtNavGroup:SetScrollRecipient(self._wtHighLightAchievementSGB)
      self._wtNavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    end
  end
end

-- Original source @EvacuationResultInfo.lua, lines 235-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetSettlementInfo]
EvacuationResultInfo.SetSettlementInfo = function(self)
  loginfo("EvacuationResultInfo:_SetSettlementInfo")
  self:_SetMatchInfo()
  self:_SetPlayerInfo()
end

-- Original source @EvacuationResultInfo.lua, lines 245-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetMatchInfo]
EvacuationResultInfo.SetMatchInfo = function(self)
  self._wtMapInfoCP:Collapsed()
  self._wtStartTimeBox:Collapsed()
  local matchInfo = Server.SettlementServer:GetSettlementMatchInfo()
  if not matchInfo or matchInfo.match_type == EDSMatchType.kDSMatchTypeGuide then
    return
  end
  self.subMode = Server.SettlementServer:GetSOLData():SubModeCategory()
  local time = TimeUtil.TransTimestamp2MMDDHHMMStr(matchInfo.start_time)
  self._wtPlayStartTimeTB:SetText(time)
  self._wtStartTimeBox:SelfHitTestInvisible()
  self._wtMapNameTB:SetText(Module.GameMode:GetShortMapNameByMatchModeId(matchInfo.mode_info.match_mode_id))
  self._wtMapDifficultyTB:SetText(Module.GameMode:GetSubModeNameByMatchModeId(matchInfo.mode_info.match_mode_id, false))
  self._wtMapInfoCP:SelfHitTestInvisible()
end

-- Original source @EvacuationResultInfo.lua, lines 264-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetPlayerInfo]
EvacuationResultInfo.SetPlayerInfo = function(self)
  local _d = Server.SettlementServer:GetSOLData()
  local playerInfo = _d and _d.PlayerInfo and _d:PlayerInfo()
  if not playerInfo then
    return
  end
  self:_SetBasicInfo(playerInfo.basic_info)
  self:_SetEndGameInfo(playerInfo.end_game)
  self:_SetGameAchievements(playerInfo.game_achievements)
  if playerInfo.money_paper and playerInfo.money_paper > 0 then
    self:_SetRecoveryInfo()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 282-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetBasicInfo]
EvacuationResultInfo.SetBasicInfo = function(self, basicInfo)
  if not basicInfo then
    return
  end
  loginfo("EvacuationResultInfo:_SetBasicInfo")
  self._wtHeroCardWB:SetPlayerName(basicInfo.game_nick)
  local PlayerTitleInfo
  local controller = UGameplayBlueprintHelper.GetLocalGPPlayerController(self)
  if isvalid(controller) then
    local playerState = controller.PlayerState
    if isvalid(playerState) then
      if playerState.Uin == basicInfo.player_id then
        PlayerTitleInfo = playerState:GetCurPlayerTitleInfo()
      else
        loginfo("EvacuationResultInfo:_SetBasicInfo playerState.Uin~=basicInfo.player_id", playerState.Uin, basicInfo.player_id)
      end
    else
      loginfo("EvacuationResultInfo:_SetBasicInfo playerState is invalid")
    end
  else
    loginfo("EvacuationResultInfo:_SetBasicInfo controller is invalid")
  end
  PlayerTitleInfo = PlayerTitleInfo or Module.Settlement.Field.playerUin2TitleInfo[basicInfo.player_id]
  if not PlayerTitleInfo then
    loginfo("EvacuationResultInfo:_SetBasicInfo no PlayerTitleInfo")
    return
  end
  loginfo("EvacuationResultInfo:_SetBasicInfo PlayerTitleInfo=", PlayerTitleInfo.PlayerTitle, PlayerTitleInfo.RankAdcode, PlayerTitleInfo.RankNo, PlayerTitleInfo.BattlePassLevel)
  self._wtHeroCardWB:UpdateTitleInfo(nil, PlayerTitleInfo.PlayerTitle, PlayerTitleInfo.RankAdcode, PlayerTitleInfo.RankNo, PlayerTitleInfo.BattlePassLevel)
end

-- Original source @EvacuationResultInfo.lua, lines 317-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetGameAchievements]
EvacuationResultInfo.SetGameAchievements = function(self, gameAchievements)
  self._highLighAchievementsList = {}
  local achievementList1 = {}
  local achievementList2 = {}
  for _, item in ipairs(gameAchievements) do
    local aid = item.id
    local config = achievementTable[aid]
    if config and config.IsEnable > 0 then
      if #config.Model == 1 and config.Model[1] == 1 and config.Showtype == 2 then
        table.insert(achievementList1, {
          id = item.id,
          name = config.Name,
          order = config.order
        })
      else
        table.insert(achievementList2, {
          id = item.id,
          name = config.Name,
          order = config.order
        })
      end
    else
      loginfo("EvacuationResultInfo:_SetGameAchievements no config", item.id)
    end
  end
  table.sort(achievementList1, function(a, b)
    return a.order < b.order
  end)
  table.sort(achievementList2, function(a, b)
    return a.order < b.order
  end)
  local needSeparator = 0 < #achievementList1 and 0 < #achievementList2
  self._highLighAchievementsList = achievementList1
  if needSeparator then
    table.insert(self._highLighAchievementsList, {id = -1})
  end
  for _, item in ipairs(achievementList2) do
    table.insert(self._highLighAchievementsList, {
      id = item.id,
      name = item.name
    })
  end
end

-- Original source @EvacuationResultInfo.lua, lines 388-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetEndGameInfo]
EvacuationResultInfo.SetEndGameInfo = function(self, endGameInfo)
  if not endGameInfo then
    return
  end
  loginfo("EvacuationResultInfo:_SetEndGameInfo")
  self.subMode = setdefault(self.subMode, 1)
  if endGameInfo.type == EGspPlayerResultType.kGspPlayerResultEscaped then
    self._escaped = true
    self._wtResultTB:SetText(SettlementUtil.GetResultTextBySOLSubmodeAndResultType(self.subMode, endGameInfo.type))
    self._wtTitleTB:SetText(Module.Settlement.Config.EscapeInfoType2Text[1])
    self._wtDescTB:SetText(settlementMgrIns:Read4Buffer(endGameInfo.extraction_location))
  else
    self:BPSetType(1)
    if endGameInfo.type == EGspPlayerResultType.kGspPlayerResultKilled then
      self._wtResultTB:SetText(SettlementUtil.GetResultTextBySOLSubmodeAndResultType(self.subMode, endGameInfo.type))
      self:_SetDeathInfo(endGameInfo.death_info)
    else
      self._wtPlaceOrDeathTipCP:Collapsed()
      self._wtResultTB:SetText(SettlementUtil.GetResultTextBySOLSubmodeAndResultType(self.subMode, endGameInfo.type))
    end
  end
  self._wtPlayTimeTB:SetText(TimeUtil.GetSecondsFormatHHMMSSString(endGameInfo.play_time))
  self:_SetMandelVisible(endGameInfo.blue_print_special_id)
  self._wtCarryOutProfitPrice:SetText(MathUtil.GetNumberFormatStr(endGameInfo.carry_out_profit_price + endGameInfo.cost_price))
  self:_SetHeroInfo(endGameInfo.hero)
  self:_SetKillArray(endGameInfo.kill_array)
  if DFHD_LUA == 1 then
    local SOLSettlementInfoFromView = FHighlightMomentSOLSettlementInfoFromView()
    for k, v in pairs(self._highLightKillList) do
      SOLSettlementInfoFromView.HighlightKillPlayers:Add(tostring(v.playerId))
      SOLSettlementInfoFromView.HighlightKillPlayers:Add(tostring(v.gameNick))
    end
    local highLightMomentMgr = UHighlightMomentMgr.Get(GetWorld())
    if isvalid(highLightMomentMgr) then
      highLightMomentMgr:SetSOLSettlemtnInfosFromView(SOLSettlementInfoFromView)
    end
  end
end

-- Original source @EvacuationResultInfo.lua, lines 439-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetRecoveryInfo]
EvacuationResultInfo.SetRecoveryInfo = function(self)
  local batchInfo = Module.Recovery:GetLatestBatchInfo()
  local iconRtStr = ECurrencyClientType2RichIconTxt[ECurrencyClientType.OnlyUnBind]
  if Server.RecoveryServer:IsInRecoveryState(true) and batchInfo then
    local gain, recovered = Module.Recovery:GetTotalBatchAmount(batchInfo)
    if Module.Recovery:HasBatchRecoveredAll(batchInfo) then
      Module.CommonTips:ShowSimpleTip(string.format(ServerTipCode.SettlementRecoveryAll, iconRtStr, gain, iconRtStr, recovered), 4)
    else
      Module.CommonTips:ShowSimpleTip(string.format(ServerTipCode.SettlementRecovery, iconRtStr, gain, iconRtStr, recovered), 4)
    end
    Module.Recovery:ClearBatchInfo()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 469-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetMandelVisible]
EvacuationResultInfo.SetMandelVisible = function(self, bluePrintSpecialId)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtMandelPSB)
  if not bluePrintSpecialId or bluePrintSpecialId == 0 then
    return
  end
  local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.EvacuationDecipher, self._wtMandelPSB)
  local uiIns = getfromweak(weakIns)
  if not uiIns then
    return
  end
  local mandelText = uiIns:Wnd("wtMandelTB", UITextBlock)
  if not mandelText then
    return
  end
  local sourceType = Server.SettlementServer:GetSettlementInfoSource()
  loginfo("Display mandel text ", sourceType)
  if sourceType == ESettlementNtf.SNTF_SOLChallenge then
    mandelText:SetText(Module.Settlement.Config.Loc.BringOutSOLChallengeSuccess)
  else
    mandelText:SetText(Module.Settlement.Config.Loc.BringOutMandelSuccess)
  end
end

-- Original source @EvacuationResultInfo.lua, lines 493-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetHeroInfo]
EvacuationResultInfo.SetHeroInfo = function(self, heroInfo)
  if not heroInfo then
    return
  end
  self._wtHeroCardWB:SetCardInfoByAccessories(heroInfo.accessories, heroInfo.hero_id)
end

-- Original source @EvacuationResultInfo.lua, lines 504-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetKillArray]
EvacuationResultInfo.SetKillArray = function(self, killArray)
  if not killArray or #killArray == 0 then
    self._bNoKillArray = true
    return
  end
  self._bNoKillArray = false
  local tmpHighLightKillList = {}
  local killNum = 0
  for _, value in pairs(killArray) do
    if value.enemy_type == EGspEnemyType.kGspEnemyTypePlayer then
      if IsPS5Family() then
        local playerOnlineId = self:GetPS5OnlineIdByOpenId(value.player.player_id)
        if playerOnlineId ~= nil then
          table.insert(tmpHighLightKillList, {
            gameNick = playerOnlineId,
            rankScore = value.player.rank_match_score,
            teamSeqNo = value.player.team_seqno
          })
        else
          table.insert(tmpHighLightKillList, {
            gameNick = value.player.game_nick,
            rankScore = value.player.rank_match_score,
            teamSeqNo = value.player.team_seqno
          })
        end
      else
        table.insert(tmpHighLightKillList, {
          gameNick = value.player.game_nick,
          rankScore = value.player.rank_match_score,
          teamSeqNo = value.player.team_seqno
        })
      end
      killNum = killNum + 1
    elseif value.enemy_type == EGspEnemyType.kGspEnemyTypePlayerAI then
      killNum = killNum + 1
      table.insert(tmpHighLightKillList, {
        gameNick = value.ai.game_nick,
        rankScore = value.ai.rank_match_score,
        teamSeqNo = value.player and value.player.team_seqno,
        playerId = value.player and value.player.player_id
      })
    end
  end
  self._wtKillCountTB:SetText(killNum)
  table.sort(tmpHighLightKillList, Sort.Preferenced({
    Sort.MatchCriteria(function(x)
      return x.rankScore ~= nil
    end),
    Sort.ByField("rankScore", nil, true)
  }))
  local isPeakRank = self.subMode == Module.Settlement.Config.SOLEscapeResultType.PeakRank
  local teamRankTextMap = isPeakRank and RankInfoUtil.BuildPeakTeamRankTextMap(killArray) or nil
  self._highLightKillList = {}
  for key = 1, math.min(3, #tmpHighLightKillList) do
    local entry = tmpHighLightKillList[key]
    local rankName, stars = self:_CalculateRankNameAndStars(entry.rankScore)
    local teamRank
    if teamRankTextMap and entry.teamSeqNo then
      teamRank = teamRankTextMap[entry.teamSeqNo]
    end
    table.insert(self._highLightKillList, {
      gameNick = entry.gameNick,
      rankName = rankName,
      stars = stars,
      teamRank = teamRank
    })
  end
end

-- Original source @EvacuationResultInfo.lua, lines 559-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_CalculateRankNameAndStars]
EvacuationResultInfo.CalculateRankNameAndStars = function(self, rankScore)
  if not (rankScore and rankingMinorRanksTable and rankingRankConstantsTable) or rankScore == 0 then
    return nil
  end
  for _, value in pairs(rankingMinorRanksTable) do
    if rankScore >= value.MinScore then
      if value.MaxScore == 0 then
        return value.RankName, math.ceil((rankScore - value.MinScore + 1) / (rankingRankConstantsTable[1] and rankingRankConstantsTable[1].Value or 50))
      end
      if rankScore <= value.MaxScore then
        return value.RankName
      end
    end
  end
  return nil
end

-- Original source @EvacuationResultInfo.lua, lines 579-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetDeathInfo]
EvacuationResultInfo.SetDeathInfo = function(self, deathInfo)
  if not deathInfo then
    return
  end
  local gameNick
  if deathInfo.player and deathInfo.player.game_nick ~= "" then
    gameNick = deathInfo.player.game_nick
  elseif deathInfo.ai and deathInfo.ai.game_nick ~= "" then
    gameNick = deathInfo.ai.game_nick
  end
  if gameNick then
    self._wtTitleTB:SetText(Module.Settlement.Config.EscapeInfoType2Text[3])
    if deathInfo.reason == EGspPlayerDeathReason.kGspPlayerDeathReasonKilledByBoss then
      self._wtDescTB:SetText(string.format(ServerTipCode.Boss, settlementMgrIns:Read4Buffer(gameNick)))
    else
      self._wtDescTB:SetText(settlementMgrIns:Read4Buffer(gameNick))
    end
  else
    self._wtTitleTB:SetText(Module.Settlement.Config.EscapeInfoType2Text[4])
    self:_SetAccidentInfo(deathInfo.accident)
  end
  if IsPS5Family() and deathInfo.player and deathInfo.player.game_nick ~= "" then
    local playerOnlineId = self:GetPS5OnlineIdByOpenId(deathInfo.player.player_id)
    if playerOnlineId ~= nil then
      self._wtDescTB:SetText(playerOnlineId)
    end
  end
end

-- Original source @EvacuationResultInfo.lua, lines 617-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetAccidentInfo]
EvacuationResultInfo.SetAccidentInfo = function(self, accidentInfo)
  if Module.Settlement.Config.AccidentType2AccidentName[accidentInfo.accident_type] then
    self._wtDescTB:SetText(Module.Settlement.Config.AccidentType2AccidentName[accidentInfo.accident_type])
  else
    self._wtDescTB:SetText(Module.Settlement.Config.AccidentType2AccidentName[EGspAccidentType.kGspAccidentUnKnown])
  end
end

-- Original source @EvacuationResultInfo.lua, lines 625-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnOpenKillDetailClicked]
EvacuationResultInfo.OnOpenKillDetailClicked = function(self)
  local matchInfo = Server.SettlementServer:GetSettlementMatchInfo()
  if not matchInfo then
    return
  end
  local playerId = Server.AccountServer:GetPlayerId()
  if IsHD() then
    Facade.UIManager:AsyncShowUI(UIName2ID.SolSettlementDetailPanelHD, nil, nil, matchInfo, playerId, 2)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SolSettlementDetailPanel, nil, nil, matchInfo, playerId, 2)
  end
end

-- Original source @EvacuationResultInfo.lua, lines 639-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OpenSolGainDetailClicked]
EvacuationResultInfo.OpenSolGainDetailClicked = function(self)
  local matchInfo = Server.SettlementServer:GetSettlementMatchInfo()
  if not matchInfo then
    return
  end
  local playerId = Server.AccountServer:GetPlayerId()
  if IsHD() then
    Facade.UIManager:AsyncShowUI(UIName2ID.SolSettlementDetailPanelHD, nil, nil, matchInfo, playerId, 1)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SolSettlementDetailPanel, nil, nil, matchInfo, playerId, 1)
  end
end

-- Original source @EvacuationResultInfo.lua, lines 653-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetHighLight]
EvacuationResultInfo.SetHighLight = function(self)
  if #self._highLightKillList == 0 and #self._highLighAchievementsList == 0 then
    return
  end
  if #self._highLightKillList == 0 or #self._highLighAchievementsList == 0 then
    self._wtChangeHighLightWB:Collapsed()
  end
  if #self._highLightKillList ~= 0 then
    self._isHighLightKillShow = true
    Facade.UIManager:ClearSubUIByParent(self, self._wtHightLightKillSB)
    for _, value in ipairs(self._highLightKillList) do
      Facade.UIManager:AddSubUI(self, UIName2ID.SettlementHighLightKillItem, self._wtHightLightKillSB, nil, value)
    end
  end
  self._wtHighLightAchievementSGB:RefreshAllItems()
  self:_RefreshHighLight()
  self._wtHighLightHB:Visible()
end

-- Original source @EvacuationResultInfo.lua, lines 679-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnChangeHighLightClicked]
EvacuationResultInfo.OnChangeHighLightClicked = function(self)
  self._isHighLightKillShow = not self._isHighLightKillShow
  self:_RefreshHighLight()
end

-- Original source @EvacuationResultInfo.lua, lines 685-695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_RefreshHighLight]
EvacuationResultInfo.RefreshHighLight = function(self)
  if self._isHighLightKillShow then
    self._wtHighLightTitleTB:SetText(Module.Settlement.Config.Loc.HighLightKill)
    self._wtHighLightAchievementSGB:Collapsed()
    self._wtHightLightKillSB:Visible()
  else
    self._wtHighLightTitleTB:SetText(Module.Settlement.Config.Loc.HighLightAchievements)
    self._wtHightLightKillSB:Collapsed()
    self._wtHighLightAchievementSGB:Visible()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 697-699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnGetHighLightAchievementsCount]
EvacuationResultInfo.OnGetHighLightAchievementsCount = function(self)
  return #self._highLighAchievementsList
end

-- Original source @EvacuationResultInfo.lua, lines 701-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnProcessHighLightAchievementsWidget]
EvacuationResultInfo.OnProcessHighLightAchievementsWidget = function(self, idx, widget)
  widget:SetInfo(self._highLighAchievementsList[idx + 1])
end

-- Original source @EvacuationResultInfo.lua, lines 705-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_FindFlow]
EvacuationResultInfo.FindFlow = function(self)
  self._preFlowUINavID = Module.Settlement:GetGameSettlementPreUIID(self.UINavID)
  self._nextFlowUINavID = Module.Settlement:GetGameSettlementNextUIID(self.UINavID)
end

-- Original source @EvacuationResultInfo.lua, lines 710-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_SetFlowBtn]
EvacuationResultInfo.SetFlowBtn = function(self)
  if not IsHD() then
    if Module.Settlement:CheckSOLTeachingVideoCanPlay() then
      self._wtEvacuateTeachingWB:Visible()
    else
      self._wtEvacuateTeachingWB:Collapsed()
    end
    if self._nextFlowUINavID then
      self._wtNextFlowWB:SetMainTitle(Module.Settlement.Config.Loc.JumpToNextFlow)
    end
    self._wtPreFlowWB:Visible()
    self._wtPreFlowWB:RemoveEvent("OnClicked")
    if settlementMgrIns:HasTeamMemberWatchFight() and not Module.Settlement.Field:GetCurMapIsUnload() and not Module.Settlement.Field:GetSOLEliminationReplay() then
      self._wtPreFlowWB:Event("OnClicked", self._OnWatchBattleBtnClicked, self)
      self._wtPreFlowWB:SetMainTitle(Module.Settlement.Config.Loc.WatchBattle)
      return
    elseif self._preFlowUINavID then
      self._wtPreFlowWB:Event("OnClicked", self._JumpToPreStep, self)
      self._wtPreFlowWB:SetMainTitle(Module.Settlement.Config.Loc.JumpToPreFlow)
      return
    end
    self._wtPreFlowWB:Collapsed()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 741-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnWatchBattleClicked]
EvacuationResultInfo.OnWatchBattleClicked = function(self)
  if Module.Guide:GetIsEvacuateTeachingPlaying() then
    return
  end
  self:_OnWatchBattleBtnClicked()
end

-- Original source @EvacuationResultInfo.lua, lines 749-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnNextFlowClicked]
EvacuationResultInfo.OnNextFlowClicked = function(self)
  if Module.Guide:GetIsEvacuateTeachingPlaying() then
    return
  end
  if not self:IsVisible() then
    return
  end
  Module.Guide.Config.EGuideEvent.evtOnGuideMsg:Invoke(EGuideMsgSig.EvacuationResultInfoNextFlowClicked)
  if self._nextFlowUINavID then
    if not Module.Settlement.Field:GetCurMapIsUnload() then
      Module.Settlement.Field:SetCurMapIsUnload(true)
      SettlementLogic.UnLoadCurrentMap()
    end
    loginfo("EvacuationResultInfo:_OnNextFlowClicked _nextFlowUINavID", self._nextFlowUINavID)
    Facade.UIManager:AsyncShowUI(self._nextFlowUINavID)
    return
  end
  loginfo("EvacuationResultInfo:_OnNextFlowClicked 6")
  Module.Settlement.Config.Events.evtSettlementEnd:Invoke()
end

-- Original source @EvacuationResultInfo.lua, lines 771-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_InitShareBtn]
EvacuationResultInfo.InitShareBtn = function(self)
  if IsHD() or PLATFORM_OPENHARMONY == 1 or not Module.Share:FuncPointUnLock(SwitchSystemID.SubShareSOLSettlementHighlightFace) then
    self._wtShareWB:Collapsed()
    return
  end
  local canTriggerFirstReward, itemId, itemNum = Module.Share:CanTriggerFirstReward()
  if not canTriggerFirstReward then
    self._wtShareTipCP:Collapsed()
    return
  end
  self._wtShareTip:SetText(string.format(Module.Settlement.Config.Loc.SOLShareTip, itemNum))
end

-- Original source @EvacuationResultInfo.lua, lines 787-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnShareBtnClicked]
EvacuationResultInfo.OnShareBtnClicked = function(self)
  local preScreenshotShare = CreateCallBack(function(self)
    self:_PreScreenshotShare()
  end, self)
  local afterScreenshotShare = CreateCallBack(function(self)
    self:_AfterScreenshotShare()
  end, self)
  Module.Share:ReqSimpleWatermarkScreenshot("RoleInfoPersonal", preScreenshotShare, afterScreenshotShare, Module.Share.Config.ESocialShareSceneEnum.EvacuationResultInfo)
end

-- Original source @EvacuationResultInfo.lua, lines 809-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_PreScreenshotShare]
EvacuationResultInfo.PreScreenshotShare = function(self)
  self._wtShareWB:Collapsed()
  self._wtFlowBtnHB:Collapsed()
end

-- Original source @EvacuationResultInfo.lua, lines 815-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_AfterScreenshotShare]
EvacuationResultInfo.AfterScreenshotShare = function(self)
  self._wtShareWB:Visible()
  self._wtFlowBtnHB:Visible()
  self:_InitShareBtn()
end

-- Original source @EvacuationResultInfo.lua, lines 822-835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnWatchBattleBtnClicked]
EvacuationResultInfo.OnWatchBattleBtnClicked = function(self)
  if not self:IsVisible() then
    return
  end
  if settlementMgrIns:HasTeamMemberWatchFight() then
    self:_RecoverBottomBarInputSummaryList()
    SettlementLogic._SettlementEnterSpectateMode()
  else
    self:_SetPcFlowBtn()
    self:_SetFlowBtn()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 837-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_RecoverBottomBarInputSummaryList]
EvacuationResultInfo.RecoverBottomBarInputSummaryList = function(self)
  if not IsHD() then
    return
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @EvacuationResultInfo.lua, lines 845-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_ShortcutEventOnOpenKillDetail]
EvacuationResultInfo.ShortcutEventOnOpenKillDetail = function(self)
  if not IsHD() then
    return
  end
  if self._wtOpenKillDetailCBO and self._wtOpenKillDetailCBO:IsVisible() then
    self._wtOpenKillDetailCBO:ButtonClick()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 856-863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OpenGetDetailInfo]
EvacuationResultInfo.OpenGetDetailInfo = function(self)
  if not IsHD() then
    return
  end
  if self._wtGains and self._wtGains:IsVisible() then
    self._wtGains:ButtonClick()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 865-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnOpenTip]
EvacuationResultInfo.OnOpenTip = function(self)
  if not IsHD() then
    return
  end
end

-- Original source @EvacuationResultInfo.lua, lines 872-880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_ShortcutEventOnChangeHighLightClicked]
EvacuationResultInfo.ShortcutEventOnChangeHighLightClicked = function(self)
  if not IsHD() then
    return
  end
  if self._wtChangeHighLightWB and self._wtChangeHighLightWB:IsVisible() then
    self._wtChangeHighLightWB:ButtonClick()
  end
end

-- Original source @EvacuationResultInfo.lua, lines 882-896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:GetPS5OnlineIdByOpenId]
EvacuationResultInfo.GetPS5OnlineIdByOpenId = function(self, openId)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      local PS5OnlineId = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(openId)
      if not string.isempty(PS5OnlineId) then
        return PS5OnlineId
      end
    end
  end
  return nil
end

-- Original source @EvacuationResultInfo.lua, lines 899-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_OnPlayEvacuateTeachingBtnClick]
EvacuationResultInfo.OnPlayEvacuateTeachingBtnClick = function(self)
  Module.Guide:PlayEvacuateTeaching(2)
end

-- Original source @EvacuationResultInfo.lua, lines 903-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuationResultInfo][string:_JumpToPreStep]
EvacuationResultInfo.JumpToPreStep = function(self)
  Facade.UIManager:CloseUI(self)
end

return EvacuationResultInfo
