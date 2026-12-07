-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ModeHallServer
-- Debug sources: @ModeHallServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeHallServer = {}

-- Original source @ModeHallServer.lua, lines 13-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:Ctor]
ModeHallServer.Ctor = function(self)
  loginfo("ModeHallServer:Ctor")
  self.lobbyAdMap = {}
  self.serverLastMode = nil
  self.friendPlayingList = {}
  self.bModeDataFetched = false
  self._modeDataCallbacks = {}
end

-- Original source @ModeHallServer.lua, lines 27-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:OnInitServer]
ModeHallServer.OnInitServer = function(self)
  if not IsBuildRegionCN() then
    self._bAutoLoading = true
    if DirectLoginTracker.AutoMountListeners then
      DirectLoginTracker.AutoMountListeners()
    end
    if not self.Events then
      self.Events = {}
    end
    self.Events.evtModeDataUpdated = LuaEvent:NewIns("ModeHallServer.evtModeDataUpdated")
  end
end

-- Original source @ModeHallServer.lua, lines 59-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:OnDestroyServer]
ModeHallServer.OnDestroyServer = function(self)
  logwarning("ModeHallServer:OnDestroyServer")
  self:_FlushModeDataCallbacks(false)
end

-- Original source @ModeHallServer.lua, lines 69-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:OnGameFlowChangeEnter]
ModeHallServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall then
    self:FetchServerData()
    if not IsBuildRegionCN() and not self.bModeDataFetched then
      logwarning("[ModeHallServer] OnGameFlowChangeEnter(ModeHall): ModeData not yet fetched, fire fallback request")
      self:RequestPlayerModeData()
    end
  end
end

-- Original source @ModeHallServer.lua, lines 84-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:OnLoadingLogin2Frontend]
ModeHallServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("ModeHallServer:OnLoadingLogin2Frontend")
  if not IsBuildRegionCN() then
    self.bModeDataFetched = false
    self.serverLastMode = nil
    self.friendPlayingList = {}
    self:RequestPlayerModeData()
    self:_TryIncrementHintLoginCount()
  end
end

-- Original source @ModeHallServer.lua, lines 114-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:_TryIncrementHintLoginCount]
ModeHallServer.TryIncrementHintLoginCount = function(self)
  if Server.TipsRecordServer and Server.TipsRecordServer.bIsInitFinished then
    self:_DoIncrementHintLoginCount()
  else
    logwarning("[ModeHallServer] TipsRecordServer not ready, defer hint login count to evtFetchDataFinished")
    if Server.TipsRecordServer and Server.TipsRecordServer.events then
      local function _OnTipsReady()
        Server.TipsRecordServer.events.evtTipsRecordFetchDataFinished:RemoveListener(_OnTipsReady)
        
        self:_DoIncrementHintLoginCount()
      end
      
      Server.TipsRecordServer.events.evtTipsRecordFetchDataFinished:AddListener(_OnTipsReady)
    end
  end
end

-- Original source @ModeHallServer.lua, lines 130-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:_DoIncrementHintLoginCount]
ModeHallServer.DoIncrementHintLoginCount = function(self)
  local keys = Server.TipsRecordServer.keys
  local bGuideFinished = Module.Guide and Module.Guide.IsNewPlayerGuideFinished and Module.Guide:IsNewPlayerGuideFinished()
  if not bGuideFinished then
    return
  end
  if not Server.TipsRecordServer:GetBoolean(keys.Ma3GuideFinishedOnce) then
    Server.TipsRecordServer:SetBoolean(keys.Ma3GuideFinishedOnce, true)
    Server.TipsRecordServer:SetNumber(keys.Ma3LoginCountAfterGuide, 2)
    logwarning("[ModeHallServer] Ma3 hint: old user first login, set count=2")
  else
    local count = Server.TipsRecordServer:GetNumber(keys.Ma3LoginCountAfterGuide) or 0
    Server.TipsRecordServer:SetNumber(keys.Ma3LoginCountAfterGuide, count + 1)
    logwarning("[ModeHallServer] Ma3 hint: increment login count to", count + 1)
  end
end

-- Original source @ModeHallServer.lua, lines 149-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:OnLoadingGame2Frontend]
ModeHallServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("ModeHallServer:OnLoadingGame2Frontend")
end

-- Original source @ModeHallServer.lua, lines 154-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:FetchServerData]
ModeHallServer.FetchServerData = function(self)
  self:SendLobbyAdRequest()
end

-- Original source @ModeHallServer.lua, lines 158-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:SendLobbyAdRequest]
ModeHallServer.SendLobbyAdRequest = function(self)
  local function fOnProcessLobbyAdConfig(res)
    if res.result == 0 then
      self:ProcessLobbyAdConfig(res.ad_list)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(tostring(res.result))
    end
  end

  local req = pb.CSLobbyAdConfigReq:New()
  req:Request(fOnProcessLobbyAdConfig)
end

-- Original source @ModeHallServer.lua, lines 171-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:ProcessLobbyAdConfig]
ModeHallServer.ProcessLobbyAdConfig = function(self, lobbyAdConfig)
  self.lobbyAdMap = {}
  for k, v in pairs(lobbyAdConfig) do
    if self.lobbyAdMap[v.type] == nil then
      self.lobbyAdMap[v.type] = {}
    end
    if v.end_time == 0 or Facade.ClockManager:GetServerTimestamp() < v.end_time then
      table.insert(self.lobbyAdMap[v.type], v)
    end
  end
end

-- Original source @ModeHallServer.lua, lines 183-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:GetAdMedia]
ModeHallServer.GetAdMedia = function(self, type)
  if self.lobbyAdMap[type] == nil then
    return nil
  end
  for k, v in pairs(self.lobbyAdMap[type]) do
    if self:CheckAdMediaIsValid(v.start_time, v.end_time) then
      return v.asset
    end
  end
  return nil
end

-- Original source @ModeHallServer.lua, lines 195-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:CheckAdMediaIsValid]
ModeHallServer.CheckAdMediaIsValid = function(self, startTime, endTime)
  if startTime == 0 and endTime == 0 then
    return true
  elseif startTime == 0 then
    if endTime > Facade.ClockManager:GetServerTimestamp() then
      return true
    end
  elseif endTime == 0 then
    if startTime <= Facade.ClockManager:GetServerTimestamp() then
      return true
    end
  elseif endTime > Facade.ClockManager:GetServerTimestamp() and startTime <= Facade.ClockManager:GetServerTimestamp() then
    return true
  end
  return false
end

-- Original source @ModeHallServer.lua, lines 223-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:RequestPlayerModeData]
ModeHallServer.RequestPlayerModeData = function(self)
  if not pb.CSPlayerGetModeDataReq then
    logwarning("[ModeHallServer] CSPlayerGetModeDataReq not yet available, skip")
    self:_FlushModeDataCallbacks(false)
    return
  end
  loginfo("[ModeHallServer] >>> Sending CSPlayerGetModeDataReq")
  local req = pb.CSPlayerGetModeDataReq:New()
  req:Request(function(res)
    loginfo("[ModeHallServer] <<< CSPlayerGetModeDataRes callback fired, res:", res)
    if not res then
      logwarning("[ModeHallServer] GetPlayerModeData no response (res is nil)")
      self:_FlushModeDataCallbacks(false)
      return
    end
    if res.result ~= 0 then
      logwarning("[ModeHallServer] GetPlayerModeData failed, result:", res.result)
      self:_FlushModeDataCallbacks(false)
      return
    end
    self.bModeDataFetched = true
    self.serverLastMode = res.last_game_mode
    self.friendPlayingList = res.friend_playing or {}
    loginfo("[ModeHallServer] PlayerModeData received OK, lastMode:", self.serverLastMode, "friendsPlayingCount:", #self.friendPlayingList)
    if self.Events and self.Events.evtModeDataUpdated then
      self.Events.evtModeDataUpdated:Invoke(true, #self.friendPlayingList)
    end
    self:_FlushModeDataCallbacks(true)
  end)
end

-- Original source @ModeHallServer.lua, lines 263-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:WaitModeDataReady]
ModeHallServer.WaitModeDataReady = function(self, callback)
  if not callback then
    return
  end
  if self.bModeDataFetched then
    callback(true)
    return
  end
  table.insert(self._modeDataCallbacks, callback)
end

-- Original source @ModeHallServer.lua, lines 273-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:_FlushModeDataCallbacks]
ModeHallServer.FlushModeDataCallbacks = function(self, bSuccess)
  if not self._modeDataCallbacks or #self._modeDataCallbacks == 0 then
    return
  end
  local pendings = self._modeDataCallbacks
  self._modeDataCallbacks = {}
  for _, cb in ipairs(pendings) do
    local ok, err = pcall(cb, bSuccess and true or false)
    if not ok then
      logerror("[ModeHallServer] WaitModeDataReady callback error:", err)
    end
  end
end

-- Original source @ModeHallServer.lua, lines 288-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:GetServerLastMode]
ModeHallServer.GetServerLastMode = function(self)
  if not self.serverLastMode or self.serverLastMode == 0 then
    return nil
  end
  return self.serverLastMode
end

-- Original source @ModeHallServer.lua, lines 295-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:GetFriendPlayingList]
ModeHallServer.GetFriendPlayingList = function(self)
  return self.friendPlayingList or {}
end

-- Original source @ModeHallServer.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:IsModeDataFetched]
ModeHallServer.IsModeDataFetched = function(self)
  return self.bModeDataFetched == true
end

-- Original source @ModeHallServer.lua, lines 309-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:ReportModeSwitch]
ModeHallServer.ReportModeSwitch = function(self, lastGameMode, lastClientModeId)
  if not pb.CSPlayerReportModeSwitchReq then
    logwarning("[ModeHallServer] CSPlayerReportModeSwitchReq not yet available, skip")
    return
  end
  if not lastGameMode or lastGameMode == 0 then
    return
  end
  if not lastClientModeId or lastClientModeId == 0 then
    logwarning("[ModeHallServer] ReportModeSwitch skip: lastClientModeId is 0/nil", "(server requires a valid ModeHallGameConfig.MatchModeID, mode=", lastGameMode, ")")
    return
  end
  loginfo("[ModeHallServer] >>> Sending CSPlayerReportModeSwitchReq mode:", lastGameMode, "clientModeId:", lastClientModeId)
  local req = pb.CSPlayerReportModeSwitchReq:New()
  req.last_game_mode = lastGameMode
  req.last_client_mode_id = lastClientModeId
  req:Request(function(res)
    loginfo("[ModeHallServer] <<< CSPlayerReportModeSwitchRes callback fired, res:", res)
    if not res or res.result ~= 0 then
      logwarning("[ModeHallServer] ReportModeSwitch failed, result:", res and res.result or "nil-res", "mode:", lastGameMode)
      return
    end
    self.serverLastMode = lastGameMode
    loginfo("[ModeHallServer] ReportModeSwitch OK mode:", lastGameMode)
  end)
end

-- Original source @ModeHallServer.lua, lines 349-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:DebugMockPending]
ModeHallServer.DebugMockPending = function(self)
  self.bModeDataFetched = false
  self.serverLastMode = nil
  self.friendPlayingList = {}
  loginfo("[ModeHallServer] DebugMockPending: state reset to pre-response")
end

-- Original source @ModeHallServer.lua, lines 358-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:DebugMockResolveSuccess]
ModeHallServer.DebugMockResolveSuccess = function(self, mode)
  self.bModeDataFetched = true
  self.serverLastMode = mode
  loginfo("[ModeHallServer] DebugMockResolveSuccess: lastMode =", mode)
  self:_FlushModeDataCallbacks(true)
end

-- Original source @ModeHallServer.lua, lines 366-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:DebugMockResolveFailure]
ModeHallServer.DebugMockResolveFailure = function(self)
  self.bModeDataFetched = false
  self.serverLastMode = nil
  loginfo("[ModeHallServer] DebugMockResolveFailure")
  self:_FlushModeDataCallbacks(false)
end

-- Original source @ModeHallServer.lua, lines 374-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ModeHallServer][string:GetPendingModeDataWaiterCount]
ModeHallServer.GetPendingModeDataWaiterCount = function(self)
  return self._modeDataCallbacks and #self._modeDataCallbacks or 0
end

return ModeHallServer
