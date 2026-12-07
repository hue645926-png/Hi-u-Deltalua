-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.FrontEndChatServer
-- Debug sources: @FrontEndChatServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontEndChatServer = {}

-- Original source @FrontEndChatServer.lua, lines 27-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:Ctor]
FrontEndChatServer.Ctor = function(self)
  self.Events = {
    evtReceiveNewChatPrivate = LuaEvent:NewIns("FrontEndChatServer.evtReceiveNewChatPrivate"),
    evtReceiveNewChatGroup = LuaEvent:NewIns("FrontEndChatServer.evtReceiveNewChatGroup"),
    evtRefreshPrivateList = LuaEvent:NewIns("FrontEndChatServer.evtRefreshPrivateList"),
    evtUpdateWorldInterval = LuaEvent:NewIns("FrontEndChatServer.evtUpdateWorldInterval"),
    evtUpdateCollegeInterval = LuaEvent:NewIns("FrontEndChatServer.evtUpdateCollegeInterval"),
    evtReceiveNewChat = LuaEvent:NewIns("FrontEndChatServer.evtReceiveNewChat"),
    evtPrivateUnreadNumChange = LuaEvent:NewIns("FrontEndChatServer.evtPrivateUnreadNumChange"),
    evtTeamUnreadNumChange = LuaEvent:NewIns("FrontEndChatServer.evtTeamUnreadNumChange"),
    evtWorldUnreadNumChange = LuaEvent:NewIns("FrontEndChatServer.evtWorldUnreadNumChange"),
    evtCollegeUnreadNumChange = LuaEvent:NewIns("FrontEndChatServer.evtCollegeUnreadNumChange"),
    evtReceiveNewAt = LuaEvent:NewIns("FrontEndChatServer.evtReceiveNewAt"),
    evtAtNumChange = LuaEvent:NewIns("FrontEndChatServer.evtAtNumChange"),
    evtChatFriendChange = LuaEvent:NewIns("FrontEndChatServer.evtChatFriendChange"),
    evtChatRemoveSpeech = LuaEvent:NewIns("FrontEndChatServer.evtChatRemoveSpeech"),
    evtWorldChatRemoveSpeech = LuaEvent:NewIns("FrontEndChatServer.evtWorldChatRemoveSpeech"),
    evtWorldChatRoomIdInvalid = LuaEvent:NewIns("FrontEndChatServer.evtWorldChatRoomIdInvalid"),
    evtCollegeChatRoomIdInvalid = LuaEvent:NewIns("FrontEndChatServer.evtCollegeChatRoomIdInvalid"),
    evtWorldChatRoomIdGetSuccess = LuaEvent:NewIns("FrontEndChatServer.evtWorldChatRoomIdGetSuccess"),
    evtCollegeChatRoomIdGetSuccess = LuaEvent:NewIns("FrontEndChatServer.evtCollegeChatRoomIdGetSuccess"),
    evtFriendListReqSucceed = LuaEvent:NewIns("FrontEndChatServer.evtFriendListReqSucceed"),
    evtStrangerListReqSucceed = LuaEvent:NewIns("FrontEndChatServer.evtStrangerListReqSucceed"),
    evtPrivateMsgUpdateSucceed = LuaEvent:NewIns("FrontEndChatServer.evtPrivateMsgUpdateSucceed"),
    evtPrivateMsgRemove = LuaEvent:NewIns("FrontEndChatServer.evtPrivateMsgRemove"),
    evtFetchWorldMsgSucceed = LuaEvent:NewIns("FrontEndChatServer.evtFetchWorldMsgSucceed"),
    evtFetchCollegeMsgSucceed = LuaEvent:NewIns("FrontEndChatServer.evtFetchCollegeMsgSucceed"),
    evtFetchTeamMsgSucceed = LuaEvent:NewIns("FrontEndChatServer.evtFetchTeamMsgSucceed"),
    evtPrivatePCFirstGetSucceed = LuaEvent:NewIns("FrontEndChatServer.evtPrivatePCFirstGetSucceed"),
    evtShowAnnouncement = LuaEvent:NewIns("FrontEndChatServer.evtShowAnnouncement"),
    evtHideAnnouncement = LuaEvent:NewIns("FrontEndChatServer.evtHideAnnouncement"),
    evtStudentPrivilegeChange = LuaEvent:NewIns("FrontEndChatServer.evtStudentPrivilegeChange"),
    evtRemoveCurAppointPlayer = LuaEvent:NewIns("FrontEndChatServer.evtRemoveCurAppointPlayer"),
    evtForceClearWorldChatCache = LuaEvent:NewIns("FrontEndChatServer.evtForceClearWorldChatCache"),
    evtReceivePlayerInfoFromChat = LuaEvent:NewIns("FrontEndChatServer.evtReceivePlayerInfoFromChat")
  }
  self.EChatMsgUpdateType = {
    Init = 1,
    Reset = 2,
    Add = 3,
    Remove = 4,
    Update = 5
  }
  self._roomId = 0
  self._worldMsgIndex = 0
  self._collegeRoomId = 0
  self._collegeMsgIndex = 0
  self._isStudent = false
  self._chatPlayerInfo = nil
  self._lastReqWorldTime = 0
  self._lastReqCollegeTime = 0
  self._bCountTeamUnreadNum = true
  self._bCountWorldUnreadNum = false
  self._bCountCollegeUnrealNum = false
  self._bIsInLobby = false
  self._bCanOpenAnouncement = true
  self._worldRemoveSpeechList = {}
  self._privateSummyStruct = PrivateSummyStruct:NewIns()
  self._privateChatStruct = PrivateChatStruct:NewIns()
  self._privatePlayerStruct = PrivatePlayerStruct:NewIns()
  self._groupCacheStruct = GroupCacheStruct:NewIns()
  self._commonChatCacheStruct = CommonChatCacheStruct:NewIns()
end

-- Original source @FrontEndChatServer.lua, lines 111-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:OnInitServer]
FrontEndChatServer.OnInitServer = function(self)
  self._CoTaskManager = CoTaskManager:NewIns()
  Facade.ProtoManager:AddNtfListener("CSChatMsgNtf", self._OnCSChatMsgNtf, self)
  Facade.ProtoManager:AddNtfListener("CSChatRemoveSpeechNtf", self._OnCSChatRemoveSpeechNtf, self)
end

-- Original source @FrontEndChatServer.lua, lines 118-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqInitServerData]
FrontEndChatServer.ReqInitServerData = function(self)
  self:ForceClearWorldAndCollegeChatCache()
  self:ReqWorldRoomId()
  self:ReqCollegeRoomId()
  self:ReqAllChannelMsgSumy()
  self:ResetWorldMsgIndex()
  self:ResetCollegeMsgIndex()
  self:ReqTeamChannelChatList()
end

-- Original source @FrontEndChatServer.lua, lines 129-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AfterReconnectSucceed]
FrontEndChatServer.AfterReconnectSucceed = function(self)
  self._privateSummyStruct:ClearAllData()
  self._privateChatStruct:ClearAllData()
  self._privatePlayerStruct:ClearAllData()
  self._groupCacheStruct:ClearAllData()
  self._commonChatCacheStruct:ClearAllData()
end

-- Original source @FrontEndChatServer.lua, lines 137-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:TryAddMatchInfoForRoomIdReq]
FrontEndChatServer.TryAddMatchInfoForRoomIdReq = function(self, req)
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow, EMainFlowStageType.SOLChallenge) then
    req.match_info = Server.GameModeServer:GetMatchModeWithDefaultGameMode()
  elseif currentGameFlow == EGameFlowStageType.SafeHouse then
    req.match_info = Server.GameModeServer:GetMatchModeWithDefaultGameMode()
  elseif currentGameFlow == EGameFlowStageType.Lobby then
    req.match_info = Server.GameModeServer:GetMatchModeWithDefaultGameMode()
  elseif currentGameFlow == EGameFlowStageType.LobbyBHD then
    req.match_info = Server.GameModeServer:GetMatchModeWithDefaultGameMode()
    if req.match_info then
      req.match_info.game_mode = MatchGameMode.WorldGameMode
    end
  end
  return req
end

-- Original source @FrontEndChatServer.lua, lines 157-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqWorldRoomId]
FrontEndChatServer.ReqWorldRoomId = function(self, fCallBack)
  local oldRoomId = self._roomId

  local function OnCSWorldChatGetRoomIDRes(res)
    if res and res.result == 0 then
      if self._roomId ~= res.room_id then
        logwarning(string.format("horis ChatModule: world roomId change from %d to %d", oldRoomId, res.room_id))
      end
      self._roomId = res.room_id
      if fCallBack then
        fCallBack()
      end
      self.Events.evtWorldChatRoomIdGetSuccess:Invoke()
    elseif res and res.result then
      logerror(string.format("horis ChatModule: ReqWorldRoomId failed! errid is %d", res.result))
      self.Events.evtWorldChatRoomIdInvalid:Invoke()
      self._roomId = 0
    end
  end

  local req = pb.CSWorldChatGetRoomIDReq:New()
  req = self:TryAddMatchInfoForRoomIdReq(req)
  req:Request(OnCSWorldChatGetRoomIDRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @FrontEndChatServer.lua, lines 180-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqCollegeRoomId]
FrontEndChatServer.ReqCollegeRoomId = function(self, fCallBack)
  if self.mForbidGetCollegeRoomId then
    return
  end
  self.mForbidGetCollegeRoomId = true
  local oldRoomId = self._collegeRoomId

  local function OnCSCollegeChatGetRoomIDRes(res)
    if res and res.result == 0 then
      if res.is_student then
        if self._collegeRoomId ~= res.college_room_id then
          logwarning(string.format("horis ChatModule: college roomId change from %d to %d", oldRoomId, res.college_room_id))
        end
        self._collegeRoomId = res.college_room_id
        if fCallBack then
          fCallBack()
        end
        self.Events.evtCollegeChatRoomIdGetSuccess:Invoke()
      else
        self.Events.evtCollegeChatRoomIdInvalid:Invoke()
      end
      self:TriggerStudentPrivilegeChange(res.is_student)
    elseif res and res.result then
      logerror(string.format("horis ChatModule: ReqCollegeRoomId failed! errid is %d", res.result))
      self.Events.evtCollegeChatRoomIdInvalid:Invoke()
      self._collegeRoomId = 0
    end
  end

  local req = pb.CSWorldChatGetRoomIDReq:New()
  req.only_ask_college_room = true
  req = self:TryAddMatchInfoForRoomIdReq(req)
  req:Request(OnCSCollegeChatGetRoomIDRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @FrontEndChatServer.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetRoomId]
FrontEndChatServer.GetRoomId = function(self)
  return self._roomId
end

-- Original source @FrontEndChatServer.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetCollegeId]
FrontEndChatServer.GetCollegeId = function(self)
  return self._collegeRoomId
end

-- Original source @FrontEndChatServer.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:IsRoomIdValid]
FrontEndChatServer.IsRoomIdValid = function(self)
  return self._roomId ~= 0
end

-- Original source @FrontEndChatServer.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:IsCollegeRoomIdValid]
FrontEndChatServer.IsCollegeRoomIdValid = function(self)
  return self._collegeRoomId ~= 0
end

-- Original source @FrontEndChatServer.lua, lines 231-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:TriggerStudentPrivilegeChange]
FrontEndChatServer.TriggerStudentPrivilegeChange = function(self, isStudent)
  self._isStudent = isStudent
  self.Events.evtStudentPrivilegeChange:Invoke()
end

-- Original source @FrontEndChatServer.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:IsStudentPrivilege]
FrontEndChatServer.IsStudentPrivilege = function(self)
  return self._isStudent
end

-- Original source @FrontEndChatServer.lua, lines 240-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ResetRoomId]
FrontEndChatServer.ResetRoomId = function(self)
  self._roomId = 0
  self._collegeRoomId = 0
end

-- Original source @FrontEndChatServer.lua, lines 245-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ResetUnredChat]
FrontEndChatServer.ResetUnredChat = function(self)
  self._privateSummyStruct:ResetPrivateUnreadData()
end

-- Original source @FrontEndChatServer.lua, lines 250-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SummyCacheInitOrReset]
FrontEndChatServer.SummyCacheInitOrReset = function(self, isReset, res)
  self._privateSummyStruct:ResetPrivateUnreadData()
  if isReset then
    self._privateSummyStruct:ResetAllLatestData()
  end

  local function ClearInvalidMsgCache(playerId, isFriend)
    local channel = isFriend and ChatChannelType.PrivateChatStanger or ChatChannelType.PrivateChatFriend
    if self._privateChatStruct:GetSingleChatCache(channel, playerId) then
      self._privateChatStruct:ResetSingleChatCache(channel, playerId)
    end
  end

  local function handleSummyCacheInitOrReset()
    for _, chatInfo in ipairs(res.private_chat_sumys) do
      local channel = chatInfo.is_friend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
      self._privateSummyStruct:AddPrivateLatestData(channel, chatInfo.player_info.player_id, chatInfo)
      if Server.FriendServer:CheckIsBlack(chatInfo.player_info.player_id) then
        chatInfo.unread_msg_num = 0
      end
      if IsHD() and chatInfo.latest_msg.sender_id == Server.AccountServer:GetPlayerId() then
        chatInfo.unread_msg_num = 0
      end
      self._privateSummyStruct:AdjustUnreadNumByChannel(channel, chatInfo.unread_msg_num)
      if isReset then
        ClearInvalidMsgCache(chatInfo.player_info.player_id, chatInfo.is_friend)
      end
    end
    self.Events.evtPrivateUnreadNumChange:Invoke()
    for _, chatInfo in ipairs(res.group_chat_sumys) do
      if chatInfo.channel_type == ChatChannelType.TeamChat then
        self._privateSummyStruct:AddTeamLatestData(chatInfo.latest_msg.content)
        if self._bCountTeamUnreadNum then
          self._privateSummyStruct:SetUnreadByChannel(ChatChannelType.TeamChat, chatInfo.unread_msg_num)
        end
      end
    end
    self.Events.evtTeamUnreadNumChange:Invoke()
    local result, extraCache = self._privateChatStruct:CacheOfflinePrivateMsg_PC(res.private_chat_msgs_unread)
    if result then
      self.Events.evtPrivatePCFirstGetSucceed:Invoke(extraCache)
    end
    local teamResult, teamExtraCache = self._groupCacheStruct:CacheOfflineTeamMsg_PC(res.team_chat_msgs_unread)
    if teamResult then
      self.Events.evtFetchTeamMsgSucceed:Invoke(teamExtraCache)
    end
  end

  if not IsConsole() then
    handleSummyCacheInitOrReset()
  else
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      logerror("FrontEndChatServer:SummyCacheInitOrReset no communication privilege")
      return
    end
    
    local function Co_ProcessChatSummary()
      loginfo("FrontEndChatServer:Co_ProcessChatSummary process chat summary")
      local privateChatSumys = {}
      local groupChatSumys = {}
      local privateChatMsgsUnread = {}
      local teamChatMsgsUnread = {}
      local playerChatPermissionCache = {}
      for _, chatInfo in ipairs(res.private_chat_sumys) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          playerChatPermissionCache[chatInfo.player_info.player_id] = true
        end
      end
      for _, chatInfo in ipairs(res.group_chat_sumys) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          playerChatPermissionCache[chatInfo.player_info.player_id] = true
        end
      end
      for _, chatInfo in ipairs(res.private_chat_msgs_unread) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          playerChatPermissionCache[chatInfo.player_info.player_id] = true
        end
      end
      for _, chatInfo in ipairs(res.team_chat_msgs_unread) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          playerChatPermissionCache[chatInfo.player_info.player_id] = true
        end
      end
      local openIdsToCheck = {}
      for openId, _ in pairs(playerChatPermissionCache) do
        table.insert(openIdsToCheck, openId)
      end
      loginfo("FrontEndChatServer:Co_ProcessChatSummary openIdsToCheck:", table.dump(openIdsToCheck))
      playerChatPermissionCache = co_yield(CoAsynCallback(Server.PlatformPrivilegeServer.CheckMultiUserCommunicationPermissions, Server.PlatformPrivilegeServer, EPlatformUserPermissionType.CommunicateUsingText, false, openIdsToCheck))
      loginfo("FrontEndChatServer:Co_ProcessChatSummary playerChatPermissionCache:", table.dump(playerChatPermissionCache))
      for _, chatInfo in ipairs(res.private_chat_sumys) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          local isAllowed = playerChatPermissionCache[chatInfo.player_info.player_id]
          if isAllowed then
            table.insert(privateChatSumys, chatInfo)
          else
            logerror("FrontEndChatServer:Co_ProcessChatSummary private chat sumy not allowed", chatInfo.player_info.player_id)
          end
        end
      end
      for _, chatInfo in ipairs(res.group_chat_sumys) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          local isAllowed = playerChatPermissionCache[chatInfo.player_info.player_id]
          if isAllowed then
            table.insert(groupChatSumys, chatInfo)
          else
            logerror("FrontEndChatServer:Co_ProcessChatSummary group chat sumy not allowed", chatInfo.player_info.player_id)
          end
        end
      end
      for _, chatInfo in ipairs(res.private_chat_msgs_unread) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          local isAllowed = playerChatPermissionCache[chatInfo.player_info.player_id]
          if isAllowed then
            table.insert(privateChatMsgsUnread, chatInfo)
          else
            logerror("FrontEndChatServer:Co_ProcessChatSummary private chat msgs unread not allowed", chatInfo.player_info.player_id)
          end
        end
      end
      for _, chatInfo in ipairs(res.team_chat_msgs_unread) do
        if chatInfo ~= nil and chatInfo.player_info ~= nil and chatInfo.player_info.player_id ~= nil then
          local isAllowed = playerChatPermissionCache[chatInfo.player_info.player_id]
          if isAllowed then
            table.insert(teamChatMsgsUnread, chatInfo)
          else
            logerror("FrontEndChatServer:Co_ProcessChatSummary team chat msgs unread not allowed", chatInfo.player_info.player_id)
          end
        end
      end
      res.private_chat_sumys = privateChatSumys
      res.group_chat_sumys = groupChatSumys
      res.private_chat_msgs_unread = privateChatMsgsUnread
      res.team_chat_msgs_unread = teamChatMsgsUnread
      handleSummyCacheInitOrReset()
    end
    
    self._CoTaskManager:StartCoroutine(Co_ProcessChatSummary)
  end
end

-- Original source @FrontEndChatServer.lua, lines 422-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqAllChannelMsgSumy]
FrontEndChatServer.ReqAllChannelMsgSumy = function(self)
  local function OnCSChatGetMsgSumyAllChannelRes(res)
    if res and res.result == 0 then
      self:SummyCacheInitOrReset(false, res)
    end
  end

  local req = pb.CSChatGetMsgSumyAllChannelReq:New()
  req.team_id = Server.TeamServer:GetTeamID()
  req:Request(OnCSChatGetMsgSumyAllChannelRes, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 433-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SyncServerData]
FrontEndChatServer.SyncServerData = function(self)
  local function OnCSChatGetMsgSumyAllChannelRes(res)
    if res and res.result == 0 then
      self:SummyCacheInitOrReset(true, res)
    end
  end

  local req = pb.CSChatGetMsgSumyAllChannelReq:New()
  req.team_id = Server.TeamServer:GetTeamID()
  req:Request(OnCSChatGetMsgSumyAllChannelRes, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 450-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqPrivateChannelChatList]
FrontEndChatServer.ReqPrivateChannelChatList = function(self, playerId, fCallback, bFriend)
  local judgeResult, curIndex = self:HandleDataConflictPrivate(playerId, bFriend)
  local channel = bFriend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
  local chatCache = self._privateChatStruct:GetSingleChatCache(channel, playerId)
  if not judgeResult and chatCache then
    self.Events.evtPrivateMsgUpdateSucceed:Invoke(playerId, chatCache)
    local tempRes = {}
    tempRes.msg_list = chatCache
    if fCallback then
      fCallback(tempRes)
    end
    return
  end

  local function OnCSChatPrivateLoadRes(res)
    if res and res.result == 0 and fCallback then
      self._privateChatStruct:OnCSChatPrivateLoadReq(channel, playerId, curIndex, res.msg_list)
      chatCache = self._privateChatStruct:GetSingleChatCache(channel, playerId)
      self.Events.evtPrivateMsgUpdateSucceed:Invoke(playerId, chatCache)
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSChatPrivateLoadReq:New()
  req.target_player_id = playerId
  req.last_msg_index = curIndex ~= nil and curIndex or 0
  req.is_friend_chat = bFriend
  req:Request(OnCSChatPrivateLoadRes, {bEnableHighFrequency = true})
end

-- Original source @FrontEndChatServer.lua, lines 484-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetPrivateUnreadTopPlayer]
FrontEndChatServer.GetPrivateUnreadTopPlayer = function(self)
  return self._privateSummyStruct:GetPrivateUnreadTopPlayer()
end

-- Original source @FrontEndChatServer.lua, lines 489-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetChangedFriendListByCompare]
FrontEndChatServer.GetChangedFriendListByCompare = function(self, oldFriendList)
  if not IsHD() then
    return false, nil, nil
  end
  local newFriendList = Server.FriendServer:GetFriendPanelList()
  local addedList, removedList = self._privatePlayerStruct:GetChangedFriendListByCompare(oldFriendList, newFriendList)
  return true, addedList, removedList
end

-- Original source @FrontEndChatServer.lua, lines 499-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqFriendInfoList]
FrontEndChatServer.ReqFriendInfoList = function(self)
  local friendList = Server.FriendServer:GetFriendPanelList()
  if friendList then
    self._privatePlayerStruct:SetFriendListData(friendList)
    friendList = self._privatePlayerStruct:GetFriendList()
    self.Events.evtFriendListReqSucceed:Invoke(friendList)
  end
end

-- Original source @FrontEndChatServer.lua, lines 519-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqStrangerInfoList]
FrontEndChatServer.ReqStrangerInfoList = function(self)
  local function OnCSChatGetStangerInfoRes(res)
    if not res or res.result ~= 0 then
      return
    end
    self._privatePlayerStruct:SetStrangerListData(res.stanger_info_list)
    local addList = self._privatePlayerStruct:GetSortedNewStrangerList()
    if table.isempty(addList) then
      local strangerList = self._privatePlayerStruct:GetStrangerList()
      self.Events.evtStrangerListReqSucceed:Invoke(strangerList)
    else
      self:UpdateLocalStrangerState()
    end
  end

  local req = pb.CSChatGetStangerInfoReq:New()
  req:Request(OnCSChatGetStangerInfoRes, {bEnableHighFrequency = true})
end

-- Original source @FrontEndChatServer.lua, lines 541-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:UpdateLocalStrangerState]
FrontEndChatServer.UpdateLocalStrangerState = function(self)
  local addList = self._privatePlayerStruct:GetSortedNewStrangerList()

  local function onCSStateBatchGetInfoReq(res)
    if res and res.result == 0 then
      self._privatePlayerStruct:UpdateLocalStrangerState(res.player_info)
      local strangerList = self._privatePlayerStruct:GetStrangerList()
      self.Events.evtStrangerListReqSucceed:Invoke(strangerList)
    end
  end

  local playerList = {}
  for _, info in ipairs(addList) do
    table.insert(playerList, info.player_id)
  end
  local req = pb.CSStateBatchGetInfoReq:New()
  req.player_id = playerList
  req:Request(onCSStateBatchGetInfoReq, {bEnableHighFrequency = true})
end

-- Original source @FrontEndChatServer.lua, lines 562-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AddStrangerInfo]
FrontEndChatServer.AddStrangerInfo = function(self, playerInfo)
  self._privatePlayerStruct:AddSingleNewStranger(playerInfo)
end

-- Original source @FrontEndChatServer.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ClearNewStrangers]
FrontEndChatServer.ClearNewStrangers = function(self)
  self._privatePlayerStruct:ClearAllNewStranger()
end

-- Original source @FrontEndChatServer.lua, lines 571-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:TopPlayer]
FrontEndChatServer.TopPlayer = function(self, playerId)
  local playerList = self._privatePlayerStruct:GetFriendList()
  if not Server.FriendServer:CheckIsFriend(playerId) then
    playerList = self._privatePlayerStruct:GetStrangerList()
  end
  if table.isempty(playerList) then
    return
  end
  local index = 1
  for i, info in ipairs(playerList) do
    if info.player_id == playerId then
      index = i
    end
  end
  local info = table.remove(playerList, index)
  table.insert(playerList, 1, info)
  self.Events.evtRefreshPrivateList:Invoke(playerId)
end

-- Original source @FrontEndChatServer.lua, lines 591-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SetChatPlayerInfo]
FrontEndChatServer.SetChatPlayerInfo = function(self, newInfo, isClickChat)
  isClickChat = setdefault(isClickChat, false)
  self._chatPlayerInfo = newInfo
  self.Events.evtChatFriendChange:Invoke(newInfo, isClickChat)
end

-- Original source @FrontEndChatServer.lua, lines 597-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetChatPlayerInfo]
FrontEndChatServer.GetChatPlayerInfo = function(self)
  return self._chatPlayerInfo
end

-- Original source @FrontEndChatServer.lua, lines 601-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChatAppointSend].<upvalue:BuildChatMsgSummaryPlayer>
FrontEndChatServer.ChatAppointSend = function(playerId, content, bFriend)
  local chatMsgSummaryPlayer = {}
  chatMsgSummaryPlayer.player_info = {player_id = playerId}
  chatMsgSummaryPlayer.unread_msg_num = 0
  chatMsgSummaryPlayer.read_msg_index = content.index
  chatMsgSummaryPlayer.latest_msg = content
  chatMsgSummaryPlayer.is_friend = bFriend
  return chatMsgSummaryPlayer
end

-- Original source @FrontEndChatServer.lua, lines 611-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChatPrivateSend].<upvalue:OnConstructSendContent>
FrontEndChatServer.ChatPrivateSend = function(text, emojiList, chatMsgType, voice_key, duration, translated_text)
  local contentValue = {
    timestamp = os.time(),
    msg_type = chatMsgType or ChatMsgType.Str,
    text = text,
    emoji_list = emojiList,
    sender_id = Server.AccountServer:GetPlayerId(),
    voice_data = chatMsgType == ChatMsgType.Voice and {
      voice_key = voice_key or "",
      duration = duration or 0,
      translated_text = translated_text or ""
    } or {}
  }
  return contentValue
end

-- Original source @FrontEndChatServer.lua, lines 628-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChatPrivateSend]
FrontEndChatServer.ChatPrivateSend__L628_672 = function(self, playerId, text, emojiList, chatMsgType, voice_key, duration, translated_text)
  local bFriend = Server.FriendServer:CheckIsFriend(playerId)
  local sendContent = OnConstructSendContent(text, emojiList, chatMsgType, voice_key, duration, translated_text)

  local function OnCSChatPrivateSendRes(res)
    if res and res.result == 0 or res.result == Err.ChatForbidden and res.forbid_info.forbid_type & ChatForbidType.ChatSilent ~= 0 then
      local channel = bFriend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
      local chatMsgSummary = BuildChatMsgSummaryPlayer(playerId, res.content, bFriend)
      self._privateChatStruct:AppendMsgForSingleCache(channel, playerId, res.content)
      self._privateSummyStruct:AddPrivateLatestData(channel, playerId, chatMsgSummary)
      self:TopPlayer(playerId)
      if IsHD() then
        res.content.receiver_id = playerId
        self.Events.evtReceiveNewChatPrivate:Invoke(playerId, res.content, res.receiver_player_info)
      else
        self.Events.evtReceiveNewChatPrivate:Invoke(playerId, res.content, res.receiver_player_info)
      end
      local tmpChat = {
        channel = ChatChannelType.PrivateChatFriend,
        sender = {
          nick_name = Server.RoleInfoServer.nickName,
          player_id = res.content.sender_id
        },
        content = res.content
      }
      self:AddNewestChat(tmpChat)
    elseif res and res.result == Err.ChatForbidden then
      local free_time = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(res.forbid_info.free_time)
      if sendContent.msg_type == ChatMsgType.Voice then
        local tip = string.format(ServerTipCode.ChatForbidVoice, free_time)
        LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
      else
        local tip = string.format(ServerTipCode.ChatForbidMsg, free_time)
        LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
      end
    elseif res and res.result == Err.ChatForbiddenByCreditCheck then
      LuaGlobalEvents.evtServerShowCreditTip:Invoke(Server.FriendServer.EXinyongType.ChatLimit)
    else
      Facade.ProtoManager:ManuelHandleErrCode(res)
    end
  end

  local req = pb.CSChatPrivateSendReq:New()
  req.receiver_id = playerId
  req.content = sendContent
  req:Request(OnCSChatPrivateSendRes, {bShowErrTip = false, bEnableHighFrequency = true})
end

-- Original source @FrontEndChatServer.lua, lines 675-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChatAppointSend]
FrontEndChatServer.ChatAppointSend__L675_711 = function(self, playerId, text)
  local sendContent = {
    timestamp = os.time(),
    msg_type = ChatMsgType.Appointment,
    text = text,
    emoji_list = {},
    sender_id = Server.AccountServer:GetPlayerId(),
    voice_data = {}
  }

  local function OnCSChatAppointmentRes(res)
    if res and res.result == 0 then
      local channel = ChatChannelType.PrivateChatFriend
      local chatMsgSummary = BuildChatMsgSummaryPlayer(playerId, res.content, true)
      self._privateChatStruct:AppendMsgForSingleCache(channel, playerId, res.content)
      self._privateSummyStruct:AddPrivateLatestData(channel, playerId, chatMsgSummary)
      self:TopPlayer(playerId)
      self.Events.evtReceiveNewChatPrivate:Invoke(playerId, res.content)
      local tmpChat = {
        channel = ChatChannelType.PrivateChatFriend,
        sender = {
          nick_name = Server.RoleInfoServer.nickName,
          player_id = res.content.sender_id
        },
        content = res.content
      }
      self:AddNewestChat(tmpChat)
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AppointSuccess, 2)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AppointFailed, 2)
      self.Events.evtRemoveCurAppointPlayer:Invoke(playerId)
    end
  end

  local req = pb.CSChatAppointmentReq:New()
  req.receiver_id = playerId
  req.content = sendContent
  req:Request(OnCSChatAppointmentRes)
end

-- Original source @FrontEndChatServer.lua, lines 714-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SendPrivateReadIndex]
FrontEndChatServer.SendPrivateReadIndex = function(self, playerId)
  local channel = Server.FriendServer:CheckIsFriend(playerId) and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
  local chatMsgSummary = self._privateSummyStruct:GetLatestDataById(channel, playerId)
  local index = chatMsgSummary and chatMsgSummary.latest_msg.index or 0
  if index ~= 0 then
    local req = pb.CSChatPrivateReadStatUpdateReq:New()
    req.last_msg_index = index
    req.target_player_id = playerId
    req:Request({bEnableHighFrequency = true})
    local unreadValue = math.max(0, self:GetUnreadNumByChannel(channel) - chatMsgSummary.unread_msg_num)
    self._privateSummyStruct:SetUnreadByChannel(channel, unreadValue)
    chatMsgSummary.unread_msg_num = 0
    self.Events.evtPrivateUnreadNumChange:Invoke()
  end
end

-- Original source @FrontEndChatServer.lua, lines 731-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SendPrivateReadIndex_PC]
FrontEndChatServer.SendPrivateReadIndex_PC = function(self)
  local req = pb.CSChatPrivateReadStatUpdateReq:New()
  req.last_msg_index = 0
  req.target_player_id = 0
  req:Request()
  self._privateSummyStruct:OnClickPrivateRead_PC()
  local unreadValue = 0
  self._privateSummyStruct:SetUnreadByChannel(ChatChannelType.PrivateChatFriend, unreadValue)
  self._privateSummyStruct:SetUnreadByChannel(ChatChannelType.PrivateChatStanger, unreadValue)
  self.Events.evtPrivateUnreadNumChange:Invoke()
end

-- Original source @FrontEndChatServer.lua, lines 744-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AddNewAppointment]
FrontEndChatServer.AddNewAppointment = function(self, playerId, fCallBack)
  if not Server.FriendServer:CheckIsFriend(playerId) then
    logwarning("%s is not Friend,Can not Appoint", playerId)
    return
  end

  local function onChatListRes(res)
    local chatList = res.msg_list
    local _index = 0
    if not table.isempty(chatList) then
      _index = chatList[#chatList].index
    end
    local ChatMsg = {
      timestamp = os.time() * 1000,
      bHandle = false
    }
    table.insert(chatList, ChatMsg)
    if fCallBack then
      fCallBack(res)
    end
  end

  Server.FrontEndChatServer:ReqPrivateChannelChatList(playerId, onChatListRes, true)
end

-- Original source @FrontEndChatServer.lua, lines 771-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:HandleDataConflictPrivate]
FrontEndChatServer.HandleDataConflictPrivate = function(self, playerId, bFriend)
  local channel = bFriend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
  local chatCache = self._privateChatStruct:GetSingleChatCache(channel, playerId)
  if not chatCache then
    return false, nil
  end
  local latestValidMsgIndex = self._privateChatStruct:GetSingleLatestChatCacheFiltered(channel, playerId)
  local chatMsg = self._privateSummyStruct:GetLatestDataById(channel, playerId)
  local index = chatMsg and chatMsg.latest_msg.index or 0
  if index == 0 or latestValidMsgIndex == index then
    return false, nil
  end
  return true, math.min(#chatCache, index)
end

-- Original source @FrontEndChatServer.lua, lines 793-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetUnreadNumByChannel]
FrontEndChatServer.GetUnreadNumByChannel = function(self, channel)
  return self._privateSummyStruct:GetUnreadNumByChannel(channel)
end

-- Original source @FrontEndChatServer.lua, lines 797-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetPrivateTotalUnreadNum]
FrontEndChatServer.GetPrivateTotalUnreadNum = function(self)
  local friendUnreadNum = self:GetUnreadNumByChannel(ChatChannelType.PrivateChatFriend)
  local strangerUnreadNum = self:GetUnreadNumByChannel(ChatChannelType.PrivateChatStanger)
  return friendUnreadNum + strangerUnreadNum
end

-- Original source @FrontEndChatServer.lua, lines 804-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:StartCountTeamUnreadNum]
FrontEndChatServer.StartCountTeamUnreadNum = function(self)
  self._bCountTeamUnreadNum = true
end

-- Original source @FrontEndChatServer.lua, lines 808-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:StopCountTeamUnreadNum]
FrontEndChatServer.StopCountTeamUnreadNum = function(self)
  self._bCountTeamUnreadNum = false
  self._privateSummyStruct:SetUnreadByChannel(ChatChannelType.TeamChat, 0)
  self.Events.evtTeamUnreadNumChange:Invoke()
end

-- Original source @FrontEndChatServer.lua, lines 815-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:StartCountWorldUnreadNum]
FrontEndChatServer.StartCountWorldUnreadNum = function(self)
  self._bCountWorldUnreadNum = true
  local channel = ChatChannelType.WorldChat
  if self._privateSummyStruct:GetUnreadNumByChannel(channel) == 0 then
    self._privateSummyStruct:SetUnreadByChannel(channel, self:GetAtNumByChannel(channel))
  end
end

-- Original source @FrontEndChatServer.lua, lines 824-828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:StopCountWorldUnreadNum]
FrontEndChatServer.StopCountWorldUnreadNum = function(self)
  self._bCountWorldUnreadNum = false
  self._privateSummyStruct:ResetWorldUnreadData()
  self.Events.evtWorldUnreadNumChange:Invoke()
end

-- Original source @FrontEndChatServer.lua, lines 831-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:StartCountCollegeUnreadNum]
FrontEndChatServer.StartCountCollegeUnreadNum = function(self)
  self._bCountCollegeUnreadNum = true
  local channel = ChatChannelType.CollegeChat
  if self._privateSummyStruct:GetUnreadNumByChannel(channel) == 0 then
    self._privateSummyStruct:SetUnreadByChannel(channel, self:GetAtNumByChannel(channel))
  end
end

-- Original source @FrontEndChatServer.lua, lines 840-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:StopCountCollegeUnreadNum]
FrontEndChatServer.StopCountCollegeUnreadNum = function(self)
  self._bCountCollegeUnreadNum = false
  local channelValue = ChatChannelType.CollegeChat
  self._privateSummyStruct:SetUnreadByChannel(channelValue, 0)
  self.Events.evtCollegeUnreadNumChange:Invoke()
end

-- Original source @FrontEndChatServer.lua, lines 851-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqTeamChannelChatList]
FrontEndChatServer.ReqTeamChannelChatList = function(self, fCallback)
  if IsHD() then
    return
  end
  local groupChatCache = self._groupCacheStruct:GetTeamChatCache()
  if groupChatCache then
    self.Events.evtFetchTeamMsgSucceed:Invoke(groupChatCache)
    if fCallback then
      fCallback(groupChatCache)
    end
    return
  end
  if not Server.TeamServer:IsInTeam() or Server.TeamServer:GetTeamMatesNum() < 2 then
    self._groupCacheStruct:SetTeamChatCache({})
    self.Events.evtFetchTeamMsgSucceed:Invoke(self._groupCacheStruct:GetTeamChatCache())
    if fCallback then
      fCallback(self._groupCacheStruct:GetTeamChatCache())
    end
    return
  end

  local function OnCSChatTeamLoadTRes(res)
    if res and res.result == 0 then
      self._groupCacheStruct:SetTeamChatCache(res.msg_list)
      self.Events.evtFetchTeamMsgSucceed:Invoke(self._groupCacheStruct:GetTeamChatCache())
      if fCallback then
        fCallback(self._groupCacheStruct:GetTeamChatCache())
      end
    end
  end

  local req = pb.CSChatTeamLoadTReq:New()
  req.team_id = Server.TeamServer:GetTeamID()
  req.last_msg_index = 0
  req:Request(OnCSChatTeamLoadTRes, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 889-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChatTeamSend]
FrontEndChatServer.ChatTeamSend = function(self, text, emojiList, chatMsgType, voice_key, duration, translated_text)
  local content = OnConstructSendContent(text, emojiList, chatMsgType, voice_key, duration, translated_text)

  local function onCSChatTeamSendTRes(res)
    if res and res.result == Err.ChatForbidden and res.forbid_info.forbid_type & ChatForbidType.ChatSilent ~= 0 then
      self._privateSummyStruct:AddTeamLatestData(res.content)
      self._groupCacheStruct:AddTeamChatCache(res.content)
      self.Events.evtReceiveNewChatGroup:Invoke(ChatChannelType.TeamChat, res.content)
      local tmpChat = {
        channel = ChatChannelType.TeamChat,
        sender = res.content.sender,
        content = res.content.content
      }
      self:AddNewestChat(tmpChat)
    elseif res and res.result == Err.ChatForbidden then
      local free_time = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(res.forbid_info.free_time)
      if content.msg_type == ChatMsgType.Voice then
        local tip = string.format(ServerTipCode.ChatForbidVoice, free_time)
        LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
      else
        local tip = string.format(ServerTipCode.ChatForbidMsg, free_time)
        LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
      end
    elseif res and res.result == Err.ChatForbiddenByCreditCheck then
      LuaGlobalEvents.evtServerShowCreditTip:Invoke(Server.FriendServer.EXinyongType.ChatLimit)
    else
      Facade.ProtoManager:ManuelHandleErrCode(res)
    end
  end

  local req = pb.CSChatTeamSendTReq:New()
  req.team_id = Server.TeamServer:GetTeamID()
  req.content = content
  req:Request(onCSChatTeamSendTRes, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 927-952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:TeammateChange]
FrontEndChatServer.TeammateChange = function(self, playerId, text, nickName)
  local content = {
    timestamp = os.time() * 1000,
    msg_type = ChatMsgType.Str,
    text = text,
    sender_id = playerId,
    flag = 1,
    nickName = nickName
  }

  local function BuildGroupChatMsg()
    local groupChatMsg = {}
    groupChatMsg.sender = {player_id = playerId}
    groupChatMsg.content = content
    return groupChatMsg
  end

  local function onChatListRes()
    self._groupCacheStruct:AddTeamChatCache(BuildGroupChatMsg())
    self.Events.evtReceiveNewChatGroup:Invoke(ChatChannelType.TeamChat, BuildGroupChatMsg())
  end

  if not IsHD() and not self._groupCacheStruct:GetTeamChatCache() then
    self:ReqTeamChannelChatList(onChatListRes)
  else
    onChatListRes()
  end
end

-- Original source @FrontEndChatServer.lua, lines 955-964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SendTeamReadIndex]
FrontEndChatServer.SendTeamReadIndex = function(self)
  local chatMsgSummary = self._privateSummyStruct:GetLatestDataByChannel(ChatChannelType.TeamChat)
  local index = chatMsgSummary and chatMsgSummary.index or 0
  if index ~= 0 and Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamMatesNum() > 1 then
    local req = pb.CSChatTeamReadStatUpdateTReq:New()
    req.last_msg_index = index
    req.team_chat_id = Server.TeamServer:GetTeamID()
    req:Request()
  end
end

-- Original source @FrontEndChatServer.lua, lines 970-1017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:FilterWorldMsgListByPlatformPrivilege]
FrontEndChatServer.FilterWorldMsgListByPlatformPrivilege = function(self, res, fCallback)
  if not IsConsole() then
    fCallback(res)
    return
  end
  if res == nil then
    fCallback(res)
    return
  end
  if res.result ~= 0 then
    fCallback(res)
    return
  end

  local function Co_FilterWorldMsgListByPlatformPrivilege()
    loginfo("FrontEndChatServer:Co_FilterWorldMsgListByPlatformPrivilege filter world msg list")
    local filterMsgList = {}
    local playerChatPermissionCache = {}
    for _, msg in pairs(res.msg_list) do
      playerChatPermissionCache[msg.sender.player_id] = true
    end
    local openIdsToCheck = {}
    for openId, _ in pairs(playerChatPermissionCache) do
      table.insert(openIdsToCheck, openId)
    end
    loginfo("FrontEndChatServer:Co_FilterWorldMsgListByPlatformPrivilege openIdsToCheck:", table.dump(openIdsToCheck))
    playerChatPermissionCache = co_yield(CoAsynCallback(Server.PlatformPrivilegeServer.CheckMultiUserCommunicationPermissions, Server.PlatformPrivilegeServer, EPlatformUserPermissionType.CommunicateUsingText, false, openIdsToCheck))
    loginfo("FrontEndChatServer:Co_FilterWorldMsgListByPlatformPrivilege playerChatPermissionCache:", table.dump(playerChatPermissionCache))
    for _, msg in pairs(res.msg_list) do
      local senderId = msg.sender.player_id
      local isAllowed = playerChatPermissionCache[senderId]
      if isAllowed then
        table.insert(filterMsgList, msg)
      else
        logerror("FrontEndChatServer:FilterWorldMsgListByPlatformPrivilege msg not allowed", senderId)
      end
    end
    res.msg_list = filterMsgList
    fCallback(res)
  end

  self._CoTaskManager:StartCoroutine(Co_FilterWorldMsgListByPlatformPrivilege)
end

-- Original source @FrontEndChatServer.lua, lines 1021-1116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqWorldChannelChatList]
FrontEndChatServer.ReqWorldChannelChatList = function(self, fCallback)
  self._lastReqWorldTime = os.time()

  local function f()
    local function OnCSChatWorldLoadTRes(res)
      if res and res.result == 0 then
        local function filterWorldMsgListByPlatformPrivilegeCallback(res)
          res.msg_list = self:FilterMsgList(res.msg_list, EFilterType.BlackList)
          
          local insertedMsgList = {}
          self:AppendWorldChatList(res.msg_list, insertedMsgList)
          self:ParseAnnouncement(res.rolling_notice)
          local curWorldCacheData, isRemoveExtra = self:GetWorldChatList()
          if not table.isempty(res.msg_list) then
            if isRemoveExtra then
              local num = math.min(#curWorldCacheData, #res.msg_list)
              num = math.max(0, num)
              self.Events.evtFetchWorldMsgSucceed:Invoke(self.EChatMsgUpdateType.Add, curWorldCacheData, num, true)
            elseif insertedMsgList and not table.isempty(insertedMsgList) then
              self.Events.evtFetchWorldMsgSucceed:Invoke(self.EChatMsgUpdateType.Add, insertedMsgList, #insertedMsgList, true, true)
            end
          end
          if fCallback then
            fCallback(res.msg_list, res.load_msg_interval)
          end
          if not table.isempty(res.msg_list) then
            self._worldMsgIndex = res.msg_list[#res.msg_list].content.index
            local chatInfo = res.msg_list[#res.msg_list]
            if IsHD() then
              self:AddWorldNewChat2NewestChat(res.msg_list)
            else
              self:AddWorldNewChat2NewestChat(chatInfo)
            end
            self:AddNewToAtList(ChatChannelType.WorldChat, res.msg_list)
            if self._bCountWorldUnreadNum then
              local worldChannel = ChatChannelType.WorldChat
              self._privateSummyStruct:SetUnreadByChannel(worldChannel, self:GetUnreadNumByChannel(worldChannel) + #res.msg_list)
              self.Events.evtWorldUnreadNumChange:Invoke()
            end
          end
          if res.new_room_id ~= 0 then
            if self._roomId ~= res.new_room_id then
              logerror(string.format("horis ChatModule: world roomId change from %d to %d", self._roomId, res.new_room_id))
            end
            self._roomId = res.new_room_id
          end
          if not table.isempty(res.rm_speech_playerid_list) then
            self:WorldChatRemoveSpeech(res.rm_speech_playerid_list, self._worldMsgIndex)
          end
        end
        
        if IsPS5Family() or IsXboxSeries() then
          self:FilterWorldMsgListByPlatformPrivilege(res, filterWorldMsgListByPlatformPrivilegeCallback)
        else
          filterWorldMsgListByPlatformPrivilegeCallback(res)
        end
      elseif res and res.result == Err.ChatWorldInvaildRoomID then
        self._roomId = 0
        self:ReqWorldRoomId()
        self.Events.evtWorldChatRoomIdInvalid:Invoke()
      end
    end
    
    local req = pb.CSChatWorldLoadTReq:New()
    req.worldchat_room_id = self._roomId
    req.read_msg_index = self._worldMsgIndex
    req:Request(OnCSChatWorldLoadTRes, {bShowErrTip = false, bEnableHighFrequency = true})
    self._lastTimeStamp = os.time()
  end

  if IsConsole() and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
    return
  end
  if self._roomId == 0 then
    self:ReqWorldRoomId(f)
  else
    f()
  end
end

-- Original source @FrontEndChatServer.lua, lines 1119-1213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqCollegeChannelChatList]
FrontEndChatServer.ReqCollegeChannelChatList = function(self, fCallback)
  self._lastReqCollegeTime = os.time()

  local function f()
    local function OnCSChatCollegeLoadTRes(res)
      if res and res.result == 0 then
        local function filterCollegeMsgListByPlatformPrivilegeCallback(res)
          res.msg_list = self:FilterMsgList(res.msg_list, EFilterType.BlackList)
          
          local insertedMsgList = {}
          self:AppendCollegeChatList(res.msg_list, insertedMsgList)
          self:ParseAnnouncement(res.rolling_notice)
          local curCollegeCacheData, isRemoveExtra = self:GetCollegeChatList()
          if not table.isempty(res.msg_list) then
            if isRemoveExtra then
              local num = math.min(#curCollegeCacheData, #res.msg_list)
              num = math.max(0, num)
              self.Events.evtFetchCollegeMsgSucceed:Invoke(self.EChatMsgUpdateType.Add, curCollegeCacheData, num, true)
            elseif insertedMsgList and not table.isempty(insertedMsgList) then
              self.Events.evtFetchCollegeMsgSucceed:Invoke(self.EChatMsgUpdateType.Add, insertedMsgList, #insertedMsgList, true, true)
            end
          end
          if fCallback then
            fCallback(res.msg_list, res.load_msg_interval)
          end
          if not table.isempty(res.msg_list) then
            self._collegeMsgIndex = res.msg_list[#res.msg_list].content.index
            local chatInfo = res.msg_list[#res.msg_list]
            if IsHD() then
              self:AddCollegeNewChat2NewestChat(res.msg_list)
            else
              self:AddCollegeNewChat2NewestChat(chatInfo)
            end
            self:AddNewToAtList(ChatChannelType.CollegeChat, res.msg_list)
            if self._bCountCollegeUnreadNum then
              local collegeChannel = ChatChannelType.CollegeChat
              self._privateSummyStruct:SetUnreadByChannel(collegeChannel, self:GetUnreadNumByChannel(collegeChannel) + #res.msg_list)
              self.Events.evtCollegeUnreadNumChange:Invoke()
            end
          end
          if res.new_room_id ~= 0 then
            if self._collegeRoomId ~= res.new_room_id then
              logerror(string.format("horis ChatModule: college roomId change from %d to %d", self._collegeRoomId, res.new_room_id))
            end
            self._collegeRoomId = res.new_room_id
          end
          if not table.isempty(res.rm_speech_playerid_list) then
            self:WorldChatRemoveSpeech(res.rm_speech_playerid_list, self._collegeMsgIndex)
          end
        end
        
        if IsPS5Family() or IsXboxSeries() then
          self:FilterWorldMsgListByPlatformPrivilege(res, filterCollegeMsgListByPlatformPrivilegeCallback)
        else
          filterCollegeMsgListByPlatformPrivilegeCallback(res)
        end
      elseif res and res.result == Err.ChatWorldInvaildRoomID then
        self._collegeRoomId = 0
        self:ReqCollegeRoomId()
        self.Events.evtCollegeChatRoomIdInvalid:Invoke()
      end
    end
    
    local req = pb.CSChatWorldLoadTReq:New()
    req.worldchat_room_id = self._collegeRoomId
    req.read_msg_index = self._collegeMsgIndex
    req:Request(OnCSChatCollegeLoadTRes, {bShowErrTip = false, bEnableHighFrequency = true})
  end

  if IsConsole() and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
    return
  end
  if self._collegeRoomId == 0 then
    self:ReqCollegeRoomId(f)
  else
    f()
  end
end

-- Original source @FrontEndChatServer.lua, lines 1216-1226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ParseAnnouncement]
FrontEndChatServer.ParseAnnouncement = function(self, rollingNotice)
  loginfo("[FrontEndChatServer] ParseAnnouncement")
  self._rollingNotice = rollingNotice
  logtable(self._rollingNotice)
  if self._bCanOpenAnouncement then
    self.Events.evtShowAnnouncement:Invoke()
  end
end

-- Original source @FrontEndChatServer.lua, lines 1228-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:CheckShowAnnouncement]
FrontEndChatServer.CheckShowAnnouncement = function(self)
  if self._bCanOpenAnouncement and isvalid(self._rollingNotice) and self._rollingNotice.begin_timestamp then
    local currentTime = Facade.ClockManager:GetLocalTimestamp()
    if currentTime >= self._rollingNotice.begin_timestamp and currentTime <= self._rollingNotice.end_timestamp then
      return true, not self._rollingNotice.is_multiline, self._rollingNotice.content
    end
  end
  return false, false, ""
end

-- Original source @FrontEndChatServer.lua, lines 1238-1240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SetChatInLobby]
FrontEndChatServer.SetChatInLobby = function(self, bInLobby)
  self._bIsInLobby = bInLobby
end

-- Original source @FrontEndChatServer.lua, lines 1242-1244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:CheckChatIsInLobby]
FrontEndChatServer.CheckChatIsInLobby = function(self)
  return self._bIsInLobby
end

-- Original source @FrontEndChatServer.lua, lines 1246-1248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SetCanOpenAnouncement]
FrontEndChatServer.SetCanOpenAnouncement = function(self, bCanOpenAnouncement)
  self._bCanOpenAnouncement = bCanOpenAnouncement
end

-- Original source @FrontEndChatServer.lua, lines 1250-1252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetCanOpenAnouncement]
FrontEndChatServer.GetCanOpenAnouncement = function(self)
  return self._bCanOpenAnouncement
end

-- Original source @FrontEndChatServer.lua, lines 1254-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:RemovePlayerChatList]
FrontEndChatServer.RemovePlayerChatList = function(self, playerId)
  if self._groupCacheStruct:RemoveWorldCacheById(playerId) and not IsHD() then
    self.Events.evtFetchWorldMsgSucceed:Invoke(self.EChatMsgUpdateType.Remove, self:GetWorldChatList(), 1)
  end
  if self._privateSummyStruct:RemoveWorldAtMsgById(playerId) then
    self.Events.evtAtNumChange:Invoke()
  end
  if self._commonChatCacheStruct:CanRemoveNewChat(playerId) then
    self:AddNewestChat(self._commonChatCacheStruct:BuildEmptyNewChat(), true)
  end
  self:RemoveCollegePlayerChatList(playerId)
end

-- Original source @FrontEndChatServer.lua, lines 1275-1292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:RemoveCollegePlayerChatList]
FrontEndChatServer.RemoveCollegePlayerChatList = function(self, playerId)
  if self._groupCacheStruct:RemoveWorldCacheById(playerId, ChatChannelType.CollegeChat) and not IsHD() then
    self.Events.evtFetchCollegeMsgSucceed:Invoke(self.EChatMsgUpdateType.Remove, self:GetCollegeChatList(), 1)
  end
  if self._privateSummyStruct:RemoveWorldAtMsgById(playerId, ChatChannelType.CollegeChat) then
    self.Events.evtAtNumChange:Invoke()
  end
  if self._commonChatCacheStruct:CanRemoveNewChat(playerId) then
    self:AddNewestChat(self._commonChatCacheStruct:BuildEmptyNewChat(), true)
  end
end

-- Original source @FrontEndChatServer.lua, lines 1294-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChangeRoomIdAndKey]
FrontEndChatServer.ChangeRoomIdAndKey = function(self, roomId, key)
  logerror(string.format("horis ChatModule: world roomId change from %s to %s", tostring(self._roomId), tostring(roomId)))
  self._roomId = roomId
end

-- Original source @FrontEndChatServer.lua, lines 1299-1301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetLastReqWorldTime]
FrontEndChatServer.GetLastReqWorldTime = function(self)
  return self._lastReqWorldTime
end

-- Original source @FrontEndChatServer.lua, lines 1303-1305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetLastReqCollegeTime]
FrontEndChatServer.GetLastReqCollegeTime = function(self)
  return self._lastReqCollegeTime
end

-- Original source @FrontEndChatServer.lua, lines 1307-1313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AddWorldNewChat2NewestChat]
FrontEndChatServer.AddWorldNewChat2NewestChat = function(self, chatInfo, otherChannel)
  if IsHD() then
    self:AddWorldNewChatList2NewestChat(chatInfo, otherChannel)
  elseif self._commonChatCacheStruct:CanAddWorldNewChat(chatInfo) then
    self:AddNewestChat(self._commonChatCacheStruct:BuildWorldNewChat(chatInfo, otherChannel))
  end
end

-- Original source @FrontEndChatServer.lua, lines 1315-1322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AddWorldNewChatList2NewestChat]
FrontEndChatServer.AddWorldNewChatList2NewestChat = function(self, msg_list, otherChannel)
  for _, chatInfo in ipairs(msg_list) do
    if self._commonChatCacheStruct:CanAddWorldNewChat2List(chatInfo) then
      self:AddNewestChat(self._commonChatCacheStruct:BuildWorldNewChat(chatInfo, otherChannel))
    end
  end
end

-- Original source @FrontEndChatServer.lua, lines 1324-1326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AddCollegeNewChat2NewestChat]
FrontEndChatServer.AddCollegeNewChat2NewestChat = function(self, chatInfo)
  self:AddWorldNewChat2NewestChat(chatInfo, ChatChannelType.CollegeChat)
end

-- Original source @FrontEndChatServer.lua, lines 1329-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:WorldSendLimited]
FrontEndChatServer.WorldSendLimited = function(self)
  local moduleId = SwitchModuleID.ModuleWorldChat
  local checkResult = Server.ModuleUnlockServer:IsModuleUnlock(moduleId)
  if not checkResult then
    local tip = Server.ModuleUnlockServer:GetModuleUnlockInfoById(moduleId).unlocktips
    LuaGlobalEvents.evtServerShowTip:Invoke(tip)
    return true
  end
  if self._commonChatCacheStruct:IsWorldTalkCool() then
    local remainderTime = self._commonChatCacheStruct:GetRemainderCoolTime()
    remainderTime = math.max(0, self._commonChatCacheStruct._worldCoolDefault - remainderTime)
    local tip = string.format(NSLOCTEXT("ServerTipCode", "Lua_Chat_TooQuickSend", "世界发言频率过高，请%d秒后再试"), remainderTime)
    LuaGlobalEvents.evtServerShowTip:Invoke(tip)
    return true
  end
  return false
end

-- Original source @FrontEndChatServer.lua, lines 1352-1372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:CollegeSendLimited]
FrontEndChatServer.CollegeSendLimited = function(self)
  local moduleId = SwitchModuleID.ModuleWorldChat
  local checkResult = Server.ModuleUnlockServer:IsModuleUnlock(moduleId)
  if not checkResult then
    local tip = Server.ModuleUnlockServer:GetModuleUnlockInfoById(moduleId).unlocktips
    LuaGlobalEvents.evtServerShowTip:Invoke(tip)
    return true
  end
  if self._commonChatCacheStruct:IsWorldTalkCool() then
    local remainderTime = self._commonChatCacheStruct:GetRemainderCoolTime()
    remainderTime = math.max(0, self._commonChatCacheStruct._worldCoolDefault - remainderTime)
    local tip = string.format(NSLOCTEXT("ServerTipCode", "Lua_Chat_CollegeTooQuickSend", "高校发言频率过高，请%d秒后再试"), remainderTime)
    LuaGlobalEvents.evtServerShowTip:Invoke(tip)
    return true
  end
  return false
end

-- Original source @FrontEndChatServer.lua, lines 1375-1477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChatWorldSend]
FrontEndChatServer.ChatWorldSend = function(self, text, emojiList, chatMsgType, voice_key, duration, translated_text)
  if self:WorldSendLimited() then
    return
  end
  self._commonChatCacheStruct:EnterWorldTalkCool()

  local function f()
    local content = {
      timestamp = os.time(),
      msg_type = chatMsgType or ChatMsgType.Str,
      text = text,
      emoji_list = emojiList,
      sender_id = Server.AccountServer:GetPlayerId(),
      voice_data = chatMsgType == ChatMsgType.Voice and {
        voice_key = voice_key or "",
        duration = duration or 0,
        translated_text = translated_text or ""
      } or {}
    }
    
    local function OnCSChatWorldSendTRes(res)
      local canRetCooling = true
      if res and res.result == 0 or res.result == Err.ChatForbidden and res.forbid_info.forbid_type & ChatForbidType.ChatSilent ~= 0 then
        local function filterWorldMsgListByPlatformPrivilegeCallback(res)
          if not table.isempty(res.msg_list) then
            res.msg_list = self:FilterMsgList(res.msg_list, EFilterType.BlackList)
            
            self:AppendWorldChatList(res.msg_list)
            local chatInfo = res.msg_list[#res.msg_list]
            if IsHD() then
              self:AddWorldNewChat2NewestChat(res.msg_list)
            else
              self:AddWorldNewChat2NewestChat(chatInfo)
            end
            self:AddNewToAtList(ChatChannelType.WorldChat, res.msg_list)
            self.Events.evtFetchWorldMsgSucceed:Invoke(self.EChatMsgUpdateType.Add, self:GetWorldChatList(), #res.msg_list)
          end
          self.Events.evtUpdateWorldInterval:Invoke(res.load_msg_interval)
          if res.new_room_id ~= 0 then
            if self._roomId ~= res.new_room_id then
              logerror(string.format("horis ChatModule: world roomId change from %d to %d", self._roomId, res.new_room_id))
            end
            self._roomId = res.new_room_id
            self._roomKey = res.new_room_key
          end
          canRetCooling = false
        end
        
        if IsPS5Family() or IsXboxSeries() then
          self:FilterWorldMsgListByPlatformPrivilege(res, filterWorldMsgListByPlatformPrivilegeCallback)
        else
          filterWorldMsgListByPlatformPrivilegeCallback(res)
        end
      elseif res and res.result == Err.ChatForbidden then
        local free_time = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(res.forbid_info.free_time)
        if content.msg_type == ChatMsgType.Voice then
          local tip = string.format(ServerTipCode.ChatForbidVoice, free_time)
          LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
        else
          local tip = string.format(ServerTipCode.ChatForbidMsg, free_time)
          LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
        end
      elseif res and res.result == Err.ChatWorldInvaildRoomID then
        self._roomId = 0
        self:ReqWorldRoomId()
        self.Events.evtWorldChatRoomIdInvalid:Invoke()
        Facade.ProtoManager:ManuelHandleErrCode(res)
      elseif res and res.result == Err.ChatForbiddenByCreditCheck then
        LuaGlobalEvents.evtServerShowCreditTip:Invoke(Server.FriendServer.EXinyongType.ChatLimit)
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if res.rm_speech_playerid_list and not table.isempty(res.rm_speech_playerid_list) then
        self:WorldChatRemoveSpeech(res.rm_speech_playerid_list, self._worldMsgIndex)
      end
      if canRetCooling then
        self._commonChatCacheStruct:ClearWorldTimer()
      end
    end
    
    local req = pb.CSChatWorldSendTReq:New()
    req.worldchat_room_id = self._roomId
    req.key = self._roomKey
    req.content = content
    req.read_msg_index = self._worldMsgIndex
    req:Request(OnCSChatWorldSendTRes, {bShowErrTip = false})
    self._lastReqWorldTime = os.time()
  end

  if self._roomId == 0 then
    self:ReqWorldRoomId(f)
  else
    f()
  end
end

-- Original source @FrontEndChatServer.lua, lines 1480-1582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ChatCollegeSend]
FrontEndChatServer.ChatCollegeSend = function(self, text, emojiList, chatMsgType, voice_key, duration, translated_text)
  if self:CollegeSendLimited() then
    return
  end
  self._commonChatCacheStruct:EnterWorldTalkCool()

  local function f()
    local content = {
      timestamp = os.time(),
      msg_type = chatMsgType or ChatMsgType.Str,
      text = text,
      emoji_list = emojiList,
      sender_id = Server.AccountServer:GetPlayerId(),
      voice_data = chatMsgType == ChatMsgType.Voice and {
        voice_key = voice_key or "",
        duration = duration or 0,
        translated_text = translated_text or ""
      } or {}
    }
    
    local function OnCSChatCollegeSendTRes(res)
      local canRetCooling = true
      if res and res.result == 0 or res.result == Err.ChatForbidden and res.forbid_info.forbid_type & ChatForbidType.ChatSilent ~= 0 then
        local function filterCollegeMsgListByPlatformPrivilegeCallback(res)
          if not table.isempty(res.msg_list) then
            res.msg_list = self:FilterMsgList(res.msg_list, EFilterType.BlackList)
            
            self:AppendCollegeChatList(res.msg_list)
            local chatInfo = res.msg_list[#res.msg_list]
            if IsHD() then
              self:AddCollegeNewChat2NewestChat(res.msg_list)
            else
              self:AddCollegeNewChat2NewestChat(chatInfo)
            end
            self:AddNewToAtList(ChatChannelType.CollegeChat, res.msg_list)
            self.Events.evtFetchCollegeMsgSucceed:Invoke(self.EChatMsgUpdateType.Add, self:GetCollegeChatList(), #res.msg_list)
          end
          self.Events.evtUpdateCollegeInterval:Invoke(res.load_msg_interval)
          if res.new_room_id ~= 0 then
            if self._collegeRoomId ~= res.new_room_id then
              logerror(string.format("horis ChatModule: college roomId change from %d to %d", self._collegeRoomId, res.new_room_id))
            end
            self._collegeRoomId = res.new_room_id
            self._collegeRoomKey = res.new_room_key
          end
          canRetCooling = false
        end
        
        if IsPS5Family() or IsXboxSeries() then
          self:FilterWorldMsgListByPlatformPrivilege(res, filterCollegeMsgListByPlatformPrivilegeCallback)
        else
          filterCollegeMsgListByPlatformPrivilegeCallback(res)
        end
      elseif res and res.result == Err.ChatForbidden then
        local free_time = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(res.forbid_info.free_time)
        if content.msg_type == ChatMsgType.Voice then
          local tip = string.format(ServerTipCode.ChatForbidVoice, free_time)
          LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
        else
          local tip = string.format(ServerTipCode.ChatForbidMsg, free_time)
          LuaGlobalEvents.evtServerShowTip:Invoke(tip, 5)
        end
      elseif res and res.result == Err.ChatWorldInvaildRoomID then
        self._collegeRoomId = 0
        self:ReqCollegeRoomId()
        self.Events.evtCollegeChatRoomIdInvalid:Invoke()
        Facade.ProtoManager:ManuelHandleErrCode(res)
      elseif res and res.result == Err.ChatForbiddenByCreditCheck then
        LuaGlobalEvents.evtServerShowCreditTip:Invoke(Server.FriendServer.EXinyongType.ChatLimit)
      else
        Facade.ProtoManager:ManuelHandleErrCode(res)
      end
      if res.rm_speech_playerid_list and not table.isempty(res.rm_speech_playerid_list) then
        self:WorldChatRemoveSpeech(res.rm_speech_playerid_list, self._collegeMsgIndex)
      end
      if canRetCooling then
        self._commonChatCacheStruct:ClearWorldTimer()
      end
    end
    
    local req = pb.CSChatWorldSendTReq:New()
    req.worldchat_room_id = self._collegeRoomId
    req.key = self._collegeRoomKey
    req.content = content
    req.read_msg_index = self._collegeMsgIndex
    req:Request(OnCSChatCollegeSendTRes, {bShowErrTip = false})
    self._lastReqCollegeTime = os.time()
  end

  if self._collegeRoomId == 0 then
    self:ReqCollegeRoomId(f)
  else
    f()
  end
end

-- Original source @FrontEndChatServer.lua, lines 1584-1595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:FilterMsgList]
FrontEndChatServer.FilterMsgList = function(self, InMsgList, FilterType)
  if FilterType == EFilterType.BlackList then
    local FilterList = {}
    for _, msg in pairs(InMsgList) do
      if not Server.FriendServer:CheckIsBlack(msg.sender.player_id) then
        table.insert(FilterList, msg)
      end
    end
    return FilterList
  end
  return InMsgList
end

-- Original source @FrontEndChatServer.lua, lines 1597-1601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:TriggerOpenChatWorldUI]
FrontEndChatServer.TriggerOpenChatWorldUI = function(self)
  local chatList = self:GetWorldChatList()
  self.Events.evtFetchWorldMsgSucceed:Invoke(self.EChatMsgUpdateType.Init, chatList, #chatList, true)
end

-- Original source @FrontEndChatServer.lua, lines 1603-1607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:TriggerOpenChatCollegeUI]
FrontEndChatServer.TriggerOpenChatCollegeUI = function(self)
  local chatList = self:GetCollegeChatList()
  self.Events.evtFetchCollegeMsgSucceed:Invoke(self.EChatMsgUpdateType.Init, chatList, #chatList, true)
end

-- Original source @FrontEndChatServer.lua, lines 1608-1610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetWorldChatList]
FrontEndChatServer.GetWorldChatList = function(self)
  return self._groupCacheStruct:GetWorldChatCacheByLimit()
end

-- Original source @FrontEndChatServer.lua, lines 1612-1614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetCollegeChatList]
FrontEndChatServer.GetCollegeChatList = function(self)
  return self._groupCacheStruct:GetWorldChatCacheByLimit(ChatChannelType.CollegeChat)
end

-- Original source @FrontEndChatServer.lua, lines 1616-1619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ResetWorldMsgIndex]
FrontEndChatServer.ResetWorldMsgIndex = function(self)
  self._worldMsgIndex = 0
end

-- Original source @FrontEndChatServer.lua, lines 1621-1624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ResetCollegeMsgIndex]
FrontEndChatServer.ResetCollegeMsgIndex = function(self)
  self._collegeMsgIndex = 0
end

-- Original source @FrontEndChatServer.lua, lines 1627-1654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ForceClearWorldAndCollegeChatCache]
FrontEndChatServer.ForceClearWorldAndCollegeChatCache = function(self)
  if IsHD() then
    return
  end
  logerror("ForceClearWorldAndCollegeChatCache")
  self._groupCacheStruct:ClearWorldAndCollegeData()
  self:ResetWorldMsgIndex()
  self:ResetCollegeMsgIndex()
  self._privateSummyStruct:ClearAtChatMsg(ChatChannelType.WorldChat)
  self._privateSummyStruct:ClearAtChatMsg(ChatChannelType.CollegeChat)
  self.Events.evtAtNumChange:Invoke()
  local newestChat = self:GetNewestChat()
  if newestChat and (newestChat.channel == ChatChannelType.WorldChat or newestChat.channel == ChatChannelType.CollegeChat) then
    self:AddNewestChat(self._commonChatCacheStruct:BuildEmptyNewChat(), true)
  end
  self.Events.evtForceClearWorldChatCache:Invoke()
end

-- Original source @FrontEndChatServer.lua, lines 1656-1696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AppendWorldChatList]
FrontEndChatServer.AppendWorldChatList = function(self, msg_list, insertedMsgList, otherChannel)
  if table.isempty(msg_list) then
    return
  end
  insertedMsgList = setdefault(insertedMsgList, nil)
  otherChannel = setdefault(otherChannel, nil)
  local channelValue = otherChannel == nil and ChatChannelType.WorldChat or otherChannel
  local chatList = self._groupCacheStruct:GetWorldChatCache(channelValue)

  local function AddNewMsg(msgValue)
    if msgValue.content.index == 0 then
      msgValue.content.index = otherChannel == ChatChannelType.CollegeChat and self._collegeMsgIndex or self._worldMsgIndex
    elseif otherChannel == ChatChannelType.CollegeChat then
      self._collegeMsgIndex = msgValue.content.index
    else
      self._worldMsgIndex = msgValue.content.index
    end
    table.insert(chatList, msgValue)
  end

  if table.isempty(chatList) then
    for _, groupChatMsg in ipairs(msg_list) do
      AddNewMsg(groupChatMsg)
      if insertedMsgList then
        table.insert(insertedMsgList, groupChatMsg)
      end
    end
  else
    for _, groupChatMsg in ipairs(msg_list) do
      if chatList[#chatList].content.timestamp < groupChatMsg.content.timestamp or chatList[#chatList].content.index < groupChatMsg.content.index then
        AddNewMsg(groupChatMsg)
        if insertedMsgList then
          table.insert(insertedMsgList, groupChatMsg)
        end
      end
    end
  end
end

-- Original source @FrontEndChatServer.lua, lines 1698-1701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AppendCollegeChatList]
FrontEndChatServer.AppendCollegeChatList = function(self, msg_list, insertedMsgList)
  insertedMsgList = setdefault(insertedMsgList, nil)
  self:AppendWorldChatList(msg_list, insertedMsgList, ChatChannelType.CollegeChat)
end

-- Original source @FrontEndChatServer.lua, lines 1708-1716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SetChatChanelEnable]
FrontEndChatServer.SetChatChanelEnable = function(self, bEnable)
  if not IsHD() then
    return
  end
  if self._commonChatCacheStruct then
    self._commonChatCacheStruct:SetChatChanelEnable(bEnable)
  end
end

-- Original source @FrontEndChatServer.lua, lines 1718-1726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:SetCurSelectedChannel_PC]
FrontEndChatServer.SetCurSelectedChannel_PC = function(self, channel)
  if not IsHD() then
    return
  end
  if self._commonChatCacheStruct then
    self._commonChatCacheStruct:SetCurSelectedChannel_PC(channel)
  end
end

-- Original source @FrontEndChatServer.lua, lines 1728-1738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ShouldResetLastPrivateUnread]
FrontEndChatServer.ShouldResetLastPrivateUnread = function(self, curPlayer, playerId)
  if IsHD() and self._commonChatCacheStruct:GetCurSelectedChannel_PC() == ChatChannelType.PrivateChatFriend and self._commonChatCacheStruct:GetChatChanelEnable() then
    return true
  end
  if not IsHD() and curPlayer and curPlayer.player_id == playerId then
    return true
  end
  return false
end

-- Original source @FrontEndChatServer.lua, lines 1741-1909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:_OnCSChatMsgNtf]
FrontEndChatServer.OnCSChatMsgNtf = function(self, ntf)
  local selfPlayerId = Server.AccountServer:GetPlayerId()
  loginfo("收到新消息！！！")
  if IsConsole() and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    loginfo("局内收到新消息！！！")
  end
  if IsConsole() and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game and ClientComminicateSetting.bOpenTextChatInGame == false then
    return
  end

  local function handleCSChatMsgNtf()
    for _, chatInfo in ipairs(ntf.private_chat_sumys) do
      local playerId = chatInfo.player_info.player_id
      local channel = chatInfo.is_friend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
      if playerId ~= selfPlayerId then
        if playerId ~= Server.AccountServer:GetPlayerId() then
          self.Events.evtReceivePlayerInfoFromChat:Invoke(chatInfo.player_info)
        end
        if IsHD() then
          self._privateChatStruct:AppendMsgForSingleCache_PC(channel, playerId, chatInfo.latest_msg)
          self.Events.evtReceiveNewChatPrivate:Invoke(playerId, chatInfo.latest_msg, chatInfo.player_info)
        elseif self._privateChatStruct:GetSingleChatCache(channel, playerId) then
          self._privateChatStruct:AppendMsgForSingleCache(channel, playerId, chatInfo.latest_msg)
          self.Events.evtReceiveNewChatPrivate:Invoke(playerId, chatInfo.latest_msg)
        end
      end
      self._privateSummyStruct:AddPrivateLatestData(channel, playerId, chatInfo)
      self:TopPlayer(playerId)
      local curPlayer = self._chatPlayerInfo
      if self:ShouldResetLastPrivateUnread(curPlayer, playerId) then
        self._privateSummyStruct:ResetLatestUnreadById(channel, playerId)
      else
        self._privateSummyStruct:AdjustUnreadNumByChannel(channel, 1)
        if self._commonChatCacheStruct then
          local curChannel = self._commonChatCacheStruct:GetCurSelectedChannel_PC()
          if curChannel == ChatChannelType.MultiChat then
            self:ResetUnredChat()
          end
        end
        self.Events.evtPrivateUnreadNumChange:Invoke()
      end
    end
    for _, chatInfo in ipairs(ntf.group_chat_sumys) do
      if self._groupCacheStruct:AddGroupCacheByChannel(chatInfo.channel_type, chatInfo.latest_msg) then
        self.Events.evtReceiveNewChatGroup:Invoke(ChatChannelType.TeamChat, chatInfo.latest_msg)
      end
      if chatInfo.channel_type == ChatChannelType.TeamChat then
        self._privateSummyStruct:AddTeamLatestData(chatInfo.latest_msg.content)
        if self._bCountTeamUnreadNum then
          self._privateSummyStruct:AdjustUnreadNumByChannel(ChatChannelType.TeamChat, 1)
          self.Events.evtTeamUnreadNumChange:Invoke()
        end
      end
    end
    self:AddNewToAtList(ChatChannelType.WorldChat, ntf.group_chat_sumys)
    local newestChat = {}
    for _, chatInfo in ipairs(ntf.private_chat_sumys) do
      local channel = chatInfo.is_friend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
      if table.isempty(newestChat) then
        newestChat.channel = channel
        newestChat.sender = chatInfo.player_info
        newestChat.content = chatInfo.latest_msg
      elseif newestChat.content.timestamp < chatInfo.latest_msg.timestamp then
        newestChat.channel = channel
        newestChat.sender = chatInfo.player_info
        newestChat.content = chatInfo.latest_msg
      end
    end
    for _, chatInfo in ipairs(ntf.group_chat_sumys) do
      if table.isempty(newestChat) then
        newestChat.channel = chatInfo.channel_type
        newestChat.sender = chatInfo.latest_msg.sender
        newestChat.content = chatInfo.latest_msg.content
      elseif newestChat.content.timestamp < chatInfo.latest_msg.content.timestamp then
        newestChat.channel = chatInfo.channel_type
        newestChat.sender = chatInfo.latest_msg.sender
        newestChat.content = chatInfo.latest_msg.content
      end
    end
    if not table.isempty(newestChat) then
      self:AddNewestChat(newestChat)
    end
  end

  if IsConsole() then
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      return
    end
    
    local function Co_FilterChatSummary()
      loginfo("FrontEndChatServer:Co_FilterChatSummary filter chat summary")
      local privateChatSumys = {}
      local groupChatSumys = {}
      local playerChatPermissionCache = {}
      for _, privateChatInfo in ipairs(ntf.private_chat_sumys) do
        if privateChatInfo ~= nil and privateChatInfo.player_info ~= nil and privateChatInfo.player_info.player_id ~= nil then
          playerChatPermissionCache[privateChatInfo.player_info.player_id] = true
        end
      end
      for _, groupChatInfo in ipairs(ntf.group_chat_sumys) do
        if groupChatInfo ~= nil and groupChatInfo.latest_msg ~= nil and groupChatInfo.latest_msg.sender ~= nil and groupChatInfo.latest_msg.sender.player_id ~= nil then
          playerChatPermissionCache[groupChatInfo.latest_msg.sender.player_id] = true
        end
      end
      local openIdsToCheck = {}
      for openId, _ in pairs(playerChatPermissionCache) do
        table.insert(openIdsToCheck, openId)
      end
      loginfo("FrontEndChatServer:Co_FilterChatSummary openIdsToCheck:", table.dump(openIdsToCheck))
      playerChatPermissionCache = co_yield(CoAsynCallback(Server.PlatformPrivilegeServer.CheckMultiUserCommunicationPermissions, Server.PlatformPrivilegeServer, EPlatformUserPermissionType.CommunicateUsingText, false, openIdsToCheck))
      loginfo("FrontEndChatServer:Co_FilterChatSummary playerChatPermissionCache:", table.dump(playerChatPermissionCache))
      for _, privateChatInfo in ipairs(ntf.private_chat_sumys) do
        if privateChatInfo ~= nil and privateChatInfo.player_info ~= nil and privateChatInfo.player_info.player_id ~= nil then
          local isAllowed = playerChatPermissionCache[privateChatInfo.player_info.player_id]
          if isAllowed then
            table.insert(privateChatSumys, privateChatInfo)
          else
            logerror("FrontEndChatServer:Co_FilterChatSummary private chat sumy not allowed", privateChatInfo.player_info.player_id)
          end
        end
      end
      for _, groupChatInfo in ipairs(ntf.group_chat_sumys) do
        if groupChatInfo ~= nil and groupChatInfo.latest_msg ~= nil and groupChatInfo.latest_msg.sender ~= nil and groupChatInfo.latest_msg.sender.player_id ~= nil then
          local isAllowed = playerChatPermissionCache[groupChatInfo.latest_msg.sender.player_id]
          if isAllowed then
            table.insert(groupChatSumys, groupChatInfo)
          else
            logerror("FrontEndChatServer:Co_FilterChatSummary group chat sumy not allowed", groupChatInfo.latest_msg.sender.player_id)
          end
        end
      end
      ntf.private_chat_sumys = privateChatSumys
      ntf.group_chat_sumys = groupChatSumys
      handleCSChatMsgNtf()
    end
    
    self._CoTaskManager:StartCoroutine(Co_FilterChatSummary)
  else
    handleCSChatMsgNtf()
  end
end

-- Original source @FrontEndChatServer.lua, lines 1912-1914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetLastestChatTime]
FrontEndChatServer.GetLastestChatTime = function(self, playerId, bFriend)
  return self._privateSummyStruct:GetLastestChatTime(playerId, bFriend)
end

-- Original source @FrontEndChatServer.lua, lines 1917-1919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetPrivateChatSummary]
FrontEndChatServer.GetPrivateChatSummary = function(self, playerId, bFriend)
  return self._privateSummyStruct:GetPrivateChatSummary(playerId, bFriend)
end

-- Original source @FrontEndChatServer.lua, lines 1922-1924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetNewestChat]
FrontEndChatServer.GetNewestChat = function(self)
  return self._commonChatCacheStruct:GetNewestChat()
end

-- Original source @FrontEndChatServer.lua, lines 1927-1929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetChatHistory]
FrontEndChatServer.GetChatHistory = function(self)
  return self._commonChatCacheStruct:GetChatHistory()
end

-- Original source @FrontEndChatServer.lua, lines 1933-1952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqTSSPlayerQueryScnLimitReq]
FrontEndChatServer.ReqTSSPlayerQueryScnLimitReq = function(self, outCallback)
  local function OnCSTSSPlayerQueryScnLimitRes(res)
    local callbackResult = false
    
    if res and res.result == Err.TSSScnLimitQueryFail then
      callbackResult = false
    else
      callbackResult = true
    end
    if outCallback then
      outCallback(callbackResult)
    end
  end

  local req = pb.CSTSSPlayerQueryScnLimitReq:New()
  req.player_id = Server.AccountServer:GetPlayerId()
  req.credit_scn_type = EnumTSSCreditScnLimitType.Chat
  req:Request(OnCSTSSPlayerQueryScnLimitRes, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 1958-1971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqPlayerMilitaryTag]
FrontEndChatServer.ReqPlayerMilitaryTag = function(self, outCallback, playerId)
  local function OnCSGetMilitaryTag(res)
    if res and res.result == 0 then
      local playerInfo = res.info
      
      if outCallback and playerInfo then
        outCallback(playerInfo.military_tag)
      end
    end
  end

  local req = pb.CSPlayerGetBasicInfoReq:New()
  req.player_id = playerId or Server.AccountServer:GetPlayerId()
  req:Request(OnCSGetMilitaryTag, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 1978-1996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:CanTriggerFirstRewardGet]
FrontEndChatServer.CanTriggerFirstRewardGet = function(self, outCallback, rewardId)
  local function OnCSShareRewardTakeStatus(res)
    if res and res.result == 0 then
      if not res.left_take_cnt then
        return
      end
      local canGet = 0 < res.left_take_cnt
      if outCallback then
        outCallback(canGet)
      end
    end
  end

  local req = pb.CSShareRewardTakeStatusReq:New()
  req.share_reward_id = rewardId
  logerror("FrontEndChatServer:CanTriggerFirstRewardGet", req)
  req:Request(OnCSShareRewardTakeStatus, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 1999-2019.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqGetFirstShareReward]
FrontEndChatServer.ReqGetFirstShareReward = function(self, outCallback, rewardId)
  local function OnCSShareRewardTakeRes(res)
    if res and res.result == 0 and outCallback and res.reward_list then
      outCallback(res.reward_list)
    end
  end

  local req = pb.CSShareRewardTakeReq:New()
  req.share_reward_id = rewardId
  logerror("FrontEndChatServer:ReqGetFirstShareReward", req)
  req:Request(OnCSShareRewardTakeRes, {bShowErrTip = false})
end

-- Original source @FrontEndChatServer.lua, lines 2022-2039.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ReqReportShareLog]
FrontEndChatServer.ReqReportShareLog = function(self, shareTypeId, buttonType, extraInfo)
  if extraInfo then
    extraInfo = tostring(extraInfo)
  else
    extraInfo = ""
  end

  local function OnClientShareReportRes(res)
    local a = 1
  end

  local req = pb.CSClientShareReportNtf:New()
  req.share_type_id = shareTypeId
  req.button_type = buttonType
  req.extra_info = extraInfo
  req:Request(OnClientShareReportRes, {bShowErrTip = false, iDefaultSendNum = 0})
end

-- Original source @FrontEndChatServer.lua, lines 2046-2077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AddNewToAtList]
FrontEndChatServer.AddNewToAtList = function(self, channel, newList)
  local hasNewAt = false
  for _, new in ipairs(newList) do
    local chatMsg
    if new.channel_type then
      channel = new.channel_type
      chatMsg = new.latest_msg
    else
      chatMsg = new
    end
    if chatMsg then
      local bAted = false
      string.gsub(chatMsg.content.text, "<Chat_At2>%[@.-%]</>", function(word)
        local nick = string.sub(word, 13, string.len(word) - 4)
        if nick == Server.RoleInfoServer.nickName then
          bAted = true
        end
      end)
      if bAted then
        do
          local index = self:FindIndexInChannel(channel, chatMsg)
          chatMsg.index = index
          self._privateSummyStruct:InsertMsgByChannel(channel, chatMsg)
          hasNewAt = true
        end
      end
    end
  end
  if hasNewAt then
    local atMsg = self._privateSummyStruct:GetMsgByChannel(channel)
    self.Events.evtReceiveNewAt:Invoke(channel, atMsg)
    self.Events.evtAtNumChange:Invoke()
  end
end

-- Original source @FrontEndChatServer.lua, lines 2079-2081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:FindIndexInChannel]
FrontEndChatServer.FindIndexInChannel = function(self, channel, chatMsg)
  return self._groupCacheStruct:FindIndexInChannel(channel, chatMsg)
end

-- Original source @FrontEndChatServer.lua, lines 2083-2085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetAtChatMsgByChannel]
FrontEndChatServer.GetAtChatMsgByChannel = function(self, channel)
  return self._privateSummyStruct:GetMsgByChannel(channel)
end

-- Original source @FrontEndChatServer.lua, lines 2087-2091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:RemoveFirstAt]
FrontEndChatServer.RemoveFirstAt = function(self, channel)
  if self._privateSummyStruct:RemoveFirstAt(channel) then
    self.Events.evtAtNumChange:Invoke()
  end
end

-- Original source @FrontEndChatServer.lua, lines 2093-2095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:GetAtNumByChannel]
FrontEndChatServer.GetAtNumByChannel = function(self, channel)
  return self._privateSummyStruct:GetAtNumByChannel(channel)
end

-- Original source @FrontEndChatServer.lua, lines 2097-2100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ClearAtChatMsg]
FrontEndChatServer.ClearAtChatMsg = function(self, channel)
  self._privateSummyStruct:ClearAtChatMsg(channel)
  self.Events.evtAtNumChange:Invoke()
end

-- Original source @FrontEndChatServer.lua, lines 2102-2104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:HasNewAtChatMsg]
FrontEndChatServer.HasNewAtChatMsg = function(self)
  return self._privateSummyStruct:HasNewAtChatMsg()
end

-- Original source @FrontEndChatServer.lua, lines 2108-2112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:AddNewestChat]
FrontEndChatServer.AddNewestChat = function(self, chatInfo, bReset)
  bReset = setdefault(bReset, false)
  self._commonChatCacheStruct:AddNewestChat(chatInfo)
  self.Events.evtReceiveNewChat:Invoke(bReset)
end

-- Original source @FrontEndChatServer.lua, lines 2115-2119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ForbiddenStrangerChat]
FrontEndChatServer.ForbiddenStrangerChat = function(self, forbidden)
  local req = pb.CSChatStrangerChatSwitchReq:New()
  req.is_ban_stranger_chat = forbidden
  req:Request()
end

-- Original source @FrontEndChatServer.lua, lines 2121-2125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:OnDestroyServer]
FrontEndChatServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self._commonChatCacheStruct:Destroy()
  self._CoTaskManager:StopAllCoroutines()
end

-- Original source @FrontEndChatServer.lua, lines 2128-2137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:ResolveForbidInfo]
FrontEndChatServer.ResolveForbidInfo = function(self, ForbidInfo)
  local forbid_type = {
    NotForbid = ForbidInfo.forbid_type == 0,
    Silent = ForbidInfo.forbid_type & ChatForbidType.ChatSilent,
    ForbidMsg = ForbidInfo.forbid_type & ChatForbidType.ChatForbidMsg,
    ForbidVoice = ForbidInfo.forbid_type & ChatForbidType.ChatForbidVoice
  }
  ForbidInfo.forbid_type = forbid_type
  return ForbidInfo
end

-- Original source @FrontEndChatServer.lua, lines 2140-2188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:_OnCSChatRemoveSpeechNtf]
FrontEndChatServer.OnCSChatRemoveSpeechNtf = function(self, ntf)
  local function OnClearAndReqChatList(channelValue, IdValue, isFriend)
    if self._privateChatStruct:ResetSingleChatCache(channelValue, IdValue) then
      self:ReqPrivateChannelChatList(IdValue, nil, isFriend)
    end
  end

  local function OnBatchClearAndReqChatList(channelValue, isFriend)
    for Id, _ in pairs(self._privateChatStruct:GetChannelChatCache(channelValue)) do
      if self._privateChatStruct:ResetSingleChatCache(channelValue, Id) then
        self:ReqPrivateChannelChatList(Id, nil, isFriend)
      end
    end
  end

  for _, playerId in pairs(ntf.player_id_list) do
    if playerId == Server.AccountServer:GetPlayerId() then
      local channel = ChatChannelType.PrivateChatFriend
      OnBatchClearAndReqChatList(channel, true)
      channel = ChatChannelType.PrivateChatStanger
      OnBatchClearAndReqChatList(channel, false)
    else
      local channel = ChatChannelType.PrivateChatFriend
      OnClearAndReqChatList(channel, true)
      channel = ChatChannelType.PrivateChatStanger
      OnClearAndReqChatList(channel, false)
    end
    self._groupCacheStruct:ResetTeamCache()
    self:ReqTeamChannelChatList()
    self._privateSummyStruct:ResetAllLatestData()
    if self._commonChatCacheStruct:CanRemoveNewChatPrivateAndTeam(playerId) then
      self:AddNewestChat(self._commonChatCacheStruct:BuildEmptyNewChat(), true)
    end
    self._privateSummyStruct:RemoveTeamAtMsgById(playerId)
  end
  self:ReqAllChannelMsgSumy()
  self.Events.evtChatRemoveSpeech:Invoke(ntf.player_id_list)
end

-- Original source @FrontEndChatServer.lua, lines 2191-2218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FrontEndChatServer][string:WorldChatRemoveSpeech]
FrontEndChatServer.WorldChatRemoveSpeech = function(self, playerIdList, msgIndex)
  local bNeedUpdate = false
  for _, playerId in pairs(playerIdList) do
    if not self._worldRemoveSpeechList[playerId] or msgIndex > self._worldRemoveSpeechList[playerId] then
      if self._groupCacheStruct:RemoveWorldCacheById(playerId) then
        self.Events.evtFetchWorldMsgSucceed:Invoke(self.EChatMsgUpdateType.Remove, self:GetWorldChatList(), 1)
      end
      if self._commonChatCacheStruct:CanRemoveNewChatWorld(playerId) then
        self:AddNewestChat(self._commonChatCacheStruct:BuildEmptyNewChat(), true)
      end
      self._privateSummyStruct:RemoveWorldAtMsgById(playerId)
      bNeedUpdate = true
      self._worldRemoveSpeechList[playerId] = msgIndex
    end
  end
  if bNeedUpdate then
    self._privateSummyStruct:ResetWorldUnreadData()
    self.Events.evtWorldUnreadNumChange:Invoke()
    self.Events.evtWorldChatRemoveSpeech:Invoke()
  end
end

return FrontEndChatServer
