-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ChatStruct.CommonChatCacheStruct
-- Debug source: @CommonChatCacheStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ChatStruct/CommonChatCacheStruct.lua
-- Native chunk: module_bytecode/000013_CommonChatCacheStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local CommonChatCacheStruct = class("CommonChatCacheStruct", LuaObject)
local LobbyChatParam = Facade.TableManager:GetTable("LobbyChatParam")

function CommonChatCacheStruct:Ctor()
  self:InitNewestData()
  self._isWorldCool = false
  self._worldTimerHandle = nil
  self._mLastCoolTriggerTime = nil
  self._worldCoolDefault = 5.0
  if LobbyChatParam then
    for _, chatConfig in ipairs(LobbyChatParam) do
      if chatConfig.ParamKey == "WorldChatSendInterval" then
        self._worldCoolDefault = chatConfig.ParamValue
        break
      end
    end
  end
  self.mCurSelectedChannel = ChatChannelType.NoneChat
  self._bChatPanelEnable = false
end

function CommonChatCacheStruct:AddNewestChat(chatInfo)
  if IsHD() then
    table.insert(self._newestChat, chatInfo)
    if #self._newestChat > 50 then
      local tmpList = {}
      for i = 5, 0, -1 do
        table.insert(tmpList, self._newestChat[#self._newestChat - i])
      end
    end
  else
    self._newestChat.channel = chatInfo.channel
    self._newestChat.sender = chatInfo.sender
    self._newestChat.content = chatInfo.content
  end
end

function CommonChatCacheStruct:BuildEmptyNewChat()
  local emptyNewestChat = {
    channel = ChatChannelType.NoneChat,
    sender = {},
    content = {}
  }
  return emptyNewestChat
end

function CommonChatCacheStruct:BuildWorldNewChat(chatInfo, otherChannel)
  local channelValue = otherChannel == nil and ChatChannelType.WorldChat or otherChannel
  local tmpChat = {
    channel = channelValue,
    sender = chatInfo.sender,
    content = chatInfo.content
  }
  return tmpChat
end

function CommonChatCacheStruct:CanRemoveNewChat(playerId)
  if self._newestChat.sender and self._newestChat.sender.player_id and self._newestChat.sender.player_id == playerId then
    return true
  end
  return false
end

function CommonChatCacheStruct:CanRemoveNewChatPrivateAndTeam(playerId)
  local newestChatChannel = self._newestChat.channel
  if newestChatChannel == ChatChannelType.PrivateChatFriend or newestChatChannel == ChatChannelType.PrivateChatStanger or newestChatChannel == ChatChannelType.TeamChat then
    return self:CanRemoveNewChat(playerId)
  end
  return false
end

function CommonChatCacheStruct:CanRemoveNewChatWorld(playerId)
  local newestChatChannel = self._newestChat.channel
  if newestChatChannel == ChatChannelType.WorldChat then
    return self:CanRemoveNewChat(playerId)
  end
  return false
end

function CommonChatCacheStruct:CanAddWorldNewChat(chatInfo)
  return self._newestChat.channel == ChatChannelType.NoneChat or self._newestChat.content.timestamp < chatInfo.content.timestamp
end

function CommonChatCacheStruct:CanAddWorldNewChat2List(chatInfo)
  local judgeConditon = table.isempty(self._newestChat) or self._newestChat[#self._newestChat].channel == ChatChannelType.NoneChat
  judgeConditon = judgeConditon or self._newestChat[#self._newestChat].content.timestamp < chatInfo.content.timestamp
  return judgeConditon
end

function CommonChatCacheStruct:GetNewestChat()
  if IsHD() then
    return self._newestChat[#self._newestChat]
  else
    return self._newestChat
  end
end

function CommonChatCacheStruct:GetChatHistory()
  return self._newestChat
end

function CommonChatCacheStruct:GetRemainderCoolTime()
  local curTime = TimeUtil:GetCurrentTime()
  if self._mLastCoolTriggerTime and curTime then
    return curTime - self._mLastCoolTriggerTime
  end
  return self._worldCoolDefault
end

function CommonChatCacheStruct:IsWorldTalkCool()
  return self._isWorldCool
end

function CommonChatCacheStruct:EnterWorldTalkCool()
  if self._worldTimerHandle then
    self:ClearWorldTimer()
  end
  self._isWorldCool = true
  self._worldTimerHandle = Timer:NewIns(self._worldCoolDefault, 1)
  self._worldTimerHandle:AddListener(self.ClearWorldTimer, self)
  self._worldTimerHandle:Start()
  self._mLastCoolTriggerTime = TimeUtil:GetCurrentTime()
end

function CommonChatCacheStruct:Destroy()
  self:ClearWorldTimer()
  self._mLastCoolTriggerTime = nil
end

function CommonChatCacheStruct:ClearWorldTimer()
  self._isWorldCool = false
  if self._worldTimerHandle then
    self._worldTimerHandle:Release()
    self._worldTimerHandle = nil
  end
end

function CommonChatCacheStruct:InitNewestData()
  if IsHD() then
    self._newestChat = {}
  else
    self._newestChat = {
      sender = {},
      content = {},
      channel = ChatChannelType.NoneChat
    }
  end
end

function CommonChatCacheStruct:ClearAllNewestData()
  self:InitNewestData()
end

function CommonChatCacheStruct:ClearAllData()
  self:ClearAllNewestData()
end

function CommonChatCacheStruct:GetCurSelectedChannel_PC()
  return self.mCurSelectedChannel
end

function CommonChatCacheStruct:SetCurSelectedChannel_PC(channel)
  if channel then
    self.mCurSelectedChannel = channel
  end
end

function CommonChatCacheStruct:GetChatChanelEnable()
  return self._bChatPanelEnable
end

function CommonChatCacheStruct:SetChatChanelEnable(bEnable)
  self._bChatPanelEnable = bEnable
end

return CommonChatCacheStruct
