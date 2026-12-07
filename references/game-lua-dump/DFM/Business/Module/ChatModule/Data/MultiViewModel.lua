-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Data.MultiViewModel
-- Debug sources: @MultiViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MultiViewModel = {}

-- Original source @MultiViewModel.lua, lines 11-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:Ctor]
MultiViewModel.Ctor = function(self)
  self._mHasInit = false
  self._chatList = {}
  self._mWorldCacheInit = false
  self._mTriggerWorldFirstCache = false
  self._mCollegeCacheInit = false
  self._mTriggerCollegeFirstCache = false
  self._mPrivateCacheInit = false
  self._mTeamCacheInit = false
  self.mHasRecruitList = false
  self.mMaxMsgNum = 200
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtFetchWorldMsgSucceed, self.OnEvtFetchWorldMsgSucceed, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtFetchCollegeMsgSucceed, self.OnEvtFetchCollegeMsgSucceed, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtPrivatePCFirstGetSucceed, self.OnPrivateMsgFirstGetSucceed, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewChatPrivate, self.AppendNewMsgForCache, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtFetchTeamMsgSucceed, self.OnFetchTeamMsgSucceed, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewChatGroup, self.OnReceiveNewChatGroup, self)
end

-- Original source @MultiViewModel.lua, lines 34-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:IsDuplicateChannelMsg]
MultiViewModel.IsDuplicateChannelMsg = function(self, newMsg, targetChannel, compareMsgList, ignoreChannelCheck)
  if not (newMsg and newMsg.content) or not targetChannel then
    return false
  end
  local msgListToCompare = compareMsgList or self._chatList
  if table.isempty(msgListToCompare) then
    return false
  end
  local newContent = newMsg.content
  local newTimestamp = newContent.timestamp
  local newText = newContent.text
  local newSenderId = newMsg.sender and newMsg.sender.player_id

  local function IsSameChannelDuplicateByFallback(cacheMsg, cacheContent)
    local cacheSenderId = cacheMsg.sender and cacheMsg.sender.player_id
    local isSameTimestamp = cacheContent.timestamp == newTimestamp
    local isSameSender = cacheSenderId == newSenderId
    local isSameText = cacheContent.text == newText
    return isSameTimestamp and isSameSender and isSameText
  end

  for i = #msgListToCompare, 1, -1 do
    local cacheMsg = msgListToCompare[i]
    local cacheContent = cacheMsg and cacheMsg.content
    if cacheContent ~= nil then
      local isSameChannel = cacheMsg.custom_chat_channel == targetChannel
      if (ignoreChannelCheck or isSameChannel) and IsSameChannelDuplicateByFallback(cacheMsg, cacheContent) then
        return true
      end
    end
  end
  return false
end

-- Original source @MultiViewModel.lua, lines 77-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:TriggerRecruitListen]
MultiViewModel.TriggerRecruitListen = function(self)
  if not Module.Recruit.Config or self.mHasRecruitList then
    return
  end
  self.mHasRecruitList = true
  self:AddLuaEvent(Module.Recruit.Config.Events.evtOnLoadMiniChatRecruitments, self.OnLoadMiniChatRecruitments, self)
end

-- Original source @MultiViewModel.lua, lines 86-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:OnEvtFetchWorldMsgSucceed]
MultiViewModel.OnEvtFetchWorldMsgSucceed = function(self, msgUpdateType, msgList, num, slow)
  if msgUpdateType == Server.FrontEndChatServer.EChatMsgUpdateType.Init then
    self._mTriggerWorldFirstCache = true
    if self._mWorldCacheInit then
      return
    end
    self._mWorldCacheInit = true
  end
  if table.isempty(msgList) then
    return
  end

  local function InsertNewData(newMsgList)
    for _, value in ipairs(newMsgList) do
      value.custom_chat_channel = ChatChannelType.WorldChat
      table.insert(self._chatList, value)
    end
  end

  if not self._mTriggerWorldFirstCache then
    return
  end
  local targetMsgList = self:GetCorrectMsgData(msgList, num, ChatChannelType.WorldChat)
  InsertNewData(targetMsgList)
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtReceiveNewMsgInMulti:Invoke(ChatChannelType.WorldChat, #targetMsgList, slow)
end

-- Original source @MultiViewModel.lua, lines 120-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:OnEvtFetchCollegeMsgSucceed]
MultiViewModel.OnEvtFetchCollegeMsgSucceed = function(self, msgUpdateType, msgList, num, slow)
  if msgUpdateType == Server.FrontEndChatServer.EChatMsgUpdateType.Init then
    self._mTriggerCollegeFirstCache = true
    if self._mCollegeCacheInit then
      return
    end
    self._mCollegeCacheInit = true
  end
  if table.isempty(msgList) then
    return
  end

  local function InsertNewData(newMsgList)
    for _, value in ipairs(newMsgList) do
      value.custom_chat_channel = ChatChannelType.CollegeChat
      table.insert(self._chatList, value)
    end
  end

  if not self._mTriggerCollegeFirstCache then
    return
  end
  local targetMsgList = self:GetCorrectMsgData(msgList, num, ChatChannelType.CollegeChat)
  InsertNewData(targetMsgList)
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtReceiveNewMsgInMulti:Invoke(ChatChannelType.CollegeChat, #targetMsgList, slow)
end

-- Original source @MultiViewModel.lua, lines 154-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:OnPrivateMsgFirstGetSucceed]
MultiViewModel.OnPrivateMsgFirstGetSucceed = function(self, chatinfoList)
  if self._mPrivateCacheInit then
    return
  end
  self._mPrivateCacheInit = true
  if table.isempty(chatinfoList) then
    return
  end
  for _, value in ipairs(chatinfoList) do
    local msg = value.content
    msg.custom_chat_channel = ChatChannelType.PrivateChatFriend
    table.insert(self._chatList, msg)
    Module.Chat.Field.PrivateMsgViewModel:AddPrivateInfoCache_PC(value.sender.player_id, value.sender)
  end
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtPrivateMsgFirstGetMult:Invoke()
end

-- Original source @MultiViewModel.lua, lines 176-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:AppendNewMsgForCache]
MultiViewModel.AppendNewMsgForCache = function(self, playerId, newMsg)
  newMsg.custom_chat_channel = ChatChannelType.PrivateChatFriend
  table.insert(self._chatList, newMsg)
  Module.Chat.Field.PrivateMsgViewModel:AddPrivateInfoCache_PC(newMsg.sender_id, newMsg)
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtReceiveNewChatPrivateMult:Invoke(playerId)
end

-- Original source @MultiViewModel.lua, lines 185-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:OnFetchTeamMsgSucceed]
MultiViewModel.OnFetchTeamMsgSucceed = function(self, chatList)
  if self._mTeamCacheInit then
    return
  end
  self._mTeamCacheInit = true
  for _, value in ipairs(chatList) do
    value.custom_chat_channel = ChatChannelType.TeamChat
    table.insert(self._chatList, value)
  end
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtFetchTeamChatSucceedMult:Invoke()
end

-- Original source @MultiViewModel.lua, lines 199-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:OnReceiveNewChatGroup]
MultiViewModel.OnReceiveNewChatGroup = function(self, channel, newMsg)
  if channel ~= ChatChannelType.TeamChat then
    return
  end
  newMsg.custom_chat_channel = ChatChannelType.TeamChat
  table.insert(self._chatList, newMsg)
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtReceiveNewTeamChatMult:Invoke(channel)
end

-- Original source @MultiViewModel.lua, lines 210-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:OnLoadMiniChatRecruitments]
MultiViewModel.OnLoadMiniChatRecruitments = function(self, recruitmentList)
  if not IsHD() then
    return
  end
  for _, value in ipairs(recruitmentList) do
    value.custom_chat_channel = ChatChannelType.RecruitmentChat
    table.insert(self._chatList, value)
  end
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtMultMiniRecruitModelUpdate:Invoke()
end

-- Original source @MultiViewModel.lua, lines 224-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:OnChatShouldUpdateRecruitePC]
MultiViewModel.OnChatShouldUpdateRecruitePC = function(self)
  local targetData = ChatLogic.ExtractRightRecruitData(self._chatList)
  if targetData then
    self._chatList = targetData
  end
end

-- Original source @MultiViewModel.lua, lines 236-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:GetCorrectMsgData]
MultiViewModel.GetCorrectMsgData = function(self, originMsgList, targetNum, targetChannel)
  targetNum = math.max(0, math.min(targetNum, #originMsgList))
  local targetMsgList = {}
  local tableLen = #originMsgList
  for i = tableLen - targetNum + 1, tableLen do
    if 0 < i then
      local msg = originMsgList[i]
      local shouldInsert = true
      if targetChannel == ChatChannelType.WorldChat or targetChannel == ChatChannelType.CollegeChat then
        local duplicatedInCache = self:IsDuplicateChannelMsg(msg, targetChannel)
        shouldInsert = not duplicatedInCache
      end
      if shouldInsert then
        table.insert(targetMsgList, msg)
      end
    end
  end
  return targetMsgList
end

-- Original source @MultiViewModel.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:GetChatList]
MultiViewModel.GetChatList = function(self)
  return self._chatList
end

-- Original source @MultiViewModel.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.MultiViewModel][string:GetLatestMsg]
MultiViewModel.GetLatestMsg = function(self)
  return self._chatList[#self._chatList], #self._chatList
end

return MultiViewModel
