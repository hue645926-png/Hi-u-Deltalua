-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC
-- Debug sources: @FrontChatTeam_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatTeam_PC = {}

-- Original source @FrontChatTeam_PC.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:Ctor]
FrontChatTeam_PC.Ctor = function(self)
end

-- Original source @FrontChatTeam_PC.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:ActivateState]
FrontChatTeam_PC.ActivateState = function(self, UIInst)
  FrontChatBase_PC.ActivateState(self, UIInst)
  self:OnInit()
end

-- Original source @FrontChatTeam_PC.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:UnActivateState]
FrontChatTeam_PC.UnActivateState = function(self)
  self:OnReset()
  FrontChatBase_PC.UnActivateState(self)
end

-- Original source @FrontChatTeam_PC.lua, lines 30-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:OnInit]
FrontChatTeam_PC.OnInit = function(self)
  Module.Chat.Field:ResetChatTextHeight()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  self:RefreshAllContent()
  self:AddListeners()
  self:TriggerContentFetch()
  Server.FrontEndChatServer:StopCountTeamUnreadNum()
  Server.FrontEndChatServer:SendTeamReadIndex()
end

-- Original source @FrontChatTeam_PC.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:OnReset]
FrontChatTeam_PC.OnReset = function(self)
  self:RemoveAllLuaEvent()
  Server.FrontEndChatServer:StartCountTeamUnreadNum()
  Server.FrontEndChatServer:SendTeamReadIndex()
end

-- Original source @FrontChatTeam_PC.lua, lines 52-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:TriggerUIActivate]
FrontChatTeam_PC.TriggerUIActivate = function(self)
  local inputInst = self._UIInst:GetInputInst()
  if not inputInst then
    return
  end
  inputInst:TeamSpeakInit()
end

-- Original source @FrontChatTeam_PC.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:AddListeners]
FrontChatTeam_PC.AddListeners = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtFetchTeamChatMsgSucceed, self.OnFetchTeamChatMsgSucceed, self)
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewTeamChatGroup, self.OnReceiveNewChatGroup, self)
end

-- Original source @FrontChatTeam_PC.lua, lines 66-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:OnFetchTeamChatMsgSucceed]
FrontChatTeam_PC.OnFetchTeamChatMsgSucceed = function(self)
  local chatList = Module.Chat.Field.TeamViewModel:GetChatList()
  if #chatList <= 0 then
    return
  end
  local channel = ChatChannelType.TeamChat
  local num = #chatList
  local bSlow = true
  self._UIInst:OnReceiveNewChat(channel, num, bSlow)
end

-- Original source @FrontChatTeam_PC.lua, lines 81-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:OnReceiveNewChatGroup]
FrontChatTeam_PC.OnReceiveNewChatGroup = function(self, channel)
  if channel ~= ChatChannelType.TeamChat then
    return
  end
  local num = 1
  local bSlow = false
  self._UIInst:OnReceiveNewChat(channel, num, bSlow)
end

-- Original source @FrontChatTeam_PC.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:TriggerContentFetch]
FrontChatTeam_PC.TriggerContentFetch = function(self)
  Server.FrontEndChatServer:ReqTeamChannelChatList()
end

-- Original source @FrontChatTeam_PC.lua, lines 101-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:RefreshAllContent]
FrontChatTeam_PC.RefreshAllContent = function(self, unreadNum)
  unreadNum = setdefault(unreadNum, 0)
  local channel = ChatChannelType.TeamChat
  local chatList = Module.Chat.Field.TeamViewModel:GetChatList()
  self._UIInst:OnReceiveNewChat(channel, #chatList, false, unreadNum)
end

-- Original source @FrontChatTeam_PC.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatTeam_PC][string:GetChatList]
FrontChatTeam_PC.GetChatList = function(self)
  local chatList = Module.Chat.Field.TeamViewModel:GetChatList()
  return chatList
end

return FrontChatTeam_PC
