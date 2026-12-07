-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Data.WorldViewModel
-- Debug sources: @WorldViewModel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WorldViewModel = {}

-- Original source @WorldViewModel.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.WorldViewModel][string:Ctor]
WorldViewModel.Ctor = function(self)
  self._chatList = {}
  self.mMaxMsgNum = 200
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtFetchWorldMsgSucceed, self.OnEvtFetchWorldMsgSucceed, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtForceClearWorldChatCache, self.OnEvtForceClearWorldChatCache, self)
end

-- Original source @WorldViewModel.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.WorldViewModel][string:OnEvtForceClearWorldChatCache]
WorldViewModel.OnEvtForceClearWorldChatCache = function(self)
  self._chatList = {}
end

-- Original source @WorldViewModel.lua, lines 26-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.WorldViewModel][string:OnEvtFetchWorldMsgSucceed]
WorldViewModel.OnEvtFetchWorldMsgSucceed = function(self, msgUpdateType, msgList, num, slow, isAppendData)
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.LobbyBHD and table.isempty(msgList) then
    return
  end
  isAppendData = setdefault(isAppendData, false)
  if not isAppendData then
    self._chatList = {}
  end
  for _, value in ipairs(msgList) do
    value.custom_chat_channel = ChatChannelType.WorldChat
    ChatLogic.InitPlayerLevelInfo(value.sender)
    table.insert(self._chatList, value)
  end
  self._chatList = ChatLogic.ExtractLastNMsgList_PC(self._chatList, self.mMaxMsgNum)
  Module.Chat.Config.evtReceiveNewWorldChatGroup:Invoke(ChatChannelType.WorldChat, num, slow)
end

-- Original source @WorldViewModel.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.WorldViewModel][string:GetChatList]
WorldViewModel.GetChatList = function(self)
  return self._chatList
end

-- Original source @WorldViewModel.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Data.WorldViewModel][string:GetLatestMsg]
WorldViewModel.GetLatestMsg = function(self)
  return self._chatList[#self._chatList], #self._chatList
end

return WorldViewModel
