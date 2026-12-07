-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.BHDServer
-- Debug sources: @BHDServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BHDServer = {}

-- Original source @BHDServer.lua, lines 14-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:Ctor]
BHDServer.Ctor = function(self)
  self.Events = {
    evtUpdateBHDChapterInfo = LuaEvent:NewIns("BHDServer.evtUpdateBHDChapterInfo"),
    evtBHDMatchStateChanged = LuaEvent:NewIns("BHDServer.evtBHDMatchStateChanged"),
    evtBHDRewardInfoUpdated = LuaEvent:NewIns("BHDServer.evtBHDRewardInfoUpdated")
  }
  self._mapChapterId2Info = {}
  self.bReEnterInGame = false
end

-- Original source @BHDServer.lua, lines 34-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_InternalBHDJsonMessageHandlers][string:BHD_NEXT_CAMPAIGN]
BHDServer.InternalBHDJsonMessageHandlers_BHD_NEXT_CAMPAIGN = function(self, messageTable)
  local readyNextReqMessageTable = {}
  readyNextReqMessageTable.chapter_id = math.tointeger(messageTable.NextCampaignId)
  readyNextReqMessageTable.team_id = self:_GetTeamId(messageTable)
  readyNextReqMessageTable.is_ready = true
  readyNextReqMessageTable.is_exit_team = false
  readyNextReqMessageTable.when = "InSettlement"
  self:DoReqBHDReadyNextGame(readyNextReqMessageTable)
end

-- Original source @BHDServer.lua, lines 46-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_InternalBHDJsonMessageHandlers][string:BHD_RESTART_CAMPAIGN]
BHDServer.InternalBHDJsonMessageHandlers_BHD_RESTART_CAMPAIGN = function(self, messageTable)
  local readyNextReqMessageTable = {}
  readyNextReqMessageTable.chapter_id = self:_GetCurrentChapterId(messageTable)
  readyNextReqMessageTable.team_id = self:_GetTeamId(messageTable)
  readyNextReqMessageTable.is_ready = true
  readyNextReqMessageTable.is_exit_team = false
  readyNextReqMessageTable.when = "InSettlement"
  self:DoReqBHDReadyNextGame(readyNextReqMessageTable)
end

-- Original source @BHDServer.lua, lines 58-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_InternalBHDJsonMessageHandlers][string:BHD_LEAVE_TEAM]
BHDServer.InternalBHDJsonMessageHandlers_BHD_LEAVE_TEAM = function(self, messageTable)
  local readyNextReqMessageTable = {}
  readyNextReqMessageTable.chapter_id = self:_GetCurrentChapterId(messageTable)
  readyNextReqMessageTable.team_id = self:_GetTeamId(messageTable)
  readyNextReqMessageTable.is_ready = false
  readyNextReqMessageTable.is_exit_team = true
  readyNextReqMessageTable.when = messageTable.When
  self:DoReqBHDReadyNextGame(readyNextReqMessageTable)
end

-- Original source @BHDServer.lua, lines 69-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_InternalBHDJsonMessageHandlers][string:BHD_RETURN_TO_LOBBY]
BHDServer.InternalBHDJsonMessageHandlers_BHD_RETURN_TO_LOBBY = function(self, messageTable)
  local readyNextReqMessageTable = {}
  readyNextReqMessageTable.chapter_id = self:_GetCurrentChapterId(messageTable)
  readyNextReqMessageTable.team_id = self:_GetTeamId(messageTable)
  readyNextReqMessageTable.is_ready = false
  readyNextReqMessageTable.is_exit_team = false
  readyNextReqMessageTable.when = "InSettlement"
  self:ProcessBackToLobby(messageTable)
end

-- Original source @BHDServer.lua, lines 82-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_GetCurrentChapterId]
BHDServer.GetCurrentChapterId = function(self, messageTable)
  local chapterId = 0
  if messageTable.CurrentCampaignId and math.tointeger(messageTable.CurrentCampaignId) then
    chapterId = math.tointeger(messageTable.CurrentCampaignId)
  else
    chapterId = Server.GameModeServer:GetMapID()
  end
  return chapterId
end

-- Original source @BHDServer.lua, lines 92-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_GetTeamId]
BHDServer.GetTeamId = function(self, messageTable)
  local teamId = 0
  if Server.TeamServer:IsInTeam() then
    if messageTable.TeamId and math.tointeger(messageTable.TeamId) then
      teamId = math.tointeger(messageTable.TeamId)
    else
      teamId = Server.TeamServer:GetTeamID()
    end
  end
  return teamId
end

-- Original source @BHDServer.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:OnInitServer]
BHDServer.OnInitServer = function(self)
  self:AddListeners()
end

-- Original source @BHDServer.lua, lines 110-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:OnDestroyServer]
BHDServer.OnDestroyServer = function(self)
  self:RemoveUploadTimer()
  self:RemoveListeners()
  self:RemoveAllLuaEvent()
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self._mapChapterId2Info = {}
  self.bhdPbData = nil
  self.bhdJsonObj = nil
end

-- Original source @BHDServer.lua, lines 121-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:AddListeners]
BHDServer.AddListeners = function(self)
  self:AddLuaEvent(Server.TeamServer.Events.evtQuickJoinModeChange, self._OnOpenQuickJoinModeChanged, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtLobbyJoinMatch, self._OnPlayerJoinMatch, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self.AddUploadTimer, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self.RemoveUploadTimer, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self.RemoveUploadTimer, self)
  if DFHD_LUA == 1 then
    self:_AddJsonListeners()
  end
end

-- Original source @BHDServer.lua, lines 141-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_AddJsonListeners]
BHDServer.AddJsonListeners = function(self)
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  if bhdGameController then
    for jsonTypeName, fMessageHandler in pairs(BHDServer._InternalBHDJsonMessageHandlers) do
      if fMessageHandler and type(fMessageHandler) == GlobalStr.FUNCTION then
        bhdGameController:RegJsonProtoHandler(jsonTypeName, fMessageHandler, self)
      end
    end
  end
end

-- Original source @BHDServer.lua, lines 152-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:RemoveListeners]
BHDServer.RemoveListeners = function(self)
  self:RemoveLuaEvent(Server.TeamServer.Events.evtQuickJoinModeChange, self._OnOpenQuickJoinModeChanged)
  self:RemoveLuaEvent(Server.MatchServer.Events.evtLobbyJoinMatch, self._OnPlayerJoinMatch)
  self:RemoveLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self.AddUploadTimer)
  self:RemoveLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self.RemoveUploadTimer)
  self:RemoveLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self.RemoveUploadTimer)
  if DFHD_LUA == 1 then
    self:_RemoveJsonListeners()
  end
end

-- Original source @BHDServer.lua, lines 165-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_RemoveJsonListeners]
BHDServer.RemoveJsonListeners = function(self)
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  if bhdGameController then
    bhdGameController:RemoveAllJsonProtoListenerByCaller(self)
  end
end

-- Original source @BHDServer.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:OnLoadingGame2Frontend]
BHDServer.OnLoadingGame2Frontend = function(self, gameFlowType)
end

-- Original source @BHDServer.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:OnLoadingFrontend2Game]
BHDServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self.curMysteryShopItems = {}
end

-- Original source @BHDServer.lua, lines 190-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:OnGameFlowChangeEnter]
BHDServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if (gameFlowType == EGameFlowStageType.LobbyBHD or gameFlowType == EGameFlowStageType.ModeHallToLobbyBHD) and Server.ModuleSwitcherServer:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHD) == EFirstLockResult.Open then
    self:ReqBHDGetChapterList()
    self:ReqRewardsInfo()
  end
end

-- Original source @BHDServer.lua, lines 199-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:FetchServerData]
BHDServer.FetchServerData = function(self)
end

-- Original source @BHDServer.lua, lines 232-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ReqBHDGetChapterList]
BHDServer.ReqBHDGetChapterList = function(self, fCallback)
  local function fOnGetChapterListRes(res)
    if res.result == 0 and res.chapter_infos then
      for _, chapterInfo in pairs(res.chapter_infos) do
        if chapterInfo and chapterInfo.chapter_id then
          self._mapChapterId2Info[chapterInfo.chapter_id] = chapterInfo
        end
      end
      self.Events.evtUpdateBHDChapterInfo:Invoke()
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSBhdGetChapterListReq:New()
  req:Request(fOnGetChapterListRes)
end

-- Original source @BHDServer.lua, lines 251-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ReqRewardsInfo]
BHDServer.ReqRewardsInfo = function(self, fCallback)
  local function fOnGetChapterListRes(res)
    if res.result == 0 and res.reward_info then
      self.rewardOwnInfoList = res.reward_info
      
      self.Events.evtBHDRewardInfoUpdated:Invoke(self.rewardOwnInfoList)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSBhdGetRewardInfoReq:New()
  req:Request(fOnGetChapterListRes)
end

-- Original source @BHDServer.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetRewardOwnedInfoList]
BHDServer.GetRewardOwnedInfoList = function(self)
  return self.rewardOwnInfoList or {}
end

-- Original source @BHDServer.lua, lines 269-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:StartBHDQuickJoin]
BHDServer.StartBHDQuickJoin = function(self, fSuccessCallback, fFailCallback)
  self:RemoveQuickJoinTimer()
  self:AddQuickJoinTimer()
end

-- Original source @BHDServer.lua, lines 276-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ReqBHDQuickJoin]
BHDServer.ReqBHDQuickJoin = function(self, fCallback)
  local function fOnReqQuickJoinRes(res)
    if res.result == 0 then
      local teamId = res.team_id
      
      if teamId and teamId ~= 0 then
        loginfo("BHDServer:ReqBHDQuickJoin 快速加入成功 teamId = ", teamId)
        if not self:GetIsQuickJoinSucceed() then
          self:SetQuickJoinMatchState(EBHDQuickJoinMatchState.Matched)
          Server.TeamServer:UpdateTeamInfos(teamId, fCallback)
        end
        self:RemoveQuickJoinTimer()
      else
        if fCallback then
          fCallback(false)
        end
        logerror("BHDServer:ReqBHDQuickJoin(fCallback) 快速加入失败")
      end
    else
      if fCallback then
        fCallback(false)
      end
      logerror("BHDServer:ReqBHDQuickJoin(fCallback) 快速加入失败")
    end
  end

  self:SetQuickJoinMatchState(EBHDQuickJoinMatchState.Matching)
  local req = pb.CSBhdQuickJoinReq:New()
  req:Request(fOnReqQuickJoinRes)
  loginfo("BHDServer:ReqBHDQuickJoin 快速加入请求")
end

-- Original source @BHDServer.lua, lines 302-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:AddQuickJoinTimer]
BHDServer.AddQuickJoinTimer = function(self)
  if not self.quickJoinTimer then
    self.quickJoinTimer = Timer:NewIns(3, -1)
    self.quickJoinTimer:AddListener(self.ReqBHDQuickJoin, self)
    self.quickJoinTimer:Start()
    self:ReqBHDQuickJoin()
    loginfo("BHDServer:AddQuickJoinTimer 添加快速加入计时器")
  end
end

-- Original source @BHDServer.lua, lines 312-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:CancelQuickJoin]
BHDServer.CancelQuickJoin = function(self)
  self:RemoveQuickJoinTimer()
  self:SetQuickJoinMatchState(EBHDQuickJoinMatchState.InIdle)
end

-- Original source @BHDServer.lua, lines 317-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:SetQuickJoinMatchState]
BHDServer.SetQuickJoinMatchState = function(self, state)
  if state ~= self.quickJoinMatchState then
    self.quickJoinMatchState = state
    self.Events.evtBHDMatchStateChanged:Invoke(state)
  end
end

-- Original source @BHDServer.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetIsQuickJoining]
BHDServer.GetIsQuickJoining = function(self)
  return self.quickJoinMatchState == EBHDQuickJoinMatchState.Matching
end

-- Original source @BHDServer.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetIsQuickJoinSucceed]
BHDServer.GetIsQuickJoinSucceed = function(self)
  return self.quickJoinMatchState == EBHDQuickJoinMatchState.Matched
end

-- Original source @BHDServer.lua, lines 332-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:RemoveQuickJoinTimer]
BHDServer.RemoveQuickJoinTimer = function(self)
  if self.quickJoinTimer then
    self.quickJoinTimer:Release()
    self.quickJoinTimer = nil
    loginfo("BHDServer:RemoveQuickJoinTimer 移除快速加入计时器")
  end
end

-- Original source @BHDServer.lua, lines 341-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ReqSingleBeginMatch]
BHDServer.ReqSingleBeginMatch = function(self, chapterId, mode, fCallback)
  local function fOnReqSingleBeginMatchRes(res)
    if res.result == 0 then
      Server.MatchServer:StartMatching()
    else
      logerror("BHDServer:ReqSingleBeginMatch 开局失败")
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSBhdSingleBeginMatchReq:New()
  req.chapter_id = chapterId or -1
  req.Mode = mode
  if DFHD_LUA == 1 then
    req.client_version = BHDHelperTool.GetLocalBHDClientVersion()
  else
    req.client_version = 0
  end
  req:Request(fOnReqSingleBeginMatchRes)
end

-- Original source @BHDServer.lua, lines 363-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetChapterInfoList]
BHDServer.GetChapterInfoList = function(self)
  return self._mapChapterId2Info
end

-- Original source @BHDServer.lua, lines 367-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetChapterInfoByChapterId]
BHDServer.GetChapterInfoByChapterId = function(self, chapterId)
  chapterId = tonumber(chapterId)
  if not chapterId then
    return nil
  end
  if self._mapChapterId2Info and self._mapChapterId2Info[chapterId] then
    return self._mapChapterId2Info[chapterId]
  end
  return nil
end

-- Original source @BHDServer.lua, lines 376-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ReqDelReddot]
BHDServer.ReqDelReddot = function(self, chapterId, fCallback)
  if chapterId and self._mapChapterId2Info[chapterId] and self._mapChapterId2Info[chapterId].reddot_flag and self._mapChapterId2Info[chapterId].reddot_flag ~= 0 then
    local function fOnReqCancelReddotRes(res)
      if res.result == 0 then
        self._mapChapterId2Info[chapterId].reddot_flag = 0
      end
      if fCallback then
        fCallback(res)
      end
    end
    
    local req = pb.CSBhdCancelRedDotReq:New()
    req.chapter_id = chapterId
    req.reddot_flag = 0
    req:Request(fOnReqCancelReddotRes, {bEnableHighFrequency = true})
  end
  return nil
end

-- Original source @BHDServer.lua, lines 393-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ReqUploadTeamInfo]
BHDServer.ReqUploadTeamInfo = function(self)
  local teamSvr = Server.TeamServer
  if teamSvr and teamSvr:IsInTeam() then
    local teamId = teamSvr:GetTeamId()
    local mapId = teamSvr:GetTeamMatchMode().map_id or 0
    
    local function fCSBhdTeamInfoUpdateRes(res)
      if res.result == 0 then
        loginfo("BHDServer:ReqUploadTeamInfo 上报成功teamId = ", teamId, "mapId=", mapId)
      end
    end
    
    local req = pb.CSBhdTeamInfoUpdateReq:New()
    req.team_id = teamId
    req.map_id = mapId
    req:Request(fCSBhdTeamInfoUpdateRes)
  end
end

-- Original source @BHDServer.lua, lines 413-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ReqWorldRecord]
BHDServer.ReqWorldRecord = function(self, chapterId, fCallback)
  local function fCSBhdGetTimeCostWRRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSBhdGetTimeCostWRReq:New()
  req.chapter_id = chapterId
  req:Request(fCSBhdGetTimeCostWRRes, {bEnableHighFrequency = true})
end

-- Original source @BHDServer.lua, lines 424-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_OnOpenQuickJoinModeChanged]
BHDServer.OnOpenQuickJoinModeChanged = function(self)
  if Server.TeamServer:CheckIsInBHDMode() and Server.TeamServer:IsCaptial() then
    self:ReqUploadTeamInfo()
    if Server.TeamServer:GetOpenQuickJoinMode() then
      self:AddUploadTimer()
    else
      self:RemoveUploadTimer()
    end
  end
end

-- Original source @BHDServer.lua, lines 435-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:_OnPlayerJoinMatch]
BHDServer.OnPlayerJoinMatch = function(self)
  if Server.TeamServer:CheckIsInBHDMode() and Server.TeamServer:IsCaptial() and Server.TeamServer:GetOpenQuickJoinMode() then
    self:ReqUploadTeamInfo()
    self:RemoveUploadTimer()
  end
end

-- Original source @BHDServer.lua, lines 443-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:AddUploadTimer]
BHDServer.AddUploadTimer = function(self)
  local teamSvr = Server.TeamServer
  local matchMode = teamSvr:GetTeamMatchMode()
  if teamSvr and teamSvr:IsInTeam() and matchMode.game_mode == MatchGameMode.BlackHawkDown and teamSvr:GetOpenQuickJoinMode() and teamSvr:IsCaptial() then
    if not self.uploadTimer then
      self.uploadTimer = Timer:NewIns(10, 0)
      self.uploadTimer:AddListener(self.ReqUploadTeamInfo, self)
      self.uploadTimer:Start()
    end
  elseif self.uploadTimer then
    self:RemoveUploadTimer()
  end
end

-- Original source @BHDServer.lua, lines 461-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:RemoveUploadTimer]
BHDServer.RemoveUploadTimer = function(self)
  if self.uploadTimer then
    self.uploadTimer:Release()
    self.uploadTimer = nil
  end
end

-- Original source @BHDServer.lua, lines 476-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetAvailableMatchModes]
BHDServer.GetAvailableMatchModes = function(self)
  local bhdMatchModes = {}
  if self._mapChapterId2Info then
    for _, chapterInfo in pairs(self._mapChapterId2Info) do
      if chapterInfo and chapterInfo.mode_info then
        table.insert(bhdMatchModes, chapterInfo.mode_info)
      end
    end
  end
  table.sort(bhdMatchModes, function(LMode, RMode)
    local LModeId = tonumber(LMode.map_id)
    local RModeId = tonumber(RMode.map_id)
    return LModeId < RModeId
  end)
  return bhdMatchModes
end

-- Original source @BHDServer.lua, lines 504-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetIsBHDDownloaded]
BHDServer.GetIsBHDDownloaded = function(self)
  self.isDownloaded = setdefault(self.isDownloaded, true)
  return self.isDownloaded
end

-- Original source @BHDServer.lua, lines 509-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:SetBHDDownloaded]
BHDServer.SetBHDDownloaded = function(self, bDownloaded)
  bDownloaded = setdefault(bDownloaded, false)
  self.isDownloaded = bDownloaded
end

-- Original source @BHDServer.lua, lines 521-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:DoReqBHDLastSettlementInfo]
BHDServer.DoReqBHDLastSettlementInfo = function(self, fCallback)
  local function fOnBhdGetLastSettInfoRes(res)
    if res.result == 0 then
      local lastSettlementInfo = {
        roomId = res.last_record_roomid,
        
        record = res.last_record
      }
      if fCallback then
        fCallback(true, lastSettlementInfo)
      end
      loginfo("BHDServer:DoReqBHDLastSettlementInfo 获取上一局结算信息成功", lastSettlementInfo.roomId, lastSettlementInfo.record.team_id)
    else
      if fCallback then
        fCallback(false, nil)
      end
      logerror("BHDServer:DoReqBHDLastSettlementInfo(fCallback) 获取上一局结算信息失败")
    end
  end

  local req = pb.CSBhdGetLastSettInfoReq:New()
  req.none = 0
  req:Request(fOnBhdGetLastSettInfoRes)
  loginfo("BHDServer:DoReqBHDLastSettlementInfo 获取上一局结算信息")
end

-- Original source @BHDServer.lua, lines 546-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:DoReqBHDVersionUpdate]
BHDServer.DoReqBHDVersionUpdate = function(self, bhdBuildVersion)
  local function fOnBHDVersionUpdate(res)
    if res.result == 0 then
      loginfo("BHDServer:DoReqBHDVersionUpdate 同步版本更新协议成功")
    else
      loginfo("BHDServer:DoReqBHDVersionUpdate 同步版本更新协议失败")
    end
  end

  local req = pb.CSAccountBhdClientVersionUpdateReq:New()
  req.bhd_build_version = bhdBuildVersion
  req:Request(fOnBHDVersionUpdate)
  loginfo("BHDServer:DoReqBHDVersionUpdate 同步版本更新协议")
end

-- Original source @BHDServer.lua, lines 566-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:DoReqBHDReadyNextGame]
BHDServer.DoReqBHDReadyNextGame = function(self, messageTable, fCallback)
  if Server.TeamServer:IsInTeam() and messageTable.team_id and messageTable.team_id ~= 0 then
    local function fOnTeamBhdNextLevelReadyRes(res)
      if res.result == 0 then
        local chapter_id = messageTable.chapter_id
        
        if chapter_id ~= 0 then
          logwarning("[ BHD重试|下一关 DS核心流程 - Ready 02] BHDServer:DoReqBHDTeamReadyNextGame 组队准备成功 chapter_id = ", chapter_id, "team_id = ", messageTable.team_id)
          self:SetIsReEnterInGame(true)
          if fCallback then
            fCallback(true)
          end
        else
          if fCallback then
            fCallback(false)
          end
          logerror("BHDServer:DoReqBHDTeamReadyNextGame(fCallback) 准备失败")
        end
      else
        if fCallback then
          fCallback(false)
        end
        logerror("BHDServer:DoReqBHDTeamReadyNextGame(fCallback) 准备失败")
      end
      if Server.TeamServer:IsInTeam() then
        Server.TeamServer:UpdateTeamInfos()
      end
    end
    
    local req = pb.CSTeamBhdNextLevelReadyTReq:New()
    req.chapter_id = messageTable.chapter_id
    req.team_id = messageTable.team_id
    req.is_ready = messageTable.is_ready
    req:Request(fOnTeamBhdNextLevelReadyRes)
    loginfo("BHDServer:DoReqBHDReadyNextGame 准备请求", messageTable.is_ready)
  else
    local function fOnBhdNextLevelReadyRes(res)
      if res.result == 0 then
        local chapter_id = messageTable.chapter_id
        
        if chapter_id ~= 0 then
          logwarning("[ BHD重试|下一关 DS核心流程 - Ready 02] BHDServer:DoReqBHDTeamReadyNextGame 单人准备成功 chapter_id = ", chapter_id)
          self:SetIsReEnterInGame(true)
          if fCallback then
            fCallback(true)
          end
        else
          if fCallback then
            fCallback(false)
          end
          logerror("BHDServer:DoReqBHDReadyNextGame(fCallback) 准备失败")
        end
      else
        if fCallback then
          fCallback(false)
        end
        logerror("BHDServer:DoReqBHDReadyNextGame(fCallback) 准备失败")
      end
    end
    
    local req = pb.CSBhdNextLevelReadyReq:New()
    req.chapter_id = messageTable.chapter_id
    req.is_ready = messageTable.is_ready
    req:Request(fOnBhdNextLevelReadyRes)
    loginfo("BHDServer:DoReqBHDReadyNextGame 准备请求", messageTable.is_ready)
  end
  self:ProcessBackToLobby(messageTable)
end

-- Original source @BHDServer.lua, lines 622-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:ProcessBackToLobby]
BHDServer.ProcessBackToLobby = function(self, messageTable)
  self:CacheLastSettlementData(Server.TeamServer:GetTeamID(), Server.MatchServer:GetDsRoomId())
  if not messageTable.is_ready then
    if messageTable.is_exit_team and Server.TeamServer:IsInTeam() then
      if messageTable.when == "InGame" then
        logwarning("BHDServer [退队逻辑] BHD_LEAVE_TEAM UE5游戏中止（中途退局），记录上一局结算数据")
      else
        logwarning("BHDServer:ProcessBackToLobby(messageTable) [退队逻辑] UE5游戏终止（完整结算），记录上一局结算数据")
      end
      Server.TeamServer:ExitTeam()
    end
  else
    logwarning("BHDServer:ProcessBackToLobby(messageTable) UE5游戏继续，UE4仍在后台休眠，记录上一局结算数据")
  end
end

-- Original source @BHDServer.lua, lines 643-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:CacheLastSettlementData]
BHDServer.CacheLastSettlementData = function(self, teamId, dsIp)
  declare_if_nil(self, "mapTeamId2SettlementDsIp", {})
  self.mapTeamId2SettlementDsIp[teamId] = dsIp
end

-- Original source @BHDServer.lua, lines 648-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:CheckIsSettlementFinished]
BHDServer.CheckIsSettlementFinished = function(self, teamId, dsIp)
  declare_if_nil(self, "mapTeamId2SettlementDsIp", {})
  return self.mapTeamId2SettlementDsIp[teamId] == dsIp
end

-- Original source @BHDServer.lua, lines 653-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:SetIsReEnterInGame]
BHDServer.SetIsReEnterInGame = function(self, bReEnterInGame)
  self.bReEnterInGame = bReEnterInGame
end

-- Original source @BHDServer.lua, lines 657-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BHDServer][string:GetIsReEnterInGame]
BHDServer.GetIsReEnterInGame = function(self)
  return self.bReEnterInGame
end

return BHDServer
