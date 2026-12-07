-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ChatStruct.GroupCacheStruct
-- Debug source: @GroupCacheStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ChatStruct/GroupCacheStruct.lua
-- Native chunk: module_bytecode/000014_GroupCacheStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local GroupCacheStruct = class("GroupCacheStruct", LuaObject)

function GroupCacheStruct:Ctor()
  self._groupChatCache = {
    [ChatChannelType.WorldChat] = {},
    [ChatChannelType.CollegeChat] = {}
  }
end

function GroupCacheStruct:SetTeamChatCache(data)
  self._groupChatCache[ChatChannelType.TeamChat] = data or {}
end

function GroupCacheStruct:AddTeamChatCache(msg)
  if IsHD() and not self._groupChatCache[ChatChannelType.TeamChat] then
    self._groupChatCache[ChatChannelType.TeamChat] = {}
  end
  table.insert(self._groupChatCache[ChatChannelType.TeamChat], msg)
end

function GroupCacheStruct:GetTeamChatCache()
  return self._groupChatCache[ChatChannelType.TeamChat]
end

function GroupCacheStruct:ResetTeamCache()
  self._groupChatCache[ChatChannelType.TeamChat] = nil
end

function GroupCacheStruct:RemoveWorldCacheById(playerId, otherChannel)
  otherChannel = setdefault(otherChannel, nil)
  local needInvokeEvent = false
  local channelValue = otherChannel == nil and ChatChannelType.WorldChat or otherChannel
  local chatList = self._groupChatCache[channelValue]
  if not table.isempty(chatList) then
    local num = #chatList
    for i = num, 1, -1 do
      local groupChatMsg = chatList[i]
      if groupChatMsg.sender.player_id == playerId then
        table.remove(chatList, i)
        needInvokeEvent = true
      end
    end
  end
  return needInvokeEvent
end

function GroupCacheStruct:CacheOfflineTeamMsg_PC(unreadMsgList)
  if not IsHD() then
    return false, nil
  end
  if not unreadMsgList or #unreadMsgList <= 0 then
    return false, nil
  end
  self:SetTeamChatCache(unreadMsgList)
  return true, unreadMsgList
end

function GroupCacheStruct:GetWorldChatCache(otherChannel)
  otherChannel = setdefault(otherChannel, nil)
  local channelValue = otherChannel == nil and ChatChannelType.WorldChat or otherChannel
  return self._groupChatCache[channelValue]
end

function GroupCacheStruct:GetWorldChatCacheByLimit(otherChannel)
  otherChannel = setdefault(otherChannel, nil)
  local channelValue = otherChannel == nil and ChatChannelType.WorldChat or otherChannel
  local num = 50
  local delExtraCache = false
  if num < #self._groupChatCache[channelValue] then
    self:RemoveSurplusWorldCache(channelValue)
    delExtraCache = true
  end
  return self:GetWorldChatCache(channelValue), delExtraCache
end

function GroupCacheStruct:RemoveSurplusWorldCache(otherChannel)
  otherChannel = setdefault(otherChannel, nil)
  local channelValue = otherChannel == nil and ChatChannelType.WorldChat or otherChannel
  local num = 50
  local chatList = self._groupChatCache[channelValue]
  self._groupChatCache[channelValue] = {}
  local begin = #chatList - num
  for i = 1, num do
    self._groupChatCache[channelValue][i] = chatList[begin + i]
  end
end

function GroupCacheStruct:FindIndexInChannel(channel, chatMsg)
  local chatList = self._groupChatCache[channel]
  for i = #chatList, 1, -1 do
    if chatList[i].content.index == chatMsg.content.index then
      return i
    end
  end
  return -1
end

function GroupCacheStruct:AddGroupCacheByChannel(channel, msg)
  if IsHD() and not self._groupChatCache[channel] then
    self._groupChatCache[channel] = {}
  end
  local needInvokeEvent = false
  if self._groupChatCache[channel] then
    table.insert(self._groupChatCache[channel], msg)
    needInvokeEvent = true
  end
  return needInvokeEvent
end

function GroupCacheStruct:ClearAllGroupData()
  self._groupChatCache = {
    [ChatChannelType.WorldChat] = {},
    [ChatChannelType.CollegeChat] = {}
  }
end

function GroupCacheStruct:ClearWorldAndCollegeData()
  self._groupChatCache[ChatChannelType.WorldChat] = {}
  self._groupChatCache[ChatChannelType.CollegeChat] = {}
end

function GroupCacheStruct:ClearAllData()
  self:ClearAllGroupData()
end

return GroupCacheStruct
