-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Data.TeamViewModel
-- Debug sources: @TeamViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeamViewModel = {}

-- Original source @TeamViewModel.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TeamViewModel][string:Ctor]
TeamViewModel.Ctor = function(self)
  self._chatList = {}
  self.mMaxMsgNum = 200
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtFetchTeamMsgSucceed, self.OnevtFetchTeamMsgSucceed, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewChatGroup, self.OnReceiveNewChatGroup, self)
end

-- Original source @TeamViewModel.lua, lines 20-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TeamViewModel][string:OnevtFetchTeamMsgSucceed]
TeamViewModel.OnevtFetchTeamMsgSucceed = function(self, chatList)
  if not IsHD() then
    self._chatList = {}
  end
  for _, value in ipairs(chatList) do
    value.custom_chat_channel = ChatChannelType.TeamChat
    ChatLogic.InitPlayerLevelInfo(value.sender)
    table.insert(self._chatList, value)
  end
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  if IsHD() then
    ChatLogic.RefreshPCTimeTipFlags(self._chatList)
  end
  Module.Chat.Config.evtFetchTeamChatMsgSucceed:Invoke()
end

-- Original source @TeamViewModel.lua, lines 39-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TeamViewModel][string:OnReceiveNewChatGroup]
TeamViewModel.OnReceiveNewChatGroup = function(self, channel, msg)
  if channel ~= ChatChannelType.TeamChat then
    return
  end
  msg.custom_chat_channel = ChatChannelType.TeamChat
  ChatLogic.InitPlayerLevelInfo(msg.sender)
  table.insert(self._chatList, msg)
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  if IsHD() then
    ChatLogic.RefreshPCTimeTipFlags(self._chatList)
  end
  Module.Chat.Config.evtReceiveNewTeamChatGroup:Invoke(channel)
end

-- Original source @TeamViewModel.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TeamViewModel][string:GetChatList]
TeamViewModel.GetChatList = function(self)
  return self._chatList
end

-- Original source @TeamViewModel.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TeamViewModel][string:GetLatestMsg]
TeamViewModel.GetLatestMsg = function(self)
  return self._chatList[#self._chatList], #self._chatList
end

-- Original source @TeamViewModel.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.TeamViewModel][string:IsInTeam]
TeamViewModel.IsInTeam = function(self)
  return Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamMatesNum() > 1
end

return TeamViewModel
