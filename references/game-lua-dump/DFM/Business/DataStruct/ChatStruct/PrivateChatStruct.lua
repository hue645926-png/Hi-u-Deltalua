-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ChatStruct.PrivateChatStruct
-- Debug source: @PrivateChatStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ChatStruct/PrivateChatStruct.lua
-- Native chunk: module_bytecode/000015_PrivateChatStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local PrivateChatStruct = class("PrivateChatStruct", LuaObject)

function PrivateChatStruct:Ctor()
  self._privateChatCache = {
    [ChatChannelType.PrivateChatFriend] = {},
    [ChatChannelType.PrivateChatStanger] = {}
  }
end

function PrivateChatStruct:ClearAllChatCacheData()
  self._privateChatCache = {
    [ChatChannelType.PrivateChatFriend] = {},
    [ChatChannelType.PrivateChatStanger] = {}
  }
end

function PrivateChatStruct:OnCSChatPrivateLoadReq(channel, playerId, curIndex, msgList)
  if curIndex ~= nil and 0 < curIndex then
    self:AppendMsgListForSingleCache(channel, playerId, msgList)
  else
    self:AddNewChatCache(channel, playerId, msgList)
  end
end

function PrivateChatStruct:AddNewChatCache(channel, playerId, msgList)
  self._privateChatCache[channel][playerId] = msgList
end

function PrivateChatStruct:AppendMsgListForSingleCache(channel, playerId, msgList)
  for _, value in ipairs(msgList) do
    self:AppendMsgForSingleCache(channel, playerId, value)
  end
end

function PrivateChatStruct:AppendMsgForSingleCache(channel, playerId, msg)
  if not (channel and playerId) or not msg then
    return
  end
  if not self._privateChatCache[channel][playerId] then
    self._privateChatCache[channel][playerId] = {}
  end
  table.insert(self._privateChatCache[channel][playerId], msg)
end

function PrivateChatStruct:AppendMsgForSingleCache_PC(channel, playerId, msg)
  if not self._privateChatCache[channel][playerId] then
    self._privateChatCache[channel][playerId] = {}
  end
  table.insert(self._privateChatCache[channel][playerId], msg)
end

function PrivateChatStruct:ResetSingleChatCache(channel, playerId)
  local isExist = false
  if self._privateChatCache[channel][playerId] then
    self._privateChatCache[channel][playerId] = nil
    isExist = true
  end
  return isExist
end

function PrivateChatStruct:CacheOfflinePrivateMsg_PC(unreadMsgList)
  if not IsHD() then
    return false, nil
  end
  if not unreadMsgList or #unreadMsgList <= 0 then
    return false, nil
  end
  local createdUnreadMsgList = {}
  for _, chatInfo in ipairs(unreadMsgList) do
    local channel = Server.FriendServer:CheckIsFriend(chatInfo.sender.player_id) and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
    if chatInfo.sender.player_id ~= Server.AccountServer:GetPlayerId() then
      self:AppendMsgForSingleCache(channel, chatInfo.sender.player_id, chatInfo.content)
      table.insert(createdUnreadMsgList, chatInfo)
    end
  end
  return true, createdUnreadMsgList
end

function PrivateChatStruct:GetSingleChatCache(channel, playerId)
  return self._privateChatCache[channel][playerId]
end

function PrivateChatStruct:GetSingleLatestChatCacheFiltered(channel, playerId)
  local chatCache = self:GetSingleChatCache(channel, playerId)
  for i = #chatCache, 1, -1 do
    local curCache = chatCache[i]
    if curCache and curCache.index and curCache.index ~= 0 then
      return curCache.index
    end
  end
  return nil
end

function PrivateChatStruct:GetChannelChatCache(channel)
  return self._privateChatCache[channel]
end

function PrivateChatStruct:ClearAllData()
  self:ClearAllChatCacheData()
end

return PrivateChatStruct
