-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ChatStruct.PrivateSummyStruct
-- Debug source: @PrivateSummyStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ChatStruct/PrivateSummyStruct.lua
-- Native chunk: module_bytecode/000017_PrivateSummyStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local PrivateSummyStruct = class("PrivateSummyStruct", LuaObject)

function PrivateSummyStruct:Ctor()
  self._lastestChatCache = {
    [ChatChannelType.PrivateChatFriend] = {},
    [ChatChannelType.PrivateChatStanger] = {},
    [ChatChannelType.TeamChat] = nil
  }
  self._unReadNum = {
    [ChatChannelType.PrivateChatFriend] = 0,
    [ChatChannelType.PrivateChatStanger] = 0,
    [ChatChannelType.WorldChat] = 0,
    [ChatChannelType.TeamChat] = 0,
    [ChatChannelType.CollegeChat] = 0
  }
  self._atChatMsg = {
    [ChatChannelType.WorldChat] = {},
    [ChatChannelType.TeamChat] = {},
    [ChatChannelType.CollegeChat] = {}
  }
end

function PrivateSummyStruct:SynServerLatestData()
end

function PrivateSummyStruct:AddPrivateLatestData(channel, playerId, content)
  self._lastestChatCache[channel][playerId] = content
end

function PrivateSummyStruct:AddTeamLatestData(content)
  local channel = ChatChannelType.TeamChat
  self._lastestChatCache[channel] = content
end

function PrivateSummyStruct:ResetAllLatestData()
  self._lastestChatCache = {
    [ChatChannelType.PrivateChatFriend] = {},
    [ChatChannelType.PrivateChatStanger] = {},
    [ChatChannelType.TeamChat] = nil
  }
end

function PrivateSummyStruct:OnClickPrivateRead_PC()
  local channel = ChatChannelType.PrivateChatFriend
  for _, value in ipairs(self._lastestChatCache[channel]) do
    value.unread_msg_num = 0
  end
  channel = ChatChannelType.PrivateChatStanger
  for _, value in ipairs(self._lastestChatCache[channel]) do
    value.unread_msg_num = 0
  end
end

function PrivateSummyStruct:GetLatestDataByChannel(channel)
  return self._lastestChatCache[channel]
end

function PrivateSummyStruct:GetLatestDataById(channel, playerId)
  return self._lastestChatCache[channel][playerId]
end

function PrivateSummyStruct:GetLastestChatTime(playerId, bFriend)
  local channel = bFriend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
  if self._lastestChatCache[channel][playerId] then
    return self._lastestChatCache[channel][playerId].latest_msg.timestamp
  end
  return 0
end

function PrivateSummyStruct:GetPrivateChatSummary(playerId, bFriend)
  local channel = bFriend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
  if self._lastestChatCache[channel][playerId] then
    return self._lastestChatCache[channel][playerId]
  end
  return nil
end

function PrivateSummyStruct:GetPrivateUnreadTopPlayer()
  local playerInfo
  local timestamp = os.time() * 1000
  for _, info in pairs(self:GetLatestDataByChannel(ChatChannelType.PrivateChatFriend)) do
    if info.unread_msg_num > 0 and timestamp > info.latest_msg.timestamp then
      playerInfo = info.player_info
      timestamp = info.latest_msg.timestamp
    end
  end
  for _, info in pairs(self._lastestChatCache[ChatChannelType.PrivateChatStanger]) do
    if info.unread_msg_num > 0 and timestamp > info.latest_msg.timestamp then
      playerInfo = info.player_info
      timestamp = info.latest_msg.timestamp
    end
  end
  return playerInfo
end

function PrivateSummyStruct:ResetLatestUnreadById(channel, playerId)
  self._lastestChatCache[channel][playerId].unread_msg_num = 0
end

function PrivateSummyStruct:ResetPrivateUnreadData()
  self._unReadNum[ChatChannelType.PrivateChatFriend] = 0
  self._unReadNum[ChatChannelType.PrivateChatStanger] = 0
  self._unReadNum[ChatChannelType.TeamChat] = 0
end

function PrivateSummyStruct:ResetWorldUnreadData()
  self._unReadNum[ChatChannelType.WorldChat] = 0
end

function PrivateSummyStruct:SetUnreadByChannel(channel, value)
  self._unReadNum[channel] = value
end

function PrivateSummyStruct:AdjustUnreadNumByChannel(channel, value)
  self._unReadNum[channel] = self._unReadNum[channel] + value
end

function PrivateSummyStruct:GetUnreadNumByChannel(channel)
  return self._unReadNum[channel]
end

function PrivateSummyStruct:RemoveAllAtData()
  self._atChatMsg = {
    [ChatChannelType.WorldChat] = {},
    [ChatChannelType.TeamChat] = {},
    [ChatChannelType.CollegeChat] = {}
  }
end

function PrivateSummyStruct:RemoveWorldAtMsgById(playerId, otherChannel)
  otherChannel = setdefault(otherChannel, nil)
  local needInvokeEvent = false
  local channelValue = otherChannel == nil and ChatChannelType.WorldChat or otherChannel
  local chatList = self._atChatMsg[channelValue]
  if table.isempty(chatList) then
    return needInvokeEvent
  end
  local len = #chatList
  for i = len, 1, -1 do
    local groupChatMsg = chatList[i]
    if groupChatMsg.sender.player_id == playerId then
      table.remove(chatList, i)
      needInvokeEvent = true
    end
  end
  return needInvokeEvent
end

function PrivateSummyStruct:RemoveTeamAtMsgById(playerId)
  local chatList = self._atChatMsg[ChatChannelType.TeamChat]
  if table.isempty(chatList) then
    return
  end
  local len = #chatList
  for i = len, 1, -1 do
    local groupChatMsg = chatList[i]
    if groupChatMsg.sender.player_id == playerId then
      table.remove(chatList, i)
    end
  end
end

function PrivateSummyStruct:ClearAtChatMsg(channel)
  if channel then
    self._atChatMsg[channel] = {}
  else
    self._atChatMsg = {
      [ChatChannelType.WorldChat] = {},
      [ChatChannelType.TeamChat] = {},
      [ChatChannelType.CollegeChat] = {}
    }
  end
end

function PrivateSummyStruct:RemoveFirstAt(channel)
  local needInvokeEvent = false
  if not table.isempty(self._atChatMsg[channel]) then
    table.remove(self._atChatMsg[channel], 1)
    needInvokeEvent = true
  end
  return needInvokeEvent
end

function PrivateSummyStruct:InsertMsgByChannel(channel, msg)
  table.insert(self._atChatMsg[channel], 1, msg)
end

function PrivateSummyStruct:HasNewAtChatMsg()
  for _, atList in pairs(self._atChatMsg) do
    if not table.isempty(atList) then
      return true
    end
  end
  return false
end

function PrivateSummyStruct:GetMsgByChannel(channel)
  return self._atChatMsg[channel]
end

function PrivateSummyStruct:GetAtNumByChannel(channel)
  if not self._atChatMsg[channel] then
    return 0
  else
    return #self._atChatMsg[channel]
  end
end

function PrivateSummyStruct:ClearAllData()
  self:ResetAllLatestData()
  self:ResetPrivateUnreadData()
  self:ResetWorldUnreadData()
  self:RemoveAllAtData()
end

return PrivateSummyStruct
