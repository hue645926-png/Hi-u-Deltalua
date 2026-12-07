-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC
-- Debug sources: @FrontChatCollege_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatCollege_PC = {}

-- Original source @FrontChatCollege_PC.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:Ctor]
FrontChatCollege_PC.Ctor = function(self)
end

-- Original source @FrontChatCollege_PC.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:ActivateState]
FrontChatCollege_PC.ActivateState = function(self, UIInst)
  FrontChatBase_PC.ActivateState(self, UIInst)
  self:OnInit()
end

-- Original source @FrontChatCollege_PC.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:UnActivateState]
FrontChatCollege_PC.UnActivateState = function(self)
  self:OnReset()
  FrontChatBase_PC.UnActivateState(self)
end

-- Original source @FrontChatCollege_PC.lua, lines 30-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:OnInit]
FrontChatCollege_PC.OnInit = function(self)
  self:AddListeners()
  Module.Chat.Field:ResetChatTextHeight()
  self:RefreshAllContent()
  Module.Chat:ReqCollegeChannelChat()
  self:FetchChatContent()
  Module.Chat:StartReqCollegeChat("CollegeChannel")
end

-- Original source @FrontChatCollege_PC.lua, lines 39-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:OnReset]
FrontChatCollege_PC.OnReset = function(self)
  Module.Chat:StopReqCollegeChat("CollegeChannel")
  self:RemoveAllLuaEvent()
  Module.Chat.Field:ResetLastChatVoice()
  Server.FrontEndChatServer:ClearAtChatMsg(ChatChannelType.CollegeChat)
end

-- Original source @FrontChatCollege_PC.lua, lines 46-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:TriggerUIActivate]
FrontChatCollege_PC.TriggerUIActivate = function(self)
  local inputInst = self._UIInst:GetInputInst()
  if not inputInst then
    return
  end
  inputInst:CollegeSpeakInit()
end

-- Original source @FrontChatCollege_PC.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:AddListeners]
FrontChatCollege_PC.AddListeners = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewCollegeChatGroup, self.OnReceiveNewChatGroup, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewAt, self._OnReceiveNewAt, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtWorldChatRemoveSpeech, self.OnWorldChatRemoveSpeech, self)
end

-- Original source @FrontChatCollege_PC.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:OnReceiveNewChatGroup]
FrontChatCollege_PC.OnReceiveNewChatGroup = function(self, channel, num, bSlow)
  if channel ~= ChatChannelType.CollegeChat then
    return
  end
  local chatList = Module.Chat.Field.CollegeViewModel:GetChatList()
  self:RefreshAllContent(channel, num, bSlow)
end

-- Original source @FrontChatCollege_PC.lua, lines 77-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:_OnReceiveNewAt]
FrontChatCollege_PC.OnReceiveNewAt = function(self, channel, chatMsgList)
end

-- Original source @FrontChatCollege_PC.lua, lines 81-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:OnWorldChatRemoveSpeech]
FrontChatCollege_PC.OnWorldChatRemoveSpeech = function(self, playerIdList)
end

-- Original source @FrontChatCollege_PC.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:FetchChatContent]
FrontChatCollege_PC.FetchChatContent = function(self)
  Server.FrontEndChatServer:TriggerOpenChatCollegeUI()
end

-- Original source @FrontChatCollege_PC.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:RefreshAllContent]
FrontChatCollege_PC.RefreshAllContent = function(self, channel, num, bSlow)
  self._UIInst:OnReceiveNewChat(channel, num, bSlow)
end

-- Original source @FrontChatCollege_PC.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatCollege_PC][string:GetChatList]
FrontChatCollege_PC.GetChatList = function(self)
  local chatList = Module.Chat.Field.CollegeViewModel:GetChatList()
  return chatList
end

return FrontChatCollege_PC
