-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.MossServer
-- Debug sources: @MossServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossServer = {}

-- Original source @MossServer.lua, lines 13-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:Ctor]
MossServer.Ctor = function(self)
  loginfo("MossServer:Ctor")
  self.lobbyAdMap = {}
  self._MossHeartFailCount = 0
  self._bJoinMossRoom = false
  self._bMossIsOnOpen = false
  self._bStartMoss = false
  self._sessionId = -1
  self._bStartMossing = false
  self._mossRoomName = nil
  self._bPlayerBanned = false
  self._singleActiveAIList = {}
  self._groupActiveAIList = {}
  self._linkedAIList = {}
end

-- Original source @MossServer.lua, lines 29-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:OnInitServer]
MossServer.OnInitServer = function(self)
  self.Events = {
    evtOnMossNotInActive = LuaEvent:NewIns("evtOnMossNotInActive"),
    evtPlayerIsBanned = LuaEvent:NewIns("evtPlayerIsBanned"),
    evtOnMossOpen = LuaEvent:NewIns("evtOnMossOpen"),
    evtHideMoss = LuaEvent:NewIns("evtHideMoss"),
    evtShowMoss = LuaEvent:NewIns("evtShowMoss"),
    evtStartMoss = LuaEvent:NewIns("evtStartMoss"),
    evtOnStartMossFailed = LuaEvent:NewIns("evtOnStartMossFailed"),
    evtNeedExitRoom = LuaEvent:NewIns("evtNeedExitRoom")
  }
  self:AddLuaEvent(Server.AccountServer.Events.evtOnGetPunishNtf, self._OnPlayerIsBanned, self)
end

-- Original source @MossServer.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:OnDestroyServer]
MossServer.OnDestroyServer = function(self)
  logwarning("MossServer:OnDestroyServer")
  self:RemoveLuaEvent(Server.AccountServer.Events.evtOnGetPunishNtf)
  self:SendMossStopReq()
end

-- Original source @MossServer.lua, lines 50-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:OnGameFlowChangeEnter]
MossServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self:FetchServerData()
  end
end

-- Original source @MossServer.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:OnLoadingLogin2Frontend]
MossServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logwarning("MossServer:OnLoadingLogin2Frontend")
  self:FetchServerData()
end

-- Original source @MossServer.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:OnLoadingGame2Frontend]
MossServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logwarning("MossServer:OnLoadingGame2Frontend")
  self:FetchServerData()
end

-- Original source @MossServer.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:FetchServerData]
MossServer.FetchServerData = function(self)
  self:SendMossOpenReq()
end

-- Original source @MossServer.lua, lines 70-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:_OnPlayerIsBanned]
MossServer.OnPlayerIsBanned = function(self)
  loginfo("[MossServer] _OnPlayerIsBanned")
  self._bPlayerBanned = true
  self.Events.evtPlayerIsBanned:Invoke()
end

-- Original source @MossServer.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:CheckIsOnOpen]
MossServer.CheckIsOnOpen = function(self)
  return self:CheckExistActiveAI() and self._bMossIsOnOpen and not self._bPlayerBanned
end

-- Original source @MossServer.lua, lines 80-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:GetMossRoomName]
MossServer.GetMossRoomName = function(self)
  if self._mossRoomName == nil then
    math.randomseed(Facade.ClockManager:GetLocalTimestamp())
    local sessionId = self:GetSessionId()
    self._mossRoomName = Server.AccountServer:GetPlayerIdStr() .. sessionId
  end
  loginfo("[MossServer] mossRoomName:", self._mossRoomName)
  return self._mossRoomName
end

-- Original source @MossServer.lua, lines 90-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:GetSessionId]
MossServer.GetSessionId = function(self)
  if self._sessionId == -1 then
    math.randomseed(Facade.ClockManager:GetLocalTimestamp())
    self._sessionId = math.random(2147483647)
  end
  loginfo("[MossServer] GetSessionId:", self._sessionId)
  return self._sessionId
end

-- Original source @MossServer.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SetJoinMossRoom]
MossServer.SetJoinMossRoom = function(self, bJoin)
  self._bJoinMossRoom = bJoin
end

-- Original source @MossServer.lua, lines 103-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:CheckStartMoss]
MossServer.CheckStartMoss = function(self, aiList)
  if not self._bStartMoss and not self._bStartMossing then
    self:SendMossStartReq(aiList)
  end
end

-- Original source @MossServer.lua, lines 109-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:CheckMossIsStart]
MossServer.CheckMossIsStart = function(self)
  loginfo("[MossServer] CheckMossIsStart", self._bStartMoss)
  return self._bStartMoss
end

-- Original source @MossServer.lua, lines 115-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendMossOpenReq]
MossServer.SendMossOpenReq = function(self)
  if UGameplayBlueprintHelper.IsRegionOverseas() then
    loginfo("[MossServer] IsRegionOverseas:true")
    return
  else
    loginfo("[MossServer] IsRegionOverseas:false")
  end
  loginfo("[MossServer] SendMossOpenReq")

  local function fOnMossOpen(res)
    if res.result == 0 then
      loginfo("[MossServer] moss get open state success:", res.singleFunc_open, res.groupFunc_open, res.is_banned)
      self._bMossIsOnOpen = res.singleFunc_open or res.groupFunc_open
      self._bPlayerBanned = res.is_banned
      self._singleActiveAIList = res.singleAi_list
      self._groupActiveAIList = res.groupAi_list
    else
      logerror("[MossServer] moss get open state failed:", res.result)
      self._bMossIsOnOpen = false
    end
    self.Events.evtOnMossOpen:Invoke(self._bMossIsOnOpen)
  end

  local req = pb.CSMossaiChatFuncInfoReq:New()
  req:Request(fOnMossOpen)
end

-- Original source @MossServer.lua, lines 141-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendMossStartReq]
MossServer.SendMossStartReq = function(self, aiList)
  loginfo("[MossServer] SendMossStartReq")
  if self._bStartMoss then
    loginfo("[MossServer] moss start already!")
    return
  end
  if self._bStartMossing then
    loginfo("[MossServer] moss start pending!")
    return
  end

  local function fOnMossStart(res)
    self._bStartMossing = false
    if res.result == 0 then
      loginfo("[MossServer] moss start success!")
      self._bStartMoss = true
      if self._hMossHeartTimer == nil then
        self._hMossHeartTimer = Timer:NewIns(30, 0)
        self._hMossHeartTimer:AddListener(self.SendMossHeartReq, self)
        self._hMossHeartTimer:Start()
      end
      self.Events.evtStartMoss:Invoke()
    elseif res.result == Err.MossAIBusy or res.result == Err.MossAICallRemoteAgentFail then
      logerror("[MossServer] moss start failed:", res.result)
      self._bStartMoss = false
      self.Events.evtOnStartMossFailed:Invoke()
      self.Events.evtNeedExitRoom:Invoke()
    elseif res.result == Err.MossAIDisable or res.result == Err.MossAINotInActTime then
      logerror("[MossServer] moss start not in active:", res.result)
      self.Events.evtOnMossNotInActive:Invoke()
      self._bStartMoss = false
      self._bMossIsOnOpen = false
    elseif res.result == Err.MossAIPlayerBan then
      logerror("[MossServer] moss start player had banned:", res.result)
      self.Events.evtPlayerIsBanned:Invoke()
      self._bStartMoss = false
      self._bPlayerBanned = true
    elseif res.result == Err.MossAIRoleInvalid then
      logerror("[MossServer] moss start ai invalid:", res.result)
      self._bStartMoss = false
      self:SendMossOpenReq()
      self.Events.evtOnStartMossFailed:Invoke()
      self.Events.evtNeedExitRoom:Invoke()
    else
      logerror("[MossServer] moss start failed by others:", res.result)
      self._bStartMoss = false
      self.Events.evtOnStartMossFailed:Invoke()
      self.Events.evtNeedExitRoom:Invoke()
    end
  end

  self._bStartMossing = true
  loginfo("[MossServer] SendMossStartReq SetStartMossing Send:", self._bStartMossing)
  local req = pb.CSMossaiChatStartReq:New()
  req.gvoice_room = self:GetMossRoomName()
  req.session_id = self:GetSessionId()
  self._linkedAIList = aiList
  req.role_list = aiList
  req:Request(fOnMossStart, {bEnableHighFrequency = true})
end

-- Original source @MossServer.lua, lines 202-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendMossHeartReq]
MossServer.SendMossHeartReq = function(self)
  loginfo("[MossServer] SendMossHeartReq")

  local function fOnMossHeart(res)
    if res.result == 0 then
      self._MossHeartFailCount = 0
      loginfo("[MossServer] moss heart success!")
    elseif res.result == Err.MossAIBusy or res.result == Err.MossAICallRemoteAgentFail then
      logerror("[MossServer] moss heart failed:", res.result)
      self._MossHeartFailCount = self._MossHeartFailCount + 1
      if self._MossHeartFailCount >= 2 then
        self:ReleaseHeartTimer()
        logerror("[MossServer] moss heart repeat failed!")
      end
    elseif res.result == Err.MossAIDisable or res.result == Err.MossAINotInActTime then
      logerror("[MossServer] moss heart not in active:", res.result)
      self:ReleaseHeartTimer()
      self.Events.evtOnMossNotInActive:Invoke()
      self._bMossIsOnOpen = false
    elseif res.result == Err.MossAIPlayerBan then
      logerror("[MossServer] moss heart player had banned:", res.result)
      self:ReleaseHeartTimer()
      self.Events.evtPlayerIsBanned:Invoke()
      self._bPlayerBanned = true
    elseif res.result == Err.MossAIRoleInvalid then
      logerror("[MossServer] moss heart ai had banned:", res.result)
      self:SendMossOpenReq()
      self.Events.evtNeedExitRoom:Invoke()
    else
      logerror("[MossServer] moss heart failed by others:", res.result)
      self.Events.evtNeedExitRoom:Invoke()
    end
  end

  local req = pb.CSMossaiChatHeartBeatReq:New()
  req.session_id = self:GetSessionId()
  req.role_list = self._linkedAIList
  req:Request(fOnMossHeart)
end

-- Original source @MossServer.lua, lines 241-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendMossStopReq]
MossServer.SendMossStopReq = function(self)
  loginfo("[MossServer] SendMossStopReq")
  if not self._bStartMoss then
    loginfo("[MossServer] SendMossStopReq no need!")
    return
  end

  local function fOnMossStop(res)
    if res.result == 0 then
      loginfo("[MossServer] moss stop success!")
    else
      logerror("[MossServer] moss stop failed:", res.result)
    end
  end

  local req = pb.CSMossaiChatStopReq:New()
  req.session_id = self:GetSessionId()
  req:Request(fOnMossStop)
  self:ReleaseHeartTimer()
end

-- Original source @MossServer.lua, lines 263-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendInviteAIEnterRoom]
MossServer.SendInviteAIEnterRoom = function(self, inviteOpenIdList, playTime)
  playTime = setdefault(playTime, 0)
  for key, value in pairs(inviteOpenIdList) do
    loginfo("[MossServer] SendInviteAIEnterRoom", value)
  end
  local req = pb.CSMossaiChatSwitchRoleReq:New()
  req.gvoice_room = self:GetMossRoomName()
  req.session_id = self:GetSessionId()
  self._linkedAIList = inviteOpenIdList
  req.role_list = inviteOpenIdList
  req.play_time = playTime

  local function fCallback(res)
    if res.result == 0 then
      loginfo("[MossServer] moss SendInviteAIEnterRoom success!")
    else
      logerror("[MossServer] moss SendInviteAIEnterRoom failed:", res.result)
    end
  end

  req:Request(fCallback)
end

-- Original source @MossServer.lua, lines 286-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendInterruptAI]
MossServer.SendInterruptAI = function(self, playTime)
  loginfo("[MossServer] SendInterruptAI", playTime)
  local req = pb.CSMossaiChatInterruptReq:New()
  req.gvoice_room = self:GetMossRoomName()
  req.session_id = self:GetSessionId()
  req.play_time = playTime

  local function fCallback(res)
    if res.result == 0 then
      loginfo("[MossServer] moss SendInterruptAI success!")
    else
      logerror("[MossServer] moss SendInterruptAI failed:", res.result)
    end
  end

  req:Request(fCallback)
end

-- Original source @MossServer.lua, lines 303-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendAIAutoChat]
MossServer.SendAIAutoChat = function(self)
  loginfo("[MossServer] SendAIAutoChat")
  local req = pb.CSMossaiChatAutoChatReq:New()
  req.gvoice_room = self:GetMossRoomName()
  req.session_id = self:GetSessionId()

  local function fCallback(res)
    if res.result == 0 then
      loginfo("[MossServer] moss SendAIAutoChat success!")
    else
      logerror("[MossServer] moss SendAIAutoChat failed:", res.result)
    end
  end

  req:Request(fCallback)
end

-- Original source @MossServer.lua, lines 319-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:SendAIOpeningAutoChat]
MossServer.SendAIOpeningAutoChat = function(self)
  loginfo("[MossServer] SendAIOpeningAutoChat")
  local req = pb.CSMossaiChatOpeningRemarksReq:New()
  req.gvoice_room = self:GetMossRoomName()
  req.session_id = self:GetSessionId()

  local function fCallback(res)
    if res.result == 0 then
      loginfo("[MossServer] moss SendAIOpeningAutoChat success!")
    else
      logerror("[MossServer] moss SendAIOpeningAutoChat failed:", res.result)
    end
  end

  req:Request(fCallback)
end

-- Original source @MossServer.lua, lines 335-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:ReleaseHeartTimer]
MossServer.ReleaseHeartTimer = function(self)
  loginfo("[MossServer] ReleaseHeartTimer")
  self._MossHeartFailCount = 0
  self:ResetRoomName()
  if self._hMossHeartTimer then
    self._hMossHeartTimer:Release()
    self._hMossHeartTimer = nil
  end
  self._bStartMoss = false
  self._bStartMossing = false
end

-- Original source @MossServer.lua, lines 347-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:ResetRoomName]
MossServer.ResetRoomName = function(self)
  loginfo("[MossServer] ResetRoomName")
  self._mossRoomName = nil
  self._sessionId = -1
end

-- Original source @MossServer.lua, lines 353-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:StartStopTimer]
MossServer.StartStopTimer = function(self)
  loginfo("[MossServer] StartStopTimer")
  if not self._bStartMoss then
    loginfo("[MossServer] StartStopTimer no need")
    return
  end
  if self._mossStopTimer == nil then
    self._mossStopTimer = Timer:NewIns(120, 1)
    self._mossStopTimer:AddListener(self.ResetMoss, self)
    self._mossStopTimer:Start()
  else
    loginfo("[MossServer] StartStopTimer already exist")
  end
end

-- Original source @MossServer.lua, lines 369-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:ResetMoss]
MossServer.ResetMoss = function(self)
  loginfo("[MossServer] MossStopTimer ResetMoss")
  self:SendMossStopReq()
end

-- Original source @MossServer.lua, lines 374-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:CancelStopTimer]
MossServer.CancelStopTimer = function(self)
  loginfo("[MossServer] CancelStopTimer")
  if not self._bStartMoss then
    loginfo("[MossServer] cancelStopTimer no need")
    return
  end
  if self._mossStopTimer then
    self._mossStopTimer:Release()
    self._mossStopTimer = nil
  else
    loginfo("[MossServer] CancelStopTimer already cancel")
  end
end

-- Original source @MossServer.lua, lines 389-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:CheckAIIsOnOpen]
MossServer.CheckAIIsOnOpen = function(self, mossAI, bGroup)
  bGroup = setdefault(bGroup, false)
  local bExist = false
  if bGroup then
    bExist = not table.isempty(self._groupActiveAIList)
  else
    bExist = table.contains(self._singleActiveAIList, mossAI)
  end
  loginfo("[MossServer] CheckAIIsOnOpen", mossAI, bExist)
  return bExist
end

-- Original source @MossServer.lua, lines 402-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:CheckExistActiveAI]
MossServer.CheckExistActiveAI = function(self)
  local bExist = false
  if not table.isempty(self._singleActiveAIList) then
    bExist = true
  end
  if not table.isempty(self._groupActiveAIList) then
    bExist = true
  end
  loginfo("[MossServer] CheckExistActiveAI", bExist)
  return bExist
end

-- Original source @MossServer.lua, lines 415-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:GetGroupActiveAI]
MossServer.GetGroupActiveAI = function(self)
  loginfo("[MossServer] GetGroupActiveAI")
  return self._groupActiveAIList
end

-- Original source @MossServer.lua, lines 421-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:GetSingleActiveAI]
MossServer.GetSingleActiveAI = function(self)
  loginfo("[MossServer] GetSingleActiveAI")
  return self._singleActiveAIList
end

-- Original source @MossServer.lua, lines 426-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MossServer][string:CheckOpenIdIsAI]
MossServer.CheckOpenIdIsAI = function(self, openId)
  local bIsAI = false
  if table.contains(self._singleActiveAIList, openId) then
    bIsAI = true
  elseif table.contains(self._groupActiveAIList, openId) then
    bIsAI = true
  end
  loginfo("[MossServer] CheckOpenIdIsAI", openId, bIsAI)
  return bIsAI
end

return MossServer
