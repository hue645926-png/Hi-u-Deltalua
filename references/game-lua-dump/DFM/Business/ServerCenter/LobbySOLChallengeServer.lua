-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.LobbySOLChallengeServer
-- Debug sources: @LobbySOLChallengeServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbySOLChallengeServer = {}

-- Original source @LobbySOLChallengeServer.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:Ctor]
LobbySOLChallengeServer.Ctor = function(self)
  logwarning("LobbySOLChallengeServer:Ctor()")
  self._hasGetPlayerRollRoundInfo = false
  self:ResetBaseData()
  self:InitEvents()
end

-- Original source @LobbySOLChallengeServer.lua, lines 25-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:InitEvents]
LobbySOLChallengeServer.InitEvents = function(self)
  self.Events = {
    evtOnGetSOLChallengePlayerRollRoundInfo = LuaEvent:NewIns("LobbySOLChallengeServer.evtOnGetSOLChallengePlayerRollRoundInfo"),
    evtOnShowSalaryFlowStatement = LuaEvent:NewIns("LobbySOLChallengeServer.evtOnShowSalaryFlowStatement"),
    evtOnRollRoundPlayerInfoUpdated = LuaEvent:NewIns("LobbySOLChallengeServer.evtOnRollRoundPlayerInfoUpdated"),
    evtOnRegisterSuccess = LuaEvent:NewIns("LobbySOLChallengeServer.evtOnRegisterSuccess"),
    evtBattlePassInfoUpdated = LuaEvent:NewIns("LobbySOLChallengeServer.evtBattlePassInfoUpdated")
  }
end

-- Original source @LobbySOLChallengeServer.lua, lines 36-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:ResetBaseData]
LobbySOLChallengeServer.ResetBaseData = function(self)
  loginfo("LobbySOLChallengeServer:ResetBaseData()")
  self._isChallengeModeOpen = false
  self._cachedConfigInfo = nil
  self._cachedPlayerInfo = nil
  self._modeBeginTime = 0
  self._modeEndTime = 0
  self._isRollTeamPaymentOpen = false
  self._paymentList = {}
  self._hasRegistered = false
  self._enrollId = 0
  self._totalLifeNum = 0
  self._curRound = 0
  self._lifeNum = 0
  self._totalRound = 0
  self._playerRollRoundInfo = nil
  self._gameId = 0
  self._ticketInfo = {}
  self._matchScheduleList = {}
end

-- Original source @LobbySOLChallengeServer.lua, lines 58-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:OnInitServer]
LobbySOLChallengeServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSRollTeamChangeNtf", self._OnRollTeamChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSRollBattlePassLevelUpNtf", self._OnRollBattlePassLevelUpNtf, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
end

-- Original source @LobbySOLChallengeServer.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:OnDestroyServer]
LobbySOLChallengeServer.OnDestroyServer = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
end

-- Original source @LobbySOLChallengeServer.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:_OnRelayConnected]
LobbySOLChallengeServer.OnRelayConnected = function(self)
  self:FetchChallengeConfig()
end

-- Original source @LobbySOLChallengeServer.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetPlayerRollRoundInfo]
LobbySOLChallengeServer.GetPlayerRollRoundInfo = function(self)
  return self._playerRollRoundInfo
end

-- Original source @LobbySOLChallengeServer.lua, lines 80-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:OnLoadingGame2Frontend]
LobbySOLChallengeServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("LobbySOLChallengeServer:OnLoadingGame2Frontend", gameFlowType)
  self:FetchServerData()
  self:ReqGetSOLChallengeBattlePassInfo()
end

-- Original source @LobbySOLChallengeServer.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:OnLoadingLogin2Frontend]
LobbySOLChallengeServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("LobbySOLChallengeServer:OnLoadingLogin2Frontend", gameFlowType)
  self:ReqGetSOLChallengeBattlePassInfo()
end

-- Original source @LobbySOLChallengeServer.lua, lines 92-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:OnGameFlowChangeEnter]
LobbySOLChallengeServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  loginfo("LobbySOLChallengeServer:OnGameFlowChangeEnter() gameFlowStageType:", gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType, EMainFlowStageType.SOLChallenge) then
    local function pFetchChallengeConfig()
      loginfo("LobbySOLChallengeServer:OnGameFlowChangeEnter pFetchChallengeConfig")
      
      local p = Promise.New()
      self:FetchChallengeConfig(function(success)
        if success then
          p:Resolve()
        else
          logerror("LobbySOLChallengeServer:OnGameFlowChangeEnter pFetchChallengeConfig failed")
          p:Reject()
        end
      end)
      return p
    end
    
    local function pFetchTeamInfo()
      loginfo("LobbySOLChallengeServer:OnGameFlowChangeEnter pFetchTeamInfo")
      local p = Promise.New()
      self:FetchPlayerChallengeInfo(function(success)
        if success then
          p:Resolve()
        else
          logerror("LobbySOLChallengeServer:OnGameFlowChangeEnter pFetchTeamInfo failed")
          p:Reject()
        end
      end)
      return p
    end
    
    self._hasGetPlayerRollRoundInfo = false
    Facade.UIManager:CommitTransition(true, 1, 99, ETransitionChangeReason.ProtoWaiting)
    pFetchChallengeConfig():Then(pFetchTeamInfo):Then(function()
      self._hasGetPlayerRollRoundInfo = true
    end):Always(function()
      Facade.UIManager:CommitTransition(false, 1, 99, ETransitionChangeReason.ProtoWaiting)
    end)
  end
end

-- Original source @LobbySOLChallengeServer.lua, lines 134-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:OnGameFlowChangeLeave]
LobbySOLChallengeServer.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType, EMainFlowStageType.SOLChallenge) then
    self._hasGetPlayerRollRoundInfo = false
  end
end

-- Original source @LobbySOLChallengeServer.lua, lines 141-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:FetchServerData]
LobbySOLChallengeServer.FetchServerData = function(self)
  loginfo("LobbySOLChallengeServer:FetchServerData()")
  self:FetchChallengeConfig()
end

-- Original source @LobbySOLChallengeServer.lua, lines 149-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:FetchChallengeConfig]
LobbySOLChallengeServer.FetchChallengeConfig = function(self, fOnFetchChallengeConfig)
  loginfo("LobbySOLChallengeServer:FetchChallengeConfig()")

  local function fOnRollTeamGetChallConfig(res)
    loginfo("LobbySOLChallengeServer fOnRollTeamGetChallConfig, result:", res.result)
    if enableLobbySOLChallengeProtoDebug then
      logtable(res, true)
    end
    if res.result == 0 then
      self._isChallengeModeOpen = res.is_activity_open
      self:HandleConfigInfo(res.actv_local_config)
      self:HandleRegisterInfo(res.actv_player_register_info)
      if fOnFetchChallengeConfig ~= nil then
        fOnFetchChallengeConfig(true)
      end
    else
      logerror("LobbySOLChallengeServer:FetchChallengeConfig() Failed! Result: %s", tostring(res.result))
      if fOnFetchChallengeConfig ~= nil then
        fOnFetchChallengeConfig(false)
      end
    end
  end

  local req = pb.CSRollGetSOLChallConfigReq:New()
  req:Request(fOnRollTeamGetChallConfig)
end

-- Original source @LobbySOLChallengeServer.lua, lines 180-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:HandleConfigInfo]
LobbySOLChallengeServer.HandleConfigInfo = function(self, configInfo)
  loginfo("LobbySOLChallengeServer:HandleConfigInfo")
  if not configInfo then
    logerror("LobbySOLChallengeServer:HandleConfigInfo info is nil")
  end
  self._cachedConfigInfo = configInfo
  self._modeBeginTime = configInfo and configInfo.activity_begin_unixtime or 0
  self._modeEndTime = configInfo and configInfo.activity_end_unixtime or 0
  self._isRollTeamPaymentOpen = configInfo and configInfo.is_rollteam_payment_open or false
  self._paymentList = configInfo and configInfo.paymentlist or {}
  self._totalLifeNum = configInfo and configInfo.cfg_lifelamp_quantity_max or 5
  self._totalRound = configInfo and configInfo.cfg_round_max_battletimes or 7
  self._gameId = configInfo and configInfo.game_id or 0
  self._ticketInfo = configInfo and configInfo.pay_ticket_list or {}
  self._matchScheduleList = configInfo and configInfo.match_schedule_list or {}
  if #self._matchScheduleList > 1 then
    local function fSort(a, b)
      return a.ScheduleStartUnixTime < b.ScheduleStartUnixTime
    end
    
    table.sort(self._matchScheduleList, fSort)
  end
end

-- Original source @LobbySOLChallengeServer.lua, lines 204-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:HandleRegisterInfo]
LobbySOLChallengeServer.HandleRegisterInfo = function(self, registerInfo)
  loginfo("LobbySOLChallengeServer:HandleRegisterInfo")
  if not registerInfo then
    logerror("LobbySOLChallengeServer:HandleRegisterInfo info is nil")
  end
  self._cachedPlayerInfo = registerInfo
  self._enrollId = registerInfo and registerInfo.enroll_id or 0
  self._hasRegistered = registerInfo and registerInfo.is_has_register or false
  self:HandlePlayerRollRoundInfoData(registerInfo and registerInfo.roll_round_info)
  self.Events.evtOnRollRoundPlayerInfoUpdated:Invoke()
end

-- Original source @LobbySOLChallengeServer.lua, lines 216-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:FetchPlayerChallengeInfo]
LobbySOLChallengeServer.FetchPlayerChallengeInfo = function(self, fOnGetPlayerRollRoundInfoData)
  logwarning("LobbySOLChallengeServer:FetchPlayerChallengeInfo() _enrollId:", tostring(self._enrollId))
  if self._enrollId == 0 then
    logerror("LobbySOLChallengeServer:FetchPlayerChallengeInfo() _enrollId Invalid!!!")
    if fOnGetPlayerRollRoundInfoData then
      fOnGetPlayerRollRoundInfoData(false)
    end
    return
  end

  local function fOnGetPlayerRollRoundInfoDataData(res)
    if res.result ~= 0 then
      logerror("LobbySOLChallengeServer:FetchPlayerChallengeInfo() Fetch PlayerChallengeInfo Failed!! res.result:", res.result)
      if fOnGetPlayerRollRoundInfoData then
        fOnGetPlayerRollRoundInfoData(false)
      end
      return
    end
    self:HandlePlayerRollRoundInfoData(res.roll_round_info)
    self.Events.evtOnGetSOLChallengePlayerRollRoundInfo:Invoke()
    if fOnGetPlayerRollRoundInfoData then
      fOnGetPlayerRollRoundInfoData(true)
    end
  end

  local req = pb.CSRollGetSpecRollWeekActvInfoReq:New()
  req.enroll_id = self._enrollId
  req:Request(fOnGetPlayerRollRoundInfoDataData)
end

-- Original source @LobbySOLChallengeServer.lua, lines 248-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:ReqGetSOLChallengeBattlePassInfo]
LobbySOLChallengeServer.ReqGetSOLChallengeBattlePassInfo = function(self)
  loginfo("LobbySOLChallengeServer:ReqGetSOLChallengeBattlePassInfo")

  local function fOnCSRollBattlePassGetInfoRes(res)
    loginfo("LobbySOLChallengeServer:ReqGetSOLChallengeBattlePassInfo res", res.result)
    if res.result == 0 then
      self.battlePassInfo = res.actv_bp_info
      self.Events.evtBattlePassInfoUpdated:Invoke()
      logtable(self.battlePassInfo, true)
    end
  end

  local req = pb.CSRollBattlePassGetInfoReq:New()
  req:Request(fOnCSRollBattlePassGetInfoRes)
end

-- Original source @LobbySOLChallengeServer.lua, lines 262-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetSeasonId]
LobbySOLChallengeServer.GetSeasonId = function(self)
  local battlePassInfo = self.battlePassInfo
  local seasonId = battlePassInfo and battlePassInfo.season_id
  return seasonId or 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 268-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetSeasonNumber]
LobbySOLChallengeServer.GetSeasonNumber = function(self)
  local seasonId = self:GetSeasonId()
  local seasonConfig = Facade.TableManager:GetTable("SOLChallengeBattlePassSeason")
  local curSeasonRow = seasonConfig and seasonConfig[seasonId]
  return curSeasonRow and curSeasonRow.Number or 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 275-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetSeasonStartTime]
LobbySOLChallengeServer.GetSeasonStartTime = function(self)
  local battlePassInfo = self.battlePassInfo
  local startTime = battlePassInfo and battlePassInfo.begin_unix_time
  return startTime or 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 281-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetSeasonEndTime]
LobbySOLChallengeServer.GetSeasonEndTime = function(self)
  local battlePassInfo = self.battlePassInfo
  local endTime = battlePassInfo and battlePassInfo.end_unix_time
  return endTime or 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 287-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetLevelInfo]
LobbySOLChallengeServer.GetLevelInfo = function(self)
  local battlePassInfo = self.battlePassInfo
  local levelInfo = battlePassInfo and battlePassInfo.level_info
  return levelInfo
end

-- Original source @LobbySOLChallengeServer.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetBattlePassInfo]
LobbySOLChallengeServer.GetBattlePassInfo = function(self)
  return self.battlePassInfo
end

-- Original source @LobbySOLChallengeServer.lua, lines 299-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:HandlePlayerRollRoundInfoData]
LobbySOLChallengeServer.HandlePlayerRollRoundInfoData = function(self, playerRollRoundInfo)
  self._playerRollRoundInfo = playerRollRoundInfo
  self._enrollId = playerRollRoundInfo and playerRollRoundInfo.enroll_id or 0
  loginfo("LobbySOLChallengeServer:HandlePlayerRollRoundInfoData enroll_id:", self._enrollId)
  self._curRound = playerRollRoundInfo and playerRollRoundInfo.settle_sequenceid + 1 or 0
  self._score = playerRollRoundInfo and playerRollRoundInfo.accumulate_actv_points or 0
  self._lifeNum = playerRollRoundInfo and playerRollRoundInfo.lifelamp_quantity or 0
  self._mandelNum = playerRollRoundInfo and playerRollRoundInfo.mantelbrick_num or 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:IsChallengeModeOpen]
LobbySOLChallengeServer.IsChallengeModeOpen = function(self)
  return self._isChallengeModeOpen
end

-- Original source @LobbySOLChallengeServer.lua, lines 324-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetModeOpenTime]
LobbySOLChallengeServer.GetModeOpenTime = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.activity_begin_unixtime, self._cachedConfigInfo.activity_end_unixtime
  end
  return 0, 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 333-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetChallengeModeInfo]
LobbySOLChallengeServer.GetChallengeModeInfo = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.match_modeid_list
  end
  return {}
end

-- Original source @LobbySOLChallengeServer.lua, lines 342-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetPlayerCurMatchModeId]
LobbySOLChallengeServer.GetPlayerCurMatchModeId = function(self)
  if self._playerRollRoundInfo then
    return self._playerRollRoundInfo.cur_match_mode_id
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 352-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:IsPaymentOpen]
LobbySOLChallengeServer.IsPaymentOpen = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.is_rollteam_payment_open
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 361-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTeamPaymentInfo]
LobbySOLChallengeServer.GetTeamPaymentInfo = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.paymentlist
  end
  return nil
end

-- Original source @LobbySOLChallengeServer.lua, lines 371-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:HasGetPlayerRollRoundInfo]
LobbySOLChallengeServer.HasGetPlayerRollRoundInfo = function(self)
  return self._hasGetPlayerRollRoundInfo
end

-- Original source @LobbySOLChallengeServer.lua, lines 377-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetHasRegistered]
LobbySOLChallengeServer.GetHasRegistered = function(self)
  if self._cachedPlayerInfo then
    return self._cachedPlayerInfo.is_has_register and not self:CheckCurRoundIsFinished()
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 387-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetEnRollId]
LobbySOLChallengeServer.GetEnRollId = function(self)
  return self._enrollId
end

-- Original source @LobbySOLChallengeServer.lua, lines 393-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetCurRound]
LobbySOLChallengeServer.GetCurRound = function(self)
  if self._playerRollRoundInfo then
    if self._playerRollRoundInfo.settle_is_self_settle and self:GetPlayerIsForbidNewMatch() and self._curRound > 1 then
      return self._curRound - 1
    end
    return self._curRound
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 408-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTotalRound]
LobbySOLChallengeServer.GetTotalRound = function(self)
  if self._playerRollRoundInfo then
    return self._totalRound
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 418-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTeamScore]
LobbySOLChallengeServer.GetTeamScore = function(self)
  if self._playerRollRoundInfo then
    return self._score
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 428-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetLifeNum]
LobbySOLChallengeServer.GetLifeNum = function(self)
  if self._playerRollRoundInfo then
    return self._lifeNum
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 437-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTotalLifeNum]
LobbySOLChallengeServer.GetTotalLifeNum = function(self)
  if self._playerRollRoundInfo then
    return self._totalLifeNum
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 446-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetCurMandelNum]
LobbySOLChallengeServer.GetCurMandelNum = function(self)
  if self._playerRollRoundInfo then
    return self._mandelNum
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 455-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetLimitLevel]
LobbySOLChallengeServer.GetLimitLevel = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.min_player_level_limit
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 464-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetLimitRank]
LobbySOLChallengeServer.GetLimitRank = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.min_player_rank_limit
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 472-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetModeInfoByMatchModeId]
LobbySOLChallengeServer.GetModeInfoByMatchModeId = function(self, matchModeId)
  local modeList = self:GetChallengeModeInfo()
  for k, v in pairs(modeList) do
    if v.match_mode_id == matchModeId then
      return v
    end
  end
  return nil
end

-- Original source @LobbySOLChallengeServer.lua, lines 483-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetEquipLevelInfo]
LobbySOLChallengeServer.GetEquipLevelInfo = function(self, matchModeId)
  local modeInfo = self:GetModeInfoByMatchModeId(matchModeId)
  if modeInfo then
    return {
      modeInfo.equip_level_head_limit,
      modeInfo.equip_level_breastplate_limit,
      modeInfo.equip_level_bullet_limit
    }
  end
  return {
    0,
    0,
    0
  }
end

-- Original source @LobbySOLChallengeServer.lua, lines 492-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetEquipValue]
LobbySOLChallengeServer.GetEquipValue = function(self, matchModeId)
  local modeInfo = self:GetModeInfoByMatchModeId(matchModeId)
  if modeInfo then
    return modeInfo.equip_price_min, modeInfo.equip_price_max
  end
  return 0, 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 501-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetCarryInLimitValue]
LobbySOLChallengeServer.GetCarryInLimitValue = function(self, matchModeId)
  local modeInfo = self:GetModeInfoByMatchModeId(matchModeId)
  if modeInfo then
    return modeInfo.carry_in_limit
  end
  return 1500000
end

-- Original source @LobbySOLChallengeServer.lua, lines 510-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetModeEquipTicket]
LobbySOLChallengeServer.GetModeEquipTicket = function(self, matchModeId)
  return {}, {}
end

-- Original source @LobbySOLChallengeServer.lua, lines 515-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetModeBanItemData]
LobbySOLChallengeServer.GetModeBanItemData = function(self, matchModeId)
  local modeInfo = self:GetModeInfoByMatchModeId(matchModeId)
  if modeInfo then
    return modeInfo.banned_item_type_pre_array, modeInfo.banned_item_propid_array, modeInfo.banned_item_num_array, {}
  end
  return {}, {}, {}, {}
end

-- Original source @LobbySOLChallengeServer.lua, lines 524-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetModeLimitItemData]
LobbySOLChallengeServer.GetModeLimitItemData = function(self, matchModeId)
  local modeInfo = self:GetModeInfoByMatchModeId(matchModeId)
  if modeInfo then
    return modeInfo.limit_type
  end
  return {}
end

-- Original source @LobbySOLChallengeServer.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetGameId]
LobbySOLChallengeServer.GetGameId = function(self)
  return self._gameId
end

-- Original source @LobbySOLChallengeServer.lua, lines 538-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTicketItemId]
LobbySOLChallengeServer.GetTicketItemId = function(self)
  local ticketInfo = self:GetTicketItemInfo()
  if ticketInfo then
    return ticketInfo.ticket_item_id
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 547-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTicketItemInfo]
LobbySOLChallengeServer.GetTicketItemInfo = function(self)
  return self._ticketInfo[1]
end

-- Original source @LobbySOLChallengeServer.lua, lines 552-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTicketPrice]
LobbySOLChallengeServer.GetTicketPrice = function(self)
  local ticketInfo = self:GetTicketItemInfo()
  if ticketInfo then
    local buyTimes = ticketInfo.has_buy_times1 + 1
    if buyTimes >= ticketInfo.max_count_times1 then
      return ticketInfo.max_count_price1
    else
      for key, value in pairs(ticketInfo.pay_price1_list) do
        if value.BuyTimes == buyTimes then
          return value.BuyPrice
        end
      end
    end
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 570-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTicketPriceInfo]
LobbySOLChallengeServer.GetTicketPriceInfo = function(self)
  local ticketInfo = self:GetTicketItemInfo()
  if ticketInfo then
    local priceInfo = {}
    local price = 0
    local buyTimes = ticketInfo.has_buy_times1 + 1
    if buyTimes >= ticketInfo.max_count_times1 then
      price = ticketInfo.max_count_price1
    else
      for key, value in pairs(ticketInfo.pay_price1_list) do
        if value.BuyTimes == buyTimes then
          price = value.BuyPrice
          break
        end
      end
    end
    table.insert(priceInfo, {
      ticketId = ticketInfo.ticket_item_id,
      currencyId = ticketInfo.currency_item_id1,
      price = price
    })
    buyTimes = ticketInfo.has_buy_times2 + 1
    if buyTimes >= ticketInfo.max_count_times2 then
      price = ticketInfo.max_count_price2
    else
      for key, value in pairs(ticketInfo.pay_price2_list) do
        if value.BuyTimes == buyTimes then
          price = value.BuyPrice
          break
        end
      end
    end
    table.insert(priceInfo, {
      ticketId = ticketInfo.ticket_item_id,
      currencyId = ticketInfo.currency_item_id2,
      price = price
    })
    return priceInfo
  end
  return nil
end

-- Original source @LobbySOLChallengeServer.lua, lines 605-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTicketPurchaseMax]
LobbySOLChallengeServer.GetTicketPurchaseMax = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.pay_ticket_upper_limit
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 613-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTicketAlreadyPurchaseCount]
LobbySOLChallengeServer.GetTicketAlreadyPurchaseCount = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.pay_ticket_buy_times
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 621-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetFreeTicketActivityIdList]
LobbySOLChallengeServer.GetFreeTicketActivityIdList = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.ticket_activity_list or {}
  end
  return {}
end

-- Original source @LobbySOLChallengeServer.lua, lines 629-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:SendPurchaseTicketItemReq]
LobbySOLChallengeServer.SendPurchaseTicketItemReq = function(self, fCallback, currencyId, fillDiamondNum)
  fillDiamondNum = setdefault(fillDiamondNum, 0)

  local function fOnPurchaseTicket(res)
    if res.result ~= 0 then
      logerror("LobbySOLChallengeServer:SendPurchaseSkuItemReq Failed!! res.result:", res.result, currencyId)
      return
    end
    self._isChallengeModeOpen = res.is_activity_open
    self:HandleConfigInfo(res.actv_local_config)
    if fCallback then
      fCallback()
    end
  end

  local req = pb.CSRollPlayerBuyChallTicketReq:New()
  req.game_id = self._gameId
  local ticketInfo = self:GetTicketItemInfo()
  if ticketInfo then
    req.ticket_item_id = ticketInfo.ticket_item_id
    currencyId = currencyId or ticketInfo.currency_item_id1
    req.buy_currency_itemid = currencyId
    local buyTimes = 0
    local buyPrice = 0
    if currencyId == ticketInfo.currency_item_id1 then
      buyTimes = ticketInfo.has_buy_times1 + 1
      if buyTimes >= ticketInfo.max_count_times1 then
        buyPrice = ticketInfo.max_count_price1
      else
        for key, value in pairs(ticketInfo.pay_price1_list) do
          if value.BuyTimes == buyTimes then
            buyPrice = value.BuyPrice
            break
          end
        end
      end
    else
      buyTimes = ticketInfo.has_buy_times2 + 1
      if buyTimes >= ticketInfo.max_count_times2 then
        buyPrice = ticketInfo.max_count_price2
      else
        for key, value in pairs(ticketInfo.pay_price2_list) do
          if value.BuyTimes == buyTimes then
            buyPrice = value.BuyPrice
            break
          end
        end
      end
    end
    req.buy_times = buyTimes
    req.buy_price = buyPrice - fillDiamondNum
    if 0 < fillDiamondNum then
      req.second_buy_currency_itemid = ECurrencyItemId.Diamond
      req.second_buy_price = fillDiamondNum
    end
  else
    logerror("LobbySOLChallengeServer:SendPurchaseSkuItemReq falied by no ticketinfo")
    return
  end
  req:Request(fOnPurchaseTicket)
end

-- Original source @LobbySOLChallengeServer.lua, lines 690-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:SendRegisterReq]
LobbySOLChallengeServer.SendRegisterReq = function(self, callBack)
  if self._bRegistering then
    logerror("LobbySOLChallengeServer:SendRegisterReq return by registering")
    return
  end

  local function fOnRegister(res)
    self._bRegistering = false
    if res.result ~= 0 then
      logerror("LobbySOLChallengeServer:SendRegisterReq Failed!! res.result:", res.result)
      return
    end
    self._isChallengeModeOpen = res.is_activity_open
    self:HandleConfigInfo(res.actv_local_config)
    self:HandleRegisterInfo(res.actv_player_register_info)
    Facade.ConfigManager:SetBoolean("SkipCheckJumpToNormalSOL", false)
    self.Events.evtOnRegisterSuccess:Invoke()
    Server.InventoryServer:FetchAllItems()
    if callBack then
      callBack()
    end
  end

  self._bRegistering = true
  local req = pb.CSRollPlayerRegisterChallByTicketReq:New()
  req.game_id = self._gameId
  req.ticket_item_id = self:GetTicketItemId()
  req:Request(fOnRegister)
end

-- Original source @LobbySOLChallengeServer.lua, lines 722-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:IsRegistering]
LobbySOLChallengeServer.IsRegistering = function(self)
  return self._bRegistering
end

-- Original source @LobbySOLChallengeServer.lua, lines 728-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:IsAllPlayerSettled]
LobbySOLChallengeServer.IsAllPlayerSettled = function(self)
  if self._playerRollRoundInfo then
    loginfo("LobbySOLChallengeServer:IsAllPlayerSettled()", self._playerRollRoundInfo.settle_is_allplayer_settle)
    return self._playerRollRoundInfo.settle_is_allplayer_settle
  end
  logerror("LobbySOLChallengeServer:IsAllPlayerSettled() _playerRollRoundInfo is nil")
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 738-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetTeamMemberSettleState]
LobbySOLChallengeServer.GetTeamMemberSettleState = function(self)
  if self._playerRollRoundInfo then
    local teamPlayerIds = self._playerRollRoundInfo.settle_ntf_playerlist
    local settle_player_id = self._playerRollRoundInfo.settle_finish_playerlist
    local selfPlayerId = Server.AccountServer:GetPlayerId()
    local teamMemberState = {}
    for i, player_id in ipairs(teamPlayerIds) do
      if player_id ~= selfPlayerId then
        local isSettle = table.contains(settle_player_id, player_id)
        table.insert(teamMemberState, {player_id = player_id, isSettle = isSettle})
      end
    end
    return teamMemberState
  end
  return {}
end

-- Original source @LobbySOLChallengeServer.lua, lines 760-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:_OnRollTeamChangeNtf]
LobbySOLChallengeServer.OnRollTeamChangeNtf = function(self, ntf)
  loginfo("LobbySOLChallengeServer:_OnRollTeamChangeNtf", tostring(ntf.is_round_finish), ntf.settle_sequenceid)
  if ntf.Type == RollTeamChangeType.RTC_Type_MemberState then
    self:HandlePlayerRollRoundInfoData(ntf.roll_round_info)
    self.Events.evtOnRollRoundPlayerInfoUpdated:Invoke()
  end
end

-- Original source @LobbySOLChallengeServer.lua, lines 770-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:_OnRollBattlePassLevelUpNtf]
LobbySOLChallengeServer.OnRollBattlePassLevelUpNtf = function(self, ntf)
  loginfo("LobbySOLChallengeServer:_OnRollBattlePassLevelUpNtf", ntf.prev_level, ntf.new_level)
  self:ReqGetSOLChallengeBattlePassInfo()
end

-- Original source @LobbySOLChallengeServer.lua, lines 776-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:AdvanceSettlement]
LobbySOLChallengeServer.AdvanceSettlement = function(self, fCallback)
  loginfo("LobbySOLChallengeServer:AdvanceSettlement", Server.AccountServer:GetPlayerIdStr())

  local function fOnAdvanceSettle(res)
    if res.result ~= 0 then
      logerror("LobbySOLChallengeServer:AdvanceSettlement Failed!! res.result:", res.result)
      return
    end
    self._isChallengeModeOpen = res.is_activity_open
    self:HandleConfigInfo(res.actv_local_config)
    self:HandleRegisterInfo(res.actv_player_register_info)
    if fCallback then
      fCallback()
    end
  end

  local req = pb.CSRollResetSettleWaitStatusReq:New()
  req:Request(fOnAdvanceSettle)
end

-- Original source @LobbySOLChallengeServer.lua, lines 796-804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetPlayerIsWaitSettle]
LobbySOLChallengeServer.GetPlayerIsWaitSettle = function(self)
  if self._playerRollRoundInfo then
    local bForbidNewMatch = self._playerRollRoundInfo.is_forbid_newmatch
    local bSelfSettled = self._playerRollRoundInfo.settle_is_self_settle
    loginfo("[LobbySOLChallengeServer] GetPlayerIsWaitSettle", bForbidNewMatch and not bSelfSettled, bForbidNewMatch, bSelfSettled)
    return bForbidNewMatch and not bSelfSettled
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 807-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetPlayerIsSettled]
LobbySOLChallengeServer.GetPlayerIsSettled = function(self)
  if self._playerRollRoundInfo then
    local bSelfSettled = self._playerRollRoundInfo.settle_is_self_settle
    loginfo("[LobbySOLChallengeServer] GetPlayerIsSettled", bSelfSettled)
    return bSelfSettled
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 817-824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetPlayerIsForbidNewMatch]
LobbySOLChallengeServer.GetPlayerIsForbidNewMatch = function(self)
  if self._playerRollRoundInfo then
    local bForbidNewMatch = self._playerRollRoundInfo.is_forbid_newmatch
    loginfo("[LobbySOLChallengeServer] GetPlayerIsForbidNewMatch", bForbidNewMatch)
    return bForbidNewMatch
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 827-834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:CheckCurRoundIsFinished]
LobbySOLChallengeServer.CheckCurRoundIsFinished = function(self)
  if self._playerRollRoundInfo then
    local bRoundFinish = self._playerRollRoundInfo.is_round_finish
    loginfo("[LobbySOLChallengeServer] CheckCurRoundIsFinished", bRoundFinish)
    return bRoundFinish
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 837-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetRoundFinishReason]
LobbySOLChallengeServer.GetRoundFinishReason = function(self)
  if self._playerRollRoundInfo then
    return self._playerRollRoundInfo.round_result_reason
  end
  return -1
end

-- Original source @LobbySOLChallengeServer.lua, lines 846-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:IsMatchScheduleOpen]
LobbySOLChallengeServer.IsMatchScheduleOpen = function(self)
  local info = self:GetMatchScheduleInfo()
  if info and info.ScheduleEndUnixTime > Facade.ClockManager:GetLocalTimestamp() and info.ScheduleStartUnixTime <= Facade.ClockManager:GetLocalTimestamp() then
    return true
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 859-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetMatchScheduleOpenTime]
LobbySOLChallengeServer.GetMatchScheduleOpenTime = function(self)
  local info = self:GetMatchScheduleInfo()
  if info then
    return info.ScheduleStartUnixTime, info.ScheduleEndUnixTime
  else
    return 0, 0
  end
end

-- Original source @LobbySOLChallengeServer.lua, lines 869-879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetMatchScheduleInfo]
LobbySOLChallengeServer.GetMatchScheduleInfo = function(self)
  local index = #self._matchScheduleList
  for k, v in ipairs(self._matchScheduleList) do
    if v.ScheduleEndUnixTime > Facade.ClockManager:GetLocalTimestamp() then
      index = k
      break
    end
  end
  loginfo("LobbySOLChallengeServer:GetMatchScheduleInfo index=", index)
  return self._matchScheduleList and self._matchScheduleList[index] or nil
end

-- Original source @LobbySOLChallengeServer.lua, lines 882-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:CheckNeedRegisterNew]
LobbySOLChallengeServer.CheckNeedRegisterNew = function(self)
  if self._playerRollRoundInfo then
    local bRoundFinish = self._playerRollRoundInfo.is_round_finish
    local bForbidNewMatch = self._playerRollRoundInfo.is_forbid_newmatch
    return bRoundFinish and not bForbidNewMatch
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 892-909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:QuitSOLChallengeMatch]
LobbySOLChallengeServer.QuitSOLChallengeMatch = function(self, fCallback)
  loginfo("LobbySOLChallengeServer:QuitSOLChallengeMatch", Server.AccountServer:GetPlayerIdStr())

  local function fOnAdvanceSettle(res)
    if res.result ~= 0 then
      logerror("LobbySOLChallengeServer:QuitSOLChallengeMatch Failed!! res.result:", res.result)
      return
    end
    self._isChallengeModeOpen = res.is_activity_open
    self:HandleConfigInfo(res.actv_local_config)
    self:HandleRegisterInfo(res.actv_player_register_info)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRollResetRoundSettleStatusReq:New()
  req:Request(fOnAdvanceSettle)
end

-- Original source @LobbySOLChallengeServer.lua, lines 912-917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetSettleSequenceId]
LobbySOLChallengeServer.GetSettleSequenceId = function(self)
  if self._playerRollRoundInfo then
    return self._playerRollRoundInfo.settle_sequenceid or 0
  end
  return 0
end

-- Original source @LobbySOLChallengeServer.lua, lines 920-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:CheckIsInAdvanceSettleState]
LobbySOLChallengeServer.CheckIsInAdvanceSettleState = function(self)
  if self:GetSettleSequenceId() > 0 and not self:IsAllPlayerSettled() and self:GetPlayerIsSettled() then
    return true
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 928-933.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:CheckCanShowGiveUpBtn]
LobbySOLChallengeServer.CheckCanShowGiveUpBtn = function(self)
  if self._cachedConfigInfo then
    return self._cachedConfigInfo.give_up_usable_round <= self:GetSettleSequenceId()
  end
  return false
end

-- Original source @LobbySOLChallengeServer.lua, lines 935-937.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:GetCurSeason]
LobbySOLChallengeServer.GetCurSeason = function(self)
  return 2602
end

-- Original source @LobbySOLChallengeServer.lua, lines 940-942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.LobbySOLChallengeServer][string:IsModeOnOpen]
LobbySOLChallengeServer.IsModeOnOpen = function(self)
  return self:IsChallengeModeOpen() and self:IsMatchScheduleOpen()
end

return LobbySOLChallengeServer
