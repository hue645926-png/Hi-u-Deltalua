-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.SettlementServer
-- Debug sources: @SettlementServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementServer = {}

-- Original source @SettlementServer.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:SetHighlightMomentMPSettlemtnInfo].<upvalue:xxwwinfo>
SettlementServer.SetHighlightMomentMPSettlemtnInfo = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @SettlementServer.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetTDMSettlementMVPTeamSame].<upvalue:xxwwerror>
SettlementServer.GetTDMSettlementMVPTeamSame = function(...)
  logerror("[xxww] @error@", ...)
end

-- Original source @SettlementServer.lua, lines 63-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:Ctor]
SettlementServer.Ctor = function(self)
  xxwwinfo("SettlementServer:Ctor")
  self._blockTimedRetryPath = false
  self._settlementInfoSource = ESettlementNtf.SNTF_NONE
  self._settlementData = nil
  self._lastSOLSettlementCache = nil
  self._deferSettlementAfterEnteredGame = false
  self._mpAchievementTaskInfo = {}
  self._solPeakMatchPendingRoomIDs = {}
  self._solPeakMatchPendingSettlementData = {}
  self._solChallengeBattlePassLevelUpNtf = nil
  self._knownActivityTaskToShow = {}
end

-- Original source @SettlementServer.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:CacheKnownActivityTaskToShow]
SettlementServer.CacheKnownActivityTaskToShow = function(self, id, taskInfo)
  self._knownActivityTaskToShow[id] = taskInfo
end

-- Original source @SettlementServer.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetCacheKnownActivityTaskToShow]
SettlementServer.GetCacheKnownActivityTaskToShow = function(self)
  return self._knownActivityTaskToShow
end

-- Original source @SettlementServer.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ListenNtf]
SettlementServer.ListenNtf = function(self, protoName, callback)
  Facade.ProtoManager:AddNtfListener(protoName, callback, self)
end

-- Original source @SettlementServer.lua, lines 134-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnInitServer]
SettlementServer.OnInitServer = function(self)
  self:ListenNtf("CSSettlementEmptyNtf", self.OnReceiveSettlementNtf)
  self:ListenNtf("CSGatewayKickPlayerNtf", self.OnReceivePlayerBanNtf)
  self:ListenNtf("CSAchieveProgressUpdatedNtf", self.OnMPAchieveProgressUpdatedNtf)
  self:ListenNtf("CSRollTeamChangeNtf", self.OnRollTeamChangeNtf)
  self:ListenNtf("CSSettlementPeakMatchFinishNtf", self.OnPeakMatchFinishNtf)
  self:ListenNtf("CSPlayerInfoCommanderBePraisedNtf", self.OnPlayerInfoCommanderBePraisedNtf)
  self:ListenNtf("CSRollBattlePassLevelUpNtf", self.OnRollBattlePassLevelUpNtf)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected, self)
  self.Events = {
    evtCameraMovementGetReadyBroadCast = LuaEvent:NewIns("evtCameraMovementGetReadyBroadCast"),
    evtStartCameraMovementBroadCast = LuaEvent:NewIns("evtStartCameraMovementBroadCast"),
    evtEndCameraMovementBroadCast = LuaEvent:NewIns("evtEndCameraMovementBroadCast"),
    evtNoExceptionSettlement = LuaEvent:NewIns("evtNoExceptionSettlement"),
    evtInventoryCollectionFetchFinished = LuaEvent:NewIns("InventoryServer.evtInventoryCollectionFetchFinished"),
    evtAchieveProgressUpdatedNtf = LuaEvent:NewIns("evtAchieveProgressUpdatedNtf"),
    evtPlayerInfoBePraisedNtf = LuaEvent:NewIns("evtPlayerInfoBePraisedNtf"),
    evtPlayerInfoPraisedClick = LuaEvent:NewIns("evtPlayerInfoPraisedClick"),
    evtSettlementPreStart = LuaEvent:NewIns("evtSettlementPreStart"),
    evtGameToGameSettlementChange = LuaEvent:NewIns("evtGameToGameSettlementChange"),
    evtSettlementUILoadFinished = LuaEvent:NewIns("evtSettlementUILoadFinished"),
    evtSettlementSOLChallengeChangeNtf = LuaEvent:NewIns("evtSettlementSOLChallengeChangeNtf"),
    evtSOLPeakMatchPendingQueueChanged = LuaEvent:NewIns("evtSOLPeakMatchPendingQueueChanged")
  }
end

-- Original source @SettlementServer.lua, lines 162-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnDestroyServer]
SettlementServer.OnDestroyServer = function(self)
  self:_SendClearPeakMatchPendingQueueTglog(5, self._solPeakMatchPendingRoomIDs, self._solPeakMatchPendingSettlementData)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @SettlementServer.lua, lines 170-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:CleanUpSettlementData]
SettlementServer.CleanUpSettlementData = function(self)
  xxwwinfo("SettlementServer:CleanUpSettlementData")
  local settlementInfoSource = self._settlementInfoSource
  self._settlementInfoSource = ESettlementNtf.SNTF_NONE
  self._settlementData = nil
  self._blockTimedRetryPath = false
  if settlementInfoSource ~= ESettlementNtf.SNTF_SOL and settlementInfoSource ~= ESettlementNtf.SNTF_SOLChallenge then
    self._lastSOLSettlementCache = nil
  end
  LogAnalysisTool.ResetPlayerOutFitLogData()
  self._mpAchievementTaskInfo = {}
  self._solChallengeBattlePassLevelUpNtf = nil
end

-- Original source @SettlementServer.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetCachedSOLData]
SettlementServer.GetCachedSOLData = function(self)
  return self._lastSOLSettlementCache
end

-- Original source @SettlementServer.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSettlementData]
SettlementServer.GetSettlementData = function(self)
  return self._settlementData
end

-- Original source @SettlementServer.lua, lines 211-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSettlementDataOfMode]
SettlementServer.GetSettlementDataOfMode = function(self, mode)
  local d = self._settlementData
  if not d then
    return nil
  end
  local t = d._type
  if t == mode then
    return d
  end
  if mode == ESettlementNtf.SNTF_SOL and t == ESettlementNtf.SNTF_SOLChallenge then
    return d
  end
  return nil
end

-- Original source @SettlementServer.lua, lines 222-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSOLData].<upvalue:__WarnGetSOLDataFallback>
SettlementServer.GetSOLData = function()
  local trace = debug.traceback(nil, 2)
  local caller = debug.getinfo(3, "S") or {}
  local key = tostring(caller.short_src) .. tostring(caller.currentline)
  if __GetSettlementDataOfMode_Warned[key] then
    return
  end
  if VersionUtil.IsShipping() or VersionUtil:IsBuildInExper() then
    return
  end
  __GetSettlementDataOfMode_Warned[key] = true
  local warningText = "结算数据和缓存数据定义已分离，获取上一次SOL结算数据请换用 GetCachedSOLData()\n" .. trace
  LuaGlobalEvents.evtServerShowTip:Invoke(warningText)
  logerror("SettlementServer.GetSOLData", warningText)
end

-- Original source @SettlementServer.lua, lines 239-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSOLData]
SettlementServer.GetSOLData__L239_253 = function(self)
  local activeSOLData = self:GetSettlementDataOfMode(ESettlementNtf.SNTF_SOL)
  if activeSOLData then
    return activeSOLData
  end
  if self._settlementInfoSource ~= ESettlementNtf.SNTF_NONE then
    return nil
  end
  local cachedSOLData = self:GetCachedSOLData()
  if cachedSOLData then
    __WarnGetSOLDataFallback()
  end
  return cachedSOLData
end

-- Original source @SettlementServer.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetTDMData]
SettlementServer.GetTDMData = function(self)
  return self:GetSettlementDataOfMode(ESettlementNtf.SNTF_TDM)
end

-- Original source @SettlementServer.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetRaidData]
SettlementServer.GetRaidData = function(self)
  return self:GetSettlementDataOfMode(ESettlementNtf.SNTF_RAID)
end

-- Original source @SettlementServer.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetArenaData]
SettlementServer.GetArenaData = function(self)
  return self:GetSettlementDataOfMode(ESettlementNtf.SNTF_Arena)
end

-- Original source @SettlementServer.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSOLChallengeData]
SettlementServer.GetSOLChallengeData = function(self)
  return self:GetSettlementDataOfMode(ESettlementNtf.SNTF_SOLChallenge)
end

-- Original source @SettlementServer.lua, lines 279-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:RemoveServerUnsettledMatch]
SettlementServer.RemoveServerUnsettledMatch = function(room_id, settlementNtfMode)
  logwarning("SettlementServer.RemoveServerUnsettledMatch room_id:", room_id)
  local req
  if settlementNtfMode == ESettlementNtf.SNTF_SOLChallenge then
    req = pb.CSRollSettlementGetHasUnsettledMatchReq:New()
  else
    req = pb.CSSettlementGetHasUnsettledMatchReq:New()
  end
  req.delete_room_id = room_id
  req:Request()
end

-- Original source @SettlementServer.lua, lines 293-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ValidateSettlementNtf]
SettlementServer.ValidateSettlementNtf = function(res)
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  logwarning("SettlementServer:ValidateSettlementNtf res.result:", res.result, " res.mode:", res.mode, "gameFlow:", currentGameFlow)
  if Server.SettlementServer._dbg_simulateSettlementNtfFail then
    logerror("SettlementServer:ValidateSettlementNtf _dbg_simulateSettlementNtfFail")
    return false
  end
  if res.result ~= 0 then
    logerror("SettlementServer:ValidateSettlementNtf res.result ==", res.result)
    return false
  end
  local checkRoomId = Server.MatchServer:GetDsRoomId()
  if checkRoomId ~= 0 and res.room_id ~= checkRoomId then
    xxwwinfo("SettlementServer:ValidateSettlementNtf room_id mismatch. MatchServer:", checkRoomId, " ntf:", res.room_id)
    return false
  end
  return true
end

-- Original source @SettlementServer.lua, lines 317-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnReceiveSettlementNtf]
SettlementServer.OnReceiveSettlementNtf = function(self, res)
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  logwarning("SettlementServer:OnReceiveSettlementNtf gameFlow:", currentGameFlow)
  if not SettlementServer.ValidateSettlementNtf(res) then
    return
  end
  if Facade.GameFlowManager:IsInOBMode(false) then
    xxwwinfo("SettlementServer:OnReceiveSettlementNtf obmode doesn't need settlement")
    return
  end
  self._settlementData = nil
  local isInGame = currentGameFlow == EGameFlowStageType.Game or currentGameFlow == EGameFlowStageType.GameSettlement
  self._blockTimedRetryPath = isInGame
  if not isInGame then
    logerror("SettlementServer:OnReceiveSettlementNtf expected gameflow Game or GameSettlement, got", __DebugOnly_GameFlowName(currentGameFlow))
    if currentGameFlow == EGameFlowStageType.LobbyToGame or currentGameFlow == EGameFlowStageType.SafeHouseToGame then
      logwarning("SettlementServer.OnReceiveSettlementNtf - Player trying to enter an ended game, mark _deferSettlementAfterEnteredGame")
      self._deferSettlementAfterEnteredGame = true
      return
    end
    if currentGameFlow ~= EGameFlowStageType.GameToLobby then
      if res.mode == ESettlementNtf.SNTF_SOL or res.mode == ESettlementNtf.SNTF_SOLChallenge then
        self:FetchAndStartSettlement(res.room_id, res.mode)
      else
        SettlementServer.RemoveServerUnsettledMatch(res.room_id, res.mode)
      end
      return
    end
  end
  if res.mode == ESettlementNtf.SNTF_TDM and not IsHD() then
    xxwwinfo("SettlementModule:OnReceiveSettlementNtf tdm force gc ")
    settlementMgrIns:DestroyAllPlayerActor()
    ULuaExtension.ForceGC()
  end
  if IsHD() then
    Server.LogUploadServer:OnUploadMetaperf()
  end
  self:FetchAndStartSettlement(res.room_id, res.mode)
end

-- Original source @SettlementServer.lua, lines 374-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:FetchAndStartSettlement]
SettlementServer.FetchAndStartSettlement = function(self, optRoomID, ntfMode)
  optRoomID = optRoomID or Server.MatchServer:GetDsRoomId()
  local modePostFetchFunc = {
    [ESettlementNtf.SNTF_RAID] = SettlementServer.PostFetchRaidSettlementInfo,
    [ESettlementNtf.SNTF_TDM] = SettlementServer.PostFetchTDMSettlementInfo,
    [ESettlementNtf.SNTF_SOL] = SettlementServer.PostFetchSOLSettlementInfo,
    [ESettlementNtf.SNTF_Arena] = SettlementServer.PostFetchArenaSettlementInfo,
    [ESettlementNtf.SNTF_SOLChallenge] = SettlementServer.PostFetchRollSettlementInfo
  }
  local modeParseFunc = {
    [ESettlementNtf.SNTF_RAID] = SettlementServer.ParseRaidSettlementInfo,
    [ESettlementNtf.SNTF_TDM] = SettlementServer.ParseTDMSettlementInfo,
    [ESettlementNtf.SNTF_SOL] = SettlementServer.ParseSOLSettlementInfoGeneric,
    [ESettlementNtf.SNTF_Arena] = SettlementServer.ParseArenaSettlementInfo,
    [ESettlementNtf.SNTF_SOLChallenge] = SettlementServer.ParseSOLSettlementInfoGeneric
  }
  local protoClass = NtfModeToProtocol[ntfMode]
  local postFetchFunc = modePostFetchFunc[ntfMode]
  local parseFunc = modeParseFunc[ntfMode]
  if not (protoClass and postFetchFunc) or not parseFunc then
    logerror("SettlementServer:OnReceiveSettlementNtf unknown mode", ntfMode)
    return
  end
  SettlementServer.ReqForSettlementInfoWithRetry(optRoomID, protoClass):Then(function(res)
    if ntfMode == ESettlementNtf.SNTF_SOL or ntfMode == ESettlementNtf.SNTF_SOLChallenge then
      Server.MatchServer:EndMatching()
    end
    if not parseFunc(self, res) then
      return
    end
    postFetchFunc(self, res)
  end)
end

-- Original source @SettlementServer.lua, lines 420-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PostFetchRaidSettlementInfo]
SettlementServer.PostFetchRaidSettlementInfo = function(self, res)
  self._settlementInfoSource = ESettlementNtf.SNTF_RAID
  if not self._settlementData or not self._settlementData:IsLeave() then
    self.Events.evtGameToGameSettlementChange:Invoke(ESettlementNtf.SNTF_RAID)
  else
    xxwwinfo("SettlementServer:PostFetchRaidSettlementInfo  Player Is Leave In Raid")
  end
end

-- Original source @SettlementServer.lua, lines 429-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PostFetchTDMSettlementInfo]
SettlementServer.PostFetchTDMSettlementInfo = function(self, res)
  self._settlementInfoSource = ESettlementNtf.SNTF_TDM
  if not self._settlementData or not self._settlementData:IsLeave() then
    xxwwinfo("SettlementModule:PostFetchTDMSettlementInfo now in game 2 show")
    self.Events.evtGameToGameSettlementChange:Invoke(ESettlementNtf.SNTF_TDM)
    self:HandlePS5CompetitiveActivity()
  else
    xxwwinfo("SettlementModule:PostFetchTDMSettlementInfo is Leave")
    self:HandleLeaveMatchForPS5Activity()
  end
  self:SetHighlightMomentMPSettlemtnInfo(res)
  Server.ActivityServer:InitActivityInfo()
end

-- Original source @SettlementServer.lua, lines 446-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PostFetchSOLSettlementInfoGeneric]
SettlementServer.PostFetchSOLSettlementInfoGeneric = function(self, res, ntfMode)
  loginfo("SettlementServer - PlayingCutScene inner 0 ")
  self._settlementInfoSource = ntfMode
  self:SetHighlightMomentSettlemtnInfo(res)
  SettlementServer.RemoveServerUnsettledMatch(Server.MatchServer:GetDsRoomId(), ntfMode)
  local endGameType = self._settlementData and self._settlementData:EndGameType()
  if endGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeQuitGame then
    xxwwinfo("SettlementServer - PostFetchSOLSettlementInfoGeneric is Leave")
    self.Events.evtSettlementUILoadFinished:Invoke()
  else
    local gameResult = self._settlementData and self._settlementData:EscapeResultType()
    SettlementServer.PlaySOLCutscene(gameResult):Then(function()
      self.Events.evtGameToGameSettlementChange:Invoke(ntfMode)
    end)
  end
end

-- Original source @SettlementServer.lua, lines 469-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PostFetchSOLSettlementInfo]
SettlementServer.PostFetchSOLSettlementInfo = function(self, res)
  self:PostFetchSOLSettlementInfoGeneric(res, ESettlementNtf.SNTF_SOL)
  if res.match_info.mode_info.sub_mode == MatchSubMode.SOLPeakRanks then
    self._solPeakMatchPendingSettlementData[res.match_info.room_id] = self._settlementData
  end
end

-- Original source @SettlementServer.lua, lines 477-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PostFetchRollSettlementInfo]
SettlementServer.PostFetchRollSettlementInfo = function(self, res)
  self:PostFetchSOLSettlementInfoGeneric(res, ESettlementNtf.SNTF_SOLChallenge)
end

-- Original source @SettlementServer.lua, lines 481-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PostFetchArenaSettlementInfo]
SettlementServer.PostFetchArenaSettlementInfo = function(self, res)
  self._settlementInfoSource = ESettlementNtf.SNTF_Arena
  if self._settlementData and self._settlementData:Result() ~= nil then
    self.Events.evtGameToGameSettlementChange:Invoke(ESettlementNtf.SNTF_Arena)
  else
    xxwwinfo("SettlementServer:PostFetchArenaSettlementInfo  ArenaResult.AR_None")
  end
end

-- Original source @SettlementServer.lua, lines 490-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ReqForSettlementInfo]
SettlementServer.ReqForSettlementInfo = function(roomId, protoClass)
  local req = protoClass:New()
  req.room_id = roomId
  local p = Promise.New()
  req:Request(p.fResolve, {bNeedResendAfterReconnected = true})
  return p
end

-- Original source @SettlementServer.lua, lines 499-534.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ReqForSettlementInfoWithRetry]
SettlementServer.ReqForSettlementInfoWithRetry = function(roomId, protoClass)
  logwarning("SettlementServer.ReqForSettlementInfoWithRetry START ", roomId, protoClass.__name)
  local p = Promise.New()
  local remainingAttempts = 5
  local DoAttempt

  function DoAttempt()
    SettlementServer.ReqForSettlementInfo(roomId, protoClass):Then(function(res)
      if res.result == 0 then
        logwarning("SettlementServer.ReqForSettlementInfoWithRetry SUCCESS ", protoClass.__name)
        p:Resolve(res)
        return
      end
      if remainingAttempts <= 0 then
        logwarning("SettlementServer.ReqForSettlementInfoWithRetry FAIL ", protoClass.__name)
        p:Reject(res)
        return
      end
      remainingAttempts = remainingAttempts - 1
      logwarning("SettlementServer.ReqForSettlementInfoWithRetry RETRY ", remainingAttempts, roomId, protoClass.__name)
      SettlementLogic.ShowRetryFetchSettlementInfoTips():Then(DoAttempt, function()
        p:Reject(res)
      end)
    end)
  end

  DoAttempt()
  return p
end

-- Original source @SettlementServer.lua, lines 538-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PlaySOLCutscene]
SettlementServer.PlaySOLCutscene = function(gameResult)
  if gameResult ~= EGspPlayerResultType.kGspPlayerResultEscaped then
    loginfo("Player not escaped, should not play CG")
    return Promise.NewResolved()
  end
  local UGameplayBlueprintHelper = import("GameplayBlueprintHelper")
  local LocalGPCharacter = UGameplayBlueprintHelper.GetLocalGPCharacter(GetWorld())
  if not LocalGPCharacter then
    logerror("PlayPlayerEscapeCG LocalGPCharacter is nil")
    return Promise.NewResolved()
  end
  local PlayerExitComp = LocalGPCharacter.PlayerExitComponent
  if not PlayerExitComp then
    logerror("PlayPlayerEscapeCG PlayerExitComp is nil")
    return Promise.NewResolved()
  end
  local isMedia = PlayerExitComp:CutSceneVideoTypeIsMedia()
  loginfo("PlayPlayerEscapeCG isMedia: " .. tostring(isMedia))
  local endDelegateName = isMedia and "ClientNotifyLocalPlayerExitMeidaEnd" or "ClientNotifyLocalPlayerExitSequenceEnd"
  local p = OnceListener.ListenDFMGameplayDelegateOnce(endDelegateName)
  PlayerExitComp:PlayCutSceneBeforeSettlement()
  return p
end

-- Original source @SettlementServer.lua, lines 569-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnReceivePlayerBanNtf]
SettlementServer.OnReceivePlayerBanNtf = function(self, res)
  xxwwinfo("SettlementServer:OnReceivePlayerBanNtf")
  if res.result == 0 then
    xxwwinfo("SettlementServer:OnReceivePlayerBanNtf playerid " .. Server.AccountServer:GetPlayerId())
    xxwwinfo("SettlementServer:OnReceivePlayerBanNtf res.reason " .. res.reason)
    xxwwinfo("SettlementServer:OnReceivePlayerBanNtf res.custom_reason " .. res.custom_reason)
    if res.reason == 2 then
      xxwwinfo("SettlementServer:OnReceivePlayerBanNtf ignore because reason = 2")
      return
    end
    local bIsPlayerInGame = Server.AccountServer:IsPlayerInGame()
    local bClientInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game
    logerror("[SettlementServer] OnReceivePlayerBanNtf bClientInGame - bIsPlayerInGame", bClientInGame, bIsPlayerInGame)
    if bClientInGame and bIsPlayerInGame then
      settlementMgrIns:BroadcastServerPlayerBan(Server.AccountServer:GetPlayerId(), res.reason, res.custom_reason)
      settlementMgrIns:SettlementEndBroadcast()
    end
  end
end

-- Original source @SettlementServer.lua, lines 589-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetAlreadySettlement]
SettlementServer.GetAlreadySettlement = function(self)
  return self._deferSettlementAfterEnteredGame
end

-- Original source @SettlementServer.lua, lines 593-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ResetAlreadySettlement]
SettlementServer.ResetAlreadySettlement = function(self)
  self._deferSettlementAfterEnteredGame = false
end

-- Original source @SettlementServer.lua, lines 602-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSettlementMatchInfo]
SettlementServer.GetSettlementMatchInfo = function(self)
  local data = self._settlementData
  if not data then
    return nil
  end
  return data:GetMatchInfo()
end

-- Original source @SettlementServer.lua, lines 608-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSettlementMapID]
SettlementServer.GetSettlementMapID = function(self)
  local data = self._settlementData
  if not data then
    return nil
  end
  return data:GetMapID()
end

-- Original source @SettlementServer.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:CheckOutsideSettlementEnd]
SettlementServer.CheckOutsideSettlementEnd = function(self)
  return self._settlementData ~= nil
end

-- Original source @SettlementServer.lua, lines 619-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetSettlementInfoSource]
SettlementServer.GetSettlementInfoSource = function(self)
  return self._settlementInfoSource
end

-- Original source @SettlementServer.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:IsInSOLSettlement]
SettlementServer.IsInSOLSettlement = function(self)
  return self._settlementInfoSource == ESettlementNtf.SNTF_SOL or self._settlementInfoSource == ESettlementNtf.SNTF_SOLChallenge
end

-- Original source @SettlementServer.lua, lines 628-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:_OnRelayConnected]
SettlementServer.OnRelayConnected = function(self)
  xxwwinfo("SettlementServer:_OnRelayConnected")
end

-- Original source @SettlementServer.lua, lines 632-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnRollTeamChangeNtf]
SettlementServer.OnRollTeamChangeNtf = function(self, ntf)
  if ntf.Type == RollTeamChangeType.RTC_Type_MemberSettleNtf and self._settlementInfoSource == ESettlementNtf.SNTF_SOLChallenge and self._settlementData then
    self._settlementData._cache.rollRoundInfo = ntf.roll_round_info
    self.Events.evtSettlementSOLChallengeChangeNtf:Invoke()
  end
end

-- Original source @SettlementServer.lua, lines 645-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ParseArenaSettlementInfo]
SettlementServer.ParseArenaSettlementInfo = function(self, res)
  if not res or not res.arena_data then
    return false
  end
  self._settlementData = SettlementDataArena.New(res)
  return self._settlementData ~= nil
end

-- Original source @SettlementServer.lua, lines 656-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ParseRaidSettlementInfo]
SettlementServer.ParseRaidSettlementInfo = function(self, res)
  xxwwinfo("SettlementServer:ParseRaidSettlementInfo")
  if not res or not next(res.raid_data) then
    return false
  end
  self._settlementData = SettlementDataRaid.New(res)
  return self._settlementData ~= nil
end

-- Original source @SettlementServer.lua, lines 669-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ParseTDMSettlementInfo]
SettlementServer.ParseTDMSettlementInfo = function(self, res)
  xxwwinfo("SettlementServer:ParseTDMSettlementInfo")
  self._settlementData = SettlementDataTDM.New(res)
  return self._settlementData ~= nil
end

-- Original source @SettlementServer.lua, lines 676-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:SetHighlightMomentMPSettlemtnInfo]
SettlementServer.SetHighlightMomentMPSettlemtnInfo__L676_710 = function(self, Ntf)
  local highLightMomentMgr = UHighlightMomentMgr.Get(GetWorld())
  if isvalid(highLightMomentMgr) then
    local HighlightMomentMPSettlementInfo = FHighlightMomentMPSettlementInfo()
    local gameDuration = 0
    local rankLevelIncrease = 0
    local rankScore = 0
    local account_exp = 0
    if Ntf.tdm_data then
      rankLevelIncrease = Ntf.tdm_data.real_total_ranked_score
      rankScore = Ntf.tdm_data.rank_match_score
      gameDuration = Ntf.tdm_data.game_time
      account_exp = Ntf.tdm_data.account_exp.exp
    end
    if Ntf.match_info then
      HighlightMomentMPSettlementInfo.RoomId = Ntf.match_info.room_id
    end
    HighlightMomentMPSettlementInfo.RankScore = rankScore
    HighlightMomentMPSettlementInfo.GameDuration = gameDuration
    local myPlayerID = Server.AccountServer:GetPlayerId()
    local myPlayer = self._settlementData and self._settlementData:PlayerInfo(myPlayerID)
    if myPlayer then
      HighlightMomentMPSettlementInfo.KillNo = (myPlayer.kill_player_count or 0) + (myPlayer.kill_ai_count or 0)
      HighlightMomentMPSettlementInfo.AssistNo = myPlayer.assist_count
      HighlightMomentMPSettlementInfo.DeadNum = myPlayer.dead_count
    end
    xxwwinfo("highLightMomentMgr:SetMPSettlemtnInfos")
    highLightMomentMgr:SetMPSettlemtnInfos(HighlightMomentMPSettlementInfo)
  end
end

-- Original source @SettlementServer.lua, lines 712-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetTDMSettlementMVPTeamInfo]
SettlementServer.GetTDMSettlementMVPTeamInfo = function(self)
  local tdmData = self._settlementData and self._settlementData:TDMData()
  if not tdmData then
    xxwwerror("SettlementServer:GetTDMSettlementMVPTeamInfo fail!")
    return nil
  end
  if self:GetTDMSettlementMVPTeamSame() then
    xxwwinfo("SettlementServer:GetTDMSettlementMVPTeamInfo GetTDMSettlementMVPTeamSame return true, turn to GetTDMSettlementTeamMemberInfo")
    return self:GetTDMSettlementTeamMemberInfo()
  end
  local myPlayerId = Server.AccountServer:GetPlayerId()
  local MVPTeamEquipList = {}
  local MVPTeamHeroList = {}
  local MVPTeamFashionList = {}
  for _, v in pairs(tdmData.camp_list) do
    if v.is_winner == 1 then
      for _, tdmTeam in pairs(v.team_list) do
        if tdmTeam.team_rank == 1 then
          xxwwinfo("SettlementServer:GetTDMSettlementMVPTeamInfo MVPteam ", tdmTeam.team_id)
          for _, player in ipairs(tdmTeam.player_list) do
            if tostring(myPlayerId) == tostring(player.player_id) then
              table.insert(MVPTeamEquipList, 1, player.props)
              table.insert(MVPTeamFashionList, 1, player.hero.fashion)
              table.insert(MVPTeamHeroList, 1, player.hero.hero_id)
            else
              table.insert(MVPTeamEquipList, player.props)
              table.insert(MVPTeamFashionList, player.hero.fashion)
              table.insert(MVPTeamHeroList, player.hero.hero_id)
            end
          end
        end
      end
    end
  end
  if not next(MVPTeamEquipList) then
    xxwwerror("SettlementServer:GetTDMSettlementMVPTeamInfo MVPTeamEquipList is nil!")
  end
  if not next(MVPTeamHeroList) then
    xxwwerror("SettlementServer:GetTDMSettlementMVPTeamInfo MVPTeamHeroList is nil!")
  end
  if not next(MVPTeamFashionList) then
    xxwwerror("SettlementServer:GetTDMSettlementMVPTeamInfo MVPTeamFashionList is nil!")
  end
  return MVPTeamEquipList, MVPTeamHeroList, MVPTeamFashionList
end

-- Original source @SettlementServer.lua, lines 761-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetTDMSettlementMVPTeamSame]
SettlementServer.GetTDMSettlementMVPTeamSame__L761_784 = function(self)
  local tdmData = self._settlementData and self._settlementData:TDMData()
  if not tdmData then
    xxwwerror("SettlementServer:GetTDMSettlementMVPTeamSame fail!")
    return nil
  end
  for _, v in pairs(tdmData.camp_list) do
    if v.is_winner == 1 then
      for _, tdmTeam in pairs(v.team_list) do
        if tdmTeam.team_rank == 1 then
          local myPlayerId = Server.AccountServer:GetPlayerId()
          for _, player in pairs(tdmTeam.player_list) do
            if player.player_id == myPlayerId then
              xxwwinfo("SettlementServer:GetTDMSettlementMVPTeamSame same")
              return true
            end
          end
        end
      end
    end
  end
  xxwwinfo("SettlementServer:GetTDMSettlementMVPTeamSame notsame")
  return false
end

-- Original source @SettlementServer.lua, lines 786-852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetTDMSettlementTeamMemberInfo]
SettlementServer.GetTDMSettlementTeamMemberInfo = function(self)
  local teamPlayerMap = self._settlementData and self._settlementData:TeamPlayerMap()
  if not teamPlayerMap then
    xxwwerror("SettlementServer:GetTDMSettlementTeamMemberInfo fail!")
    return nil
  end
  local myPlayerId = Server.AccountServer:GetPlayerId()
  local myTeamID = -1
  for teamID, playerList in pairs(teamPlayerMap) do
    for _, player in pairs(playerList) do
      if tostring(myPlayerId) == tostring(player.player_id) then
        myTeamID = teamID
        break
      end
    end
  end
  local TeamEquipList = {}
  local HeroidList = {}
  local HeroFashionList = {}
  local myTeamPlayerListInfo = teamPlayerMap[myTeamID]
  local t1 = {}
  local t2 = {}
  for _, player in ipairs(myTeamPlayerListInfo) do
    if tostring(player.player_id) == tostring(myPlayerId) then
      table.insert(t1, player)
    else
      table.insert(t2, player)
    end
  end
  for _, v in ipairs(t2) do
    table.insert(t1, v)
  end
  myTeamPlayerListInfo = t1
  for _, player in ipairs(myTeamPlayerListInfo) do
    local HeroId = player.hero.hero_id
    if HeroId then
      table.insert(HeroidList, HeroId)
    else
      xxwwerror("SettlementServer:GetTDMSettlementTeamMemberInfo HeroId is nil!")
    end
    local EquipInfo = player.props
    if EquipInfo then
      table.insert(TeamEquipList, EquipInfo)
    else
      xxwwerror("SettlementServer:GetTDMSettlementTeamMemberInfo EquipInfo is nil!")
    end
    local HeroFashion = player.hero.fashion
    if HeroFashion then
      table.insert(HeroFashionList, HeroFashion)
    else
      xxwwerror("SettlementServer:GetTDMSettlementTeamMemberInfo HeroFashion is nil!")
    end
  end
  if not next(TeamEquipList) then
    xxwwerror("SettlementServer:GetTDMSettlementTeamMemberInfo TeamEquipList is nil!")
  end
  if not next(HeroidList) then
    xxwwerror("SettlementServer:GetTDMSettlementTeamMemberInfo HeroidList is nil!")
  end
  if not next(HeroFashionList) then
    xxwwerror("SettlementServer:GetTDMSettlementTeamMemberInfo HeroFashionList is nil!")
  end
  return TeamEquipList, HeroidList, HeroFashionList
end

-- Original source @SettlementServer.lua, lines 855-859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnPlayerInfoCommanderBePraisedNtf]
SettlementServer.OnPlayerInfoCommanderBePraisedNtf = function(self, res)
  if res then
    self.Events.evtPlayerInfoBePraisedNtf:Invoke(res.player_id, res.be_praised_num)
  end
end

-- Original source @SettlementServer.lua, lines 861-881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:PlayerCommanderModePraiseReq]
SettlementServer.PlayerCommanderModePraiseReq = function(self, bePraisedPlayerId, delayCall)
  local function callback(res)
    if res.result == 0 and delayCall then
      delayCall()
    end
  end

  local req = pb.CSPlayerCommanderModePraiseReq:New()
  req.praise_player_id = Server.AccountServer:GetPlayerId()
  req.be_praised_player_id = bePraisedPlayerId
  req.room_id = self:GetSettlementMatchInfo().room_id
  req.commander_player_id = self:GetCommanderPlayerId()
  req.all_player_id = self:GetCommanderAllPlayerIDNotAi()
  req.match_info = self:GetSettlementMatchInfo()
  self.Events.evtPlayerInfoPraisedClick:Invoke(Server.AccountServer:GetPlayerId(), bePraisedPlayerId)
  req:Request(callback)
end

-- Original source @SettlementServer.lua, lines 883-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetCommanderPlayerId]
SettlementServer.GetCommanderPlayerId = function(self)
  local playerId = 0
  local tdmData = self._settlementData and self._settlementData:TDMData()
  if not tdmData then
    return playerId
  end
  local myColor = tdmData.my_color
  for _, tdmCamp in pairs(tdmData.camp_list) do
    if myColor == tdmCamp.color then
      for _, tdmTeam in pairs(tdmCamp.team_list) do
        for _, tdmPlayer in pairs(tdmTeam.player_list) do
          if tdmPlayer.commander_contributor_title == EOutStandingContributionType.ECommander then
            playerId = tdmPlayer.player_id
            break
          end
        end
      end
    end
  end
  return playerId
end

-- Original source @SettlementServer.lua, lines 903-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetCommanderAllPlayerIDNotAi]
SettlementServer.GetCommanderAllPlayerIDNotAi = function(self)
  local list = {}
  local tdmData = self._settlementData and self._settlementData:TDMData()
  if not tdmData then
    return list
  end
  for _, camp in pairs(tdmData.camp_list) do
    for _, team in pairs(camp.team_list) do
      for _, player in pairs(team.player_list) do
        if player.basic_info and player.basic_info.game_nick ~= "" then
          table.insert(list, player.player_id)
        end
      end
    end
  end
  return list
end

-- Original source @SettlementServer.lua, lines 919-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:HandlePS5CompetitiveActivity]
SettlementServer.HandlePS5CompetitiveActivity = function(self)
  local DFMPlatformActivityManager = UDFMPlatformActivityManager.Get(GetWorld())
  if not IsPS5Family() or not DFMPlatformActivityManager then
    return
  end
  local tdmData = self._settlementData and self._settlementData:TDMData()
  if not tdmData then
    return
  end
  local platformMatchInfo = FPlatformMatchInfo()
  local members = platformMatchInfo.Members
  local matchResult = -1
  DFMPlatformActivityManager:SetActivityMatchResult(matchResult)
  for _, tdmCamp in pairs(tdmData.camp_list) do
    if tdmCamp.is_winner then
      DFMPlatformActivityManager:SetActivityMatchResult(tdmCamp.color - 1)
    end
    for _, tdmTeam in pairs(tdmCamp.team_list) do
      for _, tdmPlayer in pairs(tdmTeam.player_list) do
        local ps5MatchMemberInfo = FPlatformMemberInfo()
        ps5MatchMemberInfo.TeamId = tdmCamp.color - 1
        ps5MatchMemberInfo.PlayerId = tdmPlayer.player_id
        if self._settlementData:PlayerIsAI(tdmPlayer.player_id) then
          ps5MatchMemberInfo.PlayerName = tdmPlayer.ai_info.game_nick
        else
          ps5MatchMemberInfo.PlayerName = tdmPlayer.basic_info.game_nick
        end
        if Module.Settlement:GetPlatIDByPlayerInfo(tdmPlayer) == PlatIDType.Plat_Playstation then
          ps5MatchMemberInfo.bIsPS5Player = true
        end
        members:Add(ps5MatchMemberInfo)
      end
    end
  end
  platformMatchInfo.Members = members
  for index, value in ipairs(platformMatchInfo.Members) do
    if value.bIsPS5Player == true then
      if platformMatchInfo.Members ~= nil then
        DFMPlatformActivityManager:SetActivityMatchState(2)
        DFMPlatformActivityManager:UpdateMatchState(platformMatchInfo)
      end
      break
    end
  end
end

-- Original source @SettlementServer.lua, lines 970-977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:HandleLeaveMatchForPS5Activity]
SettlementServer.HandleLeaveMatchForPS5Activity = function(self)
  if not IsPS5Family() then
    return
  end
  local DFMPlatformActivityManager = UDFMPlatformActivityManager.Get(GetWorld())
  if not DFMPlatformActivityManager then
    return
  end
  if self._settlementData and self._settlementData:IsLeave() then
    Server.MatchServer:OnLeaveMatchForActivity()
  end
end

-- Original source @SettlementServer.lua, lines 979-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnMPAchieveProgressUpdatedNtf]
SettlementServer.OnMPAchieveProgressUpdatedNtf = function(self, res)
  xxwwinfo("SettlementServer:OnMPAchieveProgressUpdatedNtf")
  self._mpAchievementTaskInfo = {}
  if res and res.states then
    for _, value in ipairs(res.states) do
      table.insert(self._mpAchievementTaskInfo, value)
    end
  end
  self.Events.evtAchieveProgressUpdatedNtf:Invoke()
end

-- Original source @SettlementServer.lua, lines 990-992.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetMPAchieveProgressUpdatedInfo]
SettlementServer.GetMPAchieveProgressUpdatedInfo = function(self)
  return self._mpAchievementTaskInfo
end

-- Original source @SettlementServer.lua, lines 999-1021.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:SyncSOLSeasonChangeInfoToSeasonServer]
SettlementServer.SyncSOLSeasonChangeInfoToSeasonServer = function(self)
  local playerInfo = self._settlementData and self._settlementData:PlayerInfo()
  if not playerInfo then
    return
  end
  local seasonInfo = {}
  local endGameType = self._settlementData:EndGameType()
  if endGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeQuitGame then
    seasonInfo = playerInfo.quit_game.season_change_info
  elseif endGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame then
    seasonInfo = playerInfo.end_game.season_change_info
    xxwwinfo("playerInfo.end_game.success_escape_index ", playerInfo.end_game.success_escape_index)
  else
    seasonInfo = playerInfo.quit_game.season_change_info or playerInfo.end_game.season_change_info
  end
  if seasonInfo.old_level == 0 or seasonInfo.level == 0 then
    seasonInfo.old_level = 1
    seasonInfo.level = 1
  end
  Server.SeasonServer:SetSeasonChangeInfo(seasonInfo)
end

-- Original source @SettlementServer.lua, lines 1024-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:ParseSOLSettlementInfoGeneric]
SettlementServer.ParseSOLSettlementInfoGeneric = function(self, res)
  if not res or not res.match_info then
    return false
  end
  local isChallengeMode = res.match_info.mode_info.game_rule == MatchGameRule.SOLChallengeRule
  if isChallengeMode then
    self._settlementData = SettlementDataSOLChallenge.New(res)
  else
    self._settlementData = SettlementDataSOL.New(res)
    if self._settlementData then
      self:SyncSOLSeasonChangeInfoToSeasonServer()
    end
  end
  if self._settlementData then
    self._lastSOLSettlementCache = self._settlementData
  end
  return self._settlementData ~= nil
end

-- Original source @SettlementServer.lua, lines 1049-1100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:SetHighlightMomentSettlemtnInfo]
SettlementServer.SetHighlightMomentSettlemtnInfo = function(self, Ntf)
  local highLightMomentMgr = UHighlightMomentMgr.Get(GetWorld())
  if isvalid(highLightMomentMgr) then
    local HighlightMomentSOLSettlementInfo = FHighlightMomentSOLSettlementInfo()
    local gameDuration = 0
    local endGameType = self._settlementData and self._settlementData:EndGameType()
    local ExitPointName = ""
    local rankLevelIncrease = 0
    local rankScore = 0
    local KilNo = 0
    if endGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeQuitGame then
      if Ntf.player and Ntf.player.quit_game then
        gameDuration = Ntf.player.quit_game.play_time
        for i, v in pairs(Ntf.player.quit_game.kill_array) do
          if v.type == 0 then
            KilNo = KilNo + 1
          end
        end
      end
    elseif endGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame and Ntf.player and Ntf.player.end_game then
      ExitPointName = Ntf.player.end_game.extraction_location
      for i, v in pairs(Ntf.player.end_game.kill_array) do
        if v.type == 0 then
          KilNo = KilNo + 1
        end
      end
    end
    if Ntf.player then
      rankLevelIncrease = Ntf.player.rank_match_score_delta
      rankScore = Ntf.player.rank_match_score_delta
    end
    if Ntf.match_info then
      HighlightMomentSOLSettlementInfo.RoomId = Ntf.match_info.room_id
    end
    HighlightMomentSOLSettlementInfo.KillNo = KilNo
    HighlightMomentSOLSettlementInfo.AssistNo = Ntf.player.assist_cnt
    HighlightMomentSOLSettlementInfo.RankScore = rankScore
    HighlightMomentSOLSettlementInfo.GameDuration = gameDuration
    HighlightMomentSOLSettlementInfo.ExitPointName = ExitPointName
    HighlightMomentSOLSettlementInfo.RankLevelIncrease = rankLevelIncrease
    xxwwinfo("highLightMomentMgr:SetSOLSettlemtnInfos")
    highLightMomentMgr:SetSOLSettlemtnInfos(HighlightMomentSOLSettlementInfo)
  end
end

-- Original source @SettlementServer.lua, lines 1103-1105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnRollBattlePassLevelUpNtf]
SettlementServer.OnRollBattlePassLevelUpNtf = function(self, ntf)
  self._solChallengeBattlePassLevelUpNtf = ntf
end

-- Original source @SettlementServer.lua, lines 1108-1110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetRollBattlePassLevelUpData]
SettlementServer.GetRollBattlePassLevelUpData = function(self)
  return self._solChallengeBattlePassLevelUpNtf
end

-- Original source @SettlementServer.lua, lines 1117-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetPeakMatchPendingLimit]
SettlementServer.GetPeakMatchPendingLimit = function()
  if _PeakMatchPendingLimit then
    return _PeakMatchPendingLimit
  end
  for k, v in pairs(RankingConfig.PeakRankConstantsTable) do
    if v.ConsName == "MaxUnsettledCount" then
      _PeakMatchPendingLimit = v.Value
      return _PeakMatchPendingLimit
    end
  end
  _PeakMatchPendingLimit = 3
  return _PeakMatchPendingLimit
end

-- Original source @SettlementServer.lua, lines 1130-1140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:OnPeakMatchFinishNtf]
SettlementServer.OnPeakMatchFinishNtf = function(self, ntf)
  local oldQueue = Deep.DeepCopy(self._solPeakMatchPendingRoomIDs, 1)
  table.insert(self._solPeakMatchPendingRoomIDs, ntf.room_id)
  local tglog = pb.PeakRanksRecordReviewFlow:New()
  tglog.ReportType = 1
  self:_FillPeakMatchTglog(tglog, oldQueue, self._solPeakMatchPendingRoomIDs, self._solPeakMatchPendingSettlementData)
  LogAnalysisTool.AddTglog(tglog)
  self.Events.evtSOLPeakMatchPendingQueueChanged:Invoke()
end

-- Original source @SettlementServer.lua, lines 1142-1144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetPeakMatchPendingRoomIDs]
SettlementServer.GetPeakMatchPendingRoomIDs = function(self)
  return Deep.DeepCopy(self._solPeakMatchPendingRoomIDs)
end

-- Original source @SettlementServer.lua, lines 1146-1175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:_FillPeakMatchTglog]
SettlementServer.FillPeakMatchTglog = function(self, tglog, oldQueue, newQueue, cache)
  local function ProcessNumberList(arr)
    local strArr = {}
    
    for i, item in ipairs(arr) do
      table.insert(strArr, tostring(item))
    end
    return table.concat(strArr, ",")
  end

  local function ProcessModeIDList(queue)
    local matchModeIDList = {}
    for _, roomId in ipairs(queue) do
      local cacheData = cache[roomId]
      if cacheData then
        table.insert(matchModeIDList, cacheData:GetMatchInfo().mode_info.match_mode_id)
      else
        table.insert(matchModeIDList, -1)
      end
    end
    return ProcessNumberList(matchModeIDList)
  end

  tglog.UnreviewedNumPast = tostring(#oldQueue)
  tglog.UnreviewedRoomIDListPast = ProcessNumberList(oldQueue)
  tglog.UnreviewedMatchModeIDListPast = ProcessModeIDList(oldQueue)
  tglog.UnreviewedNumNow = tostring(#newQueue)
  tglog.UnreviewedRoomIDListNow = ProcessNumberList(newQueue)
  tglog.UnreviewedMatchModeIDListNow = ProcessModeIDList(newQueue)
end

-- Original source @SettlementServer.lua, lines 1177-1185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:SendPeakMatchReviewTglog]
SettlementServer.SendPeakMatchReviewTglog = function(self, roomId)
  local tglog = pb.PeakRanksRecordReviewFlow:New()
  tglog.ReportType = 5
  tglog.ReviewingRoomID = roomId
  self:_FillPeakMatchTglog(tglog, self._solPeakMatchPendingRoomIDs, self._solPeakMatchPendingRoomIDs, self._solPeakMatchPendingSettlementData)
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @SettlementServer.lua, lines 1187-1194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:_SendClearPeakMatchPendingQueueTglog]
SettlementServer.SendClearPeakMatchPendingQueueTglog = function(self, reportType, oldQueue, cache)
  if #oldQueue == 0 then
    return
  end
  local tglog = pb.PeakRanksRecordReviewFlow:New()
  tglog.ReportType = reportType
  self:_FillPeakMatchTglog(tglog, oldQueue, {}, cache)
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @SettlementServer.lua, lines 1197-1211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:TakePeakMatchPendingData]
SettlementServer.TakePeakMatchPendingData = function(self, reason)
  local queue, cache = self._solPeakMatchPendingRoomIDs, self._solPeakMatchPendingSettlementData
  self._solPeakMatchPendingRoomIDs = {}
  self._solPeakMatchPendingSettlementData = {}
  local reportType = ({ConsumeClear = 2, PlayerIgnoreClear = 3})[reason] or 0
  self:_SendClearPeakMatchPendingQueueTglog(reportType, queue, cache)
  self.Events.evtSOLPeakMatchPendingQueueChanged:Invoke()
  return queue, cache
end

-- Original source @SettlementServer.lua, lines 1213-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:GetPeakMatchDataForLobbySettlement]
SettlementServer.GetPeakMatchDataForLobbySettlement = function(self, roomId)
  local queueRoomIds, settlementDataCache = self._solPeakMatchPendingRoomIDs, self._solPeakMatchPendingSettlementData
  local oldQueue = Deep.DeepCopy(queueRoomIds, 1)
  local historyRoomCache = {}
  local idxThisRoom
  local thisRoomCache = settlementDataCache[roomId]
  for i, qRoomId in ipairs(queueRoomIds) do
    if qRoomId == roomId then
      idxThisRoom = i
      table.remove(queueRoomIds, i)
      local tglog = pb.PeakRanksRecordReviewFlow:New()
      tglog.ReportType = 2
      self:_FillPeakMatchTglog(tglog, oldQueue, queueRoomIds, settlementDataCache)
      LogAnalysisTool.AddTglog(tglog)
      settlementDataCache[qRoomId] = nil
      self.Events.evtSOLPeakMatchPendingQueueChanged:Invoke()
      break
    end
    historyRoomCache[i] = settlementDataCache[qRoomId]
  end
  local thisRoomGlobalDataReady = idxThisRoom ~= nil
  return thisRoomCache, historyRoomCache, thisRoomGlobalDataReady
end

-- Original source @SettlementServer.lua, lines 1253-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SettlementServer][string:FetchPeakMatchSeasonRecord]
SettlementServer.FetchPeakMatchSeasonRecord = function(self, roomId)
  local req = pb.CSSeasonGetRecordReq:New()
  req.room_id = roomId
  return Promise.ProtoReq(req, {bEnableHighFrequency = true})
end

return SettlementServer
