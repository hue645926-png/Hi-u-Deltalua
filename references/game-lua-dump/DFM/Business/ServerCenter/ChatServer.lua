-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ChatServer
-- Debug sources: @ChatServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatServer = {}

-- Original source @ChatServer.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:OnDestroyServer].<upvalue:log>
ChatServer.OnDestroyServer = function(...)
  print("", "[ChatServer]", ...)
end

-- Original source @ChatServer.lua, lines 15-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:Ctor]
ChatServer.Ctor = function(self)
  log("ChatServer:Ctor")
  self.chatHistory = {}
  self.electionHistory = 0
  self.teamInviteHistory = {}
  self.evtChatDSUpdated = LuaEvent:NewIns("evtChatDSUpdated")
  self.evtChatElectionUpdated = LuaEvent:NewIns("evtChatElectionUpdated")
  self.evtChatAppointChange = LuaEvent:NewIns("evtChatAppointChange")
  self._isMinorChatAllowed = true
  self._updateAppointEnable = true
  self.sendManuaNum = 0
  self.sendPresetNum = 0
  self.ManualMessageLen = 0
end

-- Original source @ChatServer.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:OnInitServer]
ChatServer.OnInitServer = function(self, ...)
  log("ChatServer:OnInitServer")
  Facade.ProtoManager:AddNtfListener("CSChatDSChatNtf", self._CSChatDSChatNtf, self)
end

-- Original source @ChatServer.lua, lines 39-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:OnGameFlowChangeEnter]
ChatServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  log("ChatServer:OnGameFlowChangeEnter ", gameFlowType)
  self.EnterFlowType = gameFlowType
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby then
    self:CleanAllChatMsgs()
    self.isInGameAndSettlement = false
  end
  if self.EnterFlowType == EGameFlowStageType.Game then
    self:CleanAllChatMsgs()
    self.isInGameAndSettlement = true
  end
end

-- Original source @ChatServer.lua, lines 58-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:OnCSTeamToInviteeNtf]
ChatServer.OnCSTeamToInviteeNtf = function(self, ntf)
  local inviterID = ntf.InviterID
  local inviterNick = ntf.InviterNick
  local inviterLevel = ntf.InviterLevel
  local inviterPicUrl = ntf.InviterPicUrl
  local matchId = ntf.MatchID
  local teamId = ntf.TeamID
  local bIsAgree = false
  log("ChatServer:OnCSTeamToInviteeNtf", inviterID, teamId, bIsAgree)
  local inviteInfo = {
    senderId = inviterID,
    senderName = inviterNick,
    content = ServerTipCode.InviteYouToStart,
    teamId = teamId
  }
  logtable(inviteInfo, true)
  self.teamInviteHistory[#self.teamInviteHistory + 1] = inviteInfo
  self.evtChatDSUpdated:Invoke()
end

-- Original source @ChatServer.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:AnsTeamInvite]
ChatServer.AnsTeamInvite = function(self, index)
  log("ChatServer:AnsTeamInvite")
  self.teamInviteHistory[index].bAns = true
end

-- Original source @ChatServer.lua, lines 95-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:CleanAllChatMsgs]
ChatServer.CleanAllChatMsgs = function(self)
  log("ChatServer:CleanChatMsgs")
  self.chatHistory = {}
  self.teamInviteHistory = {}
  self:UpdateAppointNum(false)
end

-- Original source @ChatServer.lua, lines 102-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:_CSChatDSChatNtf]
ChatServer.CSChatDSChatNtf = function(self, ntf)
  log("ChatServer:_CSChatDSChatNtf")
  if Server.MatchServer:GetDsRoomId() ~= ntf.ds_room_id then
    logwarning("ChatServer:_CSChatDSChatNtf ds_room_id not match,ntf.ds_room_id:", ntf.ds_room_id, "MatchServer.ds_room_id", Server.MatchServer:GetDsRoomId())
    return
  end
  if not self.isInGameAndSettlement then
    logwarning("ChatServer:_CSChatDSChatNtf can not receive because of not in game or settlement")
    return
  end
  if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
    logwarning("ChatServer:_CSChatDSChatNtf should block minor chat")
    return
  end

  local function handleDSChatNtf()
    local chatStruct = {
      dsRoomId = ntf.ds_room_id,
      timeStamp = ntf.timestamp,
      chatType = ntf.chat_type,
      msgType = ntf.msg.msg_type,
      senderId = ntf.sender,
      senderName = ntf.sender_nick,
      content = ntf.msg.text,
      msg = ntf.msg,
      bHandle = false
    }
    logtable(chatStruct, true)
    if ntf.chat_type == DSChatType.DSChatMPElection then
      electionHistory = chatStruct
      self.evtChatElectionUpdated:Invoke(chatStruct)
      return
    end
    self.chatHistory[#self.chatHistory + 1] = chatStruct
    self.evtChatDSUpdated:Invoke(true)
    if self._updateAppointEnable and chatStruct.msgType == ChatMsgType.Appointment then
      self:UpdateAppointNum(true)
    end
  end

  if not IsXboxSeries() and not IsPS5Family() then
    handleDSChatNtf()
  else
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      return
    end
    local senderId = ntf.sender
    Server.PlatformPrivilegeServer:CheckUserCommunicationPermissions(EPlatformUserPermissionType.CommunicateUsingText, false, senderId, function(isAllowed)
      if isAllowed then
        handleDSChatNtf()
      end
    end)
  end
end

-- Original source @ChatServer.lua, lines 164-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:AddTeamInviteMsg]
ChatServer.AddTeamInviteMsg = function(self, mapIndex)
  local function handleTeamInviteMsg()
    local chatStruct = {
      timeStamp = 1,
      
      chatType = DSChatType.TeamInvite,
      msgType = ChatMsgType.TeamInvite,
      mapIndex = mapIndex,
      bHandle = false
    }
    self.chatHistory[#self.chatHistory + 1] = chatStruct
    self.evtChatDSUpdated:Invoke(true)
  end

  handleTeamInviteMsg()
end

-- Original source @ChatServer.lua, lines 181-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:UpdateAppointNum]
ChatServer.UpdateAppointNum = function(self, bAdd)
  if bAdd then
    self._hasNewAppoint = true
  else
    self._hasNewAppoint = false
  end
  self.evtChatAppointChange:Invoke()
end

-- Original source @ChatServer.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:HasNewAppoint]
ChatServer.HasNewAppoint = function(self)
  return self._hasNewAppoint
end

-- Original source @ChatServer.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:UpdateAppointEnable]
ChatServer.UpdateAppointEnable = function(self, bEnable)
  self._updateAppointEnable = bEnable
end

-- Original source @ChatServer.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:UpdateMinorChatControl]
ChatServer.UpdateMinorChatControl = function(self, bAllowed)
  self._isMinorChatAllowed = bAllowed
end

-- Original source @ChatServer.lua, lines 202-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:SendChat]
ChatServer.SendChat = function(self, dsRoomId, chatType, msgType, content, fCallback, nick, source)
  if not self._isMinorChatAllowed then
    return
  end
  content = tostring(content)
  log("ChatServer:SendChat", dsRoomId, chatType, msgType, content, fCallback)
  chatType = setdefault(chatType, DSChatType.DSChatAll)
  msgType = setdefault(msgType, ChatMsgType.Str)

  local function OnCSChatDSChatTRes(res)
    log("OnCSChatDSChatTRes")
    if res.result == 0 then
      if fCallback then
        fCallback()
      end
    elseif res and res.result == Err.ChatForbidden then
      local free_time = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(res.forbid_info.free_time)
      local tip = string.format(ServerTipCode.ChatForbidMsg, free_time)
      LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
    elseif res and res.result == Err.ChatForbiddenByCreditCheck then
      LuaGlobalEvents.evtServerShowCreditTip:Invoke(Server.FriendServer.EXinyongType.ChatLimit)
    elseif res and res.result == Err.ChatNotInDSRoom then
    else
      Facade.ProtoManager:ManuelHandleErrCode(res)
    end
  end

  local msg = {
    timestamp = os.time(),
    msg_type = msgType,
    text = content
  }
  local req = pb.CSChatDSChatTReq:New()
  req.ds_room_id = dsRoomId
  req.chat_type = chatType
  req.msg = msg
  req.source = source
  if nick and nick ~= "" then
    req.sender_id = 8000
    req.sender_nick = nick
  end
  req:Request(OnCSChatDSChatTRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @ChatServer.lua, lines 249-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:SendChatPreset]
ChatServer.SendChatPreset = function(self, dsRoomId, chatType, presetId, nick, params, source)
  log("ChatServer:SendChatPreset", dsRoomId, chatType, nick, presetId)
  chatType = setdefault(chatType, DSChatType.DSChatAll)

  local function OnCSChatDSChatTRes(res)
    log("OnCSChatDSChatTRes")
    if res and res.result == Err.ChatForbidden then
      local free_time = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(res.forbid_info.free_time)
      local tip = string.format(ServerTipCode.ChatForbidMsg, free_time)
      LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
    elseif res and res.result == Err.ChatNotInDSRoom then
    else
      Facade.ProtoManager:ManuelHandleErrCode(res)
    end
  end

  local msg = {
    timestamp = os.time(),
    msg_type = ChatMsgType.PresetStr,
    preset_msg = {preset_id = presetId, params = params}
  }
  local req = pb.CSChatDSChatTReq:New()
  req.ds_room_id = dsRoomId
  req.chat_type = chatType
  req.msg = msg
  req.source = source
  if nick and nick ~= "" then
    req.sender_id = ULuautils.GetUInt64StrToInt64(nick)
    req.sender_nick = nick
  end
  req:Request(OnCSChatDSChatTRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @ChatServer.lua, lines 300-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:RespAppoint]
ChatServer.RespAppoint = function(self, receiver_id, txt, rejected)
  local sendContent = {
    timestamp = os.time(),
    msg_type = ChatMsgType.AppointmentResp,
    text = tostring(txt),
    emoji_list = {},
    sender_id = Server.AccountServer:GetPlayerId(),
    voice_data = {}
  }
  local req = pb.CSChatAppointmentRespondReq:New()
  req.sender_id = receiver_id
  req.content = sendContent
  req.is_rejected = rejected
  req:Request()
end

-- Original source @ChatServer.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:CacheTempState]
ChatServer.CacheTempState = function(self, channel)
  self.mCacheSelectedChannel = channel
end

-- Original source @ChatServer.lua, lines 322-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:GetCacheTempState]
ChatServer.GetCacheTempState = function(self)
  return self.mCacheSelectedChannel
end

-- Original source @ChatServer.lua, lines 326-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ChatServer][string:OnDestroyServer]
ChatServer.OnDestroyServer__L326_330 = function(self)
  log("ChatServer:OnDestroyServer")
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

return ChatServer
