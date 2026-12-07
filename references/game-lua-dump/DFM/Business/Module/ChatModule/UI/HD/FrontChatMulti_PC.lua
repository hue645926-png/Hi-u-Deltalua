-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC
-- Debug sources: @FrontChatMulti_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatMulti_PC = {}

-- Original source @FrontChatMulti_PC.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:Ctor]
FrontChatMulti_PC.Ctor = function(self)
  self.mConstSingleUnread = 1
end

-- Original source @FrontChatMulti_PC.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:ActivateState]
FrontChatMulti_PC.ActivateState = function(self, UIInst)
  FrontChatBase_PC.ActivateState(self, UIInst)
  self:OnInit()
end

-- Original source @FrontChatMulti_PC.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:UnActivateState]
FrontChatMulti_PC.UnActivateState = function(self)
  self:OnReset()
  FrontChatBase_PC.UnActivateState(self)
end

-- Original source @FrontChatMulti_PC.lua, lines 35-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnInit]
FrontChatMulti_PC.OnInit = function(self)
  self:AddListeners()
  Module.Chat.Field:ResetChatTextHeight()
  Module.Chat:ReqWorldChannelChat()
  Module.Chat:StartReqWorldChat("WorldChannel")
  Module.Chat:ReqCollegeChannelChat()
  Module.Chat:StartReqCollegeChat("CollegeChannel")
  self:FetchChatContent()
  self._mIsFirstOpen = true
  Server.FrontEndChatServer:ReqFriendInfoList()
  Server.FrontEndChatServer:SendPrivateReadIndex_PC()
  Server.FrontEndChatServer:SendTeamReadIndex()
end

-- Original source @FrontChatMulti_PC.lua, lines 53-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnReset]
FrontChatMulti_PC.OnReset = function(self)
  self:ClearRecruitTimer()
  self:RemoveAllLuaEvent()
  Module.Chat:StopReqWorldChat("WorldChannel")
  Module.Chat:StopReqCollegeChat("CollegeChannel")
  Server.FrontEndChatServer:SendPrivateReadIndex_PC()
  Server.FrontEndChatServer:SendTeamReadIndex()
end

-- Original source @FrontChatMulti_PC.lua, lines 62-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:InitRecruitContent]
FrontChatMulti_PC.InitRecruitContent = function(self)
  self:AddRecruitTimer()
  self:_LoadNewRecruitData()
end

-- Original source @FrontChatMulti_PC.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:AddRecruitTimer]
FrontChatMulti_PC.AddRecruitTimer = function(self)
  self:ClearRecruitTimer()
  self._recruitReqCount = 0
  self._timeHandle = Timer:NewIns(RecruitConfig.RecruitmentListRefreshCD, 0)
  self._timeHandle:AddListener(self._LoadNewRecruitData, self)
  self._timeHandle:Start()
end

-- Original source @FrontChatMulti_PC.lua, lines 75-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:ClearRecruitTimer]
FrontChatMulti_PC.ClearRecruitTimer = function(self)
  if self._timeHandle then
    self._timeHandle:Release()
  end
end

-- Original source @FrontChatMulti_PC.lua, lines 81-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:_LoadNewRecruitData]
FrontChatMulti_PC.LoadNewRecruitData = function(self)
  local curState = Module.Chat.Field:GetChatState_PC():Tail()
  if curState == Module.Chat.Config.EFrontChatStatePC.InVisibly then
    return
  end
  if self._recruitReqCount == nil then
    self._recruitReqCount = 0
  end
  self._recruitReqCount = self._recruitReqCount + 1
  self._recruitReqCount = self._recruitReqCount % 2
  if self._recruitReqCount == 0 and self._UIInst and not self._UIInst._ChatPanelEnable then
    return
  end
  RecruitLogic.LoadMiniChatRecruitment()
end

-- Original source @FrontChatMulti_PC.lua, lines 104-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:TriggerUIActivate]
FrontChatMulti_PC.TriggerUIActivate = function(self)
  local inputInst = self._UIInst:GetInputInst()
  local LastSelectedChannel = self._UIInst:GetLastSelectedChannel()
  if not inputInst then
    return
  end
  if LastSelectedChannel == nil or LastSelectedChannel == ChatChannelType.RecruitmentChat then
    inputInst:MultiSpeakInit(true)
    return
  end
  local result = false
  if LastSelectedChannel == ChatChannelType.MultiChat then
    result = inputInst:MultiSpeakInit(true)
  elseif LastSelectedChannel == ChatChannelType.WorldChat then
    result = inputInst:WorldSpeakInit()
  elseif LastSelectedChannel == ChatChannelType.CollegeChat then
    result = inputInst:CollegeSpeakInit()
  elseif LastSelectedChannel == ChatChannelType.TeamChat then
    result = inputInst:TeamSpeakInit()
  elseif LastSelectedChannel == ChatChannelType.PrivateChatFriend or LastSelectedChannel == ChatChannelType.PrivateChatStanger then
    result = inputInst:PrivateSpeakInit()
  end
  if not result then
    inputInst:MultiSpeakInit(false)
    return
  end
end

-- Original source @FrontChatMulti_PC.lua, lines 136-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:TriggerUIUnActivate]
FrontChatMulti_PC.TriggerUIUnActivate = function(self)
end

-- Original source @FrontChatMulti_PC.lua, lines 143-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:AddListeners]
FrontChatMulti_PC.AddListeners = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewMsgInMulti, self.OnReceiveNewChatWorld, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtWorldChatRemoveSpeech, self.OnWorldChatRemoveSpeech, self)
  self:AddLuaEvent(Module.Chat.Config.evtPrivateMsgFirstGetMult, self.OnPrivateMsgFirstGetSucceed, self)
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewChatPrivateMult, self.OnReceiveNewChatPrivateMult, self)
  self:AddLuaEvent(Module.Chat.Config.evtFetchTeamChatSucceedMult, self.OnFetchTeamChatMsgSucceed, self)
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewTeamChatMult, self.OnReceiveNewChatTeam, self)
  self:AddLuaEvent(Module.Chat.Config.evtMultMiniRecruitModelUpdate, self.OnLoadRecruitments, self)
end

-- Original source @FrontChatMulti_PC.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnReceiveNewChatWorld]
FrontChatMulti_PC.OnReceiveNewChatWorld = function(self, channel, num, bSlow)
  if channel ~= ChatChannelType.WorldChat and channel ~= ChatChannelType.CollegeChat then
    return
  end
  self._UIInst:OnReceiveNewChat(channel, num, bSlow)
end

-- Original source @FrontChatMulti_PC.lua, lines 163-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnWorldChatRemoveSpeech]
FrontChatMulti_PC.OnWorldChatRemoveSpeech = function(self, playerIdList)
end

-- Original source @FrontChatMulti_PC.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnPrivateMsgFirstGetSucceed]
FrontChatMulti_PC.OnPrivateMsgFirstGetSucceed = function(self)
  self:RefreshAllContent(ChatChannelType.PrivateChatFriend)
end

-- Original source @FrontChatMulti_PC.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnReceiveNewChatPrivateMult]
FrontChatMulti_PC.OnReceiveNewChatPrivateMult = function(self, playerId)
  self:RefreshAllContent(ChatChannelType.PrivateChatFriend, self.mConstSingleUnread)
end

-- Original source @FrontChatMulti_PC.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnFetchTeamChatMsgSucceed]
FrontChatMulti_PC.OnFetchTeamChatMsgSucceed = function(self)
  self:RefreshAllContent(ChatChannelType.TeamChat)
end

-- Original source @FrontChatMulti_PC.lua, lines 178-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnLoadRecruitments]
FrontChatMulti_PC.OnLoadRecruitments = function(self)
  self:RefreshAllContent(ChatChannelType.RecruitmentChat, 0)
end

-- Original source @FrontChatMulti_PC.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:OnReceiveNewChatTeam]
FrontChatMulti_PC.OnReceiveNewChatTeam = function(self, channel)
  if channel ~= ChatChannelType.TeamChat then
    return
  end
  self:RefreshAllContent(ChatChannelType.TeamChat, self.mConstSingleUnread)
end

-- Original source @FrontChatMulti_PC.lua, lines 195-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:GetChatList]
FrontChatMulti_PC.GetChatList = function(self)
  local chatList = Module.Chat.Field.MultiViewModel:GetChatList()
  return chatList
end

-- Original source @FrontChatMulti_PC.lua, lines 201-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:FetchChatContent]
FrontChatMulti_PC.FetchChatContent = function(self)
  Server.FrontEndChatServer:TriggerOpenChatWorldUI()
  Server.FrontEndChatServer:TriggerOpenChatCollegeUI()
  self:RefreshAllContent(ChatChannelType.WorldChat)
end

-- Original source @FrontChatMulti_PC.lua, lines 207-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:RefreshAllContent]
FrontChatMulti_PC.RefreshAllContent = function(self, channel, unreadNum)
  local chatList = Module.Chat.Field.MultiViewModel:GetChatList()
  unreadNum = setdefault(unreadNum, #chatList)
  self._UIInst:OnReceiveNewChat(channel, #chatList, false, unreadNum)
end

-- Original source @FrontChatMulti_PC.lua, lines 213-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:GetStandardMsgText]
FrontChatMulti_PC.GetStandardMsgText = function(self, chatMsg)
  local finalText = chatMsg.content.text
  if chatMsg.content.msg_type == ChatMsgType.Str then
    local offset = chatMsg.sender.player_id == Server.AccountServer:GetPlayerId() and 2 or StringUtil.GetRealWidth(chatMsg.sender.nick_name) + 1
    finalText = ChatLogic.CombineTextAndEmoji(chatMsg.content, 26, offset)
  end
  return finalText, chatMsg.sender.player_id
end

-- Original source @FrontChatMulti_PC.lua, lines 223-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMulti_PC][string:ExtractDisplayContent]
FrontChatMulti_PC.ExtractDisplayContent = function(self, chatMsg, finalText, uiChannelType)
  local msgInfo = {
    senderId = chatMsg.sender.player_id,
    receiveName = nil,
    senderName = chatMsg.sender.nick_name,
    content = finalText,
    msgChannel = chatMsg.custom_chat_channel,
    chatChannel = uiChannelType,
    senderInfo = chatMsg.sender,
    customizeInviteFlag = chatMsg.content.invite_flag,
    shareWeaponCode = chatMsg.content.custom_chat_weaponCode,
    mounted_moment_type_id = chatMsg.sender.moment_type_id or chatMsg.sender.mounted_moment_type_id,
    pc_should_show_time = chatMsg.pc_should_show_time,
    pc_show_time_ts_sec = chatMsg.pc_show_time_ts_sec
  }
  return msgInfo
end

return FrontChatMulti_PC
