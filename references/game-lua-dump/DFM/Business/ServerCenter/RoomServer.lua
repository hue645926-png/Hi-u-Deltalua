-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RoomServer
-- Debug sources: @RoomServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoomServer = {}

-- Original source @RoomServer.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_OnCSRoomApplyLeaderNtf].<upvalue:log>
RoomServer.OnCSRoomApplyLeaderNtf = function(...)
  print("wlw", "[RoomServer]", ...)
end

-- Original source @RoomServer.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqRoomGetMatchModeList].<upvalue:printtable>
RoomServer.ReqRoomGetMatchModeList = function(t, prefix)
  log(prefix)
  logtable(t, true)
end

-- Original source @RoomServer.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:Ctor]
RoomServer.Ctor = function(self)
  loginfo("RoomServer:Ctor")
  self:InitData()
  self:AddListeners()
end

-- Original source @RoomServer.lua, lines 54-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:AddListeners]
RoomServer.AddListeners = function(self)
  Facade.ProtoManager:AddNtfListener("CSRoomChangeNtf", self._OnCSRoomChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSRoomBeInvitedTipsNtf", self._OnCSRoomBeInvitedTipsNtf, self)
  Facade.ProtoManager:AddNtfListener("CSRoomResponseInviteNtf", self._OnCSRoomResponseInviteNtf, self)
  Facade.ProtoManager:AddNtfListener("CSRoomApplyLeaderNtf", self._OnCSRoomApplyLeaderNtf, self)
  Facade.ProtoManager:AddNtfListener("CSRoomApplyLeaderResponseNtf", self._OnCSRoomApplyLeaderResponseNtf, self)
  Facade.ProtoManager:AddNtfListener("CSRoomTipsNtf", self._OnCSRoomTipsNtf, self)
end

-- Original source @RoomServer.lua, lines 74-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_GetReportPackQuestIDs]
RoomServer.GetReportPackQuestIDs = function(self)
  local realList = Server.LitePackServer:GetAllDownloadedQuestIDs() or {}
  return realList
end

-- Original source @RoomServer.lua, lines 80-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqUpdatePackQuest]
RoomServer.ReqUpdatePackQuest = function(self)
  if not self:GetIsInRoom() then
    return
  end
  local roomId = self:GetRoomId()
  if not roomId or roomId == 0 then
    return
  end

  local function fOnRes(res)
    if res and res.result ~= 0 then
      logwarning("RoomServer:ReqUpdatePackQuest failed, result=", res.result)
    end
  end

  local req = pb.CSRoomUpdatePackQuestTReq:New()
  req.RoomID = roomId
  req.PackQuestID = self:_GetReportPackQuestIDs()
  req:Request(fOnRes, {bShowErrTip = true})
end

-- Original source @RoomServer.lua, lines 100-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_OnCSRoomTipsNtf]
RoomServer.OnCSRoomTipsNtf = function(self, ntf)
  if not ntf then
    return
  end
  local curRoomId = self:GetRoomId()
  if not curRoomId or curRoomId == 0 then
    return
  end
  if ntf.RoomID and ntf.RoomID ~= curRoomId then
    return
  end
  if self.Events and self.Events.evtRoomTipsNotify then
    self.Events.evtRoomTipsNotify:Invoke(ntf.Type)
  end
end

-- Original source @RoomServer.lua, lines 116-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:OnGameFlowChangeEnter]
RoomServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if gameFlowType == EGameFlowStageType.Lobby then
      self.serverMode = MatchGameMode.TDMGameMode
      self:ReqRoomGetMatchModeList(MatchGameMode.TDMGameMode)
    elseif Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
      self.serverMode = MatchGameMode.WorldGameMode
      self:ReqRoomGetMatchModeList(MatchGameMode.WorldGameMode)
    end
  end
end

-- Original source @RoomServer.lua, lines 128-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:OnGameFlowChangeLeave]
RoomServer.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self.roomPlayerInfo = {}
  end
end

-- Original source @RoomServer.lua, lines 134-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:InitData]
RoomServer.InitData = function(self)
  self:ResetRoomInfo()
  self.Events = {
    evtOnPullRoomInfoList = LuaEvent:NewIns("evtOnPullRoomInfoList"),
    evtCreateRoom = LuaEvent:NewIns("evtCreateRoom"),
    evtRoomInfoChanged = LuaEvent:NewIns("evtRoomInfoChanged"),
    evtRoomTdmParamsChanged = LuaEvent:NewIns("evtRoomTdmParamsChanged"),
    evtRoomSettingChanged = LuaEvent:NewIns("evtRoomSettingChanged"),
    evtInvitedIntoRoom = LuaEvent:NewIns("evtInvitedIntoRoom"),
    evtLeaveRoom = LuaEvent:NewIns("evtLeaveRoom"),
    evtKickedOutRoom = LuaEvent:NewIns("evtKickedOutRoom"),
    evtJoinRoom = LuaEvent:NewIns("evtJoinRoom"),
    evtOnRoomInvited = LuaEvent:NewIns("evtOnRoomInvited"),
    evtOnApplyLeader = LuaEvent:NewIns("evtOnApplyLeader"),
    evtOnRespondApplyLeader = LuaEvent:NewIns("evtOnRespondApplyLeader"),
    evtOnEnterToGame = LuaEvent:NewIns("evtOnEnterToGame"),
    evtRoomIdChange = LuaEvent:NewIns("evtRoomIdChange"),
    evtOnRoomGetMatchModeListChanged = LuaEvent:NewIns("evtOnRoomGetMatchModeListChanged"),
    evtOnBeginMatch = LuaEvent:NewIns("evtOnBeginMatch"),
    evtAcceptInvitationFromRoomSessionComplete = LuaEvent:NewIns("evtAcceptInvitationFromRoomSessionComplete"),
    evtRoomTipsNotify = LuaEvent:NewIns("evtRoomTipsNotify")
  }
  self.roomPlayers = {}
  self.teamMap = {}
  self.roomObservers = {}
  self._serverMatchModeInfoTree = {}
  self._matchGameMode2GameRule2Mode = {}
  self.bIsInvited = false
  self.refuseMsg = ""
  self.DEFAULT_FORBID_ROOM_COLD_TIME = 5
  self.coolDownRoomList = {}
  self.coolDownTimerHandle = {}
end

-- Original source @RoomServer.lua, lines 176-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ResetRoomInfo]
RoomServer.ResetRoomInfo = function(self)
  self.roomInfo = {
    roomId = 0,
    roomName = "",
    mode = nil,
    roomState = 0,
    isPublic = true,
    password = nil,
    bAllowEditMode = true,
    bAllowEditSeatMode = false,
    bAllowEditBattleMode = true,
    bEnableEditMode = false,
    isOpenRebornBossType = false,
    ownerId = 0,
    curPlayersNum = 0,
    maxPlayersNum = 0,
    teamMemSize = 0,
    teamNum = 0,
    curOBNum = 0,
    maxOBNum = 0,
    tdmParam = {},
    matchSequence = 1,
    param = {}
  }
  self.roomPlayers = {}
  self.teamMap = {}
  self.roomObservers = {}
  self.roomPlayerInfo = {}
  self.teamInfoList = {}
  self.bIsInvited = false
end

-- Original source @RoomServer.lua, lines 213-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqRoomGetMatchModeList]
RoomServer.ReqRoomGetMatchModeList__L213_264 = function(self, severGameMode, fCallback)
  severGameMode = setdefault(severGameMode, MatchGameMode.WorldGameMode)

  local function fOnCSRoomGetMatchModeListRes(res)
    printtable(res)
    if res.result == 0 then
      self._serverMatchModeInfoTree = {}
      self._matchGameMode2GameRule2Mode = {}
      self._mapMatchModeId2TemplateList = {}
      local modeInfoArray = res.mode_info_list
      if not table.isempty(modeInfoArray) then
        self.matchModeList = modeInfoArray
        for i, matchModeInfo in pairs(modeInfoArray) do
          local struct = matchModeInfo.mode_info
          local templateList = matchModeInfo.param_template_list
          self._mapMatchModeId2TemplateList[struct.match_mode_id] = templateList
          self._matchGameMode2GameRule2Mode[self.serverMode] = setdefault(self._matchGameMode2GameRule2Mode[self.serverMode], {})
          self._matchGameMode2GameRule2Mode[self.serverMode][struct.game_rule] = setdefault(self._matchGameMode2GameRule2Mode[self.serverMode][struct.game_rule], {})
          table.insert(self._matchGameMode2GameRule2Mode[self.serverMode][struct.game_rule], struct)
          if not self._serverMatchModeInfoTree[struct.game_mode] then
            self._serverMatchModeInfoTree[struct.game_mode] = {
              [struct.game_rule] = {
                [struct.map_id] = {
                  [struct.sub_mode] = {struct}
                }
              }
            }
          elseif not self._serverMatchModeInfoTree[struct.game_mode][struct.game_rule] then
            self._serverMatchModeInfoTree[struct.game_mode][struct.game_rule] = {
              [struct.map_id] = {
                [struct.sub_mode] = {struct}
              }
            }
          elseif not self._serverMatchModeInfoTree[struct.game_mode][struct.game_rule][struct.map_id] then
            self._serverMatchModeInfoTree[struct.game_mode][struct.game_rule][struct.map_id] = {
              [struct.sub_mode] = {struct}
            }
          elseif not self._serverMatchModeInfoTree[struct.game_mode][struct.game_rule][struct.map_id][struct.sub_mode] then
            self._serverMatchModeInfoTree[struct.game_mode][struct.game_rule][struct.map_id][struct.sub_mode] = {struct}
          else
            table.insert(self._serverMatchModeInfoTree[struct.game_mode][struct.game_rule][struct.map_id][struct.sub_mode], struct)
          end
        end
        log("RoomServer:ReqRoomGetMatchModeList", severGameMode)
      end
      self.Events.evtOnRoomGetMatchModeListChanged:Invoke()
      if fCallback then
        fCallback(res)
      end
    else
      logerror("【RoomServer Error】拉取MatchModeList失败")
    end
  end

  local req = pb.CSRoomGetMatchModeListReq:New()
  req.game_mode = severGameMode
  req:Request(fOnCSRoomGetMatchModeListRes, {
    bShowErrTip = true,
    bNeedResendAfterReconnected = true,
    maxWaitTime = 10
  })
end

-- Original source @RoomServer.lua, lines 266-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqCreateRoom]
RoomServer.ReqCreateRoom = function(self, roomName, isPublic, pwd, bAllowEdit, matchMode, roomParam, matchSequence, isOpenRebornBossType, fCallback)
  log("RoomServer:ReqCreateRoom")

  local function fOnCSRoomCreateRes(res)
    printtable(res)
    log("RoomServer:ReqCreateRoom", matchMode.game_mode, matchMode.game_rule, matchMode.sub_mode, matchMode.team_mode, matchMode.raid_id, matchMode.map_id)
    if res.result == 0 then
      if res.Info then
        self:SetRoomInfo(res.Info)
        if not isPublic then
          self:SetRoomPassword(pwd)
        end
        self.Events.evtCreateRoom:Invoke(self:GetRoomId())
      end
    elseif res.result == Err.StateInTeam then
      Server.TeamServer:ExitTeam()
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomCreateReq:New()
  req.RoomName = roomName
  req.IsPublic = isPublic
  req.Password = tostring(pwd)
  req.AllowEditMode = bAllowEdit
  req.Mode = matchMode
  req.Param = roomParam
  req.MatchSequence = matchSequence
  req.IsOpenRebornBossType = isOpenRebornBossType
  req.PackQuestID = self:_GetReportPackQuestIDs()
  req:Request(fOnCSRoomCreateRes, {bShowErrTip = true})
end

-- Original source @RoomServer.lua, lines 300-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqEditRoomInfo]
RoomServer.ReqEditRoomInfo = function(self, roomName, isPublic, password, bAllowEditSeatMode, bAllowEditBattleMode, matchMode, roomParam, matchSequence, isOpenRebornBossType, teamSpawnPointList, fCallback)
  log("RoomServer:ReqEditRoomInfo")
  roomName = setdefault(roomName, self:GetRoomName())
  isPublic = setdefault(isPublic, self:GetRoomIsPublic())
  password = setdefault(password, self:GetRoomPassword())
  bAllowEditSeatMode = setdefault(bAllowEditSeatMode, self:GetRoombAllowEditMode())
  bAllowEditBattleMode = true
  matchMode = setdefault(matchMode, self:GetRoomMode())
  isOpenRebornBossType = setdefault(isOpenRebornBossType, self:GetRoombOpenRebornBossType())

  local function fOnCSEditRoomBaseInfoRes(res)
    if res.result == 0 then
      if res.Info then
        self:SetRoomInfo(res.Info)
        if not self:GetRoomIsPublic() then
          self:SetRoomPassword(password)
        end
      end
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.EditFail)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomChangeSettingTReq:New()
  req.RoomID = self:GetRoomId()
  req.RoomName = roomName
  req.IsPublic = isPublic
  req.Password = tostring(password)
  req.AllowEditMode = bAllowEditSeatMode
  req.AllowEditBattleMode = bAllowEditBattleMode
  req.Mode = matchMode
  req.IsOpenRebornBossType = isOpenRebornBossType
  req.MatchSequence = matchSequence
  req:Request(fOnCSEditRoomBaseInfoRes, {bShowErrTip = true})
end

-- Original source @RoomServer.lua, lines 340-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqRoomInfoBySeq]
RoomServer.ReqRoomInfoBySeq = function(self, roomId, fCallback)
  log("RoomServer:ReqRoomInfoBySeq")

  local function fOnCSRoomGetBaseInfo(res)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomGetBaseInfoTReq:New()
  req.RoomID = tonumber(roomId)
  req:Request(fOnCSRoomGetBaseInfo, {bShowErrTip = true})
end

-- Original source @RoomServer.lua, lines 354-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqJoinRoom]
RoomServer.ReqJoinRoom = function(self, roomId, pwd, fCallback)
  log("RoomServer:ReqJoinRoom")

  local function fOnCSRoomJoinTRes(res)
    if res.result == 0 then
      if res.Info then
        self:SetRoomInfo(res.Info)
        if not self:GetRoomIsPublic() then
          self:SetRoomPassword(pwd)
        end
        self.Events.evtJoinRoom:Invoke(roomId)
      end
    elseif res.result == Err.VersionNotMatch then
      logerror("RoomServer:ReqJoinRoom(roomId, pwd, fCallback) 版本不匹配")
    elseif res.result == Err.RoomNotExist then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomNotExist)
      self:ReqRoomList()
    elseif res.result == Err.StateInRoom then
      self:ReqQuitRoom()
      
      local function fOnGetStateInfo()
        loginfo("playerState", Server.AccountServer:GetPlayerState())
      end
      
      Server.AccountServer:GetStateInfo(fOnGetStateInfo)
    elseif res.result == Err.RoomFull then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomIsEnough)
    elseif res.result == Err.RoomPasswordError then
    elseif res.result == Err.RoomPasswordInvalid then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomInvalidPwd)
    elseif res.result == Err.RoomPlayerNotReady then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomNotReady)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomJoinTReq:New()
  req.RoomID = roomId
  req.Password = pwd
  req.PackQuestID = self:_GetReportPackQuestIDs()
  req:Request(fOnCSRoomJoinTRes, {bShowErrTip = true})
end

-- Original source @RoomServer.lua, lines 399-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqRoomInfo]
RoomServer.ReqRoomInfo = function(self, roomId, fCallBack)
  local function fOnCSRoomGetInfoTRes(res)
    if res.result == 0 then
      if res.Info and self:GetRoomId() == roomId then
        self:SetRoomInfo(res.Info)
      end
      if fCallBack then
        fCallBack(res.Info)
      end
    else
      logerror("RoomServer:ReqRoomInfo 获取房间信息失败")
    end
  end

  local req = pb.CSRoomGetInfoTReq:New()
  req.RoomID = roomId
  req:Request(fOnCSRoomGetInfoTRes, {bShowErrTip = true, bEnableHighFrequency = true})
end

-- Original source @RoomServer.lua, lines 421-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqRoomList]
RoomServer.ReqRoomList = function(self, fCallback)
  local function fOnCSRoomGetListRes(res)
    if res.result == 0 then
      log("RoomServer:ReqRoomList RoomList = ", res.RoomList and #res.RoomList or "nil")
    end
    if fCallback then
      fCallback(res)
    end
    self.Events.evtOnPullRoomInfoList:Invoke(res)
  end

  local req = pb.CSRoomGetListReq:New()
  req.GameMode = self.serverMode or 0
  req:Request(fOnCSRoomGetListRes, {bEnableHighFrequency = true})
end

-- Original source @RoomServer.lua, lines 434-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqChangeReadyState]
RoomServer.ReqChangeReadyState = function(self, isReady, fCallback)
  log("RoomServer:ReqChangeReadyState")

  local function fOnCSChangeReadyStateRes(res)
    if res.result == 0 and res.Info then
      self:SetRoomInfo(res.Info)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomChangeReadyStateTReq:New()
  req.RoomID = self:GetRoomId()
  req.IsReady = isReady
  req:Request(fOnCSChangeReadyStateRes, {bEnableHighFrequency = true})
end

-- Original source @RoomServer.lua, lines 452-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqChangeEditMode]
RoomServer.ReqChangeEditMode = function(self, enableEdit, fCallback)
  if self:GetIsRoomOwner() then
    local function fOnCSRoomChangeEditModeTRes(res)
      if res.result == 0 then
        if res.Info then
          self:SetRoomInfo(res.Info)
        end
      else
        logerror("RoomServer:ReqChangeEditMode(enableEdit) res.result = ", res.result)
      end
      if fCallback then
        fCallback(res)
      end
    end
    
    local req = pb.CSRoomChangeEditModeTReq:New()
    req.RoomID = self:GetRoomId()
    req.EnableEditMode = enableEdit
    req:Request(fOnCSRoomChangeEditModeTRes)
  else
    logerror("RoomServer:ReqChangeEditMode(enableEdit) 我不是房主啊 ")
  end
end

-- Original source @RoomServer.lua, lines 474-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqChangeCamp]
RoomServer.ReqChangeCamp = function(self)
  if self:GetIsRoomOwner() then
    local function fOnCSRoomChangeCampTRes(res)
      if res.result == 0 then
        if res.Info then
          self:SetRoomInfo(res.Info)
        end
      else
        logerror("RoomServer:ReqChangeEditMode(enableEdit) res.result = ", res.result)
      end
    end
    
    local req = pb.CSRoomChangeCampTReq:New()
    req.RoomID = self:GetRoomId()
    req:Request(fOnCSRoomChangeCampTRes)
  else
    logerror("RoomServer:ReqChangeEditMode(enableEdit) 我不是房主啊 ")
  end
end

-- Original source @RoomServer.lua, lines 493-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqQuitRoom]
RoomServer.ReqQuitRoom = function(self, fCallback)
  if self:GetRoomId() == 0 then
    return
  end
  log("RoomServer:ReqQuitRoom")
  if Server.MatchServer:GetIsMatching() then
    log("error 匹配中不能退出房间")
    return
  end

  local function fOnCSRoomQuitTRes(res)
    log("ReqQuitRoom res", res.result)
    if res.result ~= Err.RoomNotExist then
      self:StartRoomCoolDown(self:GetRoomId())
    end
    Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
    self:ResetRoomInfo()
    self.Events.evtLeaveRoom:Invoke()
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomQuitTReq:New()
  req.RoomID = self:GetRoomId()
  req:Request(fOnCSRoomQuitTRes, {bEnableHighFrequency = true})
end

-- Original source @RoomServer.lua, lines 522-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqKickPlayer]
RoomServer.ReqKickPlayer = function(self, playerId, fCallback)
  if self:GetIsRoomOwner() then
    local function fOnCSRoomKickMemberTRes(res)
      if res.result == 0 then
        if res.Info then
          local playerInfo = self:GetPlayerSimpleInfo(playerId)
          
          if playerInfo then
            LuaGlobalEvents.evtServerShowTip:Invoke(playerInfo.nick_name .. ServerTipCode.OutRoom, 3)
          end
          self:SetRoomInfo(res.Info)
        end
      else
        logerror("RoomServer:ReqKickPlayer(playerId) 踢人失败")
      end
      if fCallback then
        fCallback(res)
      end
    end
    
    local Req = pb.CSRoomKickMemberTReq:New()
    Req.RoomID = self:GetRoomId()
    Req.KickPlayerID = playerId
    Req:Request(fOnCSRoomKickMemberTRes)
  else
    logerror("RoomServer:ReqKickPlayer(playerId) 我不是房主啊 ")
  end
end

-- Original source @RoomServer.lua, lines 548-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqChangeSeat]
RoomServer.ReqChangeSeat = function(self, fromSeatID, isFromObserverSeat, toSeatID, isToObserverSeat, fCallback)
  log("RoomServer:ReqChangeSeat")

  local function fCSRoomChangeSeatTRes(res)
    if res.result == 0 then
      if res.Info then
        self:SetRoomInfo(res.Info)
      end
    else
      logerror("RoomServer:ReqChangeSeat 踢人失败")
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomChangeSeatTReq:New()
  req.RoomID = self:GetRoomId()
  req.FromSeatID = fromSeatID
  req.IsFromObserverSeat = isFromObserverSeat
  req.ToSeatID = toSeatID
  req.IsToObserverSeat = isToObserverSeat
  req:Request(fCSRoomChangeSeatTRes, {bEnableHighFrequency = true})
end

-- Original source @RoomServer.lua, lines 572-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqRoomChangeOwner]
RoomServer.ReqRoomChangeOwner = function(self, newOwnerId, fCallback)
  log("RoomServer:ReqRoomChangeOwner")
  if self:GetIsRoomOwner() then
    local function fOnCSRoomChangeOwnerTRes(res)
      if res.result == 0 then
        if res.Info then
          self:SetRoomInfo(res.Info)
        end
      else
        logerror("RoomServer:ReqKickPlayer(playerId) 踢人失败")
      end
    end
    
    local Req = pb.CSRoomChangeLeaderTReq:New()
    Req.RoomID = self:GetRoomId()
    Req.LeaderPlayerID = newOwnerId
    Req:Request(fOnCSRoomChangeOwnerTRes)
  else
    logerror("RoomServer:ReqRoomChangeOwner(playerId) 我不是房主啊 ")
  end
end

-- Original source @RoomServer.lua, lines 594-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqInvite]
RoomServer.ReqInvite = function(self, inviteeId, playerSource, fCallFunc)
  local function fOnCSRoomInviteTRes(res)
    if res and res.result == 0 then
      Server.AccountServer:RecordInvitePlayerColdTab(inviteeId)
    end
    if fCallFunc then
      fCallFunc(res)
    end
  end

  log("RoomServer:ReqInvite", roomId)
  local req = pb.CSRoomInviteTReq:New()
  req.RoomID = self:GetRoomId()
  req.InviteeID = tonumber(inviteeId)
  req.Source = playerSource
  req:Request(fOnCSRoomInviteTRes)
end

-- Original source @RoomServer.lua, lines 614-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_ResponseInvite]
RoomServer.ResponseInvite = function(self, roomId, inviterId, isAgree, fCallback, msg)
  log("RoomServer:_ResponseInvite")

  local function fOnCSRoomResponseInviteTRes(res)
    if res.result == Err.RoomNotIdle then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomNotIdle, 3)
      log("RoomServer:接受但回包不成功", res.result, type(res.result), Err.RoomNotIdle)
    elseif res.result == Err.RoomFull then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomIsEnough, 3)
      log("RoomServer:接受但回包不成功", res.result, type(res.result), Err.RoomFull)
    elseif res.result == Err.RoomNotExist then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomNotExist, 3)
      log("RoomServer:接受但回包不成功", res.result, type(res.result), Err.RoomNotExist)
    elseif res.result == Err.RoomJoinWaitTime then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomJoinWaitTime, 3)
      log("RoomServer:接受但回包不成功", res.result, type(res.result), Err.RoomJoinWaitTime)
    end
    if fCallback then
      fCallback(res)
    end
    if isAgree and res.result == 0 then
      self.bIsInvited = true
    end
  end

  local req = pb.CSRoomResponseInviteTReq:New()
  req.RoomID = roomId
  req.IsAgree = isAgree or false
  req.InviterID = inviterId
  req.RefuseMessage = msg or ""
  if isAgree then
    req.PackQuestID = self:_GetReportPackQuestIDs()
  end
  req:Request(fOnCSRoomResponseInviteTRes, {bShowErrTip = false})
end

-- Original source @RoomServer.lua, lines 651-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:AgreeResponseInvite]
RoomServer.AgreeResponseInvite = function(self, roomId, inviterId, fCallback)
  log("RoomServer:")
  self:_ResponseInvite(roomId, inviterId, true, fCallback)
end

-- Original source @RoomServer.lua, lines 656-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:RefuseResponseInvite]
RoomServer.RefuseResponseInvite = function(self, roomId, inviterId, fCallback, msg)
  log("RoomServer:RefuseResponseInvite")
  self:_ResponseInvite(roomId, inviterId, false, fCallback, msg)
end

-- Original source @RoomServer.lua, lines 661-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetIsInvitedToRoom]
RoomServer.GetIsInvitedToRoom = function(self)
  return self.bIsInvited
end

-- Original source @RoomServer.lua, lines 666-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqForRoomOwner]
RoomServer.ReqForRoomOwner = function(self, fCallback)
  log("RoomServer:ReqForRoomOwner")

  local function fOnCSRoomApplyLeaderTRes(res)
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomApplyLeaderTReq:New()
  req.RoomID = self:GetRoomId()
  req:Request(fOnCSRoomApplyLeaderTRes)
end

-- Original source @RoomServer.lua, lines 680-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ResponseApplyLeader]
RoomServer.ResponseApplyLeader = function(self, roomId, isAgree, playerId, fCallback)
  log("RoomServer:ResponseApplyLeader")

  local function fOnCSRoomApplyLeaderResponseTRes(res)
    if res.Result == Err.RoomNotExist then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomNotExist)
    elseif res.result == Err.RoomJoinWaitTime then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.RoomJoinWaitTime)
    elseif res.result == 0 and res.Info then
      self:SetRoomInfo(res.Info)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSRoomApplyLeaderResponseTReq:New()
  req.RoomID = roomId
  req.ApplyPlayerID = playerId
  req.IsAgree = isAgree
  req:Request(fOnCSRoomApplyLeaderResponseTRes, {bShowErrTip = false})
end

-- Original source @RoomServer.lua, lines 704-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqBeginMatch]
RoomServer.ReqBeginMatch = function(self)
  if self:GetIsRoomOwner() then
    local function fOnCSRoomBeginMatchTRes(res)
      if res.result == 0 then
        self.Events.evtOnBeginMatch:Invoke()
      else
        logerror("RoomServer:ReqBeginMatch fail result=", res.result)
      end
    end
    
    local Req = pb.CSRoomBeginMatchTReq:New()
    Req.RoomID = self:GetRoomId()
    Req:Request(fOnCSRoomBeginMatchTRes)
  else
    logerror("RoomServer:ReqBeginMatch() 我不是房主啊 ")
  end
end

-- Original source @RoomServer.lua, lines 721-743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqEditTeamName]
RoomServer.ReqEditTeamName = function(self, name, teamID, fCallBack)
  if self:CheckIsTeamIdValid(teamID) and (self:GetIsRoomOwner() or self:GetIsTeamLeader()) then
    local function fCSRoomChangeTeamNameCallback(res)
      if res.result == 0 then
        self:SetRoomInfo(res.Info)
      else
        logerror("RoomServer:ReqEditTeamName() 修改队伍名称失败")
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.EditTeamNameFailed, 3)
      end
      if fCallBack then
        fCallBack(res)
      end
    end
    
    local req = pb.CSRoomChangeTeamNameTReq:New()
    req.RoomID = self:GetRoomId()
    req.TeamID = teamID
    req.TeamName = name
    req:Request(fCSRoomChangeTeamNameCallback, {bShowErrTip = false})
  else
    logerror("RoomServer:ReqEditTeamName() teamId not valid", teamID, "or not teamLeader or roomOwner")
  end
end

-- Original source @RoomServer.lua, lines 746-774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ReqBatchEditTeamName]
RoomServer.ReqBatchEditTeamName = function(self, teamNameList, fCallBack)
  teamNameList = setdefault(teamNameList, {})
  if self:GetIsRoomOwner() and self:GetIsTeamLeader() then
    for _, teamName in ipairs(teamNameList) do
      if not self:CheckIsTeamIdValid(teamName.TeamID) then
        logerror("RoomServer:ReqEditTeamName() teamId not valid", teamName.TeamID)
        return
      end
    end
    
    local function fCSRoomBatchChangeTeamNameCallback(res)
      if res.result == 0 then
        self:SetRoomInfo(res.Info)
      else
        logerror("RoomServer:ReqEditTeamName() 修改队伍名称失败")
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.EditTeamNameFailed, 3)
      end
      if fCallBack then
        fCallBack(res)
      end
    end
    
    local req = pb.CSRoomBatchChangeTeamNameTReq:New()
    req.RoomID = self:GetRoomId()
    req.TeamInfos = teamNameList
    req:Request(fCSRoomBatchChangeTeamNameCallback, {bShowErrTip = false, bEnableHighFrequency = true})
  else
    logerror("RoomServer:ReqEditTeamName() not owner and teamleader")
  end
end

-- Original source @RoomServer.lua, lines 776-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:CheckIsTeamIdValid]
RoomServer.CheckIsTeamIdValid = function(self, teamId)
  local teamIdList = self:GetTeamIdList()
  if teamIdList then
    for i, v in pairs(teamIdList) do
      if v == teamId then
        return true
      end
    end
  end
  return false
end

-- Original source @RoomServer.lua, lines 790-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:StartRoomCoolDown]
RoomServer.StartRoomCoolDown = function(self, roomId, coldTime)
  log("RoomServer:StartRoomCoolDown")
  local t = coldTime or DEFAULT_FORBID_ROOM_COLD_TIME
  self.coolDownRoomList[roomId] = t
  if self.coolDownTimerHandle[roomId] then
    self.coolDownTimerHandle[roomId]:Release()
    self.coolDownTimerHandle[roomId] = nil
  end
  self.coolDownTimerHandle[roomId] = Timer:NewIns(1, t, roomId)
  self.coolDownTimerHandle[roomId]:AddListener(self.CountTime, self)
  self.coolDownTimerHandle[roomId]:Start()
end

-- Original source @RoomServer.lua, lines 803-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetCoolDownRoomTime]
RoomServer.GetCoolDownRoomTime = function(self, roomId)
  log("RoomServer:GetCoolDownRoomTime")
  return self.coolDownRoomList[roomId] or 0
end

-- Original source @RoomServer.lua, lines 808-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:CountTime]
RoomServer.CountTime = function(self, roomId)
  self.coolDownRoomList = self.coolDownRoomList or {}
  local coldTime = self.coolDownRoomList[roomId]
  if not coldTime then
    return
  end
  self.coolDownRoomList[roomId] = coldTime - 1
  if coldTime < 1 then
    self.coolDownRoomList[roomId] = nil
  end
end

-- Original source @RoomServer.lua, lines 820-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ClearTimerHandle]
RoomServer.ClearTimerHandle = function(self)
  for i, v in pairs(self.coolDownTimerHandle) do
    if self.coolDownTimerHandle[i] then
      self.coolDownTimerHandle[i]:Release()
      self.coolDownTimerHandle[i] = nil
    end
  end
end

-- Original source @RoomServer.lua, lines 831-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomInfo]
RoomServer.SetRoomInfo = function(self, roomInfo)
  log("RoomServer:SetRoomInfo")
  if roomInfo then
    self:SetRoomBaseInfo(roomInfo.Base)
    if self.bRoomIdDirty or self.bRoomNameDirty or self.bRoomModeDirty or self.bRoomStateDirty or self.bRoomIsPublicDirty or self.bRoomPasswordDirty or self.bAllowEditModeDirty or self.bEnableEditModeDirty or self.bOpenRebornBossTypeDirty or self.bOwnerIdDirty or self.bOwnerNickNameDirty or self.bMaxPlayersNumDirty or self.bTeamMemSizeDirty or self.bTeamNumDirty or self.bMaxOBNumDirty or self.bMatchSequenceDirty then
      self.Events.evtRoomInfoChanged:Invoke(ERoomChangeType.BaseInfoChanged)
    end
    self:SetRoomTdmParams(roomInfo.TdmParam)
    local isPlayersChanged = false
    if self.bCurPlayersNumDirty or self:IsPlayerInfoListChanged(self.roomPlayers, roomInfo.Players) or self.bOwnerIdDirty then
      isPlayersChanged = true
    end
    self.roomPlayers, self.teamMap = self:SetRoomPlayersInfo(roomInfo.Players)
    if isPlayersChanged then
      self.Events.evtRoomInfoChanged:Invoke(ERoomChangeType.PlayersInfoChanged)
    end
    local isObserversChanged = false
    if self.bCurPlayersNumDirty or self:IsPlayerInfoListChanged(self.roomObservers, roomInfo.Observers) or self.bOwnerIdDirty then
      isObserversChanged = true
    end
    self.roomObservers = self:SetRoomObserversInfo(roomInfo.Observers)
    if isObserversChanged then
      self.Events.evtRoomInfoChanged:Invoke(ERoomChangeType.ObserversInfoChanged)
    end
    self:SetTeamInfoList(roomInfo.TeamInfo)
    self:SetRoomParam(roomInfo.Param)
    self:ResetAllFlag()
  end
end

-- Original source @RoomServer.lua, lines 876-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomTdmParams]
RoomServer.SetRoomTdmParams = function(self, tdmParams)
  local oldTdmParams = self.roomInfo.tdmParam
  if oldTdmParams.PlayerNum ~= tdmParams.PlayerNum or oldTdmParams.BeginVoteRatio ~= tdmParams.BeginVoteRatio or oldTdmParams.ConquestSectorVoteRatio ~= tdmParams.ConquestSectorVoteRatio or oldTdmParams.GameTimeRatio ~= tdmParams.GameTimeRatio or oldTdmParams.ReviveTimeRatio ~= tdmParams.ReviveTimeRatio then
    self.roomInfo.tdmParam = tdmParams
    self.Events.evtRoomTdmParamsChanged:Invoke(ERoomChangeType.PlayersInfoChanged)
  end
end

-- Original source @RoomServer.lua, lines 888-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetTeamInfoList]
RoomServer.SetTeamInfoList = function(self, teamInfoList)
  local isTeamInfoChanged = self:IsTeamInfoChanged(self.teamInfoList, teamInfoList)
  local isTeamNameChanged = self:IsTeamNameChanged(self.teamInfoList, teamInfoList)
  if isTeamInfoChanged then
    self.teamInfoList = teamInfoList
    self.Events.evtRoomInfoChanged:Invoke(ERoomChangeType.TeamInfoChanged)
  elseif isTeamNameChanged then
    self.teamInfoList = teamInfoList
    self.Events.evtRoomInfoChanged:Invoke(ERoomChangeType.TeamNameChanged)
  end
end

-- Original source @RoomServer.lua, lines 902-934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomParam]
RoomServer.SetRoomParam = function(self, param)
  local oldParam = self.roomInfo.param
  if oldParam.TemplateID and param.TemplateID and oldParam.TemplateID ~= param.TemplateID then
    self.roomInfo.param = param
    self.Events.evtRoomInfoChanged:Invoke(ERoomChangeType.RoomParamChanged)
  else
    local bUpdated = false
    if param.ParamList and oldParam.ParamList then
      if #param.ParamList ~= #oldParam.ParamList then
        bUpdated = true
      else
        for _, v in ipairs(param.ParamList) do
          for _, v2 in ipairs(oldParam.ParamList) do
            if v.ParamID == v2.ParamID and v.ParamValue ~= v2.ParamValue then
              bUpdated = true
              break
            end
          end
          if bUpdated then
            break
          end
        end
      end
    else
      bUpdated = true
    end
    self.roomInfo.param = param
    if bUpdated then
      self.Events.evtRoomInfoChanged:Invoke(ERoomChangeType.RoomParamChanged)
    end
  end
end

-- Original source @RoomServer.lua, lines 936-941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTemplateID]
RoomServer.GetTemplateID = function(self)
  if self.roomInfo and self.roomInfo.param and self.roomInfo.param.TemplateID then
    return self.roomInfo.param.TemplateID
  end
  return nil
end

-- Original source @RoomServer.lua, lines 943-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ResetAllFlag]
RoomServer.ResetAllFlag = function(self)
  self.bRoomIdDirty = false
  self.bRoomNameDirty = false
  self.bRoomModeDirty = false
  self.bRoomStateDirty = false
  self.bRoomIsPublicDirty = false
  self.bRoomPasswordDirty = false
  self.bAllowEditModeDirty = false
  self.bEnableEditModeDirty = false
  self.bOpenRebornBossTypeDirty = false
  self.bOwnerIdDirty = false
  self.bOwnerNickNameDirty = false
  self.bMaxPlayersNumDirty = false
  self.bTeamMemSizeDirty = false
  self.bTeamNumDirty = false
  self.bMaxOBNumDirty = false
  self.bMatchSequenceDirty = false
  self.bCurPlayersNumDirty = false
  self.bCurPlayersNumDirty = false
end

-- Original source @RoomServer.lua, lines 969-990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:CheckIfCurPlayerInRoom]
RoomServer.CheckIfCurPlayerInRoom = function(self, roomInfo)
  local isInRoom = false
  if roomInfo then
    if roomInfo.Players then
      for _, v in pairs(roomInfo.Players) do
        if v.PlayerID == self:_GetMyPlayerId() then
          isInRoom = true
          break
        end
      end
    end
    if not isInRoom and roomInfo.Observers then
      for _, v in pairs(roomInfo.Observers) do
        if v.PlayerID == self:_GetMyPlayerId() then
          isInRoom = true
          break
        end
      end
    end
  end
  return isInRoom
end

-- Original source @RoomServer.lua, lines 992-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_GetMyPlayerId]
RoomServer.GetMyPlayerId = function(self)
  return tonumber(Server.AccountServer:GetPlayerId())
end

-- Original source @RoomServer.lua, lines 996-1023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomBaseInfo]
RoomServer.SetRoomBaseInfo = function(self, baseInfo)
  log("RoomServer:SetRoomInfo")
  baseInfo = setdefault(baseInfo, {})
  self:SetRoomId(baseInfo.RoomID)
  self:SetRoomName(baseInfo.RoomName)
  self:SetRoomMode(baseInfo.Mode)
  self:SetRoomState(baseInfo.State)
  self:SetRoomIsPublic(baseInfo.IsPublic)
  if baseInfo.IsPublic then
    self:SetRoomPassword("")
  end
  self:SetRoombAllowEditMode(baseInfo.AllowEditMode)
  self:SetRoombEnableEditMode(baseInfo.EnableEditMode)
  self:SetRoombOpenRebornBossType(baseInfo.IsOpenRebornBossType)
  self:SetRoomOwnerId(baseInfo.OwnerPlayerID)
  self:SetRoomOwnerName(baseInfo.OwnerNickName)
  self:SetRoomCurPlayersNum(baseInfo.CurPlayerNum)
  self:SetRoomMaxPlayersNum(baseInfo.MaxPlayerNum)
  self:SetTeamMemSize(baseInfo.TeamMemberSize)
  self:SetTeamNum(baseInfo.TeamNum)
  self:SetCurObNum(baseInfo.CurOBNum)
  self:SetMaxObNum(baseInfo.MaxOBNum)
  self:SetMatchSequence(baseInfo.MatchSequence)
  Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_InRoom)
end

-- Original source @RoomServer.lua, lines 1025-1057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomPlayersInfo]
RoomServer.SetRoomPlayersInfo = function(self, playersInfo)
  log("RoomServer:SetRoomPlayersInfo")
  playersInfo = setdefault(playersInfo, {})
  if self:GetMaxPlayerNum() ~= #playersInfo then
    logerror("RoomServer:SetRoomPlayersInfo 人数配置不相等 self:GetMaxPlayerNum()=", self:GetMaxPlayerNum(), "playersInfo=", #playersInfo)
  end
  local teamMap = {}
  local gameMode = self:GetCurMatchGameMode()
  if gameMode == MatchGameMode.WorldGameMode then
    teamMap = self:_GenerateTeamMap(playersInfo, self:GetTeamNum())
  elseif gameMode == MatchGameMode.TDMGameMode then
    local attackers = {}
    local defenders = {}
    local halfLength = math.floor(#playersInfo / 2)
    for i = 1, halfLength do
      table.insert(attackers, playersInfo[i])
    end
    for j = halfLength + 1, #playersInfo do
      table.insert(defenders, playersInfo[j])
    end
    teamMap[ERoomTeamType.Attack] = self:_GenerateTeamMap(attackers, math.floor(self:GetTeamNum() / 2))
    teamMap[ERoomTeamType.Defender] = self:_GenerateTeamMap(defenders, math.floor(self:GetTeamNum() / 2))
  end
  return playersInfo, teamMap
end

-- Original source @RoomServer.lua, lines 1059-1074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_GenerateTeamMap]
RoomServer.GenerateTeamMap = function(self, playersInfo, teamCount)
  local teamMap = {}
  local idx = 1
  for i = 1, teamCount do
    teamMap[i] = {}
    for j = idx, idx + self:GetTeamMemSize() - 1 do
      if playersInfo[j] and playersInfo[j] then
        table.insert(teamMap[i], playersInfo[j])
      else
        logerror("RoomServer:SetRoomPlayersInfo中不包含j = ", j, "号元素")
      end
    end
    idx = idx + self:GetTeamMemSize()
  end
  return teamMap
end

-- Original source @RoomServer.lua, lines 1076-1094.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomObserversInfo]
RoomServer.SetRoomObserversInfo = function(self, observersInfo)
  local observerList = {}
  if observersInfo and #observersInfo == 0 then
    local maxObNum = self:GetMaxObNum()
    for obSeatID = 1, maxObNum do
      local obInfo = {
        PlayerID = 0,
        ObserverSeatID = obSeatID,
        IsObserver = true
      }
      table.insert(observerList, obInfo)
    end
  else
    return observersInfo
  end
  return observerList
end

-- Original source @RoomServer.lua, lines 1096-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:IsPlayerInfoListChanged]
RoomServer.IsPlayerInfoListChanged = function(self, oldMemInfoList, newMemInfoList)
  if oldMemInfoList and newMemInfoList then
    if #oldMemInfoList ~= #newMemInfoList then
      return true
    end
    local isSame = false
    for idx, v in pairs(newMemInfoList) do
      if oldMemInfoList[idx] then
        if oldMemInfoList[idx].PlayerID ~= v.PlayerID or oldMemInfoList[idx].SeatID ~= v.SeatID or oldMemInfoList[idx].TeamID ~= v.TeamID or oldMemInfoList[idx].IsTeamLeader ~= v.IsTeamLeader or oldMemInfoList[idx].State ~= v.State or oldMemInfoList[idx].EnterTime ~= v.EnterTime or oldMemInfoList[idx].IsObserver ~= v.IsObserver or oldMemInfoList[idx].ObserverSeatID ~= v.ObserverSeatID or oldMemInfoList[idx].TeamName ~= v.TeamName then
          return true
        end
      else
        return true
      end
    end
  else
    return true
  end
  return false
end

-- Original source @RoomServer.lua, lines 1119-1131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:IsTeamInfoChanged]
RoomServer.IsTeamInfoChanged = function(self, oldTeamInfoList, newTeamInfoList)
  if not oldTeamInfoList or not newTeamInfoList then
    return false
  end
  if #oldTeamInfoList ~= #newTeamInfoList then
    return true
  end
  if oldTeamInfoList ~= newTeamInfoList then
    return true
  end
  return false
end

-- Original source @RoomServer.lua, lines 1133-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:IsTeamNameChanged]
RoomServer.IsTeamNameChanged = function(self, oldTeamInfoList, newTeamInfoList)
  if oldTeamInfoList and newTeamInfoList then
    for _, oldTeamInfo in pairs(oldTeamInfoList) do
      local bDiffName = false
      for _, newTeamInfo in pairs(newTeamInfoList) do
        if oldTeamInfo.TeamID == newTeamInfo.TeamID then
          bDiffName = oldTeamInfo.TeamName ~= newTeamInfo.TeamName
        end
        if bDiffName then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @RoomServer.lua, lines 1152-1161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomId]
RoomServer.SetRoomId = function(self, roomId)
  roomId = setdefault(roomId, 0)
  if self.roomInfo.roomId ~= roomId then
    self.roomInfo.roomId = roomId
    self.bRoomIdDirty = true
  else
    self.bRoomIdDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1163-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomId]
RoomServer.GetRoomId = function(self)
  return self.roomInfo.roomId
end

-- Original source @RoomServer.lua, lines 1167-1169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetIsInRoom]
RoomServer.GetIsInRoom = function(self)
  return Server.AccountServer:IsInRoom() and self:GetRoomId() ~= 0
end

-- Original source @RoomServer.lua, lines 1172-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomName]
RoomServer.SetRoomName = function(self, roomName)
  roomName = setdefault(roomName, "")
  if self.roomInfo.roomName ~= roomName then
    self.roomInfo.roomName = roomName
    self.bRoomNameDirty = true
  else
    self.bRoomNameDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1181-1183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomName]
RoomServer.GetRoomName = function(self)
  return self.roomInfo.roomName
end

-- Original source @RoomServer.lua, lines 1186-1201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomMode]
RoomServer.SetRoomMode = function(self, roomMode)
  roomMode = setdefault(roomMode, nil)
  if not (roomMode and self.roomInfo.mode) or roomMode.game_mode ~= self.roomInfo.mode.game_mode or self.roomInfo.mode.game_rule ~= roomMode.game_rule or self.roomInfo.mode.team_mode ~= roomMode.team_mode or self.roomInfo.mode.raid_id ~= roomMode.raid_id or self.roomInfo.mode.sub_mode ~= roomMode.sub_mode or self.roomInfo.mode.scheme_pool_id ~= roomMode.scheme_pool_id or self.roomInfo.mode.match_mode_id ~= roomMode.match_mode_id or self.roomInfo.mode.map_id ~= roomMode.map_id then
    self.roomInfo.mode = roomMode
    self.bRoomModeDirty = true
  else
    self.bRoomModeDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1202-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomMode]
RoomServer.GetRoomMode = function(self)
  return self.roomInfo.mode
end

-- Original source @RoomServer.lua, lines 1207-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomState]
RoomServer.SetRoomState = function(self, state)
  state = setdefault(state, 0)
  if state ~= self.roomInfo.roomState then
    self.roomInfo.roomState = state
    if state ~= nil then
      Server.MatchServer:UpdateSeamlessTravel()
    end
    self.bRoomStateDirty = true
  else
    self.bRoomStateDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1220-1222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomState]
RoomServer.GetRoomState = function(self)
  return self.roomInfo.roomState
end

-- Original source @RoomServer.lua, lines 1225-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomIsPublic]
RoomServer.SetRoomIsPublic = function(self, isPublic)
  isPublic = setdefault(isPublic, true)
  if isPublic ~= self.roomInfo.isPublic then
    self.roomInfo.isPublic = isPublic
    self.bRoomIsPublicDirty = true
  else
    self.bRoomIsPublicDirty = false
  end
  if isPublic then
    self:SetRoomPassword(nil)
  end
end

-- Original source @RoomServer.lua, lines 1237-1239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomIsPublic]
RoomServer.GetRoomIsPublic = function(self)
  return self.roomInfo.isPublic
end

-- Original source @RoomServer.lua, lines 1242-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomPassword]
RoomServer.SetRoomPassword = function(self, password)
  password = setdefault(password, "")
  if password ~= self.roomInfo.password then
    self.roomInfo.password = password
    self.bRoomPasswordDirty = true
  else
    self.bRoomPasswordDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1251-1253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomPassword]
RoomServer.GetRoomPassword = function(self)
  return self.roomInfo.password
end

-- Original source @RoomServer.lua, lines 1256-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoombAllowEditMode]
RoomServer.SetRoombAllowEditMode = function(self, bAllow)
  bAllow = setdefault(bAllow, true)
  if bAllow ~= self.roomInfo.bAllowEditMode then
    self.roomInfo.bAllowEditMode = bAllow
    self.bAllowEditModeDirty = true
  else
    self.bAllowEditModeDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1265-1267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoombAllowEditMode]
RoomServer.GetRoombAllowEditMode = function(self)
  return self.roomInfo.bAllowEditMode
end

-- Original source @RoomServer.lua, lines 1270-1278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoombEnableEditMode]
RoomServer.SetRoombEnableEditMode = function(self, bEnable)
  bEnable = setdefault(bEnable, false)
  if bEnable ~= self.roomInfo.bEnableEditMode then
    self.roomInfo.bEnableEditMode = bEnable
    self.bEnableEditModeDirty = true
  else
    self.bEnableEditModeDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1279-1281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoombEnableEditMode]
RoomServer.GetRoombEnableEditMode = function(self)
  return self.roomInfo.bEnableEditMode
end

-- Original source @RoomServer.lua, lines 1285-1293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoombOpenRebornBossType]
RoomServer.SetRoombOpenRebornBossType = function(self, bOpen)
  bOpen = setdefault(bOpen, false)
  if bOpen ~= self.roomInfo.isOpenRebornBossType then
    self.roomInfo.isOpenRebornBossType = bOpen
    self.bOpenRebornBossTypeDirty = true
  else
    self.bOpenRebornBossTypeDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1295-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoombOpenRebornBossType]
RoomServer.GetRoombOpenRebornBossType = function(self)
  return self.roomInfo.isOpenRebornBossType
end

-- Original source @RoomServer.lua, lines 1300-1308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomOwnerId]
RoomServer.SetRoomOwnerId = function(self, ownerID)
  ownerID = setdefault(ownerID, 0)
  if ownerID ~= self.roomInfo.ownerId then
    self.roomInfo.ownerId = ownerID
    self.bOwnerIdDirty = true
  else
    self.bOwnerIdDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1309-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomOwnerId]
RoomServer.GetRoomOwnerId = function(self)
  return self.roomInfo.ownerId
end

-- Original source @RoomServer.lua, lines 1314-1323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomOwnerName]
RoomServer.SetRoomOwnerName = function(self, ownerNickName)
  if ownerNickName ~= self.roomInfo.roomOwnerName then
    self.roomInfo.roomOwnerName = ownerNickName
    self.bOwnerNickNameDirty = true
  else
    self.bOwnerNickNameDirty = false
  end
  return self.roomInfo.roomOwnerName
end

-- Original source @RoomServer.lua, lines 1324-1326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomOwnerName]
RoomServer.GetRoomOwnerName = function(self)
  return self.roomInfo.roomOwnerName
end

-- Original source @RoomServer.lua, lines 1329-1337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomCurPlayersNum]
RoomServer.SetRoomCurPlayersNum = function(self, curPlayersNum)
  curPlayersNum = setdefault(curPlayersNum, 0)
  if curPlayersNum ~= self.roomInfo.curPlayersNum then
    self.roomInfo.curPlayersNum = curPlayersNum
    self.bCurPlayersNumDirty = true
  else
    self.bCurPlayersNumDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1338-1340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetCurPlayerNum]
RoomServer.GetCurPlayerNum = function(self)
  return self.roomInfo.curPlayersNum
end

-- Original source @RoomServer.lua, lines 1343-1351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetRoomMaxPlayersNum]
RoomServer.SetRoomMaxPlayersNum = function(self, maxPlayersNum)
  maxPlayersNum = setdefault(maxPlayersNum, 0)
  if maxPlayersNum ~= self.roomInfo.maxPlayersNum then
    self.roomInfo.maxPlayersNum = maxPlayersNum
    self.bMaxPlayersNumDirty = true
  else
    self.bMaxPlayersNumDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1352-1354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetMaxPlayerNum]
RoomServer.GetMaxPlayerNum = function(self)
  return self.roomInfo.maxPlayersNum
end

-- Original source @RoomServer.lua, lines 1357-1365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetTeamMemSize]
RoomServer.SetTeamMemSize = function(self, teamMemSize)
  teamMemSize = setdefault(teamMemSize, 0)
  if teamMemSize ~= self.roomInfo.teamMemSize then
    self.roomInfo.teamMemSize = teamMemSize
    self.bTeamMemSizeDirty = true
  else
    self.bTeamMemSizeDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1366-1368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTeamMemSize]
RoomServer.GetTeamMemSize = function(self)
  return self.roomInfo.teamMemSize
end

-- Original source @RoomServer.lua, lines 1371-1379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetTeamNum]
RoomServer.SetTeamNum = function(self, teamNum)
  teamNum = setdefault(teamNum, 0)
  if teamNum ~= self.roomInfo.teamNum then
    self.roomInfo.teamNum = teamNum
    self.bTeamNumDirty = true
  else
    self.bTeamNumDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1380-1382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTeamNum]
RoomServer.GetTeamNum = function(self)
  return self.roomInfo.teamNum
end

-- Original source @RoomServer.lua, lines 1385-1394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTeamIdList]
RoomServer.GetTeamIdList = function(self)
  local teamIdList = {}
  for _, member in pairs(self:GetAllMembers()) do
    local teamId = member.TeamID
    if table.keyof(teamIdList, teamId) == 0 then
      table.insert(teamIdList, teamId)
    end
  end
  return teamIdList
end

-- Original source @RoomServer.lua, lines 1397-1406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTeamIdByPlayerId]
RoomServer.GetTeamIdByPlayerId = function(self, playerId)
  local allMembers = self:GetAllMembers()
  if allMembers then
    for _, member in pairs(allMembers) do
      if member.PlayerID == playerId then
        return member.TeamID
      end
    end
  end
end

-- Original source @RoomServer.lua, lines 1409-1417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetCurObNum]
RoomServer.SetCurObNum = function(self, curOBNum)
  curOBNum = setdefault(curOBNum, 0)
  if curOBNum ~= self.roomInfo.curOBNum then
    self.roomInfo.curOBNum = curOBNum
    self.bCurOBNumDirty = true
  else
    self.bCurOBNumDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1418-1420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetCurObNum]
RoomServer.GetCurObNum = function(self)
  return self.roomInfo.curOBNum
end

-- Original source @RoomServer.lua, lines 1423-1431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetMaxObNum]
RoomServer.SetMaxObNum = function(self, maxOBNum)
  maxOBNum = setdefault(maxOBNum, 0)
  if maxOBNum ~= self.roomInfo.maxOBNum then
    self.roomInfo.maxOBNum = maxOBNum
    self.bMaxOBNumDirty = true
  else
    self.bMaxOBNumDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1432-1434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetMaxObNum]
RoomServer.GetMaxObNum = function(self)
  return self.roomInfo.maxOBNum
end

-- Original source @RoomServer.lua, lines 1437-1445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetMatchSequence]
RoomServer.SetMatchSequence = function(self, matchSequence)
  matchSequence = setdefault(matchSequence, 1)
  if matchSequence ~= self.roomInfo.matchSequence then
    self.roomInfo.matchSequence = matchSequence
    self.bMatchSequenceDirty = true
  else
    self.bMatchSequenceDirty = false
  end
end

-- Original source @RoomServer.lua, lines 1446-1448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetMatchSequence]
RoomServer.GetMatchSequence = function(self)
  return self.roomInfo.matchSequence
end

-- Original source @RoomServer.lua, lines 1450-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomInfo]
RoomServer.GetRoomInfo = function(self)
  return self.roomInfo
end

-- Original source @RoomServer.lua, lines 1454-1456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:SetPlayerSimpleInfo]
RoomServer.SetPlayerSimpleInfo = function(self, playerID, playerInfo)
  self.roomPlayerInfo[playerID] = playerInfo
end

-- Original source @RoomServer.lua, lines 1457-1462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetPlayerSimpleInfo]
RoomServer.GetPlayerSimpleInfo = function(self, playerID)
  if playerID then
    return self.roomPlayerInfo and self.roomPlayerInfo[playerID] or nil
  end
  return nil
end

-- Original source @RoomServer.lua, lines 1464-1479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:ResetRoomPlayerSimpleInfo]
RoomServer.ResetRoomPlayerSimpleInfo = function(self)
  local notIncludedList = {}
  for playerId, simpleInfo in pairs(self.roomPlayerInfo) do
    local found = false
    for _, memberInfo in pairs(self:GetAllMembers()) do
      if memberInfo.PlayerID == playerId then
        found = true
        break
      end
    end
    if not found then
      table.insert(notIncludedList, playerId)
    end
  end
  for _, playerId in pairs(notIncludedList) do
    self.roomPlayerInfo[playerId] = nil
  end
end

-- Original source @RoomServer.lua, lines 1481-1492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetAllMembers]
RoomServer.GetAllMembers = function(self)
  local memberList = {}
  if self.roomPlayers and self.roomObservers then
    for _, member in pairs(self.roomPlayers) do
      table.insert(memberList, member)
    end
    for _, member in pairs(self.roomObservers) do
      table.insert(memberList, member)
    end
  end
  return memberList
end

-- Original source @RoomServer.lua, lines 1494-1508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetMemberInfoByPlayerId]
RoomServer.GetMemberInfoByPlayerId = function(self, playerId)
  if self.roomPlayers and self.roomObservers then
    for _, member in pairs(self.roomPlayers) do
      if member.PlayerID == playerId then
        return member
      end
    end
    for _, member in pairs(self.roomObservers) do
      if member.PlayerID == playerId then
        return member
      end
    end
  end
  return nil
end

-- Original source @RoomServer.lua, lines 1517-1519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetIsRoomOwner]
RoomServer.GetIsRoomOwner = function(self)
  return self:GetRoomOwnerId() == tonumber(Server.AccountServer:GetPlayerId())
end

-- Original source @RoomServer.lua, lines 1521-1527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetIsTeamLeader]
RoomServer.GetIsTeamLeader = function(self)
  local playerId = tonumber(Server.AccountServer:GetPlayerId())
  if self:GetMemberInfoByPlayerId(playerId) then
    return self:GetMemberInfoByPlayerId(playerId).IsTeamLeader
  end
  return false
end

-- Original source @RoomServer.lua, lines 1529-1531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomPlayers]
RoomServer.GetRoomPlayers = function(self)
  return self.roomPlayers
end

-- Original source @RoomServer.lua, lines 1533-1535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetCurTeamMap]
RoomServer.GetCurTeamMap = function(self)
  return self.teamMap
end

-- Original source @RoomServer.lua, lines 1537-1539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetObserverList]
RoomServer.GetObserverList = function(self)
  return self.roomObservers
end

-- Original source @RoomServer.lua, lines 1541-1557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:CheckIsInRoom]
RoomServer.CheckIsInRoom = function(self, playerId)
  if not playerId then
    return false
  end
  playerId = tonumber(playerId)
  if self.roomPlayers and self.roomObservers then
    for _, member in pairs(self.roomPlayers) do
      if member.PlayerID == playerId then
        return true
      end
    end
    for _, member in pairs(self.roomObservers) do
      if member.PlayerID == playerId then
        return true
      end
    end
  end
  return false
end

-- Original source @RoomServer.lua, lines 1559-1564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetRoomTeamInfoList]
RoomServer.GetRoomTeamInfoList = function(self)
  if self.teamInfoList then
    table.sort(self.teamInfoList, function(a, b)
      return a.TeamID < b.TeamID
    end)
  end
  return self.teamInfoList
end

-- Original source @RoomServer.lua, lines 1566-1577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTeamInfoByTeamId]
RoomServer.GetTeamInfoByTeamId = function(self, teamId)
  if teamId and type(teamId) == "number" and self.teamInfoList then
    for _, teamInfo in pairs(self.teamInfoList) do
      if teamInfo.TeamID == teamId then
        return teamInfo
      end
    end
  end
  return nil
end

-- Original source @RoomServer.lua, lines 1579-1588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTeamNameByID]
RoomServer.GetTeamNameByID = function(self, teamId)
  if self.teamInfoList then
    for _, teamInfo in pairs(self.teamInfoList) do
      if teamInfo.TeamID == teamId then
        return teamInfo.TeamName
      end
    end
  end
  return ""
end

-- Original source @RoomServer.lua, lines 1590-1595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetIsCustomSpawnPoint]
RoomServer.GetIsCustomSpawnPoint = function(self)
  if not self:GetSpawnPointSetting() or self:GetSpawnPointSetting() == "0" then
    return false
  end
  return true
end

-- Original source @RoomServer.lua, lines 1597-1603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetSpawnPointSetting]
RoomServer.GetSpawnPointSetting = function(self)
  local info = self:GetValByParamType(ERoomParamType.SpawnPoint)
  if info then
    return info
  end
  return nil
end

-- Original source @RoomServer.lua, lines 1605-1614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetValByParamType]
RoomServer.GetValByParamType = function(self, paramType)
  if paramType and self.roomInfo and self.roomInfo.param and self.roomInfo.param.ParamList then
    for _, param in pairs(self.roomInfo.param.ParamList) do
      if param.ParamType == paramType then
        return param.ParamValue
      end
    end
  end
  return nil
end

-- Original source @RoomServer.lua, lines 1619-1652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_OnCSRoomChangeNtf]
RoomServer.OnCSRoomChangeNtf = function(self, ntf)
  loginfo("RoomServer:收到房间改变ntf", ntf.Type)
  if ntf and ntf.RoomID and ntf.RoomID == self:GetRoomId() then
    local roomInfo = ntf.Info
    self:SetRoomInfo(roomInfo)
    if ntf.Type then
      local changeType = ntf.Type
      if changeType == RoomChangeType.RMemberQuit then
        if not self:CheckIfCurPlayerInRoom(roomInfo) then
          if self.roomInfo.roomId ~= 0 then
            self.Events.evtLeaveRoom:Invoke()
          end
          self:ResetRoomInfo()
          Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
          return
        end
      elseif changeType == RoomChangeType.RMemberKick then
        if not self:CheckIfCurPlayerInRoom(roomInfo) then
          if self.roomInfo.roomId ~= 0 then
            self:StartRoomCoolDown(self:GetRoomId(), DEFAULT_FORBID_ROOM_COLD_TIME)
            self.Events.evtKickedOutRoom:Invoke()
            LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.YouAreOutRoom, 3)
          end
          self:ResetRoomInfo()
          Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
          return
        end
      elseif changeType == RoomChangeType.RChangeSetting then
        self.Events.evtRoomSettingChanged:Invoke()
      end
    end
    self:ResetRoomPlayerSimpleInfo()
  end
end

-- Original source @RoomServer.lua, lines 1655-1661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_OnCSRoomResponseInviteNtf]
RoomServer.OnCSRoomResponseInviteNtf = function(self, ntf)
  local txt = ntf.RefuseMessage
  if not ntf.IsAgree then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.OthersRefuseToJoinRoom, 3)
  end
end

-- Original source @RoomServer.lua, lines 1664-1667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_OnCSRoomBeInvitedTipsNtf]
RoomServer.OnCSRoomBeInvitedTipsNtf = function(self, ntf)
  log("RoomServer:_OnCSRoomBeInvitedTipsNtf")
  self.Events.evtOnRoomInvited:Invoke(ntf)
end

-- Original source @RoomServer.lua, lines 1670-1673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_OnCSRoomApplyLeaderNtf]
RoomServer.OnCSRoomApplyLeaderNtf__L1670_1673 = function(self, ntf)
  log("RoomServer:_OnCSRoomApplyLeaderNtf")
  self.Events.evtOnApplyLeader:Invoke(ntf)
end

-- Original source @RoomServer.lua, lines 1676-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:_OnCSRoomApplyLeaderResponseNtf]
RoomServer.OnCSRoomApplyLeaderResponseNtf = function(self, ntf)
  log("RoomServer:_OnCSRoomApplyLeaderResponseNtf")
  self.Events.evtOnRespondApplyLeader:Invoke(ntf)
end

-- Original source @RoomServer.lua, lines 1701-1703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetMatchModeTableByGameMode]
RoomServer.GetMatchModeTableByGameMode = function(self, gameMode)
  return self._serverMatchModeInfoTree[gameMode]
end

-- Original source @RoomServer.lua, lines 1705-1710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetGameRule2ModeMap]
RoomServer.GetGameRule2ModeMap = function(self, matchGameMode)
  if matchGameMode and self._matchGameMode2GameRule2Mode and self._matchGameMode2GameRule2Mode[matchGameMode] then
    return self._matchGameMode2GameRule2Mode[matchGameMode]
  end
  return {}
end

-- Original source @RoomServer.lua, lines 1712-1714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetMatchModeList]
RoomServer.GetMatchModeList = function(self)
  return self.matchModeList
end

-- Original source @RoomServer.lua, lines 1716-1721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetTemplateListByMatchModeId]
RoomServer.GetTemplateListByMatchModeId = function(self, matchModeId)
  if self._mapMatchModeId2TemplateList then
    return self._mapMatchModeId2TemplateList[matchModeId]
  end
  return nil
end

-- Original source @RoomServer.lua, lines 1783-1787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:OnDestroyServer]
RoomServer.OnDestroyServer = function(self)
  self:ClearTimerHandle()
  self:RemoveAllLuaEvent()
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @RoomServer.lua, lines 1789-1791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetCurMatchGameMode]
RoomServer.GetCurMatchGameMode = function(self)
  return self.serverMode
end

-- Original source @RoomServer.lua, lines 1793-1798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoomServer][string:GetHasAdvancedParams]
RoomServer.GetHasAdvancedParams = function(self)
  if self.roomInfo and self.roomInfo.param and self.roomInfo.param.ParamList and next(self.roomInfo.param.ParamList) then
    return true
  end
  return false
end

return RoomServer
