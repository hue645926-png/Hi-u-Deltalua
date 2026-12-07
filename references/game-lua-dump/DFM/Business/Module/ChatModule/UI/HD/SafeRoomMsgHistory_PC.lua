-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC
-- Debug sources: @SafeRoomMsgHistory_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeRoomMsgHistory_PC = {}

-- Original source @SafeRoomMsgHistory_PC.lua, lines 13-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:Ctor]
SafeRoomMsgHistory_PC.Ctor = function(self)
  logframe("SafeRoomMsgHistory_PC:Ctor")
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "WaterfallScrollView", self._OnGetItemCount, self._OnProcessItemWidget)
  self._chatList = {}
  self._validChatList = {}
  self._maxMsgNum = 6
  self._msgTimeout = 60
  self._msgTimeoutCheck = 10
  self._chatSetting = UClientChatSetting.Get(GetWorld())
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 29-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:OnOpen]
SafeRoomMsgHistory_PC.OnOpen = function(self)
  self:_StartTimeoutTimer()
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:FetchChatContent]
SafeRoomMsgHistory_PC.FetchChatContent = function(self)
  self._chatList = Server.FrontEndChatServer:GetChatHistory()
  self:_ConvertChatList()
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 43-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:_ConvertChatList]
SafeRoomMsgHistory_PC.ConvertChatList = function(self)
  self._validChatList = {}
  local numChatList = #self._chatList
  local validCount = 0
  for i = numChatList, 1, -1 do
    if validCount >= self._maxMsgNum then
      break
    end
    local curChatInfo = self._chatList[i]
    local now = Facade.ClockManager:GetServerTimestamp()
    if now - curChatInfo.content.timestamp * 0.001 > self._msgTimeout then
      break
    end
    if curChatInfo.content.msg_type == ChatMsgType.Str and self:_ShowChatMsg(curChatInfo) then
      table.insert(self._validChatList, 1, curChatInfo)
      validCount = validCount + 1
    end
  end
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 64-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:_ShowChatMsg]
SafeRoomMsgHistory_PC.ShowChatMsg = function(self, chatInfo)
  if chatInfo.channel == ChatChannelType.WorldChat then
    return self._chatSetting.bShowWorld
  end
  if chatInfo.channel == ChatChannelType.PrivateChatFriend then
    return self._chatSetting.bShowPrivate
  end
  if chatInfo.channel == ChatChannelType.PrivateChatStanger then
    return self._chatSetting.bShowPrivate
  end
  if chatInfo.channel == ChatChannelType.TeamChat then
    return self._chatSetting.bShowTeam
  end
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 107-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:_ScrollToEnd]
SafeRoomMsgHistory_PC.ScrollToEnd = function(self)
  local index = #self._validChatList
  if index == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEnd(false, true, 15)
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:_DoTimeoutLogic]
SafeRoomMsgHistory_PC.DoTimeoutLogic = function(self)
  self:_ConvertChatList()
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 128-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:_StartTimeoutTimer]
SafeRoomMsgHistory_PC.StartTimeoutTimer = function(self)
  self._hTimeout = Timer:NewIns(self._msgTimeoutCheck, 0)
  self._hTimeout:AddListener(self._DoTimeoutLogic, self)
  self._hTimeout:Start()
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 134-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:_StopTimeoutTimer]
SafeRoomMsgHistory_PC.StopTimeoutTimer = function(self)
  if self._hTimeout then
    self._hTimeout:Release()
    self._hTimeout = nil
  end
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 141-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.SafeRoomMsgHistory_PC][string:OnClose]
SafeRoomMsgHistory_PC.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self:_StopTimeoutTimer()
  Module.Chat:StopReqWorldChat("Tip")
end

return SafeRoomMsgHistory_PC
