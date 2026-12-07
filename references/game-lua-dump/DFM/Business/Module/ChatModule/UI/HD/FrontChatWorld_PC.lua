-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC
-- Debug sources: @FrontChatWorld_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatWorld_PC = {}

-- Original source @FrontChatWorld_PC.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:Ctor]
FrontChatWorld_PC.Ctor = function(self)
end

-- Original source @FrontChatWorld_PC.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:ActivateState]
FrontChatWorld_PC.ActivateState = function(self, UIInst)
  FrontChatBase_PC.ActivateState(self, UIInst)
  self:OnInit()
end

-- Original source @FrontChatWorld_PC.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:UnActivateState]
FrontChatWorld_PC.UnActivateState = function(self)
  self:OnReset()
  FrontChatBase_PC.UnActivateState(self)
end

-- Original source @FrontChatWorld_PC.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:OnInit]
FrontChatWorld_PC.OnInit = function(self)
  self:AddListeners()
  Module.Chat.Field:ResetChatTextHeight()
  Module.Chat:ReqWorldChannelChat()
  self:FetchChatContent()
  Module.Chat:StartReqWorldChat("WorldChannel")
end

-- Original source @FrontChatWorld_PC.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:OnReset]
FrontChatWorld_PC.OnReset = function(self)
  Module.Chat:StopReqWorldChat("WorldChannel")
  self:RemoveAllLuaEvent()
  Module.Chat.Field:ResetLastChatVoice()
  Server.FrontEndChatServer:ClearAtChatMsg(ChatChannelType.WorldChat)
end

-- Original source @FrontChatWorld_PC.lua, lines 45-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:TriggerUIActivate]
FrontChatWorld_PC.TriggerUIActivate = function(self)
  local inputInst = self._UIInst:GetInputInst()
  if not inputInst then
    return
  end
  inputInst:WorldSpeakInit()
end

-- Original source @FrontChatWorld_PC.lua, lines 58-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:AddListeners]
FrontChatWorld_PC.AddListeners = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewWorldChatGroup, self.OnReceiveNewChatGroup, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewAt, self._OnReceiveNewAt, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtWorldChatRemoveSpeech, self.OnWorldChatRemoveSpeech, self)
end

-- Original source @FrontChatWorld_PC.lua, lines 65-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:OnReceiveNewChatGroup]
FrontChatWorld_PC.OnReceiveNewChatGroup = function(self, channel, num, bSlow)
  if channel ~= ChatChannelType.WorldChat then
    return
  end
  local chatList = Module.Chat.Field.WorldViewModel:GetChatList()
  self:RefreshAllContent(channel, num, bSlow)
end

-- Original source @FrontChatWorld_PC.lua, lines 76-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:_OnReceiveNewAt]
FrontChatWorld_PC.OnReceiveNewAt = function(self, channel, chatMsgList)
end

-- Original source @FrontChatWorld_PC.lua, lines 80-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:OnWorldChatRemoveSpeech]
FrontChatWorld_PC.OnWorldChatRemoveSpeech = function(self, playerIdList)
end

-- Original source @FrontChatWorld_PC.lua, lines 88-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:FetchChatContent]
FrontChatWorld_PC.FetchChatContent = function(self)
  Server.FrontEndChatServer:TriggerOpenChatWorldUI()
  local chatListData = self:GetChatList()
  if chatListData and #chatListData == 0 then
    self:RefreshAllContent(ChatChannelType.WorldChat, 0, false)
  end
end

-- Original source @FrontChatWorld_PC.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:RefreshAllContent]
FrontChatWorld_PC.RefreshAllContent = function(self, channel, num, bSlow)
  self._UIInst:OnReceiveNewChat(channel, num, bSlow)
end

-- Original source @FrontChatWorld_PC.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatWorld_PC][string:GetChatList]
FrontChatWorld_PC.GetChatList = function(self)
  local chatList = Module.Chat.Field.WorldViewModel:GetChatList()
  return chatList
end

return FrontChatWorld_PC
