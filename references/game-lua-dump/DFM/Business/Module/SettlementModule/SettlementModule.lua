-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementModule
-- Debug sources: @SettlementModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementModule = {}

-- Original source @SettlementModule.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:Ctor].<upvalue:xxwwinfo>
SettlementModule.Ctor = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @SettlementModule.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:ShowCampEmptyTips].<upvalue:xxwwerror>
SettlementModule.ShowCampEmptyTips = function(...)
  logerror("[xxww] @error@", ...)
end

-- Original source @SettlementModule.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:Ctor]
SettlementModule.Ctor__L61_65 = function(self)
  xxwwinfo("SettlementModule:Ctor")
  ItemOperaTool.bInSettlement = false
end

-- Original source @SettlementModule.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnInitModule]
SettlementModule.OnInitModule = function(self)
  SettlementLogic.AddListener()
  self:AddLuaEvent(BattlefieldEntryConfig.evtMainPanelShowBegin, self._OnBattlefieldEntryMainPanelShowBegin, self)
end

-- Original source @SettlementModule.lua, lines 76-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnUnLoadModule]
SettlementModule.OnUnLoadModule = function(self)
end

-- Original source @SettlementModule.lua, lines 79-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnDestroyModule]
SettlementModule.OnDestroyModule = function(self)
  xxwwinfo("SettlementModule:OnDestroyModule")
  SettlementLogic.RemoveListener()
  self:RemoveAllLuaEvent()
end

-- Original source @SettlementModule.lua, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnLoadingFrontend2Game]
SettlementModule.OnLoadingFrontend2Game = function(self)
  Server.SettlementServer:TakePeakMatchPendingData("PlayerIgnoreClear")
  loginfo("Clear PeakMatchPendingData: OnLoadingFrontend2Game")
end

-- Original source @SettlementModule.lua, lines 91-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_OnBattlefieldEntryMainPanelShowBegin]
SettlementModule.OnBattlefieldEntryMainPanelShowBegin = function(self)
  Server.SettlementServer:TakePeakMatchPendingData("PlayerIgnoreClear")
  loginfo("Clear PeakMatchPendingData: Switched to MP")
end

-- Original source @SettlementModule.lua, lines 102-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:SettlementFailShowTipsAndQuit]
SettlementModule.SettlementFailShowTipsAndQuit = function(self, DFMGamePlayerMode_unused)
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState or not isvalid(gameState) then
    return
  end
  local mainMode = gameState.DFMGamePlayerMode
  local subMode = gameState.DFMGamePlayerSubMode
  if Server.SettlementServer._blockTimedRetryPath then
    xxwwinfo("SettlementModule:SettlementFailShowTipsAndQuit skip because get ntf")
    return
  end
  if Facade.GameFlowManager:IsInOBMode(false) then
    xxwwinfo("SettlementServer:SettlementFailShowTipsAndQuit obmode doesn't need settlement")
    return
  end
  if Server.SettlementServer:GetSettlementInfoSource() ~= ESettlementNtf.SNTF_NONE then
    return
  end
  if Module.Login:IsPlayerKickOut() then
    xxwwinfo("SettlementModule:SettlementFailShowTipsAndQuit skip because player is kick out")
    return
  end
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if currentGameFlow ~= EGameFlowStageType.Game and currentGameFlow ~= EGameFlowStageType.GameSettlement then
    xxwwinfo("SettlementModule:SettlementFailShowTipsAndQuit skip because currentGameFlow is", currentGameFlow)
    return
  end
  xxwwerror("SettlementModule.SettlementFailShowTipsAndQuit settlement timeout 2 fail! mainMode = ", mainMode, subMode)
  local settlementNtfMode
  if mainMode == EDFMGamePlayMode.GamePlayMode_SOL then
    local matchInfoMode = Server.MatchServer:GetMatchModeInfo()
    if matchInfoMode and matchInfoMode.game_rule == MatchGameRule.SOLChallengeRule then
      settlementNtfMode = ESettlementNtf.SNTF_SOLChallenge
    elseif subMode == EDFMGamePlaySubMode.GamePlaySubMode_Arena then
      settlementNtfMode = ESettlementNtf.SNTF_Arena
    else
      settlementNtfMode = ESettlementNtf.SNTF_SOL
    end
  elseif mainMode == EDFMGamePlayMode.GamePlayMode_Raid then
    settlementNtfMode = ESettlementNtf.SNTF_RAID
  elseif mainMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or mainMode == EDFMGamePlayMode.GamePlayMode_Conquest then
    settlementNtfMode = ESettlementNtf.SNTF_TDM
  end
  if not settlementNtfMode then
    xxwwerror("SettlementModule:SettlementFailShowTipsAndQuit settlementNtfMode is nil")
    SettlementLogic.ProcessFetchSettlementInfoFail()
    return
  end
  if IsConsole() then
    Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(Module.Settlement.Config.Loc.SettlementFail2Retry_Gen9, SettlementLogic.ProcessFetchSettlementInfoFail, Module.Settlement.Config.Loc.ReturnToTheLobby)
  else
    Module.CommonTips:ShowConfirmWindow(Module.Settlement.Config.Loc.SettlementFail2Retry, function()
      if not Server.SettlementServer._blockTimedRetryPath then
        Server.SettlementServer:FetchAndStartSettlement(nil, settlementNtfMode)
      else
        SettlementLogic.ProcessFetchSettlementInfoFail()
      end
    end, SettlementLogic.ProcessFetchSettlementInfoFail, Module.Settlement.Config.Loc.Settlement2SafeHouse, Module.Settlement.Config.Loc.SettlementRetry)
  end
end

-- Original source @SettlementModule.lua, lines 183-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:FirstDeathExitShowConfirmWindow]
SettlementModule.FirstDeathExitShowConfirmWindow = function(self, cppUIIns)
  Module.CommonTips:ShowConfirmWindow(Module.Settlement.Config.Loc.FirstDeathReturnTips, function()
    if isvalid(cppUIIns) then
      cppUIIns:OnExitOB()
    end
    if not IsHD() and InGameController:Get():IsRaid() then
      xxwwinfo("SettlementModule:FirstDeathExitShowConfirmWindow UECall_QuitGame")
      self:UECall_QuitGame()
    end
  end, nil, Module.Settlement.Config.Loc.cancel, Module.Settlement.Config.Loc.Confirm)
end

-- Original source @SettlementModule.lua, lines 202-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:RaidDeathExitShowConfirmWindow]
SettlementModule.RaidDeathExitShowConfirmWindow = function(self, cppUIIns)
  Module.CommonTips:ShowConfirmWindow(Module.Settlement.Config.Loc.RaidDeathReturnTips, function()
    if isvalid(cppUIIns) then
      cppUIIns:OnExitOB()
    end
    self:UECall_QuitGame()
  end, nil, Module.Settlement.Config.Loc.cancel, Module.Settlement.Config.Loc.Confirm)
end

-- Original source @SettlementModule.lua, lines 218-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnWatchFightReportVoiceBtnClick]
SettlementModule.OnWatchFightReportVoiceBtnClick = function(self, WatchPlayerUin, WatchPlayerName)
  xxwwinfo("SettlementModule:OnWatchFightReportVoiceBtnClick ", WatchPlayerUin, WatchPlayerName)
  Module.GVoice:ReportPlayer({WatchPlayerUin}, "")
end

-- Original source @SettlementModule.lua, lines 224-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnWatchFightReportBtnClick]
SettlementModule.OnWatchFightReportBtnClick = function(self, WatchPlayerUin, WatchPlayerName)
  xxwwinfo("SettlementModule:OnWatchFightReportBtnClick ", WatchPlayerUin, WatchPlayerName)
  local playerInfo = {
    player_id = WatchPlayerUin,
    nick_name = WatchPlayerName,
    player_type = Module.Report.Config.ReportPlayerType.Teammate
  }
  local reportScene = 3
  local matchId = Server.MatchServer:GetDsRoomId()
  local reportStr = ""
  local matchTime
  if Server.SettlementServer:GetSettlementMatchInfo() then
    matchTime = Server.SettlementServer:GetSettlementMatchInfo().start_time
  end
  local reportEntrance = ReportEntrance.ReportTeammateWatchFight
  local gameMode = EReportMode.ReportSol
  local reportEndCall
  xxwwinfo("SettlementModule:OnWatchFightReportBtnClick ReportPlayer")
  Module.Report:ReportPlayer(playerInfo, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall, {
    2,
    1,
    3
  })
end

-- Original source @SettlementModule.lua, lines 259-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnKillCamReplayReportBtnClick]
SettlementModule.OnKillCamReplayReportBtnClick = function(self, KillerPlayerUin, KillerName)
  xxwwinfo("SettlementModule:OnKillCamReplayReportBtnClick ", KillerPlayerUin, KillerName)
  local playerInfo = {
    player_id = KillerPlayerUin,
    nick_name = KillerName,
    player_type = Module.Report.Config.ReportPlayerType.Teammate
  }
  local reportScene = 3
  local matchId = Server.MatchServer:GetDsRoomId()
  local reportStr = ""
  local matchTime
  if Server.SettlementServer:GetSettlementMatchInfo() then
    matchTime = Server.SettlementServer:GetSettlementMatchInfo().start_time
  end
  local reportEntrance = ReportEntrance.ReportTeammateWatchFight
  local gameMode = EReportMode.ReportSol
  local reportEndCall
  xxwwinfo("SettlementModule:OnKillCamReplayReportBtnClick ReportPlayer")
  Module.Report:ReportPlayer(playerInfo, reportScene, matchId, reportStr, matchTime, reportEntrance, gameMode, reportEndCall, {
    2,
    1,
    3
  })
end

-- Original source @SettlementModule.lua, lines 293-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:ShowCampEmptyTips]
SettlementModule.ShowCampEmptyTips__L293_307 = function(self)
  xxwwerror("SettlementModule:ShowCampEmptyTips")
  if not VersionUtil.IsShipping() or VersionUtil.IsPreRelease() then
    Module.GCloudSDK:ShowCommonTip("这里卡结算是设计如此，因为对面阵营没人。开房间需要给对面阵营安排机器人或真人玩家，否则后台结算服务会报错。", "知道了", nil, true, nil, nil, true, false)
  end
end

-- Original source @SettlementModule.lua, lines 309-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:ShowRepeatTeamTips]
SettlementModule.ShowRepeatTeamTips = function(self)
  xxwwerror("SettlementModule:ShowRepeatTeamTips")
end

-- Original source @SettlementModule.lua, lines 325-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:PlayMPEndMusic]
SettlementModule.PlayMPEndMusic = function(self, bWin, avatarID)
  xxwwerror("SettlementModule:PlayMPEndMusic", bWin, avatarID)
  if bWin and avatarID and 0 < avatarID and Module.Hero:IsHighLevel(avatarID) then
    local musicName = Module.Hero:GetFashionMusicName(avatarID)
    if musicName and musicName ~= "" then
      xxwwerror("SettlementModule:PlayMPEndMusic musicName =", musicName)
      Facade.SoundManager:PlayIngameMusicByName(musicName)
    else
      xxwwerror("SettlementModule:PlayMPEndMusic musicName = nil")
    end
  end
end

-- Original source @SettlementModule.lua, lines 343-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:SetInSettlementing]
SettlementModule.SetInSettlementing = function(self, status)
  status = setdefault(status, false)
  if ItemOperaTool.bInSettlement ~= status then
    xxwwinfo("SettlementModule:SetInSettlementing", status)
    ItemOperaTool.bInSettlement = status
  end
end

-- Original source @SettlementModule.lua, lines 351-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetInSettlementing]
SettlementModule.GetInSettlementing = function(self)
  return ItemOperaTool.bInSettlement
end

-- Original source @SettlementModule.lua, lines 355-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:EnableCommonBar]
SettlementModule.EnableCommonBar = function()
  local p = Promise.New()
  Module.CommonBar:ShowTopBar(p.fResolve)
  if IsHD() then
    Module.CommonBar:ShowBottomBar(p.fResolve)
  end
  return p
end

-- Original source @SettlementModule.lua, lines 364-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnGameFlowChangeEnter]
SettlementModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  xxwwinfo("SettlementModule:OnGameFlowChangeEnter", gameFlowType)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.DiscardVTDecal 0", nil)
  if gameFlowType == EGameFlowStageType.Game then
    local settlementMgrIns = UDFMSettlementManager.Get(GetWorld())
    settlementMgrIns:NotifyACEInGame()
    LuaSubsystem:ReportEncData2CrashSight()
    self.Field.pingStatistics.AvgPing = 0
    self.Field.pingStatistics.SDPing = 0
    self.Field.pingStatistics.Over200msCounts = 0
    LogAnalysisTool.SetIsInGame(true)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.IngameSoundOn)
    local enteringEndedGame = false
    if Server.SettlementServer:GetAlreadySettlement() and Server.SettlementServer:SettlementDataReady() then
      local asSOLData = Server.SettlementServer:GetSettlementDataOfMode(ESettlementNtf.SNTF_SOL)
      local isGuide = asSOLData and asSOLData:IsGuide()
      enteringEndedGame = not isGuide
    end
    if enteringEndedGame then
      Server.SettlementServer:ResetAlreadySettlement()
      Module.Settlement.Config.Events.evtOnEnterEndedGame:Invoke()
      local gamePlayMode = InGameController:Get():GetGamePlayerMode()
      SettlementLogic.PromptEnterEndedGame():Then(function()
        logerror("Enter ended game: do settlement")
        if gamePlayMode == EDFMGamePlayMode.GamePlayMode_SOL then
          Server.SettlementServer:FetchAndStartSettlement(nil, ESettlementNtf.SNTF_SOL)
        elseif gamePlayMode == EDFMGamePlayMode.GamePlayMode_Raid then
          Server.SettlementServer:FetchAndStartSettlement(nil, ESettlementNtf.SNTF_RAID)
        end
      end, function()
        logerror("Enter ended game: skip settlement")
      end)
    end
    SettlementLogic.AddListenerToInGameDelegate()
    SettlementLogic.ClearLevelSequenceAndFocusLocation()
    SettlementLogic.EnsureSettlementCutSceneCacheAsync()
  elseif gameFlowType == EGameFlowStageType.GameSettlement then
    SettlementLogic._GameSettlementMainEntry(Server.SettlementServer:GetSettlementInfoSource())
  else
    SettlementLogic.ClearLevelSequenceAndFocusLocation()
    self.Field.matchReviewInfo = {}
    self.Field.fixedPointInfos = {}
    SettlementLogic.RemoveListenerToInGameDelegate()
  end
  Module.Settlement.Field.stubLevelSequenceRes:ClearAllResRefs()
  if IsHD() and gameFlowType == EGameFlowStageType.Lobby then
    Module.Settlement.Config.Events.evtStartToShowSettlement:Invoke()
  end
  Module.Settlement.Config.Events.evtOnGameFlowChangeEnterRelay:Invoke(gameFlowType)
end

-- Original source @SettlementModule.lua, lines 435-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnGameFlowChangeLeave]
SettlementModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  xxwwinfo("SettlementModule:OnGameFlowChangeLeave", gameFlowType)
  if gameFlowType == EGameFlowStageType.GameSettlement then
    self:CloseSettlementBackgroundVideo()
    Module.Settlement:SetInSettlementing(false)
    self.Field:ResetGameSettlementAll()
  end
  if gameFlowType == EGameFlowStageType.Game then
    local UDFMHudHelper = import("DFMHudHelper")
    if UDFMHudHelper.ClearBlackScreen then
      UDFMHudHelper.ClearBlackScreen(GetWorld())
    end
    LogAnalysisTool.SetIsInGame(false)
  end
  if gameFlowType == EGameFlowStageType.GameToSafeHouse then
    Server.HeroServer:_ShouldTriggerUnlockEvtImmediate(true)
  end
  if gameFlowType == EGameFlowStageType.GameToLobby then
    self:PreLoadSettlementPanelsInFlowChange()
  end
  if gameFlowType == EGameFlowStageType.GameToLobby or gameFlowType == EGameFlowStageType.GameToSafeHouse or gameFlowType == EGameFlowStageType.GameToLobbySOLChallenge then
    Server.HeroServer:_ShouldTriggerUnlockEvtImmediate(true)
    self:_ClearSettlementState()
  end
  Module.Chat:DestroySettlementChat()
  Module.Settlement.Config.Events.evtOnGameFlowChangeLeaveRelay:Invoke(gameFlowType)
end

-- Original source @SettlementModule.lua, lines 480-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:UECall_QuitGame]
SettlementModule.UECall_QuitGame = function(self)
  xxwwinfo("SettlementModule:UECall_QuitGame")
  Module.Settlement.Config.Events.evtSettlementEnd:Invoke()
end

-- Original source @SettlementModule.lua, lines 485-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:QuitGame]
SettlementModule.QuitGame = function(self)
  local PlayerSettlementComponent = Facade.GameFlowManager:GetPlayerSettlementComponent()
  if isvalid(PlayerSettlementComponent) then
    PlayerSettlementComponent:DoClientQuitGame()
    self:UECall_QuitGame()
  else
    xxwwinfo("SettlementModule:QuitGame PlayerSettlementComponent is not valid")
  end
end

-- Original source @SettlementModule.lua, lines 500-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:PreLoadSettlementPanelsInFlowChange]
SettlementModule.PreLoadSettlementPanelsInFlowChange = function(self)
  if Facade.UIManager:GetIsLowMemoryState() then
    return
  end
  local EPreLoadSettlementPanelList = {
    [ESettlementNtf.SNTF_NONE] = {
      UIName2ID.MPExpAndWeaponMain,
      UIName2ID.PathOfGrowthLevelUpPanel,
      UIName2ID.BattlePassSettlement,
      UIName2ID.MandelBrickGainPop
    },
    [ESettlementNtf.SNTF_TDM] = {
      UIName2ID.MPExpAndWeaponMain,
      UIName2ID.PathOfGrowthLevelUpPanel,
      UIName2ID.MPRankSettlement,
      UIName2ID.MPTopTournamentSettlement,
      UIName2ID.BattlePassSettlement,
      UIName2ID.MandelBrickGainPop
    },
    [ESettlementNtf.SNTF_SOL] = {
      UIName2ID.SOLRankSettlement,
      UIName2ID.BattlePassSettlement,
      UIName2ID.SOLUnlockWeapons
    },
    [ESettlementNtf.SNTF_Arena] = {
      UIName2ID.PathOfGrowthLevelUpPanel,
      UIName2ID.BattlePassSettlement
    }
  }
  local source = Server.SettlementServer:GetSettlementInfoSource()
  Facade.UIManager:PreloadLoadingUIAssetList(EPreLoadSettlementPanelList[source])
end

-- Original source @SettlementModule.lua, lines 532-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_PreLoadItemIcon]
SettlementModule.PreLoadItemIcon = function(self)
  if Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_TDM then
    local _d = Server.SettlementServer:GetTDMData()
    local mpSettlemengInfo = _d and _d.protoData
    if mpSettlemengInfo and mpSettlemengInfo.tdm_data and mpSettlemengInfo.tdm_data.weapon_change and #mpSettlemengInfo.tdm_data.weapon_change ~= 0 then
      local delayTime = 0
      for _, value in pairs(mpSettlemengInfo.tdm_data.weapon_change) do
        local items = Server.InventoryServer:GetItemsById(value.ID, ESlotGroup.MPApply)
        if items and items[1] then
          Timer.DelayCall(delayTime, function()
            RuntimeIconTool.PreLoadItemIcon(items[1])
          end, self)
          delayTime = delayTime + 0.025
        end
      end
    end
  end
end

-- Original source @SettlementModule.lua, lines 564-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:InvokeGameNotifyCloseNetDirver]
SettlementModule.InvokeGameNotifyCloseNetDirver = function(self)
  SettlementLogic.InvokeGameNotifyCloseNetDirver()
end

-- Original source @SettlementModule.lua, lines 568-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:TriggerCreateChat]
SettlementModule.TriggerCreateChat = function(self)
  if Server.SettlementServer:GetSettlementInfoSource() == ESettlementNtf.SNTF_TDM or Module.GVoice:IsCommanderGameMode() then
    Module.Chat:DestroySettlementChat()
    Module.Chat:CreateSettlementChat()
  end
end

-- Original source @SettlementModule.lua, lines 583-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:DoSOLChallengeLobbySettlement]
SettlementModule.DoSOLChallengeLobbySettlement = function(self)
  local isQuitGame = self._deferQuitSOLChallengeInfo ~= nil
  loginfo("SettlementModule:DoSOLChallengeLobbySettlement, isQuitGame:", isQuitGame)
  if not IsMobile() and not isQuitGame then
    return Promise.NewResolved(false)
  end
  if self:_IsLobbySettlementRunning() then
    loginfo("SettlementModule:DoSOLChallengeLobbySettlement skip - lobby settlement already running, isQuitGame:", isQuitGame)
    return Promise.NewResolved(false)
  end
  if isQuitGame then
    local quitGameInfo = self._deferQuitSOLChallengeInfo
    self._deferQuitSOLChallengeInfo = nil
    local steps = self:_BuildSOLChallengeQuitStepList(quitGameInfo)
    loginfo("SettlementModule:DoSOLChallengeLobbySettlement Quit", #steps)
    return self:_ExecuteLobbySettlementSteps(steps)
  end
  local d = Server.SettlementServer:GetSOLChallengeData()
  if not d then
    return Promise.NewResolved(false)
  end
  local steps = self:_BuildSOLChallengeStepList()
  loginfo("SettlementModule:DoSOLChallengeLobbySettlement Normal", d, #steps)
  return self:_ExecuteLobbySettlementSteps(steps)
end

-- Original source @SettlementModule.lua, lines 621-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:TryOpenSettlementUIWithPromise]
SettlementModule.TryOpenSettlementUIWithPromise = function(self, hallState)
  logerror("TryOpenSettlementUIWithPromise type:", (Server.SettlementServer:GetSettlementData() or {}).type, " hallState:", hallState)
  if IsMobile() and Server.SettlementServer:GetSOLChallengeData() and hallState ~= "solchallenge" then
    return Promise.NewResolved(false)
  end
  local context = {
    listener1 = nil,
    listener2 = nil,
    listener3 = nil,
    isRealSettlement = false,
    p = Promise:NewIns()
  }

  local function onRealSettlement()
    context.isRealSettlement = true
  end

  local function onFinish()
    Module.Settlement.Config.Events.evtEndSolSettlementPop:RemoveListenerByHandle(context.listener1)
    Module.Settlement.Config.Events.evtEndMpSettlementPop:RemoveListenerByHandle(context.listener2)
    Module.Settlement.Config.Events.evtEndAllSettlementPop:RemoveListenerByHandle(context.listener3)
    context.p:Resolve(context.isRealSettlement)
  end

  context.listener1 = Module.Settlement.Config.Events.evtEndSolSettlementPop:AddListener(onFinish, self)
  context.listener2 = Module.Settlement.Config.Events.evtEndMpSettlementPop:AddListener(onFinish, self)
  context.listener3 = Module.Settlement.Config.Events.evtEndAllSettlementPop:AddListener(onRealSettlement, self)
  self:TryOpenSettlementUI()
  return context.p
end

-- Original source @SettlementModule.lua, lines 662-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_CheckMpExpIsZero]
SettlementModule.CheckMpExpIsZero = function(self)
  local _d = Server.SettlementServer:GetTDMData()
  local mpSettlemengInfo = _d and _d.protoData
  if mpSettlemengInfo and mpSettlemengInfo.tdm_data and mpSettlemengInfo.tdm_data.account_exp and mpSettlemengInfo.tdm_data.account_exp.exp and mpSettlemengInfo.tdm_data.account_exp.exp ~= 0 then
    return
  end
  Server.RoleInfoServer:ReSetAccountLevelInfo()
end

-- Original source @SettlementModule.lua, lines 677-680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_CheckMpIsHumanMachineGameRule]
SettlementModule.CheckMpIsHumanMachineGameRule = function(self)
  local _d = Server.SettlementServer:GetTDMData()
  return _d and _d:IsHumanMachineRoom()
end

-- Original source @SettlementModule.lua, lines 682-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_CheckSOLIsGuide]
SettlementModule.CheckSOLIsGuide = function(self)
  local settlementInfoSource = Server.SettlementServer:GetSettlementInfoSource()
  local count = Module.Guide:GetMatchCount(MatchGameRule.SOLGameRule)
  loginfo("[dexzhou] source:", settlementInfoSource, " count:", count)
  local _d = Server.SettlementServer:GetSOLData()
  local isGuide = _d and _d:IsGuide()
  return settlementInfoSource == ESettlementNtf.SNTF_SOL and count == 0 or isGuide
end

-- Original source @SettlementModule.lua, lines 691-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:TryOpenSettlementUI]
SettlementModule.TryOpenSettlementUI = function(self)
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    self:_PreLoadItemIcon()
    self:_CheckMpExpIsZero()
    Module.Settlement.Config.Events.evtBeginMpSettlementPop:Invoke()
  else
    Module.Settlement.Config.Events.evtBeginSolSettlementPop:Invoke()
  end
  Module.Gunsmith:PreloadingImages()
  self:OpenSettlementUI()
end

-- Original source @SettlementModule.lua, lines 716-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_MakeOpenAndWaitStep]
SettlementModule.MakeOpenAndWaitStep = function(self, uiID, ...)
  local args = table.pack(...)
  return function()
    local waitP = Promise.New()
    local waitResolve = waitP.fResolve
    Facade.UIManager:AsyncShowUI(uiID, function(_, uiIns)
      if uiIns then
        uiIns:AddCloseCallBack(waitResolve)
      else
        waitResolve()
      end
    end, self, table.unpack(args, 1, args.n))
    return waitP
  end
end

-- Original source @SettlementModule.lua, lines 737-739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_FlushRewardPopQueue]
SettlementModule.FlushRewardPopQueue = function(self)
  return Module.Reward:WaitForPopupIdle()
end

-- Original source @SettlementModule.lua, lines 743-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_BuildTDMStepList]
SettlementModule.BuildTDMStepList = function(self)
  local stepList = {}
  local _d = Server.SettlementServer:GetTDMData()
  if _d and _d:TDMData() then
    table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.MPExpAndWeaponMain))
  end
  table.insert(stepList, self:_MakeBattlePassStep())
  local preAccountLevel = Server.RoleInfoServer.preAccountLevel
  local accountLevel = Server.RoleInfoServer.accountLevel
  if preAccountLevel and accountLevel and preAccountLevel ~= accountLevel then
    local capturedTDMData = _d
    table.insert(stepList, function()
      Module.Reward:OpenMPPathOfGrowthLevelUpPanel(accountLevel, preAccountLevel, capturedTDMData)
      return self:_FlushRewardPopQueue()
    end)
  end
  if _d and _d:IsRankedMatch() then
    table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.MPRankSettlement))
  end
  if _d and _d:CommanderScore() and _d:IsCommanderGame() then
    table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.MPTopTournamentSettlement))
  end
  local mandelItemId = _d and _d:MandelBrickItemId()
  if mandelItemId and RewardViewLogic.CheckIsMandelBrick(mandelItemId) then
    local capturedTDMData = _d
    table.insert(stepList, function()
      Module.Reward:ShowRewardsIfPossible()
      Module.Reward:OpenMandelBrickGainPop(mandelItemId, capturedTDMData)
      return self:_FlushRewardPopQueue()
    end)
  end
  return stepList
end

-- Original source @SettlementModule.lua, lines 794-823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_BuildSOLStepList]
SettlementModule.BuildSOLStepList = function(self)
  local stepList = {}
  local _d = Server.SettlementServer:GetSOLData()
  if _d and _d:IsRankedMatch() then
    table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.SOLRankSettlement))
  end
  if _d and _d:SubModeCategory() == SettlementConfig.SOLEscapeResultType.PeakRank then
    table.insert(stepList, CreateCPlusCallBack(self._SOLPeakLobbySettlement, self))
  end
  table.insert(stepList, self:_MakeBattlePassStep())
  local growthStep = self:_BuildSOLPathOfGrowthStep(_d)
  if growthStep then
    table.insert(stepList, growthStep)
  end
  local unlockMpGuns = _d and _d:UnlockMpGuns()
  if unlockMpGuns then
    table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.SOLUnlockWeapons, unlockMpGuns))
  end
  return stepList
end

-- Original source @SettlementModule.lua, lines 827-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_BuildArenaStepList]
SettlementModule.BuildArenaStepList = function(self)
  local stepList = {}
  table.insert(stepList, self:_MakeBattlePassStep())
  return stepList
end

-- Original source @SettlementModule.lua, lines 836-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_BuildSOLChallengeQuitStepList]
SettlementModule.BuildSOLChallengeQuitStepList = function(self, quitGameInfo)
  local stepList = {}
  table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.SolSettlementChallengeRollView, quitGameInfo))
  local ok, dataOrErr = pcall(SOLChallengeMatchSummary.ParseData, quitGameInfo.actv_player_register_info.roll_round_info, quitGameInfo.actv_local_config)
  if not ok then
    logerror("SettlementModule:_BuildSOLChallengeQuitStepList ParseData failed:", tostring(dataOrErr))
  else
    table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.SOLChallengeMatchSummary, dataOrErr))
  end
  table.insert(stepList, self:_MakeSOLChallengeBPSettlementStep(quitGameInfo.actv_bp_info.current_sync_begin_score, quitGameInfo.actv_bp_info.level_info))
  return stepList
end

-- Original source @SettlementModule.lua, lines 861-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_BuildSOLChallengeStepList]
SettlementModule.BuildSOLChallengeStepList = function(self)
  local stepList = {}
  local settlementData = Server.SettlementServer:GetSOLChallengeData()
  if not settlementData then
    return {}
  end
  if settlementData:IsLastRound() then
    local roundInfo = settlementData:RoundInfo()
    table.insert(stepList, self:_MakeOpenAndWaitStep(UIName2ID.SOLChallengeMatchSummary, SOLChallengeMatchSummary.ParseData(roundInfo, settlementData:LocalConfig())))
    table.insert(stepList, function()
      local battlePassNtf = Server.SettlementServer:GetRollBattlePassLevelUpData()
      if not battlePassNtf then
        return Promise.NewResolved()
      end
      return self:_MakeSOLChallengeBPSettlementStep(battlePassNtf.actv_bp_info.current_sync_begin_score, battlePassNtf.new_level)()
    end)
  end
  return stepList
end

-- Original source @SettlementModule.lua, lines 896-933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_MakeSOLChallengeBPSettlementStep]
SettlementModule.MakeSOLChallengeBPSettlementStep = function(self, prevScore, levelInfo)
  return function()
    local seasonCfg = Module.LobbySOLChallenge:GetBattlePassSeasonConfig()
    local expPerLevel = seasonCfg and seasonCfg.LevelUpScore or 1
    local maxLevel = Module.LobbySOLChallenge:GetBattlePassMaxLevel()
    local prevLevel = prevScore // expPerLevel + 1
    local newLevel = levelInfo.curr_level
    local newScore = levelInfo.curr_score
    local expGain = newScore - prevScore
    if maxLevel and 0 < maxLevel and maxLevel <= prevLevel then
      loginfo("SettlementModule:_MakeSOLChallengeBPSettlementStep - skip BP settlement UI, prevLevel already at maxLevel=", maxLevel)
      return Promise.NewResolved()
    end
    if expGain <= 0 then
      loginfo("SettlementModule:_MakeSOLChallengeBPSettlementStep - skip BP settlement UI, no score gain")
      return Promise.NewResolved()
    end
    local prevLevelScore = prevScore - (prevLevel - 1) * expPerLevel
    local newLevelScore = newScore - (newLevel - 1) * expPerLevel
    return OnceListener.AsyncShowUIAndWait(UIName2ID.SOLChallengeBattlePassSettlement, prevLevel, newLevel, prevLevelScore, newLevelScore, 1, expGain)
  end
end

-- Original source @SettlementModule.lua, lines 938-963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_BuildLobbySettlementStepList]
SettlementModule.BuildLobbySettlementStepList = function(self)
  local settlementInfoSource = Server.SettlementServer:GetSettlementInfoSource()
  local stepList = {}
  if settlementInfoSource == ESettlementNtf.SNTF_TDM then
    stepList = self:_BuildTDMStepList()
  elseif settlementInfoSource == ESettlementNtf.SNTF_SOL then
    stepList = self:_BuildSOLStepList()
  elseif settlementInfoSource == ESettlementNtf.SNTF_Arena then
    stepList = self:_BuildArenaStepList()
  elseif settlementInfoSource == ESettlementNtf.SNTF_SOLChallenge then
    stepList = self:_BuildSOLChallengeStepList()
  end
  if IsWindows() and settlementInfoSource ~= ESettlementNtf.SNTF_NONE then
    table.insert(stepList, function()
      local VideoSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD")
      return VideoSettingLogicHD.ShowSettingExceedRecommendPopup()
    end)
  end
  return stepList
end

-- Original source @SettlementModule.lua, lines 968-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_BuildSOLPathOfGrowthStep]
SettlementModule.BuildSOLPathOfGrowthStep = function(self, solData)
  if self:CheckIsRebornBossTypeSaeedPath() then
    local rebornInfo = Server.RoleInfoServer.rebornBossExpChangeInfo
    if rebornInfo and next(rebornInfo) then
      return function()
        Module.Reward:OpenSOLRebornPathOfGrowthLevelUpPanel(solData)
        return self:_FlushRewardPopQueue()
      end
    end
    loginfo("SettlementModule:_BuildSOLPathOfGrowthStep reborn path but no rebornBossExpChangeInfo")
    return nil
  end
  local seasonLineCompleted = Module.Quest:IsAllQuestCompletedCurSersonLine()
  local noQuest = false
  local matchInfo = Server.SettlementServer:GetSettlementMatchInfo()
  if matchInfo and matchInfo.map_id then
    local questList = Server.QuestServer:GetSOLQuestByMapID(matchInfo.map_id)
    if #questList <= 0 then
      noQuest = true
    end
  end
  local preSeasonLevel = Server.RoleInfoServer.preSeasonLevel
  local seasonLevel = Server.RoleInfoServer.seasonLevel
  if not seasonLevel then
    loginfo("SettlementModule:_BuildSOLPathOfGrowthStep season level is nil")
    return nil
  end
  local effectivePreLevel = preSeasonLevel or seasonLevel
  if false and not seasonLineCompleted and not noQuest then
    return function()
      Module.Reward:OpenSOLPathOfGrowthLevelUpPanelV2(seasonLevel, effectivePreLevel, solData)
      return self:_FlushRewardPopQueue()
    end
  end
  if preSeasonLevel and preSeasonLevel >= Server.GrowthRoadServer:GetSolMaxLevel() then
    return nil
  end
  local settlementInfoSource = Server.SettlementServer:GetSettlementInfoSource()
  if settlementInfoSource == ESettlementNtf.SNTF_SOL then
    local totalExp = Server.RoleInfoServer:GetSeasonTotalExp()
    if not (0 < totalExp) or not (0 < (Server.RoleInfoServer.deltaExp or 0)) then
      loginfo("SettlementModule:_BuildSOLPathOfGrowthStep V1 skip - totalExp/deltaExp not positive")
      return nil
    end
  end
  return function()
    Module.Reward:OpenSOLPathOfGrowthLevelUpPanel(seasonLevel, effectivePreLevel, solData)
    return self:_FlushRewardPopQueue()
  end
end

-- Original source @SettlementModule.lua, lines 1032-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_MakeBattlePassStep]
SettlementModule.MakeBattlePassStep = function(self)
  return function()
    local shown = Module.BattlePass:ShowSettlementByCache()
    if not shown then
      return Promise.NewResolved()
    end
    return self:_FlushRewardPopQueue()
  end
end

-- Original source @SettlementModule.lua, lines 1044-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_IsLobbySettlementRunning]
SettlementModule.IsLobbySettlementRunning = function(self)
  return self._lobbySettlementRunning == true
end

-- Original source @SettlementModule.lua, lines 1055-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OpenSettlementUI]
SettlementModule.OpenSettlementUI = function(self)
  if self:_IsLobbySettlementRunning() then
    return self._lobbySettlementPromise or Promise.NewResolved()
  end
  return self:_StartLobbySettlement()
end

-- Original source @SettlementModule.lua, lines 1065-1079.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_CheckCanStartLobbySettlement]
SettlementModule.CheckCanStartLobbySettlement = function(self)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    return false, "not in front end"
  end
  local settlementInfoSource = Server.SettlementServer:GetSettlementInfoSource()
  if settlementInfoSource == ESettlementNtf.SNTF_TDM and self:_CheckMpIsHumanMachineGameRule() then
    return false, "TDM human machine game rule"
  end
  if settlementInfoSource == ESettlementNtf.SNTF_SOL and self:_CheckSOLIsGuide() then
    return false, "SOL guide mode"
  end
  return true
end

-- Original source @SettlementModule.lua, lines 1083-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_StartLobbySettlement]
SettlementModule.StartLobbySettlement = function(self)
  local canStart, reason = self:_CheckCanStartLobbySettlement()
  if not canStart then
    loginfo("SettlementModule:_StartLobbySettlement skip - ", reason)
    self:_OnSettlementEnd()
    return Promise.NewResolved()
  end
  local settlementInfoSource = Server.SettlementServer:GetSettlementInfoSource()
  loginfo("SettlementModule:_StartLobbySettlement settlementInfoSource = ", settlementInfoSource)
  local stepList = self:_BuildLobbySettlementStepList()
  loginfo("SettlementModule:_StartLobbySettlement stepList count = ", #stepList)
  if #stepList == 0 then
    loginfo("SettlementModule:_StartLobbySettlement skip - empty step list")
    self:_OnSettlementEnd()
    return Promise.NewResolved()
  end
  return self:_ExecuteLobbySettlementSteps(stepList)
end

-- Original source @SettlementModule.lua, lines 1108-1149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_ExecuteLobbySettlementSteps]
SettlementModule.ExecuteLobbySettlementSteps = function(self, stepList)
  self:_StopAllLoopUIAudioEvent()
  self._lobbySettlementRunning = true
  local weakSelf = makeweak(self)
  local flowPromise = Promise.Wait(0):Then(function()
    local strongSelf = getfromweak(weakSelf)
    if not strongSelf then
      return Promise.NewResolved()
    end
    return Promise.For(ipairs(stepList))(function(i, stepFunc)
      loginfo("SettlementModule:_ExecuteLobbySettlementSteps step ", i)
      local s = getfromweak(weakSelf)
      if not s then
        return Promise.NewResolved()
      end
      s:_StopAllLoopUIAudioEvent()
      local openP = stepFunc()
      return openP or Promise.NewResolved()
    end)
  end)
  self._lobbySettlementPromise = flowPromise
  flowPromise:Always(function()
    local strongSelf = getfromweak(weakSelf)
    if not strongSelf then
      return
    end
    strongSelf._lobbySettlementPromise = nil
    strongSelf._lobbySettlementRunning = false
    strongSelf:_OnSettlementEnd()
  end)
  return flowPromise
end

-- Original source @SettlementModule.lua, lines 1157-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:DoSOLChallengeQuitSettlement]
SettlementModule.DoSOLChallengeQuitSettlement = function(self, quitGameInfo)
  if self._deferQuitSOLChallengeInfo then
    logwarning("SettlementModule:DoSOLChallengeQuitSettlement overwrite pending quit info")
  end
  loginfo("SettlementModule:DoSOLChallengeQuitSettlement defer quit info")
  self._deferQuitSOLChallengeInfo = quitGameInfo
end

-- Original source @SettlementModule.lua, lines 1166-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_OnSettlementEnd]
SettlementModule.OnSettlementEnd = function(self)
  xxwwinfo("SettlementModule:_OnSettlementEnd")
  self:_StopAllLoopUIAudioEvent()
  self:CloseSettlementBackgroundVideo()
  self:_FriendGameEndsRecommend()
  if Server.SettlementServer:GetSettlementInfoSource() ~= ESettlementNtf.SNTF_NONE then
    local _solD = Server.SettlementServer:GetSOLData()
    if _solD and _solD:EndGameType() ~= EGspPlayerGameStatusType.kGspPlayerGameStatusTypeQuitGame then
      Module.Settlement.Config.Events.evtEndAllSettlementPop:Invoke()
    end
    local _tdmD = Server.SettlementServer:GetTDMData()
    if _tdmD and _tdmD:IsLeave() == false then
      Module.Settlement.Config.Events.evtEndAllSettlementPop:Invoke()
    end
  end
  self.Field:ResetAll()
  Server.SettlementServer:CleanUpSettlementData()
  Server.HeroServer:_ShouldTriggerUnlockEvtImmediate(false)
  Server.HeroServer:_LatentUnlockCSHeroEvt()
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    Module.Settlement.Config.Events.evtEndWeaponUpgradePop:Invoke()
    Module.Settlement.Config.Events.evtEndMpSettlementPop:Invoke()
    Module.GCloudSDK:CheckAndRequestAppStoreWindow(EAppStoreWindowSource.MP)
    Module.NetworkBusiness:CheckAndShowNetworkQualityWindow()
    return
  end
  logerror("SettlementModule:evtEndSolSettlementPop:Invoke()")
  Module.Settlement.Config.Events.evtEndSolSettlementPop:Invoke()
  Module.GCloudSDK:CheckAndRequestAppStoreWindow(EAppStoreWindowSource.SOL)
  Module.NetworkBusiness:CheckAndShowNetworkQualityWindow()
end

-- Original source @SettlementModule.lua, lines 1206-1224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_FriendGameEndsRecommend]
SettlementModule.FriendGameEndsRecommend = function(self)
  local settlementInfoSource = Server.SettlementServer:GetSettlementInfoSource()
  if settlementInfoSource == ESettlementNtf.SNTF_NONE then
    return
  end
  local req = pb.CSFriendGameEndsRecommendReq:New()
  req:Request(function(res)
    if not (res and res.result == 0 and res.player_list) or #res.player_list == 0 then
      return
    end
    Module.Social:ShowRecommendAddFriendPop(res.player_list, res.recommend_cd)
  end)
end

-- Original source @SettlementModule.lua, lines 1226-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_ClearSettlementState]
SettlementModule.ClearSettlementState = function(self)
  local req = pb.CSStateClearSettlementReq:New()
  req:Request(function(res)
    if res.result == 0 then
      xxwwinfo("SettlementModule:_ClearSettlementState")
    end
  end)
end

-- Original source @SettlementModule.lua, lines 1238-1243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_StopAllLoopUIAudioEvent]
SettlementModule.StopAllLoopUIAudioEvent = function(self)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UISettlementBarLoop)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UISettlementNumberLoop)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UISettlementBarDownLoop)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UILobbyMedalsProgressLoop)
end

-- Original source @SettlementModule.lua, lines 1248-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OnSettlementEnd]
SettlementModule.OnSettlementEnd__L1248_1250 = function(self)
  CrackedSettlementDisplayLogic:OnSettlementEnd()
end

-- Original source @SettlementModule.lua, lines 1255-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:SetGameSettlementUIIDList]
SettlementModule.SetGameSettlementUIIDList = function(self, uiIdList)
  self.Field:SetGameSettlementUIIDList(uiIdList)
end

-- Original source @SettlementModule.lua, lines 1259-1261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetGameSettlementUIIDList]
SettlementModule.GetGameSettlementUIIDList = function(self)
  return self.Field:GetGameSettlementUIIDList()
end

-- Original source @SettlementModule.lua, lines 1263-1265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetGameSettlementPreUIID]
SettlementModule.GetGameSettlementPreUIID = function(self, uiID)
  return self.Field:GetGameSettlementPreUIID(uiID)
end

-- Original source @SettlementModule.lua, lines 1267-1269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetGameSettlementNextUIID]
SettlementModule.GetGameSettlementNextUIID = function(self, uiID)
  return self.Field:GetGameSettlementNextUIID(uiID)
end

-- Original source @SettlementModule.lua, lines 1271-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:SetNotAutoContineFlag]
SettlementModule.SetNotAutoContineFlag = function(self, bNotAuto)
  self.Field.bNotAutoContinue = bNotAuto
end

-- Original source @SettlementModule.lua, lines 1275-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:CheckSOLTeachingVideoCanPlay]
SettlementModule.CheckSOLTeachingVideoCanPlay = function(self)
  if not IsHD() then
    return false
  end
  local solMapID = Server.SettlementServer:GetSettlementMapID()
  if not solMapID then
    return false
  end
  local globalConst = DFMGlobalConst.GetGlobalConst("SOLTeachingVideoMapIDWithLevelLimitList")
  if not globalConst then
    logerror("SettlementModule:Please check SOLTeachingVideoMapIDWithLevelLimitList")
    return false
  end
  local globalConstList = string.split(globalConst, ";")
  for _, value in pairs(globalConstList) do
    if not string.isempty(value) then
      local mapIDWithLevelLimit = string.split(value, ":")
      if not string.isempty(mapIDWithLevelLimit[1]) and not string.isempty(mapIDWithLevelLimit[2]) then
        local mapID, levelLimit = tonumber(mapIDWithLevelLimit[1]), tonumber(mapIDWithLevelLimit[2])
        if mapID and levelLimit and solMapID == mapID and levelLimit >= Server.RoleInfoServer.seasonLevel then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @SettlementModule.lua, lines 1322-1340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_ResolveSettlementBackgroundVideoPath]
SettlementModule.ResolveSettlementBackgroundVideoPath = function(self)
  local _d = Server.SettlementServer:GetSOLData()
  local source = Server.SettlementServer:GetSettlementInfoSource()
  if source == ESettlementNtf.SNTF_SOL then
    local playerInfo = _d and _d:PlayerInfo()
    local escaped = playerInfo and playerInfo.end_game and playerInfo.end_game.type == EGspPlayerResultType.kGspPlayerResultEscaped
    return escaped and "Settlement_Success_new" or "Settlement_Fail_new"
  elseif source == ESettlementNtf.SNTF_SOLChallenge then
    local playerInfo = _d and _d.PlayerInfo and _d:PlayerInfo()
    local escaped = playerInfo and playerInfo.end_game and playerInfo.end_game.type == EGspPlayerResultType.kGspPlayerResultEscaped
    return escaped and "SOL_Challenge_Settlement_Win" or "SOL_Challenge_Settlement_Fail"
  elseif source == ESettlementNtf.SNTF_RAID then
    local taskSucc = _d and _d.TaskSucc and _d:TaskSucc()
    return taskSucc and "Settlement_Success_new" or "Settlement_Fail_new"
  end
end

-- Original source @SettlementModule.lua, lines 1345-1386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OpenSettlementBackgroundVideo]
SettlementModule.OpenSettlementBackgroundVideo = function(self)
  loginfo("SettlementModule:OpenSettlementBackgroundVideo")
  if self._bgVideoView then
    logwarning("SettlementModule:OpenSettlementBackgroundVideo handle already exists")
    return Promise.NewResolved()
  end
  local mediaPath = self:_ResolveSettlementBackgroundVideoPath()
  if not mediaPath then
    loginfo("SettlementModule:OpenSettlementBackgroundVideo nothing to play")
    self:CloseSettlementBackgroundVideo()
    return Promise.NewResolved()
  end
  local useEmptyVideo = SettlementLogic.IsTurnOffBackgroundVideo()
  logwarning("SettlementModule:OpenSettlementBackgroundVideo useEmptyVideo=", useEmptyVideo)
  if useEmptyVideo then
    mediaPath = ""
  end
  loginfo("SettlementModule:OpenSettlementBackgroundVideo mediaPath=", mediaPath)
  return Promise.AsyncShowUI(UIName2ID.SettlementCutscene2, mediaPath):Then(function(uiIns)
    self._bgVideoView = uiIns
    self._bgVideoView:Collapsed()
  end):Timeout(0.5):Always(function(result)
    if result == Promise.TIMEOUT then
      logerror("OpenSettlementBackgroundVideo failed!")
    end
  end)
end

-- Original source @SettlementModule.lua, lines 1389-1395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:CloseSettlementBackgroundVideo]
SettlementModule.CloseSettlementBackgroundVideo = function(self)
  loginfo("SettlementModule:CloseSettlementBackgroundVideo")
  if self._bgVideoView then
    Facade.UIManager:CloseUI(self._bgVideoView)
    self._bgVideoView = nil
  end
end

-- Original source @SettlementModule.lua, lines 1398-1402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:ShowSettlementBackgroundVideo]
SettlementModule.ShowSettlementBackgroundVideo = function(self)
  if self._bgVideoView then
    self._bgVideoView:Show()
  end
end

-- Original source @SettlementModule.lua, lines 1406-1410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:HideSettlementBackgroundVideo]
SettlementModule.HideSettlementBackgroundVideo = function(self)
  if self._bgVideoView then
    self._bgVideoView:Hide()
  end
end

-- Original source @SettlementModule.lua, lines 1413-1423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetPlatIDByPlayerInfo]
SettlementModule.GetPlatIDByPlayerInfo = function(self, playerInfo)
  if playerInfo then
    if playerInfo.basic_info and playerInfo.basic_info.plat_id and playerInfo.basic_info.plat_id ~= 0 then
      return playerInfo.basic_info.plat_id
    end
    if playerInfo.ai_info and playerInfo.ai_info.plat_id and playerInfo.ai_info.plat_id ~= 0 then
      return playerInfo.ai_info.plat_id
    end
  end
  return 0
end

-- Original source @SettlementModule.lua, lines 1430-1432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:OpenWeaponUpgradesPop]
SettlementModule.OpenWeaponUpgradesPop = function(self, weaponChangeInfo)
  Facade.UIManager:AsyncShowUI(UIName2ID.MPWeaponUpMain, nil, nil, weaponChangeInfo)
end

-- Original source @SettlementModule.lua, lines 1434-1436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetLastRoomAvgPing]
SettlementModule.GetLastRoomAvgPing = function(self)
  return self.Field.pingStatistics.AvgPing
end

-- Original source @SettlementModule.lua, lines 1438-1440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetLastRoomSDPing]
SettlementModule.GetLastRoomSDPing = function(self)
  return self.Field.pingStatistics.SDPing
end

-- Original source @SettlementModule.lua, lines 1442-1444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetLastRoomOver200msCounts]
SettlementModule.GetLastRoomOver200msCounts = function(self)
  return self.Field.pingStatistics.Over200msCounts
end

-- Original source @SettlementModule.lua, lines 1446-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:CheckIsRebornBossTypeSaeedPath]
SettlementModule.CheckIsRebornBossTypeSaeedPath = function(self)
  xxwwinfo("SettlementModule:CheckIsRebornBossTypeSaeedPath")
  local _d = Server.SettlementServer:GetSOLData()
  if not _d then
    return false
  end
  return _d:IsRebornBossTypeSaeedPath()
end

-- Original source @SettlementModule.lua, lines 1458-1461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GMShowPlayTime]
SettlementModule.GMShowPlayTime = function(self, bShow)
  self.Field.bGMEnableShowPlayTime = bShow
  self.Config.Events.evtGMSetShowPlayTime:Invoke()
end

-- Original source @SettlementModule.lua, lines 1463-1465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GMIsShowPlayTime]
SettlementModule.GMIsShowPlayTime = function(self)
  return self.Field.bGMEnableShowPlayTime
end

-- Original source @SettlementModule.lua, lines 1471-1656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:SupplementMPQuestInfo]
SettlementModule.SupplementMPQuestInfo = function(self, PlayerActivitycomponent)
  if not isvalid(PlayerActivitycomponent) then
    loginfo("SettlementModule:  PlayerActivitycomponent isvalid ")
    return
  end
  local HeroLevel = Facade.TableManager:GetTable("HeroLevel")
  local GunSkinRewardsConfig = Facade.TableManager:GetTable("WeaponSkin/GunSkinRewards")
  local MasterGunSkinRewardsConfig = Facade.TableManager:GetTable("WeaponSkin/MasterGunSkinRewards")
  local HZAchievementTable = Facade.TableManager:GetTable("HZAchievement")
  local taskInfoBySourceAndTask = SettlementUtil.GroupMPObjectivesBySourceAndTask(PlayerActivitycomponent.MPQuestObjectionList)
  local EObjectiveSource = Module.Settlement.Config.EObjectiveSource
  local logCtx = {source = 0, taskId = 0}

  local function fillRewardItem(supplementInfo, rewardItem)
    if type(rewardItem) ~= "number" then
      logerror("SettlementModule:  ProcessSupplementInfoFuncMap[" .. tostring(logCtx.source) .. "](" .. tostring(logCtx.taskId) .. ") set invalid rewardItem: " .. tostring(rewardItem))
      return
    end
    if rewardItem == 0 then
      loginfo("SettlementModule: itemData.reward1ID = nil taskId = ", logCtx.taskId)
      return
    end
    local itemAsset = ItemConfigTool.GetItemAssetById(rewardItem)
    if itemAsset and itemAsset.ItemIconPath and itemAsset.ItemIconPath.AssetPathName then
      local itemIcon = tostring(itemAsset.ItemIconPath.AssetPathName)
      loginfo("SettlementModule:SupplementMPQuestInfo ItemIconPath.AssetPathName = ", itemIcon)
      supplementInfo.QuestAwardID = tostring(rewardItem)
      supplementInfo.QuestAwardIcon = itemIcon
    else
      loginfo("SettlementModule: itemData.itemIconPath = nil taskId =", rewardItem, logCtx.taskId)
      supplementInfo.QuestAwardID = tostring(rewardItem)
    end
  end

  local ProcessSupplementInfoFuncMap = {
    [EObjectiveSource.ObjectiveSource_Hero] = function(taskInfo, supplementInfo)
      if taskInfo.type == 1 then
        local name = ""
        local rewardItem = 0
        for _, heroLevelInfo in pairs(HeroLevel) do
          if heroLevelInfo and heroLevelInfo.OpMetaTaskID == taskInfo.taskID then
            local heroID = heroLevelInfo.HeroID
            local level = heroLevelInfo.OpMetaLevel
            name = string.format("%s-%s", HeroHelperTool.GetHeroName(tonumber(heroID)), self:GetHeroRankByLevel(level))
            local awards = Server.HeroServer:GetHeroLineRewards(tostring(heroID), level)
            if awards then
              rewardItem = tonumber(awards[#awards]) or 0
            end
          end
        end
        supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_AgentFile
        supplementInfo.Name = tostring(name)
        fillRewardItem(supplementInfo, rewardItem)
      elseif taskInfo.type == 2 then
        supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_AgentRecruitment
        supplementInfo.Name = tostring(HeroHelperTool.GetHeroName(taskInfo.taskID) or "")
        fillRewardItem(supplementInfo, taskInfo.taskID)
      else
        supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_AgentFile
        supplementInfo.Name = ""
      end
    end,
    [EObjectiveSource.ObjectiveSource_Collection] = function(taskInfo, supplementInfo)
      local objectiveIDs = taskInfo.objectives
      local rewardItem = 0
      local rewardConfigRow = GunSkinRewardsConfig[taskInfo.taskID]
      if rewardConfigRow then
        supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_FirearmsAppearance
        if table.contains(objectiveIDs, rewardConfigRow.BFConnectionID1) or table.contains(objectiveIDs, rewardConfigRow.BFConnectionID2) then
          rewardItem = rewardConfigRow.GunSkinRewards or 0
        end
      else
        loginfo("SettlementModule:SupplementMPQuestInfo rewardConfigRow = nil  taskid = ", taskInfo.taskID)
        rewardConfigRow = MasterGunSkinRewardsConfig[taskInfo.taskID]
        if rewardConfigRow then
          supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_FirearmsMasterAppearance
          local goldContains = Filter.AnyMatch(rewardConfigRow.GoalsBF, function(id)
            return table.contains(objectiveIDs, id)
          end)
          if goldContains then
            rewardItem = Filter.FirstMatchV(rewardConfigRow.RewardSkinIDs, function(skinId)
              return not Server.CollectionServer:IsOwnedWeaponSkin(skinId)
            end)
            rewardItem = rewardItem or rewardConfigRow.RewardSkinIDs[1] or 0
          end
        else
          supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_FirearmsAppearance
        end
      end
      if rewardItem ~= 0 then
        local itemRow = Facade.TableManager:GetRowByKey("GameItem", tostring(rewardItem))
        supplementInfo.Name = tostring(itemRow and itemRow.Name or "")
      else
        supplementInfo.Name = ""
      end
      fillRewardItem(supplementInfo, rewardItem)
    end,
    [EObjectiveSource.ObjectiveSource_Achievement] = function(taskInfo, supplementInfo)
      local achievementTask = HZAchievementTable[taskInfo.taskID]
      if achievementTask == nil then
        local firstObjectiveID = taskInfo.objectives[1]
        achievementTask = Filter.FirstMatchV(HZAchievementTable, function(info)
          return table.contains(info.MissionBR, firstObjectiveID)
        end)
      end
      supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_Agentbadge
      if achievementTask then
        supplementInfo.Name = tostring(achievementTask.Name) or ""
        local badgeIds = achievementTask.Badgeid
        local rewardItem = badgeIds and 0 < #badgeIds and (badgeIds[#badgeIds] or 0) or 0
        fillRewardItem(supplementInfo, rewardItem)
      end
    end,
    [EObjectiveSource.ObjectiveSource_Quest] = function(_taskInfo, supplementInfo)
      supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_Armory
      local item = Server.ArmoryServer:GetLastActivatedItemWhenEnteredGame()
      if item then
        supplementInfo.Name = tostring(item.name) or ""
        fillRewardItem(supplementInfo, item.id or 0)
      end
    end,
    [EObjectiveSource.ObjectiveSource_Activity] = function(taskInfo, supplementInfo)
      loginfo("SupplementMPQuestInfo Activity", taskInfo.activity_id, taskInfo.taskID, taskInfo.activity_name, taskInfo.item_id)
      supplementInfo.QuestType = EBattleFieldQuestType.EBattleFieldQuestType_Activity
      supplementInfo.Name = tostring(taskInfo.activity_name)
      local rewardId = taskInfo.item_id
      fillRewardItem(supplementInfo, rewardId)
      supplementInfo.bPriorityShow = taskInfo.priority_show
      local cacheItem = {}
      cacheItem.rewardId = rewardId
      cacheItem.activityName = taskInfo.activity_name
      cacheItem.activityId = taskInfo.activity_id
      Server.SettlementServer:CacheKnownActivityTaskToShow(taskInfo.taskID, cacheItem)
    end
  }
  local supplementInfoResults = {}
  for source, taskBins in pairs(taskInfoBySourceAndTask) do
    local processFunc = ProcessSupplementInfoFuncMap[source]
    for taskId, taskInfo in pairs(taskBins) do
      logCtx.source = source
      logCtx.taskId = taskId
      local supplementInfo = FMPQuestInfoSupplement()
      supplementInfo.QuestID = taskId
      supplementInfo.ObjectiveList = taskInfo.objectives
      processFunc(taskInfo, supplementInfo)
      table.insert(supplementInfoResults, supplementInfo)
    end
  end
  loginfo("SettlementModule:SupplementMPQuestInfo")
  PlayerActivitycomponent.QuestInfoSupplementList = supplementInfoResults
end

-- Original source @SettlementModule.lua, lines 1658-1668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:GetHeroRankByLevel]
SettlementModule.GetHeroRankByLevel = function(self, level)
  local hero2RankTable = Facade.TableManager:GetTable("HeroLevel2Rank")
  if hero2RankTable then
    for _, rankData in pairs(hero2RankTable) do
      if rankData.Level == level then
        return rankData.Rank
      end
    end
  end
  return ""
end

-- Original source @SettlementModule.lua, lines 1670-1677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:TestWeaponIcon]
SettlementModule.TestWeaponIcon = function(self)
  local itemAsset = ItemConfigTool.GetItemAssetById("28070630008")
  if itemAsset and itemAsset.ItemIconPath and itemAsset.ItemIconPath.AssetPathName then
    local str = tostring(itemAsset.ItemIconPath.AssetPathName)
    loginfo("SettlementModule:SupplementMPQuestInfo ItemIconPath= ", itemAsset.ItemIconPath)
    loginfo("SettlementModule:SupplementMPQuestInfo ItemIconPath.AssetPathName = ", str)
  end
end

-- Original source @SettlementModule.lua, lines 1688-1705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:DoPeakMatchPendingReviewMock]
SettlementModule.DoPeakMatchPendingReviewMock = function(self, count)
  loginfo("SettlementModule.DoPeakMatchPendingReviewMock: generating mock data, count", count or 2)
  local MockSOL = require("DFM.Business.Module.SettlementModule.SettlementData.Mocking.SettlementDataMockingSOL")
  local roomIds, cache, recordMap = MockSOL.GeneratePeakMatchPendingReviewData(count)
  local reviewInfoList = {}
  for i, roomId in ipairs(roomIds) do
    local reviewInfo = {
      roomId = roomId,
      settlementData = cache[roomId],
      matchRecord = recordMap[roomId],
      reviewSeq = i
    }
    table.insert(reviewInfoList, reviewInfo)
  end
  return self:ShowPeakMatchScoreboardInternal(reviewInfoList)
end

-- Original source @SettlementModule.lua, lines 1707-1814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:_SOLPeakLobbySettlement]
SettlementModule.SOLPeakLobbySettlement = function(self)
  local solData = Server.SettlementServer:GetSOLData()
  if not solData then
    return Promise.NewResolved()
  end
  local roomId = solData:GetMatchInfo().room_id
  local pendingRoomIdQueue = Server.SettlementServer:GetPeakMatchPendingRoomIDs()
  local thisRoomCache, historyRoomCache, shouldFetchRecord = Server.SettlementServer:GetPeakMatchDataForLobbySettlement(roomId)
  local historyRoomIds = {}
  for _, qRoomId in ipairs(pendingRoomIdQueue) do
    if qRoomId == roomId then
      break
    end
    historyRoomIds[#historyRoomIds + 1] = qRoomId
  end
  local historyScoreDeltaByRoomId = {}
  local p = Promise.NewResolved()
  local seasonRecord
  if shouldFetchRecord then
    p = p:Then(function()
      return Server.SettlementServer:FetchPeakMatchSeasonRecord(roomId):Then(function(res)
        seasonRecord = res
      end, function()
      end)
    end)
  end
  p = p:Then(function()
    if #historyRoomIds == 0 then
      return Promise.NewResolved()
    end
    local pFetchList = {}
    for _, histRoomId in ipairs(historyRoomIds) do
      if histRoomId and 0 < histRoomId then
        local pFetch = Server.SettlementServer:FetchPeakMatchSeasonRecord(histRoomId):Then(function(res)
          if not res or not res.player_record then
            return
          end
          local myPlayerId = Server.AccountServer:GetPlayerId()
          for _, playerRecord in ipairs(res.player_record) do
            if playerRecord.player_id == myPlayerId and playerRecord.sol_data.peak_match_record then
              historyScoreDeltaByRoomId[histRoomId] = playerRecord.sol_data.peak_match_record.rank_score_delta or 0
              break
            end
          end
        end, function()
        end)
        table.insert(pFetchList, pFetch)
      end
    end
    if #pFetchList == 0 then
      return Promise.NewResolved()
    end
    return Promise.Combine(pFetchList, "all", true)
  end)
  p = p:Then(function()
    local uiData = SOLPeakRankSettlementMain.BuildUIData(solData, seasonRecord, nil, nil, historyRoomCache, historyScoreDeltaByRoomId)
    return OnceListener.AsyncShowUIAndWait(UIName2ID.SOLPeakRankSettlementMain, uiData)
  end)
  p = p:Then(function()
    if not seasonRecord then
      return Promise.NewResolved()
    end
    local reviewInfo = {
      roomId = roomId,
      settlementData = thisRoomCache,
      matchRecord = seasonRecord
    }
    return self:ShowPeakMatchScoreboardInternal({reviewInfo}, false)
  end)
  return p
end

-- Original source @SettlementModule.lua, lines 1816-1865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:DoPeakMatchPendingReview]
SettlementModule.DoPeakMatchPendingReview = function(self)
  local queue, cache = Server.SettlementServer:TakePeakMatchPendingData("ConsumeClear")
  local reviewInfoList = {}
  for _, roomId in ipairs(queue) do
    if cache[roomId] then
      table.insert(reviewInfoList, {
        roomId = roomId,
        settlementData = cache[roomId]
      })
    end
  end
  local pFetchList = {}
  for _, reviewInfo in ipairs(reviewInfoList) do
    local p = Server.SettlementServer:FetchPeakMatchSeasonRecord(reviewInfo.roomId):Then(function(res)
      reviewInfo.matchRecord = res
    end)
    table.insert(pFetchList, p)
  end
  local next = Promise.Combine(pFetchList, "all", true)
  next = next:Then(function()
    local tmpReviewInfoList = {}
    local reviewSeq = 1
    for _, reviewInfo in ipairs(reviewInfoList) do
      if reviewInfo.matchRecord then
        reviewInfo.reviewSeq = reviewSeq
        reviewSeq = reviewSeq + 1
        table.insert(tmpReviewInfoList, reviewInfo)
      end
    end
    reviewInfoList = tmpReviewInfoList
  end)
  next = next:Then(function()
    return self:ShowPeakMatchScoreboardInternal(reviewInfoList, true)
  end)
  return next
end

-- Original source @SettlementModule.lua, lines 1871-1913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementModule][string:ShowPeakMatchScoreboardInternal]
SettlementModule.ShowPeakMatchScoreboardInternal = function(self, reviewInfoList, isReviewMode)
  local chain = Promise.AsyncChain.New("deferred")
  for i, reviewInfo in ipairs(reviewInfoList) do
    chain:CheckCancel():Append(function()
      Server.SettlementServer:SendPeakMatchReviewTglog(reviewInfo.roomId)
      loginfo("ShowPeakMatchScoreboardInternal ", i, " Step 1")
      local uiData = SOLPeakRankSettlementMain.BuildUIData(reviewInfo.settlementData, reviewInfo.matchRecord, isReviewMode and reviewInfo.reviewSeq, isReviewMode and #reviewInfoList)
      return OnceListener.AsyncShowUIAndWait(UIName2ID.SOLPeakRankSettlementMain, uiData)
    end):CheckCancel():Append(function()
      loginfo("ShowPeakMatchScoreboardInternal ", i, " Step 2")
      return OnceListener.AsyncShowUIAndWait(UIName2ID.SettlementPeakTeamSummaryView, reviewInfo.matchRecord, reviewInfo.settlementData, isReviewMode and reviewInfo.reviewSeq, isReviewMode and #reviewInfoList)
    end)
  end
  return chain:Finalize():GetPromise()
end

return SettlementModule
