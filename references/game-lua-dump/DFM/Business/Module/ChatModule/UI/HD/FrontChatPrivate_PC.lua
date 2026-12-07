-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC
-- Debug sources: @FrontChatPrivate_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatPrivate_PC = {}

-- Original source @FrontChatPrivate_PC.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:Ctor]
FrontChatPrivate_PC.Ctor = function(self)
  self.mConstSingleUnread = 1
end

-- Original source @FrontChatPrivate_PC.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:ActivateState]
FrontChatPrivate_PC.ActivateState = function(self, UIInst)
  FrontChatBase_PC.ActivateState(self, UIInst)
  self:OnInit()
end

-- Original source @FrontChatPrivate_PC.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:UnActivateState]
FrontChatPrivate_PC.UnActivateState = function(self)
  self:OnReset()
  FrontChatBase_PC.UnActivateState(self)
end

-- Original source @FrontChatPrivate_PC.lua, lines 29-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:TriggerUIActivate]
FrontChatPrivate_PC.TriggerUIActivate = function(self)
  local inputInst = self._UIInst:GetInputInst()
  if not inputInst then
    return
  end
  inputInst:PrivateSpeakInit()
end

-- Original source @FrontChatPrivate_PC.lua, lines 42-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:OnInit]
FrontChatPrivate_PC.OnInit = function(self)
  Module.Chat.Field:ResetChatTextHeight()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  self:AddListeners()
  self:RefreshAllContent()
  Server.FrontEndChatServer:SendPrivateReadIndex_PC()
end

-- Original source @FrontChatPrivate_PC.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:OnReset]
FrontChatPrivate_PC.OnReset = function(self)
  Module.Chat.Field:ResetLastChatVoice()
  self:RemoveAllLuaEvent()
  Server.FrontEndChatServer:SendPrivateReadIndex_PC()
end

-- Original source @FrontChatPrivate_PC.lua, lines 62-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:AddListeners]
FrontChatPrivate_PC.AddListeners = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtPrivateMsgFirstGetSucceed, self.OnPrivateMsgFirstGetSucceed, self)
  self:AddLuaEvent(Module.Chat.Config.evtModelReceiveNewChatPrivate, self.OnReceiveNewChatPrivate, self)
end

-- Original source @FrontChatPrivate_PC.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:OnPrivateMsgFirstGetSucceed]
FrontChatPrivate_PC.OnPrivateMsgFirstGetSucceed = function(self)
  self:RefreshAllContent()
end

-- Original source @FrontChatPrivate_PC.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:OnReceiveNewChatPrivate]
FrontChatPrivate_PC.OnReceiveNewChatPrivate = function(self, playerId)
  self:RefreshAllContent(self.mConstSingleUnread)
end

-- Original source @FrontChatPrivate_PC.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:RefreshAllContent]
FrontChatPrivate_PC.RefreshAllContent = function(self, unreadNum)
  unreadNum = setdefault(unreadNum, 0)
  local channel = ChatChannelType.PrivateChatFriend
  local chatList = Module.Chat.Field.PrivateMsgViewModel:GetOrderedCacheChat()
  self._UIInst:OnReceiveNewChat(channel, #chatList, false, unreadNum)
end

-- Original source @FrontChatPrivate_PC.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:GetChatList]
FrontChatPrivate_PC.GetChatList = function(self)
  local chatList = Module.Chat.Field.PrivateMsgViewModel:GetOrderedCacheChat()
  return chatList
end

-- Original source @FrontChatPrivate_PC.lua, lines 95-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:GetStandardMsgText]
FrontChatPrivate_PC.GetStandardMsgText = function(self, chatMsg)
  local finalText = chatMsg.text
  local senderId = chatMsg.sender_id
  if chatMsg.msg_type and chatMsg.msg_type == ChatMsgType.Str and not chatMsg.showText then
    finalText = ChatLogic.CombineTextAndEmoji(chatMsg)
  end
  if chatMsg.msg_type and chatMsg.msg_type == ChatMsgType.Voice and chatMsg.voice_data.translated_text then
    finalText = chatMsg.voice_data.translated_text
  end
  return finalText, senderId
end

-- Original source @FrontChatPrivate_PC.lua, lines 112-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatPrivate_PC][string:ExtractDisplayContent]
FrontChatPrivate_PC.ExtractDisplayContent = function(self, chatMsg, finalText, uiChannelType)
  local senderId = chatMsg.sender_id
  local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(senderId)
  if not playerInfo then
    return nil
  end
  local msgInfo = {
    senderId = senderId,
    receiveName = nil,
    senderName = playerInfo.nick_name,
    content = finalText,
    msgChannel = chatMsg.custom_chat_channel,
    chatChannel = uiChannelType,
    shareWeaponCode = chatMsg.custom_chat_weaponCode,
    mounted_moment_type_id = playerInfo.mounted_moment_type_id or playerInfo.moment_type_id,
    pc_should_show_time = chatMsg.pc_should_show_time,
    pc_show_time_ts_sec = chatMsg.pc_show_time_ts_sec
  }
  return msgInfo
end

return FrontChatPrivate_PC
